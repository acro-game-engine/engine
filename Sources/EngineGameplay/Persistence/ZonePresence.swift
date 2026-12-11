#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Which zone server owns a character (ACRO_NEEDS 16), kept in the gameplay store so the database
// is the arbiter of a handoff: a character is `active` on exactly one zone, or `transferring`
// from one zone to another (the source committed it, the target hasn't taken it yet), or
// `offline`. Every change is a compare-and-set on `epoch`, so of two servers racing (the target
// committing a handoff, the source giving up on it, a world service releasing a crashed zone's
// characters) exactly one wins. docs/Server.md "Multi-zone worlds" has the protocol.

public enum ZonePresenceState: String, Codable, Sendable {
    /// Owned and simulated by `zone`.
    case active
    /// `zone` saved it and handed it to `target`; nobody simulates it until one side commits.
    case transferring
    /// Nobody has it (logged out, or its zone crashed and was released).
    case offline
}

/// A character's owner zone (one row per character).
public struct ZonePresence: Codable, Equatable, Sendable {
    public var owner: String
    public var zone: String
    public var state: ZonePresenceState
    /// While transferring: the zone it goes to.
    public var target: String
    /// Bumped by every change (the compare-and-set).
    public var epoch: UInt64
    /// While transferring: the in-flight state (`ZoneTransferState`, JSON) the target restores.
    public var transfer: Data?
    /// Wall-clock seconds of the last change.
    public var updatedAt: Double

    public init(owner: String, zone: String, state: ZonePresenceState, target: String = "", epoch: UInt64, transfer: Data? = nil,
                updatedAt: Double = Date().timeIntervalSince1970) {
        self.owner = owner
        self.zone = zone
        self.state = state
        self.target = target
        self.epoch = epoch
        self.transfer = transfer
        self.updatedAt = updatedAt
    }
}

/// A change to one presence row: written only when the stored row's epoch is `expectedEpoch`
/// (0: only when there is no row yet).
public struct ZonePresenceCommit: Equatable, Sendable {
    public var presence: ZonePresence
    public var expectedEpoch: UInt64
    public var reason: String

    public init(presence: ZonePresence, expectedEpoch: UInt64, reason: String) {
        self.presence = presence
        self.expectedEpoch = expectedEpoch
        self.reason = reason
    }
}

/// Where the presence rows live: the gameplay store (memory, PostgreSQL). Commits go through
/// `GameplayTransactionStore.commit` (`GameplayTransaction.presence`), so a handoff's character
/// save and its presence change are one transaction.
@MainActor
public protocol ZonePresenceStore: AnyObject {
    func loadPresence(owner: String) throws -> ZonePresence?
    /// Every row, or those whose `zone` or `target` is `zone`.
    func presences(zone: String?) throws -> [ZonePresence]
    /// A crashed (or freshly started) zone's characters: every row active on `zone`, or
    /// transferring to it, becomes offline (epoch + 1). Rows transferring *from* it stay: the
    /// source already saved them, and the target completes the handoff when the player arrives.
    /// Returns the owners released.
    func releasePresences(zone: String, reason: String) throws -> [String]
}

extension ZonePresence {
    /// The row after a change to `state` (epoch + 1).
    public func next(zone: String? = nil, state: ZonePresenceState, target: String = "", transfer: Data? = nil) -> ZonePresence {
        ZonePresence(owner: owner, zone: zone ?? self.zone, state: state, target: target, epoch: epoch + 1, transfer: transfer)
    }
}

extension MemoryGameStore: ZonePresenceStore {
    public func loadPresence(owner: String) throws -> ZonePresence? { presenceRows[owner] }

    public func presences(zone: String?) throws -> [ZonePresence] {
        presenceRows.values.filter { zone == nil || $0.zone == zone || $0.target == zone }.sorted { $0.owner < $1.owner }
    }

    public func releasePresences(zone: String, reason: String) throws -> [String] {
        var released: [String] = []
        for (owner, row) in presenceRows.sorted(by: { $0.key < $1.key })
        where (row.state == .active && row.zone == zone) || (row.state == .transferring && row.target == zone) {
            presenceRows[owner] = row.next(zone: "", state: .offline)
            released.append(owner)
        }
        return released
    }
}
