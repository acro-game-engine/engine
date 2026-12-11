// Networking: the browser's WebTransport as a NetTransport, for WebAssembly builds: unreliable
// datagrams over HTTP/3 (no head-of-line blocking, unlike WebSocket). Same shape as
// WebSocketClientTransport+Web.swift: `init(url:)`, `server`, `state`, `closeCode`; datagrams
// arrive through the reader's promises (the browser's event loop runs between frames) and wait in
// a queue that `receive` drains.
//
// `https://host:port/path`, optionally `#sha256=<hex>` (a self-signed certificate the browser
// accepts by hash: ECDSA, valid at most 14 days; `serverCertificateHashes`). Where the browser has
// no WebTransport (Safari) `init` throws `.unsupported`; with a `fallback` WebSocket URL the
// transport instead runs over that WebSocket, and it also switches to it when the session fails
// to open (UDP blocked between the browser and the server). The fallback should be wss:// for a
// secure server (both are TLS channels: `isChannelSecure`).

#if os(WASI) && canImport(JavaScriptKit)
import JavaScriptKit

public final class WebTransportClientTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case url(String)
        case unsupported
    }

    public enum State: Equatable, Sendable {
        case connecting
        case open
        case closed(String)
    }

    /// The server's peer id (pass it to `NetClient`).
    public let server = PeerID(1)
    public let url: WebTransportURL
    public let fallbackURL: String?
    /// TLS 1.3 (or the wss:// fallback).
    public func isChannelSecure(_ peer: PeerID) -> Bool { true }
    /// Close the session (4000, "timed out") when nothing arrived for this long once open; nil: never.
    public var idleTimeout: Double? = 45
    /// The code and reason of the session's close, once closed (the server's, or this side's).
    public private(set) var closeCode: Int?
    public private(set) var closeReason = ""
    /// The WebSocket this transport fell back to, if it did.
    public private(set) var fallback: WebSocketClientTransport?

    private var transportState: State = .connecting
    public var state: State {
        if let fallback {
            switch fallback.state {
            case .connecting: return .connecting
            case .open: return .open
            case .closed(let why): return .closed(why)
            }
        }
        return transportState
    }

    private let transport: JSObject
    private var writer: JSObject?
    private var reader: JSObject?
    private var queued: [[UInt8]] = []
    private var inbox: [NetDatagram] = []
    private var handlers: [JSClosure] = []
    private var readHandler: JSClosure?
    /// Swallows rejected write / read promises (a closing session), like a lost datagram.
    private let ignore = JSClosure { _ in .undefined }
    private var lastReceived = 0.0

    private static func now() -> Double { (JSObject.global.performance.now().number ?? 0) / 1000 }

    /// Whether this browser has WebTransport.
    public static var isSupported: Bool { JSObject.global.WebTransport.function != nil }

    /// Opens a session to `url`. Throws `.unsupported` where the browser has no WebTransport and
    /// there is no `fallback`; with one, runs over that WebSocket instead.
    public init(url text: String, fallback: String? = nil, verifyCertificate: Bool = true) throws {
        guard let url = WebTransportURL(text) else { throw Failure.url(text) }
        self.url = url
        fallbackURL = fallback
        guard let constructor = JSObject.global.WebTransport.function else {
            guard let fallback else { throw Failure.unsupported }
            transport = JSObject()
            self.fallback = try WebSocketClientTransport(url: fallback)
            Self.log("WebTransport unavailable in this browser; using \(fallback)")
            return
        }
        let options = JSObject()
        if let hash = url.certificateHash {
            let entry = JSObject()
            entry.algorithm = "sha-256"
            entry.value = JSTypedArray<UInt8>(hash).jsValue
            let list = JSObject.global.Array.function!.new()
            _ = list.push!(entry)
            options.serverCertificateHashes = list.jsValue
        }
        transport = constructor.new(url.url, options)
        let onReady = JSClosure { [weak self] _ in
            self?.opened()
            return .undefined
        }
        let onReadyFailed = JSClosure { [weak self] arguments in
            self?.failed(before: true, String(describing: arguments.first?.object?.message.string ?? "the session failed"))
            return .undefined
        }
        let onClosed = JSClosure { [weak self] arguments in
            let info = arguments.first?.object
            let code = info?.closeCode.number.map { Int($0) } ?? 0
            let reason = info?.reason.string ?? ""
            if self?.closeCode == nil {
                self?.closeCode = code
                self?.closeReason = reason
            }
            self?.closed("closed (\(code)\(reason.isEmpty ? "" : ": \(reason)"))")
            return .undefined
        }
        let onClosedFailed = JSClosure { [weak self] arguments in
            self?.failed(before: false, String(describing: arguments.first?.object?.message.string ?? "the connection failed"))
            return .undefined
        }
        handlers = [onReady, onReadyFailed, onClosed, onClosedFailed]
        _ = transport.ready.object!.then!(onReady, onReadyFailed)
        _ = transport.closed.object!.then!(onClosed, onClosedFailed)
    }

    deinit {
        if fallback == nil, transportState == .open { _ = transport.close?() }
    }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard peer == server else { return }
        if let fallback { return fallback.send(bytes, to: fallback.server) }
        switch transportState {
        case .open: transmit(bytes)
        case .connecting:
            queued.append(bytes)
            if queued.count > 64 { queued.removeFirst(queued.count - 64) }
        case .closed: break
        }
    }

    public func receive() -> [NetDatagram] {
        if let fallback { return fallback.receive().map { NetDatagram(from: server, bytes: $0.bytes) } }
        if transportState == .open, let idleTimeout, Self.now() - lastReceived > idleTimeout {
            closePeer(server, reason: .timedOut)
            closed("timed out: the server sent nothing for \(Int(idleTimeout)) s")
        }
        defer { inbox.removeAll() }
        return inbox
    }

    public func close() { closePeer(server, reason: .normal) }

    /// Closes the session with `reason` (its code goes to the server as the session's error code).
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard peer == server else { return }
        if let fallback { return fallback.closePeer(fallback.server, reason: reason) }
        if closeCode == nil {
            closeCode = Int(reason.code)
            closeReason = reason.reason
        }
        if case .closed = transportState { return }
        let info = JSObject()
        info.closeCode = .number(Double(reason.code))
        var text = reason.reason
        while text.utf8.count > 1024 { text.removeLast() }
        info.reason = .string(text)
        _ = transport.close!(info)
        closed("closed (\(reason))")
    }

    private func opened() {
        guard transportState == .connecting else { return }
        transportState = .open
        lastReceived = Self.now()
        writer = transport.datagrams.writable.object?.getWriter!().object
        reader = transport.datagrams.readable.object?.getReader!().object
        readHandler = JSClosure { [weak self] arguments in
            guard let self, let result = arguments.first?.object else { return .undefined }
            if result.done.boolean == true { return .undefined }
            if let value = result.value.object {
                let bytes = JSTypedArray<UInt8>(unsafelyWrapping: value).withUnsafeBytes { Array($0) }
                self.lastReceived = Self.now()
                if bytes.count <= NetLimits.maxDatagramSize { self.inbox.append(NetDatagram(from: self.server, bytes: bytes)) }
            }
            self.readNext()
            return .undefined
        }
        readNext()
        for bytes in queued { transmit(bytes) }
        queued = []
        Self.log("WebTransport session open: \(url.url)")
    }

    private func readNext() {
        guard transportState == .open, let reader, let readHandler else { return }
        _ = reader.read!().object?.then!(readHandler, ignore)
    }

    private func failed(before: Bool, _ why: String) {
        if before, transportState == .connecting, let fallbackURL, let socket = try? WebSocketClientTransport(url: fallbackURL) {
            Self.log("WebTransport failed (\(why)); falling back to \(fallbackURL)")
            fallback = socket
            for bytes in queued { socket.send(bytes, to: socket.server) }
            queued = []
            return
        }
        closed(why)
    }

    private func closed(_ why: String) {
        if case .closed = transportState { return }
        transportState = .closed(why)
        _ = reader?.cancel?()
    }

    private func transmit(_ bytes: [UInt8]) {
        guard let writer else { return }
        // write() returns a promise; a rejection (session closing) is ignored like a lost datagram.
        _ = writer.write!(JSTypedArray<UInt8>(bytes).jsValue).object?.catch!(ignore)
    }

    private static func log(_ line: String) {
        _ = JSObject.global.console.log("[acro] \(line)")
    }
}
#endif
