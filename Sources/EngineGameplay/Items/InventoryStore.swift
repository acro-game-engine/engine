#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Where inventories persist. The World API commits every item request as one transaction of the
// inventories it changed (`InventoryCommit`s with the revisions they were read at), so a store
// that applies a commit all-or-nothing never loses or duplicates an item. Two stores ship:
// `MemoryInventoryStore` (servers without persistence, tests) and `SaveGameInventoryStore` (a
// `SaveGames` slot, rewritten atomically on each commit). The database store (ACRO_NEEDS 14)
// implements the same protocol with a SQL transaction per commit.

/// One inventory's new state in a commit.
public struct InventoryCommit: Equatable, Sendable {
    public var owner: String
    /// The revision it was read at: the store refuses the commit if it has moved on (another
    /// server process or request changed it).
    public var expectedRevision: UInt64
    /// The state to write (its `revision` is the new one).
    public var inventory: Inventory
    /// What the change was ("move", "grant"…), for logs and audits.
    public var reason: String

    public init(owner: String, expectedRevision: UInt64, inventory: Inventory, reason: String) {
        self.owner = owner
        self.expectedRevision = expectedRevision
        self.inventory = inventory
        self.reason = reason
    }
}

public struct InventoryStoreError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    /// The stored revision didn't match (retry after reloading).
    public var conflict: Bool
    public init(_ message: String, conflict: Bool = false) {
        self.message = message
        self.conflict = conflict
    }
    public var description: String { message }
}

/// Persistence for inventories, keyed by `Inventory.owner`.
@MainActor
public protocol InventoryStore: AnyObject {
    /// The stored inventory of `owner`, or nil if it has none.
    func load(owner: String) throws -> Inventory?
    /// Writes every inventory in `changes` or none of them; throws (changing nothing) when one's
    /// stored revision isn't its `expectedRevision` or the write fails.
    func commit(_ changes: [InventoryCommit]) throws
    /// `count` new instance ids, never handed out before (the first; the rest follow it).
    func allocateInstanceIDs(_ count: Int) throws -> UInt64
}

/// What `MemoryInventoryStore` holds (and `SaveGameInventoryStore` saves).
public struct InventoryStoreState: Codable, Equatable, Sendable {
    public var nextInstanceID: UInt64
    public var inventories: [String: Inventory]
    public init(nextInstanceID: UInt64 = 1, inventories: [String: Inventory] = [:]) {
        self.nextInstanceID = nextInstanceID
        self.inventories = inventories
    }
}

/// Inventories in memory.
@MainActor
public final class MemoryInventoryStore: InventoryStore {
    public private(set) var state: InventoryStoreState
    public private(set) var commits = 0
    /// Tests: make the next n commits fail (as a database outage would).
    public var failNextCommits = 0

    public init(_ state: InventoryStoreState = InventoryStoreState()) { self.state = state }

    public func load(owner: String) throws -> Inventory? { state.inventories[owner] }

    public func commit(_ changes: [InventoryCommit]) throws {
        if failNextCommits > 0 {
            failNextCommits -= 1
            throw InventoryStoreError("the store is unavailable")
        }
        for change in changes {
            let stored = state.inventories[change.owner]?.revision ?? 0
            guard stored == change.expectedRevision else {
                throw InventoryStoreError("\(change.owner) is at revision \(stored), not \(change.expectedRevision)", conflict: true)
            }
        }
        for change in changes { state.inventories[change.owner] = change.inventory }
        commits += 1
    }

    public func allocateInstanceIDs(_ count: Int) throws -> UInt64 {
        let first = state.nextInstanceID
        state.nextInstanceID += UInt64(max(1, count))
        return first
    }

    /// Puts back an earlier state (a failed save's rollback).
    public func restore(_ state: InventoryStoreState) { self.state = state }
}

/// Inventories in a save game slot: the whole store is the slot's state, written atomically
/// (`SaveGames.save`) after each commit. Fine for single-player and small servers; online games
/// use the database store (ACRO_NEEDS 14).
@MainActor
public final class SaveGameInventoryStore: InventoryStore {
    public let saves: SaveGames
    public let slot: String
    public let memory: MemoryInventoryStore

    /// Reads the slot if it exists (throws for a damaged one), else starts empty.
    public init(saves: SaveGames, slot: String = "inventories") throws {
        self.saves = saves
        self.slot = slot
        if saves.exists(slot: slot) {
            memory = MemoryInventoryStore(try saves.load(slot: slot).state(InventoryStoreState.self))
        } else {
            memory = MemoryInventoryStore()
        }
    }

    public func load(owner: String) throws -> Inventory? { try memory.load(owner: owner) }

    public func commit(_ changes: [InventoryCommit]) throws {
        let before = memory.state
        try memory.commit(changes)
        do {
            try saves.save(slot: slot, state: memory.state)
        } catch {
            memory.restore(before)
            throw InventoryStoreError("saving inventories failed: \(error)")
        }
    }

    public func allocateInstanceIDs(_ count: Int) throws -> UInt64 {
        // The counter is saved with the next commit. Ids handed out but never committed may be handed
        // out again after a restart, which is safe: nothing stored holds them.
        try memory.allocateInstanceIDs(count)
    }
}
