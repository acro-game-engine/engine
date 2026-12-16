import EngineGameplay
// Networking (ACRO_NEEDS item 4): WebSocket transports, so browsers (which can't send UDP) can
// join a server. Each datagram is one binary WebSocket message, so everything above the
// transport is unchanged: WebSocket is reliable and ordered, which the replication layer
// tolerates (its acks and resends just never find anything lost), at the cost of head-of-line
// blocking under loss. WebTransport datagrams would remove that; see docs/Networking.md.
//
// - `WebSocketServerTransport`: a listener in the server's process (ws://, and wss:// with a
//   certificate), non-blocking and polled like UDPTransport. Combine it with a UDPTransport in a
//   `MultiTransport` to take both kinds of clients into one NetServer.
// - `WebSocketClientTransport`: the client side. In a WebAssembly build it is the browser's
//   WebSocket (WebSocketClientTransport+Web.swift); natively it is a TCP (or TLS) socket
//   speaking the same protocol, for tests, tools and desktop clients behind UDP-blocking
//   firewalls.

/// A parsed `ws://` or `wss://` URL.
public struct WebSocketURL: Equatable, Sendable, CustomStringConvertible {
    public var secure: Bool
    public var host: String
    public var port: UInt16
    public var path: String

    public init(secure: Bool, host: String, port: UInt16, path: String = "/") {
        self.secure = secure
        self.host = host
        self.port = port
        self.path = path
    }

    /// `ws://host[:port][/path]` or `wss://...`; IPv6 hosts in brackets (`ws://[::1]:7778/`).
    public init?(_ text: String) {
        let secure: Bool
        var rest: Substring
        if text.hasPrefix("ws://") {
            secure = false
            rest = text.dropFirst(5)
        } else if text.hasPrefix("wss://") {
            secure = true
            rest = text.dropFirst(6)
        } else {
            return nil
        }
        var path = "/"
        if let slash = rest.firstIndex(of: "/") {
            path = String(rest[slash...])
            rest = rest[..<slash]
        }
        guard !rest.isEmpty, let (host, port) = NetAddress.splitEndpoint(String(rest), defaultPort: secure ? 443 : 80),
              !host.isEmpty else { return nil }
        self.init(secure: secure, host: host, port: port, path: path)
    }

    /// The `Host` header value.
    public var hostHeader: String {
        let name = host.contains(":") ? "[\(host)]" : host
        return port == (secure ? 443 : 80) ? name : "\(name):\(port)"
    }

    public var description: String { "\(secure ? "wss" : "ws")://\(hostHeader)\(path)" }
}

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)

/// Monotonic seconds, for handshake timeouts.
private func monotonicSeconds() -> Double {
    let elapsed = webSocketClockStart.duration(to: ContinuousClock.now)
    return Double(elapsed.components.seconds) + Double(elapsed.components.attoseconds) * 1e-18
}

private let webSocketClockStart = ContinuousClock.now

/// One TCP connection, with TLS when configured, that speaks WebSocket frames once the
/// handshake is done. Shared by the server's connections and the native client.
final class WebSocketStream {
    enum Phase: Equatable { case connecting, tls, upgrade, open, closing, closed }

    let socket: NetSocket
    let tls: NetTLSSession?
    let isServer: Bool
    var phase: Phase
    let created = monotonicSeconds()
    var failure: String?
    /// When bytes last arrived (any frame, pongs included), and when the last ping went out.
    var lastReceived = monotonicSeconds()
    var lastPingSent = monotonicSeconds()
    /// When this side sent its close frame (it then waits for the peer's, at most `closeWait`).
    var closingSince: Double?
    /// Close the socket as soon as the queued bytes are written (an HTTP refusal, or the
    /// answer to the peer's close frame) instead of waiting for the peer's close frame.
    var closeAfterFlush = false
    /// Seconds to wait for the peer's close frame (or its hang-up) after sending ours.
    static let closeWait = 2.0
    var reader: WebSocketProtocol.FrameReader
    /// Bytes before the upgrade finished (the HTTP request or answer).
    var header: [UInt8] = []
    private var outbound: [UInt8] = []
    private var outboundStart = 0
    private var scratch = [UInt8](repeating: 0, count: 16384)
    static let maxOutbound = 1 << 20

    init(socket: NetSocket, tls: NetTLSSession?, isServer: Bool, phase: Phase) {
        self.socket = socket
        self.tls = tls
        self.isServer = isServer
        self.phase = phase
        reader = WebSocketProtocol.FrameReader(expectMasked: isServer, maxMessageSize: 65536)
    }

    var pendingOutbound: Int { outbound.count - outboundStart }

    /// Queues bytes and writes what the socket takes now.
    func queue(_ bytes: [UInt8]) {
        guard phase != .closed else { return }
        outbound += bytes
        if pendingOutbound > Self.maxOutbound {
            fail("the peer reads too slowly (\(pendingOutbound) bytes waiting)")
            return
        }
        flush()
    }

    /// Writes queued bytes until the socket would block.
    func flush() {
        guard phase != .closed, phase != .connecting, phase != .tls else { return }
        while outboundStart < outbound.count {
            let result = outbound.withUnsafeBytes { raw -> NetSocket.StreamResult in
                let slice = UnsafeRawBufferPointer(rebasing: raw[outboundStart...])
                return tls?.write(slice) ?? socket.send(slice)
            }
            switch result {
            case .bytes(let count): outboundStart += count
            case .wouldBlock: return
            case .closed:
                fail("the connection broke while writing")
                return
            }
        }
        outbound.removeAll(keepingCapacity: true)
        outboundStart = 0
        if phase == .closing && closeAfterFlush { close() }
    }

    /// Reads what arrived (up to 1 MB per poll); nil once the peer closed.
    func readAvailable() -> [UInt8]? {
        var bytes: [UInt8] = []
        while bytes.count < 1 << 20 {
            let result = scratch.withUnsafeMutableBytes { raw in tls?.read(into: raw) ?? socket.receive(into: raw) }
            switch result {
            case .bytes(let count):
                bytes += scratch[0..<count]
                lastReceived = monotonicSeconds()
            case .wouldBlock: return bytes
            case .closed: return bytes.isEmpty ? nil : bytes
            }
        }
        return bytes
    }

    /// Advances the TLS handshake; true once it's done.
    func advanceTLS() -> Bool {
        guard let tls else { return true }
        switch tls.handshake() {
        case .done: return true
        case .pending: return false
        case .failed(let why):
            fail(NetTLSError.handshake(why).description)
            return false
        }
    }

    /// Starts the closing handshake: sends a close frame with `code` and `reason` (when open),
    /// then waits for the peer's close frame or hang-up (at most `closeWait`) before closing
    /// the socket. Not open yet: closes at once. Already closing: nothing more to do.
    func close(code: UInt16, reason: String) {
        if phase == .closing || phase == .closed { return }
        guard phase == .open else {
            close()
            return
        }
        // Control frames carry at most 125 bytes: the code and 123 of reason.
        var text = reason
        while text.utf8.count > 123 { text.removeLast() }
        let mask: [UInt8]? = isServer ? nil : WebSocketClientTransport.randomBytes(4)
        phase = .closing
        closingSince = monotonicSeconds()
        queue(WebSocketProtocol.frame(.close, WebSocketProtocol.closePayload(code: code, reason: text), maskKey: mask))
    }

    /// Answers the peer's close frame with the same code, then closes the socket once that is written.
    func answerClose(code: UInt16?) {
        closeAfterFlush = true
        if phase == .open {
            close(code: code ?? 1000, reason: "")
        } else {
            close()
        }
        flush()
    }

    /// Sends a ping when `interval` has passed since the last; closes with code 4000 when
    /// nothing (data, pong) arrived for `timeout`. Returns whether the peer timed out and
    /// whether a ping went out.
    func keepAlive(now: Double, interval: Double?, timeout: Double?) -> (timedOut: Bool, pinged: Bool) {
        guard phase == .open else { return (false, false) }
        if let timeout, now - lastReceived > timeout {
            failure = failure ?? "no answer for \(Int(now - lastReceived)) s (keep-alive timeout)"
            close(code: NetCloseReason.timedOut.code, reason: NetCloseReason.timedOut.reason)
            return (true, false)
        }
        if let interval, now - lastPingSent >= interval {
            lastPingSent = now
            let mask: [UInt8]? = isServer ? nil : WebSocketClientTransport.randomBytes(4)
            queue(WebSocketProtocol.frame(.ping, [], maskKey: mask))
            return (false, true)
        }
        return (false, false)
    }

    /// While closing: reads until the peer's close frame or hang-up, or `closeWait` passed.
    func pollClosing(now: Double) {
        guard phase == .closing else { return }
        flush()
        guard phase == .closing else { return }
        if !closeAfterFlush {
            if let bytes = readAvailable() {
                reader.append(bytes)
                while let event = try? reader.next() {
                    if case .close = event {
                        close()
                        return
                    }
                }
            } else {
                close()
                return
            }
        }
        if now - (closingSince ?? now) > Self.closeWait { close() }
    }

    func fail(_ why: String) {
        if failure == nil { failure = why }
        close()
    }

    func close() {
        guard phase != .closed else { return }
        phase = .closed
        tls?.close()
        socket.close()
    }
}

// MARK: Server

/// Accepts WebSocket clients (browsers, or `WebSocketClientTransport`) on a TCP port: ws://, or
/// wss:// when given a certificate. Every connection is a peer; each binary message is one
/// datagram. Polled: `receive` accepts connections, runs handshakes and reads messages.
public final class WebSocketServerTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case address(String)
        case socket(String)
        case tls(String)
    }

    /// The port bound (useful after binding port 0).
    public let port: UInt16
    public let localAddress: NetAddress
    /// Whether connections are TLS (wss://).
    public var isSecure: Bool { tls != nil }
    /// wss:// connections are TLS (see `NetTransport.isChannelSecure`).
    public func isChannelSecure(_ peer: PeerID) -> Bool { isSecure }
    /// Connections beyond this many are refused.
    public var maxConnections = 1024
    /// A connection that hasn't finished its handshakes after this long is dropped.
    public var handshakeTimeout: Double = 10
    /// The path clients must ask for (nil: any).
    public var path: String?
    /// Seconds between keep-alive pings to each open connection (nil: none). Browsers answer
    /// pings on their own, so this finds dead connections whatever runs on the other side.
    public var pingInterval: Double? = 15
    /// A connection that sent nothing (data or pong) for this long is closed (code 4000,
    /// "timed out"); nil: never.
    public var idleTimeout: Double? = 45

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var upgraded = 0
        public var refused = 0
        public var closed = 0
        public var messagesIn = 0
        public var messagesOut = 0
        public var pingsSent = 0
        /// Connections closed because they stopped answering (`idleTimeout`).
        public var timedOut = 0
        /// Connections the layer above closed (`closePeer`: NetServer dropped or kicked the client).
        public var closedByServer = 0
    }
    public private(set) var stats = Stats()
    /// Why connections were refused or dropped, newest last (kept short).
    public private(set) var recentFailures: [String] = []

    private let listener: NetSocket
    private let tls: NetTLSContext?
    private var connections: [PeerID: WebSocketStream] = [:]
    private var remoteAddresses: [PeerID: NetAddress] = [:]
    private var nextPeer: UInt64 = 1

    /// Listens on `host:port` (`::`: dual-stack, every interface; port 0: any free port).
    /// With `certificate`, connections are TLS (wss://); that needs OpenSSL (see NetTLS.swift).
    public init(host: String = "::", port: UInt16 = 0, certificate: NetTLSCertificate? = nil) throws {
        guard let address = NetAddress(host: host, port: port) else { throw Failure.address(host) }
        do { tls = try certificate.map { try NetTLSContext.server($0) } } catch { throw Failure.tls("\(error)") }
        do {
            listener = try NetSocket(family: address.family, kind: .stream)
            try listener.bind(address)
            try listener.listen()
        } catch {
            throw Failure.socket("\(error)")
        }
        localAddress = listener.localAddress ?? address
        self.port = localAddress.port
    }

    /// The peers with an open WebSocket.
    public var openPeers: [PeerID] { connections.filter { $0.value.phase == .open }.map(\.key).sorted { $0.value < $1.value } }

    /// The remote address of a connection.
    public func address(of peer: PeerID) -> NetAddress? { remoteAddresses[peer] }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard let stream = connections[peer], stream.phase == .open else { return }
        stats.messagesOut += 1
        stream.queue(WebSocketProtocol.frame(.binary, bytes))
    }

    /// Closes a connection (with a close frame when it's open).
    public func close(_ peer: PeerID, reason: String = "") {
        closePeer(peer, reason: NetCloseReason(code: 1000, reason: reason))
    }

    /// Closes `peer`'s connection: a close frame with `reason`'s code, then the socket once the
    /// client answers (or after 2 s); its state is freed by the next `receive`.
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard let stream = connections[peer], stream.phase != .closing, stream.phase != .closed else { return }
        stats.closedByServer += 1
        stream.close(code: reason.code, reason: reason.reason)
    }

    /// Closes every connection with `reason` (a graceful shutdown: `.shutdown`).
    public func closeAll(reason: NetCloseReason) {
        for peer in connections.keys { closePeer(peer, reason: reason) }
    }

    /// Connections not fully closed yet (open, handshaking or closing).
    public var connectionCount: Int { connections.count }

    /// Polls until every connection is closed or `timeout` seconds passed (datagrams that
    /// arrive meanwhile are dropped): after `closeAll`, before the process exits, so the close
    /// frames go out and clients see a clean close. True when all are closed.
    @discardableResult
    public func drain(timeout: Double = 2) -> Bool {
        let end = monotonicSeconds() + timeout
        while !connections.isEmpty && monotonicSeconds() < end {
            _ = receive()
            if !connections.isEmpty { NetSocket.pause(milliseconds: 5) }
        }
        let clean = connections.isEmpty
        // Whatever didn't answer in time is cut off.
        for stream in connections.values { stream.close() }
        stats.closed += connections.count
        connections.removeAll()
        remoteAddresses.removeAll()
        return clean
    }

    deinit {
        for stream in connections.values { stream.close() }
        listener.close()
    }

    public func receive() -> [NetDatagram] {
        acceptPending()
        var received: [NetDatagram] = []
        let now = monotonicSeconds()
        for (peer, stream) in connections {
            if stream.phase == .closing {
                stream.pollClosing(now: now)
                continue
            }
            poll(stream, peer: peer, now: now, into: &received)
            let alive = stream.keepAlive(now: now, interval: pingInterval, timeout: idleTimeout)
            if alive.timedOut { stats.timedOut += 1 }
            if alive.pinged { stats.pingsSent += 1 }
        }
        for (peer, stream) in connections where stream.phase == .closed {
            if let failure = stream.failure { note("\(remoteAddresses[peer].map(String.init(describing:)) ?? "\(peer)"): \(failure)") }
            connections[peer] = nil
            remoteAddresses[peer] = nil
            stats.closed += 1
        }
        return received
    }

    private func acceptPending() {
        while let (socket, address) = listener.accept() {
            stats.accepted += 1
            guard connections.count < maxConnections else {
                stats.refused += 1
                socket.close()
                continue
            }
            let session: NetTLSSession?
            if let tls {
                do { session = try NetTLSSession(context: tls, socket: socket, serverName: nil) } catch {
                    note("\(address): \(error)")
                    socket.close()
                    continue
                }
            } else {
                session = nil
            }
            let peer = PeerID(nextPeer)
            nextPeer += 1
            connections[peer] = WebSocketStream(socket: socket, tls: session, isServer: true, phase: session == nil ? .upgrade : .tls)
            remoteAddresses[peer] = address
        }
    }

    private func poll(_ stream: WebSocketStream, peer: PeerID, now: Double, into received: inout [NetDatagram]) {
        if stream.phase == .tls {
            if stream.advanceTLS() { stream.phase = .upgrade } else if stream.phase != .closed { checkTimeout(stream, now: now); return }
        }
        guard stream.phase == .upgrade || stream.phase == .open || stream.phase == .closing else { return }
        let bytes = stream.readAvailable()
        if stream.phase == .upgrade {
            guard let bytes else {
                stream.close()
                return
            }
            stream.header += bytes
            do {
                let (request, used) = try WebSocketProtocol.parseUpgradeRequest(stream.header)
                if let path, request.path != path {
                    refuse(stream, status: "404 Not Found", why: "no WebSocket at \(request.path)")
                    return
                }
                stream.queue(WebSocketProtocol.upgradeResponse(for: request))
                stream.phase = .open
                stats.upgraded += 1
                stream.reader.append(stream.header[used...])
                stream.header = []
            } catch WebSocketProtocol.HandshakeError.incomplete {
                checkTimeout(stream, now: now)
                return
            } catch {
                refuse(stream, status: "400 Bad Request", why: "\(error)")
                return
            }
        } else if let bytes {
            stream.reader.append(bytes)
        } else {
            stream.close()
            return
        }
        readFrames(stream, peer: peer, into: &received)
        stream.flush()
    }

    private func readFrames(_ stream: WebSocketStream, peer: PeerID, into received: inout [NetDatagram]) {
        do {
            while stream.phase == .open, let event = try stream.reader.next() {
                switch event {
                case .binary(let payload):
                    guard payload.count <= NetLimits.maxDatagramSize else { continue } // (the layer above would drop it)
                    stats.messagesIn += 1
                    received.append(NetDatagram(from: peer, bytes: payload))
                case .text: break
                case .ping(let payload): stream.queue(WebSocketProtocol.frame(.pong, payload))
                case .pong: break
                case .close(let code, _):
                    stream.answerClose(code: code)
                }
            }
        } catch WebSocketProtocol.FrameError.tooBig {
            stream.close(code: 1009, reason: "message too big")
        } catch {
            stream.close(code: 1002, reason: "protocol error")
        }
    }

    private func refuse(_ stream: WebSocketStream, status: String, why: String) {
        stats.refused += 1
        note(why)
        stream.phase = .closing
        stream.closeAfterFlush = true
        stream.queue(WebSocketProtocol.errorResponse(status: status, message: why))
    }

    private func checkTimeout(_ stream: WebSocketStream, now: Double) {
        if now - stream.created > handshakeTimeout { stream.fail("handshake timed out") }
    }

    private func note(_ failure: String) {
        recentFailures.append(failure)
        if recentFailures.count > 32 { recentFailures.removeFirst(recentFailures.count - 32) }
    }
}

// MARK: Native client

/// A WebSocket client: a NetTransport whose only peer is the server (`server`). Connects in the
/// background of `send` / `receive` polls; datagrams sent before the connection is open are
/// queued (the newest 64).
public final class WebSocketClientTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case url(String)
        case address(String)
        case socket(String)
        case tls(String)
    }

    public enum State: Equatable, Sendable {
        case connecting
        case open
        case closed(String)
    }

    /// The server's peer id (pass it to `NetClient`).
    public let server = PeerID(1)
    public let url: WebSocketURL
    /// wss:// is TLS (see `NetTransport.isChannelSecure`). With `verifyCertificate: false` it
    /// no longer keeps a man in the middle out.
    public func isChannelSecure(_ peer: PeerID) -> Bool { url.secure }
    /// A connection not open after this long is given up.
    public var connectTimeout: Double = 10
    /// Seconds between keep-alive pings to the server (nil: none).
    public var pingInterval: Double? = 15
    /// Close the connection (code 4000, "timed out") when the server sent nothing, pongs
    /// included, for this long; nil: never.
    public var idleTimeout: Double? = 45
    public private(set) var state: State = .connecting
    /// The code and reason of the close, once closed (the server's close frame, or this side's).
    public private(set) var closeCode: Int?
    public private(set) var closeReason = ""

    private let stream: WebSocketStream
    private let key: String
    private var queued: [[UInt8]] = []
    private var inbox: [NetDatagram] = []

    /// Starts connecting to `url` (`ws://` or `wss://`). `verifyCertificate`: check a wss
    /// server's certificate against the system's trusted roots (turn off for self-signed test
    /// certificates). Resolving a host name blocks briefly; connecting doesn't.
    public init(url text: String, verifyCertificate: Bool = true) throws {
        guard let url = WebSocketURL(text) else { throw Failure.url(text) }
        self.url = url
        let addresses: [NetAddress]
        do { addresses = try NetAddress.resolve(host: url.host, port: url.port) } catch { throw Failure.address("\(url.host): \(error)") }
        guard let address = addresses.first else { throw Failure.address(url.host) }
        let socket: NetSocket
        do {
            socket = try NetSocket(family: address.family, kind: .stream)
            try socket.connect(address)
        } catch {
            throw Failure.socket("\(error)")
        }
        var session: NetTLSSession?
        if url.secure {
            do {
                session = try NetTLSSession(context: NetTLSContext.client(verify: verifyCertificate), socket: socket, serverName: url.host)
            } catch {
                throw Failure.tls("\(error)")
            }
        }
        stream = WebSocketStream(socket: socket, tls: session, isServer: false, phase: .connecting)
        key = WebSocketProtocol.base64(Self.randomBytes(16))
    }

    deinit { stream.close() }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard peer == server else { return }
        pump()
        if stream.phase == .open {
            stream.queue(WebSocketProtocol.frame(.binary, bytes, maskKey: Self.randomBytes(4)))
        } else if state == .connecting {
            queued.append(bytes)
            if queued.count > 64 { queued.removeFirst(queued.count - 64) }
        }
    }

    public func receive() -> [NetDatagram] {
        pump()
        defer { inbox.removeAll() }
        return inbox
    }

    /// Closes the connection (a close frame, then the socket).
    public func close() {
        closePeer(server, reason: .normal)
    }

    /// Closes the connection with `reason` (NetClient calls this when it disconnects or gives
    /// up). The closing handshake finishes in later `send` / `receive` polls (or `deinit`).
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard peer == server else { return }
        if closeCode == nil, stream.phase == .open {
            closeCode = Int(reason.code)
            closeReason = reason.reason
        }
        stream.close(code: reason.code, reason: reason.reason)
        stream.flush()
        if case .closed = state {} else { state = .closed("closed (\(reason))") }
    }

    /// Whether the socket is fully closed (after the closing handshake).
    public var isSocketClosed: Bool { stream.phase == .closed }

    private func pump() {
        if stream.phase == .closing {
            stream.pollClosing(now: monotonicSeconds())
            finish()
            return
        }
        if case .closed = state { return }
        if stream.phase == .connecting {
            switch stream.socket.connectState {
            case .connecting:
                checkTimeout()
                return
            case .failed(let code):
                stream.fail("couldn't connect to \(url.host):\(url.port) (error \(code))")
            case .connected:
                stream.phase = stream.tls == nil ? .upgrade : .tls
                if stream.tls == nil { stream.queue(WebSocketProtocol.upgradeRequest(host: url.hostHeader, path: url.path, key: key)) }
            }
        }
        if stream.phase == .tls {
            guard stream.advanceTLS() else {
                checkTimeout()
                finish()
                return
            }
            stream.phase = .upgrade
            stream.queue(WebSocketProtocol.upgradeRequest(host: url.hostHeader, path: url.path, key: key))
        }
        if stream.phase == .upgrade || stream.phase == .open {
            let bytes = stream.readAvailable()
            if stream.phase == .upgrade, let bytes {
                stream.header += bytes
                do {
                    let used = try WebSocketProtocol.parseUpgradeResponse(stream.header, key: key)
                    stream.reader.append(stream.header[used...])
                    stream.header = []
                    stream.phase = .open
                    state = .open
                    for datagram in queued { stream.queue(WebSocketProtocol.frame(.binary, datagram, maskKey: Self.randomBytes(4))) }
                    queued = []
                } catch WebSocketProtocol.HandshakeError.incomplete {
                    checkTimeout()
                } catch {
                    stream.fail("\(error)")
                }
            } else if let bytes {
                stream.reader.append(bytes)
            } else {
                stream.fail("the server closed the connection")
            }
            readFrames()
            if stream.keepAlive(now: monotonicSeconds(), interval: pingInterval, timeout: idleTimeout).timedOut {
                if closeCode == nil { (closeCode, closeReason) = (Int(NetCloseReason.timedOut.code), NetCloseReason.timedOut.reason) }
                state = .closed("timed out: the server sent nothing for \(Int(idleTimeout ?? 0)) s")
            }
        }
        stream.flush()
        finish()
    }

    private func readFrames() {
        do {
            while stream.phase == .open, let event = try stream.reader.next() {
                switch event {
                case .binary(let payload): inbox.append(NetDatagram(from: server, bytes: payload))
                case .text, .pong: break
                case .ping(let payload): stream.queue(WebSocketProtocol.frame(.pong, payload, maskKey: Self.randomBytes(4)))
                case .close(let code, let reason):
                    if closeCode == nil {
                        closeCode = code.map(Int.init)
                        closeReason = reason
                    }
                    stream.answerClose(code: code)
                    state = .closed("the server closed the connection (\(code.map(String.init) ?? "no code")\(reason.isEmpty ? "" : ": \(reason)"))")
                }
            }
        } catch {
            stream.close(code: 1002, reason: "protocol error")
            state = .closed("protocol error: \(error)")
        }
    }

    private func checkTimeout() {
        if monotonicSeconds() - stream.created > connectTimeout { stream.fail("connecting timed out") }
    }

    private func finish() {
        if stream.phase == .closed, state != .closed(stream.failure ?? "closed") {
            if case .closed = state { return }
            state = .closed(stream.failure ?? "closed")
        }
    }

    static func randomBytes(_ count: Int) -> [UInt8] {
        var generator = SystemRandomNumberGenerator()
        return (0..<count).map { _ in UInt8.random(in: 0...255, using: &generator) }
    }
}

#endif
