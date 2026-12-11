#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked vendors (ACRO_NEEDS 11). Server-authoritative like inventories: a client opens a
// vendor (`VendorRequest` op `open`) and gets a `VendorWindow` (offers with stock, its buyback
// list, the repair cost), sent again whenever that changes; buys, sells, buybacks and repairs are
// numbered requests (a replayed number is refused) that run the vendor World API, each one atomic
// edit of money and items. The inventory mirror (money included) arrives through
// `NetInventoryServer` before the reply.

// MARK: Messages

public enum VendorOp: UInt8, Codable, CaseIterable, Sendable {
    /// Open `vendor`'s window (and keep it updated).
    case open
    case close
    /// Offer `index`, `count` times (0: once). `expectItem`: the item id the client saw there.
    case buy
    /// `count` (0: all) of the item at `from`; `expect`: its instance id.
    case sell
    /// Buyback entry `index`; `expect`: its instance id.
    case buyback
    /// Repair everything.
    case repair
}

/// Client → server: a vendor action.
public struct VendorRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: VendorOp
    public var vendor: EntityID?
    public var index: UInt16
    public var count: UInt32
    public var from: ItemLocation?
    public var expect: UInt64
    public var expectItem: String

    public init(request: UInt32, op: VendorOp, vendor: EntityID? = nil, index: UInt16 = 0, count: UInt32 = 0, from: ItemLocation? = nil,
                expect: UInt64 = 0, expectItem: String = "") {
        self.request = request
        self.op = op
        self.vendor = vendor
        self.index = index
        self.count = count
        self.from = from
        self.expect = expect
        self.expectItem = expectItem
    }
}

/// Server → the requesting client.
public struct VendorReply: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var accepted: Bool
    /// An `ItemFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
    /// Money gained (negative: paid).
    public var money: Int
    /// The money the player has now.
    public var balance: Int
}

/// Server → one client: the open vendor.
public struct VendorWindow: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var vendor: EntityID?
    public var name: String
    public var greeting: String
    public var offers: [VendorOffer]
    /// This player's buyback list, oldest first.
    public var buyback: [VendorBuyback]
    /// What repairing everything costs (-1: this vendor doesn't repair).
    public var repairCost: Int
    public var closed: Bool
}

// MARK: Server

/// Runs vendor requests on the server. Call `update()` after each `world.update`.
@MainActor
public final class NetVendorServer {
    public let messages: NetServerMessages
    public let world: World
    /// Sends inventory changes before replies.
    public weak var inventory: NetInventoryServer?

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var refused = 0
        public var duplicates = 0
        public var windowsSent = 0
    }
    public private(set) var stats = Stats()
    public var onResult: ((NetClientID, VendorRequest, ItemResult) -> Void)?

    private var lastRequest: [NetClientID: UInt32] = [:]
    private var open: [NetClientID: (vendor: Entity, sent: VendorWindow?)] = [:]

    public init(messages: NetServerMessages, world: World, inventory: NetInventoryServer? = nil,
                rateLimit: NetRateLimit = NetRateLimit(perSecond: 20, burst: 40)) {
        self.messages = messages
        self.world = world
        self.inventory = inventory
        messages.on(VendorRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
    }

    private func handle(_ request: VendorRequest, _ context: NetMessageContext) throws {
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
        refreshWindow(context.client)
        context.reply(VendorReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "", message: result.message,
                                  money: result.money, balance: world.get(Inventory.self, for: player)?.money ?? 0))
    }

    private func run(_ request: VendorRequest, _ player: Entity, _ client: NetClientID) -> ItemResult {
        let vendor = request.vendor.flatMap { world.entity(for: $0) }
        if request.op == .close {
            if let state = open.removeValue(forKey: client), let id = state.sent?.vendor {
                _ = messages.send(VendorWindow(vendor: id, name: "", greeting: "", offers: [], buyback: [], repairCost: -1, closed: true), to: client)
            }
            return ItemResult()
        }
        guard let vendor else { return ItemResult(failure: .noVendor, message: "that isn't a vendor") }
        switch request.op {
        case .open:
            if let problem = world.vendorProblem(vendor, for: player) { return ItemResult(failure: problem.failure, message: problem.message) }
            open[client] = (vendor, nil)
            return ItemResult(entity: vendor)
        case .close:
            return ItemResult()
        case .buy:
            return world.buyFromVendor(vendor, index: Int(request.index), quantity: max(1, Int(request.count)),
                                       expect: request.expectItem.isEmpty ? nil : request.expectItem, by: player)
        case .sell:
            guard let from = request.from else { return ItemResult(failure: .invalidRequest, message: "the request lacks a location") }
            return world.sellToVendor(vendor, at: from, count: request.count > 0 ? Int(request.count) : nil,
                                      expect: request.expect != 0 ? request.expect : nil, by: player)
        case .buyback:
            return world.buyBack(from: vendor, index: Int(request.index), expect: request.expect != 0 ? request.expect : nil, by: player)
        case .repair:
            return world.repairAtVendor(vendor, by: player)
        }
    }

    private func window(_ vendor: Entity, for player: Entity) -> VendorWindow? {
        guard world.vendorProblem(vendor, for: player) == nil, let definition = world.vendorDefinition(of: vendor) else { return nil }
        return VendorWindow(vendor: world.ensureID(of: vendor), name: definition.name, greeting: definition.greeting,
                            offers: world.vendorOffers(of: vendor), buyback: world.vendorBuyback(for: player),
                            repairCost: world.repairCost(of: player, at: vendor) ?? -1, closed: false)
    }

    /// The window without its countdowns, to tell real changes from the clock.
    private static func steady(_ w: VendorWindow?) -> VendorWindow? {
        guard var w else { return nil }
        for i in w.offers.indices { w.offers[i].restockIn = 0 }
        return w
    }

    private func refreshWindow(_ client: NetClientID) {
        guard let state = open[client] else { return }
        guard let player = messages.players[client], world.isAlive(player), let current = window(state.vendor, for: player) else {
            open[client] = nil
            if let id = state.sent?.vendor {
                if messages.send(VendorWindow(vendor: id, name: "", greeting: "", offers: [], buyback: [], repairCost: -1, closed: true), to: client) {
                    stats.windowsSent += 1
                }
            }
            return
        }
        guard Self.steady(current) != Self.steady(state.sent) else { return }
        if messages.send(current, to: client) {
            stats.windowsSent += 1
            open[client] = (state.vendor, current)
        }
    }

    /// Sends changed vendor windows (restocks, a walk out of range closes it).
    public func update() {
        let players = messages.players
        for client in Set(open.keys).union(lastRequest.keys) where players[client] == nil || !messages.isVerified(client) {
            open[client] = nil
            lastRequest[client] = nil
        }
        for client in open.keys.sorted() { refreshWindow(client) }
    }
}

// MARK: Client

/// The client side of vendors: requests and the open window.
@MainActor
public final class NetVendorClient {
    public let messages: NetClientMessages
    public let world: World
    public private(set) var window: VendorWindow?

    public struct Stats: Equatable, Sendable {
        public var sent = 0
        public var accepted = 0
        public var refused = 0
        public var windows = 0
    }
    public private(set) var stats = Stats()
    public var onReply: ((VendorReply, VendorRequest) -> Void)?

    private var pending: [UInt32: VendorRequest] = [:]
    private var nextRequest: UInt32 = 1

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        messages.on(VendorReply.self) { [unowned self] reply in
            guard let request = pending.removeValue(forKey: reply.request) else { return }
            if reply.accepted { stats.accepted += 1 } else { stats.refused += 1 }
            onReply?(reply, request)
        }
        messages.on(VendorWindow.self) { [unowned self] window in
            stats.windows += 1
            self.window = window.closed ? nil : window
        }
    }

    public var pendingRequests: Int { pending.count }
    /// The last request sent.
    public private(set) var lastSentRequest: VendorRequest?

    @discardableResult
    public func send(_ op: VendorOp, vendor: EntityID? = nil, index: Int = 0, count: Int = 0, from: ItemLocation? = nil, expect: UInt64 = 0,
                     expectItem: String = "") -> UInt32 {
        let request = VendorRequest(request: nextRequest, op: op, vendor: vendor ?? window?.vendor, index: UInt16(clamping: max(0, index)),
                                    count: UInt32(clamping: max(0, count)), from: from, expect: expect, expectItem: expectItem)
        nextRequest &+= 1
        return send(request)
    }

    /// Sends `request` as it is (tests replay requests this way).
    @discardableResult
    public func send(_ request: VendorRequest) -> UInt32 {
        if messages.send(request) {
            stats.sent += 1
            pending[request.request] = request
            lastSentRequest = request
        }
        return request.request
    }

    @discardableResult public func open(_ vendor: EntityID) -> UInt32 { send(.open, vendor: vendor) }
    @discardableResult public func close() -> UInt32 { send(.close) }
    /// Buys offer `index` `quantity` times (checks the item id the window shows there).
    @discardableResult public func buy(_ index: Int, quantity: Int = 1) -> UInt32 {
        let item = window?.offers.first { $0.index == index }?.item.item ?? ""
        return send(.buy, index: index, count: quantity, expectItem: item)
    }
    @discardableResult public func sell(at location: ItemLocation, count: Int = 0, expect: UInt64 = 0) -> UInt32 {
        send(.sell, count: count, from: location, expect: expect)
    }
    @discardableResult public func buyBack(_ index: Int) -> UInt32 {
        let id = window?.buyback.indices.contains(index) == true ? window!.buyback[index].item.id : 0
        return send(.buyback, index: index, expect: id)
    }
    @discardableResult public func repair() -> UInt32 { send(.repair) }
}
