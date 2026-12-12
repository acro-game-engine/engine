import EngineCore
import EngineScene

// The lobby service (Roadmap 8B): lobbies held by a server every member reaches (the rendezvous
// server, `RendezvousServer`), so a lobby outlives its host and host migration is a decision the
// server takes once. Transport-agnostic: it reads and writes datagrams for peers of any
// `NetTransport` (`LobbyServer.handle` / `update`), and `NetLobbyBackend` is its client.
//
// The protocol (each datagram starts with `LobbyWire.tag`, then a `NetBinaryEncoder` value):
// - Client → server: `request(seq, LobbyRequest)`, one at a time, resent until the reply
//   (a repeated seq is answered again, not applied twice); `keepAlive(revision)` every half
//   second with the lobby revision the client has.
// - Server → client: `reply(seq, error, member)`; the lobby state in parts (raw:
//   `LobbyWire.encodePart`) on every change and again while a member's
//   keep-alive reports an older revision; `list` for a lobby list; `removed(reason)` when the
//   member is out (kicked; the lobby closed).
// A member that sends nothing for `memberTimeout` seconds is dropped as disconnected (its
// lobby's host migrates when it was the host).

/// The lobby protocol's messages.
public enum LobbyWire {
    /// First byte of every lobby datagram ('L'), so a server can share a port with other protocols.
    public static let tag: UInt8 = 0x4C
    /// Encoded state bytes per part (a datagram stays under `NetLimits.maxDatagramSize`).
    static let partSize = 1000
    /// The largest encoded state (64 parts).
    static let maxStateBytes = 64 * partSize
    /// The largest request: one datagram (a session data value or chat line has to fit).
    static let maxRequestBytes = 1150

    enum Request: Codable, Equatable, Sendable {
        case create(LobbySettings, name: String)
        case join(code: String, name: String)
        case leave
        case ready(Bool)
        case memberData(key: String, value: String)
        case settings(LobbySettings)
        case sessionData(key: String, value: String?)
        case chat(String)
        case start(address: String)
        case kick(UInt64)
        case list
    }

    enum ClientMessage: Codable, Equatable, Sendable {
        case request(seq: UInt32, Request)
        case keepAlive(revision: UInt32)
    }

    enum ServerMessage: Codable, Equatable, Sendable {
        case reply(seq: UInt32, error: LobbyError?, member: UInt64?)
        case list([LobbySummary])
        case removed(LobbyLeaveReason)
        /// The answer to a keep-alive when nothing changed: the server is there, at `revision`.
        case alive(revision: UInt32)
    }

    /// Second byte of a state part (never the first byte of an encoded message), then lobby id
    /// (8 bytes), revision (4), part (2), part count (2), all little-endian, then the part's bytes.
    static let statePart: UInt8 = 0xFE

    static func encodePart(lobby: UInt64, revision: UInt32, part: UInt16, count: UInt16, bytes: ArraySlice<UInt8>) -> [UInt8] {
        var out: [UInt8] = [tag, statePart]
        out.reserveCapacity(18 + bytes.count)
        for i in 0..<8 { out.append(UInt8(truncatingIfNeeded: lobby >> (8 * UInt64(i)))) }
        for i in 0..<4 { out.append(UInt8(truncatingIfNeeded: revision >> (8 * UInt32(i)))) }
        for value in [part, count] { out.append(UInt8(value & 0xFF)); out.append(UInt8(value >> 8)) }
        return out + bytes
    }

    static func decodePart(_ bytes: [UInt8]) -> (lobby: UInt64, revision: UInt32, part: UInt16, count: UInt16, bytes: [UInt8])? {
        guard bytes.count >= 18, bytes[0] == tag, bytes[1] == statePart else { return nil }
        var lobby: UInt64 = 0, revision: UInt32 = 0
        for i in 0..<8 { lobby |= UInt64(bytes[2 + i]) << (8 * UInt64(i)) }
        for i in 0..<4 { revision |= UInt32(bytes[10 + i]) << (8 * UInt32(i)) }
        let part = UInt16(bytes[14]) | UInt16(bytes[15]) << 8, count = UInt16(bytes[16]) | UInt16(bytes[17]) << 8
        return (lobby, revision, part, count, Array(bytes[18...]))
    }

    static func encode<T: Encodable>(_ message: T) -> [UInt8] {
        [tag] + ((try? NetBinaryEncoder().encode(message)) ?? [])
    }

    static func decode<T: Decodable>(_ type: T.Type, _ bytes: [UInt8]) -> T? {
        guard bytes.first == tag else { return nil }
        return try? NetBinaryDecoder().decode(type, from: Array(bytes.dropFirst()))
    }
}

/// Holds lobbies for the members that reach it (see the notes at the top of LobbyServer.swift).
@MainActor
public final class LobbyServer {
    public struct Options: Sendable {
        /// Seconds without a datagram before a member is dropped.
        public var memberTimeout: Double = 6
        /// Seconds without any lobby before a client's session is forgotten.
        public var idleTimeout: Double = 30
        public var maxLobbies = 10_000
        public var codeLength = 6
        /// Seeds join codes and member ids (tests get the same codes every run).
        public var seed: UInt64?
        public init() {}
    }

    public struct Stats: Codable, Equatable, Sendable {
        public var lobbies = 0
        public var members = 0
        public var created = 0
        public var hostMigrations = 0
        public var requests = 0
        public var malformed = 0
    }

    private struct Session {
        var member: UInt64
        var lobby: UInt64?
        var lastSeen: Double
        var lastSeq: UInt32 = 0
        var lastReply: [UInt8]?
        /// The revision the client says it has.
        var revision: UInt32 = 0
        var lastStateSent: Double = -1
    }

    public let options: Options
    public private(set) var lobbies: [UInt64: LobbyState] = [:]
    private var codes: [String: UInt64] = [:]
    private var sessions: [PeerID: Session] = [:]
    private var rng: SplitMix64
    private var outgoing: [(PeerID, [UInt8])] = []
    public private(set) var stats = Stats()

    public init(options: Options = Options()) {
        self.options = options
        rng = SplitMix64(seed: options.seed ?? UInt64.random(in: 1...UInt64.max))
    }

    /// The members' peers in `lobby`.
    public func peers(in lobby: UInt64) -> [PeerID] {
        sessions.filter { $0.value.lobby == lobby }.map(\.key)
    }

    /// The lobby with `code`.
    public func lobby(code: String) -> LobbyState? { codes[LobbyJoinCode.normalized(code)].flatMap { lobbies[$0] } }

    /// Handles one datagram (`LobbyWire.tag` first) from `peer`; returns the datagrams to send.
    public func handle(_ bytes: [UInt8], from peer: PeerID, now: Double) -> [(PeerID, [UInt8])] {
        guard let message = LobbyWire.decode(LobbyWire.ClientMessage.self, bytes) else {
            stats.malformed += 1
            return []
        }
        let isNew = sessions[peer] == nil
        if isNew { sessions[peer] = Session(member: newID(), lastSeen: now) }
        sessions[peer]?.lastSeen = now
        switch message {
        case .keepAlive where isNew:
            // A client that thinks it is in a lobby, from a session this server dropped (it went
            // silent for too long, or the server restarted): it is out.
            sessions[peer] = nil
            outgoing.append((peer, LobbyWire.encode(LobbyWire.ServerMessage.removed(.disconnected))))
        case .keepAlive(let revision):
            sessions[peer]?.revision = revision
            if let lobby = sessions[peer]?.lobby, let state = lobbies[lobby] {
                if revision < state.revision, now - (sessions[peer]?.lastStateSent ?? -1) > 0.25 {
                    send(state, to: peer, now: now)
                } else {
                    outgoing.append((peer, LobbyWire.encode(LobbyWire.ServerMessage.alive(revision: state.revision))))
                }
            }
        case .request(let seq, let request):
            guard let session = sessions[peer] else { break }
            if seq <= session.lastSeq {
                if seq == session.lastSeq, let reply = session.lastReply { outgoing.append((peer, reply)) }
                break
            }
            stats.requests += 1
            let error = apply(request, from: peer, now: now)
            let reply = LobbyWire.encode(LobbyWire.ServerMessage.reply(seq: seq, error: error, member: sessions[peer]?.member))
            sessions[peer]?.lastSeq = seq
            sessions[peer]?.lastReply = reply
            outgoing.append((peer, reply))
        }
        return flush()
    }

    /// Drops silent members and forgets idle sessions; returns the datagrams to send.
    public func update(now: Double) -> [(PeerID, [UInt8])] {
        for (peer, session) in sessions {
            let silent = now - session.lastSeen
            if session.lobby != nil, silent > options.memberTimeout {
                remove(peer, reason: .disconnected, now: now)
                sessions[peer] = nil
            } else if session.lobby == nil, silent > options.idleTimeout {
                sessions[peer] = nil
            }
        }
        stats.lobbies = lobbies.count
        stats.members = lobbies.values.reduce(0) { $0 + $1.members.count }
        return flush()
    }

    private func flush() -> [(PeerID, [UInt8])] {
        defer { outgoing = [] }
        return outgoing
    }

    private func newID() -> UInt64 {
        while true {
            let id = rng.next()
            if id != 0, lobbies[id] == nil, !sessions.values.contains(where: { $0.member == id }) { return id }
        }
    }

    // MARK: Requests

    private func apply(_ request: LobbyWire.Request, from peer: PeerID, now: Double) -> LobbyError? {
        guard let session = sessions[peer] else { return .unavailable }
        let me = session.member
        switch request {
        case .create(let settings, let name):
            guard session.lobby == nil else { return .alreadyInLobby }
            guard let name = Self.validName(name) else { return .invalid }
            guard lobbies.count < options.maxLobbies else { return .unavailable }
            let id = newID()
            var code = LobbyJoinCode.make(length: options.codeLength, using: &rng)
            while codes[code] != nil { code = LobbyJoinCode.make(length: options.codeLength, using: &rng) }
            lobbies[id] = LobbyState(id: id, code: code, hostID: me, members: [LobbyMember(id: me, name: name, order: 0)],
                                     settings: settings.clamped)
            codes[code] = id
            sessions[peer]?.lobby = id
            stats.created += 1
            broadcast(id, now: now)
            return nil
        case .join(let code, let name):
            guard session.lobby == nil else { return .alreadyInLobby }
            guard let name = Self.validName(name) else { return .invalid }
            guard let id = codes[LobbyJoinCode.normalized(code)], var state = lobbies[id] else { return .notFound }
            guard !state.isFull else { return .full }
            guard state.phase == .open || state.settings.joinInProgress else { return .inProgress }
            let order = (state.members.map(\.order).max() ?? 0) + 1
            state.members.append(LobbyMember(id: me, name: name, order: order))
            state.revision += 1
            lobbies[id] = state
            sessions[peer]?.lobby = id
            broadcast(id, now: now)
            return nil
        case .list:
            let open = lobbies.values.filter { $0.settings.isPublic && !$0.isFull && ($0.phase == .open || $0.settings.joinInProgress) }
                .sorted { $0.id < $1.id }.prefix(20).map(LobbySummary.init)
            outgoing.append((peer, LobbyWire.encode(LobbyWire.ServerMessage.list(Array(open)))))
            return nil
        case .leave:
            guard session.lobby != nil else { return .notInLobby }
            remove(peer, reason: .left, now: now)
            return nil
        default:
            break
        }
        guard let id = session.lobby, var state = lobbies[id] else { return .notInLobby }
        let isHost = state.hostID == me
        switch request {
        case .ready(let ready):
            guard let i = state.members.firstIndex(where: { $0.id == me }) else { return .notInLobby }
            guard state.members[i].isReady != ready else { return nil }
            state.members[i].isReady = ready
        case .memberData(let key, let value):
            guard let i = state.members.firstIndex(where: { $0.id == me }) else { return .notInLobby }
            guard key.utf8.count <= 64, value.utf8.count <= 256, state.members[i].data.count < 32 || state.members[i].data[key] != nil else {
                return .invalid
            }
            guard state.members[i].data[key] != value else { return nil }
            state.members[i].data[key] = value
        case .settings(let settings):
            guard isHost else { return .notHost }
            let clamped = settings.clamped
            guard clamped.maxMembers >= state.members.count else { return .invalid }
            guard clamped != state.settings else { return nil }
            state.settings = clamped
        case .sessionData(let key, let value):
            guard isHost else { return .notHost }
            var data = state.sessionData
            data[key] = value
            guard data.reduce(0, { $0 + $1.key.utf8.count + $1.value.utf8.count }) <= Lobby.maxSessionDataBytes else { return .invalid }
            guard data != state.sessionData else { return nil }
            state.sessionData = data
        case .chat(let text):
            guard !text.isEmpty, text.utf8.count <= Lobby.maxChatLength, let member = state.member(me) else { return .invalid }
            state.addChat(from: member, text)
        case .start(let address):
            guard isHost else { return .notHost }
            guard !address.isEmpty, address.utf8.count <= 256 else { return .invalid }
            state.phase = .inGame
            state.matchEpoch += 1
            state.match = LobbyMatch(address: address, hostID: me, epoch: state.matchEpoch)
        case .kick(let target):
            guard isHost else { return .notHost }
            guard target != me, state.member(target) != nil else { return .invalid }
            guard let targetPeer = sessions.first(where: { $0.value.member == target && $0.value.lobby == id })?.key else { return .invalid }
            outgoing.append((targetPeer, LobbyWire.encode(LobbyWire.ServerMessage.removed(.kicked))))
            remove(targetPeer, reason: .kicked, now: now)
            return nil
        case .create, .join, .list, .leave:
            return nil
        }
        state.revision += 1
        lobbies[id] = state
        broadcast(id, now: now)
        return nil
    }

    /// Takes `peer`'s member out of its lobby: the host migrates when it was the host, the lobby
    /// closes when it was the last.
    private func remove(_ peer: PeerID, reason: LobbyLeaveReason, now: Double) {
        guard let session = sessions[peer], let id = session.lobby, var state = lobbies[id] else { return }
        sessions[peer]?.lobby = nil
        sessions[peer]?.revision = 0
        guard let member = state.member(session.member) else { return }
        if state.hostID == member.id {
            guard state.migrateHost() else {
                lobbies[id] = nil
                codes[state.code] = nil
                return
            }
            stats.hostMigrations += 1
        }
        state.depart(member, reason: reason)
        state.revision += 1
        lobbies[id] = state
        broadcast(id, now: now)
    }

    private func broadcast(_ lobby: UInt64, now: Double) {
        guard let state = lobbies[lobby] else { return }
        for peer in peers(in: lobby) { send(state, to: peer, now: now) }
    }

    private func send(_ state: LobbyState, to peer: PeerID, now: Double) {
        sessions[peer]?.lastStateSent = now
        for part in Self.parts(of: state) { outgoing.append((peer, part)) }
    }

    /// `state` as datagrams.
    static func parts(of state: LobbyState) -> [[UInt8]] {
        guard let bytes = try? NetBinaryEncoder().encode(state), bytes.count <= LobbyWire.maxStateBytes else { return [] }
        let count = max(1, (bytes.count + LobbyWire.partSize - 1) / LobbyWire.partSize)
        return (0..<count).map { i in
            LobbyWire.encodePart(lobby: state.id, revision: state.revision, part: UInt16(i), count: UInt16(count),
                                 bytes: bytes[(i * LobbyWire.partSize)..<min(bytes.count, (i + 1) * LobbyWire.partSize)])
        }
    }

    static func validName(_ name: String) -> String? {
        let trimmed = String(name.lobbyTrimmed.prefix(Lobby.maxNameLength))
        return trimmed.isEmpty ? nil : trimmed
    }
}

extension String {
    /// Without leading and trailing spaces, tabs and newlines.
    var lobbyTrimmed: String {
        var s = Substring(self)
        while let f = s.first, f.isWhitespace { s.removeFirst() }
        while let l = s.last, l.isWhitespace { s.removeLast() }
        return String(s)
    }
}

/// A `LobbyServer` and its players in one process over a `LoopbackNetwork`: tests, the editor's
/// `lobby.*` tools and demos with several local players. Call `update(dt:)` once a frame (it
/// moves the network's clock and runs the server), and each player's `Lobby.update(dt:)`.
@MainActor
public final class LoopbackLobbyService {
    public let network: LoopbackNetwork
    public let server: LobbyServer
    public let endpoint: LoopbackTransport
    public private(set) var time: Double = 0

    public init(options: LobbyServer.Options = LobbyServer.Options(), conditions: LinkConditions = .perfect) {
        network = LoopbackNetwork(conditions: conditions, seed: options.seed ?? 1)
        server = LobbyServer(options: options)
        endpoint = network.makeEndpoint()
    }

    /// A new player's lobby (not in one yet).
    public func makeLobby(playerName: String, options: NetLobbyBackend.Options = NetLobbyBackend.Options()) -> Lobby {
        Lobby(backend: NetLobbyBackend(transport: network.makeEndpoint(), server: endpoint.id, options: options), playerName: playerName)
    }

    public func update(dt: Double) {
        time += max(dt, 0)
        network.now = time
        for datagram in endpoint.receive() {
            for (peer, bytes) in server.handle(datagram.bytes, from: datagram.from, now: time) { endpoint.send(bytes, to: peer) }
        }
        for (peer, bytes) in server.update(now: time) { endpoint.send(bytes, to: peer) }
    }
}
