import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineScene

/// Items, inventories and equipment (ACRO_NEEDS 10): EngineScene/Gameplay/Items and the item
/// table (EngineAssets/Assets/ItemTable.swift). Networking is in InventoryNetTests.
@MainActor @Suite struct InventoryTests {
    init() { GameplayComponents.register() }

    static let definitions: [ItemDefinition] = [
        ItemDefinition(id: "sword", name: "Sword", slot: .oneHand, stats: [ItemStat("strength", 10), ItemStat("attackPower", 15)], bind: .equip, durability: 20),
        ItemDefinition(id: "dagger", name: "Dagger", slot: .oneHand, stats: [ItemStat("agility", 5)]),
        ItemDefinition(id: "axe", name: "Great Axe", slot: .twoHand, stats: [ItemStat("strength", 20)], level: 10),
        ItemDefinition(id: "shield", name: "Shield", slot: .offHand, stats: [ItemStat("armor", 30)]),
        ItemDefinition(id: "robe", name: "Robe", slot: .chest, classes: ["mage"]),
        ItemDefinition(id: "belt", name: "Belt of Might", slot: .waist, requires: "strength >= 15"),
        ItemDefinition(id: "ring", name: "Ring", slot: .finger, bind: .pickup, unique: true),
        ItemDefinition(id: "potion", name: "Potion", stackSize: 20, useAbility: "heal"),
        ItemDefinition(id: "cloth", name: "Cloth", stackSize: 10),
        ItemDefinition(id: "bag", name: "Bag", slot: .bag, bagSlots: 4),
        ItemDefinition(id: "bigBag", name: "Big Bag", slot: .bag, bagSlots: 8),
    ]

    func makeWorld(store: (any InventoryStore)? = nil) -> World {
        let world = World()
        world.items.register(Self.definitions)
        world.items.store = store
        world.abilities.register(AbilityDefinition(name: "Heal", targeting: AbilityTargeting(type: .caster), effects: [.heal(10)]), as: "heal")
        return world
    }

    func makeHero(_ world: World, backpack: Int = 4, owner: String = "hero") -> Entity {
        world.spawn(Transform(), Name("Hero"), Health(max: 100, team: "players"),
                    Attributes(stats: [StatDefinition(name: "level", base: 5), StatDefinition(name: "strength", base: 10),
                                       StatDefinition(name: "attackPower", base: 0, formula: "strength * 2"),
                                       StatDefinition(name: "agility", base: 0), StatDefinition(name: "armor", base: 0)]),
                    Inventory(owner: owner, backpackSize: backpack, bagSlotCount: 2, characterClass: "warrior"))
    }

    func inventory(_ world: World, _ e: Entity) -> Inventory { world.get(Inventory.self, for: e)! }

    @Test func grantsStackSplitByStackSizeBindAndRefuseUniqueAndFullAtomically() {
        let world = makeWorld()
        let hero = makeHero(world)
        #expect(world.giveItem("cloth", count: 25, to: hero).placed == [.bag(0, 0), .bag(0, 1), .bag(0, 2)])
        #expect(inventory(world, hero).count(of: "cloth") == 25)
        // A partial stack fills first.
        #expect(world.giveItem("cloth", count: 3, to: hero).succeeded)
        #expect(inventory(world, hero).item(at: .bag(0, 2))?.count == 8)
        let ring = world.giveItem("ring", to: hero)
        #expect(ring.succeeded && inventory(world, hero).item(at: .bag(0, 3))?.boundTo == "hero", "bind on pickup")
        #expect(world.giveItem("ring", to: hero).failure == .unique)
        // Full: nothing of the grant is placed, even the part that would fit on a stack.
        let before = inventory(world, hero)
        let full = world.grantItems([ItemGrant("cloth", count: 2), ItemGrant("dagger")], to: hero)
        #expect(full.failure == .inventoryFull)
        #expect(inventory(world, hero) == before, "a refused grant changes nothing")
        #expect(world.giveItem("nothing", to: hero).failure == .unknownItem)
        let ids = inventory(world, hero).allItems.map(\.item.id)
        #expect(Set(ids).count == ids.count && !ids.contains(0))
    }

    @Test func moveSplitMergeSwapAndStaleRequests() {
        let world = makeWorld()
        let hero = makeHero(world)
        world.giveItem("cloth", count: 10, to: hero)
        world.giveItem("cloth", count: 4, to: hero)  // fills slot 0 to 10, then slot 1 with 4
        let first = inventory(world, hero).item(at: .bag(0, 0))!
        // Split 3 off into slot 2: a new instance.
        #expect(world.splitItem(from: .bag(0, 0), count: 3, to: .bag(0, 2), in: hero).succeeded)
        let split = inventory(world, hero).item(at: .bag(0, 2))!
        #expect(split.count == 3 && split.id != first.id && inventory(world, hero).item(at: .bag(0, 0))?.count == 7)
        // Merge slot 2 onto slot 1 (4 + 3 = 7): the split instance retires.
        #expect(world.moveItem(from: .bag(0, 2), to: .bag(0, 1), in: hero).succeeded)
        #expect(inventory(world, hero).item(at: .bag(0, 1))?.count == 7 && inventory(world, hero).item(at: .bag(0, 2)) == nil)
        // Merging past the stack size leaves the rest behind.
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(0, 1), in: hero).succeeded)
        #expect(inventory(world, hero).item(at: .bag(0, 1))?.count == 10 && inventory(world, hero).item(at: .bag(0, 0))?.count == 4)
        // Swap different items; partial stacks don't swap.
        world.giveItem("dagger", to: hero)
        let dagger = inventory(world, hero).location(of: inventory(world, hero).allItems.first { $0.item.item == "dagger" }!.item.id)!
        #expect(world.moveItem(from: .bag(0, 0), to: dagger, count: 2, in: hero).failure == .badCount)
        #expect(world.moveItem(from: .bag(0, 0), to: dagger, in: hero).succeeded)
        #expect(inventory(world, hero).item(at: .bag(0, 0))?.item == "dagger")
        // A request made against an old view is refused.
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(0, 3), expect: first.id, in: hero).failure == .staleItem)
        #expect(world.moveItem(from: .bag(0, 3), to: .bag(0, 0), in: hero).failure == .noItem)
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(5, 0), in: hero).failure == .badLocation)
        #expect(world.moveItem(from: .bag(0, 0), to: .equipped("nose"), in: hero).failure == .badLocation)
        #expect(inventory(world, hero).count(of: "cloth") == 14)
    }

    @Test func equipmentAppliesStatsThroughAttributesAndChecksRequirements() {
        let world = makeWorld()
        let hero = makeHero(world, backpack: 8)
        for item in ["sword", "axe", "shield", "robe", "belt", "dagger"] { world.giveItem(item, to: hero) }
        let sword = inventory(world, hero).item(at: .bag(0, 0))!
        #expect(world.equipItem(from: .bag(0, 0), in: hero).succeeded)
        #expect(inventory(world, hero).equipment["mainHand"]?.boundTo == "hero", "bind on equip")
        #expect(world.stat("strength", of: hero) == 20 && world.stat("attackPower", of: hero) == 55, "+10 strength, +15 attack power, 20 * 2 + 15")
        #expect(world.get(Attributes.self, for: hero)!.modifiers.allSatisfy { $0.source == "item:\(sword.id)" && $0.label == "Sword" })
        #expect(world.get(EquipmentVisuals.self, for: hero)?.item(in: "mainHand")?.item == "sword")
        // A one-hander goes to the free off hand.
        #expect(world.equipItem(from: .bag(0, 5), in: hero).succeeded)
        #expect(inventory(world, hero).equipment["offHand"]?.item == "dagger")
        // Requirements: level 10 axe, mage robe, a strength condition (met now: 20 with the sword).
        #expect(world.equipItem(from: .bag(0, 1), in: hero).failure == .requirementsNotMet)
        #expect(world.equipItem(from: .bag(0, 3), in: hero).failure == .requirementsNotMet)
        #expect(world.equipItem(from: .bag(0, 4), in: hero).succeeded, "strength 20 >= 15")
        #expect(world.equipItem(from: .bag(0, 2), slot: "head", in: hero).failure == .cannotEquipThere)
        // A two-hander takes the off hand's item to the bags.
        world.setBaseStat("level", to: 10, on: hero)
        #expect(world.equipItem(from: .bag(0, 1), in: hero).succeeded)
        #expect(inventory(world, hero).equipment["mainHand"]?.item == "axe" && inventory(world, hero).equipment["offHand"] == nil)
        #expect(inventory(world, hero).count(of: "dagger") == 1 && inventory(world, hero).count(of: "sword") == 1)
        #expect(world.stat("strength", of: hero) == 30)
        // Unequip: the modifiers of that instance go.
        #expect(world.unequipItem("mainHand", in: hero).succeeded)
        #expect(world.stat("strength", of: hero) == 10 && world.get(Attributes.self, for: hero)!.modifiers.isEmpty)
        #expect(world.get(EquipmentVisuals.self, for: hero)?.items.map(\.slot) == ["waist"])
    }

    @Test func brokenItemsStopGivingStatsUntilRepaired() {
        let world = makeWorld()
        let hero = makeHero(world)
        world.giveItem("sword", to: hero)
        #expect(inventory(world, hero).item(at: .bag(0, 0))?.durability == 20)
        world.equipItem(from: .bag(0, 0), in: hero)
        world.damageEquipment(5, of: hero)
        #expect(inventory(world, hero).equipment["mainHand"]?.durability == 15 && world.stat("strength", of: hero) == 20)
        world.damageEquipment(50, of: hero)
        #expect(inventory(world, hero).equipment["mainHand"]?.durability == 0 && world.stat("strength", of: hero) == 10)
        world.repairItems(of: hero)
        #expect(inventory(world, hero).equipment["mainHand"]?.durability == 20 && world.stat("strength", of: hero) == 20)
    }

    @Test func bagsAddContainersAndCantHoldThemselvesOrLeaveWhileFull() {
        let world = makeWorld()
        let hero = makeHero(world, backpack: 2)
        world.giveItem("bag", to: hero)
        world.giveItem("bigBag", to: hero)
        #expect(world.equipItem(from: .bag(0, 0), in: hero).succeeded)
        #expect(inventory(world, hero).containers[1].slots.count == 4)
        world.giveItem("cloth", count: 3, to: hero)
        #expect(inventory(world, hero).item(at: .bag(0, 0))?.item == "cloth", "the backpack's free slot first")
        world.moveItem(from: .bag(0, 0), to: .bag(1, 2), in: hero)
        #expect(world.unequipItem("bag1", in: hero).failure == .bagNotEmpty)
        #expect(world.moveItem(from: .equipped("bag1"), to: .bag(1, 0), in: hero).failure == .bagInsideItself)
        // Swap the full bag for the bigger one: refused while it holds items; fine when empty.
        #expect(world.moveItem(from: .bag(0, 1), to: .equipped("bag1"), in: hero).failure == .bagNotEmpty)
        world.moveItem(from: .bag(1, 2), to: .bag(0, 0), in: hero)
        #expect(world.moveItem(from: .bag(0, 1), to: .equipped("bag1"), in: hero).succeeded)
        #expect(inventory(world, hero).containers[1].slots.count == 8 && inventory(world, hero).item(at: .bag(0, 1))?.item == "bag")
        // The second bag slot.
        #expect(world.equipItem(from: .bag(0, 1), in: hero).succeeded)
        #expect(inventory(world, hero).equipment["bag2"]?.item == "bag" && inventory(world, hero).containers[2].slots.count == 4)
        #expect(inventory(world, hero).freeSlotCount == 1 + 8 + 4)
    }

    @Test func sortMergesStacksAndOrdersByQuality() {
        let world = makeWorld()
        world.items.register(ItemDefinition(id: "gem", name: "Gem", quality: .epic))
        let hero = makeHero(world, backpack: 6)
        world.giveItem("cloth", count: 4, to: hero)
        world.giveItem("potion", count: 2, to: hero)
        world.splitItem(from: .bag(0, 0), count: 1, to: .bag(0, 5), in: hero)
        world.splitItem(from: .bag(0, 0), count: 1, to: .bag(0, 4), in: hero)
        world.giveItem("gem", to: hero)
        #expect(world.sortInventory(of: hero).succeeded)
        let items = inventory(world, hero).containers[0].slots.map { $0.map { "\($0.item)×\($0.count)" } ?? "-" }
        #expect(items == ["gem×1", "cloth×4", "potion×2", "-", "-", "-"])
    }

    @Test func dropLootAndUseKeepCountsAndIDs() {
        let world = makeWorld()
        let hero = makeHero(world)
        world.giveItem("potion", count: 5, to: hero)
        world.giveItem("ring", to: hero)
        let potion = inventory(world, hero).item(at: .bag(0, 0))!
        #expect(world.dropItem(at: .bag(0, 1), from: hero).failure == .soulbound)
        let drop = world.dropItem(at: .bag(0, 0), count: 2, from: hero)
        #expect(drop.succeeded && drop.removed == 2)
        let ground = try! #require(drop.entity)
        let dropped = world.get(Loot.self, for: ground)!.items[0]
        #expect(dropped.count == 2 && dropped.id != potion.id && world.has(Replicated.self, for: ground))
        // Using one casts the heal and takes one.
        world.modify(Health.self, for: hero) { $0.current = 50 }
        let used = world.useItem(at: .bag(0, 0), by: hero)
        #expect(used.succeeded && used.removed == 1 && world.get(Health.self, for: hero)?.current == 60)
        #expect(inventory(world, hero).item(at: .bag(0, 0))?.count == 2)
        #expect(world.useItem(at: .bag(0, 1), by: hero).failure == .notUsable)
        // Looting the drop back merges it into the stack; the drop entity goes.
        #expect(world.lootItem(from: ground, by: hero).succeeded)
        #expect(!world.isAlive(ground) && inventory(world, hero).item(at: .bag(0, 0))?.count == 4)
        // A mob's loot: only when it is dead and in range.
        let mob = world.spawn(Transform(position: Vec3(0, 0, 3)), Health(max: 10, team: "mobs"))
        world.addLoot([ItemGrant("sword"), ItemGrant("cloth", count: 3)], to: mob)
        #expect(world.lootItem(from: mob, by: hero).failure == .cannotLoot)
        world.modify(Health.self, for: mob) { $0.current = 0; $0.dead = true }
        world.modify(Transform.self, for: mob) { $0.position = Vec3(0, 0, 30) }
        #expect(world.lootItem(from: mob, by: hero).failure == .tooFar)
        world.modify(Transform.self, for: mob) { $0.position = Vec3(0, 0, 3) }
        let swordID = world.get(Loot.self, for: mob)!.items[0].id
        let looted = world.lootItem(from: mob, index: 0, by: hero)
        #expect(looted.succeeded && looted.instance == swordID && inventory(world, hero).location(of: swordID) != nil)
        #expect(world.lootItem(from: mob, index: 0, expect: swordID, by: hero).failure == .staleItem)
        #expect(world.isAlive(mob) && world.get(Loot.self, for: mob)?.items.count == 1)
        let ids = inventory(world, hero).allItems.map(\.item.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func storeCommitsAreAtomicAndPersist() throws {
        let store = MemoryInventoryStore()
        let world = makeWorld(store: store)
        let hero = makeHero(world)
        #expect(world.giveItem("cloth", count: 5, to: hero).succeeded)
        #expect(try store.load(owner: "hero") == inventory(world, hero) && inventory(world, hero).revision == 1)
        // The database is down: the move is refused and nothing changes anywhere.
        store.failNextCommits = 1
        let before = inventory(world, hero)
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(0, 1), in: hero).failure == .storeFailed)
        let storedAfter = try store.load(owner: "hero")
        #expect(inventory(world, hero) == before && storedAfter == before)
        // Another process changed it: the stale revision is refused.
        var other = before
        other.revision = 2
        try store.commit([InventoryCommit(owner: "hero", expectedRevision: 1, inventory: other, reason: "test")])
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(0, 1), in: hero).failure == .storeFailed)
        #expect(try world.loadInventory(for: hero) && inventory(world, hero).revision == 2)
        #expect(world.moveItem(from: .bag(0, 0), to: .bag(0, 1), in: hero).succeeded)

        // A save game slot: written on each commit, read back by a new store.
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("inventory-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let saves = SaveGames(app: "InventoryTests", directory: folder)
        let saved = try SaveGameInventoryStore(saves: saves)
        let world2 = makeWorld(store: saved)
        let hero2 = makeHero(world2, owner: "hero2")
        world2.giveItem("sword", to: hero2)
        world2.equipItem(from: .bag(0, 0), in: hero2)
        let reread = try SaveGameInventoryStore(saves: saves)
        #expect(try reread.load(owner: "hero2") == inventory(world2, hero2))
        let world3 = makeWorld(store: reread)
        let hero3 = makeHero(world3, owner: "hero2")
        #expect(try world3.loadInventory(for: hero3))
        #expect(world3.stat("strength", of: hero3) == 20, "loading applies the equipment's stats")
        // Ids keep counting after a reload.
        world3.giveItem("dagger", to: hero3)
        let ids = inventory(world3, hero3).allItems.map(\.item.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func equipmentVisualsAttachThroughTheHook() {
        let world = makeWorld()
        world.items.register(ItemDefinition(id: "helm", name: "Helm", slot: .head, visual: "Models/Helm.meshbuild"))
        let hero = makeHero(world)
        let head = world.spawn(Transform(), Name("head"))
        world.setParent(head, to: hero)
        var attached: [EquippedVisual] = []
        world.items.attachVisual = { world, character, visual in
            attached.append(visual)
            let e = world.spawn(Transform(), Name("visual"))
            world.setParent(e, to: world.descendant(of: character, named: visual.bone) ?? character)
            return e
        }
        world.giveItem("helm", to: hero)
        world.equipItem(from: .bag(0, 0), in: hero)
        world.updateItems()
        #expect(attached.map(\.visual) == ["Models/Helm.meshbuild"] && attached.first?.bone == "head")
        let made = try! #require(world.equipmentAttachment(of: hero, slot: "head"))
        #expect(world.parent(of: made) == head)
        world.unequipItem("head", in: hero)
        world.updateItems()
        #expect(!world.isAlive(made) && world.equipmentAttachment(of: hero, slot: "head") == nil)
        // Inventories from a scene file (not through the API) get their stats on the next update.
        let npc = makeHero(world, owner: "npc")
        world.modify(Inventory.self, for: npc) { $0.equipment["mainHand"] = ItemInstance(id: 900, item: "sword", durability: 20) }
        world.updateItems()
        #expect(world.stat("strength", of: npc) == 20)
    }

    @Test func itemTableParsesAndWarns() {
        let starter = DataTable.starterItemTable
        #expect(starter.isItemTable && starter.validate().isEmpty, "\(starter.validate())")
        let catalog = starter.itemCatalog
        #expect(catalog["greatAxe"]?.slot == .twoHand && catalog["greatAxe"]?.level == 10 && catalog["greatAxe"]?.requires == "strength >= 15")
        #expect(catalog["greatAxe"]?.stats == [ItemStat("strength", 8), ItemStat("attackPower", 12), ItemStat("critChance", 1, kind: .percent)])
        #expect(catalog["healingPotion"]?.stackSize == 20 && catalog["healingPotion"]?.consumeOnUse == true)
        #expect(catalog["apprenticeRobe"]?.classes == ["mage", "priest"] && catalog["smallBag"]?.bagSlots == 6)
        #expect(catalog["signetRing"]?.unique == true && catalog["signetRing"]?.bind == .pickup)

        #expect(ItemStat.parse("armor x1.1") == ItemStat("armor", 1.1, kind: .multiply))
        #expect(ItemStat.parse("speed =7") == ItemStat("speed", 7, kind: .override))
        #expect(ItemStat.parse("haste -3%") == ItemStat("haste", -3, kind: .percent))
        #expect(ItemStat.parse("10 strength") == nil)

        var bad = starter
        bad.rows = [
            DataTableRow(id: "a", values: ["slot": .string("mainHand"), "stats": .string("strength ++")]),
            DataTableRow(id: "b", values: ["slot": .string("chest"), "stackSize": .int(5), "useAbility": .string("Spells/Heal.ability"),
                                           "visual": .string("Models/Robe.png"), "icon": .string("Icons/robe.png")]),
            DataTableRow(id: "c", values: ["slot": .string("bag")]),
        ]
        let issues = bad.validate(assetExists: { $0 == "Models/Robe.png" }).map(\.description)
        func has(_ text: String) -> Bool { issues.contains { $0.contains(text) } }
        #expect(has("'strength ++' isn't a stat"), "\(issues)")
        #expect(has("an equippable item stacks"))
        #expect(has("no asset 'Spells/Heal.ability'") && has("no asset 'Icons/robe.png'"))
        #expect(has("isn't a .meshbuild"))
        #expect(has("a bag needs bagSlots"))
        // A table with a text slot column reports unknown slots.
        let text = DataTable(columns: [DataTableColumn(name: "stackSize", type: .number), DataTableColumn(name: "slot", type: .text),
                                       DataTableColumn(name: "useAbility", type: .text)],
                             rows: [DataTableRow(id: "x", values: ["slot": .string("hat"), "useAbility": .string("Spells/Missing.ability")])])
        let textIssues = text.validate(assetExists: { _ in false }).map(\.description)
        #expect(textIssues.contains { $0.contains("slot 'hat'") } && textIssues.contains { $0.contains("no asset 'Spells/Missing.ability'") }, "\(textIssues)")
    }

    // MARK: Weight, currencies and crafting (Roadmap 5B)

    static let items5B: [ItemDefinition] = [
        ItemDefinition(id: "ore5B", name: "Ore", stackSize: 20, weight: 1),
        ItemDefinition(id: "bar5B", name: "Bar", stackSize: 20, weight: 1),
        ItemDefinition(id: "strip5B", name: "Strip", stackSize: 50, weight: 0.5),
        ItemDefinition(id: "blade5B", name: "Blade", slot: .oneHand, weight: 3),
        ItemDefinition(id: "anvil5B", name: "Anvil", weight: 40),
    ]

    @Test func weightLimitRefusesWhatWouldGoOverAndTheCarryWeightStatWins() {
        let world = makeWorld()
        world.items.register(Self.items5B)
        let hero = makeHero(world, backpack: 8)
        world.modify(Inventory.self, for: hero) { $0.maxWeight = 10 }
        #expect(world.giveItem("ore5B", count: 8, to: hero).succeeded)
        #expect(world.inventoryWeight(of: hero) == 8)
        let before = inventory(world, hero)
        let heavy = world.grantItems([ItemGrant("blade5B"), ItemGrant("strip5B")], to: hero)
        #expect(heavy.failure == .tooHeavy, "\(heavy)")
        #expect(inventory(world, hero) == before, "a grant over the limit changes nothing")
        #expect(world.giveItem("strip5B", count: 4, to: hero).succeeded, "exactly at the limit is fine")
        #expect(world.giveItem("strip5B", to: hero).failure == .tooHeavy)
        // Moves and equips don't change the weight.
        world.modify(Inventory.self, for: hero) { $0.maxWeight = 14 }
        #expect(world.giveItem("blade5B", to: hero).succeeded)
        let blade = inventory(world, hero).allItems.first { $0.item.item == "blade5B" }!.location
        #expect(world.equipItem(from: blade, in: hero).succeeded)
        #expect(world.inventoryWeight(of: hero) == 13)
        // A carryWeight stat replaces maxWeight (strength-based carrying).
        world.modifyAttributes(hero) { $0.stats.append(StatDefinition(name: "carryWeight", base: 0, formula: "strength * 5")) }
        world.updateAttributes()
        #expect(world.weightLimit(of: hero) == 50)
        #expect(world.giveItem("ore5B", count: 10, to: hero).succeeded)
        // Trades check the receiver's limit too.
        let other = makeHero(world, backpack: 8, owner: "other")
        world.giveItem("anvil5B", to: other)
        let anvil = inventory(world, other).allItems.first!.location
        #expect(world.tradeItems(other, gives: TradeOffer(items: [TradeItem(anvil)]), hero, gives: TradeOffer()).failure == .tooHeavy)
    }

    @Test func currenciesAreSpentAndEarnedAtomicallyAndPersist() throws {
        let store = MemoryInventoryStore()
        let world = makeWorld(store: store)
        world.items.register(Self.items5B)
        let hero = makeHero(world, backpack: 4)
        try world.storeInventory(of: hero)
        #expect(world.grantCurrency("honor5B", amount: 120, to: hero).succeeded)
        #expect(world.grantCurrency("money", amount: 50, to: hero).succeeded)
        #expect(inventory(world, hero).amount(of: "honor5B") == 120 && inventory(world, hero).money == 50)
        #expect(world.grantCurrency("honor5B", amount: -200, to: hero).failure == .notEnoughCurrency)
        #expect(world.grantCurrency("", amount: -60, to: hero).failure == .notEnoughMoney)
        #expect(world.grantCurrency("honor5B", amount: -120, to: hero).succeeded)
        #expect(inventory(world, hero).currencies["honor5B"] == nil, "a currency at 0 is removed")
        world.grantCurrency("honor5B", amount: 30, to: hero)
        #expect(try store.load(owner: "hero")?.currencies == ["honor5B": 30], "stored with the inventory")
        // Vendors take currencies with money and items, all or nothing.
        let vendor = world.spawn(Transform(), Vendor(items: [VendorItem(item: "blade5B", price: 10, currencies: ["honor5B": 25]),
                                                            VendorItem(item: "bar5B", currencies: ["honor5B": 40])]))
        #expect(world.buyFromVendor(vendor, index: 1, by: hero).failure == .notEnoughCurrency)
        #expect(world.buyFromVendor(vendor, index: 0, by: hero).succeeded)
        #expect(inventory(world, hero).money == 40 && inventory(world, hero).amount(of: "honor5B") == 5 && inventory(world, hero).count(of: "blade5B") == 1)
        #expect(world.vendors.stats.currencyIn == ["honor5B": 25])
        #expect(VendorItem(item: "x", currencies: ["money": 3, "honor": 0]).summary.contains("3 money"))
        #expect(VendorDefinition(items: [VendorItem(item: "x", currencies: ["money": 3, "honor": 0])]).problems().count == 2)
        // The JSON keeps currencies (and loads inventories saved before they existed).
        let json = try JSONEncoder().encode(inventory(world, hero))
        #expect(try JSONDecoder().decode(Inventory.self, from: json).currencies == ["honor5B": 5])
        #expect(try JSONDecoder().decode(Inventory.self, from: Data(#"{"owner": "old", "money": 3}"#.utf8)).currencies.isEmpty)
    }

    func makeCraftingWorld() -> (World, Entity) {
        let world = makeWorld()
        world.items.register(Self.items5B)
        world.crafting.register(CraftingRecipe(id: "smelt5B", inputs: [ItemGrant("ore5B", count: 2)], outputs: [ItemGrant("bar5B")], time: 2,
                                               station: "forge5B"))
        world.crafting.register(CraftingRecipe(id: "blade5B", inputs: [ItemGrant("bar5B", count: 2), ItemGrant("strip5B")],
                                               outputs: [ItemGrant("blade5B")], money: 5, currencies: ["guild5B": 1], requires: "strength >= 10"))
        let hero = makeHero(world, backpack: 6)
        world.updateAttributes()
        return (world, hero)
    }

    @Test func craftingAtAStationTakesTimeAndCommitsEachCraftAtomically() {
        let (world, hero) = makeCraftingWorld()
        world.giveItem("ore5B", count: 5, to: hero)
        #expect(world.startCrafting("smelt5B", by: hero).failure == .noStation)
        let forge = world.spawn(Transform(position: Vec3(10, 0, 0)), CraftingStation(kind: "forge5B", range: 3))
        #expect(world.craftingProblem("smelt5B", by: hero)?.failure == .noStation, "out of range")
        world.modify(Transform.self, for: forge) { $0.position = Vec3(2, 0, 0) }
        #expect(world.craftingProblem("nope", by: hero)?.failure == .unknownRecipe)
        #expect(world.startCrafting("smelt5B", quantity: 3, by: hero).succeeded)
        #expect(world.craftingJob(of: hero)?.station == forge)
        #expect(world.startCrafting("smelt5B", by: hero).failure == .busy)
        world.updateCrafting(dt: 1.5)
        #expect(inventory(world, hero).count(of: "bar5B") == 0, "nothing before the time")
        world.updateCrafting(dt: 1.0)
        #expect(inventory(world, hero).count(of: "bar5B") == 1 && inventory(world, hero).count(of: "ore5B") == 3)
        // The third craft runs out of ore: the job fails then, after the second.
        world.updateCrafting(dt: 2)
        world.updateCrafting(dt: 2)
        #expect(inventory(world, hero).count(of: "bar5B") == 2 && inventory(world, hero).count(of: "ore5B") == 1)
        #expect(world.craftingJob(of: hero) == nil)
        let kinds = world.crafting.events.map(\.kind)
        #expect(kinds == [.started, .crafted, .crafted, .failed], "\(kinds)")
        #expect(world.crafting.events.last?.failure == .missingMaterials)
        #expect(world.crafting.stats.consumed == ["ore5B": 4] && world.crafting.stats.made == ["bar5B": 2])
        // Cancelling takes nothing for the craft in progress.
        world.giveItem("ore5B", count: 1, to: hero)
        #expect(world.startCrafting("smelt5B", by: hero).succeeded)
        world.updateCrafting(dt: 1)
        #expect(world.cancelCrafting(by: hero).succeeded && world.cancelCrafting(by: hero).failure == .busy)
        #expect(inventory(world, hero).count(of: "ore5B") == 2)
        // Walking away from the station fails the craft when it would finish.
        #expect(world.startCrafting("smelt5B", by: hero).succeeded)
        world.modify(Transform.self, for: hero) { $0.position = Vec3(-20, 0, 0) }
        world.updateCrafting(dt: 2)
        #expect(world.crafting.events.last?.failure == .noStation && inventory(world, hero).count(of: "ore5B") == 2)
    }

    @Test func instantCraftsTakeMoneyAndCurrenciesAndCheckRequirementsAndRoom() {
        let (world, hero) = makeCraftingWorld()
        world.grantItems([ItemGrant("bar5B", count: 4), ItemGrant("strip5B", count: 2)], money: 7, currencies: ["guild5B": 1], to: hero)
        #expect(world.craftingProblem("blade5B", quantity: 2, by: hero) == nil, "only the first craft's materials are checked up front")
        #expect(world.startCrafting("blade5B", quantity: 2, by: hero).failure == .notEnoughMoney, "two at once: all or nothing")
        let crafted = world.startCrafting("blade5B", by: hero)
        #expect(crafted.succeeded, "\(crafted)")
        let blade = inventory(world, hero).allItems.first { $0.item.item == "blade5B" }?.item
        #expect(blade?.properties["crafter"] == "hero", "gear remembers its maker")
        #expect(inventory(world, hero).money == 2 && inventory(world, hero).currencies.isEmpty && inventory(world, hero).count(of: "bar5B") == 2)
        #expect(world.craftingProblem("blade5B", by: hero)?.failure == .notEnoughMoney, "money is checked before currencies")
        world.modifyAttributes(hero) { $0.base["strength"] = 5 }
        world.updateAttributes()
        world.grantCurrency("guild5B", amount: 1, to: hero)
        world.grantCurrency("money", amount: 10, to: hero)
        #expect(world.craftingProblem("blade5B", by: hero)?.failure == .requirementsNotMet)
        // A recipe table: parsing and warnings.
        let starter = DataTable.starterRecipeTable
        #expect(starter.isRecipeTable && starter.validate().isEmpty, "\(starter.validate())")
        let items = DataTable.starterItemTable.itemCatalog
        #expect(starter.recipeTableIssues(knownItem: { items[$0] != nil }).isEmpty, "every starter recipe uses starter items")
        let sword = starter.recipeCatalog["copperSword"]
        #expect(sword?.inputs == [ItemGrant("copperBar", count: 3), ItemGrant("leatherStrip", count: 2)] && sword?.time == 5 && sword?.station == "anvil")
        #expect(starter.recipeCatalog["signetRing"]?.currencies == ["valeTokens": 5])
        #expect(CraftingRecipe.parseItems("a x2, b ×3; c 4, d, e*5").items.map(\.count) == [2, 3, 4, 1, 5])
        #expect(CraftingRecipe.parseItems("two words x2, 3").problems.count == 2)
        var bad = starter
        bad.rows = [DataTableRow(id: "x", values: ["inputs": .string("oops oops"), "outputs": .string(""), "time": .int(-1)])]
        let issues = bad.validate().map(\.description)
        #expect(issues.contains { $0.contains("isn't an item and a count") }, "\(issues)")
        #expect(issues.contains { $0.contains("makes nothing") }, "\(issues)")
        #expect(issues.contains { $0.contains("below the minimum 0") }, "\(issues)")
    }
}
