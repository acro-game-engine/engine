import Foundation
import Engine
import PostgresNIO

// The gameplay stores in PostgreSQL (ACRO_NEEDS 14): inventories, quest records, characters and
// keyed records (buyback lists, vendor stock), each row with a revision. Every commit is one SQL
// transaction: the revision checks (UPDATE … WHERE revision = expected), the new rows, the item
// instance index (acro_item_instances, whose primary key refuses an instance held in two places)
// and the audit rows. So a trade, a quest turn-in with its rewards or a sale with its buyback
// entry is stored entirely or not at all, even when the server process is killed mid-request.
// Schema: GameDatabaseMigrations.

@MainActor
public final class PostgresGameStore: InventoryStore, QuestStore, CharacterStore, GameRecordStore, GameplayTransactionStore, SocialStore,
    ZonePresenceStore {
    public let db: GameDatabase
    public private(set) var schemaVersion = 0
    public private(set) var commits = 0
    public private(set) var failures = 0
    /// Commits refused because a revision moved on (another request or process).
    public private(set) var conflicts = 0
    public private(set) var lastError: String?
    /// The last 64 commit times (seconds).
    private var commitTimes: [Double] = []
    private var lastCheck = 0.0
    private var reachable = true

    /// Connects, applies pending migrations (`migrate`; under an advisory lock) and checks the
    /// schema is the one this build expects.
    public init(db: GameDatabase, migrate: Bool = true) throws {
        self.db = db
        try db.connect()
        if migrate { try GameDatabaseMigrations.migrate(db) }
        schemaVersion = try GameDatabaseMigrations.version(db)
        guard schemaVersion >= GameDatabaseMigrations.latest else {
            throw GameDatabaseError("the database schema is at version \(schemaVersion), this server needs \(GameDatabaseMigrations.latest): run `db migrate`")
        }
        lastCheck = Self.now()
    }

    private struct Conflict: Error, CustomStringConvertible {
        var description: String
    }

    private static let encoder: JSONEncoder = {
        let e = JSONEncoder()
        e.outputFormatting = [.sortedKeys]
        return e
    }()

    private static func json<T: Encodable>(_ value: T) throws -> String { String(decoding: try encoder.encode(value), as: UTF8.self) }

    private static func decode<T: Decodable>(_ type: T.Type, _ text: String) throws -> T { try JSONDecoder().decode(type, from: Data(text.utf8)) }

    static func now() -> Double { Date().timeIntervalSince1970 }

    // MARK: Loads

    private func loadRow(_ query: PostgresQuery) throws -> (Int64, String)? {
        do {
            let rows = try db.query(query)
            reachable = true
            guard let row = rows.first else { return nil }
            return try row.decode((Int64, String).self)
        } catch {
            reachable = !db.isConnected ? false : reachable
            lastError = GameDatabase.describe(error)
            throw GameStoreError("database: \(GameDatabase.describe(error))")
        }
    }

    public func load(owner: String) throws -> Inventory? {
        guard let (revision, data) = try loadRow("SELECT revision, data::text FROM acro_inventories WHERE owner = \(owner)") else { return nil }
        var inventory = try Self.decode(Inventory.self, data)
        inventory.revision = UInt64(revision)
        return inventory
    }

    public func load(owner: String) throws -> PlayerQuests? {
        guard let (revision, data) = try loadRow("SELECT revision, data::text FROM acro_quests WHERE owner = \(owner)") else { return nil }
        var quests = try Self.decode(PlayerQuests.self, data)
        quests.revision = UInt64(revision)
        return quests
    }

    public func loadCharacter(owner: String) throws -> CharacterRecord? {
        guard let (revision, data) = try loadRow("SELECT revision, data::text FROM acro_characters WHERE owner = \(owner)") else { return nil }
        var record = try Self.decode(CharacterRecord.self, data)
        record.revision = UInt64(revision)
        return record
    }

    public func loadRecord(kind: String, key: String) throws -> Data? {
        guard let (_, data) = try loadRow("SELECT 0::bigint, data::text FROM acro_records WHERE kind = \(kind) AND key = \(key)") else { return nil }
        return Data(data.utf8)
    }

    // MARK: Social records

    private func socialRows(_ query: PostgresQuery) throws -> [SocialRecord] {
        do {
            let rows = try db.query(query)
            reachable = true
            return try rows.map { row in
                let (kind, key, index, revision, expires, data) = try row.decode((String, String, String, Int64, Double?, String).self)
                return SocialRecord(kind: kind, key: key, index: index, revision: UInt64(revision), expires: expires, data: Data(data.utf8))
            }
        } catch {
            reachable = !db.isConnected ? false : reachable
            lastError = GameDatabase.describe(error)
            throw GameStoreError("database: \(GameDatabase.describe(error))")
        }
    }

    public func loadSocial(kind: String, key: String) throws -> SocialRecord? {
        try socialRows("SELECT kind, key, index_key, revision, expires_at, data::text FROM acro_social WHERE kind = \(kind) AND key = \(key)").first
    }

    public func findSocial(kind: String, index: String) throws -> [SocialRecord] {
        try socialRows("SELECT kind, key, index_key, revision, expires_at, data::text FROM acro_social WHERE kind = \(kind) AND index_key = \(index) ORDER BY key")
    }

    public func expiredSocial(kind: String, before time: Double, limit: Int) throws -> [SocialRecord] {
        try socialRows("""
            SELECT kind, key, index_key, revision, expires_at, data::text FROM acro_social
            WHERE kind = \(kind) AND expires_at < \(time) ORDER BY expires_at, key LIMIT \(Int64(limit))
            """)
    }

    public func commitSocial(_ changes: [SocialRecordCommit]) throws { try commit(GameplayTransaction(social: changes)) }

    // MARK: Zone presence (ACRO_NEEDS 16)

    private func presenceRows(_ query: PostgresQuery) throws -> [ZonePresence] {
        do {
            let rows = try db.query(query)
            reachable = true
            return try rows.map { row in
                let (owner, zone, state, target, epoch, transfer, updated) = try row.decode((String, String, String, String, Int64, String?, Double).self)
                return ZonePresence(owner: owner, zone: zone, state: ZonePresenceState(rawValue: state) ?? .offline, target: target, epoch: UInt64(epoch),
                                    transfer: transfer.map { Data($0.utf8) }, updatedAt: updated)
            }
        } catch {
            reachable = !db.isConnected ? false : reachable
            lastError = GameDatabase.describe(error)
            throw GameStoreError("database: \(GameDatabase.describe(error))")
        }
    }

    private static let presenceColumns = "owner, zone, state, target, epoch, transfer::text, extract(epoch from updated_at)::float8"

    public func loadPresence(owner: String) throws -> ZonePresence? {
        try presenceRows("SELECT \(unescaped: Self.presenceColumns) FROM acro_zone_presence WHERE owner = \(owner)").first
    }

    public func presences(zone: String?) throws -> [ZonePresence] {
        if let zone {
            return try presenceRows("SELECT \(unescaped: Self.presenceColumns) FROM acro_zone_presence WHERE zone = \(zone) OR target = \(zone) ORDER BY owner")
        }
        return try presenceRows("SELECT \(unescaped: Self.presenceColumns) FROM acro_zone_presence ORDER BY owner")
    }

    public func releasePresences(zone: String, reason: String) throws -> [String] {
        do {
            let rows = try db.query("""
                UPDATE acro_zone_presence SET zone = '', state = 'offline', target = '', transfer = NULL, epoch = epoch + 1, updated_at = now()
                WHERE (state = 'active' AND zone = \(zone)) OR (state = 'transferring' AND target = \(zone))
                RETURNING owner
                """)
            reachable = true
            let owners = try rows.map { try $0.decode(String.self) }.sorted()
            if !owners.isEmpty {
                try db.query("""
                    INSERT INTO acro_audit (kind, holder, revision, reason)
                    SELECT 'presence', o, NULL, \(reason) FROM unnest(\(owners)::text[]) AS t(o)
                    """)
            }
            return owners
        } catch {
            reachable = db.isConnected
            lastError = GameDatabase.describe(error)
            throw GameStoreError("database: \(GameDatabase.describe(error))")
        }
    }

    // MARK: Single-store commits

    public func commit(_ changes: [InventoryCommit]) throws { try commit(GameplayTransaction(inventories: changes)) }

    public func commit(_ quests: PlayerQuests, expectedRevision: UInt64, reason: String) throws {
        try commit(GameplayTransaction(quests: [QuestCommit(record: quests, expectedRevision: expectedRevision, reason: reason)]))
    }

    public func commit(_ character: CharacterRecord, expectedRevision: UInt64, reason: String) throws {
        try commit(GameplayTransaction(characters: [CharacterCommit(record: character, expectedRevision: expectedRevision, reason: reason)]))
    }

    public func saveRecords(_ records: [GameRecordCommit]) throws { try commit(GameplayTransaction(records: records)) }

    /// `count` new instance ids from the counter row (committed on its own, so ids are never handed
    /// out twice, even when the request that asked for them is never stored).
    public func allocateInstanceIDs(_ count: Int) throws -> UInt64 {
        let n = Int64(max(1, count))
        do {
            let rows = try db.query("UPDATE acro_counters SET value = value + \(n) WHERE name = 'itemInstance' RETURNING value - \(n)")
            guard let first = try rows.first?.decode(Int64.self) else { throw GameStoreError("the itemInstance counter is missing") }
            reachable = true
            return UInt64(first)
        } catch let error as GameStoreError {
            throw error
        } catch {
            reachable = db.isConnected
            lastError = GameDatabase.describe(error)
            throw GameStoreError("database: \(GameDatabase.describe(error))")
        }
    }

    // MARK: Transactions

    public func commit(_ transaction: GameplayTransaction) throws {
        guard !transaction.isEmpty else { return }
        let started = Self.now()
        do {
            try db.transaction { db in try write(transaction, db) }
        } catch let conflict as Conflict {
            conflicts += 1
            failures += 1
            lastError = conflict.description
            throw GameStoreError(conflict.description, conflict: true)
        } catch {
            failures += 1
            reachable = db.isConnected
            let described = GameDatabase.describe(error)
            let message = GameDatabase.sqlState(error) != "23505" ? "database: \(described)"
                : described.contains("acro_social") ? "that name is taken (\(described))"
                : "an item instance would be held in two places (\(described))"
            lastError = message
            throw GameStoreError(message)
        }
        reachable = true
        commits += 1
        commitTimes.append(Self.now() - started)
        if commitTimes.count > 64 { commitTimes.removeFirst(commitTimes.count - 64) }
    }

    /// Writes a row with a revision check: an insert when `expected` is 0, else an update of the row at `expected`.
    private func writeRevisioned(table: String, owner: String, revision: UInt64, expected: UInt64, data: String, extra: (column: String, value: String)? = nil,
                                 money: Int64? = nil, db: GameDatabase) throws {
        let rows: PostgresQueryResult
        let newRevision = Int64(revision)
        let expectedRevision = Int64(expected)
        switch (table, expected) {
        case ("acro_inventories", 0):
            rows = try db.query("""
                INSERT INTO acro_inventories (owner, revision, money, data) VALUES (\(owner), \(newRevision), \(money ?? 0), \(data)::jsonb)
                ON CONFLICT (owner) DO NOTHING RETURNING owner
                """)
        case ("acro_inventories", _):
            rows = try db.query("""
                UPDATE acro_inventories SET revision = \(newRevision), money = \(money ?? 0), data = \(data)::jsonb, updated_at = now()
                WHERE owner = \(owner) AND revision = \(expectedRevision) RETURNING owner
                """)
        case ("acro_quests", 0):
            rows = try db.query("INSERT INTO acro_quests (owner, revision, data) VALUES (\(owner), \(newRevision), \(data)::jsonb) ON CONFLICT (owner) DO NOTHING RETURNING owner")
        case ("acro_quests", _):
            rows = try db.query("""
                UPDATE acro_quests SET revision = \(newRevision), data = \(data)::jsonb, updated_at = now()
                WHERE owner = \(owner) AND revision = \(expectedRevision) RETURNING owner
                """)
        case ("acro_characters", 0):
            rows = try db.query("""
                INSERT INTO acro_characters (owner, revision, scene, data) VALUES (\(owner), \(newRevision), \(extra?.value ?? ""), \(data)::jsonb)
                ON CONFLICT (owner) DO NOTHING RETURNING owner
                """)
        default:
            rows = try db.query("""
                UPDATE acro_characters SET revision = \(newRevision), scene = \(extra?.value ?? ""), data = \(data)::jsonb, updated_at = now()
                WHERE owner = \(owner) AND revision = \(expectedRevision) RETURNING owner
                """)
        }
        guard rows.count == 1 else {
            let what = table.replacingOccurrences(of: "acro_", with: "")
            throw Conflict(description: "\(what) of \(owner) moved on from revision \(expected) (another request or server changed it)")
        }
    }

    private func write(_ t: GameplayTransaction, _ db: GameDatabase) throws {
        var auditKinds: [String] = [], auditHolders: [String] = [], auditRevisions: [Int64] = [], auditReasons: [String] = []
        func audit(_ kind: String, _ holder: String, _ revision: UInt64?, _ reason: String) {
            auditKinds.append(kind)
            auditHolders.append(holder)
            auditRevisions.append(revision.map { Int64($0) } ?? -1)
            auditReasons.append(reason)
        }
        var holders: [String] = []
        var ids: [Int64] = [], idHolders: [String] = [], idItems: [String] = [], idCounts: [Int32] = []
        func index(_ items: [ItemInstance], holder: String) {
            holders.append(holder)
            for item in items where item.id != 0 {
                ids.append(Int64(bitPattern: item.id))
                idHolders.append(holder)
                idItems.append(item.item)
                idCounts.append(Int32(clamping: item.count))
            }
        }
        for change in t.inventories {
            try writeRevisioned(table: "acro_inventories", owner: change.owner, revision: change.inventory.revision, expected: change.expectedRevision,
                                data: try Self.json(change.inventory), money: Int64(change.inventory.money), db: db)
            index(change.inventory.allItems.map(\.item), holder: "inventory/\(change.owner)")
            audit("inventory", change.owner, change.inventory.revision, change.reason)
        }
        for change in t.quests {
            try writeRevisioned(table: "acro_quests", owner: change.record.owner, revision: change.record.revision, expected: change.expectedRevision,
                                data: try Self.json(change.record), db: db)
            audit("quests", change.record.owner, change.record.revision, change.reason)
        }
        for change in t.characters {
            try writeRevisioned(table: "acro_characters", owner: change.record.owner, revision: change.record.revision, expected: change.expectedRevision,
                                data: try Self.json(change.record), extra: ("scene", change.record.scene), db: db)
            audit("character", change.record.owner, change.record.revision, change.reason)
        }
        for record in t.records {
            if let data = record.data {
                let text = String(decoding: data, as: UTF8.self)
                try db.query("""
                    INSERT INTO acro_records (kind, key, data) VALUES (\(record.kind), \(record.key), \(text)::jsonb)
                    ON CONFLICT (kind, key) DO UPDATE SET data = EXCLUDED.data, updated_at = now()
                    """)
            } else {
                try db.query("DELETE FROM acro_records WHERE kind = \(record.kind) AND key = \(record.key)")
            }
            index(record.data == nil ? [] : record.items, holder: record.holder)
            audit("record", record.holder, nil, record.kind)
        }
        for change in t.social {
            let expected = Int64(change.expectedRevision), revision = Int64(change.newRevision)
            let rows: PostgresQueryResult
            if let data = change.data {
                let text = String(decoding: data, as: UTF8.self)
                if change.expectedRevision == 0 {
                    rows = try db.query("""
                        INSERT INTO acro_social (kind, key, index_key, revision, expires_at, data)
                        VALUES (\(change.kind), \(change.key), \(change.index), \(revision), \(change.expires), \(text)::jsonb)
                        ON CONFLICT (kind, key) DO NOTHING RETURNING key
                        """)
                } else {
                    rows = try db.query("""
                        UPDATE acro_social SET index_key = \(change.index), revision = \(revision), expires_at = \(change.expires), data = \(text)::jsonb,
                            updated_at = now()
                        WHERE kind = \(change.kind) AND key = \(change.key) AND revision = \(expected) RETURNING key
                        """)
                }
            } else {
                rows = try db.query("DELETE FROM acro_social WHERE kind = \(change.kind) AND key = \(change.key) AND revision = \(expected) RETURNING key")
            }
            guard rows.count == 1 else {
                throw Conflict(description: "\(change.holder) moved on from revision \(change.expectedRevision) (another request or server changed it)")
            }
            index(change.data == nil ? [] : change.items, holder: change.holder)
            audit("social", change.holder, change.data == nil ? nil : change.newRevision, change.reason.isEmpty ? change.kind : change.reason)
        }
        for change in t.presence {
            let p = change.presence
            let transfer = p.transfer.map { String(decoding: $0, as: UTF8.self) }
            let rows: PostgresQueryResult
            if change.expectedEpoch == 0 {
                rows = try db.query("""
                    INSERT INTO acro_zone_presence (owner, zone, state, target, epoch, transfer)
                    VALUES (\(p.owner), \(p.zone), \(p.state.rawValue), \(p.target), \(Int64(p.epoch)), \(transfer)::jsonb)
                    ON CONFLICT (owner) DO NOTHING RETURNING owner
                    """)
            } else {
                rows = try db.query("""
                    UPDATE acro_zone_presence SET zone = \(p.zone), state = \(p.state.rawValue), target = \(p.target), epoch = \(Int64(p.epoch)),
                        transfer = \(transfer)::jsonb, updated_at = now()
                    WHERE owner = \(p.owner) AND epoch = \(Int64(change.expectedEpoch)) RETURNING owner
                    """)
            }
            guard rows.count == 1 else {
                throw Conflict(description: "zone presence of \(p.owner) moved on from epoch \(change.expectedEpoch) (another server changed it)")
            }
            audit("presence", p.owner, p.epoch, change.reason.isEmpty ? p.state.rawValue : "\(p.state.rawValue): \(change.reason)")
        }
        // The item index: what these holders hold now. An instance another holder still has makes
        // the insert fail (primary key), and the whole transaction with it.
        if !holders.isEmpty {
            try db.query("DELETE FROM acro_item_instances WHERE holder = ANY(\(holders)::text[])")
        }
        if !ids.isEmpty {
            try db.query("""
                INSERT INTO acro_item_instances (id, holder, item, count)
                SELECT * FROM unnest(\(ids)::bigint[], \(idHolders)::text[], \(idItems)::text[], \(idCounts)::integer[])
                """)
        }
        if !auditKinds.isEmpty {
            try db.query("""
                INSERT INTO acro_audit (kind, holder, revision, reason)
                SELECT k, h, NULLIF(r, -1), why FROM unnest(\(auditKinds)::text[], \(auditHolders)::text[], \(auditRevisions)::bigint[], \(auditReasons)::text[]) AS t(k, h, r, why)
                """)
        }
    }

    // MARK: Health

    /// The store's health; pings the database when the last check is older than 5 seconds.
    public func health() -> GameplayStoreHealth {
        let now = Self.now()
        if now - lastCheck > 5 {
            lastCheck = now
            do {
                try db.query("SELECT 1")
                reachable = true
            } catch {
                reachable = false
                lastError = GameDatabase.describe(error)
            }
        }
        let mean = commitTimes.isEmpty ? nil : (commitTimes.reduce(0, +) / Double(commitTimes.count) * 1000 * 1000).rounded() / 1000
        return GameplayStoreHealth(backend: "postgres", status: reachable ? "ok" : "down", schemaVersion: schemaVersion, commits: commits,
                                   failures: failures, commitMsMean: mean, lastError: lastError)
    }
}
