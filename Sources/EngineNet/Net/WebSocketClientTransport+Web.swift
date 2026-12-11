// Networking (ACRO_NEEDS item 4): the browser's WebSocket as a NetTransport, for WebAssembly
// builds (browsers can't send UDP). Same API as the native WebSocketClientTransport
// (WebSocketTransport.swift): `init(url:)`, `server`, `state`. Messages arrive through the
// socket's `onmessage` (the browser's event loop runs between frames) and wait in a queue that
// `receive` drains, so the transport is polled like every other one.
//
// Keep-alive: the browser answers the server's pings itself (JavaScript never sees them) and
// can't send any, so the idle check here is on data: a connection that brought nothing for
// `idleTimeout` seconds is closed (code 4000). A NetServer sends at least a keep-alive packet
// every 0.1 s, so silence means the server or the path is gone.

#if os(WASI) && canImport(JavaScriptKit)
import JavaScriptKit

public final class WebSocketClientTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case url(String)
        case unsupported
        case socket(String)
    }

    public enum State: Equatable, Sendable {
        case connecting
        case open
        case closed(String)
    }

    /// The server's peer id (pass it to `NetClient`).
    public let server = PeerID(1)
    public let url: WebSocketURL
    /// wss:// is TLS (see `NetTransport.isChannelSecure`).
    public func isChannelSecure(_ peer: PeerID) -> Bool { url.secure }
    public private(set) var state: State = .connecting
    /// Close the connection (code 4000, "timed out") when nothing arrived for this long once
    /// open; nil: never. (The browser has its own connect timeout.)
    public var idleTimeout: Double? = 45
    /// Accepted for the native transport's API; browsers can't send pings (they answer the server's).
    public var pingInterval: Double? = nil
    /// The code and reason of the close, once closed (the server's, or this side's).
    public private(set) var closeCode: Int?
    public private(set) var closeReason = ""

    private let socket: JSObject
    private var queued: [[UInt8]] = []
    private var inbox: [NetDatagram] = []
    private var handlers: [JSClosure] = []
    /// `performance.now()` seconds when data last arrived (or the socket opened).
    private var lastReceived = 0.0

    private static func now() -> Double { (JSObject.global.performance.now().number ?? 0) / 1000 }

    /// Opens `url` (`ws://` or `wss://`; a page served over https can only open wss://).
    /// `verifyCertificate` is ignored: the browser decides.
    public init(url text: String, verifyCertificate: Bool = true) throws {
        guard let url = WebSocketURL(text) else { throw Failure.url(text) }
        self.url = url
        guard let constructor = JSObject.global.WebSocket.function else { throw Failure.unsupported }
        socket = constructor.new(url.description, WebSocketProtocol.subprotocol)
        socket.binaryType = "arraybuffer"
        let onOpen = JSClosure { [weak self] _ in
            self?.opened()
            return .undefined
        }
        let onMessage = JSClosure { [weak self] arguments in
            guard let self, let data = arguments.first?.object?.data.object,
                  data.byteLength.number != nil else { return .undefined }
            let array = JSTypedArray<UInt8>(unsafelyWrapping: JSObject.global.Uint8Array.function!.new(data))
            let bytes = array.withUnsafeBytes { Array($0) }
            self.lastReceived = Self.now()
            if bytes.count <= NetLimits.maxDatagramSize { self.inbox.append(NetDatagram(from: self.server, bytes: bytes)) }
            return .undefined
        }
        let onClose = JSClosure { [weak self] arguments in
            let event = arguments.first?.object
            let code = event?.code.number.map { Int($0) } ?? 0
            let reason = event?.reason.string ?? ""
            if self?.closeCode == nil {
                self?.closeCode = code
                self?.closeReason = reason
            }
            self?.closed("closed (\(code)\(reason.isEmpty ? "" : ": \(reason)"))")
            return .undefined
        }
        let onError = JSClosure { [weak self] _ in
            self?.closed("the connection failed")
            return .undefined
        }
        handlers = [onOpen, onMessage, onClose, onError]
        socket.onopen = .object(onOpen)
        socket.onmessage = .object(onMessage)
        socket.onclose = .object(onClose)
        socket.onerror = .object(onError)
    }

    deinit {
        socket.onopen = .null
        socket.onmessage = .null
        socket.onclose = .null
        socket.onerror = .null
        _ = socket.close!()
    }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard peer == server else { return }
        switch state {
        case .open: transmit(bytes)
        case .connecting:
            queued.append(bytes)
            if queued.count > 64 { queued.removeFirst(queued.count - 64) }
        case .closed: break
        }
    }

    public func receive() -> [NetDatagram] {
        if state == .open, let idleTimeout, Self.now() - lastReceived > idleTimeout {
            closePeer(server, reason: .timedOut)
            closed("timed out: the server sent nothing for \(Int(idleTimeout)) s")
        }
        defer { inbox.removeAll() }
        return inbox
    }

    public func close() {
        closePeer(server, reason: .normal)
    }

    /// Closes the socket with `reason` (NetClient calls this when it disconnects or gives up).
    /// Browsers only send 1000 and 3000-4999, so other codes go out as 1000.
    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard peer == server else { return }
        let code = reason.code == 1000 || (3000...4999).contains(reason.code) ? Int(reason.code) : 1000
        var text = reason.reason
        while text.utf8.count > 123 { text.removeLast() }
        if closeCode == nil {
            closeCode = code
            closeReason = text
        }
        _ = socket.close!(code, text)
        closed("closed (\(reason))")
    }

    private func opened() {
        guard state == .connecting else { return }
        state = .open
        lastReceived = Self.now()
        for bytes in queued { transmit(bytes) }
        queued = []
    }

    private func closed(_ why: String) {
        if case .closed = state { return }
        state = .closed(why)
    }

    private func transmit(_ bytes: [UInt8]) {
        _ = socket.send!(JSTypedArray<UInt8>(bytes).jsValue)
    }
}
#endif
