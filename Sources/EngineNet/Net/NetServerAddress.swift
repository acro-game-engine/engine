// Networking: where a client connects, as one string (`GameRunner --connect`, the exported
// player's `--connect`, the web player's `?server=`): `host:port` or `udp://host:port` for UDP,
// `ws://host:port/path` or `wss://...` for WebSocket, `https://host:port/path` for WebTransport
// (optionally `#sha256=<hex>`, a self-signed certificate's hash, and `,wss://...`, a WebSocket to
// fall back to where WebTransport isn't available: Safari, or no ngtcp2 natively).
// `clientTransport` opens the transport for it: UDP natively; WebSocket natively (TCP / TLS) and
// in browsers; WebTransport in browsers (theirs) and natively (ngtcp2, when installed).

/// A server's address for a client: UDP, WebSocket or WebTransport.
public enum NetServerAddress: Equatable, Sendable, CustomStringConvertible {
    case udp(host: String, port: UInt16)
    case webSocket(WebSocketURL)
    /// WebTransport (HTTP/3 datagrams), with a WebSocket URL to use where it is unavailable.
    case webTransport(WebTransportURL, fallback: WebSocketURL?)

    public enum Failure: Error, Equatable, CustomStringConvertible {
        case unparsable(String)
        case unsupported(String)

        public var description: String {
            switch self {
            case .unparsable(let text):
                "'\(text)' isn't a server address: use host:port (UDP), ws:// or wss://host:port (WebSocket), https://host:port (WebTransport)"
            case .unsupported(let why): why
            }
        }
    }

    /// `ws://` / `wss://` URLs, `udp://host:port`, or `host:port` (IPv6 in brackets: `[::1]:7777`);
    /// `https://host:port/path[#sha256=hex][,wss://fallback]` for WebTransport.
    public init?(_ text: String) {
        if text.hasPrefix("https://") {
            let parts = text.split(separator: ",", maxSplits: 1).map(String.init)
            guard let url = WebTransportURL(parts[0]) else { return nil }
            var fallback: WebSocketURL?
            if parts.count == 2 {
                guard let socket = WebSocketURL(parts[1]) else { return nil }
                fallback = socket
            }
            self = .webTransport(url, fallback: fallback)
            return
        }
        if text.hasPrefix("ws://") || text.hasPrefix("wss://") {
            guard let url = WebSocketURL(text) else { return nil }
            self = .webSocket(url)
            return
        }
        var rest = Substring(text)
        if rest.hasPrefix("udp://") { rest = rest.dropFirst(6) }
        while rest.hasSuffix("/") { rest = rest.dropLast() }
        guard let colon = rest.lastIndex(of: ":"), let port = UInt16(rest[rest.index(after: colon)...]) else { return nil }
        var host = rest[..<colon]
        if host.hasPrefix("[") && host.hasSuffix("]") {
            host = host.dropFirst().dropLast()
        } else if host.contains(":") {
            return nil // a bare IPv6 address needs brackets to tell the port apart
        }
        guard !host.isEmpty else { return nil }
        self = .udp(host: String(host), port: port)
    }

    public var isWebSocket: Bool {
        if case .webSocket = self { return true }
        return false
    }

    public var isWebTransport: Bool {
        if case .webTransport = self { return true }
        return false
    }

    public var description: String {
        switch self {
        case .udp(let host, let port): host.contains(":") ? "[\(host)]:\(port)" : "\(host):\(port)"
        case .webSocket(let url): url.description
        case .webTransport(let url, let fallback): url.description + (fallback.map { ",\($0)" } ?? "")
        }
    }

    /// Opens a client transport to this server and returns it with the server's peer id (for
    /// `NetClient`). `verifyCertificate`: check a wss:// or https:// server's certificate (native
    /// only; turn off for self-signed test certificates; browsers always check, or accept a
    /// WebTransport `#sha256=` hash). WebTransport falls back to the address's WebSocket URL
    /// where it can't start (browsers without it; natively without ngtcp2); a browser also
    /// falls back when the session fails to open (UDP blocked on the way).
    public func clientTransport(verifyCertificate: Bool = true) throws -> (transport: any NetTransport, server: PeerID) {
        switch self {
        case .webTransport(let url, let fallback):
            #if os(WASI) && canImport(JavaScriptKit)
            do {
                let transport = try WebTransportClientTransport(url: url.description, fallback: fallback?.description)
                return (transport, transport.server)
            } catch {
                guard let fallback else { throw error }
                return try NetServerAddress.webSocket(fallback).clientTransport(verifyCertificate: verifyCertificate)
            }
            #elseif canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
            do {
                let transport = try WebTransportClientTransport(url: url.description, verifyCertificate: verifyCertificate)
                return (transport, transport.server)
            } catch {
                guard let fallback else { throw error }
                return try NetServerAddress.webSocket(fallback).clientTransport(verifyCertificate: verifyCertificate)
            }
            #else
            throw Failure.unsupported("WebTransport isn't available on this platform")
            #endif
        case .webSocket(let url):
            #if (os(WASI) && canImport(JavaScriptKit)) || canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
            let transport = try WebSocketClientTransport(url: url.description, verifyCertificate: verifyCertificate)
            return (transport, transport.server)
            #else
            throw Failure.unsupported("WebSocket isn't available on this platform")
            #endif
        case .udp(let host, let port):
            #if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
            let transport = try UDPTransport.dualStack()
            return (transport, try transport.peer(host: host, port: port))
            #else
            throw Failure.unsupported("a browser can't send UDP: connect with ws://\(description) or wss:// (the server's --ws-port)")
            #endif
        }
    }
}
