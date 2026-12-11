// Networking (ACRO_NEEDS item 4): one NetTransport made of several, so a single NetServer takes
// clients from all of them into the same world: UDP for native clients and WebSocket for
// browsers, IPv4 and IPv6.
//
// ```swift
// let udp = try UDPTransport.dualStack(port: 7777)
// let web = try WebSocketServerTransport(host: "::", port: 7778)   // + certificate: for wss://
// let server = NetServer(world: world, transport: MultiTransport([udp, web]), security: .connectTokens(validator))
// ```

/// Several transports as one: each inner peer gets a peer id of its own here (the inner id and
/// the transport's index packed together), and `send` routes back to the transport it came from.
public final class MultiTransport: NetTransport {
    public let transports: [any NetTransport]

    /// Up to 256 transports.
    public init(_ transports: [any NetTransport]) {
        precondition(!transports.isEmpty && transports.count <= 256, "1-256 transports")
        self.transports = transports
    }

    /// The combined id of `peer` of `transports[index]`.
    public func peer(_ peer: PeerID, on index: Int) -> PeerID {
        PeerID(peer.value << 8 | UInt64(index))
    }

    /// The transport index and its own id for a combined id.
    public func split(_ peer: PeerID) -> (index: Int, peer: PeerID)? {
        let index = Int(peer.value & 0xFF)
        guard index < transports.count else { return nil }
        return (index, PeerID(peer.value >> 8))
    }

    /// The transport a combined id belongs to.
    public func transport(of peer: PeerID) -> (any NetTransport)? {
        split(peer).map { transports[$0.index] }
    }

    public func send(_ bytes: [UInt8], to peer: PeerID) {
        guard let (index, inner) = split(peer) else { return }
        transports[index].send(bytes, to: inner)
    }

    public func isChannelSecure(_ peer: PeerID) -> Bool {
        guard let (index, inner) = split(peer) else { return false }
        return transports[index].isChannelSecure(inner)
    }

    public func closePeer(_ peer: PeerID, reason: NetCloseReason) {
        guard let (index, inner) = split(peer) else { return }
        transports[index].closePeer(inner, reason: reason)
    }

    public func receive() -> [NetDatagram] {
        var received: [NetDatagram] = []
        for (index, transport) in transports.enumerated() {
            for datagram in transport.receive() {
                received.append(NetDatagram(from: peer(datagram.from, on: index), bytes: datagram.bytes))
            }
        }
        return received
    }
}
