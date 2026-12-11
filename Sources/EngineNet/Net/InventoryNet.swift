#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked inventories (ACRO_NEEDS 10). The server owns every inventory: clients send typed
// requests (move, split, equip, unequip, destroy, use, sort, drop, loot) and predict nothing.
//
// - `NetInventoryServer` checks each request (sender's player entity, a request number above
//   the last one it saw from that client, valid locations, the instance the client expected at
//   the source) and runs it through the World API (EngineScene/Gameplay/Items), one atomic
//   commit per request. It replies `InventoryReply` to the sender.
// - After each world update, `update()` sends each owner what changed in its inventory as an
//   `InventoryUpdate` (changed slots, or the whole inventory when the layout changed), to that
//   client only: inventories are owner-only, and per-client snapshot filtering (ACRO_NEEDS 2)
//   doesn't exist yet, so `Inventory` should not be listed in `Replicated.components`.
//   Everyone sees `EquipmentVisuals` through normal replication.
// - `NetInventoryClient` keeps the mirror (`inventory`, also written to its player entity) and
//   sends requests with the instance ids it sees, so a request made against an out-of-date
//   view is refused instead of moving the wrong item.

// MARK: Messages

/// What an `InventoryRequest` asks for.
public enum InventoryOp: UInt8, Codable, CaseIterable, Sendable {
    /// `from` → `to`: move, merge or swap (`count` 0: the whole stack; less: a split).
    case move
    /// `count` of `from` into the empty `to` (none: the first free slot).
    case split
    /// `from` into equipment slot `slot` (empty: the best one).
    case equip
    /// Equipment `slot` → `to` (none: the first free slot).
    case unequip
    /// `count` (0: all) of `from`.
    case destroy
    /// `from`'s use ability on `target`.
    case use
    /// Merge stacks and order the bags.
    case sort
    /// `count` (0: all) of `from` on the ground.
    case drop
    /// Item `index` of `target`'s `Loot`.
    case loot
}

/// Client → server: change my inventory.
public struct InventoryRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    /// Increasing per client: a number at or below the last one seen is refused as a duplicate.
    public var request: UInt32
    public var op: InventoryOp
    public var from: ItemLocation?
    public var to: ItemLocation?
    public var slot: String
    /// 0: the whole stack.
    public var count: UInt32
    /// The instance id the client saw at `from` (or in the loot); 0 skips the check.
    public var expect: UInt64
    /// A use's target, a loot source.
    public var target: EntityID?
    public var index: UInt16

    public init(request: UInt32, op: InventoryOp, from: ItemLocation? = nil, to: ItemLocation? = nil, slot: String = "", count: UInt32 = 0,
                expect: UInt64 = 0, target: EntityID? = nil, index: UInt16 = 0) {
        self.request = request
        self.op = op
        self.from = from
        self.to = to
        self.slot = slot
        self.count = count
        self.expect = expect
        self.target = target
        self.index = index
    }
}

/// Client → server: send me my whole inventory.
public struct InventorySyncRequest: NetMessage, Equatable {
    public var request: UInt32
    public init(request: UInt32 = 0) { self.request = request }
}

/// Server → the requesting client: done or refused, and why.
public struct InventoryReply: NetMessage, Equatable {
    public var request: UInt32
    public var accepted: Bool
    /// An `ItemFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
    /// The inventory's revision after.
    public var revision: UInt64
    /// Items that left the inventory (destroyed, used up, dropped).
    public var removed: UInt32
    public var instance: UInt64
}

/// One slot's new contents.
public struct InventorySlotChange: Codable, Equatable, Sendable {
    public var location: ItemLocation
    public var item: ItemInstance?
    public init(location: ItemLocation, item: ItemInstance?) {
        self.location = location
        self.item = item
    }
}

/// Server → the owner: its inventory changed. Either the whole inventory (`full`) or the slots
/// that changed since the last update.
public struct InventoryUpdate: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var revision: UInt64
    public var full: Inventory?
    public var changes: [InventorySlotChange]
    /// The new money when it changed (deltas only; a full inventory carries its own).
    public var money: Int?

    public init(revision: UInt64, full: Inventory? = nil, changes: [InventorySlotChange] = [], money: Int? = nil) {
        self.revision = revision
        self.full = full
        self.changes = changes
        self.money = money
    }
}

// MARK: Server

/// Runs inventory requests on the server and keeps each owner's mirror up to date. Call
/// `update()` after each `world.update` (and after `messages.update`).
@MainActor
public final class NetInventoryServer {
    public let messages: NetServerMessages
    public let world: World

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        /// Requests that broke no protocol rule but the item rules refused (full bags, wrong slot…).
        public var refused = 0
        /// Requests whose number wasn't above the client's last one.
        public var duplicates = 0
        public var updatesSent = 0
        public var fullUpdatesSent = 0
    }
    public private(set) var stats = Stats()
    /// Called after each handled request with the result (logging, tests).
    public var onResult: ((NetClientID, InventoryRequest, ItemResult) -> Void)?

    private var lastRequest: [NetClientID: UInt32] = [:]
    private var sent: [NetClientID: (entity: Entity, inventory: Inventory)] = [:]

    public init(messages: NetServerMessages, world: World, rateLimit: NetRateLimit = NetRateLimit(perSecond: 20, burst: 40)) {
        self.messages = messages
        self.world = world
        messages.on(InventoryRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
        messages.on(InventorySyncRequest.self, rateLimit: NetRateLimit(perSecond: 2, burst: 4)) { [unowned self] _, context in
            sent[context.client] = nil
            flush(context.client)
        }
    }

    private func handle(_ request: InventoryRequest, _ context: NetMessageContext) throws {
        guard let player = context.player, world.isAlive(player), world.has(Inventory.self, for: player) else {
            throw NetMessageRejected("no player entity with an Inventory")
        }
        let result: ItemResult
        if let last = lastRequest[context.client], request.request <= last {
            stats.duplicates += 1
            result = ItemResult(failure: .duplicateRequest, message: "request \(request.request) was already handled")
        } else {
            lastRequest[context.client] = request.request
            result = run(request, player)
        }
        if result.succeeded { stats.accepted += 1 } else if result.failure != .duplicateRequest { stats.refused += 1 }
        onResult?(context.client, request, result)
        // The changed slots go out before the reply, so the reply finds the mirror up to date.
        flush(context.client)
        context.reply(InventoryReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "",
                                     message: result.message, revision: world.get(Inventory.self, for: player)?.revision ?? 0,
                                     removed: UInt32(clamping: result.removed), instance: result.instance))
    }

    private func run(_ request: InventoryRequest, _ player: Entity) -> ItemResult {
        let count = request.count > 0 ? Int(request.count) : nil
        let expect = request.expect != 0 ? request.expect : nil
        let invalid = ItemResult(failure: .invalidRequest, message: "the request lacks a location")
        switch request.op {
        case .move:
            guard let from = request.from, let to = request.to else { return invalid }
            return world.moveItem(from: from, to: to, count: count, expect: expect, in: player)
        case .split:
            guard let from = request.from, let count else { return invalid }
            return world.splitItem(from: from, count: count, to: request.to, expect: expect, in: player)
        case .equip:
            guard let from = request.from else { return invalid }
            return world.equipItem(from: from, slot: request.slot.isEmpty ? nil : request.slot, expect: expect, in: player)
        case .unequip:
            guard !request.slot.isEmpty else { return invalid }
            return world.unequipItem(request.slot, to: request.to, expect: expect, in: player)
        case .destroy:
            guard let from = request.from else { return invalid }
            return world.destroyItem(at: from, count: count, expect: expect, in: player)
        case .use:
            guard let from = request.from else { return invalid }
            return world.useItem(at: from, target: request.target.flatMap { world.entity(for: $0) }, expect: expect, by: player)
        case .sort:
            return world.sortInventory(of: player)
        case .drop:
            guard let from = request.from else { return invalid }
            return world.dropItem(at: from, count: count, expect: expect, from: player)
        case .loot:
            guard let target = request.target.flatMap({ world.entity(for: $0) }) else {
                return ItemResult(failure: .cannotLoot, message: "nothing to loot there")
            }
            return world.lootItem(from: target, index: Int(request.index), expect: expect, by: player)
        }
    }

    /// Sends every owner what changed in its inventory since the last update.
    public func update() {
        let players = messages.players
        for client in Set(sent.keys).union(lastRequest.keys) where players[client] == nil || !messages.isVerified(client) {
            sent[client] = nil
            lastRequest[client] = nil
        }
        for client in players.keys.sorted() where messages.isVerified(client) { flush(client) }
    }

    /// Sends `client` what changed in its inventory now (other servers call it before their
    /// replies, so a reply finds the client's mirror up to date: `NetVendorServer`, `NetLootServer`).
    public func sendChanges(to client: NetClientID) { flush(client) }

    private func flush(_ client: NetClientID) {
        guard let player = messages.players[client], world.isAlive(player), let inventory = world.get(Inventory.self, for: player) else { return }
        if let last = sent[client], last.entity == player, last.inventory == inventory { return }
        var update = InventoryUpdate(revision: inventory.revision, full: nil, changes: [])
        if let last = sent[client], last.entity == player, Self.sameLayout(last.inventory, inventory) {
            update.changes = Self.changes(from: last.inventory, to: inventory)
            if last.inventory.money != inventory.money { update.money = inventory.money }
        } else {
            update.full = inventory
            stats.fullUpdatesSent += 1
        }
        guard messages.send(update, to: client) else { return }
        stats.updatesSent += 1
        sent[client] = (player, inventory)
    }

    static func sameLayout(_ a: Inventory, _ b: Inventory) -> Bool {
        a.owner == b.owner && a.table == b.table && a.bagSlotCount == b.bagSlotCount && a.characterClass == b.characterClass
            && a.containers.map(\.slots.count) == b.containers.map(\.slots.count)
    }

    static func changes(from a: Inventory, to b: Inventory) -> [InventorySlotChange] {
        var result: [InventorySlotChange] = []
        for (c, container) in b.containers.enumerated() {
            for (s, item) in container.slots.enumerated() where a.containers[c].slots[s] != item {
                result.append(InventorySlotChange(location: .bag(c, s), item: item))
            }
        }
        for slot in Set(a.equipment.keys).union(b.equipment.keys).sorted() where a.equipment[slot] != b.equipment[slot] {
            result.append(InventorySlotChange(location: .equipped(slot), item: b.equipment[slot]))
        }
        return result
    }
}

// MARK: Client

/// The client side: sends inventory requests and mirrors the owner's inventory from the
/// server's updates (nothing is predicted: the bags change when the server says so).
@MainActor
public final class NetInventoryClient {
    public let messages: NetClientMessages
    public let world: World
    /// The local player's entity in the client world: the mirror is written to its `Inventory`.
    public var player: Entity? {
        didSet { writeMirror() }
    }
    /// The server's view of my inventory (nil until the first update).
    public private(set) var inventory: Inventory?

    public struct Stats: Equatable, Sendable {
        public var sent = 0
        public var accepted = 0
        public var refused = 0
        public var updates = 0
        public var fullUpdates = 0
        /// Seconds from a request to its reply, last and largest.
        public var lastReplyDelay: Double = 0
        public var maxReplyDelay: Double = 0
    }
    public private(set) var stats = Stats()
    public var onReply: ((InventoryReply, InventoryRequest) -> Void)?
    /// Called after each update is applied.
    public var onUpdate: ((Inventory) -> Void)?

    private var pending: [UInt32: (request: InventoryRequest, sentAt: Double)] = [:]
    private var nextRequest: UInt32 = 1

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        world.items.isAuthority = false
        messages.on(InventoryReply.self) { [unowned self] reply in receive(reply) }
        messages.on(InventoryUpdate.self) { [unowned self] update in try receive(update) }
    }

    public var pendingRequests: Int { pending.count }
    /// The last request sent.
    public private(set) var lastSentRequest: InventoryRequest?

    /// Sends a request (numbered for you; `expect` filled in from the mirror when 0). Returns its number.
    @discardableResult
    public func send(_ op: InventoryOp, from: ItemLocation? = nil, to: ItemLocation? = nil, slot: String = "", count: Int = 0,
                     expect: UInt64 = 0, target: EntityID? = nil, index: Int = 0) -> UInt32 {
        var request = InventoryRequest(request: nextRequest, op: op, from: from, to: to, slot: slot, count: UInt32(clamping: max(0, count)),
                                       expect: expect, target: target, index: UInt16(clamping: max(0, index)))
        if request.expect == 0, let from, let item = inventory?.item(at: from) { request.expect = item.id }
        if request.expect == 0, op == .unequip, let item = inventory?.equipment[slot] { request.expect = item.id }
        nextRequest &+= 1
        return send(request)
    }

    /// Sends `request` as it is (tests send duplicates and malformed requests this way).
    @discardableResult
    public func send(_ request: InventoryRequest) -> UInt32 {
        if messages.send(request) {
            stats.sent += 1
            lastSentRequest = request
            pending[request.request] = (request, messages.client.time)
        }
        return request.request
    }

    @discardableResult public func move(from: ItemLocation, to: ItemLocation, count: Int = 0) -> UInt32 { send(.move, from: from, to: to, count: count) }
    @discardableResult public func split(from: ItemLocation, count: Int, to: ItemLocation? = nil) -> UInt32 { send(.split, from: from, to: to, count: count) }
    @discardableResult public func equip(from: ItemLocation, slot: String = "") -> UInt32 { send(.equip, from: from, slot: slot) }
    @discardableResult public func unequip(_ slot: String, to: ItemLocation? = nil) -> UInt32 { send(.unequip, to: to, slot: slot) }
    @discardableResult public func destroy(at location: ItemLocation, count: Int = 0) -> UInt32 { send(.destroy, from: location, count: count) }
    @discardableResult public func use(at location: ItemLocation, target: EntityID? = nil) -> UInt32 { send(.use, from: location, target: target) }
    @discardableResult public func sort() -> UInt32 { send(.sort) }
    @discardableResult public func drop(at location: ItemLocation, count: Int = 0) -> UInt32 { send(.drop, from: location, count: count) }
    @discardableResult public func loot(from source: EntityID, index: Int = 0, expect: UInt64 = 0) -> UInt32 {
        send(.loot, expect: expect, target: source, index: index)
    }

    /// Asks the server for the whole inventory again.
    public func requestSync() { _ = messages.send(InventorySyncRequest()) }

    private func receive(_ reply: InventoryReply) {
        guard let sent = pending.removeValue(forKey: reply.request) else { return }
        let delay = messages.client.time - sent.sentAt
        stats.lastReplyDelay = delay
        stats.maxReplyDelay = max(stats.maxReplyDelay, delay)
        if reply.accepted { stats.accepted += 1 } else { stats.refused += 1 }
        onReply?(reply, sent.request)
    }

    private func receive(_ update: InventoryUpdate) throws {
        stats.updates += 1
        if let full = update.full {
            stats.fullUpdates += 1
            inventory = full
        } else {
            guard var mirror = inventory else {
                // A delta before any full state: ask for the whole thing.
                requestSync()
                return
            }
            for change in update.changes {
                if change.location.isEquipment {
                    mirror.equipment[change.location.equipment] = change.item
                } else {
                    guard mirror.isValid(change.location) else {
                        requestSync()
                        return
                    }
                    mirror.containers[change.location.container].slots[change.location.slot] = change.item
                }
            }
            if let money = update.money { mirror.money = money }
            mirror.revision = update.revision
            inventory = mirror
        }
        writeMirror()
        if let inventory { onUpdate?(inventory) }
    }

    private func writeMirror() {
        guard let player, world.isAlive(player), let inventory else { return }
        world.add(inventory, to: player)
    }
}
