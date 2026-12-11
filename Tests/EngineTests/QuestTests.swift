import Foundation
import Testing
@testable import Engine
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI
@testable import EngineCore
@testable import EngineScene
@testable import EngineGameplay
@testable import EngineAssets

/// Quests, objectives and per-player phasing (ACRO_NEEDS 12) on the World API:
/// EngineScene/Gameplay/Quests. The networked chain is QuestToolsTests (EditorTests).
@MainActor @Suite struct QuestTests {
    init() { GameplayComponents.register() }

    static let items: [ItemDefinition] = [
        ItemDefinition(id: "pelt", name: "Wolf Pelt", stackSize: 20),
        ItemDefinition(id: "sword", name: "Sword", slot: .oneHand),
        ItemDefinition(id: "shield", name: "Shield", slot: .offHand),
        ItemDefinition(id: "herb", name: "Herb", stackSize: 20),
        ItemDefinition(id: "potion", name: "Potion", stackSize: 20, useAbility: "drink"),
    ]

    static let wolves = QuestDefinition(id: "wolves", title: "Wolf Cull", giver: "Ilsa", objectives: [.kill("Wolf", 3)], next: "pelts",
                                        rewards: QuestRewards(xp: 100, money: 10))
    static let pelts = QuestDefinition(id: "pelts", title: "Pelts", giver: "Ilsa", objectives: [.collect("pelt", 4)], prerequisites: ["wolves"],
                                       rewards: QuestRewards(xp: 200, choices: [ItemGrant("sword"), ItemGrant("shield")], reputation: ["hunters": 50],
                                                             flags: ["peltsDone"]))

    func world(players: [String] = ["a"], quests: [QuestDefinition] = [wolves, pelts]) -> (World, [Entity]) {
        let world = World()
        world.items.register(Self.items)
        world.quests.register(quests)
        world.quests.clock = { 1_000_000 }
        let ps = players.enumerated().map { i, owner in
            world.spawn(Transform(position: Vec3(Float(i), 0, 0)), Name(owner), Health(max: 100, team: "players"),
                        Attributes(stats: [StatDefinition(name: "level", base: 10)]), Inventory(owner: owner, backpackSize: 8, bagSlotCount: 0))
        }
        _ = world.spawn(Transform(position: Vec3(0, 0, 2)), Name("Ilsa"))
        return (world, ps)
    }

    @Test func fileFormatRoundTripsWithoutDefaultsAndWarns() throws {
        let data = try Self.pelts.fileData()
        let text = String(decoding: data, as: UTF8.self)
        #expect(!text.contains("shareable") && !text.contains("\"radius\"") && text.contains("\"prerequisites\""))
        #expect(try QuestDefinition.decode(data) == Self.pelts)
        // Every key optional; lists as text.
        let loose = try QuestDefinition.decode(Data(#"{"classes": "warrior, paladin", "objectives": [{"type": "reach", "position": [1, 2, 3]}]}"#.utf8))
        #expect(loose.classes == ["warrior", "paladin"] && loose.objectives[0].radius == 5 && loose.shareable)
        let bad = QuestDefinition(id: "x", objectives: [QuestObjective(type: .kill, count: 0), QuestObjective(type: .collect)], requires: "level >=",
                                  next: "x", rewards: QuestRewards(money: -1, choices: [ItemGrant("nope")]))
        let problems = bad.problems(items: { Self.items.map(\.id).contains($0) }, quests: { $0 == "x" })
        for expected in ["count 0 is below 1", "kill needs a target", "collect needs an item", "doesn't parse", "next is the quest itself",
                         "money is negative", "has one item", "no item 'nope'"] {
            #expect(problems.contains { $0.contains(expected) }, "\(expected) in \(problems)")
        }
        #expect(Self.wolves.problems(quests: { _ in true }).isEmpty)
    }

    @Test func acceptRequiresGiverPrerequisitesAndRoomInTheLog() throws {
        let (world, ps) = world()
        let a = ps[0]
        // Not at the giver.
        world.modify(Transform.self, for: a) { $0.position = Vec3(50, 0, 0) }
        #expect(world.acceptQuest("wolves", by: a).failure == .notNearNPC)
        world.modify(Transform.self, for: a) { $0.position = Vec3(0, 0, 0) }
        #expect(world.acceptQuest("pelts", by: a).failure == .requirementsNotMet, "needs wolves done")
        #expect(world.questStatus("wolves", for: a) == .available && world.questStatus("pelts", for: a) == .unavailable)
        #expect(world.acceptQuest("wolves", by: a).succeeded)
        #expect(world.acceptQuest("wolves", by: a).failure == .alreadyInLog)
        #expect(world.questStatus("wolves", for: a) == .active)
        // Log limit.
        world.quests.logLimit = 1
        world.quests.register(QuestDefinition(id: "other", objectives: [.kill("Bear")]))
        #expect(world.acceptQuest("other", by: a).failure == .logFull)
        world.quests.logLimit = 25
        #expect(world.abandonQuest("wolves", by: a).succeeded && world.questLog(of: a).log.isEmpty)
        // Class, faction, flags, level and a formula.
        world.quests.register(QuestDefinition(id: "gated", objectives: [.kill("Bear")], level: 20, classes: ["mage"], flags: ["!banned"]))
        #expect(world.acceptQuest("gated", by: a).message.contains("level 20"))
        world.setBaseStat("level", to: 25, on: a)
        #expect(world.acceptQuest("gated", by: a).message.contains("mage"))
        world.modify(Inventory.self, for: a) { $0.characterClass = "Mage" }
        world.setQuestFlag("banned", for: a)
        #expect(world.acceptQuest("gated", by: a).failure == .requirementsNotMet)
        world.setQuestFlag("banned", false, for: a)
        #expect(world.acceptQuest("gated", by: a).succeeded)
    }

    @Test func killsCountForTheKillerAndNearbyGroupMembersThenTurnInPays() throws {
        let (world, ps) = world(players: ["a", "b", "far"])
        let (a, b, far) = (ps[0], ps[1], ps[2])
        world.modify(Transform.self, for: far) { $0.position = Vec3(500, 0, 0) }
        for p in [a, b] { #expect(world.acceptQuest("wolves", by: p).succeeded) }
        world.quests.offers["far", default: []].insert("wolves")
        #expect(world.acceptQuest("wolves", by: far).succeeded, "a shared offer skips the giver")
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b", "far"]))
        world.updateQuests()
        // Mobs run by the mobs system: credit through its death hook (with the tapper).
        let w1 = world.spawn(Transform(position: Vec3(0, 0, 5)), Name("Wolf"), Health(max: 10, team: "wolves"))
        world.installQuestHooks()
        world.mobs.onDeath?(world, w1, a)
        // Anything else with Health: the killing hit. A tag matches too.
        let w2 = world.spawn(Transform(position: Vec3(0, 0, 6)), Name("Grey Wolf"), Tags("Wolf"), Health(max: 10, team: "wolves"))
        world.applyDamage(50, to: w2, from: b)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "wolves")?.counts == [2])
        #expect(world.questLog(of: b).progress(of: "wolves")?.counts == [2])
        #expect(world.questLog(of: far).progress(of: "wolves")?.counts == [0], "too far for group credit")
        let w3 = world.spawn(Transform(position: Vec3(0, 0, 7)), Name("wolf"), Health(max: 10, team: "wolves"))
        world.applyDamage(50, to: w3, from: a)
        let bear = world.spawn(Transform(position: Vec3(0, 0, 7)), Name("Bear"), Health(max: 10, team: "wolves"))
        world.applyDamage(50, to: bear, from: a)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "wolves")?.status == .ready)
        #expect(world.questStatus("wolves", for: a) == .ready)
        #expect(world.quests.events.contains { $0.kind == .ready && $0.owner == "a" })

        // Turn in: xp onto the base stat, money; then the chain.
        #expect(world.turnInQuest("wolves", by: far).failure == .notReady)
        let done = world.turnInQuest("wolves", by: a)
        #expect(done.succeeded && done.granted == ["100 xp", "10 money"], "\(done)")
        #expect(world.get(Attributes.self, for: a)?.base["xp"] == 100 && world.get(Inventory.self, for: a)?.money == 10)
        #expect(world.questStatus("wolves", for: a) == .done && world.questStatus("pelts", for: a) == .available)
        #expect(world.turnInQuest("wolves", by: a).failure == .notInLog)
        #expect(world.acceptQuest("wolves", by: a).failure == .alreadyDone)

        // Collect: counted from the bags, needs a reward choice, takes the items.
        #expect(world.acceptQuest("pelts", by: a).succeeded)
        world.giveItem("pelt", count: 3, to: a)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "pelts")?.counts == [3])
        world.giveItem("pelt", count: 2, to: a)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "pelts")?.status == .ready)
        #expect(world.turnInQuest("pelts", by: a).failure == .badChoice)
        #expect(world.turnInQuest("pelts", choice: 5, by: a).failure == .badChoice)
        let paid = world.turnInQuest("pelts", choice: 1, by: a)
        #expect(paid.succeeded, "\(paid)")
        let inv = try #require(world.get(Inventory.self, for: a))
        #expect(inv.count(of: "pelt") == 1 && inv.count(of: "shield") == 1 && inv.count(of: "sword") == 0)
        #expect(world.get(Attributes.self, for: a)?.base["reputation.hunters"] == 50 && world.get(Attributes.self, for: a)?.base["xp"] == 300)
        #expect(world.hasQuestFlag("peltsDone", a))
    }

    @Test func fullBagsRefuseTheTurnInAndChangeNothing() throws {
        let (world, ps) = world(quests: [QuestDefinition(id: "q", objectives: [.collect("pelt", 2)], rewards: QuestRewards(items: [ItemGrant("sword", count: 9)]))])
        let a = ps[0]
        #expect(world.acceptQuest("q", by: a).succeeded)
        world.giveItem("pelt", count: 2, to: a)
        let before = world.get(Inventory.self, for: a)
        let r = world.turnInQuest("q", by: a)
        #expect(r.failure == .inventory, "\(r)")
        #expect(world.get(Inventory.self, for: a) == before && world.questLog(of: a).progress(of: "q")?.status == .ready)
    }

    @Test func storeCommitsEveryChangeAndAFailedStoreRefuses() throws {
        let (world, ps) = world()
        let store = MemoryQuestStore()
        world.quests.store = store
        let a = ps[0]
        #expect(world.acceptQuest("wolves", by: a).succeeded)
        #expect(store.state.players["a"]?.log.map(\.quest) == ["wolves"] && store.reasons.last == "accept wolves")
        store.failNextCommits = 1
        #expect(world.abandonQuest("wolves", by: a).failure == .storeFailed)
        #expect(world.questLog(of: a).log.count == 1, "nothing changed")
        // A record loads from the store into a fresh world.
        let (other, ops) = self.world()
        other.quests.store = store
        #expect(other.questLog(of: ops[0]).progress(of: "wolves") != nil)
        // A save game slot.
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("QuestTests-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: dir) }
        let saves = SaveGames(app: "QuestTests", directory: dir)
        world.quests.store = try SaveGameQuestStore(saves: saves)
        world.quests.unload("a")
        #expect(world.acceptQuest("wolves", by: a).succeeded)
        let reread = try SaveGameQuestStore(saves: saves)
        #expect(try reread.load(owner: "a")?.log.first?.quest == "wolves")
    }

    @Test func questDropsOnlyWhileTheQuestNeedsThem() throws {
        let (world, ps) = world(players: ["a", "b"])
        let (a, b) = (ps[0], ps[1])
        world.loot.register(LootTable(entries: [LootEntry(item: "pelt", count: LootRange(2), quest: "pelts")]), as: "Loot/Wolf.loot")
        world.quests.register(QuestDefinition(id: "pelts", objectives: [.collect("pelt", 4)]))
        world.modify(Transform.self, for: b) { $0.position = Vec3(1, 0, 0) }
        #expect(world.acceptQuest("pelts", by: a).succeeded)
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b"], mode: .freeForAll))
        world.installQuestHooks()
        func kill() -> Loot {
            let wolf = world.spawn(Transform(position: Vec3(0, 0, 3)), Name("Wolf"), Health(max: 1, team: "wolves"), LootDropper(table: "Loot/Wolf.loot"))
            world.fillCorpseLoot(wolf, tapper: a)
            return world.get(Loot.self, for: wolf) ?? Loot()
        }
        let first = kill()
        #expect(first.personal["a"]?.first?.count == 2 && first.personal["b"] == nil, "only the player on the quest")
        world.giveItem("pelt", count: 4, to: a)
        world.updateQuests()
        #expect(kill().personal["a"] == nil, "full: no more drops")
        #expect(!world.questNeedsDrops("pelts", for: b))
        // Flags reach loot conditions too.
        world.setQuestFlag("alchemist", for: b)
        #expect(world.loot.hasFlag?(world, b, "alchemist") == true)
    }

    @Test func otherObjectivesInteractGatherDeliverReachUseItemEventEscort() throws {
        let errands = QuestDefinition(id: "errands", objectives: [
            QuestObjective(type: .gather, target: "Herb", item: "herb", count: 2),
            QuestObjective(type: .interact, target: "Board"),
            QuestObjective(type: .deliver, target: "Smith", item: "herb", count: 2),
            QuestObjective(type: .reach, area: "Tower", radius: 3),
            QuestObjective(type: .useItem, item: "potion"),
            QuestObjective(type: .event, count: 2, event: "campBurned"),
        ])
        let escort = QuestDefinition(id: "escort", objectives: [QuestObjective(type: .escort, target: "Tobin", area: "Cross", radius: 2)])
        let (world, ps) = world(quests: [errands, escort])
        let a = ps[0]
        world.abilities.register(AbilityDefinition(name: "drink", targeting: AbilityTargeting(type: .caster)), as: "drink")
        let herb = world.spawn(Transform(position: Vec3(1, 0, 0)), Name("Herb"), Interactable())
        let board = world.spawn(Transform(position: Vec3(1, 0, 1)), Tags("Board"), Interactable())
        let smith = world.spawn(Transform(position: Vec3(1, 0, 2)), Name("Smith"))
        world.spawn(Transform(position: Vec3(40, 0, 0)), Name("Tower"))
        #expect(world.acceptQuest("errands", by: a).succeeded && world.acceptQuest("escort", by: a).succeeded)
        world.creditInteraction(herb, by: a)
        world.creditInteraction(herb, by: a)
        world.creditInteraction(board, by: a)
        var p = try #require(world.questLog(of: a).progress(of: "errands"))
        #expect(p.counts[0] == 2 && p.counts[1] == 1 && p.counts[2] == 2 && p.delivered.isEmpty, "carried, not delivered")
        #expect(world.get(Inventory.self, for: a)?.count(of: "herb") == 2, "gathering gave herbs")
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "errands")?.status == .active, "a delivery to another NPC must be handed over")
        world.creditInteraction(smith, by: a)
        p = try #require(world.questLog(of: a).progress(of: "errands"))
        #expect(p.delivered == [2] && world.get(Inventory.self, for: a)?.count(of: "herb") == 0)
        world.modify(Transform.self, for: a) { $0.position = Vec3(39, 0, 0) }
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "errands")?.counts[3] == 1)
        world.giveItem("potion", to: a)
        let used = world.useItem(at: .bag(0, 0), by: a)
        #expect(used.succeeded, "\(used)")
        world.questEvent("campBurned", by: a, count: 2)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "errands")?.status == .ready, "\(world.questLog(of: a).progress(of: "errands")!)")

        // Escort: reaches the place with the player near; a dead NPC fails it.
        let tobin = world.spawn(Transform(position: Vec3(39, 0, 1)), Name("Tobin"), Health(max: 10))
        let cross = world.spawn(Transform(position: Vec3(60, 0, 0)), Name("Cross"))
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "escort")?.status == .active)
        world.modify(Transform.self, for: tobin) { $0.position = Vec3(59, 0, 0) }
        world.modify(Transform.self, for: a) { $0.position = Vec3(55, 0, 0) }
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "escort")?.status == .ready)
        _ = cross
        world.modify(Transform.self, for: tobin) { $0.position = Vec3(40, 0, 0) }
        #expect(world.abandonQuest("escort", by: a).succeeded && world.acceptQuest("escort", by: a).succeeded)
        world.applyDamage(100, to: tobin)
        world.updateQuests()
        #expect(world.questLog(of: a).progress(of: "escort")?.status == .failed)
        #expect(world.turnInQuest("escort", by: a).failure == .notReady)
    }

    @Test func dailiesAndRepeatablesComeBack() throws {
        let (world, ps) = world(quests: [QuestDefinition(id: "daily", objectives: [QuestObjective(type: .event, event: "e")], daily: true),
                                         QuestDefinition(id: "again", objectives: [QuestObjective(type: .event, event: "e")], repeatable: true)])
        let a = ps[0]
        var now = 86_400.0 * 10 + 100
        world.quests.clock = { now }
        for id in ["daily", "again"] {
            #expect(world.acceptQuest(id, by: a).succeeded)
        }
        world.questEvent("e", by: a)
        #expect(world.turnInQuest("daily", by: a).succeeded && world.turnInQuest("again", by: a).succeeded)
        #expect(world.acceptQuest("again", by: a).succeeded)
        #expect(world.acceptQuest("daily", by: a).failure == .alreadyDone)
        now += 86_400
        #expect(world.acceptQuest("daily", by: a).succeeded)
        #expect(world.questLog(of: a).completed["daily"] == 1)
    }

    @Test func phasedEntitiesAreInvisibleUntargetableAndUnusableOutOfPhase() throws {
        let (world, ps) = world(players: ["a", "b"])
        let (a, b) = (ps[0], ps[1])
        let hunter = world.spawn(Transform(position: Vec3(0, 0, 3)), Name("Brann"), Health(max: 50, team: "hunters"), Interactable(range: 10),
                                 Phase(quest: "wolves", state: .turnedIn))
        let hat = world.spawn(Transform(), Name("Hat"))
        _ = world.setParent(hat, to: hunter)
        let ghost = world.spawn(Transform(position: Vec3(0, 0, 4)), Name("Ghost"), Health(max: 50, team: "wolves"), Phase(flag: "!blessed"))
        #expect(!world.isVisible(hunter, toPlayer: a) && !world.isVisible(hat, toPlayer: a), "children go with the phase")
        #expect(world.isVisible(ghost, toPlayer: a))
        #expect(Set(world.phasedOut(for: a)) == [hunter])
        // Targeting, tab-targeting and casting ignore it.
        #expect(world.setTarget(hunter, for: a) == .gone)
        world.abilities.register(AbilityDefinition(name: "bolt", range: 30), as: "bolt")
        #expect(world.castFailure("bolt", by: a, target: hunter)?.0 == .invalidTarget)
        // Interaction: Engine's system doesn't focus or use it.
        world.add(Interactor(range: 10, maxAngle: 180), to: a)
        #expect(InteractionSystem.bestTarget(for: a, in: world) == nil)
        #expect(InteractionSystem(input: nil).interact(a, with: hunter, in: world) == nil)
        // Turning the quest in phases it in for a only.
        #expect(world.acceptQuest("wolves", by: a).succeeded)
        world.quests.register(QuestDefinition(id: "wolves", title: "Wolf Cull", giver: "Ilsa", objectives: []))
        #expect(world.turnInQuest("wolves", by: a).succeeded)
        #expect(world.isVisible(hunter, toPlayer: a) && !world.isVisible(hunter, toPlayer: b))
        #expect(world.setTarget(hunter, for: a) == nil && world.setTarget(hunter, for: b) == .gone)
        #expect(InteractionSystem.bestTarget(for: a, in: world) == hunter)
        // NPCs (no quest owner) see it; a flag hides the ghost.
        let wolf = world.spawn(Transform(), Name("Wolf"), Health(max: 10, team: "wolves"))
        #expect(world.isVisible(hunter, toPlayer: wolf))
        world.setQuestFlag("blessed", for: b)
        #expect(!world.isVisible(ghost, toPlayer: b) && world.isVisible(ghost, toPlayer: a))
        // A stat formula, and the game's own rules.
        world.add(Phase(requires: "level >= 20"), to: ghost)
        #expect(!world.isVisible(ghost, toPlayer: a))
        world.setBaseStat("level", to: 20, on: a)
        #expect(world.isVisible(ghost, toPlayer: a))
        world.quests.visibilityRules.append { _, entity, _ in entity != ghost }
        #expect(!world.isVisible(ghost, toPlayer: a))
        // Mob aggro ignores players it isn't phased for.
        world.quests.visibilityRules.removeAll()
        let shade = world.spawn(Transform(position: Vec3(0, 0, 1)), Name("Shade"), Health(max: 10, team: "wolves"), MobBehavior(aggroRadius: 20),
                                Phase(quest: "pelts", state: .inLog))
        let behavior = try #require(world.get(MobBehavior.self, for: shade))
        let pulled = world.aggroCandidate(for: shade, behavior)
        #expect(pulled != a && pulled != b, "neither player is in its phase")
        #expect(world.acceptQuest("pelts", by: a).succeeded)
        #expect(world.aggroCandidate(for: shade, behavior) == a)
    }

    @Test func dialogueEventsActOnQuests() throws {
        let (world, ps) = world()
        let a = ps[0]
        let ilsa = world.questEntities("Ilsa")[0]
        let bridge = QuestDialogueBridge(world: world, player: a)
        let accept = try #require(QuestDialogueBridge.action(for: DialogueEvent(name: "quest.accept", args: ["quest": .string("wolves")]), npc: ilsa))
        #expect(bridge.run(accept).succeeded && world.questStatus("wolves", for: a) == .active)
        #expect(bridge.variables()["quest.wolves"] == .text("active") && bridge.variables()["quest.pelts"] == .text("unavailable"))
        let turnIn = try #require(QuestDialogueBridge.action(for: DialogueEvent(name: "quest.turnIn", args: ["quest": .string("wolves"), "choice": .int(0)]), npc: ilsa))
        #expect(turnIn.choice == 0 && bridge.run(turnIn).failure == .notReady)
        #expect(QuestDialogueBridge.action(for: DialogueEvent(name: "openGate"), npc: ilsa) == nil)
    }
}
