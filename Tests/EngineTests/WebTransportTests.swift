// WebTransport (docs/Networking.md "WebTransport"): the HTTP/3 / QPACK / capsule codecs, URLs and
// server addresses everywhere; live sessions (the native client against the server, a NetServer
// taking UDP and WebTransport clients with connect tokens, close codes, datagram loss) where
// ngtcp2 with its OpenSSL helper and the openssl command are installed (skipped otherwise).
import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

@MainActor @Suite struct WebTransportTests {
    // MARK: Codecs

    @Test func varints() {
        for value: UInt64 in [0, 1, 63, 64, 16383, 16384, (1 << 30) - 1, 1 << 30, QUICVarint.max] {
            var offset = 0
            let bytes = QUICVarint.encode(value)
            #expect(QUICVarint.read(bytes, at: &offset) == value && offset == bytes.count)
        }
        // RFC 9000 appendix A.1 examples.
        #expect(QUICVarint.encode(151_288_809_941_952_652) == [0xC2, 0x19, 0x7C, 0x5E, 0xFF, 0x14, 0xE8, 0x8C])
        #expect(QUICVarint.encode(494_878_333) == [0x9D, 0x7F, 0x3E, 0x7D])
        #expect(QUICVarint.encode(15293) == [0x7B, 0xBD])
        var offset = 0
        #expect(QUICVarint.read([0x7B], at: &offset) == nil)
    }

    @Test func huffmanAndQPACK() throws {
        // RFC 7541 C.4.1: "www.example.com".
        let www: [UInt8] = [0xF1, 0xE3, 0xC2, 0xE5, 0xF2, 0x3A, 0x6B, 0xA0, 0xAB, 0x90, 0xF4, 0xFF]
        #expect(try QPACK.huffmanDecode(www) == Array("www.example.com".utf8))
        #expect(QPACK.huffmanEncode(Array("www.example.com".utf8)) == www)
        for text in ["webtransport", "/zone?x=1", "", "no-cache", "custom-key\u{1}\u{FF}"] {
            #expect(try QPACK.huffmanDecode(QPACK.huffmanEncode(Array(text.utf8))) == Array(text.utf8))
        }
        #expect(throws: QPACKError.self) { try QPACK.huffmanDecode([0x00]) } // padding not all ones
        #expect(QPACK.staticTable.count == 99 && QPACK.staticTable[15] == (":method", "CONNECT") && QPACK.staticTable[25] == (":status", "200"))
        let fields = [(":method", "CONNECT"), (":protocol", "webtransport"), (":scheme", "https"), (":authority", "localhost:7779"),
                      (":path", "/"), ("origin", "http://127.0.0.1:8000")]
        let block = QPACK.encode(fields)
        #expect(block[2] == 0xC0 | 15) // indexed CONNECT
        #expect(try QPACK.decode(block).map { "\($0.0)=\($0.1)" } == fields.map { "\($0.0)=\($0.1)" })
        // A Chromium-style block: Huffman values with static name references, a Huffman literal name.
        var chrome: [UInt8] = [0, 0, 0xC0 | 15, 0xC0 | 23]
        let authority = QPACK.huffmanEncode(Array("127.0.0.1:7779".utf8))
        chrome += [0x50 | 0, 0x80 | UInt8(authority.count)] + authority
        let name = QPACK.huffmanEncode(Array(":protocol".utf8)), value = QPACK.huffmanEncode(Array("webtransport".utf8))
        QPACK.appendInteger(UInt64(name.count), prefixBits: 3, firstByte: 0x28, to: &chrome) // 001 N=0 H=1, a multi-byte length
        chrome += name
        QPACK.appendInteger(UInt64(value.count), prefixBits: 7, firstByte: 0x80, to: &chrome)
        chrome += value
        let decoded = try QPACK.decode(chrome)
        #expect(decoded.map { "\($0.0)=\($0.1)" } == [":method=CONNECT", ":scheme=https", ":authority=127.0.0.1:7779", ":protocol=webtransport"])
        #expect(throws: QPACKError.dynamicTable) { try QPACK.decode([1, 0]) }
        #expect(throws: QPACKError.dynamicTable) { try QPACK.decode([0, 0, 0x80]) }
        #expect(throws: QPACKError.self) { try QPACK.decode([0, 0, 0xFF, 0x7F]) }
    }

    @Test func framesCapsulesDatagrams() {
        let settings = HTTP3.settingsFrame(HTTP3.webTransportSettings)
        var reader = HTTP3.FrameReader()
        reader.append(Array(settings.prefix(3)))
        #expect(reader.next() == nil)
        reader.append(Array(settings.dropFirst(3)) + HTTP3.frame(HTTP3.headers, [1, 2]))
        let frame = reader.next()
        #expect(frame?.type == HTTP3.settings)
        #expect(HTTP3.parseSettings(frame?.payload ?? []) == [0x08: 1, 0x33: 1, 0x2B60_3742: 1])
        #expect(reader.next()?.payload == [1, 2])
        let capsule = HTTP3.closeSessionCapsule(code: 4001, reason: "kicked")
        var capsules = HTTP3.FrameReader()
        capsules.append(capsule)
        let close = capsules.next()
        #expect(close?.type == HTTP3.closeWebTransportSessionCapsule)
        #expect(HTTP3.parseCloseSession(close?.payload ?? []).map { "\($0.code) \($0.reason)" } == "4001 kicked")
        let datagram = HTTP3.datagram(sessionStream: 4, [9, 9])
        #expect(datagram == [1, 9, 9])
        #expect(HTTP3.parseDatagram(datagram).map { "\($0.sessionStream) \($0.payload)" } == "4 [9, 9]")
        var big = HTTP3.FrameReader()
        big.append(HTTP3.frame(0x21, [UInt8](repeating: 0, count: 70000)))
        #expect(big.next() == nil && big.failed)
    }

    @Test func urlsAndServerAddresses() {
        let hash = [UInt8](repeating: 0xAB, count: 32)
        let url = WebTransportURL("https://localhost:7779/zone#sha256=" + String(repeating: "ab", count: 32))
        #expect(url == WebTransportURL(host: "localhost", port: 7779, path: "/zone", certificateHash: hash))
        #expect(url?.url == "https://localhost:7779/zone" && url?.authority == "localhost:7779")
        #expect(WebTransportURL("https://[::1]:7779")?.authority == "[::1]:7779")
        #expect(WebTransportURL("https://play.example.com")?.port == 443)
        #expect(WebTransportURL("https://x:1#sha256=12") == nil && WebTransportURL("wss://x:1") == nil)
        #expect(NetServerAddress("https://localhost:7779")?.isWebTransport == true)
        let both = NetServerAddress("https://localhost:7779/,wss://localhost:7778/")
        #expect(both == .webTransport(WebTransportURL(host: "localhost", port: 7779), fallback: WebSocketURL("wss://localhost:7778/")))
        #expect(both?.description == "https://localhost:7779/,wss://localhost:7778/")
        #expect(NetServerAddress("https://localhost:7779,udp://x:1") == nil)
        #expect(NetServerAddress("https://localhost:7779/#sha256=" + String(repeating: "00", count: 32))?.description
                == "https://localhost:7779/#sha256=" + String(repeating: "00", count: 32))
    }

    // MARK: Live sessions

    /// A self-signed ECDSA P-256 certificate valid for 10 days (what browsers accept by hash).
    static func certificate() throws -> (NetTLSCertificate, URL)? {
        guard WebTransport.isAvailable else {
            print("WebTransportTests: \(WebTransport.unavailableReason ?? ""); live sessions not tested")
            return nil
        }
        guard let openssl = ["/opt/homebrew/bin/openssl", "/usr/local/bin/openssl", "/usr/bin/openssl"].first(where: { FileManager.default.fileExists(atPath: $0) }) else {
            print("WebTransportTests: no openssl command; live sessions not tested")
            return nil
        }
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("acro-wt-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let cert = directory.appendingPathComponent("cert.pem").path, key = directory.appendingPathComponent("key.pem").path
        let process = Process()
        process.executableURL = URL(fileURLWithPath: openssl)
        process.arguments = ["req", "-x509", "-newkey", "ec", "-pkeyopt", "ec_paramgen_curve:prime256v1", "-nodes", "-keyout", key, "-out", cert,
                             "-days", "10", "-subj", "/CN=localhost", "-addext", "subjectAltName=DNS:localhost,IP:127.0.0.1,IP:::1"]
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        try process.run()
        process.waitUntilExit()
        try #require(process.terminationStatus == 0)
        return (NetTLSCertificate(certificateChainPath: cert, privateKeyPath: key), directory)
    }

    private func poll(_ transports: [any NetTransport], seconds: Double = 5, until done: () -> Bool) {
        let deadline = Date().addingTimeInterval(seconds)
        while Date() < deadline, !done() {
            for transport in transports { _ = transport.receive() }
            Thread.sleep(forTimeInterval: 0.002)
        }
    }

    @Test func sessionDatagramsAndClose() throws {
        guard let (certificate, directory) = try Self.certificate() else { return }
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(throws: WebTransportError.self) {
            try WebTransportServerTransport(port: 0, certificate: NetTLSCertificate(certificateChainPath: certificate.certificateChainPath,
                                                                                   privateKeyPath: certificate.certificateChainPath + ".missing"))
        }
        let server = try WebTransportServerTransport(host: "::", port: 0, certificate: certificate)
        server.path = "/zone"
        #expect(server.certificateHash == (try WebTransport.certificateHash(pemPath: certificate.certificateChainPath)) && server.certificateHash.count == 32)
        #expect(server.isChannelSecure(PeerID(1)))
        for host in ["127.0.0.1", "[::1]"] {
            let client = try WebTransportClientTransport(url: "https://\(host):\(server.port)/zone", verifyCertificate: false)
            #expect(client.isChannelSecure(client.server))
            client.send([1, 2, 3], to: client.server) // queued until the session opens
            var atServer: [NetDatagram] = []
            var atClient: [NetDatagram] = []
            let deadline = Date().addingTimeInterval(5)
            while Date() < deadline, atServer.isEmpty || atClient.isEmpty {
                atServer += server.receive()
                if let peer = atServer.first?.from, atClient.isEmpty { server.send([UInt8](repeating: 7, count: 1200), to: peer) }
                atClient += client.receive()
                Thread.sleep(forTimeInterval: 0.002)
            }
            #expect(client.state == .open)
            #expect(atServer.first?.bytes == [1, 2, 3])
            #expect(atClient.first?.bytes == [UInt8](repeating: 7, count: 1200)) // a full-size game packet fits a datagram
            // The server closes the session: the client gets the code and reason.
            if let peer = atServer.first?.from { server.closePeer(peer, reason: .kicked) }
            poll([server, client]) { client.closeCode != nil && server.connectionCount == 0 }
            #expect(client.closeCode == 4001 && client.closeReason == "kicked")
            #expect(server.connectionCount == 0)
        }
        #expect(server.stats.sessions == 2 && server.stats.closedByServer == 2)
        // The client closes: the server's connection goes away.
        let leaving = try WebTransportClientTransport(url: "https://localhost:\(server.port)/zone", verifyCertificate: false)
        poll([server, leaving]) { leaving.state == .open }
        leaving.close()
        poll([server, leaving]) { server.connectionCount == 0 }
        #expect(server.connectionCount == 0 && server.stats.sessions == 3)
        // Another path is refused (404); a verified client rejects the self-signed certificate.
        let lost = try WebTransportClientTransport(url: "https://localhost:\(server.port)/other", verifyCertificate: false)
        poll([server, lost]) { lost.state != .connecting }
        if case .closed(let why) = lost.state { #expect(why.contains("404")) } else { Issue.record("opened \(lost.state)") }
        let checked = try WebTransportClientTransport(url: "https://localhost:\(server.port)/zone", verifyCertificate: true)
        poll([server, checked]) { checked.state != .connecting }
        #expect(checked.state != .open)
        #expect(server.stats.sessions == 3)
    }

    /// One NetServer with connect tokens over UDP and WebTransport: the WebTransport client needs
    /// its token but gets no challenge and no second encryption (TLS channel), the UDP client the
    /// full protocol; both see the replicated entity; a kick reaches the WebTransport client as a close.
    @Test func netServerWithUDPAndWebTransportClients() throws {
        guard let (certificate, directory) = try Self.certificate() else { return }
        defer { try? FileManager.default.removeItem(at: directory) }
        let udp = try UDPTransport.dualStack()
        let wt = try WebTransportServerTransport(host: "::", port: 0, certificate: certificate)
        let world = World()
        let entity = world.spawn(Transform(position: Vec3(1, 1, 1)), Replicated())
        let key = NetKey.random()
        let server = NetServer(world: world, transport: MultiTransport([udp, wt]),
                               security: .connectTokens(NetConnectTokenValidator(key: key, protocolID: 9)))
        let issuer = try NetConnectTokenIssuer(key: key, protocolID: 9)
        let udpSocket = try UDPTransport(host: "127.0.0.1")
        let wtSocket = try WebTransportClientTransport(url: "https://localhost:\(wt.port)/", verifyCertificate: false)
        let clients = [
            NetClient(world: World(), transport: udpSocket, server: try udpSocket.peer(host: "127.0.0.1", port: udp.port),
                      security: .connectToken(try issuer.issue(clientID: 1, serverAddresses: ["x"]))),
            NetClient(world: World(), transport: wtSocket, server: wtSocket.server, security: .connectToken(try issuer.issue(clientID: 2, serverAddresses: ["x"]))),
        ]
        for client in clients { client.interpolationDelay = 0 }
        var x: Float = 1
        let deadline = Date().addingTimeInterval(8)
        var time = 0.0
        while Date() < deadline, !clients.allSatisfy({ (replicaPosition($0)?.x ?? 0) > 2 }) {
            x += 0.05
            world.modify(Transform.self, for: entity) { $0.position.x = x }
            server.update(time: time)
            for client in clients { client.update(dt: 1.0 / 60.0) }
            time += 1.0 / 60.0
            Thread.sleep(forTimeInterval: 0.002)
        }
        #expect(clients.allSatisfy { (replicaPosition($0)?.x ?? 0) > 2 })
        #expect(Set(server.clients.compactMap { server.connectToken(of: $0)?.clientID }) == [1, 2])
        let wtClient = try #require(server.clients.first { server.connectToken(of: $0)?.clientID == 2 })
        #expect(server.peer(of: wtClient).map { server.transport.isChannelSecure($0) } == true)
        #expect(server.securityStats.forgedPackets == 0)
        // Kicked: the WebTransport client hears 4001.
        server.disconnect(wtClient)
        poll([server.transport, wtSocket]) { wtSocket.closeCode != nil }
        #expect(wtSocket.closeCode == 4001)
    }

    /// Datagrams aren't resent: under 30% loss the session keeps delivering the newest packets
    /// (nothing waits for a lost one), unlike a TCP stream.
    @Test func datagramsDoNotStallUnderLoss() throws {
        guard let (certificate, directory) = try Self.certificate() else { return }
        defer { try? FileManager.default.removeItem(at: directory) }
        let server = try WebTransportServerTransport(host: "127.0.0.1", port: 0, certificate: certificate)
        let proxy = try LossyUDPProxy(target: NetAddress(host: "127.0.0.1", port: server.port)!, loss: 0.3)
        let client = try WebTransportClientTransport(url: "https://127.0.0.1:\(proxy.port)/", verifyCertificate: false)
        var peer: PeerID?
        let open = Date().addingTimeInterval(10)
        while Date() < open, peer == nil {
            client.send([0], to: client.server)
            peer = server.receive().first?.from
            _ = client.receive()
            proxy.pump()
            Thread.sleep(forTimeInterval: 0.005)
        }
        let serverPeer = try #require(peer)
        proxy.loss = 0.3
        var received: [UInt32] = []
        var gaps: [Double] = []
        var last = Date()
        for sequence in UInt32(1)...300 {
            server.send(withUnsafeBytes(of: sequence.littleEndian, Array.init) + [UInt8](repeating: 1, count: 400), to: serverPeer)
            for _ in 0..<3 {
                _ = server.receive()
                proxy.pump()
                for datagram in client.receive() where datagram.bytes.count > 4 {
                    received.append(datagram.bytes.withUnsafeBytes { $0.loadUnaligned(as: UInt32.self) })
                    gaps.append(Date().timeIntervalSince(last))
                    last = Date()
                }
                Thread.sleep(forTimeInterval: 0.001)
            }
        }
        let fraction = Double(received.count) / 300
        print("WebTransportTests: \(received.count) of 300 datagrams through 30% loss, longest gap \(Int((gaps.max() ?? 0) * 1000)) ms, proxy dropped \(proxy.dropped)")
        #expect(fraction > 0.4 && fraction < 0.95) // lost ones stay lost (no resends)
        #expect(received == received.sorted()) // newest-first delivery, no stalls waiting for resends
        #expect((gaps.dropFirst().max() ?? 0) < 0.5)
    }

    private func replicaPosition(_ client: NetClient) -> Vec3? {
        client.world.entities.first.flatMap { client.world.get(Transform.self, for: $0) }?.position
    }
}

/// A UDP relay between a client and `target` that drops a fraction of the packets (both ways).
@MainActor final class LossyUDPProxy {
    let socket: UDPTransport
    let upstream: UDPTransport
    let target: PeerID
    var client: PeerID?
    var loss: Double
    var dropped = 0
    var port: UInt16 { socket.port }
    private var generator = SplitMix64(seed: 7)

    init(target: NetAddress, loss: Double) throws {
        socket = try UDPTransport(host: "127.0.0.1")
        upstream = try UDPTransport(host: "127.0.0.1")
        self.target = upstream.peer(target)
        self.loss = 0
        _ = loss
    }

    func pump() {
        for datagram in rawReceive(socket) {
            client = datagram.from
            forward(datagram.bytes, via: upstream, to: target)
        }
        for datagram in rawReceive(upstream) {
            if let client { forward(datagram.bytes, via: socket, to: client) }
        }
    }

    private func rawReceive(_ transport: UDPTransport) -> [NetDatagram] { transport.receive() }

    private func forward(_ bytes: [UInt8], via transport: UDPTransport, to peer: PeerID) {
        if loss > 0, generator.nextUnit() < loss {
            dropped += 1
            return
        }
        transport.send(bytes, to: peer)
    }
}
