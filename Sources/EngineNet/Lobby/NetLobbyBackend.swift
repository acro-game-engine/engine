import EngineCore
import EngineScene

// The client of a `LobbyServer` (Roadmap 8B) over any `NetTransport`: a `UDPTransport` to a
// rendezvous server in a game, a `LoopbackTransport` in tests and the editor. See the protocol
// notes in LobbyServer.swift.

/// A `LobbyBackend` that talks to a `LobbyServer` at `server` over `transport`.
@MainActor
public final class NetLobbyBackend: LobbyBackend {
    public struct Options: Sendable {
        /// Seconds between resends of an unanswered request.
        public var resendInterval: Double = 0.25
        /// Seconds before an unanswered request fails (`.timedOut`).
        public var requestTimeout: Double = 5
        /// Seconds between keep-alives.
        public var keepAliveInterval: Double = 0.5
        /// Seconds without hearing from the server, in a lobby, before this player counts as out (`.connectionLost`).
        public var serverTimeout: Double = 8
        public init() {}
    }

    public let kind = "net"
    public let transport: any NetTransport
    public let server: PeerID
    public var options: Options
    public private(set) var localMemberID: UInt64?
    public private(set) var state: LobbyState?

    private var queue: [LobbyWire.Request] = []
    private var inFlight: (seq: UInt32, request: LobbyWire.Request, firstSent: Double, lastSent: Double)?
    private var nextSeq: UInt32 = 1
    private var lastKeepAlive = -Double.infinity
    private var lastHeard: Double = 0
    private var now: Double = 0
    private var parts: (lobby: UInt64, revision: UInt32, count: UInt16, received: [UInt16: [UInt8]])?
    private var events: [LobbyEvent] = []
    /// After a leave or removal: states still in flight are ignored.
    private var leftLobby: UInt64?
    /// Create or join succeeded and the first state hasn't arrived: keep-alives ask for it.
    private var awaitingState = false

    public init(transport: any NetTransport, server: PeerID, options: Options = Options()) {
        self.transport = transport
        self.server = server
        self.options = options
    }

    public func create(_ settings: LobbySettings, playerName: String) { enqueue(.create(settings, name: playerName)) }
    public func join(code: String, playerName: String) { enqueue(.join(code: code, name: playerName)) }

    public func leave() {
        guard state != nil || inFlight != nil else { return }
        enqueue(.leave)
    }

    public func setReady(_ ready: Bool) { enqueue(.ready(ready)) }
    public func setMemberData(_ key: String, _ value: String) { enqueue(.memberData(key: key, value: value)) }
    public func updateSettings(_ settings: LobbySettings) { enqueue(.settings(settings)) }
    public func setSessionData(_ key: String, _ value: String?) { enqueue(.sessionData(key: key, value: value)) }
    public func sendChat(_ text: String) { enqueue(.chat(text)) }
    public func startMatch(address: String) { enqueue(.start(address: address)) }
    public func kick(_ member: UInt64) { enqueue(.kick(member)) }
    public func requestList() { enqueue(.list) }

    private func enqueue(_ request: LobbyWire.Request) {
        // A request is one datagram: a bigger value (a session data value over ~1 KB) is refused.
        guard LobbyWire.encode(LobbyWire.ClientMessage.request(seq: nextSeq, request)).count <= LobbyWire.maxRequestBytes else {
            events.append(.failed(.invalid))
            return
        }
        queue.append(request)
        pump()
    }

    /// Sends the next request when none is waiting for its reply, or resends the waiting one.
    private func pump() {
        if inFlight == nil, !queue.isEmpty {
            inFlight = (nextSeq, queue.removeFirst(), now, -Double.infinity)
            nextSeq += 1
        }
        guard var current = inFlight, now - current.lastSent >= options.resendInterval else { return }
        current.lastSent = now
        inFlight = current
        transport.send(LobbyWire.encode(LobbyWire.ClientMessage.request(seq: current.seq, current.request)), to: server)
    }

    public func update(now: Double) -> [LobbyEvent] {
        self.now = now
        for datagram in transport.receive() where datagram.from == server {
            if let part = LobbyWire.decodePart(datagram.bytes) {
                lastHeard = now
                receivePart(lobby: part.lobby, revision: part.revision, part: part.part, count: part.count, bytes: part.bytes)
                continue
            }
            guard let message = LobbyWire.decode(LobbyWire.ServerMessage.self, datagram.bytes) else { continue }
            lastHeard = now
            receive(message)
        }
        if let current = inFlight, now - current.firstSent > options.requestTimeout {
            inFlight = nil
            events.append(.failed(.timedOut))
        }
        pump()
        if state != nil || awaitingState, now - lastKeepAlive >= options.keepAliveInterval {
            lastKeepAlive = now
            transport.send(LobbyWire.encode(LobbyWire.ClientMessage.keepAlive(revision: state?.revision ?? 0)), to: server)
        }
        if state != nil || awaitingState, now - lastHeard > options.serverTimeout {
            out(.connectionLost)
        }
        defer { events = [] }
        return events
    }

    private func receive(_ message: LobbyWire.ServerMessage) {
        switch message {
        case .reply(let seq, let error, let member):
            guard let current = inFlight, current.seq == seq else { return }
            inFlight = nil
            if let member { localMemberID = member }
            if let error {
                events.append(.failed(error))
            } else if case .leave = current.request {
                out(.left)
            } else if case .create = current.request {
                leftLobby = nil
                awaitingState = state == nil
                lastHeard = now
            } else if case .join = current.request {
                leftLobby = nil
                awaitingState = state == nil
                lastHeard = now
            }
        case .list(let lobbies):
            events.append(.list(lobbies))
        case .removed(let reason):
            out(reason)
        case .alive:
            break
        }
    }

    private func receivePart(lobby: UInt64, revision: UInt32, part: UInt16, count: UInt16, bytes: [UInt8]) {
        guard lobby != leftLobby, count > 0, part < count else { return }
        if let current = state, current.id == lobby, revision <= current.revision { return }
        if parts == nil || parts!.lobby != lobby || parts!.revision != revision {
            guard parts == nil || parts!.lobby != lobby || revision > parts!.revision else { return }
            parts = (lobby, revision, count, [:])
        }
        parts!.received[part] = bytes
        guard parts!.received.count == Int(count) else { return }
        let all = (0..<count).flatMap { parts!.received[$0] ?? [] }
        parts = nil
        guard let decoded = try? NetBinaryDecoder().decode(LobbyState.self, from: all) else { return }
        // A state that no longer lists this player (a timeout the server noticed first).
        if let me = localMemberID, decoded.member(me) == nil {
            out(decoded.departures.last { $0.member.id == me }?.reason ?? .left)
            return
        }
        state = decoded
        awaitingState = false
    }

    private func out(_ reason: LobbyLeaveReason) {
        if awaitingState, state == nil {
            awaitingState = false
            events.append(.left(reason: reason))
            return
        }
        guard state != nil else { return }
        leftLobby = state?.id
        state = nil
        parts = nil
        events.append(.left(reason: reason))
    }
}
