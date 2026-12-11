import Foundation
import Testing
@testable import Engine
@testable import EngineDB
import PostgresNIO

/// The PostgreSQL gameplay store (EngineDB). Needs a database: set ACRO_TEST_DATABASE_URL (for
/// example postgres://acro:acro@127.0.0.1:5432/acro, a throwaway one: the tests add rows); without it,
/// or when it can't be reached, every test here is skipped. docs/Server.md "Database" has a Docker
/// line. Each test uses its own owners, so they don't clean up after each other.
@MainActor @Suite(.serialized) struct PostgresGameStoreTests {
    nonisolated static let url: String? = {
        guard let url = ProcessInfo.processInfo.environment["ACRO_TEST_DATABASE_URL"], !url.isEmpty else { return nil }
        let db = GameDatabase(url: (try? GameDatabaseURL(url)) ?? GameDatabaseURL())
        db.connectTimeout = 2
        defer { db.close() }
        return (try? db.connect()) != nil ? url : nil
    }()
    nonisolated static var available: Bool { url != nil }

    init() { GameplayComponents.register() }

    func store() throws -> PostgresGameStore { try PostgresGameStore(db: GameDatabase(url: try GameDatabaseURL(Self.url!))) }

    /// Owners unique to one test run.
    func owner(_ name: String) -> String { "\(name)-\(UUID().uuidString.prefix(8))" }

    static let items: [ItemDefinition] = [
        ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20, sellPrice: 3),
        ItemDefinition(id: "token", name: "Token", stackSize: 50),
        ItemDefinition(id: "sword", name: "Sword", slot: .oneHand),
    ]

    func world(_ store: PostgresGameStore, _ owners: [String]) -> (World, [Entity]) {
        let world = World()
        world.items.register(Self.items)
        world.quests.register(QuestDefinition(id: "bounty", objectives: [.collect("pelt", 3)], repeatable: true,
                                              rewards: QuestRewards(xp: 10, items: [ItemGrant("token", count: 2)])))
        world.items.store = store
        world.quests.store = store
        world.characters.store = store
        world.characters.records = store
        let ps = owners.map { world.spawn(Transform(), Name($0), Attributes(), Inventory(owner: $0, backpackSize: 8, bagSlotCount: 0)) }
        return (world, ps)
    }

    func instances(_ store: PostgresGameStore, holder: String) throws -> [Int64] {
        try store.db.query("SELECT id FROM acro_item_instances WHERE holder = \(holder) ORDER BY id").map { try $0.decode(Int64.self) }
    }

    @Test func urlsParseAndRedact() throws {
        let url = try GameDatabaseURL("postgres://game:p%40ss@db.example:6543/world?sslmode=require")
        #expect(url.host == "db.example" && url.port == 6543 && url.user == "game" && url.password == "p@ss" && url.database == "world" && url.tls == .require)
        #expect("\(url)" == "postgres://game:***@db.example:6543/world?sslmode=require")
        #expect(throws: GameDatabaseError.self) { try GameDatabaseURL("mysql://x@y/z") }
        #expect(GameDatabaseMigrations.statements("CREATE TABLE a (x int);\n-- a comment\nCREATE INDEX b ON a (x);\n").count == 2)
    }

    @Test(.enabled(if: available)) func migrationsAreIdempotentAndVersioned() throws {
        let store = try store()
        #expect(store.schemaVersion == GameDatabaseMigrations.latest)
        #expect(try GameDatabaseMigrations.migrate(store.db).isEmpty, "a second run applies nothing")
        #expect(try GameDatabaseMigrations.applied(store.db) == GameDatabaseMigrations.all.map(\.version))
        // `db status` / `db migrate` through the command.
        #expect(EngineDB.command(["status", "--database", Self.url!], environment: [:]) == 0)
        #expect(EngineDB.command(["migrate"], environment: ["ACRO_DATABASE_URL": Self.url!]) == 0)
        #expect(EngineDB.command(["frobnicate"], environment: [:]) == 2)
    }

    @Test(.enabled(if: available)) func commitsCheckRevisionsAndAreAllOrNothing() throws {
        let store = try store()
        let a = owner("a"), b = owner("b")
        let first = try store.allocateInstanceIDs(4)
        #expect(try store.allocateInstanceIDs(1) >= first + 4, "ids are never handed out twice")
        var invA = Inventory(owner: a, backpackSize: 4, bagSlotCount: 0)
        invA.containers[0].slots[0] = ItemInstance(id: first, item: "pelt", count: 5)
        invA.revision = 1
        try store.commit([InventoryCommit(owner: a, expectedRevision: 0, inventory: invA, reason: "seed")])
        #expect(try store.load(owner: a) as Inventory? == invA)
        // A stale revision is a conflict.
        #expect { try store.commit([InventoryCommit(owner: a, expectedRevision: 0, inventory: invA, reason: "again")]) } throws: {
            ($0 as? GameStoreError)?.conflict == true
        }
        // Two inventories, the second stale: neither is written.
        var invB = Inventory(owner: b, backpackSize: 4, bagSlotCount: 0)
        invB.revision = 1
        var movedA = invA
        movedA.revision = 2
        movedA.money = 7
        #expect(throws: GameStoreError.self) {
            try store.commit([InventoryCommit(owner: a, expectedRevision: 1, inventory: movedA, reason: "trade"),
                              InventoryCommit(owner: b, expectedRevision: 5, inventory: invB, reason: "trade")])
        }
        #expect(try (store.load(owner: a) as Inventory?)?.revision == 1)
        #expect(try (store.load(owner: b) as Inventory?) == nil)
        // An instance held twice is refused by the index, and nothing is written.
        invB.containers[0].slots[0] = ItemInstance(id: first, item: "pelt", count: 5)
        #expect { try store.commit([InventoryCommit(owner: b, expectedRevision: 0, inventory: invB, reason: "dupe")]) } throws: {
            "\($0)".contains("two places")
        }
        #expect(try (store.load(owner: b) as Inventory?) == nil)
        // Moving it in one commit is fine; the index follows.
        movedA.containers[0].slots[0] = nil
        try store.commit([InventoryCommit(owner: a, expectedRevision: 1, inventory: movedA, reason: "trade"),
                          InventoryCommit(owner: b, expectedRevision: 0, inventory: invB, reason: "trade")])
        #expect(try instances(store, holder: "inventory/\(a)").isEmpty)
        #expect(try instances(store, holder: "inventory/\(b)") == [Int64(first)])
        let audit = try store.db.query("SELECT count(*)::bigint FROM acro_audit WHERE holder = \(b)").first!.decode(Int64.self)
        #expect(audit == 1)
    }

    @Test(.enabled(if: available)) func worldTradesTurnInsSalesAndCharactersGoThroughTheDatabase() throws {
        let store = try store()
        let a = owner("a"), b = owner("b")
        var (world, ps) = world(store, [a, b])
        for p in ps { try world.loadCharacter(for: p) }
        #expect(world.gameplayTransactionStore === store)
        world.giveItem("pelt", count: 5, to: ps[0])
        world.giveItem("sword", to: ps[1])
        world.grantMoney(50, to: ps[0])
        // A trade: both inventories in one transaction.
        let sword = world.get(Inventory.self, for: ps[1])!.bagItems[0]
        #expect(world.tradeItems(ps[0], gives: TradeOffer(money: 20), ps[1], gives: TradeOffer(items: [TradeItem(sword.location, expect: sword.item.id)])).succeeded)
        #expect(try instances(store, holder: "inventory/\(a)").contains(Int64(sword.item.id)))
        // A turn-in: quest record, inventory and character (xp) together.
        #expect(world.acceptQuest("bounty", by: ps[0]).succeeded)
        #expect(world.turnInQuest("bounty", by: ps[0]).succeeded)
        #expect((try store.load(owner: a) as PlayerQuests?)?.completed["bounty"] == 1)
        #expect(try store.loadCharacter(owner: a)?.base["xp"] == 10)
        #expect((try store.load(owner: a) as Inventory?)?.count(of: "token") == 2)
        // A sale with its buyback entry in the same transaction; the sold stack is indexed under the buyback list.
        world.vendors.register(VendorDefinition(items: [], buyback: 5, range: 0), as: "v.vendor")
        let vendor = world.spawn(Transform(), Vendor(file: "v.vendor"))
        let pelts = world.get(Inventory.self, for: ps[0])!.bagItems.first { $0.item.item == "pelt" }!
        #expect(world.sellToVendor(vendor, at: pelts.location, by: ps[0]).succeeded)
        #expect(try instances(store, holder: "buyback/\(a)") == [Int64(pelts.item.id)])
        // Saved and loaded in a new world (a restart).
        world.modify(Transform.self, for: ps[0]) { $0.position = Vec3(3, 2, 1) }
        #expect(world.saveCharacters() == 0)
        (world, ps) = self.world(store, [a, b])
        #expect(try world.loadCharacter(for: ps[0]))
        #expect(world.get(Transform.self, for: ps[0])?.position == Vec3(3, 2, 1) && world.get(Attributes.self, for: ps[0])?.base["xp"] == 10)
        #expect(world.get(Inventory.self, for: ps[0])!.count(of: "sword") == 1 && world.vendorBuyback(for: ps[0]).count == 1)
        world.vendors.register(VendorDefinition(items: [], buyback: 5, range: 0), as: "v.vendor")
        #expect(world.buyBack(from: world.spawn(Transform(), Vendor(file: "v.vendor")), index: 0, by: ps[0]).succeeded)
        #expect(try instances(store, holder: "buyback/\(a)").isEmpty)
        #expect(try instances(store, holder: "inventory/\(a)").contains(Int64(pelts.item.id)), "bought back: the same instance")
        #expect(store.health().status == "ok" && store.health().commits ?? 0 > 0)
    }

    @Test(.enabled(if: available)) func twoProcessesConflictInsteadOfOverwriting() throws {
        let a = owner("a"), b = owner("b")
        let first = try store(), second = try store()
        let (w1, p1) = world(first, [a, b])
        let (w2, p2) = world(second, [a, b])
        for p in p1 { try w1.loadCharacter(for: p) }
        w1.giveItem("pelt", count: 4, to: p1[0])
        for p in p2 { try w2.loadCharacter(for: p) }
        // Process 1 trades the pelts away; process 2 (which loaded after the grant) then tries the same.
        let pelt = w1.get(Inventory.self, for: p1[0])!.bagItems[0]
        #expect(w1.tradeItems(p1[0], gives: TradeOffer(items: [TradeItem(pelt.location)]), p1[1], gives: TradeOffer()).succeeded)
        let result = w2.tradeItems(p2[0], gives: TradeOffer(items: [TradeItem(pelt.location)]), p2[1], gives: TradeOffer())
        #expect(result.failure == .storeFailed && result.message.contains("moved on"), "\(result.message)")
        #expect(try (first.load(owner: b) as Inventory?)?.count(of: "pelt") == 4)
        #expect(try (first.load(owner: a) as Inventory?)?.count(of: "pelt") == 0)
        #expect(second.conflicts == 1)
    }

    @Test(.enabled(if: available)) func aDedicatedServerOpensTheDatabaseReportsItAndFlushesOnShutdown() throws {
        EngineDB.install()
        var options = DedicatedServerOptions()
        options.port = 0
        options.webSocketPort = nil
        options.healthPort = nil
        options.databaseURL = Self.url
        let world = DedicatedServer.numberedWorld()
        world.items.register(Self.items)
        let server = DedicatedServer(world: world, transport: try DedicatedServer.makeTransport(options: options), options: options, name: "DBTest",
                                     log: ServerLog(format: .text, write: { _ in }))
        try server.openStores()
        #expect(server.stores?.backend == "postgres" && server.health().database?.status == "ok")
        let a = owner("a")
        let player = world.spawn(Transform(), Attributes(), Inventory(owner: a, backpackSize: 4, bagSlotCount: 0))
        try world.loadCharacter(for: player)
        world.modify(Transform.self, for: player) { $0.position = Vec3(1, 1, 1) }
        server.shutdown()
        #expect(try PostgresGameStore(db: GameDatabase(url: try GameDatabaseURL(Self.url!))).loadCharacter(owner: a)?.position == [1, 1, 1],
                "the shutdown flushed the character")
    }
}
