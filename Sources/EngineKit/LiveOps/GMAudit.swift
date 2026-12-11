import EngineViewport
import EngineCore
import EngineScene
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineAssets
import EngineUI
import EngineRendering
import EngineNet
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

#if !os(WASI)
// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "Audit log"): every GM action is a row in an
// append-only audit log (who, what, target, when, before and after), and every item a player
// destroys (or a GM takes) is kept in an item history a GM can restore from. PostgreSQL stores
// (EngineDB: `acro_gm_audit`, whose rows a trigger refuses to update or delete, and
// `acro_item_history`) are opened through `LiveOpsStores.opener`; without a database they are JSON
// lines files (append-only) or memory.

/// One GM action.
public struct GMAuditEntry: Codable, Equatable, Sendable {
    /// Assigned by the store (0 before).
    public var id: Int64
    /// Unix seconds.
    public var at: Double
    /// The account id (or the static key's name) that acted.
    public var actor: String
    public var actorName: String
    public var role: String
    /// The API key id or "session" / "chat".
    public var credential: String
    /// "mcp", "chat", "console".
    public var via: String
    /// The tool: "gm.teleport", "gm.ban"…
    public var action: String
    /// The character (or entity, item, ban) acted on.
    public var target: String
    /// The zone server (or "world", "login") that ran it.
    public var zone: String
    /// The arguments, as JSON.
    public var arguments: String
    /// What it was before and after, as JSON (nil for reads).
    public var before: String?
    public var after: String?
    /// "ok", "refused", "failed".
    public var result: String
    public var message: String

    public init(id: Int64 = 0, at: Double = Date().timeIntervalSince1970, actor: String, actorName: String, role: String, credential: String, via: String,
                action: String, target: String, zone: String, arguments: String, before: String? = nil, after: String? = nil, result: String,
                message: String) {
        self.id = id
        self.at = at
        self.actor = actor
        self.actorName = actorName
        self.role = role
        self.credential = credential
        self.via = via
        self.action = action
        self.target = target
        self.zone = zone
        self.arguments = arguments
        self.before = before
        self.after = after
        self.result = result
        self.message = message
    }
}

/// Which audit rows `GMAuditStore.query` returns (newest first).
public struct GMAuditQuery: Codable, Equatable, Sendable {
    public var actor: String?
    public var target: String?
    public var action: String?
    /// Unix seconds.
    public var since: Double?
    public var limit: Int

    public init(actor: String? = nil, target: String? = nil, action: String? = nil, since: Double? = nil, limit: Int = 50) {
        self.actor = actor
        self.target = target
        self.action = action
        self.since = since
        self.limit = limit
    }

    public func matches(_ e: GMAuditEntry) -> Bool {
        if let actor, !actor.isEmpty, e.actor != actor, e.actorName.lowercased() != actor.lowercased() { return false }
        if let target, !target.isEmpty, e.target.lowercased() != target.lowercased() { return false }
        if let action, !action.isEmpty, e.action != action, e.action != "gm." + action { return false }
        if let since, e.at < since { return false }
        return true
    }
}

/// Append-only: there is no update or delete.
public protocol GMAuditStore: AnyObject {
    /// Stores `entry` and returns its id.
    func append(_ entry: GMAuditEntry) throws -> Int64
    func query(_ query: GMAuditQuery) throws -> [GMAuditEntry]
}

/// An item that left a player's inventory for good (destroyed, or taken by a GM), kept so a GM can
/// give it back (`gm.restoreItem`).
public struct ItemHistoryEntry: Codable, Equatable, Sendable {
    public var id: Int64
    public var at: Double
    /// The character's owner key (`character-<id>`).
    public var owner: String
    public var item: String
    public var count: Int
    public var durability: Int
    public var properties: [String: String]
    /// The instance id it had (retired: a restore makes a new instance).
    public var instance: UInt64
    /// "destroy", "gm.take".
    public var reason: String
    /// Set once, by the restore (a second restore of the same row is refused).
    public var restoredAt: Double?
    public var restoredBy: String?

    public init(id: Int64 = 0, at: Double = Date().timeIntervalSince1970, owner: String, item: String, count: Int, durability: Int = -1,
                properties: [String: String] = [:], instance: UInt64, reason: String, restoredAt: Double? = nil, restoredBy: String? = nil) {
        self.id = id
        self.at = at
        self.owner = owner
        self.item = item
        self.count = count
        self.durability = durability
        self.properties = properties
        self.instance = instance
        self.reason = reason
        self.restoredAt = restoredAt
        self.restoredBy = restoredBy
    }
}

public protocol ItemHistoryStore: AnyObject {
    func record(_ entry: ItemHistoryEntry) throws -> Int64
    /// `owner`'s entries, newest first.
    func list(owner: String, limit: Int) throws -> [ItemHistoryEntry]
    func entry(id: Int64) throws -> ItemHistoryEntry?
    /// Marks `id` restored by `by`; false when it already was (or doesn't exist): restore once.
    func markRestored(id: Int64, by: String) throws -> Bool
    /// Undoes `markRestored` when the restore itself failed (the bags were full).
    func clearRestored(id: Int64) throws
}

/// Both stores in memory (tests, a server without a database or save slot).
public final class MemoryLiveOpsStore: GMAuditStore, ItemHistoryStore, @unchecked Sendable {
    private var audit: [GMAuditEntry] = []
    private var history: [ItemHistoryEntry] = []
    private let lock = NSLock()

    public init() {}

    public func append(_ entry: GMAuditEntry) throws -> Int64 {
        lock.lock()
        defer { lock.unlock() }
        var e = entry
        e.id = Int64(audit.count + 1)
        audit.append(e)
        return e.id
    }

    public func query(_ query: GMAuditQuery) throws -> [GMAuditEntry] {
        lock.lock()
        defer { lock.unlock() }
        return Array(audit.reversed().filter(query.matches).prefix(max(1, query.limit)))
    }

    public func record(_ entry: ItemHistoryEntry) throws -> Int64 {
        lock.lock()
        defer { lock.unlock() }
        var e = entry
        e.id = Int64(history.count + 1)
        history.append(e)
        return e.id
    }

    public func list(owner: String, limit: Int) throws -> [ItemHistoryEntry] {
        lock.lock()
        defer { lock.unlock() }
        return Array(history.reversed().filter { $0.owner == owner }.prefix(max(1, limit)))
    }

    public func entry(id: Int64) throws -> ItemHistoryEntry? {
        lock.lock()
        defer { lock.unlock() }
        return history.first { $0.id == id }
    }

    public func markRestored(id: Int64, by: String) throws -> Bool {
        lock.lock()
        defer { lock.unlock() }
        guard let i = history.firstIndex(where: { $0.id == id }), history[i].restoredAt == nil else { return false }
        history[i].restoredAt = Date().timeIntervalSince1970
        history[i].restoredBy = by
        return true
    }

    public func clearRestored(id: Int64) throws {
        lock.lock()
        defer { lock.unlock() }
        guard let i = history.firstIndex(where: { $0.id == id }) else { return }
        history[i].restoredAt = nil
        history[i].restoredBy = nil
    }
}

#if !os(WASI)
/// Both stores as JSON lines files (`<base>.gm-audit.jsonl`, `<base>.item-history.jsonl`), appended
/// and never rewritten; a restore appends a marker line. For servers with a save slot but no database.
public final class FileLiveOpsStore: GMAuditStore, ItemHistoryStore, @unchecked Sendable {
    public let auditURL: URL
    public let historyURL: URL
    private let memory = MemoryLiveOpsStore()
    private let lock = NSLock()

    private struct RestoreMarker: Codable {
        var restored: Int64
        var by: String
        var at: Double
    }

    public init(base: URL) throws {
        auditURL = base.appendingPathExtension("gm-audit.jsonl")
        historyURL = base.appendingPathExtension("item-history.jsonl")
        try FileManager.default.createDirectory(at: base.deletingLastPathComponent(), withIntermediateDirectories: true)
        let decoder = JSONDecoder()
        for line in Self.lines(auditURL) {
            if let entry = try? decoder.decode(GMAuditEntry.self, from: Data(line.utf8)) { _ = try memory.append(entry) }
        }
        for line in Self.lines(historyURL) {
            if let marker = try? decoder.decode(RestoreMarker.self, from: Data(line.utf8)) {
                // A negative id undoes a restore that failed.
                if marker.restored < 0 { try memory.clearRestored(id: -marker.restored) } else { _ = try memory.markRestored(id: marker.restored, by: marker.by) }
            } else if let entry = try? decoder.decode(ItemHistoryEntry.self, from: Data(line.utf8)) {
                _ = try memory.record(entry)
            }
        }
    }

    private static func lines(_ url: URL) -> [String] {
        guard let text = try? String(contentsOf: url, encoding: .utf8) else { return [] }
        return text.split(separator: "\n").map(String.init)
    }

    private func appendLine<T: Encodable>(_ value: T, to url: URL) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        var data = try encoder.encode(value)
        data.append(0x0A)
        if !FileManager.default.fileExists(atPath: url.path) {
            FileManager.default.createFile(atPath: url.path, contents: nil, attributes: [.posixPermissions: 0o600])
        }
        let handle = try FileHandle(forWritingTo: url)
        defer { try? handle.close() }
        try handle.seekToEnd()
        try handle.write(contentsOf: data)
    }

    public func append(_ entry: GMAuditEntry) throws -> Int64 {
        lock.lock()
        defer { lock.unlock() }
        let id = try memory.append(entry)
        var stored = entry
        stored.id = id
        try appendLine(stored, to: auditURL)
        return id
    }

    public func query(_ query: GMAuditQuery) throws -> [GMAuditEntry] { try memory.query(query) }

    public func record(_ entry: ItemHistoryEntry) throws -> Int64 {
        lock.lock()
        defer { lock.unlock() }
        let id = try memory.record(entry)
        var stored = entry
        stored.id = id
        try appendLine(stored, to: historyURL)
        return id
    }

    public func list(owner: String, limit: Int) throws -> [ItemHistoryEntry] { try memory.list(owner: owner, limit: limit) }
    public func entry(id: Int64) throws -> ItemHistoryEntry? { try memory.entry(id: id) }

    public func markRestored(id: Int64, by: String) throws -> Bool {
        lock.lock()
        defer { lock.unlock() }
        guard try memory.markRestored(id: id, by: by) else { return false }
        try appendLine(RestoreMarker(restored: id, by: by, at: Date().timeIntervalSince1970), to: historyURL)
        return true
    }

    public func clearRestored(id: Int64) throws {
        lock.lock()
        defer { lock.unlock() }
        try memory.clearRestored(id: id)
        try appendLine(RestoreMarker(restored: -id, by: "", at: Date().timeIntervalSince1970), to: historyURL)
    }
}
#endif

/// Where the live-ops stores come from: EngineDB registers a PostgreSQL opener (`EngineDB.install()`).
@MainActor
public enum LiveOpsStores {
    /// Opens the audit log and item history in the database at `url`.
    public static var opener: ((_ url: String) throws -> (any GMAuditStore & ItemHistoryStore))?
}
#endif
