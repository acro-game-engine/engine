// Networking: a non-blocking UDP socket (macOS, Linux and Windows, IPv4 and IPv6) behind
// `NetTransport`. Bind `::` for a dual-stack socket that talks to IPv4 and IPv6 peers alike
// (`UDPTransport.dualStack`), `0.0.0.0` / `127.0.0.1` for IPv4 only, `::1` for IPv6 loopback.
// No encryption: see docs/Networking.md, "Transport". The socket calls are in NetSocket.swift.

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
public final class UDPTransport: NetTransport {
    public enum Failure: Error, Equatable {
        case socket(Int32)
        case bind(Int32)
        case address(String)
    }

    private let socket: NetSocket
    /// The port bound (useful after binding port 0).
    public let port: UInt16
    /// The address bound (its port is `port`).
    public let localAddress: NetAddress
    private var peers: [NetAddress: PeerID] = [:]
    private var addresses: [PeerID: NetAddress] = [:]
    private var nextPeer: UInt64 = 1
    private var buffer = [UInt8](repeating: 0, count: 65536)

    /// Binds `host:port` (port 0: any free port). `host` is a numeric address: `127.0.0.1`,
    /// `0.0.0.0`, `::1`, `::` (dual-stack: IPv6 and IPv4 peers). Servers bind a known port;
    /// clients bind 0.
    public init(host: String = "127.0.0.1", port: UInt16 = 0) throws {
        guard let address = NetAddress(host: host, port: port) else { throw Failure.address(host) }
        let socket: NetSocket
        do { socket = try NetSocket(family: address.family, kind: .datagram) } catch let error as NetSocketError {
            throw Failure.socket(error.code)
        }
        do { try socket.bind(address) } catch let error as NetSocketError { throw Failure.bind(error.code) }
        self.socket = socket
        localAddress = socket.localAddress ?? address
        self.port = localAddress.port
    }

    /// A dual-stack socket on every interface (`::`), or IPv4 only (`0.0.0.0`) where the
    /// system has no IPv6.
    public static func dualStack(port: UInt16 = 0) throws -> UDPTransport {
        do { return try UDPTransport(host: "::", port: port) } catch {
            return try UDPTransport(host: "0.0.0.0", port: port)
        }
    }

    /// Whether this socket can reach IPv6 peers (bound to an IPv6 address).
    public var isIPv6: Bool { socket.family == .ipv6 }

    /// The peer for `host:port`, registering it if new: a client's handle to its server. `host`
    /// is a numeric address or a name (resolved, preferring the system's first answer this
    /// socket can reach).
    public func peer(host: String, port: UInt16) throws -> PeerID {
        let candidates = (try? NetAddress.resolve(host: host, port: port)) ?? []
        guard let address = candidates.first(where: { socket.native($0) != nil }) else { throw Failure.address(host) }
        return peer(address)
    }

    /// The peer for `address`, registering it if new.
    public func peer(_ address: NetAddress) -> PeerID {
        let key = address.unmapped
        if let id = peers[key] { return id }
        let id = PeerID(nextPeer)
        nextPeer += 1
        peers[key] = id
        addresses[id] = key
        return id
    }

    /// The address of a peer this transport knows.
    public func address(of peer: PeerID) -> NetAddress? { addresses[peer] }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard let address = addresses[peer] else { return }
        bytes.withUnsafeBytes { _ = socket.send($0, to: address) }
    }

    public func receive() -> [NetDatagram] {
        var received: [NetDatagram] = []
        var skipped = 0
        while skipped < 1024 {
            let result = buffer.withUnsafeMutableBytes { socket.receiveDatagram(into: $0) }
            switch result {
            case .datagram(let count, let from):
                received.append(NetDatagram(from: peer(from), bytes: Array(buffer[0..<count])))
            case .skipped:
                skipped += 1
            case .empty:
                return received // nothing left (or an error: try again next poll)
            }
        }
        return received
    }
}
#endif
