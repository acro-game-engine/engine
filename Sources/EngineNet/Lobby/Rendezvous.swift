#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// NAT punch-through with a relay fallback (Roadmap 8B, docs/Networking.md "NAT punch-through and
// relays"). Players behind home routers can't accept connections, so a small server everyone can
// reach (the rendezvous server, which a game hosts itself: `GameRunner rendezvous`) introduces
// them: each player's `PunchTransport` registers its token there, the server tells both sides the
// other's public address (as the server saw it) and local address, and both send probes at once,
// which opens a hole in each NAT for the other's packets. When no probe gets through within
// `punchTimeout` (symmetric NATs, strict firewalls), traffic goes through the server instead
// (relayed). Until then datagrams already flow through the relay, so a connection starts at once.
//
// Everything is one UDP socket per player (the hole is for that socket's port), and datagrams on
// it start with a tag byte:
//   'L'  lobby protocol, to and from the rendezvous server's `LobbyServer` (LobbyServer.swift)
//   'C'  control: register / connect requests, registered / introduce / unknown answers
//   'R'  relayed data: 8-byte token (the destination going up, the source coming down), payload
//   'P'  probe: kind (0 ping, 1 pong), 8-byte sender token, 8-byte nonce
//   'D'  direct data between players
// `PunchTransport` is a `NetTransport`, so a `NetServer` / `NetClient` runs over it unchanged:
// its peers are other players' tokens, whether reached directly or through the relay.
//
// Tokens are random 64-bit numbers a player picks per session and shares (in its lobby member
// data, `PunchTransport.lobbyKey`; the host's in the match address, "punch:<hex>"). The server
// relays only from the address a token registered from, and only between tokens one of which
// asked to connect to the other.

/// The rendezvous protocol's control messages.
enum RendezvousWire {
    static let lobby: UInt8 = 0x4C   // 'L'
    static let control: UInt8 = 0x43 // 'C'
    static let relay: UInt8 = 0x52   // 'R'
    static let probe: UInt8 = 0x50   // 'P'
    static let direct: UInt8 = 0x44  // 'D'

    enum Control: Codable, Equatable, Sendable {
        /// Client → server: I am `token`; `local` is my own address ("host:port").
        case register(token: UInt64, local: String)
        /// Server → client: registered; `observed` is the address the server sees.
        case registered(observed: String)
        /// Client → server: introduce me to `token`.
        case connect(token: UInt64)
        /// Server → both: `token` is at these addresses (public first).
        case introduce(token: UInt64, candidates: [String])
        /// Server → client: `token` isn't registered.
        case unknown(token: UInt64)
    }

    static func encode(_ control: Control) -> [UInt8] {
        [Self.control] + ((try? NetBinaryEncoder().encode(control)) ?? [])
    }

    static func decodeControl(_ bytes: [UInt8]) -> Control? {
        guard bytes.first == control else { return nil }
        return try? NetBinaryDecoder().decode(Control.self, from: Array(bytes.dropFirst()))
    }

    static func token(_ bytes: [UInt8], at offset: Int) -> UInt64? {
        guard bytes.count >= offset + 8 else { return nil }
        var value: UInt64 = 0
        for i in 0..<8 { value |= UInt64(bytes[offset + i]) << (8 * UInt64(i)) }
        return value
    }

    static func bytes(_ value: UInt64) -> [UInt8] { (0..<8).map { UInt8(truncatingIfNeeded: value >> (8 * UInt64($0))) } }

    static func address(_ text: String) -> NetAddress? {
        guard let (host, port) = NetAddress.splitEndpoint(text, defaultPort: 0) else { return nil }
        return NetAddress(host: host, port: port)
    }
}

/// A token as text (16 hex digits), as match addresses and member data carry it.
public enum PunchToken {
    /// The lobby member data key for a player's token (`PunchTransport.lobbyKey`; here too, so
    /// platforms without sockets, such as WebAssembly, can read lobby data).
    public static let lobbyKey = "acro.punch"

    public static func text(_ token: UInt64) -> String {
        let hex = String(token, radix: 16)
        return String(repeating: "0", count: max(0, 16 - hex.count)) + hex
    }

    public static func parse(_ text: String) -> UInt64? {
        let body = text.hasPrefix("punch:") ? String(text.dropFirst(6)) : text
        return UInt64(body, radix: 16)
    }

    /// The match address for a host reached by punch-through: "punch:<hex>".
    public static func matchAddress(_ token: UInt64) -> String { "punch:" + text(token) }
}

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)

/// The self-hostable rendezvous server: the lobby service (`lobby`), introductions for NAT
/// punch-through and the relay fallback, on one UDP port. Poll it from a loop
/// (`RendezvousHost` in Engine runs one with a health endpoint; `GameRunner rendezvous`).
@MainActor
public final class RendezvousServer {
    public struct Options: Sendable {
        /// Seconds a registration lasts without a datagram from its token.
        public var registrationTimeout: Double = 30
        /// Relayed bytes a token may send per second (a token bucket of one second's worth).
        public var relayBytesPerSecond: Double = 512 * 1024
        public var maxRegistrations = 10_000
        public init() {}
    }

    public struct Stats: Codable, Equatable, Sendable {
        public var registrations = 0
        public var introductions = 0
        public var relayedPackets = 0
        public var relayedBytes = 0
        /// Relay packets refused: unknown or unintroduced tokens, a spoofed source, over the rate.
        public var relayDropped = 0
        public var lobbies = 0
        public var lobbyMembers = 0
        public var hostMigrations = 0
    }

    private struct Registration {
        var peer: PeerID
        var local: String
        var lastSeen: Double
        var budget: Double
        var lastRefill: Double
        /// Tokens it was introduced to (relay is allowed between them).
        var introduced: Set<UInt64> = []
    }

    public let transport: UDPTransport
    public let options: Options
    public let lobby: LobbyServer
    private var registrations: [UInt64: Registration] = [:]
    private var tokenOfPeer: [PeerID: UInt64] = [:]
    private var relayStats = Stats()

    /// Serves on `transport` (bind a known port: `UDPTransport(host: "::", port: 7790)`).
    public init(transport: UDPTransport, options: Options = Options(), lobbyOptions: LobbyServer.Options = LobbyServer.Options()) {
        self.transport = transport
        self.options = options
        lobby = LobbyServer(options: lobbyOptions)
    }

    public var port: UInt16 { transport.port }

    public var stats: Stats {
        var stats = relayStats
        stats.registrations = registrations.count
        stats.lobbies = lobby.stats.lobbies
        stats.lobbyMembers = lobby.stats.members
        stats.hostMigrations = lobby.stats.hostMigrations
        return stats
    }

    /// Receives and answers everything waiting, then expires registrations and lobby members.
    /// `now` is seconds on any steady clock.
    public func poll(now: Double) {
        for datagram in transport.receive() {
            guard let tag = datagram.bytes.first else { continue }
            switch tag {
            case RendezvousWire.lobby:
                for (peer, bytes) in lobby.handle(datagram.bytes, from: datagram.from, now: now) { transport.send(bytes, to: peer) }
            case RendezvousWire.control:
                if let control = RendezvousWire.decodeControl(datagram.bytes) { handle(control, from: datagram.from, now: now) }
            case RendezvousWire.relay:
                relay(datagram.bytes, from: datagram.from, now: now)
            default:
                break
            }
        }
        for (peer, bytes) in lobby.update(now: now) { transport.send(bytes, to: peer) }
        for (token, registration) in registrations where now - registration.lastSeen > options.registrationTimeout {
            registrations[token] = nil
            if tokenOfPeer[registration.peer] == token { tokenOfPeer[registration.peer] = nil }
        }
    }

    private func handle(_ control: RendezvousWire.Control, from peer: PeerID, now: Double) {
        switch control {
        case .register(let token, let local):
            guard token != 0 else { return }
            // A token belongs to the address that registered it first, until it expires.
            if let existing = registrations[token], existing.peer != peer { return }
            guard registrations[token] != nil || registrations.count < options.maxRegistrations else { return }
            if registrations[token] == nil {
                registrations[token] = Registration(peer: peer, local: local, lastSeen: now, budget: options.relayBytesPerSecond,
                                                    lastRefill: now)
            }
            registrations[token]?.lastSeen = now
            registrations[token]?.local = local
            tokenOfPeer[peer] = token
            let observed = transport.address(of: peer)?.description ?? ""
            transport.send(RendezvousWire.encode(.registered(observed: observed)), to: peer)
        case .connect(let target):
            guard let source = tokenOfPeer[peer], registrations[source] != nil else { return }
            registrations[source]?.lastSeen = now
            guard let other = registrations[target], target != source else {
                transport.send(RendezvousWire.encode(.unknown(token: target)), to: peer)
                return
            }
            registrations[source]?.introduced.insert(target)
            registrations[target]?.introduced.insert(source)
            relayStats.introductions += 1
            transport.send(RendezvousWire.encode(.introduce(token: target, candidates: candidates(other))), to: peer)
            transport.send(RendezvousWire.encode(.introduce(token: source, candidates: candidates(registrations[source]!))), to: other.peer)
        case .registered, .introduce, .unknown:
            break
        }
    }

    /// Where a registered client can be reached: its address as seen here, then its own.
    private func candidates(_ registration: Registration) -> [String] {
        var list: [String] = []
        if let observed = transport.address(of: registration.peer)?.description { list.append(observed) }
        if !registration.local.isEmpty, !list.contains(registration.local) { list.append(registration.local) }
        return list
    }

    private func relay(_ bytes: [UInt8], from peer: PeerID, now: Double) {
        guard let target = RendezvousWire.token(bytes, at: 1), let source = tokenOfPeer[peer], var registration = registrations[source],
              registration.introduced.contains(target), let destination = registrations[target] else {
            relayStats.relayDropped += 1
            return
        }
        let payload = bytes.count - 9
        registration.budget = min(options.relayBytesPerSecond,
                                  registration.budget + (now - registration.lastRefill) * options.relayBytesPerSecond)
        registration.lastRefill = now
        registration.lastSeen = now
        guard registration.budget >= Double(payload) else {
            registrations[source] = registration
            relayStats.relayDropped += 1
            return
        }
        registration.budget -= Double(payload)
        registrations[source] = registration
        transport.send([RendezvousWire.relay] + RendezvousWire.bytes(source) + bytes[9...], to: destination.peer)
        relayStats.relayedPackets += 1
        relayStats.relayedBytes += payload
    }
}

/// A `NetTransport` between players over one UDP socket, with NAT punch-through and the relay
/// fallback through a `RendezvousServer` (see the notes at the top of Rendezvous.swift). Its peers
/// are other players' tokens: `connect(to:)` makes one; players that connect to this one show up
/// by themselves (a host's `NetServer` sees them as new peers).
public final class PunchTransport: NetTransport {
    public struct Options: Sendable {
        /// Seconds of probing before a peer is relayed.
        public var punchTimeout: Double = 3
        /// Seconds between probes while punching.
        public var probeInterval: Double = 0.1
        /// Seconds between registrations (they keep the server's mapping, and this socket's NAT mapping, alive).
        public var registerInterval: Double = 5
        /// Seconds between keep-alive probes on a direct route.
        public var directKeepAlive: Double = 10
        /// Never punch: every peer is relayed.
        public var forceRelay = false
        /// Drop every probe that arrives, as a NAT that never lets one through would (tests of the fallback).
        public var dropProbes = false
        public init() {}
    }

    /// How a peer is reached.
    public enum Route: Equatable, Sendable {
        /// Probing (datagrams go through the relay meanwhile).
        case punching
        case direct(NetAddress)
        case relayed
    }

    private struct Peer {
        var token: UInt64
        var route: Route = .punching
        var candidates: [NetAddress] = []
        var introduced = false
        var started: Double
        var lastProbe = -Double.infinity
        var lastConnectRequest = -Double.infinity
    }

    /// The lobby member data key for a player's token.
    public static let lobbyKey = PunchToken.lobbyKey

    public let socket: UDPTransport
    public let token: UInt64
    public var options: Options
    private let server: PeerID
    private let clock: () -> Double
    private var peers: [PeerID: Peer] = [:]
    private var peerOfToken: [UInt64: PeerID] = [:]
    private var nextPeer: UInt64 = 1
    private var lastRegister = -Double.infinity
    private var lobbyInbox: [NetDatagram] = []
    private var nonce: UInt64 = 1

    /// The address the rendezvous server sees for this socket, once registered.
    public private(set) var observedAddress: String?
    public var isRegistered: Bool { observedAddress != nil }

    /// `socket` is this player's only socket (bind port 0 on every interface); `rendezvous` the
    /// server's address. `clock` gives seconds (the default: the system's uptime).
    public init(socket: UDPTransport, rendezvous: NetAddress, token: UInt64 = UInt64.random(in: 1...UInt64.max),
                options: Options = Options(), clock: (() -> Double)? = nil) {
        self.socket = socket
        self.token = token
        self.options = options
        server = socket.peer(rendezvous)
        self.clock = clock ?? { ProcessInfo.processInfo.systemUptime }
        register(now: self.clock())
    }

    /// The peer for another player's token (from its lobby member data or a "punch:" match
    /// address). Asks the server to introduce both sides; datagrams sent before the route is
    /// known go through the relay.
    public func connect(to token: UInt64) -> PeerID {
        let peer = peer(for: token)
        requestIntroduction(peer, now: clock())
        return peer
    }

    /// How `peer` is reached (nil for an unknown peer).
    public func route(of peer: PeerID) -> Route? { peers[peer]?.route }
    /// The token of a peer.
    public func token(of peer: PeerID) -> UInt64? { peers[peer]?.token }
    public func peer(forToken token: UInt64) -> PeerID? { peerOfToken[token] }

    /// A transport for a `NetLobbyBackend` on this same socket (its server peer is `lobbyServer`).
    public lazy var lobbyChannel: LobbyChannel = LobbyChannel(owner: self)
    public var lobbyServer: PeerID { LobbyChannel.serverPeer }

    private func peer(for token: UInt64) -> PeerID {
        if let peer = peerOfToken[token] { return peer }
        let peer = PeerID(nextPeer)
        nextPeer += 1
        peers[peer] = Peer(token: token, started: clock())
        peerOfToken[token] = peer
        if options.forceRelay { peers[peer]?.route = .relayed }
        return peer
    }

    private func register(now: Double) {
        lastRegister = now
        let local = socket.localAddress
        // A socket on every interface reports its loopback address (players on one machine).
        let host = local.bytes.allSatisfy { $0 == 0 } ? (local.family == .ipv4 ? "127.0.0.1" : "::1") : local.host
        let text = NetAddress(host: host, port: local.port)?.description ?? ""
        socket.send(RendezvousWire.encode(.register(token: token, local: text)), to: server)
    }

    private func requestIntroduction(_ peer: PeerID, now: Double) {
        guard let token = peers[peer]?.token else { return }
        peers[peer]?.lastConnectRequest = now
        socket.send(RendezvousWire.encode(.connect(token: token)), to: server)
    }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard let state = peers[peer] else { return }
        if case .direct(let address) = state.route {
            socket.send([RendezvousWire.direct] + bytes, to: socket.peer(address))
        } else {
            socket.send([RendezvousWire.relay] + RendezvousWire.bytes(state.token) + bytes, to: server)
        }
    }

    public func receive() -> [NetDatagram] {
        let now = clock()
        var received = takeStashed()
        for datagram in socket.receive() {
            guard let tag = datagram.bytes.first else { continue }
            let fromServer = datagram.from == server
            switch tag {
            case RendezvousWire.lobby where fromServer:
                lobbyInbox.append(NetDatagram(from: LobbyChannel.serverPeer, bytes: datagram.bytes))
            case RendezvousWire.control where fromServer:
                if let control = RendezvousWire.decodeControl(datagram.bytes) { handle(control, now: now) }
            case RendezvousWire.relay where fromServer:
                guard let source = RendezvousWire.token(datagram.bytes, at: 1) else { continue }
                let peer = peer(for: source)
                received.append(NetDatagram(from: peer, bytes: Array(datagram.bytes[9...])))
            case RendezvousWire.probe:
                handleProbe(datagram, now: now)
            case RendezvousWire.direct:
                guard let address = socket.address(of: datagram.from),
                      let peer = peers.first(where: { $0.value.route == .direct(address) })?.key else { continue }
                received.append(NetDatagram(from: peer, bytes: Array(datagram.bytes.dropFirst())))
            default:
                break
            }
        }
        tick(now: now)
        return received
    }

    private func handle(_ control: RendezvousWire.Control, now: Double) {
        switch control {
        case .registered(let observed):
            observedAddress = observed
        case .introduce(let token, let candidates):
            let peer = peer(for: token)
            peers[peer]?.introduced = true
            peers[peer]?.candidates = candidates.compactMap(RendezvousWire.address)
            if peers[peer]?.route == .punching { peers[peer]?.started = now }
        case .unknown(let token):
            // Not registered yet (it may be starting): ask again on the next tick.
            if let peer = peerOfToken[token] { peers[peer]?.lastConnectRequest = now - 0.5 }
        case .register, .connect:
            break
        }
    }

    private func handleProbe(_ datagram: NetDatagram, now: Double) {
        let bytes = datagram.bytes
        guard !options.dropProbes, bytes.count >= 18, let sender = RendezvousWire.token(bytes, at: 2),
              let address = socket.address(of: datagram.from), let peer = peerOfToken[sender], var state = peers[peer] else { return }
        if bytes[1] == 0 {
            // Ping: answer from this socket, which also opens our NAT towards it.
            socket.send([RendezvousWire.probe, 1] + RendezvousWire.bytes(token) + Array(bytes[10..<18]), to: datagram.from)
        } else if !options.forceRelay, state.route == .punching {
            // Pong: both directions work.
            state.route = .direct(address)
            peers[peer] = state
        }
    }

    private func tick(now: Double) {
        if now - lastRegister >= (isRegistered ? options.registerInterval : 0.25) { register(now: now) }
        for (id, peer) in peers {
            switch peer.route {
            case .punching:
                if !peer.introduced {
                    if now - peer.lastConnectRequest >= 0.5 { requestIntroduction(id, now: now) }
                    continue
                }
                if now - peer.started > options.punchTimeout {
                    peers[id]?.route = .relayed
                    continue
                }
                if now - peer.lastProbe >= options.probeInterval { probe(id, peer.candidates, now: now) }
            case .direct(let address):
                if now - peer.lastProbe >= options.directKeepAlive { probe(id, [address], now: now) }
            case .relayed:
                break
            }
        }
    }

    private func probe(_ peer: PeerID, _ addresses: [NetAddress], now: Double) {
        peers[peer]?.lastProbe = now
        nonce &+= 1
        let packet = [RendezvousWire.probe, 0] + RendezvousWire.bytes(token) + RendezvousWire.bytes(nonce)
        for address in addresses { socket.send(packet, to: socket.peer(address)) }
    }

    /// The lobby protocol over this transport's socket, to the rendezvous server (give it to a
    /// `NetLobbyBackend` with `server: transport.lobbyServer`). Polling it polls the transport
    /// too, and game datagrams that arrive meanwhile wait for the transport's own `receive`.
    public final class LobbyChannel: NetTransport {
        static let serverPeer = PeerID(0)
        unowned let owner: PunchTransport
        private var pending: [NetDatagram] = []

        init(owner: PunchTransport) { self.owner = owner }

        public func send(_ bytes: [UInt8], to peer: PeerID) {
            guard peer == Self.serverPeer else { return }
            owner.socket.send(bytes, to: owner.server)
        }

        public func receive() -> [NetDatagram] {
            owner.stash(owner.receive())
            defer { owner.lobbyInbox = [] }
            return owner.lobbyInbox
        }
    }

    private var stashed: [NetDatagram] = []
    private func stash(_ datagrams: [NetDatagram]) { stashed += datagrams }

    /// Game datagrams the lobby channel's polling picked up, handed out first by `receive`.
    private func takeStashed() -> [NetDatagram] {
        defer { stashed = [] }
        return stashed
    }
}
#endif
