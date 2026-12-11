#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// The client side of zone handoffs (ACRO_NEEDS 16, docs/Networking.md "Zone handoff"): one
// world, one set of typed-message handlers and gameplay clients, and the connection to whichever
// zone server owns the player now.
//
// 1. Near a border the zone server sends a `ZoneStandbyOffer` (a token for the neighbor). The
//    client opens a **standby** connection with it: connected and version-checked, receiving and
//    acknowledging snapshots of the neighbor's view, but not applying them (`appliesToWorld`).
// 2. When the handoff commits, the neighbor sends `ZoneControl.switchNow` on the standby. The
//    client switches there and then: the standby takes over the world's replicated entities
//    (`NetClient.takeOver`: entities both servers have keep their `EntityID`, so they don't
//    despawn), the typed messages move to it (`NetClientMessages.rebind`, the gameplay clients
//    keep their state: a cast bar in progress, auras, cooldowns) and the old connection is closed.
//    No loading screen; the world keeps drawing what it has meanwhile.
// 3. A `ZoneRedirect` (wrong server, or no standby) reconnects with a fresh token: a short wait.

@MainActor
public final class NetZoneClient {
    public let world: World
    /// The typed messages (the game's handlers and gameplay clients), on whichever connection is current.
    public let messages: NetClientMessages
    /// The connection to the zone server that owns the player.
    public private(set) var client: NetClient
    /// The current zone's id, once a switch or redirect named it.
    public private(set) var zone: String?
    /// Opens the transport for an address (default: `clientTransport(verifyCertificate:)`; tests use loopbacks).
    public var makeTransport: (NetServerAddress) throws -> (any NetTransport, PeerID)
    /// Applied to every new connection (interpolation delay, timeouts).
    public var configure: (NetClient) -> Void = { _ in }
    /// Prefer the WebSocket address of an offer (browsers can't send UDP).
    public var prefersWebSocket = false
    /// Drop a standby connection after this long without a fresh offer (the player walked away).
    public var standbyLifetime: Double = 25
    /// Called after a switch (the new zone) and a redirect.
    public var onSwitch: ((String) -> Void)?
    public var onRedirect: ((ZoneRedirect) -> Void)?

    public struct Stats: Equatable, Sendable {
        public var offers = 0
        public var standbys = 0
        public var switches = 0
        public var redirects = 0
        /// Standbys dropped (expired, disconnected, refused).
        public var standbysDropped = 0
        /// Client time of the last switch.
        public var lastSwitchTime: Double = 0
        /// Redirects into or out of an instance (the world was cleared).
        public var mapChanges = 0
    }
    public private(set) var stats = Stats()

    private struct Standby {
        var zone: String
        var client: NetClient
        var messages: NetClientMessages
        var lastOffer: Double
        var welcomed = false
    }
    private var standby: Standby?
    private var time: Double = 0
    /// Events the switch took from the standby that the app hasn't seen yet.
    private var carried: [NetClientEvent] = []

    public init(world: World, client: NetClient, messages: NetClientMessages, verifyCertificate: Bool = true) {
        self.world = world
        self.client = client
        self.messages = messages
        makeTransport = { address in try address.clientTransport(verifyCertificate: verifyCertificate) }
        messages.on(ZoneStandbyOffer.self) { [unowned self] offer in receive(offer) }
        messages.on(ZoneRedirect.self) { [unowned self] redirect in receive(redirect) }
    }

    /// Whether a standby connection is open (and to which zone).
    public var standbyZone: String? { standby?.zone }
    public var standbyIsReady: Bool { standby?.welcomed ?? false }

    /// Queues an input on the current connection.
    @discardableResult
    public func sendInput(_ bytes: [UInt8]) -> UInt32 { client.sendInput(bytes) }

    /// Runs the connections (the standby's without applying it), switches when the next zone
    /// says so, and returns the current connection's events the typed messages didn't handle
    /// (connected, disconnected, raw messages), as `NetClientMessages.update` does.
    public func update(dt: Double) -> [NetClientEvent] {
        time += dt
        client.update(dt: dt)
        var out: [NetClientEvent] = []
        if !carried.isEmpty {
            out += messages.process(carried)
            carried = []
        }
        out += messages.update()
        if var s = standby {
            s.client.update(dt: dt)
            let events = s.client.pollEvents()
            if let i = events.firstIndex(where: { if case .message(let bytes) = $0, case .switchNow = ZoneControl(decoding: bytes) { return true }; return false }),
               case .message(let bytes) = events[i], case .switchNow(let zone, _) = ZoneControl(decoding: bytes) {
                _ = s.messages.process(Array(events[..<i]))
                standby = nil
                switchTo(s.client, zone: zone)
                out += messages.process(Array(events[(i + 1)...]))
                return out.filter { if case .message(let b) = $0 { return ZoneControl(decoding: b) == nil }; return true }
            }
            for event in s.messages.process(events) {
                if case .connected = event { s.welcomed = true }
                if case .disconnected = event {
                    stats.standbysDropped += 1
                    standby = nil
                    return out
                }
            }
            if time - s.lastOffer > standbyLifetime {
                s.client.disconnect()
                stats.standbysDropped += 1
                standby = nil
                return out
            }
            standby = s
        }
        return out.filter { if case .message(let b) = $0 { return ZoneControl(decoding: b) == nil }; return true }
    }

    /// Connects to `addresses` with `token` (a reconnect after the zone server went away: the
    /// world service's `/v1/reconnect` gives both), keeping the world. The typed messages move to
    /// the new connection once it is accepted.
    public func reconnect(zone: String?, addresses: [String], token: NetConnectToken) throws {
        let next = try connect(addresses: addresses, token: token)
        standby?.client.disconnect()
        standby = nil
        client.disconnect()
        if Self.isOtherMap(self.zone, zone) {
            // Into or out of an instance (ACRO_NEEDS 17): another scene, nothing carries over.
            client.forgetAppliedEntities()
            stats.mapChanges += 1
        } else {
            next.takeOver(from: client)
        }
        client = next
        messages.rebind(to: next, verified: false)
        self.zone = zone
    }

    /// Leaves the current zone server (and any standby).
    public func disconnect() {
        standby?.client.disconnect()
        standby = nil
        client.disconnect()
    }

    // MARK: Internals

    private func connect(addresses: [String], token: NetConnectToken) throws -> NetClient {
        let parsed = addresses.compactMap(NetServerAddress.init)
        guard let address = parsed.first(where: { $0.isWebSocket == prefersWebSocket }) ?? parsed.first else {
            throw NetServerAddress.Failure.unparsable(addresses.joined(separator: ","))
        }
        let (transport, server) = try makeTransport(address)
        let next = NetClient(world: world, transport: transport, server: server, security: .connectToken(token))
        configure(next)
        return next
    }

    private func receive(_ offer: ZoneStandbyOffer) {
        stats.offers += 1
        if var s = standby, s.zone == offer.zone {
            s.lastOffer = time
            standby = s
            return
        }
        guard let token = try? NetConnectToken(decoding: offer.token) else { return }
        standby?.client.disconnect()
        standby = nil
        do {
            let next = try connect(addresses: offer.addresses, token: token)
            next.appliesToWorld = false
            let standbyMessages = NetClientMessages(client: next, protocolVersion: messages.protocolVersion)
            standbyMessages.onProblem = { _ in }
            standby = Standby(zone: offer.zone, client: next, messages: standbyMessages, lastOffer: time)
            stats.standbys += 1
        } catch {
            EngineLog.warning("zone standby to \(offer.zone) failed: \(error)", category: "net")
        }
    }

    /// Whether moving from zone `a` to `b` changes the scene: into or out of an instance, or between instances.
    static func isOtherMap(_ a: String?, _ b: String?) -> Bool {
        let ia = a.flatMap { InstanceNames.instance(ofZone: $0) }, ib = b.flatMap { InstanceNames.instance(ofZone: $0) }
        return (ia != nil || ib != nil) && ia != ib
    }

    private func receive(_ redirect: ZoneRedirect) {
        guard let token = try? NetConnectToken(decoding: redirect.token) else { return }
        stats.redirects += 1
        do {
            try reconnect(zone: redirect.zone, addresses: redirect.addresses, token: token)
            onRedirect?(redirect)
        } catch {
            EngineLog.warning("zone redirect to \(redirect.zone) failed: \(error)", category: "net")
        }
    }

    private func switchTo(_ next: NetClient, zone: String) {
        next.takeOver(from: client)
        let old = client
        client = next
        messages.rebind(to: next, verified: true)
        old.disconnect()
        self.zone = zone
        stats.switches += 1
        stats.lastSwitchTime = time
        onSwitch?(zone)
    }
}
