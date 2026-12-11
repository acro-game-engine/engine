import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGameplay

/// Gameplay persistence without a database (ACRO_NEEDS 14): one transaction across the stores
/// (`MemoryGameStore`, `World.gameplayTransactionStore`), trades, character records and the save
/// policy, the separate-store fallback, and the server's store selection. The PostgreSQL store is
/// EngineDBTests.
@MainActor @Suite struct GameplayPersistenceTests {
    init() { GameplayComponents.register() }

    static let items: [ItemDefinition] = [
        ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20, sellPrice: 3),
        ItemDefinition(id: "token", name: "Token", stackSize: 50),
        ItemDefinition(id: "sword", name: "Sword", slot: .oneHand, sellPrice: 25),
    ]
    static let bounty = QuestDefinition(id: "bounty", objectives: [.collect("pelt", 3)], repeatable: true,
                                        rewards: QuestRewards(xp: 10, items: [ItemGrant("token", count: 2)], reputation: ["hunters": 5]))

    func world(_ store: (any InventoryStore & QuestStore & CharacterStore & GameRecordStore)?, players: [String] = ["a", "b"]) -> (World, [Entity]) {
        let world = World()
        world.items.register(Self.items)
        world.quests.register(Self.bounty)
        if let store {
            world.items.store = store
            world.quests.store = store
            world.characters.store = store
            world.characters.records = store
        }
        let ps = players.enumerated().map { i, owner in
            world.spawn(Transform(position: Vec3(Float(i), 0, 0)), Name(owner), Health(max: 100),
                        Attributes(pools: [ResourcePool(name: "mana", current: 100, max: 100)]),
                        Inventory(owner: owner, backpackSize: 8, bagSlotCount: 0))
        }
        return (world, ps)
    }

    func count(_ world: World, _ e: Entity, _ item: String) -> Int { world.get(Inventory.self, for: e)!.count(of: item) }

    @Test func turnInCommitsQuestInventoryAndCharacterInOneTransaction() throws {
        let store = MemoryGameStore()
        let (world, ps) = world(store)
        let a = ps[0]
        try world.loadCharacter(for: a)
        #expect(world.gameplayTransactionStore === store)
        world.giveItem("pelt", count: 5, to: a)
        #expect(world.acceptQuest("bounty", by: a).succeeded)
        let before = store.transactions
        let result = world.turnInQuest("bounty", by: a)
        #expect(result.succeeded, "\(result.message)")
        #expect(store.transactions == before + 1, "one transaction for the quest record, the inventory and the character")
        #expect(store.state.quests["a"]?.completed["bounty"] == 1)
        #expect(store.state.inventories["a"]?.count(of: "pelt") == 2 && store.state.inventories["a"]?.count(of: "token") == 2)
        #expect(store.state.characters["a"]?.base["xp"] == 10 && store.state.characters["a"]?.reputation["hunters"] == 5)
        #expect(world.questRecord("a").revision == store.state.quests["a"]?.revision)
        #expect(result.granted.contains("10 xp"))
    }

    @Test func aFailedTurnInTransactionChangesNothing() throws {
        let store = MemoryGameStore()
        let (world, ps) = world(store)
        let a = ps[0]
        try world.loadCharacter(for: a)
        world.giveItem("pelt", count: 3, to: a)
        #expect(world.acceptQuest("bounty", by: a).succeeded)
        let stored = store.state
        let inventory = world.get(Inventory.self, for: a)
        store.failNextCommits = 1
        let result = world.turnInQuest("bounty", by: a)
        #expect(result.failure == .storeFailed)
        #expect(store.state == stored, "nothing stored")
        #expect(world.get(Inventory.self, for: a) == inventory && world.questStatus("bounty", for: a) == .ready)
        #expect(world.get(Attributes.self, for: a)?.base["xp"] == nil, "the experience was taken back")
        // A stale inventory revision (another process moved it on) refuses the whole turn-in too.
        var moved = store.state.inventories["a"]!
        moved.revision += 1
        try store.commit([InventoryCommit(owner: "a", expectedRevision: moved.revision - 1, inventory: moved, reason: "elsewhere")])
        let quests = store.state.quests["a"]
        #expect(world.turnInQuest("bounty", by: a).failure == .storeFailed)
        #expect(store.state.quests["a"] == quests, "the quest record wasn't committed without its rewards")
        // Reloaded, it goes through.
        try world.loadCharacter(for: a)
        #expect(world.turnInQuest("bounty", by: a).succeeded)
    }

    @Test func separateStoresStillTurnInWithTheFallback() throws {
        let inventories = MemoryInventoryStore()
        let quests = MemoryQuestStore()
        let (world, ps) = world(nil)
        world.items.store = inventories
        world.quests.store = quests
        let a = ps[0]
        #expect(world.gameplayTransactionStore == nil)
        world.giveItem("pelt", count: 3, to: a)
        #expect(world.acceptQuest("bounty", by: a).succeeded)
        #expect(world.turnInQuest("bounty", by: a).succeeded)
        #expect(quests.state.players["a"]?.completed["bounty"] == 1 && inventories.state.inventories["a"]?.count(of: "token") == 2)
        #expect(world.get(Attributes.self, for: a)?.base["xp"] == 10)
    }

    @Test func tradesMoveStacksAndMoneyInOneCommitKeepingInstanceIDs() throws {
        let store = MemoryGameStore()
        let (world, ps) = world(store)
        let (a, b) = (ps[0], ps[1])
        world.giveItem("pelt", count: 7, to: a)
        world.giveItem("sword", to: b)
        world.grantMoney(100, to: a)
        let pelt = world.get(Inventory.self, for: a)!.bagItems.first { $0.item.item == "pelt" }!
        let sword = world.get(Inventory.self, for: b)!.bagItems.first { $0.item.item == "sword" }!
        let before = store.transactions
        let result = world.tradeItems(a, gives: TradeOffer(items: [TradeItem(pelt.location, expect: pelt.item.id)], money: 40),
                                      b, gives: TradeOffer(items: [TradeItem(sword.location)]))
        #expect(result.succeeded, "\(result.message)")
        #expect(store.transactions == before + 1, "both inventories in one commit")
        #expect(count(world, a, "pelt") == 0 && count(world, b, "pelt") == 7 && count(world, a, "sword") == 1)
        #expect(world.get(Inventory.self, for: a)!.money == 60 && world.get(Inventory.self, for: b)!.money == 40)
        #expect(world.get(Inventory.self, for: b)!.bagItems.contains { $0.item.id == pelt.item.id }, "the stack kept its instance id")
        #expect(store.state.inventories["a"] == world.get(Inventory.self, for: a) && store.state.inventories["b"] == world.get(Inventory.self, for: b))
        // Refusals change nothing: not enough money, a stale id, a failed commit.
        let stored = store.state
        #expect(world.tradeItems(a, gives: TradeOffer(money: 1_000), b, gives: TradeOffer()).failure == .notEnoughMoney)
        #expect(world.tradeItems(a, gives: TradeOffer(items: [TradeItem(pelt.location, expect: 999)]), b, gives: TradeOffer()).succeeded == false)
        store.failNextCommits = 1
        let swordNow = world.get(Inventory.self, for: a)!.bagItems.first { $0.item.item == "sword" }!
        #expect(world.tradeItems(a, gives: TradeOffer(items: [TradeItem(swordNow.location)]), b, gives: TradeOffer()).failure == .storeFailed)
        #expect(store.state == stored && count(world, a, "sword") == 1)
    }

    @Test func charactersSaveAndLoadPositionStatsPoolsCooldownsAndReputation() throws {
        let store = MemoryGameStore()
        var (world, ps) = world(store)
        var a = ps[0]
        var clock = 1_000.0
        world.characters.clock = { clock }
        try world.loadCharacter(for: a)
        world.modify(Transform.self, for: a) { $0.position = Vec3(4, 5, 6) }
        world.setBaseStat("strength", to: 14, on: a)
        world.setBaseStat("reputation.hunters", to: 250, on: a)
        world.spend(30, of: "mana", from: a)
        world.modify(Health.self, for: a) { $0.current = 55 }
        world.abilities.timers[a, default: CasterTimers()].cooldowns = ["hearth": 600, "jab": 5]
        world.giveItem("pelt", count: 2, to: a)
        #expect(world.saveCharacter(a))
        let saved = store.state.characters["a"]!
        #expect(saved.position == [4, 5, 6] && saved.base["strength"] == 14 && saved.reputation["hunters"] == 250 && saved.pools["mana"] == 70)
        #expect(saved.health == 55 && saved.cooldowns == ["hearth": 1_600], "only cooldowns past persistentCooldown (60 s) persist")
        #expect(world.saveCharacter(a) && world.characters.stats.unchanged == 1, "an unchanged character isn't written again")
        // A new world (another process) loads it 100 s later.
        clock = 1_100
        (world, ps) = self.world(store)
        world.characters.clock = { clock }
        a = ps[0]
        #expect(try world.loadCharacter(for: a))
        #expect(world.get(Transform.self, for: a)?.position == Vec3(4, 5, 6) && world.get(Attributes.self, for: a)?.base["strength"] == 14)
        #expect(world.get(Attributes.self, for: a)?.pool("mana")?.current == 70 && world.get(Health.self, for: a)?.current == 55)
        #expect(world.abilities.timers[a]?.cooldowns["hearth"] == 500 && count(world, a, "pelt") == 2)
        // Periodic saves: every saveInterval of simulation time, and marked characters on the next tick.
        world.characters.saveInterval = 10
        world.updateCharacterSaves(time: 0)
        world.modify(Transform.self, for: a) { $0.position = Vec3(7, 0, 0) }
        world.updateCharacterSaves(time: 5)
        #expect(store.state.characters["a"]?.position == [4, 5, 6])
        world.updateCharacterSaves(time: 10)
        #expect(store.state.characters["a"]?.position == [7, 0, 0])
        world.modify(Transform.self, for: a) { $0.position = Vec3(8, 0, 0) }
        world.saveCharacter(a, now: false)
        world.updateCharacterSaves(time: 11)
        #expect(store.state.characters["a"]?.position == [8, 0, 0])
        // Logout saves and stops tracking.
        world.modify(Transform.self, for: a) { $0.position = Vec3(9, 0, 0) }
        #expect(world.logoutCharacter(a) && world.characters.tracked[a] == nil && store.state.characters["a"]?.position == [9, 0, 0])
    }

    @Test func aSaleStoresItsBuybackListInTheSameTransaction() throws {
        let store = MemoryGameStore()
        let (world, ps) = world(store)
        let a = ps[0]
        try world.loadCharacter(for: a)
        world.vendors.register(VendorDefinition(name: "Smith", items: [VendorItem(item: "sword", price: 10)], buyback: 2, range: 0), as: "smith.vendor")
        let smith = world.spawn(Transform(), Name("Smith"), Vendor(file: "smith.vendor"))
        world.giveItem("pelt", count: 4, to: a)
        let pelt = world.get(Inventory.self, for: a)!.bagItems.first!
        let before = store.transactions
        #expect(world.sellToVendor(smith, at: pelt.location, count: 1, by: a).succeeded)
        #expect(store.transactions == before + 1)
        let list = try JSONDecoder().decode([VendorBuyback].self, from: store.state.records["buyback/a"]!)
        #expect(list.count == 1 && list[0].item.count == 1 && list[0].price == 3)
        #expect(world.buyBack(from: smith, index: 0, by: a).succeeded)
        #expect(try JSONDecoder().decode([VendorBuyback].self, from: store.state.records["buyback/a"]!).isEmpty)
        // Vendor stock persists by the vendor's id.
        world.vendors.register(VendorDefinition(items: [VendorItem(item: "sword", price: 1, stock: 3, restock: 100)], range: 0), as: "few.vendor")
        let few = world.spawn(Transform(), Name("Few"), Vendor(file: "few.vendor"))
        world.ensureID(of: few)
        world.grantMoney(10, to: a)
        #expect(world.buyFromVendor(few, index: 0, by: a).succeeded)
        #expect(world.saveCharacters() == 0)
        world.vendors.stock[few] = nil
        #expect(try world.loadVendorStock() == 1 && world.vendorOffers(of: few)[0].left == 2)
    }

    @Test func serverPicksSaveGameStoresForASaveSlotAndRefusesADatabaseWithoutEngineDB() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("gps-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let saves = SaveGames(app: "GameplayPersistenceTests", directory: folder)
        var options = DedicatedServerOptions()
        #expect(try GameplayStores.make(options: options, saves: saves, log: ServerLog(format: .text), environment: [:]) == nil)
        options.saveSlot = "world"
        let stores = try #require(try GameplayStores.make(options: options, saves: saves, log: ServerLog(format: .text), environment: [:]))
        #expect(stores.backend == "savegame" && stores.health().status == "ok")
        var flags = DedicatedServerOptions()
        var rest = ["postgres://u:secret@db:5432/game", "15"][...]
        #expect(try flags.apply(flag: "--database") { rest.removeFirst() } && flags.databaseURL == "postgres://u:secret@db:5432/game")
        #expect(try flags.apply(flag: "--character-save") { rest.removeFirst() } && flags.characterSaveInterval == 15)
        #expect(GameplayStores.databaseURL(options: DedicatedServerOptions(), environment: ["ACRO_DATABASE_URL": "postgres://x@y/z"]) == "postgres://x@y/z")
        #expect(GameplayStores.redacted("postgres://u:secret@db:5432/game") == "postgres://u:***@db:5432/game")
        let opener = GameplayStores.databaseOpener
        GameplayStores.databaseOpener = nil
        defer { GameplayStores.databaseOpener = opener }
        #expect(throws: ServerError.self) { try GameplayStores.make(options: flags, saves: saves, log: ServerLog(format: .text), environment: [:]) }
    }
}
