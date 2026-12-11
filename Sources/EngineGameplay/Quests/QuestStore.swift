#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Per-player quest state and where it persists (ACRO_NEEDS 12). A player's quests are one
// `PlayerQuests` record keyed by `Inventory.owner` (the character id inventories use): the quest
// log (accepted quests with objective progress), what was turned in and when (chains,
// repeatables, dailies) and game flags (phasing). Every change is committed to a `QuestStore`
// with the revision it was read at before the world sees it, like inventories: a store that
// moved on (another process) refuses. `MemoryQuestStore` and `SaveGameQuestStore` ship; the
// database (ACRO_NEEDS 14) implements the same protocol.

/// Where a quest in the log stands.
public enum QuestLogStatus: String, Codable, CaseIterable, Sendable {
    /// Objectives still to do.
    case active
    /// Every required objective is done: turn it in.
    case ready
    /// An escorted NPC died: abandon it and take it again.
    case failed
}

/// One accepted quest: its progress.
public struct QuestProgress: Codable, Equatable, Sendable {
    public var quest: String
    public var status: QuestLogStatus
    /// Progress per objective (same order as the quest's objectives), each up to its count.
    public var counts: [Int]
    /// deliver objectives already handed over.
    public var delivered: [Int]
    /// When it was accepted (`world.quests.clock`).
    public var accepted: Double

    public init(quest: String, status: QuestLogStatus = .active, counts: [Int] = [], delivered: [Int] = [], accepted: Double = 0) {
        self.quest = quest
        self.status = status
        self.counts = counts
        self.delivered = delivered
        self.accepted = accepted
    }

    public func count(_ objective: Int) -> Int { counts.indices.contains(objective) ? counts[objective] : 0 }
}

/// Everything about one player's quests.
public struct PlayerQuests: Codable, Equatable, Sendable {
    public var owner: String
    /// Bumped by every commit.
    public var revision: UInt64
    /// Accepted quests, in the order they were taken.
    public var log: [QuestProgress]
    /// Quest id → times turned in.
    public var completed: [String: Int]
    /// Quest id → when it was last turned in (dailies).
    public var lastCompleted: [String: Double]
    /// Game flags (`world.setQuestFlag`; phasing and prerequisites read them).
    public var flags: [String]

    public init(owner: String = "", revision: UInt64 = 0, log: [QuestProgress] = [], completed: [String: Int] = [:], lastCompleted: [String: Double] = [:],
                flags: [String] = []) {
        self.owner = owner
        self.revision = revision
        self.log = log
        self.completed = completed
        self.lastCompleted = lastCompleted
        self.flags = flags
    }

    public func progress(of quest: String) -> QuestProgress? { log.first { $0.quest == quest } }
    public func index(of quest: String) -> Int? { log.firstIndex { $0.quest == quest } }
    public func hasTurnedIn(_ quest: String) -> Bool { (completed[quest] ?? 0) > 0 }
    public func hasFlag(_ flag: String) -> Bool { flags.contains(flag) }
}

public struct QuestStoreError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    /// The stored revision didn't match.
    public var conflict: Bool
    public init(_ message: String, conflict: Bool = false) {
        self.message = message
        self.conflict = conflict
    }
    public var description: String { message }
}

/// Persistence for players' quests, keyed by owner (`Inventory.owner`).
@MainActor
public protocol QuestStore: AnyObject {
    /// The stored record of `owner`, or nil if it has none.
    func load(owner: String) throws -> PlayerQuests?
    /// Writes `quests` (its `revision` is the new one); throws, changing nothing, when the stored
    /// revision isn't `expectedRevision` or the write fails.
    func commit(_ quests: PlayerQuests, expectedRevision: UInt64, reason: String) throws
}

/// What `MemoryQuestStore` holds (and `SaveGameQuestStore` saves).
public struct QuestStoreState: Codable, Equatable, Sendable {
    public var players: [String: PlayerQuests]
    public init(players: [String: PlayerQuests] = [:]) { self.players = players }
}

/// Quest records in memory.
@MainActor
public final class MemoryQuestStore: QuestStore {
    public private(set) var state: QuestStoreState
    public private(set) var commits = 0
    /// Tests: make the next n commits fail (as a database outage would).
    public var failNextCommits = 0
    /// The reasons of the last commits, oldest first (an audit trail for tests and tools).
    public private(set) var reasons: [String] = []

    public init(_ state: QuestStoreState = QuestStoreState()) { self.state = state }

    public func load(owner: String) throws -> PlayerQuests? { state.players[owner] }

    public func commit(_ quests: PlayerQuests, expectedRevision: UInt64, reason: String) throws {
        if failNextCommits > 0 {
            failNextCommits -= 1
            throw QuestStoreError("the store is unavailable")
        }
        let stored = state.players[quests.owner]?.revision ?? 0
        guard stored == expectedRevision else {
            throw QuestStoreError("\(quests.owner) is at revision \(stored), not \(expectedRevision)", conflict: true)
        }
        state.players[quests.owner] = quests
        commits += 1
        reasons.append(reason)
        if reasons.count > 256 { reasons.removeFirst(reasons.count - 256) }
    }

    public func restore(_ state: QuestStoreState) { self.state = state }
}

/// Quest records in a save game slot, rewritten atomically after each commit. Fine for single
/// player and small servers; online games use the database store (ACRO_NEEDS 14).
@MainActor
public final class SaveGameQuestStore: QuestStore {
    public let saves: SaveGames
    public let slot: String
    public let memory: MemoryQuestStore

    /// Reads the slot if it exists (throws for a damaged one), else starts empty.
    public init(saves: SaveGames, slot: String = "quests") throws {
        self.saves = saves
        self.slot = slot
        memory = MemoryQuestStore(saves.exists(slot: slot) ? try saves.load(slot: slot).state(QuestStoreState.self) : QuestStoreState())
    }

    public func load(owner: String) throws -> PlayerQuests? { try memory.load(owner: owner) }

    public func commit(_ quests: PlayerQuests, expectedRevision: UInt64, reason: String) throws {
        let before = memory.state
        try memory.commit(quests, expectedRevision: expectedRevision, reason: reason)
        do {
            try saves.save(slot: slot, state: memory.state)
        } catch {
            memory.restore(before)
            throw QuestStoreError("saving quests failed: \(error)")
        }
    }
}
