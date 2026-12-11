#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// One transaction across the gameplay stores (ACRO_NEEDS 14). Inventories, quest records,
// characters and small keyed records (buyback lists, vendor stock) each have their own store
// protocol; a store that keeps all of them in one database also implements
// `GameplayTransactionStore`, so a request that changes several (a quest turn-in: the quest
// record, the rewards in the inventory and the experience on the character; a vendor sale: the
// inventory and the buyback list) commits them all or none. Without such a store the World API
// falls back to one commit per store, in a safe order (see `World.gameplayTransactionStore`).

/// A quest record's new state in a transaction (as `QuestStore.commit` takes it).
public struct QuestCommit: Equatable, Sendable {
    public var record: PlayerQuests
    public var expectedRevision: UInt64
    public var reason: String
    public init(record: PlayerQuests, expectedRevision: UInt64, reason: String) {
        self.record = record
        self.expectedRevision = expectedRevision
        self.reason = reason
    }
}

/// A character's new state in a transaction.
public struct CharacterCommit: Equatable, Sendable {
    public var record: CharacterRecord
    public var expectedRevision: UInt64
    public var reason: String
    public init(record: CharacterRecord, expectedRevision: UInt64, reason: String) {
        self.record = record
        self.expectedRevision = expectedRevision
        self.reason = reason
    }
}

/// A small keyed record (JSON): a buyback list ("buyback", owner), a vendor's stock ("vendorStock",
/// vendor key). Last write wins (one server owns each key). Items it holds (`items`, a buyback
/// list's) count as held by "kind/key" in a database's item index, so they are conserved and their
/// instance ids stay unique like those in inventories.
public struct GameRecordCommit: Equatable, Sendable {
    public var kind: String
    public var key: String
    /// The record's JSON; nil deletes it.
    public var data: Data?
    public var items: [ItemInstance]
    public init(kind: String, key: String, data: Data?, items: [ItemInstance] = []) {
        self.kind = kind
        self.key = key
        self.data = data
        self.items = items
    }

    /// The record of `value` encoded as JSON.
    public init<T: Encodable>(kind: String, key: String, value: T, items: [ItemInstance] = []) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        self.init(kind: kind, key: key, data: try encoder.encode(value), items: items)
    }

    public var holder: String { "\(kind)/\(key)" }
}

/// Everything one request changes, committed all or nothing.
public struct GameplayTransaction: Equatable, Sendable {
    public var inventories: [InventoryCommit]
    public var quests: [QuestCommit]
    public var characters: [CharacterCommit]
    public var records: [GameRecordCommit]
    /// Social records (ACRO_NEEDS 18: mail, guild banks, guilds, characters' social state), for a
    /// store that is also a `SocialStore`.
    public var social: [SocialRecordCommit]
    /// Zone presence rows (ACRO_NEEDS 16: which zone server owns a character), for a store that
    /// is also a `ZonePresenceStore`: a handoff's save and its presence change in one transaction.
    public var presence: [ZonePresenceCommit]
    public init(inventories: [InventoryCommit] = [], quests: [QuestCommit] = [], characters: [CharacterCommit] = [], records: [GameRecordCommit] = [],
                social: [SocialRecordCommit] = [], presence: [ZonePresenceCommit] = []) {
        self.inventories = inventories
        self.quests = quests
        self.characters = characters
        self.records = records
        self.social = social
        self.presence = presence
    }

    public var isEmpty: Bool { inventories.isEmpty && quests.isEmpty && characters.isEmpty && records.isEmpty && social.isEmpty && presence.isEmpty }

    public mutating func append(_ other: GameplayTransaction) {
        inventories += other.inventories
        quests += other.quests
        characters += other.characters
        records += other.records
        social += other.social
        presence += other.presence
    }
}

public struct GameStoreError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    /// A stored revision didn't match (another request or process moved on).
    public var conflict: Bool
    public init(_ message: String, conflict: Bool = false) {
        self.message = message
        self.conflict = conflict
    }
    public var description: String { message }
}

/// Small keyed records (buyback lists, vendor stock): `GameRecordCommit`.
@MainActor
public protocol GameRecordStore: AnyObject {
    func loadRecord(kind: String, key: String) throws -> Data?
    /// Writes (or deletes) every record or none.
    func saveRecords(_ records: [GameRecordCommit]) throws
}

/// A store that commits inventories, quest records, characters and records in one transaction.
@MainActor
public protocol GameplayTransactionStore: AnyObject {
    /// Writes everything in `transaction` or nothing; throws (changing nothing) when a revision
    /// moved on, an instance id would be held twice, or the write fails.
    func commit(_ transaction: GameplayTransaction) throws
}

/// Every gameplay store in memory, with transactions: tests, servers without persistence, and the
/// reference for what a database store must do (revision checks, all or nothing). It doesn't index
/// instance ids (the database store refuses a commit that would hold one twice).
@MainActor
public final class MemoryGameStore: InventoryStore, QuestStore, CharacterStore, GameRecordStore, GameplayTransactionStore {
    public struct State: Codable, Equatable, Sendable {
        public var nextInstanceID: UInt64 = 1
        public var inventories: [String: Inventory] = [:]
        public var quests: [String: PlayerQuests] = [:]
        public var characters: [String: CharacterRecord] = [:]
        public var records: [String: Data] = [:]
        public init() {}
    }

    public private(set) var state: State
    /// Social records (`SocialStore`), committed in the same transactions.
    public private(set) var social = SocialStoreState()
    /// Zone presence rows (`ZonePresenceStore`), committed in the same transactions.
    public internal(set) var presenceRows: [String: ZonePresence] = [:]
    public private(set) var transactions = 0
    /// Tests: make the next n commits fail (an outage).
    public var failNextCommits = 0

    public init(_ state: State = State()) { self.state = state }

    public func load(owner: String) throws -> Inventory? { state.inventories[owner] }
    public func load(owner: String) throws -> PlayerQuests? { state.quests[owner] }

    public func commit(_ changes: [InventoryCommit]) throws { try commit(GameplayTransaction(inventories: changes)) }

    public func allocateInstanceIDs(_ count: Int) throws -> UInt64 {
        let first = state.nextInstanceID
        state.nextInstanceID += UInt64(max(1, count))
        return first
    }

    public func commit(_ quests: PlayerQuests, expectedRevision: UInt64, reason: String) throws {
        try commit(GameplayTransaction(quests: [QuestCommit(record: quests, expectedRevision: expectedRevision, reason: reason)]))
    }

    public func loadCharacter(owner: String) throws -> CharacterRecord? { state.characters[owner] }

    public func commit(_ character: CharacterRecord, expectedRevision: UInt64, reason: String) throws {
        try commit(GameplayTransaction(characters: [CharacterCommit(record: character, expectedRevision: expectedRevision, reason: reason)]))
    }

    public func loadRecord(kind: String, key: String) throws -> Data? { state.records["\(kind)/\(key)"] }

    public func saveRecords(_ records: [GameRecordCommit]) throws { try commit(GameplayTransaction(records: records)) }

    public func commit(_ transaction: GameplayTransaction) throws {
        if failNextCommits > 0 {
            failNextCommits -= 1
            throw GameStoreError("the store is unavailable")
        }
        var next = state
        for change in transaction.inventories {
            let stored = next.inventories[change.owner]?.revision ?? 0
            guard stored == change.expectedRevision else {
                throw GameStoreError("inventory \(change.owner) is at revision \(stored), not \(change.expectedRevision)", conflict: true)
            }
            next.inventories[change.owner] = change.inventory
        }
        for change in transaction.quests {
            let stored = next.quests[change.record.owner]?.revision ?? 0
            guard stored == change.expectedRevision else {
                throw GameStoreError("quests of \(change.record.owner) are at revision \(stored), not \(change.expectedRevision)", conflict: true)
            }
            next.quests[change.record.owner] = change.record
        }
        for change in transaction.characters {
            let stored = next.characters[change.record.owner]?.revision ?? 0
            guard stored == change.expectedRevision else {
                throw GameStoreError("character \(change.record.owner) is at revision \(stored), not \(change.expectedRevision)", conflict: true)
            }
            next.characters[change.record.owner] = change.record
        }
        for record in transaction.records { next.records[record.holder] = record.data }
        let nextSocial = transaction.social.isEmpty ? social : try social.applying(transaction.social)
        var nextPresence = presenceRows
        for change in transaction.presence {
            let stored = nextPresence[change.presence.owner]?.epoch ?? 0
            guard stored == change.expectedEpoch else {
                throw GameStoreError("zone presence of \(change.presence.owner) is at epoch \(stored), not \(change.expectedEpoch)", conflict: true)
            }
            nextPresence[change.presence.owner] = change.presence
        }
        state = next
        social = nextSocial
        presenceRows = nextPresence
        transactions += 1
    }
}
