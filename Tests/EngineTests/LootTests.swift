import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineScene

/// Loot tables, corpse loot, group loot modes and vendors (ACRO_NEEDS 11):
/// EngineScene/Gameplay/Loot. Networking is in LootNetTests.
@MainActor @Suite struct LootTests {
    init() { GameplayComponents.register() }

    static let definitions: [ItemDefinition] = [
        ItemDefinition(id: "pelt", name: "Wolf Pelt", quality: .poor, stackSize: 20, sellPrice: 3),
        ItemDefinition(id: "cloth", name: "Linen", stackSize: 20, sellPrice: 1),
        ItemDefinition(id: "token", name: "Badge", stackSize: 50),
        ItemDefinition(id: "sword", name: "Sword", quality: .uncommon, slot: .oneHand, durability: 40, sellPrice: 25),
        ItemDefinition(id: "axe", name: "Axe of Kings", quality: .epic, slot: .twoHand, sellPrice: 500, classes: ["warrior"]),
        ItemDefinition(id: "staff", name: "Staff", quality: .rare, slot: .twoHand, sellPrice: 90, classes: ["mage"]),
        ItemDefinition(id: "tusk", name: "Ogre Tusk", stackSize: 10),
        ItemDefinition(id: "helm", name: "Helm", quality: .common, slot: .head, durability: 30, sellPrice: 12),
        ItemDefinition(id: "potion", name: "Potion", stackSize: 20, sellPrice: 2),
    ]

    func makeWorld() -> World {
        let world = World()
        world.items.register(Self.definitions)
        world.items.lootRange = 0
        return world
    }

    @discardableResult
    func makePlayer(_ world: World, _ owner: String, class characterClass: String = "warrior", level: Float = 10, money: Int = 0,
                    backpack: Int = 8) -> Entity {
        world.spawn(Transform(), Name(owner), Health(max: 100, team: "players"),
                    Attributes(stats: [StatDefinition(name: "level", base: level), StatDefinition(name: "strength", base: 12)]),
                    Inventory(owner: owner, backpackSize: backpack, bagSlotCount: 0, characterClass: characterClass, money: money))
    }

    func inventory(_ world: World, _ e: Entity) -> Inventory { world.get(Inventory.self, for: e)! }

    // MARK: Format

    @Test func fileFormatDecodesRangesNestingAndConditionsAndWritesWithoutDefaults() throws {
        let json = """
        {"name": "Ogre", "money": "50-120", "rolls": 2, "entries": [
          {"item": "pelt", "chance": 60, "count": "1-3"},
          {"pick": 1, "chance": 25, "entries": [{"item": "sword", "weight": 3}, {"item": "helm"}, {"weight": 2}]},
          {"table": "Loot/Common.loot"},
          {"item": "tusk", "quest": "tusks", "count": {"min": 1, "max": 2}},
          {"item": "axe", "chance": 5, "classes": "warrior, paladin", "level": "20-30", "requires": "strength >= 10"},
          {"money": 7}
        ]}
        """
        let table = try LootTable.decode(Data(json.utf8))
        #expect(table.name == "Ogre" && table.rolls == 2 && table.money == LootRange(50, 120))
        #expect(table.entries[0].count == LootRange(1, 3) && table.entries[0].chance == 60)
        #expect(table.entries[1].pick == 1 && table.entries[1].entries[0].weight == 3)
        #expect(table.entries[1].summary == "25% · one of 3" && table.entries[1].entries[2].summary == "nothing · weight 2")
        #expect(table.entries[3].isPersonal && table.entries[3].count == LootRange(1, 2))
        #expect(table.entries[4].classes == ["warrior", "paladin"] && table.entries[4].level == LootRange(20, 30))
        #expect(table.entries[5].money == LootRange(7))
        // Round trip, without defaults.
        let written = String(decoding: try table.fileData(), as: UTF8.self)
        #expect(!written.contains("\"chance\" : 100") && !written.contains("\"weight\" : 1,") && written.contains("\"50-120\""))
        #expect(try LootTable.decode(Data(written.utf8)) == table)
        #expect(table.problems(path: "Loot/Ogre.loot").isEmpty, "\(table.problems())")
        #expect(table.itemIDs == ["pelt", "sword", "helm", "tusk", "axe"] && table.tableReferences == ["Loot/Common.loot"])

        let bad = LootTable(rolls: 0, entries: [LootEntry(item: "pelt", table: "Self.loot", chance: 140, count: LootRange(3, 1)),
                                                 .group(pick: 1, [LootEntry(item: "x", chance: 50, weight: -1)]),
                                                 LootEntry(item: "nope", requires: "strength >>")])
        let problems = bad.problems(exists: { _ in false }, path: "Self.loot", items: { Self.definitions.map(\.id).contains($0) })
        for expected in ["rolls is 0", "give one of item", "outside 0-100", "min is above max", "refers to itself", "isn't in the project",
                         "isn't rolled inside a pick group", "weight is negative", "no entry has a weight", "doesn't parse", "no item 'nope'"] {
            #expect(problems.contains { $0.contains(expected) }, "missing '\(expected)' in \(problems)")
        }
    }

    // MARK: Rolling

    @Test func previewDropRatesMatchChancesWeightsCountsAndReferences() {
        var random = LootRandom(seed: 3)
        let common = LootTable(entries: [.item("cloth", count: LootRange(2, 4))])
        let table = LootTable(entries: [
            .item("pelt", chance: 60, count: LootRange(1, 3)),
            .group(pick: 1, chance: 50, [.item("sword", weight: 3), .item("helm", weight: 1)]),
            LootEntry(table: "Loot/Common.loot", chance: 20),
        ], money: LootRange(10, 20), moneyChance: 40)
        let resolve: (String) -> LootTable? = { $0 == "Loot/Common.loot" ? common : nil }
        let preview = table.simulate(rolls: 20_000, seed: 9, resolve: resolve)
        func rate(_ item: String) -> Double { preview.items.first { $0.item == item }?.rate ?? 0 }
        #expect(abs(rate("pelt") - 0.60) < 0.015)
        #expect(abs(rate("sword") - 0.375) < 0.015, "half the time, then 3 in 4")
        #expect(abs(rate("helm") - 0.125) < 0.01)
        #expect(abs(rate("cloth") - 0.20) < 0.01, "a referenced table")
        #expect(abs(preview.moneyRate - 0.40) < 0.015 && preview.averageMoney >= 10 && preview.averageMoney <= 20)
        let pelt = preview.items.first { $0.item == "pelt" }!
        #expect(pelt.minCount == 1 && pelt.maxCount == 3 && abs(pelt.averageCount - 2) < 0.05)
        let cloth = preview.items.first { $0.item == "cloth" }!
        #expect(cloth.minCount == 2 && cloth.maxCount == 4)
        #expect(abs(preview.emptyRate - 0.4 * 0.5 * 0.8 * 0.6) < 0.015)
        #expect(preview.lines.first?.hasPrefix("pelt 6") == true)
        // A self-referencing table stops at the depth limit instead of looping forever.
        let loop = LootTable(entries: [.item("cloth"), LootEntry(table: "Loop.loot")])
        let drop = loop.roll(random: &random, resolve: { _ in loop })
        #expect(drop.items.first?.count == LootTable.maxDepth + 1)
    }

    @Test func conditionsCheckLevelClassStatsQuestsAndFlagsAndPersonalEntriesSplitFromShared() {
        var random = LootRandom(seed: 1)
        let table = LootTable(entries: [
            LootEntry(item: "axe", classes: ["warrior"]),
            LootEntry(item: "staff", classes: ["mage"]),
            LootEntry(item: "sword", level: LootRange(1, 5)),
            LootEntry(item: "helm", requires: "strength >= 15"),
            LootEntry(item: "tusk", quest: "tusks"),
            LootEntry(item: "potion", flag: "alchemist"),
            .group(pick: 1, [LootEntry(item: "cloth", classes: ["mage"]), LootEntry(item: "pelt", classes: ["warrior"])]),
        ])
        let warrior = LootLooter(level: 10, characterClass: "Warrior", stats: ["strength": 12], quests: ["tusks"])
        let items = Set(table.roll(for: warrior, random: &random).items.map(\.item))
        #expect(items == ["axe", "tusk", "pelt"], "\(items)")
        let shared = Set(table.roll(for: warrior, pass: .shared, random: &random).items.map(\.item))
        #expect(shared == ["axe", "pelt"], "per-player entries aren't shared")
        let personal = Set(table.roll(for: warrior, pass: .personal, random: &random).items.map(\.item))
        #expect(personal == ["tusk"])
        let mage = LootLooter(level: 3, characterClass: "mage", stats: ["strength": 20], flags: ["alchemist"])
        #expect(Set(table.roll(for: mage, random: &random).items.map(\.item)) == ["staff", "sword", "helm", "potion", "cloth"])
        #expect(Set(table.roll(for: .anyone, pass: .shared, random: &random).items.map(\.item)).isSuperset(of: ["axe", "staff", "sword", "helm", "potion"]))
    }

    // MARK: Corpses

    func makeMob(_ world: World, table: String = "boss") -> Entity {
        world.spawn(Transform(position: Vec3(0, 0, 2)), Name("Ogre"), Health(max: 50, team: "mobs"), LootDropper(table: table))
    }

    func kill(_ world: World, _ mob: Entity, by player: Entity) {
        world.applyDamage(10, to: mob, from: player)
        world.updateLoot(dt: 0.1)
        world.applyDamage(1000, to: mob, from: player)
        world.updateLoot(dt: 0.1)
    }

    @Test func corpseLootGoesToTheTaggerWithQuestDropsOnlyForQuestHoldersAndMoney() {
        let world = makeWorld()
        world.loot.register(LootTable(entries: [.item("pelt", count: LootRange(2)), LootEntry(item: "tusk", quest: "tusks")], money: LootRange(30)),
                            as: "boss")
        world.loot.hasQuest = { world, entity, quest in quest == "tusks" && world.get(Inventory.self, for: entity)?.owner == "ann" }
        let ann = makePlayer(world, "ann"), bob = makePlayer(world, "bob")
        let mob = makeMob(world)
        world.applyDamage(5, to: mob, from: ann)
        world.applyDamage(5, to: mob, from: bob)
        world.updateLoot(dt: 0.1)
        #expect(world.get(LootDropper.self, for: mob)?.tagger == "ann", "the first hit tags it")
        #expect(world.lootItem(from: mob, by: ann).failure == .cannotLoot, "alive")
        world.applyDamage(1000, to: mob, from: bob)
        world.updateLoot(dt: 0.1)
        let loot = world.get(Loot.self, for: mob)!
        #expect(loot.items.map(\.item) == ["pelt"] && loot.money == 30 && loot.looters == ["ann"])
        #expect(loot.personal["ann"]?.map(\.item) == ["tusk"] && loot.personal["bob"] == nil, "quest drops only for quest holders")
        #expect(loot.view(for: "ann").count == 2 && loot.view(for: "bob").count == 1)
        #expect(world.lootItem(from: mob, index: 0, by: bob).failure == .cannotLoot, "bob didn't tag it")
        #expect(world.lootMoney(from: mob, by: bob).failure == .cannotLoot)
        #expect(world.lootItem(from: mob, index: 1, by: ann).succeeded, "ann takes her tusk (index after the shared items)")
        #expect(inventory(world, ann).count(of: "tusk") == 1)
        let money = world.lootMoney(from: mob, by: ann)
        #expect(money.succeeded && money.money == 30 && inventory(world, ann).money == 30)
        #expect(world.lootItem(from: mob, index: 0, by: ann).succeeded)
        #expect(world.get(Loot.self, for: mob)?.isEmpty == true)
        // Once only: the corpse doesn't roll again.
        world.updateLoot(dt: 0.1)
        #expect(world.get(Loot.self, for: mob)?.isEmpty == true)
    }

    @Test func mobsRollLootFromTheMobDeathHookWithTheirTapper() {
        let world = makeWorld()
        world.addGameplay(input: nil)
        world.items.register(Self.definitions)
        world.loot.register(LootTable(entries: [.item("pelt")], money: LootRange(9)), as: "boss")
        let ann = makePlayer(world, "ann"), bob = makePlayer(world, "bob")
        let wolf = world.spawn(Transform(position: Vec3(0, 0, 3)), Name("Wolf"), Health(max: 100, team: "wolves"),
                               MobBehavior(aggroRadius: 1), LootDropper(table: "boss"))
        var hooked: [Entity?] = []
        world.mobs.onDeath = { _, _, tapper in hooked.append(tapper) }  // a game's own hook still runs
        world.update(dt: 1.0 / 30)
        world.applyDamage(5, to: wolf, from: bob)
        world.update(dt: 1.0 / 30)
        world.applyDamage(5, to: wolf, from: ann)
        world.update(dt: 1.0 / 30)
        #expect(world.get(LootDropper.self, for: wolf)?.tagger == "bob", "the mob's tapper")
        world.applyDamage(1000, to: wolf, from: ann)
        world.update(dt: 1.0 / 30)
        #expect(hooked == [bob])
        let loot = world.get(Loot.self, for: wolf)
        #expect(loot?.looters == ["bob"] && loot?.items.map(\.item) == ["pelt"] && loot?.money == 9)
        #expect(world.loot.stats.corpsesFilled == 1)
    }

    @Test func groupModesFreeForAllRoundRobinAndMasterLooter() {
        let world = makeWorld()
        world.loot.register(LootTable(entries: [.item("pelt"), .item("sword")], money: LootRange(10)), as: "boss")
        let a = makePlayer(world, "a"), b = makePlayer(world, "b"), c = makePlayer(world, "c")
        // Free for all: everyone takes anything; money splits (the looter gets the remainder).
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b", "c"], mode: .freeForAll))
        let m1 = makeMob(world)
        kill(world, m1, by: a)
        #expect(world.get(Loot.self, for: m1)?.looters == ["a", "b", "c"] && world.get(Loot.self, for: m1)?.locked.isEmpty == true)
        #expect(world.lootItem(from: m1, index: 1, by: c).succeeded && inventory(world, c).count(of: "sword") == 1)
        #expect(world.lootMoney(from: m1, by: b).money == 4)
        #expect(inventory(world, a).money == 3 && inventory(world, b).money == 4 && inventory(world, c).money == 3)
        // Round robin: each corpse goes to the next member; items at the threshold are rolled for.
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b", "c"], mode: .roundRobin, threshold: .uncommon))
        var turns: [String] = []
        for _ in 0..<3 {
            let mob = makeMob(world)
            kill(world, mob, by: a)
            turns += world.get(Loot.self, for: mob)!.looters
            #expect(world.get(Loot.self, for: mob)!.locked.count == 1, "the sword is rolled for")
        }
        #expect(turns == ["a", "b", "c"])
        #expect(world.loot.rolls.count == 3)
        // Master looter: the sword waits for the master; the pelt is free.
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b", "c"], mode: .masterLooter, threshold: .uncommon, masterLooter: "b"))
        let m2 = makeMob(world)
        kill(world, m2, by: c)
        #expect(world.lootItem(from: m2, index: 1, by: b).failure == .cannotLoot, "locked for the master looter")
        #expect(world.assignLoot(from: m2, index: 1, to: "c", by: a).failure == .cannotRoll, "only the master")
        #expect(world.assignLoot(from: m2, index: 1, to: "zed", by: b).failure == .cannotLoot, "not in the group")
        let swords = inventory(world, c).count(of: "sword")
        #expect(world.assignLoot(from: m2, index: 1, to: "c", by: b).succeeded)
        #expect(inventory(world, c).count(of: "sword") == swords + 1)
        #expect(world.loot.events.last?.kind == .assigned)
    }

    @Test func needBeatsGreedTimeoutsPassAndAllPassedFreesTheItem() {
        let world = makeWorld()
        world.loot.register(LootTable(entries: [.item("axe"), .item("staff"), .item("pelt")]), as: "boss")
        world.loot.rollTimeout = 30
        let a = makePlayer(world, "a"), b = makePlayer(world, "b", class: "mage"), c = makePlayer(world, "c")
        world.setLootGroup(LootGroup(id: "g", members: ["a", "b", "c"], mode: .needBeforeGreed, threshold: .rare))
        let mob = makeMob(world)
        kill(world, mob, by: b)
        let rolls = world.loot.rolls.values.sorted { $0.id < $1.id }
        #expect(rolls.map(\.item) == ["axe", "staff"], "the pelt is below the threshold")
        let axe = rolls[0].id, staff = rolls[1].id
        #expect(world.lootItem(from: mob, index: 0, by: a).failure == .cannotLoot, "being rolled for")
        #expect(world.chooseLoot(roll: axe, .need, by: b).failure == .cannotRoll, "a mage can't need a warrior axe")
        #expect(world.chooseLoot(roll: axe, .greed, by: b).succeeded)
        #expect(world.chooseLoot(roll: axe, .greed, by: b).failure == .cannotRoll, "one choice each")
        #expect(world.chooseLoot(roll: axe, .need, by: c).succeeded)
        #expect(world.loot.rolls[axe] != nil, "a hasn't chosen")
        // Time runs out: a passes, c's need beats b's greed.
        world.updateLoot(dt: 31)
        #expect(world.loot.rolls.isEmpty, "both rolls timed out")
        #expect(inventory(world, c).count(of: "axe") == 1 && inventory(world, b).count(of: "axe") == 0)
        let axeEvents = world.loot.events.filter { $0.roll == axe }
        #expect(axeEvents.contains { $0.kind == .choice && $0.player == "a" && $0.choice == .pass && $0.timedOut })
        #expect(axeEvents.filter { $0.kind == .rolled }.allSatisfy { $0.player == "c" }, "only the needers roll")
        #expect(axeEvents.last?.kind == .won && axeEvents.last?.player == "c")
        // Nobody chose on the staff: everyone passed, so it is free for the group.
        #expect(world.loot.events.last { $0.roll == staff }?.kind == .allPassed)
        let loot = world.get(Loot.self, for: mob)!
        #expect(loot.items.map(\.item) == ["staff", "pelt"] && loot.locked.isEmpty)
        #expect(world.lootItem(from: mob, index: 0, by: a).succeeded)
        #expect(world.loot.stats.rollsWon == 1 && world.loot.stats.rollsPassed == 1 && world.loot.stats.rollsTimedOut == 2)
    }

    // MARK: Vendors

    func makeVendor(_ world: World) -> Entity {
        world.vendors.register(VendorDefinition(name: "Smith", items: [
            VendorItem(item: "sword", price: 100),
            VendorItem(item: "potion", price: 5, count: 5),
            VendorItem(item: "helm", price: 40, stock: 2, restock: 60),
            VendorItem(item: "axe", price: 10, cost: [ItemGrant("token", count: 3)]),
        ], buyback: 3, repairs: true, repairCost: 2, sellRate: 1), as: "smith.vendor")
        return world.spawn(Transform(position: Vec3(1, 0, 0)), Name("Smith"), Vendor(file: "smith.vendor"))
    }

    @Test func vendorsSellBuyBuybackRepairAndRestockWithMoneyAndItemCosts() throws {
        let world = makeWorld()
        let vendor = makeVendor(world)
        let hero = makePlayer(world, "hero", money: 300)
        #expect(world.buyFromVendor(vendor, index: 0, by: hero).money == -100)
        #expect(inventory(world, hero).money == 200 && inventory(world, hero).count(of: "sword") == 1)
        #expect(world.buyFromVendor(vendor, index: 1, quantity: 2, by: hero).succeeded)
        #expect(inventory(world, hero).count(of: "potion") == 10 && inventory(world, hero).money == 190)
        #expect(world.buyFromVendor(vendor, index: 0, expect: "helm", by: hero).failure == .staleItem)
        // Limited stock, then a restock after 60 s.
        #expect(world.buyFromVendor(vendor, index: 2, quantity: 3, by: hero).failure == .outOfStock)
        #expect(world.buyFromVendor(vendor, index: 2, quantity: 2, by: hero).succeeded)
        #expect(world.vendorOffers(of: vendor)[2].left == 0 && world.vendorOffers(of: vendor)[2].restockIn == 60)
        #expect(world.buyFromVendor(vendor, index: 2, by: hero).failure == .outOfStock)
        world.updateVendors(dt: 61)
        #expect(world.vendorOffers(of: vendor)[2].left == 2)
        // Item costs: tokens.
        #expect(world.buyFromVendor(vendor, index: 3, by: hero).failure == .notEnoughMoney)
        world.giveItem("token", count: 4, to: hero)
        #expect(world.buyFromVendor(vendor, index: 3, by: hero).succeeded)
        #expect(inventory(world, hero).count(of: "token") == 1 && inventory(world, hero).count(of: "axe") == 1)
        // Not enough money: nothing changes.
        let before = inventory(world, hero)
        #expect(world.buyFromVendor(vendor, index: 0, quantity: 5, by: hero).failure == .notEnoughMoney)
        #expect(inventory(world, hero) == before)
        // Sell the sword for its sellPrice; buy it back (same instance) for the same.
        let sword = try #require(inventory(world, hero).allItems.first { $0.item.item == "sword" })
        let sold = world.sellToVendor(vendor, at: sword.location, by: hero)
        #expect(sold.money == 25 && inventory(world, hero).count(of: "sword") == 0)
        #expect(world.vendorBuyback(for: hero).map(\.item.id) == [sword.item.id])
        #expect(world.sellToVendor(vendor, at: inventory(world, hero).allItems.first { $0.item.item == "token" }!.location, by: hero).failure == .cannotSell)
        let money = inventory(world, hero).money
        #expect(world.buyBack(from: vendor, index: 0, by: hero).money == -25)
        #expect(inventory(world, hero).money == money - 25 && inventory(world, hero).allItems.contains { $0.item.id == sword.item.id })
        // A buyback list keeps the last 3; older ones are gone.
        for _ in 0..<4 {
            let potion = inventory(world, hero).allItems.first { $0.item.item == "potion" }!
            #expect(world.sellToVendor(vendor, at: potion.location, count: 1, by: hero).money == 2)
        }
        #expect(world.vendorBuyback(for: hero).count == 3 && world.vendors.stats.discarded["potion"] == 1)
        // Repair: 2 per missing point.
        world.equipItem(from: inventory(world, hero).allItems.first { $0.item.item == "helm" }!.location, in: hero)
        world.damageEquipment(5, of: hero)
        #expect(world.repairCost(of: hero, at: vendor) == 10)
        #expect(world.repairAtVendor(vendor, by: hero).money == -10)
        #expect(inventory(world, hero).equipment["head"]?.durability == 30)
        #expect(world.repairAtVendor(vendor, by: hero).failure == .noItem, "nothing to repair")
        // Out of range.
        world.vendors.register(VendorDefinition(items: [VendorItem(item: "pelt", price: 1)], range: 2), as: "far.vendor")
        let far = world.spawn(Transform(position: Vec3(10, 0, 0)), Vendor(file: "far.vendor"))
        #expect(world.buyFromVendor(far, index: 0, by: hero).failure == .tooFar)
    }

    @Test func fuzzedVendorTradesConserveItemsAndMoney() {
        let world = makeWorld()
        let vendor = makeVendor(world)
        let start = 5_000
        let hero = makePlayer(world, "hero", money: start, backpack: 10)
        world.giveItem("token", count: 30, to: hero)
        var random = LootRandom(seed: 42)
        func pick(_ n: Int) -> Int { Int(random.next() % UInt64(max(1, n))) }
        var accepted = 0
        for step in 0..<5_000 {
            let inv = inventory(world, hero)
            let items = inv.allItems
            switch pick(6) {
            case 0, 1:
                if world.buyFromVendor(vendor, index: pick(5) - (pick(10) == 0 ? 1 : 0), quantity: 1 + pick(3), by: hero).succeeded { accepted += 1 }
            case 2, 3:
                let location = items.isEmpty || pick(8) == 0 ? ItemLocation.bag(0, pick(12)) : items[pick(items.count)].location
                if world.sellToVendor(vendor, at: location, count: pick(3) == 0 ? 1 : nil, by: hero).succeeded { accepted += 1 }
            case 4:
                let list = world.vendorBuyback(for: hero)
                if world.buyBack(from: vendor, index: pick(list.count + 1), expect: pick(10) == 0 ? 999 : nil, by: hero).succeeded { accepted += 1 }
            default:
                if pick(2) == 0 { world.damageEquipment(3, of: hero) } else if world.repairAtVendor(vendor, by: hero).succeeded { accepted += 1 }
                if let helm = items.first(where: { $0.item.item == "helm" && !$0.location.isEquipment }) { world.equipItem(from: helm.location, in: hero) }
            }
            if step % 500 == 0 { world.updateVendors(dt: 30) }
            // Conservation after every step.
            let now = inventory(world, hero)
            let s = world.vendors.stats
            #expect(now.money == start - s.moneyIn + s.moneyOut, "money at step \(step)")
            #expect(now.money >= 0)
            let buyback = world.vendorBuyback(for: hero)
            for item in ["sword", "potion", "helm", "axe", "token"] {
                let held = now.count(of: item) + buyback.filter { $0.item.item == item }.reduce(0) { $0 + $1.item.count }
                let expected = (item == "token" ? 30 : 0) + (s.bought[item] ?? 0) - (s.costTaken[item] ?? 0) - (s.discarded[item] ?? 0)
                #expect(held == expected, "\(item) at step \(step): \(held) vs \(expected)")
            }
            let ids = now.allItems.map(\.item.id) + buyback.map(\.item.id)
            #expect(Set(ids).count == ids.count, "instance ids unique at step \(step)")
        }
        #expect(accepted > 1_000, "\(accepted) trades went through")
        #expect(world.vendors.stats.purchases > 200 && world.vendors.stats.sales > 200 && world.vendors.stats.buybacks > 50)
    }
}
