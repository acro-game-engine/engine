#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Where social state persists (ACRO_NEEDS 18 on 14): characters' social records (friends,
// ignores, channels, mute, guild), guilds, guild banks, mail and custom channels, as keyed JSON
// records with a revision and a search index. `MemoryGameStore` and `PostgresGameStore` keep them
// with the other gameplay stores and commit them in the same transaction (`GameplayTransaction.social`),
// so mail attachments and guild bank deposits leave an inventory and arrive in the letter or the
// bank in one commit; `SaveGameSocialStore` keeps them in a save game slot (one commit per store,
// in an order that can lose an item to a crash but never duplicate it).

/// The record kinds.
public enum SocialKind {
    /// A character's `SocialCharacterRecord` (key: owner, index: lowercased name).
    public static let character = "social.character"
    /// A `Guild` (key: guild id, index: lowercased name).
    public static let guild = "social.guild"
    /// A `GuildBank` (key: guild id).
    public static let guildBank = "social.guildBank"
    /// A `Mail` letter (key: mail id, index: recipient owner, expires: when it is returned or deleted).
    public static let mail = "social.mail"
    /// A custom `ChatChannelRecord` (key and index: lowercased name).
    public static let channel = "social.channel"

    /// Kinds whose index is unique (a name two records can't share).
    public static let uniqueIndex: Set<String> = [character, guild, channel]
}

/// A stored social record.
public struct SocialRecord: Codable, Equatable, Sendable {
    public var kind: String
    public var key: String
    /// A search key (`SocialStore.findSocial`): a name, a mail's recipient.
    public var index: String
    public var revision: UInt64
    /// Wall-clock seconds after which it needs attention (mail expiry), or nil.
    public var expires: Double?
    /// The value as JSON.
    public var data: Data

    public init(kind: String, key: String, index: String = "", revision: UInt64, expires: Double? = nil, data: Data) {
        self.kind = kind
        self.key = key
        self.index = index
        self.revision = revision
        self.expires = expires
        self.data = data
    }

    public func decode<T: Decodable>(_ type: T.Type = T.self) throws -> T { try JSONDecoder().decode(type, from: data) }
}

/// A record's new state in a commit.
public struct SocialRecordCommit: Equatable, Sendable {
    public var kind: String
    public var key: String
    public var index: String
    /// The revision the writer read (0: the record must not exist yet).
    public var expectedRevision: UInt64
    public var expires: Double?
    /// The value as JSON; nil deletes the record.
    public var data: Data?
    /// Items it holds (a letter's attachments, a bank's slots): held by "kind/key" in a database's
    /// item index, so an instance can't be in a letter and an inventory at once.
    public var items: [ItemInstance]
    public var reason: String

    public init(kind: String, key: String, index: String = "", expectedRevision: UInt64, expires: Double? = nil, data: Data?, items: [ItemInstance] = [],
                reason: String = "") {
        self.kind = kind
        self.key = key
        self.index = index
        self.expectedRevision = expectedRevision
        self.expires = expires
        self.data = data
        self.items = items
        self.reason = reason
    }

    /// `value` encoded as JSON (sorted keys).
    public init<T: Encodable>(kind: String, key: String, index: String = "", expectedRevision: UInt64, expires: Double? = nil, value: T,
                              items: [ItemInstance] = [], reason: String = "") throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        self.init(kind: kind, key: key, index: index, expectedRevision: expectedRevision, expires: expires, data: try encoder.encode(value),
                  items: items, reason: reason)
    }

    /// A deletion of the record at `expectedRevision`.
    public static func delete(kind: String, key: String, expectedRevision: UInt64, reason: String = "") -> SocialRecordCommit {
        SocialRecordCommit(kind: kind, key: key, expectedRevision: expectedRevision, data: nil, reason: reason)
    }

    public var holder: String { "\(kind)/\(key)" }
    /// The revision it writes.
    public var newRevision: UInt64 { expectedRevision + 1 }
}

/// Social records with revisions: every commit is all or nothing, refused when a record moved on
/// from the revision its writer read, or a unique index (a guild's name) is taken.
@MainActor
public protocol SocialStore: AnyObject {
    func loadSocial(kind: String, key: String) throws -> SocialRecord?
    /// Records of `kind` whose index is `index`.
    func findSocial(kind: String, index: String) throws -> [SocialRecord]
    /// Up to `limit` records of `kind` whose `expires` is before `time`.
    func expiredSocial(kind: String, before time: Double, limit: Int) throws -> [SocialRecord]
    func commitSocial(_ changes: [SocialRecordCommit]) throws
}

/// The social records of a memory or save game store, and the rules every store follows.
public struct SocialStoreState: Codable, Equatable, Sendable {
    /// By "kind/key".
    public var records: [String: SocialRecord] = [:]
    public init() {}

    public func load(kind: String, key: String) -> SocialRecord? { records["\(kind)/\(key)"] }

    public func find(kind: String, index: String) -> [SocialRecord] {
        records.values.filter { $0.kind == kind && $0.index == index }.sorted { $0.key < $1.key }
    }

    public func expired(kind: String, before time: Double, limit: Int) -> [SocialRecord] {
        Array(records.values.filter { $0.kind == kind && ($0.expires ?? .infinity) < time }.sorted { ($0.expires ?? 0, $0.key) < ($1.expires ?? 0, $1.key) }
            .prefix(limit))
    }

    /// The state after `changes`, or a `GameStoreError` (conflict: a revision moved on).
    public func applying(_ changes: [SocialRecordCommit]) throws -> SocialStoreState {
        var next = self
        for change in changes {
            let holder = change.holder
            let stored = next.records[holder]?.revision ?? 0
            guard stored == change.expectedRevision else {
                throw GameStoreError("\(holder) is at revision \(stored), not \(change.expectedRevision)", conflict: true)
            }
            guard let data = change.data else {
                next.records[holder] = nil
                continue
            }
            if SocialKind.uniqueIndex.contains(change.kind), !change.index.isEmpty,
               next.records.values.contains(where: { $0.kind == change.kind && $0.index == change.index && $0.key != change.key }) {
                throw GameStoreError("\(change.kind) '\(change.index)' is taken")
            }
            next.records[holder] = SocialRecord(kind: change.kind, key: change.key, index: change.index, revision: change.newRevision, expires: change.expires,
                                                data: data)
        }
        return next
    }
}

/// Social records in memory (tests, a hub without persistence).
@MainActor
public final class MemorySocialStore: SocialStore {
    public private(set) var state: SocialStoreState
    public var failNextCommits = 0
    public private(set) var commits = 0

    public init(_ state: SocialStoreState = SocialStoreState()) { self.state = state }

    public func loadSocial(kind: String, key: String) throws -> SocialRecord? { state.load(kind: kind, key: key) }
    public func findSocial(kind: String, index: String) throws -> [SocialRecord] { state.find(kind: kind, index: index) }
    public func expiredSocial(kind: String, before time: Double, limit: Int) throws -> [SocialRecord] { state.expired(kind: kind, before: time, limit: limit) }

    public func commitSocial(_ changes: [SocialRecordCommit]) throws {
        if failNextCommits > 0 {
            failNextCommits -= 1
            throw GameStoreError("the store is unavailable")
        }
        state = try state.applying(changes)
        commits += 1
    }
}

/// Social records in a save game slot (`<slot>.social` beside a dedicated server's other slots),
/// rewritten atomically after each commit.
@MainActor
public final class SaveGameSocialStore: SocialStore {
    public let saves: SaveGames
    public let slot: String
    public private(set) var state: SocialStoreState

    /// Reads the slot if it exists (throws for a damaged one), else starts empty.
    public init(saves: SaveGames, slot: String = "social") throws {
        self.saves = saves
        self.slot = slot
        state = saves.exists(slot: slot) ? try saves.load(slot: slot).state(SocialStoreState.self) : SocialStoreState()
    }

    public func loadSocial(kind: String, key: String) throws -> SocialRecord? { state.load(kind: kind, key: key) }
    public func findSocial(kind: String, index: String) throws -> [SocialRecord] { state.find(kind: kind, index: index) }
    public func expiredSocial(kind: String, before time: Double, limit: Int) throws -> [SocialRecord] { state.expired(kind: kind, before: time, limit: limit) }

    public func commitSocial(_ changes: [SocialRecordCommit]) throws {
        let next = try state.applying(changes)
        do {
            try saves.save(slot: slot, state: next)
        } catch {
            throw GameStoreError("saving social records failed: \(error)")
        }
        state = next
    }
}

extension MemoryGameStore: SocialStore {
    public func loadSocial(kind: String, key: String) throws -> SocialRecord? { social.load(kind: kind, key: key) }
    public func findSocial(kind: String, index: String) throws -> [SocialRecord] { social.find(kind: kind, index: index) }
    public func expiredSocial(kind: String, before time: Double, limit: Int) throws -> [SocialRecord] { social.expired(kind: kind, before: time, limit: limit) }
    public func commitSocial(_ changes: [SocialRecordCommit]) throws { try commit(GameplayTransaction(social: changes)) }
}
