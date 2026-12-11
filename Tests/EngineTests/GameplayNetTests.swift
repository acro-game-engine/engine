#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineNet
@testable import EngineScene

/// The networked gameplay bundle (EngineNet/Net/GameplayNet.swift) with its default wiring: a
/// `DedicatedServer` (in process, on a loopback network) makes a `NetGameplayServer` and gives
/// each `--avatars` character an Inventory, Attributes, Caster, Target and Health; a client made
/// the way `GameRunner --connect` makes one (`NetClientMessages` + `NetGameplayClient` from the
/// module) learns its player and plays: target a wolf, cast at it, loot it, equip the sword it
/// dropped, accept and turn in a quest. No module code, no hand-made servers.
@MainActor @Suite(.serialized) struct GameplayNetTests {
    init() { GameplayComponents.register() }

    /// The starting world both sides build (as a networked world or scene would give them).
    static func populate(_ world: World) {
        world.spawn(Transform(position: Vec3(0, 0, 2)), Name("Ranger"))
        world.spawn(Transform(position: Vec3(0, 0, -3)), Name("Wolf"), Health(max: 30, team: "wolves"), LootDropper(table: "Loot/Wolf.loot"))
    }

    /// What the scene's asset files would give the server (registered in code here).
    static func define(_ world: World) {
        world.items.register([ItemDefinition(id: "pelt", name: "Wolf Pelt", stackSize: 20),
                              ItemDefinition(id: "sword", name: "Sword", slot: .oneHand)])
        world.loot.register(LootTable(entries: [.item("pelt"), .item("sword")]), as: "Loot/Wolf.loot")
        world.abilities.register(AbilityDefinition(name: "Fireball", school: "fire", range: 30, effects: [.damage(50)]), as: "Spells/Fireball.ability")
        world.quests.register(QuestDefinition(id: "wolfPelts", title: "Wolf Pelts", giver: "Ranger", objectives: [.kill("Wolf"), .collect("pelt")],
                                              rewards: QuestRewards(xp: 50, money: 10)))
    }

    @MainActor final class Session {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.03), seed: 21)
        let server: DedicatedServer
        let world = DedicatedServer.numberedWorld()
        let client: NetClient
        let messages: NetClientMessages
        let gameplay: NetGameplayClient?
        let clientWorld = DedicatedServer.numberedWorld()

        init(module: GameModule) {
            GameplaySessionWorld.build(world)
            var options = DedicatedServerOptions()
            options.healthPort = nil
            options.avatars = true
            options.insecureDevelopment = true
            server = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: "Gameplay",
                                     log: ServerLog(format: .json, write: { _ in }),
                                     protocolVersion: module.netProtocolVersion ?? 1, registerMessages: module.registerServerMessages,
                                     gameplay: module.gameplayServerConfiguration())
            GameplayNetTests.define(world)
            // The client, as GameRunner --connect makes it (NetRun.makeClient / makeMessages / makeGameplay).
            GameplaySessionWorld.build(clientWorld)
            DedicatedServer.markReplicated(clientWorld)
            let serverID = (server.net.transport as! LoopbackTransport).id
            client = NetClient(world: clientWorld, transport: network.makeEndpoint(), server: serverID, security: .insecureDevelopment, salt: 7)
            messages = NetClientMessages(client: client, protocolVersion: module.netProtocolVersion ?? 1)
            module.registerClientMessages?(messages)
            let configuration = module.gameplayClientConfiguration()
            gameplay = configuration.services.isEmpty ? nil : NetGameplayClient(messages: messages, world: clientWorld, configuration: configuration)
        }

        /// One server tick and one client frame (20 Hz), as GameRunner's loops run them.
        func tick() {
            network.now = server.time
            server.step()
            client.update(dt: 1 / server.options.tickRate)
            _ = messages.update()
            gameplay?.update()
        }

        @discardableResult
        func run(until condition: () -> Bool, seconds: Double = 5) -> Bool {
            var ticks = 0
            while !condition(), Double(ticks) < seconds * server.options.tickRate {
                tick()
                ticks += 1
            }
            return condition()
        }

        func entity(named name: String) -> Entity? {
            var found: Entity?
            world.query(Name.self) { entity, n in if n.value == name, found == nil { found = entity } }
            return found
        }
    }

    @Test func aGameRunnerClientTargetsCastsLootsEquipsAndQuestsThroughTheDefaultWiring() throws {
        let session = Session(module: GameModule())  // an old-style module: no netGameplay call
        let server = session.server
        let gameplay = try #require(server.gameplay, "the server made the gameplay services by default")
        #expect(gameplay.services == .all && gameplay.abilities != nil && gameplay.quests != nil && gameplay.vendors != nil)
        #expect(server.world.items.store is MemoryGameStore && server.world.quests.store === server.world.items.store,
                "no --database or --save-slot: one memory store (with transactions)")
        #expect(server.world.systemNames(in: .update).contains(GameplaySystems.abilitiesSystemName), "the gameplay systems were added")
        let me = try #require(session.gameplay)

        // Connect: the avatar gets the components the services need, and the client learns it.
        #expect(session.run { me.player != nil })
        let avatar = try #require(server.avatars.values.first)
        let world = server.world
        #expect(world.get(Inventory.self, for: avatar)?.owner == "client-1")
        #expect(world.has(Attributes.self, for: avatar) && world.get(Caster.self, for: avatar)?.player == true)
        #expect(world.has(Target.self, for: avatar) && world.get(Health.self, for: avatar)?.team == "players")
        #expect(me.playerID == world.id(of: avatar))
        #expect(session.run { me.inventory?.inventory != nil }, "the owner gets its inventory")

        let ranger = try #require(session.entity(named: "Ranger")), wolf = try #require(session.entity(named: "Wolf"))
        let rangerID = try #require(world.ensureID(of: ranger)), wolfID = try #require(world.ensureID(of: wolf))
        let quests = try #require(me.quests)

        // Accept the quest from the Ranger.
        let accept = quests.accept("wolfPelts", from: rangerID)
        #expect(session.run { quests.replies[accept] != nil })
        #expect(quests.replies[accept]?.accepted == true, "\(String(describing: quests.replies[accept]))")
        #expect(quests.progress(of: "wolfPelts")?.status == .active)

        // Target the wolf (selected on the client at once, set on the server).
        let clientWolf = try #require(session.clientWorld.entity(for: wolfID))
        #expect(me.targets?.setTarget(clientWolf) == nil)
        #expect(session.run { world.target(of: avatar) == wolf })

        // Cast: the server checks and casts; the wolf dies and drops its loot.
        var castReply: CastReply?
        me.abilities?.onReply = { reply, _ in castReply = reply }
        me.abilities?.cast("Spells/Fireball.ability", target: clientWolf)
        #expect(session.run { castReply != nil })
        #expect(castReply?.accepted == true, "\(String(describing: castReply))")
        #expect(session.run { world.get(Health.self, for: wolf)?.dead == true })
        #expect(session.run { quests.progress(of: "wolfPelts")?.counts.first == 1 }, "kill credit reached the client's log")

        // Loot: open the corpse's window, take both items.
        let loot = try #require(me.loot), inventory = try #require(me.inventory)
        loot.open(wolfID)
        #expect(session.run { loot.window?.corpse == wolfID && loot.window?.items.count == 2 })
        for _ in 0..<2 {
            let item = try #require(loot.window?.items.first)
            var done = false
            let request = inventory.loot(from: wolfID, index: Int(item.index), expect: item.item.id)
            inventory.onReply = { reply, _ in if reply.request == request { done = reply.accepted } }
            #expect(session.run { done })
        }
        #expect(session.run { inventory.inventory?.count(of: "sword") == 1 && inventory.inventory?.count(of: "pelt") == 1 })

        // Equip the sword from the client's mirror.
        let sword = try #require(inventory.inventory?.allItems.first { $0.item.item == "sword" })
        var equipped = false
        let equip = inventory.equip(from: sword.location)
        inventory.onReply = { reply, _ in if reply.request == equip { equipped = reply.accepted } }
        #expect(session.run { equipped })
        #expect(world.get(Inventory.self, for: avatar)?.equipment["mainHand"]?.item == "sword")
        #expect(inventory.inventory?.equipment["mainHand"]?.item == "sword", "the mirror shows it")

        // Turn the quest in: the pelt is collected, the reward paid.
        #expect(quests.progress(of: "wolfPelts")?.status == .ready)
        let turnIn = quests.turnIn("wolfPelts", at: rangerID)
        #expect(session.run { quests.replies[turnIn] != nil })
        #expect(quests.replies[turnIn]?.accepted == true, "\(String(describing: quests.replies[turnIn]))")
        #expect(world.questRecord("client-1").completed["wolfPelts"] == 1)
        #expect(session.run { quests.record?.completed["wolfPelts"] == 1 && inventory.inventory?.money == 10 })
        #expect(world.get(Attributes.self, for: avatar)?.base["xp"] == 50)
        #expect((world.items.store as? MemoryGameStore)?.state.inventories["client-1"]?.money == 10, "every change went through the store")

        // Leaving unloads the record; the store keeps it.
        session.client.disconnect()
        session.run(until: { server.avatars.isEmpty }, seconds: 1)
        #expect(world.quests.players["client-1"] == nil)
        #expect((world.quests.store as? MemoryGameStore)?.state.quests["client-1"]?.completed["wolfPelts"] == 1)
        // The character was loaded on connect and saved on disconnect (its xp in the turn-in's transaction).
        #expect((world.characters.store as? MemoryGameStore)?.state.characters["client-1"]?.base["xp"] == 50)
    }

    @Test func aModuleCanCustomizeOrOptOut() throws {
        // Fewer services, its own stores and starting kit.
        let custom = GameModule()
        let store = MemoryInventoryStore()
        custom.netGameplay(server: { config in
            config.services = [.inventory, .quests]
            config.inventoryStore = store
            config.playerInventory = Inventory(backpackSize: 4, bagSlotCount: 0, money: 7)
        }, client: { $0.services = [.inventory, .quests] })
        let session = Session(module: custom)
        let gameplay = try #require(session.server.gameplay)
        #expect(gameplay.services == [.inventory, .quests] && gameplay.abilities == nil && gameplay.inventory != nil)
        #expect(session.server.world.items.store === store)
        #expect(session.run { session.gameplay?.inventory?.inventory != nil })
        #expect(session.gameplay?.inventory?.inventory?.money == 7 && session.gameplay?.abilities == nil)

        // Opting out: no services on either side, the avatar stays bare.
        let none = GameModule()
        none.netGameplay(server: { $0.services = [] }, client: { $0.services = [] })
        let bare = Session(module: none)
        #expect(bare.server.gameplay == nil && bare.gameplay == nil)
        bare.run(until: { !bare.server.avatars.isEmpty }, seconds: 1)
        let avatar = try #require(bare.server.avatars.values.first)
        #expect(!bare.server.world.has(Inventory.self, for: avatar))

        // --no-gameplay turns it off whatever the module says.
        var options = DedicatedServerOptions()
        var flags = ["--no-gameplay"][...]
        #expect(try options.apply(flag: flags.removeFirst()) { "" })
        #expect(!options.gameplay)
    }
}

/// Builds the shared starting world on either side.
@MainActor enum GameplaySessionWorld {
    static func build(_ world: World) {
        GameplayNetTests.populate(world)
        world.assignsEntityIDs = false
    }
}
#endif
