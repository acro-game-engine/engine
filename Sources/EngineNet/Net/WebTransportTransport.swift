// Networking: WebTransport (HTTP/3 datagrams over QUIC, TLS 1.3) as a NetTransport, so browsers get
// unreliable datagrams like UDP clients instead of WebSocket's TCP (where one lost segment stalls
// everything behind it). `WebTransportServerTransport` accepts sessions on a UDP port next to the
// UDP and WebSocket transports (`MultiTransport`); `WebTransportClientTransport` is the native
// client (tests, tools; browsers use their own, WebTransportClientTransport+Web.swift).
//
// QUIC is ngtcp2 with its OpenSSL (3.5+) or GnuTLS crypto helper, loaded at run time by CQuic, so
// nothing links it and a build or a server without it works: the transports throw
// `WebTransportError.unavailable` (`WebTransport.isAvailable` says so up front). HTTP/3 and
// WebTransport (SETTINGS, extended CONNECT, datagram framing, the close capsule) are
// WebTransportProtocol.swift. One session per QUIC connection; game packets are DATAGRAM frames,
// never resent; `isChannelSecure` is true (TLS 1.3 encrypts, authenticates and the QUIC handshake
// proves the address), so a secure NetServer treats a WebTransport peer like a wss:// one: connect
// token required, no second encryption layer. See docs/Networking.md, "WebTransport".

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import ucrt
#endif
import CQuic
#if canImport(Crypto)
import Crypto
#endif

public enum WebTransportError: Error, Equatable, CustomStringConvertible {
    case unavailable(String)
    case certificate(String)
    case socket(String)
    case url(String)

    public var description: String {
        switch self {
        case .unavailable(let why): "WebTransport is unavailable: \(why)"
        case .certificate(let why): "WebTransport certificate: \(why)"
        case .socket(let why): "WebTransport socket: \(why)"
        case .url(let text): "'\(text)' isn't a WebTransport URL (https://host:port/path)"
        }
    }
}

/// Whether QUIC (ngtcp2 + its OpenSSL or GnuTLS helper) can be loaded on this machine.
public enum WebTransport {
    private nonisolated(unsafe) static var loadResult: String??

    /// nil when available, else why not.
    public static var unavailableReason: String? {
        if let loadResult { return loadResult }
        var error = [CChar](repeating: 0, count: 512)
        let ok = acro_quic_load(&error, error.count) == 1
        let result: String? = ok ? nil : cText(error)
        loadResult = .some(result)
        return result
    }

    public static var isAvailable: Bool { unavailableReason == nil }

    /// The loaded library and ngtcp2's version, e.g. "/opt/homebrew/.../libngtcp2_crypto_ossl.dylib (ngtcp2 1.25.0)".
    public static var libraryDescription: String? {
        guard isAvailable else { return nil }
        return "\(String(cString: acro_quic_library_path())) (ngtcp2 \(String(cString: acro_quic_library_version())))"
    }

    /// The SHA-256 of the first certificate in a PEM file: what a browser's
    /// `serverCertificateHashes` names for a self-signed certificate (ECDSA, valid at most 14 days).
    public static func certificateHash(pemPath: String) throws -> [UInt8] {
        guard let text = readTextFile(pemPath) else { throw WebTransportError.certificate("can't read \(pemPath)") }
        guard let begin = text.range(of: "-----BEGIN CERTIFICATE-----"), let end = text.range(of: "-----END CERTIFICATE-----"),
              begin.upperBound < end.lowerBound,
              let der = base64Decode(String(text[begin.upperBound..<end.lowerBound])) else {
            throw WebTransportError.certificate("\(pemPath) has no PEM certificate")
        }
        #if canImport(Crypto)
        return Array(SHA256.hash(data: der))
        #else
        throw WebTransportError.certificate("no SHA-256 in this build")
        #endif
    }

    static func base64Decode(_ text: String) -> [UInt8]? {
        var values: [UInt8] = []
        for c in text.utf8 {
            switch c {
            case 65...90: values.append(c - 65)
            case 97...122: values.append(c - 71)
            case 48...57: values.append(c + 4)
            case 43: values.append(62)
            case 47: values.append(63)
            case 61, 10, 13, 32, 9: continue
            default: return nil
            }
        }
        var out: [UInt8] = []
        var i = 0
        while i + 1 < values.count {
            let chunk = values[i..<min(i + 4, values.count)].map(UInt32.init)
            let n = chunk.enumerated().reduce(UInt32(0)) { $0 | $1.element << UInt32(18 - 6 * $1.offset) }
            out.append(UInt8(n >> 16 & 0xFF))
            if chunk.count > 2 { out.append(UInt8(n >> 8 & 0xFF)) }
            if chunk.count > 3 { out.append(UInt8(n & 0xFF)) }
            i += 4
        }
        return out
    }

    static func readTextFile(_ path: String) -> String? {
        guard let file = fopen(path, "rb") else { return nil }
        defer { fclose(file) }
        var bytes: [UInt8] = []
        var buffer = [UInt8](repeating: 0, count: 4096)
        while true {
            let count = fread(&buffer, 1, buffer.count, file)
            if count <= 0 { break }
            bytes += buffer[0..<count]
            if bytes.count > 1 << 20 { return nil }
        }
        return String(decoding: bytes, as: UTF8.self)
    }
}

/// A NUL-terminated C error buffer as a String.
private func cText(_ buffer: [CChar]) -> String {
    String(decoding: buffer.prefix { $0 != 0 }.map { UInt8(bitPattern: $0) }, as: UTF8.self)
}

/// Monotonic seconds.
private func wtSeconds() -> Double {
    let elapsed = wtClockStart.duration(to: ContinuousClock.now)
    return Double(elapsed.components.seconds) + Double(elapsed.components.attoseconds) * 1e-18
}

private let wtClockStart = ContinuousClock.now

/// One QUIC connection carrying one WebTransport session (either side).
final class WebTransportSession {
    enum Role { case server, client }
    enum State: Equatable {
        /// QUIC / TLS handshake, then SETTINGS and the CONNECT exchange.
        case connecting
        case open
        /// This side sent its close capsule and waits (`closeWait`) before closing the connection.
        case closing
        case closed
    }

    let role: Role
    private(set) var conn: OpaquePointer?
    let address: NetAddress
    private(set) var state = State.connecting
    let created = wtSeconds()
    var lastReceived = wtSeconds()
    /// The server counted this session in its stats.
    var counted = false
    /// The session's CONNECT stream once accepted (server) or sent (client).
    private(set) var sessionStream: Int64?
    /// The close: the peer's capsule (code, reason), this side's, or the connection's error.
    private(set) var closeCode: UInt32?
    private(set) var closeReason = ""
    private(set) var failure: String?
    /// Session datagrams received since the last `takeDatagrams`.
    private var inbound: [[UInt8]] = []
    private var peerSettings: [UInt64: UInt64]?
    private var uniStreams: [Int64: (type: UInt64?, reader: HTTP3.FrameReader)] = [:]
    private var requestStreams: [Int64: HTTP3.FrameReader] = [:]
    /// The capsules in the session stream's DATA frames.
    private var capsules = HTTP3.FrameReader()
    private var opened = false
    private var closingSince: Double?
    /// Server: the path sessions must ask for (nil: any). Client: the URL.
    let path: String?
    let url: WebTransportURL?
    /// Seconds a closing session waits for the peer before closing the QUIC connection.
    static let closeWait = 1.0

    init(conn: OpaquePointer, role: Role, address: NetAddress, path: String? = nil, url: WebTransportURL? = nil) {
        self.conn = conn
        self.role = role
        self.address = address
        self.path = path
        self.url = url
    }

    deinit { if let conn { acro_quic_free(conn) } }

    var isOver: Bool { state == .closed }

    /// Datagrams received for the session.
    func takeDatagrams() -> [[UInt8]] {
        defer { inbound.removeAll() }
        return inbound
    }

    func read(_ packet: UnsafeRawBufferPointer) {
        guard let conn, state != .closed, let base = packet.baseAddress else { return }
        lastReceived = wtSeconds()
        _ = acro_quic_read(conn, base.assumingMemoryBound(to: UInt8.self), packet.count)
        process()
    }

    /// Timers, then events.
    func tick() {
        guard let conn, state != .closed else { return }
        _ = acro_quic_tick(conn)
        if state == .closing, let closingSince, wtSeconds() - closingSince > Self.closeWait {
            acro_quic_close(conn, HTTP3.noError, "")
        }
        process()
    }

    /// Writes every packet due to `send`; a connection that is over ends up `.closed`.
    func flush(_ send: ([UInt8]) -> Void) {
        guard let conn else { return }
        var buffer = [UInt8](repeating: 0, count: 1500)
        for _ in 0..<512 {
            // Int(): the C `long` is 32-bit on Windows.
            let count = Int(buffer.withUnsafeMutableBufferPointer { acro_quic_write(conn, $0.baseAddress, $0.count) })
            if count > 0 {
                send(Array(buffer[0..<count]))
            } else {
                if count < 0 { finish(failure: String(cString: acro_quic_error(conn))) }
                return
            }
        }
    }

    func sendDatagram(_ payload: [UInt8]) {
        guard state == .open, let conn, let sessionStream else { return }
        let datagram = HTTP3.datagram(sessionStream: sessionStream, payload)
        _ = datagram.withUnsafeBufferPointer { acro_quic_send_datagram(conn, $0.baseAddress, $0.count) }
    }

    var maxDatagramPayload: Int {
        guard let conn else { return 0 }
        return max(Int(acro_quic_max_datagram(conn)) - 8, 0)
    }

    var droppedDatagrams: UInt64 { conn.map { acro_quic_dropped_datagrams($0) } ?? 0 }

    /// Ends the session with `code` and `reason` (the close capsule and the stream's FIN), then
    /// the connection after the peer closes or `closeWait`; before the session opened, the connection at once.
    func close(code: UInt32, reason: String) {
        guard let conn, state != .closed, state != .closing else { return }
        if closeCode == nil {
            closeCode = code
            closeReason = reason
        }
        if state == .open, let sessionStream {
            // Capsules travel in the CONNECT stream's DATA frames (RFC 9297 section 3.2).
            write(sessionStream, HTTP3.frame(HTTP3.data, HTTP3.closeSessionCapsule(code: code, reason: reason)), fin: true)
            state = .closing
            closingSince = wtSeconds()
        } else {
            acro_quic_close(conn, HTTP3.requestRejected, reason)
            state = .closing
            closingSince = wtSeconds() - Self.closeWait
        }
    }

    /// Closes the QUIC connection now (shutdown, failed handshakes).
    func abort(reason: String) {
        guard let conn, state != .closed else { return }
        if closeCode == nil { closeReason = reason }
        acro_quic_close(conn, HTTP3.noError, reason)
        state = .closing
    }

    private func finish(failure why: String?) {
        guard state != .closed else { return }
        if failure == nil, let why, !why.isEmpty { failure = why }
        state = .closed
    }

    private func write(_ stream: Int64, _ bytes: [UInt8], fin: Bool = false) {
        guard let conn else { return }
        _ = bytes.withUnsafeBufferPointer { acro_quic_stream_write(conn, stream, $0.baseAddress, $0.count, fin ? 1 : 0) }
    }

    private func process() {
        guard let conn else { return }
        var event = acro_quic_event()
        while acro_quic_poll(conn, &event) == 1 {
            let bytes = event.length > 0 ? Array(UnsafeBufferPointer(start: event.data, count: event.length)) : []
            switch Int(event.kind) {
            case ACRO_QUIC_EVENT_HANDSHAKE: handshakeDone()
            case ACRO_QUIC_EVENT_STREAM: streamData(event.stream_id, bytes, fin: event.fin != 0)
            case ACRO_QUIC_EVENT_DATAGRAM:
                if state == .open || state == .closing, let (stream, payload) = HTTP3.parseDatagram(bytes), stream == sessionStream {
                    inbound.append(payload)
                }
            case ACRO_QUIC_EVENT_STREAM_RESET:
                if event.stream_id == sessionStream { sessionEnded(code: nil, reason: "the session stream was reset") }
            case ACRO_QUIC_EVENT_CLOSED:
                if closeCode == nil, event.code != HTTP3.noError, event.code != 0 {
                    closeReason = String(decoding: bytes, as: UTF8.self)
                }
                finish(failure: closeCode == nil && sessionStream == nil ? "the connection closed (\(event.code))" : nil)
            default: break
            }
        }
    }

    private func handshakeDone() {
        guard !opened, let conn else { return }
        opened = true
        let control = acro_quic_open_stream(conn, 0)
        let encoder = acro_quic_open_stream(conn, 0)
        let decoder = acro_quic_open_stream(conn, 0)
        guard control >= 0, encoder >= 0, decoder >= 0 else {
            fail("the peer allows no unidirectional streams")
            return
        }
        write(control, QUICVarint.encode(HTTP3.controlStream) + HTTP3.settingsFrame(HTTP3.webTransportSettings))
        write(encoder, QUICVarint.encode(HTTP3.qpackEncoderStream))
        write(decoder, QUICVarint.encode(HTTP3.qpackDecoderStream))
    }

    private func fail(_ why: String) {
        failure = failure ?? why
        abort(reason: why)
    }

    private func streamData(_ stream: Int64, _ bytes: [UInt8], fin: Bool) {
        let unidirectional = stream & 0x2 != 0
        let fromPeer = (stream & 0x1 != 0) == (role == .server ? false : true)
        if unidirectional {
            guard fromPeer else { return }
            var entry = uniStreams[stream] ?? (nil, HTTP3.FrameReader())
            entry.reader.append(bytes)
            if entry.type == nil { entry.type = entry.reader.takeVarint() }
            if entry.type == HTTP3.controlStream {
                while let (type, payload) = entry.reader.next() {
                    if type == HTTP3.settings, peerSettings == nil {
                        peerSettings = HTTP3.parseSettings(payload) ?? [:]
                        settingsArrived()
                    }
                }
            } else {
                entry.reader = HTTP3.FrameReader() // QPACK streams (no dynamic table) and others: ignored
            }
            uniStreams[stream] = entry
            return
        }
        // Bidirectional: the CONNECT request (server) or its response (client), then capsules.
        var reader = requestStreams[stream] ?? HTTP3.FrameReader()
        reader.append(bytes)
        if stream == sessionStream && state != .connecting {
            while let (type, payload) = reader.next() {
                if type == HTTP3.data { capsules.append(payload) }
            }
            while let (type, value) = capsules.next() {
                if type == HTTP3.closeWebTransportSessionCapsule, let (code, reason) = HTTP3.parseCloseSession(value) {
                    sessionEnded(code: code, reason: reason)
                }
            }
            if fin { sessionEnded(code: nil, reason: "") }
            requestStreams[stream] = reader
            return
        }
        if role == .server, fromPeer, reader.buffer.first == UInt8(HTTP3.webTransportBidiStream) {
            requestStreams[stream] = nil // a WebTransport stream (unused): ignore it
            return
        }
        while let (type, payload) = reader.next() {
            guard type == HTTP3.headers else { continue }
            let fields = (try? QPACK.decode(payload)) ?? []
            if role == .server { request(stream, fields) } else { response(stream, fields) }
            break
        }
        if reader.failed { fail("malformed HTTP/3 frames") }
        requestStreams[stream] = reader
    }

    private func settingsArrived() {
        let settings = peerSettings ?? [:]
        guard settings[HTTP3.settingH3Datagram] == 1 else {
            fail("the peer doesn't support HTTP datagrams")
            return
        }
        if role == .client, let url, let conn, sessionStream == nil {
            guard settings[HTTP3.settingEnableConnectProtocol] == 1 else {
                fail("the server doesn't support extended CONNECT (no WebTransport)")
                return
            }
            let stream = acro_quic_open_stream(conn, 1)
            guard stream >= 0 else {
                fail("the server allows no streams")
                return
            }
            sessionStream = stream
            let headers = QPACK.encode([(":method", "CONNECT"), (":protocol", "webtransport"), (":scheme", "https"),
                                        (":authority", url.authority), (":path", url.path), ("sec-webtransport-http3-draft02", "1")])
            write(stream, HTTP3.frame(HTTP3.headers, headers))
        }
    }

    private func request(_ stream: Int64, _ fields: [(String, String)]) {
        func field(_ name: String) -> String? { fields.first { $0.0 == name }?.1 }
        var status = "200"
        if field(":method") != "CONNECT" || field(":protocol") != "webtransport" {
            status = "400"
        } else if sessionStream != nil || peerSettings == nil {
            status = "429" // one session per connection; SETTINGS must come first
        } else if let path, let requested = field(":path"), requested.split(separator: "?").first.map(String.init) != path {
            status = "404"
        }
        let headers = QPACK.encode([(":status", status), ("sec-webtransport-http3-draft", "draft02")])
        write(stream, HTTP3.frame(HTTP3.headers, headers), fin: status != "200")
        guard status == "200" else { return }
        sessionStream = stream
        state = .open
    }

    private func response(_ stream: Int64, _ fields: [(String, String)]) {
        guard stream == sessionStream else { return }
        let status = fields.first { $0.0 == ":status" }?.1 ?? "?"
        guard status == "200" else {
            closeCode = nil
            fail("the server refused the session (status \(status))")
            return
        }
        state = .open
    }

    private func sessionEnded(code: UInt32?, reason: String) {
        if closeCode == nil, let code {
            closeCode = code
            closeReason = reason
        }
        guard let conn, state != .closed else { return }
        if state == .open, let sessionStream {
            write(sessionStream, [], fin: true)
        }
        acro_quic_close(conn, HTTP3.noError, "")
        state = .closing
    }
}

// MARK: Server

/// Accepts WebTransport sessions on a UDP port: each session is a peer whose datagrams are
/// NetConnection packets. Needs a certificate (TLS 1.3); for local tests a self-signed ECDSA
/// one valid at most 14 days, which browsers accept by hash (`certificateHash`).
public final class WebTransportServerTransport: NetTransport {
    public let port: UInt16
    public let localAddress: NetAddress
    /// The SHA-256 of the certificate (for `serverCertificateHashes` / `#sha256=` URLs).
    public let certificateHash: [UInt8]
    /// Only sessions to this path are accepted (nil: any).
    public var path: String?
    /// More connections than this are refused.
    public var maxConnections = 1024
    /// Seconds a connection has to open its session.
    public var handshakeTimeout: Double = 10
    /// Seconds without packets before a connection is dropped (QUIC's own idle timeout is 30 s).
    public var idleTimeout: Double = 45

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var sessions = 0
        public var refused = 0
        public var closed = 0
        public var datagramsIn = 0
        public var datagramsOut = 0
        public var closedByServer = 0
        public var timedOut = 0
    }
    public private(set) var stats = Stats()
    /// The last few connection failures, for logs.
    public private(set) var recentFailures: [String] = []

    private let socket: NetSocket
    private let tls: OpaquePointer
    private var sessions: [PeerID: WebTransportSession] = [:]
    private var peers: [NetAddress: PeerID] = [:]
    private var nextPeer: UInt64 = 1
    private var buffer = [UInt8](repeating: 0, count: 65536)
    private let localSockaddr: [UInt8]

    /// Binds UDP `host:port` (`::`: dual-stack) with `certificate` (PEM chain + key). Throws
    /// `WebTransportError.unavailable` when ngtcp2 and a crypto helper can't be loaded.
    public init(host: String = "::", port: UInt16 = 0, certificate: NetTLSCertificate) throws {
        if let why = WebTransport.unavailableReason { throw WebTransportError.unavailable(why) }
        certificateHash = try WebTransport.certificateHash(pemPath: certificate.certificateChainPath)
        var error = [CChar](repeating: 0, count: 512)
        guard let tls = acro_quic_tls_server(certificate.certificateChainPath, certificate.privateKeyPath, &error, error.count) else {
            throw WebTransportError.certificate(cText(error))
        }
        var address = NetAddress(host: host, port: port)
        var socket: NetSocket?
        var lastError = "bad address \(host)"
        for candidate in host == "::" ? ["::", "0.0.0.0"] : [host] {
            guard let a = NetAddress(host: candidate, port: port) else { continue }
            do {
                let s = try NetSocket(family: a.family, kind: .datagram)
                try s.bind(a)
                socket = s
                address = a
                break
            } catch {
                lastError = "\(error)"
            }
        }
        guard let socket, let address else {
            acro_quic_tls_free(tls)
            throw WebTransportError.socket(lastError)
        }
        self.socket = socket
        self.tls = tls
        localAddress = socket.localAddress ?? address
        self.port = localAddress.port
        localSockaddr = (socket.native(localAddress) ?? localAddress).sockaddrBytes(NetSocket.layout)
    }

    deinit {
        sessions.removeAll()
        acro_quic_tls_free(tls)
        socket.close()
    }

    /// TLS 1.3 protects every session.
    public func isChannelSecure(_ peer: PeerID) -> Bool { true }

    /// Open connections (sessions, and connections still handshaking or closing).
    public var connectionCount: Int { sessions.count }
    /// Open sessions.
    public var sessionCount: Int { sessions.values.filter { $0.state == .open }.count }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard let session = sessions[peer], session.state == .open else { return }
        session.sendDatagram(bytes)
        stats.datagramsOut += 1
        flush(session)
    }

    public func receive() -> [NetDatagram] {
        var received: [NetDatagram] = []
        var skipped = 0
        while skipped < 1024 {
            let result = buffer.withUnsafeMutableBytes { socket.receiveDatagram(into: $0) }
            guard case .datagram(let count, let from) = result else {
                if case .skipped = result { skipped += 1; continue }
                break
            }
            buffer.withUnsafeBytes { packet(UnsafeRawBufferPointer(rebasing: $0[0..<count]), from: from) }
        }
        let now = wtSeconds()
        for (peer, session) in sessions {
            session.tick()
            if session.state == .connecting, now - session.created > handshakeTimeout {
                remember("\(session.address): no session within \(Int(handshakeTimeout)) s")
                stats.timedOut += 1
                session.abort(reason: "handshake timeout")
            } else if now - session.lastReceived > idleTimeout, session.state != .closed {
                stats.timedOut += 1
                session.abort(reason: "idle")
            }
            for payload in session.takeDatagrams() where payload.count <= NetLimits.maxDatagramSize {
                received.append(NetDatagram(from: peer, bytes: payload))
                stats.datagramsIn += 1
            }
            flush(session)
            if session.isOver { drop(peer, session) }
        }
        return received
    }

    /// Ends the session with a WebTransport close (the browser's `closed` promise gets `reason.code`
    /// and `reason.reason`), then the QUIC connection.
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard let session = sessions[peer] else { return }
        stats.closedByServer += 1
        session.close(code: UInt32(reason.code), reason: reason.reason)
        flush(session)
    }

    /// Closes every session (server shutdown); `drain` then waits for them to finish.
    public func closeAll(reason: NetCloseReason) {
        for (peer, _) in sessions { closePeer(peer, reason: reason) }
    }

    /// Keeps polling until every connection is closed or `timeout` passes.
    public func drain(timeout: Double) {
        let end = wtSeconds() + timeout
        while !sessions.isEmpty && wtSeconds() < end {
            _ = receive()
            NetSocket.pause(milliseconds: 5)
        }
        sessions.removeAll()
        peers.removeAll()
    }

    private func packet(_ bytes: UnsafeRawBufferPointer, from address: NetAddress) {
        if let peer = peers[address], let session = sessions[peer] {
            session.read(bytes)
            flush(session)
            return
        }
        guard let base = bytes.baseAddress?.assumingMemoryBound(to: UInt8.self), acro_quic_is_initial(base, bytes.count) == 1 else { return }
        guard sessions.count < maxConnections else {
            stats.refused += 1
            return
        }
        let remote = (socket.native(address) ?? address).sockaddrBytes(NetSocket.layout)
        var error = [CChar](repeating: 0, count: 256)
        let conn = localSockaddr.withUnsafeBytes { local in
            remote.withUnsafeBytes { remoteBytes in
                acro_quic_accept(tls, base, bytes.count, local.baseAddress, local.count, remoteBytes.baseAddress, remoteBytes.count, &error, error.count)
            }
        }
        guard let conn else {
            stats.refused += 1
            remember("\(address): \(cText(error))")
            return
        }
        let peer = PeerID(nextPeer)
        nextPeer += 1
        let session = WebTransportSession(conn: conn, role: .server, address: address, path: path)
        sessions[peer] = session
        peers[address] = peer
        stats.accepted += 1
        flush(session)
    }

    private func flush(_ session: WebTransportSession) {
        if !session.counted, session.state == .open {
            session.counted = true
            stats.sessions += 1
        }
        session.flush { bytes in
            bytes.withUnsafeBytes { _ = socket.send($0, to: session.address) }
        }
    }

    private func drop(_ peer: PeerID, _ session: WebTransportSession) {
        if let failure = session.failure { remember("\(session.address): \(failure)") }
        sessions[peer] = nil
        if peers[session.address] == peer { peers[session.address] = nil }
        stats.closed += 1
    }

    private func remember(_ failure: String) {
        recentFailures.append(failure)
        if recentFailures.count > 16 { recentFailures.removeFirst() }
    }
}

// MARK: Native client

/// A WebTransport session to a server as a NetTransport (native: tests, tools, desktop clients).
/// Browsers use their own (`WebTransportClientTransport` in WebAssembly builds).
public final class WebTransportClientTransport: NetTransport {
    public enum State: Equatable, Sendable {
        case connecting
        case open
        case closed(String)
    }

    /// The server's peer id (pass it to `NetClient`).
    public let server = PeerID(1)
    public let url: WebTransportURL
    /// Seconds to wait for the session to open.
    public var connectTimeout: Double = 10
    /// The code and reason of the session's close, once closed (the server's, or this side's).
    public var closeCode: Int? { session.closeCode.map(Int.init) }
    public var closeReason: String { session.closeReason }

    private let socket: NetSocket
    private let tls: OpaquePointer
    private let session: WebTransportSession
    private var queued: [[UInt8]] = []
    private var buffer = [UInt8](repeating: 0, count: 65536)

    /// Connects to `url` (`https://host:port/path`). `verifyCertificate`: check the server's
    /// certificate against the system's roots (off for self-signed test certificates; the
    /// native client doesn't check `#sha256=` hashes).
    public init(url text: String, verifyCertificate: Bool = true) throws {
        guard let url = WebTransportURL(text) else { throw WebTransportError.url(text) }
        if let why = WebTransport.unavailableReason { throw WebTransportError.unavailable(why) }
        self.url = url
        let candidates = (try? NetAddress.resolve(host: url.host, port: url.port)) ?? []
        guard let remote = candidates.first else { throw WebTransportError.socket("can't resolve \(url.host)") }
        let socket = try { () throws -> NetSocket in
            do {
                let s = try NetSocket(family: remote.family, kind: .datagram)
                try s.bind(NetAddress.any(remote.family))
                return s
            } catch { throw WebTransportError.socket("\(error)") }
        }()
        var error = [CChar](repeating: 0, count: 512)
        guard let tls = acro_quic_tls_client(verifyCertificate ? 1 : 0, &error, error.count) else {
            throw WebTransportError.unavailable(cText(error))
        }
        let local = (socket.localAddress ?? NetAddress.any(remote.family)).sockaddrBytes(NetSocket.layout)
        let remoteBytes = remote.sockaddrBytes(NetSocket.layout)
        let conn = local.withUnsafeBytes { l in
            remoteBytes.withUnsafeBytes { r in
                acro_quic_connect(tls, url.host, l.baseAddress, l.count, r.baseAddress, r.count, &error, error.count)
            }
        }
        guard let conn else {
            acro_quic_tls_free(tls)
            throw WebTransportError.unavailable(cText(error))
        }
        self.socket = socket
        self.tls = tls
        session = WebTransportSession(conn: conn, role: .client, address: remote, url: url)
        flush()
    }

    deinit {
        socket.close()
        acro_quic_tls_free(tls)
    }

    /// TLS 1.3 (see `NetTransport.isChannelSecure`). With `verifyCertificate: false` it doesn't
    /// protect against a man in the middle.
    public func isChannelSecure(_ peer: PeerID) -> Bool { true }

    public var state: State {
        switch session.state {
        case .connecting: .connecting
        case .open: .open
        case .closing, .closed:
            .closed(session.failure ?? (session.closeCode.map { "closed (\($0)\(session.closeReason.isEmpty ? "" : " \(session.closeReason)"))" } ?? "closed"))
        }
    }

    /// Datagrams this connection couldn't send (bigger than the path allows, congestion backlog).
    public var droppedDatagrams: UInt64 { session.droppedDatagrams }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard peer == server else { return }
        switch session.state {
        case .open:
            session.sendDatagram(bytes)
            flush()
        case .connecting:
            queued.append(bytes)
            if queued.count > 64 { queued.removeFirst(queued.count - 64) }
        case .closing, .closed: break
        }
    }

    public func receive() -> [NetDatagram] {
        while true {
            let result = buffer.withUnsafeMutableBytes { socket.receiveDatagram(into: $0) }
            guard case .datagram(let count, _) = result else {
                if case .skipped = result { continue }
                break
            }
            buffer.withUnsafeBytes { session.read(UnsafeRawBufferPointer(rebasing: $0[0..<count])) }
        }
        session.tick()
        if session.state == .connecting, wtSeconds() - session.created > connectTimeout {
            session.abort(reason: "no session within \(Int(connectTimeout)) s")
        }
        if session.state == .open, !queued.isEmpty {
            for bytes in queued { session.sendDatagram(bytes) }
            queued = []
        }
        flush()
        return session.takeDatagrams().filter { $0.count <= NetLimits.maxDatagramSize }.map { NetDatagram(from: server, bytes: $0) }
    }

    /// Ends the session with `reason` (NetClient calls this when it disconnects or gives up).
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard peer == server else { return }
        session.close(code: UInt32(reason.code), reason: reason.reason)
        flush()
    }

    public func close() { closePeer(server, reason: .normal) }

    private func flush() {
        session.flush { bytes in
            bytes.withUnsafeBytes { _ = socket.send($0, to: session.address) }
        }
    }
}
#endif
