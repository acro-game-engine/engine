// Typed gameplay messages (ACRO_NEEDS item 5): Codable message types with stable ids over the
// reliable ordered channel of `NetServer` / `NetClient`, with a protocol version check at
// connect, chunking past the channel's 1000-byte limit, per-type rate limits, and rejection
// (counted and logged, never a crash) of malformed, unknown, oversized and early messages.
//
// Every frame is one reliable message starting with `NetMessageFrame.marker`, then a kind:
//   hello           u32 protocol version, u8 frame format    client -> server, first
//   welcome         u32 protocol version                      server -> client
//   updateRequired  u32 server version, string reason         server -> client, then a kick
//   single          u32 message id, payload
//   chunkFirst      u32 message id, varint total size, payload part
//   chunkMore       payload part
// The channel is reliable and ordered and a sender queues a chunked message's frames together,
// so a peer has at most one message being reassembled. Reliable messages that don't start with
// the marker are handed through as plain `.message` events (`passesRawMessages`).
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

// MARK: Messages

/// How a `NetMessage` is serialized.
public enum NetMessageEncoding: Sendable {
    /// `NetCompactEncoder`: the fields' values in declaration order, no keys (the default).
    case compact
    /// `NetBinaryEncoder`: self-describing with keys, for types whose `init(from:)` looks keys
    /// up out of order, skips some or migrates old layouts. About twice the size.
    case keyed
}

/// A typed gameplay message. Declare a Codable struct and register it on each side that
/// receives it (`NetServerMessages.on`, `NetClientMessages.on`):
///
/// ```swift
/// struct CastRequest: NetMessage {
///     var ability: UInt32
///     var target: EntityID?
/// }
/// serverMessages.on(CastRequest.self) { request, context in
///     guard abilities.knows(request.ability, context.client) else { throw NetMessageRejected("unknown ability") }
///     …
/// }
/// clientMessages.send(CastRequest(ability: 12, target: nil))
/// ```
public protocol NetMessage: Codable {
    /// Names the message on the wire (through `netID`). Default: the type's name, so renaming
    /// the type changes the protocol; declare it to keep old names stable.
    static var netName: String { get }
    /// The id on the wire. Default: the 32-bit FNV-1a hash of `netName`; registering two
    /// names with the same id is refused (logged), so declare one for either if it happens.
    static var netID: UInt32 { get }
    static var netEncoding: NetMessageEncoding { get }
}

extension NetMessage {
    public static var netName: String { String(describing: Self.self) }
    public static var netID: UInt32 { NetMessageFrame.id(of: netName) }
    public static var netEncoding: NetMessageEncoding { .compact }

    /// The message's payload bytes (without framing).
    public func netEncoded() throws -> [UInt8] {
        switch Self.netEncoding {
        case .compact: try NetCompactEncoder().encode(self)
        case .keyed: try NetBinaryEncoder().encode(self)
        }
    }

    public static func netDecoded(from bytes: [UInt8]) throws -> Self {
        switch netEncoding {
        case .compact: try NetCompactDecoder().decode(Self.self, from: bytes)
        case .keyed: try NetBinaryDecoder().decode(Self.self, from: bytes)
        }
    }
}

/// A client-to-server message that handles itself on the server: `register(CastRequest.self)`
/// is then the whole registration.
public protocol NetRequest: NetMessage {
    /// Runs on the server for each valid request; throw (e.g. `NetMessageRejected`) to reject it.
    @MainActor func handle(_ context: NetMessageContext) throws
}

/// Thrown by a handler to reject a message: counted in `NetMessageStats.rejected`, logged and
/// passed to `onProblem`.
public struct NetMessageRejected: Error, CustomStringConvertible, Equatable {
    public var reason: String
    public init(_ reason: String) { self.reason = reason }
    public var description: String { reason }
}

/// A token bucket: `perSecond` messages on average, up to `burst` at once.
public struct NetRateLimit: Sendable, Equatable {
    public var perSecond: Double
    public var burst: Double
    public init(perSecond: Double, burst: Double? = nil) {
        self.perSecond = perSecond
        self.burst = burst ?? max(1, perSecond)
    }

    /// No limit (for a type when `defaultRateLimit` is set).
    public static let unlimited = NetRateLimit(perSecond: .infinity, burst: .infinity)
}

/// What a handler on the server gets with a message.
@MainActor
public struct NetMessageContext {
    /// The sender.
    public let client: NetClientID
    /// The sender's player entity, if the game set one (`NetServerMessages.players`).
    public let player: Entity?
    /// The server's time when the message was handled.
    public let time: Double
    public unowned let messages: NetServerMessages
    public var server: NetServer { messages.server }

    /// Sends `message` back to the sender.
    @discardableResult
    public func reply<M: NetMessage>(_ message: M) -> Bool { messages.send(message, to: client) }
}

/// Something that went wrong with an incoming frame or message.
public enum NetMessageProblem: Equatable, Sendable, CustomStringConvertible {
    case malformed(String)
    case unknownID(UInt32)
    case oversized(Int)
    case rateLimited(String)
    case rejected(String, reason: String)
    /// A message before the version check (or from a client that failed it).
    case beforeHello
    case chunkTimeout(String)
    case versionMismatch(client: UInt32, server: UInt32)

    public var description: String {
        switch self {
        case .malformed(let what): "malformed message (\(what))"
        case .unknownID(let id): "unknown message id \(id)"
        case .oversized(let size): "message of \(size) bytes over the limit"
        case .rateLimited(let name): "\(name) over its rate limit"
        case .rejected(let name, let reason): "\(name) rejected: \(reason)"
        case .beforeHello: "message before the protocol version check"
        case .chunkTimeout(let name): "chunked \(name) not completed in time"
        case .versionMismatch(let client, let server): "protocol version \(client), expected \(server)"
        }
    }
}

/// Counts of one side's typed messages.
public struct NetMessageStats: Equatable, Sendable {
    public var sent = 0
    public var received = 0
    /// Messages sent / received in more than one frame.
    public var chunkedSent = 0
    public var chunkedReceived = 0
    public var bytesSent = 0
    public var bytesReceived = 0
    public var malformed = 0
    public var unknownID = 0
    public var oversized = 0
    public var rateLimited = 0
    /// Thrown out by a handler.
    public var rejected = 0
    public var beforeHello = 0
    public var chunkTimeouts = 0
    public var versionMismatches = 0
    /// Sends that failed: encoding error, not connected / verified, or the reliable queue full.
    public var sendFailures = 0

    /// Everything refused on the way in.
    public var problems: Int { malformed + unknownID + oversized + rateLimited + rejected + beforeHello + chunkTimeouts + versionMismatches }

    mutating func count(_ problem: NetMessageProblem) {
        switch problem {
        case .malformed: malformed += 1
        case .unknownID: unknownID += 1
        case .oversized: oversized += 1
        case .rateLimited: rateLimited += 1
        case .rejected: rejected += 1
        case .beforeHello: beforeHello += 1
        case .chunkTimeout: chunkTimeouts += 1
        case .versionMismatch: versionMismatches += 1
        }
    }
}

/// Why the server turned this client away at connect.
public struct NetUpdateRequired: Equatable, Sendable {
    public var clientVersion: UInt32
    public var serverVersion: UInt32
    /// The server's text, ready to show ("Update required: …").
    public var reason: String
}

// MARK: Framing

public enum NetMessageFrame {
    /// First byte of every typed-message frame.
    public static let marker: UInt8 = 0xA7
    /// Version of the framing itself (sent in `hello`).
    static let format: UInt8 = 1

    enum Kind: UInt8 {
        case hello = 1, welcome, updateRequired, single, chunkFirst, chunkMore
    }

    static let maxFrame = NetConnection.maxMessageSize
    /// Payload room per frame kind.
    static let singlePayload = maxFrame - 6
    static let firstPayload = maxFrame - 11
    static let morePayload = maxFrame - 2

    /// 32-bit FNV-1a of the UTF-8 name.
    public static func id(of name: String) -> UInt32 {
        var hash: UInt32 = 0x811C_9DC5
        for byte in name.utf8 {
            hash ^= UInt32(byte)
            hash = hash &* 0x0100_0193
        }
        return hash
    }

    static func control(_ kind: Kind, _ body: (inout ByteWriter) -> Void) -> [UInt8] {
        var w = ByteWriter()
        w.u8(marker)
        w.u8(kind.rawValue)
        body(&w)
        return w.data
    }

    /// The frames that carry `payload` as message `id`.
    static func frames(id: UInt32, payload: [UInt8]) -> [[UInt8]] {
        if payload.count <= singlePayload {
            return [control(.single) { $0.u32(id); $0.bytes(payload) }]
        }
        var frames = [control(.chunkFirst) {
            $0.u32(id)
            $0.varint(payload.count)
            $0.bytes(Array(payload[0..<firstPayload]))
        }]
        var offset = firstPayload
        while offset < payload.count {
            let end = min(payload.count, offset + morePayload)
            frames.append(control(.chunkMore) { $0.bytes(Array(payload[offset..<end])) })
            offset = end
        }
        return frames
    }

    /// Encodes `message` into frames.
    static func frames<M: NetMessage>(_ message: M) throws -> (frames: [[UInt8]], payload: Int) {
        let payload = try message.netEncoded()
        return (frames(id: M.netID, payload: payload), payload.count)
    }
}

/// A registered message type on one side.
@MainActor
final class NetMessageEntry<Handler> {
    let name: String
    let rateLimit: NetRateLimit?
    let handle: Handler
    init(name: String, rateLimit: NetRateLimit?, handle: Handler) {
        self.name = name
        self.rateLimit = rateLimit
        self.handle = handle
    }
}

/// One peer's incoming frames: reassembly and its limits.
struct NetMessageInbox {
    enum Result {
        case none
        case control(NetMessageFrame.Kind, ByteReader)
        case message(id: UInt32, payload: [UInt8], chunked: Bool)
        case problem(NetMessageProblem)
    }

    struct Assembly {
        var id: UInt32
        var total: Int
        var bytes: [UInt8]
        var started: Double
        /// The id is unknown: its frames are consumed and dropped.
        var discard: Bool
    }
    var assembly: Assembly?

    /// `known` answers whether an id is registered (so an unknown chunked message is dropped
    /// from its first frame).
    mutating func receive(_ frame: [UInt8], time: Double, maxSize: Int, known: (UInt32) -> Bool) -> Result {
        var r = ByteReader(frame)
        guard (try? r.u8()) == NetMessageFrame.marker, let raw = try? r.u8(), let kind = NetMessageFrame.Kind(rawValue: raw) else {
            assembly = nil
            return .problem(.malformed("frame kind"))
        }
        if kind != .chunkMore, assembly != nil {
            assembly = nil
            return .problem(.malformed("chunked message interrupted"))
        }
        switch kind {
        case .hello, .welcome, .updateRequired:
            return .control(kind, r)
        case .single:
            guard let id = try? r.u32() else { return .problem(.malformed("message id")) }
            return .message(id: id, payload: r.rest(), chunked: false)
        case .chunkFirst:
            guard let id = try? r.u32(), let rawTotal = try? r.varint64() else { return .problem(.malformed("chunk header")) }
            let total = Int(clamping: rawTotal)
            let part = r.rest()
            guard total > part.count else { return .problem(.malformed("chunk sizes")) }
            // An unknown or oversized message is refused at its first frame; the rest of its
            // frames are consumed without being kept.
            let refusal: NetMessageProblem? = total > maxSize ? .oversized(total) : known(id) ? nil : .unknownID(id)
            if let refusal {
                assembly = Assembly(id: id, total: total - part.count, bytes: [], started: time, discard: true)
                return .problem(refusal)
            }
            assembly = Assembly(id: id, total: total, bytes: part, started: time, discard: false)
            return .none
        case .chunkMore:
            guard var a = assembly else { return .problem(.malformed("chunk without a start")) }
            let part = r.rest()
            if a.discard {
                a.total -= part.count
                assembly = a.total > 0 ? a : nil
                return a.total < 0 ? .problem(.malformed("chunk sizes")) : .none
            }
            guard a.bytes.count + part.count <= a.total else {
                assembly = nil
                return .problem(.malformed("chunk sizes"))
            }
            a.bytes += part
            if a.bytes.count == a.total {
                assembly = nil
                return .message(id: a.id, payload: a.bytes, chunked: true)
            }
            assembly = a
            return .none
        }
    }

    /// Drops a reassembly older than `timeout`; returns its id (nil for one already refused).
    mutating func expire(time: Double, timeout: Double) -> UInt32? {
        guard let a = assembly, time - a.started > timeout else { return nil }
        assembly = nil
        return a.discard ? nil : a.id
    }
}

struct NetTokenBucket {
    var tokens: Double
    var last: Double
    mutating func take(_ limit: NetRateLimit, time: Double) -> Bool {
        tokens = min(limit.burst, tokens + max(0, time - last) * limit.perSecond)
        last = time
        guard tokens >= 1 else { return false }
        tokens -= 1
        return true
    }
}

/// Logs a problem kind at its 1st, 10th, 100th, … occurrence (bounded under a flood).
struct NetProblemLog {
    var counts: [String: Int] = [:]
    mutating func log(_ problem: NetMessageProblem, from who: String) {
        let key: String
        switch problem {
        case .malformed: key = "malformed"
        case .unknownID: key = "unknown"
        case .oversized: key = "oversized"
        case .rateLimited(let name): key = "rate \(name)"
        case .rejected(let name, _): key = "rejected \(name)"
        case .beforeHello: key = "early"
        case .chunkTimeout: key = "timeout"
        case .versionMismatch: key = "version"
        }
        let n = (counts[key] ?? 0) + 1
        counts[key] = n
        var p = 1
        while p < n { p *= 10 }
        guard p == n else { return }
        EngineLog.warning("net messages: \(problem) from \(who)\(n > 1 ? " (\(n) so far)" : "")", category: "net")
    }
}

// MARK: Server

/// The server side of typed messages, wrapping a `NetServer`. Call `update(time:)` (or
/// `process(_:time:)` with events you polled) every frame instead of `server.pollEvents()`.
@MainActor
public final class NetServerMessages {
    public typealias Handler = (_ payload: [UInt8], _ context: NetMessageContext) throws -> Void

    public let server: NetServer
    /// The game's protocol version: clients with another one are told an update is required
    /// and disconnected. Bump it whenever a message type changes shape.
    public let protocolVersion: UInt32
    /// Largest message a client may send, reassembled (bytes).
    public var maxMessageSize = 64 * 1024
    /// A chunked message not completed within this many seconds is dropped.
    public var chunkTimeout: Double = 10
    /// A connected client that hasn't sent its version within this many seconds is kicked.
    public var helloTimeout: Double = 5
    /// The limit of message types registered without one (per client and type); nil: unlimited.
    public var defaultRateLimit: NetRateLimit? = NetRateLimit(perSecond: 20, burst: 40)
    /// Problems (malformed, unknown, oversized, rate-limited, rejected, early) from one client
    /// after which it is kicked; nil: never.
    public var kickAfterProblems: Int? = 1000
    /// Reliable messages without the marker are handed back as `.message` events; false:
    /// counted as malformed.
    public var passesRawMessages = true
    /// The text a client with the wrong version gets.
    public var updateRequiredText: (_ client: UInt32, _ server: UInt32) -> String = { client, server in
        "Update required: the server runs protocol version \(server), this client has \(client). Please update the game."
    }
    /// Each client's player entity, if the game sets one; handed to handlers in the context.
    /// The same dictionary as `NetServer.players`: the client's viewpoint for interest
    /// management and the owner of its owner-only components.
    public var players: [NetClientID: Entity] {
        get { server.players }
        set { server.players = newValue }
    }
    /// Called for every problem with an incoming message.
    public var onProblem: ((NetClientID, NetMessageProblem) -> Void)?

    public private(set) var stats = NetMessageStats()
    public private(set) var statsByClient: [NetClientID: NetMessageStats] = [:]
    /// Names that couldn't be registered because their id was taken.
    public private(set) var registrationConflicts: [String] = []

    private var entries: [UInt32: NetMessageEntry<Handler>] = [:]
    private struct Peer {
        /// Nil until the first `process` call after the connection (clients already connected
        /// when this was made).
        var connectedAt: Double?
        var verified = false
        /// Failed the version check: kicked once the rejection is acknowledged or at this time.
        var kickAt: Double?
        var inbox = NetMessageInbox()
        var buckets: [UInt32: NetTokenBucket] = [:]
        var problems = 0
    }
    private var peers: [NetClientID: Peer] = [:]
    private var log = NetProblemLog()
    private var time: Double = 0

    public init(server: NetServer, protocolVersion: UInt32) {
        self.server = server
        self.protocolVersion = protocolVersion
        for client in server.clients { peers[client] = Peer(connectedAt: nil) }
    }

    /// Handles `M` from clients with `handler`; throw from it to reject the message.
    /// `rateLimit` nil: `defaultRateLimit`; `.unlimited` for none.
    public func on<M: NetMessage>(_ type: M.Type, rateLimit: NetRateLimit? = nil,
                                  _ handler: @escaping @MainActor (M, NetMessageContext) throws -> Void) {
        let entry = NetMessageEntry<Handler>(name: M.netName, rateLimit: rateLimit) { payload, context in
            let message: M
            do { message = try M.netDecoded(from: payload) } catch { throw NetMessageDecodeFailure(error: error) }
            try handler(message, context)
        }
        register(entry, id: M.netID)
    }

    /// Registers a request type that handles itself (`NetRequest.handle`).
    public func register<M: NetRequest>(_ type: M.Type, rateLimit: NetRateLimit? = nil) {
        on(type, rateLimit: rateLimit) { message, context in try message.handle(context) }
    }

    private func register(_ entry: NetMessageEntry<Handler>, id: UInt32) {
        if let existing = entries[id], existing.name != entry.name {
            registrationConflicts.append(entry.name)
            EngineLog.error("net messages: \(entry.name) has the id \(id) of \(existing.name); declare `netID` on one of them", category: "net")
            return
        }
        entries[id] = entry
    }

    /// Whether `client` passed the version check.
    public func isVerified(_ client: NetClientID) -> Bool { peers[client]?.verified ?? false }
    /// Clients that passed the version check, in connection order.
    public var verifiedClients: [NetClientID] {
        // Cached: events about units go out many times a tick, and filtering the peers copied
        // every peer's inbox (ACRO_NEEDS 6: 50 ms ticks when 100 casts landed at once).
        if let cached = verifiedCache { return cached }
        let list = peers.compactMap { $0.value.verified ? $0.key : nil }.sorted()
        verifiedCache = list
        return list
    }
    private var verifiedCache: [NetClientID]?

    /// Sends `message` to `client` (verified clients only); false if it can't.
    @discardableResult
    public func send<M: NetMessage>(_ message: M, to client: NetClientID) -> Bool {
        send(message, to: [client])
    }

    /// Sends `message` to each of `clients` (encoded once).
    @discardableResult
    public func send<M: NetMessage>(_ message: M, to clients: some Sequence<NetClientID>) -> Bool {
        let encoded: (frames: [[UInt8]], payload: Int)
        do { encoded = try NetMessageFrame.frames(message) } catch {
            stats.sendFailures += 1
            EngineLog.error("net messages: can't encode \(M.netName): \(error)", category: "net")
            return false
        }
        var all = true
        for client in clients {
            guard peers[client]?.verified == true, let unacked = server.connectionStats(of: client)?.unackedMessages,
                  unacked + encoded.frames.count <= NetConnection.maxPendingMessages else {
                stats.sendFailures += 1
                all = false
                continue
            }
            for frame in encoded.frames { server.send(message: frame, to: client) }
            stats.sent += 1
            stats.bytesSent += encoded.payload
            if encoded.frames.count > 1 { stats.chunkedSent += 1 }
        }
        return all
    }

    /// Sends `message` to every verified client (but `except`).
    @discardableResult
    public func broadcast<M: NetMessage>(_ message: M, except: NetClientID? = nil) -> Bool {
        send(message, to: verifiedClients.filter { $0 != except })
    }

    /// Sends `message` to the verified clients that entity `id` is relevant to (all of them
    /// without `NetServer.relevance`; with it, those that have the entity or own it; see
    /// `NetServer.isRelevant`), but `except`. For events about a world entity: cast bars,
    /// auras, threat. A client that gets the entity later is caught up by the event's server
    /// (`NetServer.addRelevanceObserver`).
    @discardableResult
    public func send<M: NetMessage>(_ message: M, toClientsRelevantTo id: EntityID, except: NetClientID? = nil) -> Bool {
        send(message, to: verifiedClients.filter { $0 != except && server.isRelevant(id, to: $0) })
    }

    /// Sends each verified client the message `make` builds from the items relevant to it
    /// (`relevant(item, client)`), encoding each distinct subset once; clients with none get
    /// nothing. For batches about many entities (combat log lines, combat state changes).
    public func send<Item, M: NetMessage>(_ items: [Item], relevant: (Item, NetClientID) -> Bool, _ make: ([Item]) -> M) {
        guard !items.isEmpty else { return }
        var groups: [[Int]: [NetClientID]] = [:]
        for client in verifiedClients {
            let picked = items.indices.filter { relevant(items[$0], client) }
            if !picked.isEmpty { groups[picked, default: []].append(client) }
        }
        for (picked, clients) in groups.sorted(by: { $0.value[0] < $1.value[0] }) {
            send(make(picked.map { items[$0] }), to: clients)
        }
    }

    /// Polls the server's events, handles typed messages and returns the rest. `.connected`
    /// comes once a client passed the version check; clients that fail it never show up.
    public func update(time: Double) -> [NetServerEvent] {
        process(server.pollEvents(), time: time)
    }

    /// Handles typed messages among `events` (from `server.pollEvents()`) and returns the rest.
    public func process(_ events: [NetServerEvent], time: Double) -> [NetServerEvent] {
        // The handlers of one update share one unit grid (a cast's area, a tab target): built
        // once, not once per request.
        server.world.asStageRun { processNow(events, time: time) }
    }

    private func processNow(_ events: [NetServerEvent], time: Double) -> [NetServerEvent] {
        self.time = time
        var out: [NetServerEvent] = []
        for event in events {
            switch event {
            case .connected(let client):
                peers[client] = Peer(connectedAt: time)
            case .disconnected(let client, let reason):
                let peer = peers.removeValue(forKey: client)
                verifiedCache = nil
                statsByClient[client] = nil
                players[client] = nil
                if peer?.verified == true { out.append(.disconnected(client, reason)) }
            case .message(let client, let bytes):
                if bytes.first != NetMessageFrame.marker {
                    if passesRawMessages { out.append(event) } else { problem(.malformed("not a typed message"), from: client) }
                    continue
                }
                receive(bytes, from: client, events: &out)
            }
        }
        for (client, peer) in peers {
            if let kickAt = peer.kickAt {
                if time >= kickAt || server.connectionStats(of: client)?.unackedMessages == 0 {
                    peers[client] = nil
                    verifiedCache = nil
                    server.disconnect(client, close: .updateRequired)
                }
            } else if peer.connectedAt == nil {
                peers[client]?.connectedAt = time
            } else if !peer.verified, let connectedAt = peer.connectedAt, time - connectedAt > helloTimeout {
                peers[client] = nil
                verifiedCache = nil
                EngineLog.warning("net messages: \(client) sent no protocol version in \(helloTimeout) s; kicked", category: "net")
                server.disconnect(client)
            } else if let id = peers[client]?.inbox.expire(time: time, timeout: chunkTimeout) {
                problem(.chunkTimeout(entries[id]?.name ?? "message \(id)"), from: client)
            }
        }
        return out
    }

    private func receive(_ frame: [UInt8], from client: NetClientID, events: inout [NetServerEvent]) {
        guard var peer = peers[client] else {
            problem(.beforeHello, from: client) // a client this doesn't know (gone, or never connected)
            return
        }
        if peer.kickAt != nil { return } // failed the version check: ignore until it's gone
        let result = peer.inbox.receive(frame, time: time, maxSize: maxMessageSize) { entries[$0] != nil }
        peers[client] = peer
        switch result {
        case .none: break
        case .problem(let p): problem(p, from: client)
        case .control(let kind, var r):
            guard kind == .hello, !peer.verified, let version = try? r.u32(), (try? r.u8()) != nil else {
                problem(.malformed("unexpected control frame"), from: client)
                return
            }
            if version == protocolVersion {
                peers[client]?.verified = true
                verifiedCache = nil
                server.send(message: NetMessageFrame.control(.welcome) { $0.u32(protocolVersion) }, to: client)
                events.append(.connected(client))
            } else {
                stats.versionMismatches += 1
                EngineLog.info("net messages: \(client) has protocol version \(version), the server \(protocolVersion): update required", category: "net")
                let text = updateRequiredText(version, protocolVersion)
                var utf8: [UInt8] = []
                for character in text {
                    let bytes = Array(character.utf8)
                    if utf8.count + bytes.count > 900 { break }
                    utf8 += bytes
                }
                server.send(message: NetMessageFrame.control(.updateRequired) { $0.u32(protocolVersion); $0.varint(utf8.count); $0.bytes(utf8) }, to: client)
                peers[client]?.kickAt = time + 1
            }
        case .message(let id, let payload, let chunked):
            guard peer.verified else {
                problem(.beforeHello, from: client)
                return
            }
            deliver(id: id, payload: payload, chunked: chunked, from: client)
        }
    }

    private func deliver(id: UInt32, payload: [UInt8], chunked: Bool, from client: NetClientID) {
        guard let entry = entries[id] else {
            problem(.unknownID(id), from: client)
            return
        }
        guard payload.count <= maxMessageSize else {
            problem(.oversized(payload.count), from: client)
            return
        }
        if let limit = entry.rateLimit ?? defaultRateLimit, limit.perSecond.isFinite {
            var bucket = peers[client]?.buckets[id] ?? NetTokenBucket(tokens: limit.burst, last: time)
            let allowed = bucket.take(limit, time: time)
            peers[client]?.buckets[id] = bucket
            guard allowed else {
                problem(.rateLimited(entry.name), from: client)
                return
            }
        }
        let context = NetMessageContext(client: client, player: players[client], time: time, messages: self)
        do {
            try entry.handle(payload, context)
            stats.received += 1
            stats.bytesReceived += payload.count
            if chunked { stats.chunkedReceived += 1 }
            statsByClient[client, default: NetMessageStats()].received += 1
        } catch let failure as NetMessageDecodeFailure {
            problem(.malformed("\(entry.name): \(failure.error)"), from: client)
        } catch {
            problem(.rejected(entry.name, reason: "\(error)"), from: client)
        }
    }

    private func problem(_ problem: NetMessageProblem, from client: NetClientID) {
        stats.count(problem)
        statsByClient[client, default: NetMessageStats()].count(problem)
        log.log(problem, from: client.description)
        onProblem?(client, problem)
        guard peers[client] != nil else { return }
        peers[client]!.problems += 1
        if let limit = kickAfterProblems, peers[client]!.problems >= limit, peers[client]!.kickAt == nil {
            EngineLog.warning("net messages: \(client) kicked after \(limit) bad messages", category: "net")
            peers[client] = nil
            verifiedCache = nil
            server.disconnect(client)
        }
    }
}

struct NetMessageDecodeFailure: Error {
    var error: any Error
}

// MARK: Client

/// The client side of typed messages, wrapping a `NetClient`. Call `update()` (or
/// `process(_:)` with events you polled) every frame instead of `client.pollEvents()`.
@MainActor
public final class NetClientMessages {
    public typealias Handler = (_ payload: [UInt8]) throws -> Void

    public private(set) var client: NetClient
    public let protocolVersion: UInt32
    /// Largest message the server may send, reassembled (bytes).
    public var maxMessageSize = 1 << 20
    public var chunkTimeout: Double = 30
    /// Reliable messages without the marker are handed back as `.message` events.
    public var passesRawMessages = true
    /// Called for every problem with an incoming message.
    public var onProblem: ((NetMessageProblem) -> Void)?
    /// Called when the server refuses this client's protocol version (it then disconnects).
    public var onUpdateRequired: ((NetUpdateRequired) -> Void)?

    /// The server said this client is out of date.
    public private(set) var updateRequired: NetUpdateRequired?
    /// The server accepted this client's protocol version.
    public private(set) var isVerified = false
    public private(set) var stats = NetMessageStats()
    public private(set) var registrationConflicts: [String] = []

    private var entries: [UInt32: NetMessageEntry<Handler>] = [:]
    private var inbox = NetMessageInbox()
    private var helloSent = false
    private var log = NetProblemLog()

    public init(client: NetClient, protocolVersion: UInt32) {
        self.client = client
        self.protocolVersion = protocolVersion
        if client.clientID != nil { sendHello() }
    }

    /// Moves to `newClient`, a connection to another server of the same world that already passed
    /// the version check (`verified`: its own `NetClientMessages` saw the welcome), keeping every
    /// handler, so the gameplay clients on these messages carry on (a zone handoff, ACRO_NEEDS 16).
    /// Partly received chunked messages of the old connection are dropped.
    public func rebind(to newClient: NetClient, verified: Bool) {
        client = newClient
        inbox = NetMessageInbox()
        helloSent = verified
        isVerified = verified
        updateRequired = nil
        if !verified, newClient.clientID != nil { sendHello() }
    }

    /// Handles `M` from the server.
    public func on<M: NetMessage>(_ type: M.Type, _ handler: @escaping @MainActor (M) throws -> Void) {
        let entry = NetMessageEntry<Handler>(name: M.netName, rateLimit: nil) { payload in
            let message: M
            do { message = try M.netDecoded(from: payload) } catch { throw NetMessageDecodeFailure(error: error) }
            try handler(message)
        }
        if let existing = entries[M.netID], existing.name != entry.name {
            registrationConflicts.append(entry.name)
            EngineLog.error("net messages: \(entry.name) has the id \(M.netID) of \(existing.name); declare `netID` on one of them", category: "net")
            return
        }
        entries[M.netID] = entry
    }

    /// Sends `message` to the server; false if it can't (not connected, encoding failed, the
    /// reliable queue full). Allowed right after connecting: the version check goes first.
    @discardableResult
    public func send<M: NetMessage>(_ message: M) -> Bool {
        guard helloSent, updateRequired == nil, let unacked = client.connectionStats?.unackedMessages else {
            stats.sendFailures += 1
            return false
        }
        let encoded: (frames: [[UInt8]], payload: Int)
        do { encoded = try NetMessageFrame.frames(message) } catch {
            stats.sendFailures += 1
            EngineLog.error("net messages: can't encode \(M.netName): \(error)", category: "net")
            return false
        }
        guard unacked + encoded.frames.count <= NetConnection.maxPendingMessages else {
            stats.sendFailures += 1
            return false
        }
        for frame in encoded.frames { client.send(message: frame) }
        stats.sent += 1
        stats.bytesSent += encoded.payload
        if encoded.frames.count > 1 { stats.chunkedSent += 1 }
        return true
    }

    public func update() -> [NetClientEvent] { process(client.pollEvents()) }

    /// Handles typed messages among `events` (from `client.pollEvents()`) and returns the rest.
    /// `.connected` comes once the server accepted the protocol version.
    public func process(_ events: [NetClientEvent]) -> [NetClientEvent] {
        var out: [NetClientEvent] = []
        for event in events {
            switch event {
            case .connected:
                sendHello()
            case .disconnected:
                out.append(event)
            case .message(let bytes):
                guard bytes.first == NetMessageFrame.marker else {
                    if passesRawMessages { out.append(event) } else { problem(.malformed("not a typed message")) }
                    continue
                }
                receive(bytes, events: &out)
            }
        }
        if let id = inbox.expire(time: client.time, timeout: chunkTimeout) {
            problem(.chunkTimeout(entries[id]?.name ?? "message \(id)"))
        }
        return out
    }

    private func sendHello() {
        guard !helloSent else { return }
        helloSent = client.send(message: NetMessageFrame.control(.hello) { $0.u32(protocolVersion); $0.u8(NetMessageFrame.format) })
    }

    private func receive(_ frame: [UInt8], events: inout [NetClientEvent]) {
        switch inbox.receive(frame, time: client.time, maxSize: maxMessageSize, known: { entries[$0] != nil }) {
        case .none: break
        case .problem(let p): problem(p)
        case .control(let kind, var r):
            switch kind {
            case .welcome where !isVerified:
                isVerified = true
                if let id = client.clientID { events.append(.connected(id)) }
            case .updateRequired where !isVerified:
                guard let server = try? r.u32(), let reason = try? r.string(maxLength: 1000) else {
                    problem(.malformed("update required"))
                    return
                }
                let update = NetUpdateRequired(clientVersion: protocolVersion, serverVersion: server, reason: reason)
                updateRequired = update
                stats.versionMismatches += 1
                EngineLog.warning("net messages: \(reason)", category: "net")
                onUpdateRequired?(update)
                client.disconnect(close: .updateRequired)
            default:
                problem(.malformed("unexpected control frame"))
            }
        case .message(let id, let payload, let chunked):
            guard let entry = entries[id] else {
                problem(.unknownID(id))
                return
            }
            do {
                try entry.handle(payload)
                stats.received += 1
                stats.bytesReceived += payload.count
                if chunked { stats.chunkedReceived += 1 }
            } catch let failure as NetMessageDecodeFailure {
                problem(.malformed("\(entry.name): \(failure.error)"))
            } catch {
                problem(.rejected(entry.name, reason: "\(error)"))
            }
        }
    }

    private func problem(_ problem: NetMessageProblem) {
        stats.count(problem)
        log.log(problem, from: "server")
        onProblem?(problem)
    }
}
