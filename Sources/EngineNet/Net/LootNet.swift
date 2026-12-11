#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked corpse loot and group rolls (ACRO_NEEDS 11). The server owns all loot:
//
// - A client opens a corpse (`LootRequest` op `open`) and gets a `LootWindow` of what *it* sees:
//   the shared items, then its own per-player items (quest drops nobody else is sent), which are
//   locked (being rolled for or held for the master looter) and the money. The window is sent
//   again whenever that changes, and closed when the corpse is gone. Items are taken with the
//   inventory's `loot` request (`NetInventoryClient.loot`, an index into this window).
// - Group loot events (`World.loot.events`) go to the group's members as typed messages:
//   `LootRollStart`, `LootRollChoiceMade`, `LootRollValue`, `LootRollEnd` (winner, or nobody when
//   everyone passed), and `LootNotice` (master looter assignments, money shares). Members answer
//   with `LootRequest` op `choose`; a roll that times out passes for whoever didn't choose.
// - Requests are numbered per client like inventory requests: a replayed number is refused.

// MARK: Messages

/// What a `LootRequest` asks for.
public enum LootOp: UInt8, Codable, CaseIterable, Sendable {
    /// Open `corpse`'s loot window (and keep it updated).
    case open
    /// Close the loot window.
    case close
    /// Take `corpse`'s money (split with the group).
    case money
    /// `choice` in roll `roll`.
    case choose
    /// Master looter: give item `index` of `corpse` to `to`.
    case assign
}

/// Client → server: a loot action.
public struct LootRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: LootOp
    public var corpse: EntityID?
    public var roll: UInt32
    public var choice: LootChoice
    public var index: UInt16
    /// The instance id the client saw (assign); 0 skips the check.
    public var expect: UInt64
    /// The owner an assignment goes to.
    public var to: String

    public init(request: UInt32, op: LootOp, corpse: EntityID? = nil, roll: UInt32 = 0, choice: LootChoice = .pass, index: UInt16 = 0,
                expect: UInt64 = 0, to: String = "") {
        self.request = request
        self.op = op
        self.corpse = corpse
        self.roll = roll
        self.choice = choice
        self.index = index
        self.expect = expect
        self.to = to
    }
}

/// Server → the requesting client: done or refused.
public struct LootReply: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var accepted: Bool
    /// An `ItemFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
    /// Money gained (op money).
    public var money: Int
}

/// One line of a loot window.
public struct LootWindowItem: Codable, Equatable, Sendable {
    /// The index to loot it by (`InventoryRequest.index`).
    public var index: UInt16
    public var item: ItemInstance
    /// Being rolled for, or waiting for the master looter.
    public var locked: Bool
    /// Only this player sees it (a quest drop, a won item waiting for bag room).
    public var personal: Bool
}

/// Server → one client: what it sees in a corpse's loot.
public struct LootWindow: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var corpse: EntityID?
    public var items: [LootWindowItem]
    public var money: Int
    /// Whether it may take the shared items (else only its personal ones).
    public var mayTakeShared: Bool
    /// The corpse is gone or nothing is left for this player: the window closed.
    public var closed: Bool
}

/// Server → the group: a need / greed / pass roll began.
public struct LootRollStart: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var roll: UInt32
    public var corpse: EntityID?
    public var item: String
    public var count: UInt32
    public var instance: UInt64
    public var quality: ItemQuality
    /// Seconds to choose before it passes for you.
    public var timeout: Double
    public var members: [String]
}

/// Server → the group: a member chose (`timedOut`: they didn't, and passed).
public struct LootRollChoiceMade: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var roll: UInt32
    public var player: String
    public var choice: LootChoice
    public var timedOut: Bool
}

/// Server → the group: a member rolled `value` (1-100).
public struct LootRollValue: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var roll: UInt32
    public var player: String
    public var choice: LootChoice
    public var value: UInt8
}

/// Server → the group: the roll is over. `winner` is empty when everyone passed (the item is then free for the looters).
public struct LootRollEnd: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var roll: UInt32
    public var winner: String
    public var choice: LootChoice?
    public var value: UInt8
    public var item: String
    public var count: UInt32
}

/// Server → the group: something else happened with group loot.
public struct LootNotice: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    /// "assigned" (the master looter gave `item` to `player`) or "money" (`player` got `value`).
    public var kind: String
    public var player: String
    public var item: String
    public var count: UInt32
    public var value: Int
}

// MARK: Server

/// Runs loot requests on the server, keeps clients' loot windows current and tells groups about
/// rolls. Call `update()` after each `world.update` (and after `messages.update`).
@MainActor
public final class NetLootServer {
    public let messages: NetServerMessages
    public let world: World
    /// Sends inventory changes before replies (so a reply finds the mirror current).
    public weak var inventory: NetInventoryServer?

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var refused = 0
        public var duplicates = 0
        public var windowsSent = 0
        public var eventsSent = 0
    }
    public private(set) var stats = Stats()
    public var onResult: ((NetClientID, LootRequest, ItemResult) -> Void)?

    private var lastRequest: [NetClientID: UInt32] = [:]
    private var open: [NetClientID: (corpse: Entity, sent: LootWindow?)] = [:]
    private var lastEvent: Int

    public init(messages: NetServerMessages, world: World, inventory: NetInventoryServer? = nil,
                rateLimit: NetRateLimit = NetRateLimit(perSecond: 20, burst: 40)) {
        self.messages = messages
        self.world = world
        self.inventory = inventory
        lastEvent = world.loot.lastSequence
        messages.on(LootRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
    }

    private func handle(_ request: LootRequest, _ context: NetMessageContext) throws {
        guard let player = context.player, world.isAlive(player), world.has(Inventory.self, for: player) else {
            throw NetMessageRejected("no player entity with an Inventory")
        }
        let result: ItemResult
        if let last = lastRequest[context.client], request.request <= last {
            stats.duplicates += 1
            result = ItemResult(failure: .duplicateRequest, message: "request \(request.request) was already handled")
        } else {
            lastRequest[context.client] = request.request
            result = run(request, player, context.client)
        }
        if result.succeeded { stats.accepted += 1 } else if result.failure != .duplicateRequest { stats.refused += 1 }
        onResult?(context.client, request, result)
        inventory?.sendChanges(to: context.client)
        sendEvents()
        refreshWindow(context.client)
        context.reply(LootReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "", message: result.message,
                                money: result.money))
    }

    private func run(_ request: LootRequest, _ player: Entity, _ client: NetClientID) -> ItemResult {
        let corpse = request.corpse.flatMap { world.entity(for: $0) }
        switch request.op {
        case .open:
            guard let corpse else { return ItemResult(failure: .cannotLoot, message: "nothing to loot there") }
            if let problem = world.lootProblem(corpse, for: player) { return ItemResult(failure: problem.failure, message: problem.message) }
            open[client] = (corpse, nil)
            return ItemResult(entity: corpse)
        case .close:
            if let window = open.removeValue(forKey: client), let id = window.sent?.corpse {
                _ = messages.send(LootWindow(corpse: id, items: [], money: 0, mayTakeShared: false, closed: true), to: client)
            }
            return ItemResult()
        case .money:
            guard let corpse else { return ItemResult(failure: .cannotLoot, message: "nothing to loot there") }
            return world.lootMoney(from: corpse, by: player)
        case .choose:
            return world.chooseLoot(roll: request.roll, request.choice, by: player)
        case .assign:
            guard let corpse else { return ItemResult(failure: .cannotLoot, message: "nothing to loot there") }
            return world.assignLoot(from: corpse, index: Int(request.index), to: request.to, expect: request.expect != 0 ? request.expect : nil, by: player)
        }
    }

    /// Owner → client, for verified clients with a player entity.
    private func clientsByOwner() -> [String: NetClientID] {
        var out: [String: NetClientID] = [:]
        for (client, entity) in messages.players where messages.isVerified(client) {
            if let owner = world.get(Inventory.self, for: entity)?.owner, !owner.isEmpty { out[owner] = client }
        }
        return out
    }

    /// Sends loot events since the last call to the group members they concern.
    private func sendEvents() {
        let events = Array(world.loot.events(after: lastEvent))
        lastEvent = world.loot.lastSequence
        guard !events.isEmpty else { return }
        let clients = clientsByOwner()
        for event in events {
            let to = event.members.compactMap { clients[$0] }
            guard !to.isEmpty else { continue }
            let sent: Bool
            switch event.kind {
            case .filled:
                continue
            case .rollStarted:
                sent = messages.send(LootRollStart(roll: event.roll, corpse: world.ensureID(of: event.corpse), item: event.item,
                                                   count: UInt32(clamping: event.count), instance: event.instance, quality: event.quality,
                                                   timeout: event.timeout, members: event.members), to: to)
            case .choice:
                sent = messages.send(LootRollChoiceMade(roll: event.roll, player: event.player, choice: event.choice ?? .pass, timedOut: event.timedOut), to: to)
            case .rolled:
                sent = messages.send(LootRollValue(roll: event.roll, player: event.player, choice: event.choice ?? .greed,
                                                   value: UInt8(clamping: event.value)), to: to)
            case .won, .allPassed:
                sent = messages.send(LootRollEnd(roll: event.roll, winner: event.kind == .won ? event.player : "", choice: event.choice,
                                                 value: UInt8(clamping: event.value), item: event.item, count: UInt32(clamping: event.count)), to: to)
            case .assigned, .money:
                sent = messages.send(LootNotice(kind: event.kind.rawValue, player: event.player, item: event.item, count: UInt32(clamping: event.count),
                                                value: event.value), to: to)
            }
            if sent { stats.eventsSent += 1 }
        }
    }

    /// What `player` sees of `corpse` now (nil: nothing left for it, or the corpse is gone).
    private func window(_ corpse: Entity, for player: Entity) -> LootWindow? {
        guard world.isAlive(corpse), let loot = world.get(Loot.self, for: corpse) else { return nil }
        let owner = world.get(Inventory.self, for: player)?.owner ?? ""
        let shared = loot.mayTakeShared(owner)
        let own = loot.personal[owner] ?? []
        guard shared || !own.isEmpty else { return nil }
        var items: [LootWindowItem] = []
        for (i, item) in loot.items.enumerated() {
            items.append(LootWindowItem(index: UInt16(clamping: i), item: item, locked: loot.locked.contains(item.id), personal: false))
        }
        for (i, item) in own.enumerated() {
            items.append(LootWindowItem(index: UInt16(clamping: loot.items.count + i), item: item, locked: false, personal: true))
        }
        return LootWindow(corpse: world.ensureID(of: corpse), items: items, money: shared ? loot.money : 0, mayTakeShared: shared, closed: false)
    }

    private func refreshWindow(_ client: NetClientID) {
        guard let state = open[client] else { return }
        guard let player = messages.players[client], world.isAlive(player), let current = window(state.corpse, for: player) else {
            open[client] = nil
            if let id = state.sent?.corpse {
                if messages.send(LootWindow(corpse: id, items: [], money: 0, mayTakeShared: false, closed: true), to: client) { stats.windowsSent += 1 }
            }
            return
        }
        guard current != state.sent else { return }
        if messages.send(current, to: client) {
            stats.windowsSent += 1
            open[client] = (state.corpse, current)
        }
    }

    /// Sends group loot events and changed loot windows.
    public func update() {
        let players = messages.players
        for client in Set(open.keys).union(lastRequest.keys) where players[client] == nil || !messages.isVerified(client) {
            open[client] = nil
            lastRequest[client] = nil
        }
        sendEvents()
        for client in open.keys.sorted() { refreshWindow(client) }
    }
}

// MARK: Client

/// The client side of loot: sends loot requests, keeps the open loot window and the group's rolls.
@MainActor
public final class NetLootClient {
    public let messages: NetClientMessages
    public let world: World
    /// The open loot window (nil: none).
    public private(set) var window: LootWindow?
    /// Rolls in progress, by id.
    public private(set) var rolls: [UInt32: LootRollStart] = [:]
    /// Finished rolls, by id.
    public private(set) var finished: [UInt32: LootRollEnd] = [:]
    /// Every roll value seen, by roll.
    public private(set) var values: [UInt32: [LootRollValue]] = [:]
    /// Every choice seen, by roll.
    public private(set) var choices: [UInt32: [LootRollChoiceMade]] = [:]
    public private(set) var notices: [LootNotice] = []

    public var onRollStart: ((LootRollStart) -> Void)?
    public var onRollEnd: ((LootRollEnd) -> Void)?
    public var onReply: ((LootReply, LootRequest) -> Void)?
    public var onWindow: ((LootWindow) -> Void)?

    private var pending: [UInt32: LootRequest] = [:]
    private var nextRequest: UInt32 = 1

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        world.loot.isAuthority = false
        messages.on(LootReply.self) { [unowned self] reply in
            guard let request = pending.removeValue(forKey: reply.request) else { return }
            onReply?(reply, request)
        }
        messages.on(LootWindow.self) { [unowned self] window in
            self.window = window.closed ? nil : window
            onWindow?(window)
        }
        messages.on(LootRollStart.self) { [unowned self] start in
            rolls[start.roll] = start
            onRollStart?(start)
        }
        messages.on(LootRollChoiceMade.self) { [unowned self] choice in choices[choice.roll, default: []].append(choice) }
        messages.on(LootRollValue.self) { [unowned self] value in values[value.roll, default: []].append(value) }
        messages.on(LootRollEnd.self) { [unowned self] end in
            rolls[end.roll] = nil
            finished[end.roll] = end
            onRollEnd?(end)
        }
        messages.on(LootNotice.self) { [unowned self] notice in notices.append(notice) }
    }

    public var pendingRequests: Int { pending.count }

    /// Sends a loot request (numbered for you). Returns its number.
    @discardableResult
    public func send(_ op: LootOp, corpse: EntityID? = nil, roll: UInt32 = 0, choice: LootChoice = .pass, index: Int = 0, expect: UInt64 = 0,
                     to: String = "") -> UInt32 {
        let request = LootRequest(request: nextRequest, op: op, corpse: corpse, roll: roll, choice: choice, index: UInt16(clamping: max(0, index)),
                                  expect: expect, to: to)
        nextRequest &+= 1
        return send(request)
    }

    /// Sends `request` as it is (tests replay requests this way).
    @discardableResult
    public func send(_ request: LootRequest) -> UInt32 {
        if messages.send(request) { pending[request.request] = request }
        return request.request
    }

    @discardableResult public func open(_ corpse: EntityID) -> UInt32 { send(.open, corpse: corpse) }
    @discardableResult public func close() -> UInt32 { send(.close) }
    @discardableResult public func takeMoney(_ corpse: EntityID) -> UInt32 { send(.money, corpse: corpse) }
    @discardableResult public func choose(_ roll: UInt32, _ choice: LootChoice) -> UInt32 { send(.choose, roll: roll, choice: choice) }
    @discardableResult public func assign(_ corpse: EntityID, index: Int, to owner: String, expect: UInt64 = 0) -> UInt32 {
        send(.assign, corpse: corpse, index: index, expect: expect, to: owner)
    }
}
