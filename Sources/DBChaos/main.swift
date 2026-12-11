import Engine
import EngineDB
import Foundation
import PostgresNIO

// The database stores' chaos harness (ACRO_NEEDS 14's "done when"): Scripts/db-chaos.sh runs
// workers that trade, move items and turn in quests against PostgreSQL as fast as they can, kills
// them with SIGKILL at random moments, and after every kill runs `verify`, which checks from the
// database alone that no item was lost or duplicated:
//
//   DBChaos reset  --database <url>                 drop the acro_* tables (a fresh start)
//   DBChaos seed   --database <url> [--players 8]   migrate, give every player its starting kit
//   DBChaos work   --database <url> [--players 8] [--seed 1] [--ops 0] [--separate 1]   run requests until killed (or --ops)
//   DBChaos verify --database <url>                 conservation and unique instance ids; exit 1 when broken
//
// The economy is closed: `bounty` takes 3 pelts and gives 2 tokens and 10 xp; `exchange` takes 2
// tokens and gives 3 pelts and 10 xp; trades move whole stacks and money between players. So for
// T1 bounties and T2 exchanges turned in: pelts = seeded − 3·T1 + 3·T2, tokens = 2·T1 − 2·T2,
// swords and money as seeded, and each character's xp = 10 × its turn-ins (the quest record, the
// inventory and the character are one transaction). Turn-ins are counted from the quest records.

let items: [ItemDefinition] = [
    ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20),
    ItemDefinition(id: "token", name: "Token", stackSize: 50),
    ItemDefinition(id: "sword", name: "Sword", slot: .oneHand),
]
let quests: [QuestDefinition] = [
    QuestDefinition(id: "bounty", title: "Bounty", objectives: [.collect("pelt", 3)], repeatable: true,
                    rewards: QuestRewards(xp: 10, items: [ItemGrant("token", count: 2)])),
    QuestDefinition(id: "exchange", title: "Exchange", objectives: [.collect("token", 2)], repeatable: true,
                    rewards: QuestRewards(xp: 10, items: [ItemGrant("pelt", count: 3)])),
]
let seedPelts = 30, seedSwords = 3, seedMoney = 1_000

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data("DBChaos: \(message)\n".utf8))
    exit(2)
}

func emit(_ line: String) {
    FileHandle.standardOutput.write(Data((line + "\n").utf8))
}

var arguments = Array(CommandLine.arguments.dropFirst())
guard let verb = arguments.first else { fail("usage: DBChaos reset|seed|work|verify --database <url> [--players 8] [--seed 1] [--ops 0]") }
arguments.removeFirst()
var url = ProcessInfo.processInfo.environment["ACRO_DATABASE_URL"] ?? ""
var playerCount = 8
var seed: UInt64 = 1
var maxOps = 0
// --separate 1: the stores without their shared transaction (each store commits on its own, as
// with save game slots), to show what the chaos test catches without it.
var separate = false
while !arguments.isEmpty {
    let flag = arguments.removeFirst()
    guard !arguments.isEmpty else { fail("\(flag) needs a value") }
    let value = arguments.removeFirst()
    switch flag {
    case "--database": url = value
    case "--players": playerCount = Int(value) ?? 8
    case "--seed": seed = UInt64(value) ?? 1
    case "--ops": maxOps = Int(value) ?? 0
    case "--separate": separate = value == "1"
    default: fail("unknown option \(flag)")
    }
}
guard !url.isEmpty else { fail("--database <url> (or ACRO_DATABASE_URL)") }
let owners = (0..<playerCount).map { "chaos\($0)" }

@MainActor func makeWorld(_ stores: GameplayStores) -> (World, [Entity]) {
    GameplayComponents.register()
    let world = World()
    world.items.register(items)
    world.quests.register(quests)
    stores.install(in: world)
    if separate, let store = stores.inventory as? PostgresGameStore {
        world.items.store = SeparateInventories(store)
        world.characters.store = SeparateCharacters(store)
    }
    world.characters.saveInterval = 0
    let players = owners.enumerated().map { i, owner in
        world.spawn(Transform(position: Vec3(Float(i), 0, 0)), Name(owner), Attributes(), Inventory(owner: owner, backpackSize: 16, bagSlotCount: 0))
    }
    return (world, players)
}

/// Only the inventory protocol of a store (so `world.gameplayTransactionStore` is nil).
@MainActor final class SeparateInventories: InventoryStore {
    let store: PostgresGameStore
    init(_ store: PostgresGameStore) { self.store = store }
    func load(owner: String) throws -> Inventory? { try store.load(owner: owner) }
    func commit(_ changes: [InventoryCommit]) throws { try store.commit(changes) }
    func allocateInstanceIDs(_ count: Int) throws -> UInt64 { try store.allocateInstanceIDs(count) }
}

@MainActor final class SeparateCharacters: CharacterStore {
    let store: PostgresGameStore
    init(_ store: PostgresGameStore) { self.store = store }
    func loadCharacter(owner: String) throws -> CharacterRecord? { try store.loadCharacter(owner: owner) }
    func commit(_ character: CharacterRecord, expectedRevision: UInt64, reason: String) throws {
        try store.commit(character, expectedRevision: expectedRevision, reason: reason)
    }
}

/// A small deterministic random source (SplitMix64).
struct Random {
    var state: UInt64
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
    mutating func pick(_ n: Int) -> Int { n <= 0 ? 0 : Int(next() % UInt64(n)) }
}

MainActor.assumeIsolated {
    do {
        switch verb {
        case "reset":
            let db = GameDatabase(url: try GameDatabaseURL(url))
            for table in ["acro_audit", "acro_counters", "acro_records", "acro_characters", "acro_quests", "acro_item_instances", "acro_inventories",
                          "acro_schema_migrations"] {
                try db.query(PostgresQuery(unsafeSQL: "DROP TABLE IF EXISTS \(table)"))
            }
            emit(#"{"event":"reset"}"#)

        case "seed":
            let stores = try EngineDB.openStores(url: url)
            let (world, players) = makeWorld(stores)
            for player in players {
                guard try !world.loadCharacter(for: player), try stores.inventory.load(owner: world.get(Inventory.self, for: player)!.owner) == nil else {
                    fail("already seeded: run reset first")
                }
                guard world.giveItem("pelt", count: seedPelts, to: player).succeeded, world.giveItem("sword", count: seedSwords, to: player).succeeded,
                      world.grantMoney(seedMoney, to: player).succeeded, world.saveCharacter(player) else { fail("seeding failed") }
            }
            let totals = ["pelt": seedPelts * playerCount, "sword": seedSwords * playerCount, "token": 0, "money": seedMoney * playerCount]
            try stores.records!.saveRecords([try GameRecordCommit(kind: "chaos", key: "seed", value: totals)])
            emit(#"{"event":"seeded","players":\#(playerCount)}"#)

        case "work":
            let stores = try EngineDB.openStores(url: url)
            let (world, players) = makeWorld(stores)
            for player in players { try world.loadCharacter(for: player) }
            var random = Random(state: seed ^ UInt64(getpid()) << 20)
            var counts: [String: Int] = [:]
            @MainActor func resync(_ entities: [Entity]) {
                counts["resyncs", default: 0] += 1
                for e in entities { _ = try? world.loadCharacter(for: e) }
            }
            var op = 0
            while maxOps == 0 || op < maxOps {
                op += 1
                let a = players[random.pick(players.count)]
                let inv = world.get(Inventory.self, for: a)!
                switch random.pick(10) {
                case 0...3:
                    var b = players[random.pick(players.count)]
                    if b == a { b = players[(players.firstIndex(of: a)! + 1) % players.count] }
                    let theirs = world.get(Inventory.self, for: b)!
                    let mine = inv.bagItems
                    let other = theirs.bagItems
                    var give = TradeOffer(money: random.pick(3) == 0 ? random.pick(50) : 0)
                    if !mine.isEmpty { give.items = [TradeItem(mine[random.pick(mine.count)].location, expect: 0)] }
                    var get = TradeOffer(money: random.pick(4) == 0 ? random.pick(30) : 0)
                    if !other.isEmpty, random.pick(2) == 0 { get.items = [TradeItem(other[random.pick(other.count)].location, expect: 0)] }
                    let result = world.tradeItems(a, gives: give, b, gives: get)
                    counts[result.succeeded ? "trades" : "tradesRefused", default: 0] += 1
                    if result.failure == .storeFailed { resync([a, b]) }
                case 4...5:
                    let bag = inv.bagItems
                    guard !bag.isEmpty else { continue }
                    let from = bag[random.pick(bag.count)]
                    let to = ItemLocation.bag(0, random.pick(16))
                    let split = from.item.count > 1 && random.pick(2) == 0 ? 1 + random.pick(from.item.count - 1) : nil
                    let result = world.moveItem(from: from.location, to: to, count: split, in: a)
                    counts[result.succeeded ? "moves" : "movesRefused", default: 0] += 1
                    if result.failure == .storeFailed { resync([a]) }
                case 6...8:
                    let quest = random.pick(2) == 0 ? "bounty" : "exchange"
                    let status = world.questStatus(quest, for: a)
                    // In the log: try to turn it in (that refreshes collect progress; the worker never ticks the world).
                    let inLog = status == .ready || status == .active
                    let result = inLog ? world.turnInQuest(quest, by: a) : world.acceptQuest(quest, by: a)
                    let key = inLog ? "turnIns" : "accepts"
                    counts[result.succeeded ? key : key + "Refused", default: 0] += 1
                    if result.failure == .storeFailed { resync([a]) }
                default:
                    world.modify(Transform.self, for: a) { $0.position.x += Float(random.pick(5)) - 2 }
                    let saved = world.saveCharacter(a, reason: "chaos")
                    counts[saved ? "saves" : "savesRefused", default: 0] += 1
                    if !saved { resync([a]) }
                }
                if op % 250 == 0 {
                    let fields = counts.sorted { $0.key < $1.key }.map { "\"\($0.key)\":\($0.value)" }.joined(separator: ",")
                    emit(#"{"event":"progress","ops":\#(op),\#(fields)}"#)
                }
            }
            emit(#"{"event":"done","ops":\#(op)}"#)

        case "verify":
            let db = GameDatabase(url: try GameDatabaseURL(url))
            var problems: [String] = []
            guard let seedText = try db.query("SELECT data::text FROM acro_records WHERE kind = 'chaos' AND key = 'seed'").first?.decode(String.self),
                  let seeded = try? JSONDecoder().decode([String: Int].self, from: Data(seedText.utf8)) else { fail("not seeded") }
            // Turn-ins per owner, from the quest records.
            var turnIns: [String: (bounty: Int, exchange: Int)] = [:]
            for row in try db.query("SELECT owner, data::text FROM acro_quests") {
                let (owner, text) = try row.decode((String, String).self)
                let record = try JSONDecoder().decode(PlayerQuests.self, from: Data(text.utf8))
                turnIns[owner] = (record.completed["bounty"] ?? 0, record.completed["exchange"] ?? 0)
            }
            let t1 = turnIns.values.reduce(0) { $0 + $1.bounty }, t2 = turnIns.values.reduce(0) { $0 + $1.exchange }
            // Items from the inventories' JSON (and buyback lists), ids unique across all of them.
            var fromJSON: [String: Int] = [:]
            var ids: [UInt64: String] = [:]
            var money = 0
            var inventoryCount = 0
            for row in try db.query("SELECT owner, revision, money, data::text FROM acro_inventories") {
                let (owner, _, rowMoney, text) = try row.decode((String, Int64, Int64, String).self)
                let inventory = try JSONDecoder().decode(Inventory.self, from: Data(text.utf8))
                inventoryCount += 1
                money += inventory.money
                if Int64(inventory.money) != rowMoney { problems.append("\(owner): money column \(rowMoney) != data \(inventory.money)") }
                for (_, item) in inventory.allItems {
                    fromJSON[item.item, default: 0] += item.count
                    if let holder = ids[item.id] { problems.append("instance \(item.id) held by \(holder) and \(owner)") }
                    ids[item.id] = owner
                }
            }
            // The instance index must agree with the inventories.
            var indexed: [String: Int] = [:]
            for row in try db.query("SELECT item, sum(count)::bigint FROM acro_item_instances GROUP BY item") {
                let (item, n) = try row.decode((String, Int64).self)
                indexed[item] = Int(n)
            }
            let indexRows = try db.query("SELECT count(*)::bigint FROM acro_item_instances").first!.decode(Int64.self)
            if Int(indexRows) != ids.count { problems.append("index has \(indexRows) instances, inventories \(ids.count)") }
            let expected = ["pelt": seeded["pelt"]! - 3 * t1 + 3 * t2, "token": 2 * t1 - 2 * t2, "sword": seeded["sword"]!]
            for (item, want) in expected.sorted(by: { $0.key < $1.key }) {
                let have = fromJSON[item] ?? 0
                if have != want { problems.append("\(item): \(have) held, expected \(want)") }
                if (indexed[item] ?? 0) != have { problems.append("\(item): index says \(indexed[item] ?? 0), inventories \(have)") }
            }
            if money != seeded["money"]! { problems.append("money: \(money), expected \(seeded["money"]!)") }
            // Each character's xp is 10 × its turn-ins (same transaction as the quest record).
            var xpChecked = 0
            for row in try db.query("SELECT owner, data::text FROM acro_characters") {
                let (owner, text) = try row.decode((String, String).self)
                let record = try JSONDecoder().decode(CharacterRecord.self, from: Data(text.utf8))
                let done = turnIns[owner].map { $0.bounty + $0.exchange } ?? 0
                let xp = Int(record.base["xp"] ?? 0)
                if xp != 10 * done { problems.append("\(owner): xp \(xp), expected \(10 * done) for \(done) turn-ins") }
                xpChecked += 1
            }
            let ok = problems.isEmpty
            let held = expected.keys.sorted().map { "\"\($0)\":\(fromJSON[$0] ?? 0)" }.joined(separator: ",")
            emit(#"{"event":"verify","ok":\#(ok),"inventories":\#(inventoryCount),"instances":\#(ids.count),"bounties":\#(t1),"exchanges":\#(t2),"held":{\#(held)},"money":\#(money),"charactersChecked":\#(xpChecked),"problems":\#(problems.count)}"#)
            for problem in problems.prefix(20) { FileHandle.standardError.write(Data("  \(problem)\n".utf8)) }
            exit(ok ? 0 : 1)

        default:
            fail("unknown command \(verb)")
        }
    } catch {
        fail("\(error)")
    }
}
