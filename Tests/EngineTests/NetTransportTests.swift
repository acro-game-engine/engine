// Transports for every platform (ACRO_NEEDS item 4): addresses and sockaddr layouts, the
// WebSocket protocol, UDP over IPv6 and dual-stack sockets, the WebSocket server and native
// client, a NetServer taking UDP and WebSocket clients at once (MultiTransport), and wss://
// through OpenSSL when it's installed. See docs/Networking.md, "Transports".
import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

@MainActor @Suite struct NetTransportTests {
    // MARK: Addresses

    @Test func addressParsingAndPrinting() {
        #expect(NetAddress(host: "127.0.0.1", port: 80)?.bytes == [127, 0, 0, 1])
        #expect(NetAddress(host: "::1", port: 80)?.bytes == Array(repeating: 0, count: 15) + [1])
        #expect(NetAddress(host: "[::1]", port: 80)?.family == .ipv6)
        #expect(NetAddress(host: "::", port: 80)?.bytes == Array(repeating: 0, count: 16))
        #expect(NetAddress(host: "fe80::1%4", port: 80)?.scopeID == 4)
        #expect(NetAddress(host: "::ffff:10.0.0.1", port: 80)?.unmapped == NetAddress(host: "10.0.0.1", port: 80))
        #expect(NetAddress(host: "2001:db8:0:0:1:0:0:1", port: 1)?.host == "2001:db8::1:0:0:1")
        #expect(NetAddress(host: "2001:0DB8:0000:0000:0000:0000:0000:0001", port: 1)?.host == "2001:db8::1")
        #expect(NetAddress(host: "1:0:0:2:0:0:0:3", port: 1)?.host == "1:0:0:2::3")
        #expect(NetAddress(host: "1:2:3:4:5:6:7:8", port: 1)?.host == "1:2:3:4:5:6:7:8")
        #expect(NetAddress(host: "1:0:2:3:4:5:6:7", port: 1)?.host == "1:0:2:3:4:5:6:7") // one zero group isn't ::
        #expect(NetAddress(host: "::1", port: 7777)?.description == "[::1]:7777")
        #expect(NetAddress(host: "10.1.2.3", port: 7777)?.description == "10.1.2.3:7777")
        #expect(NetAddress(host: "10.0.0.1", port: 5)?.mappedToIPv6.host == "::ffff:10.0.0.1")
        for bad in ["", "1.2.3", "256.0.0.1", "1.2.3.4.5", "01234.1.1.1", "::1::2", "12345::", "1:2:3:4:5:6:7:8:9", "g::1", "localhost",
                    ":::", "1::2::3", "fe80::1%x", "1:2:3:4:5:6:7::8:9"] {
            #expect(NetAddress(host: bad, port: 1) == nil, "\(bad)")
        }
        #expect(NetAddress(host: "::1", port: 0)!.isLoopback)
        #expect(NetAddress(host: "::ffff:127.0.0.1", port: 0)!.isLoopback)
        #expect(!NetAddress(host: "10.0.0.1", port: 0)!.isLoopback)

        #expect(NetAddress.splitEndpoint("example.com:99", defaultPort: 1)! == ("example.com", 99))
        #expect(NetAddress.splitEndpoint("[::1]:99", defaultPort: 1)! == ("::1", 99))
        #expect(NetAddress.splitEndpoint("[::1]", defaultPort: 7)! == ("::1", 7))
        #expect(NetAddress.splitEndpoint("::1", defaultPort: 7)! == ("::1", 7))
        #expect(NetAddress.splitEndpoint("10.0.0.1", defaultPort: 7)! == ("10.0.0.1", 7))
        #expect(NetAddress.splitEndpoint("host:x", defaultPort: 7) == nil)
    }

    /// The same bytes every platform's socket calls get: BSD (macOS), Linux and Windows layouts.
    @Test func sockaddrLayouts() throws {
        let v4 = NetAddress(host: "127.0.0.1", port: 7777)!
        let v6 = NetAddress(host: "fe80::1%3", port: 7777)!
        #expect(v4.sockaddrBytes(.bsd) == [16, 2, 0x1E, 0x61, 127, 0, 0, 1] + [UInt8](repeating: 0, count: 8))
        #expect(v4.sockaddrBytes(.linux) == [2, 0, 0x1E, 0x61, 127, 0, 0, 1] + [UInt8](repeating: 0, count: 8))
        #expect(v4.sockaddrBytes(.windows) == v4.sockaddrBytes(.linux))
        let address = [0xFE, 0x80] + [UInt8](repeating: 0, count: 13) + [1]
        #expect(v6.sockaddrBytes(.bsd) == [28, 30, 0x1E, 0x61, 0, 0, 0, 0] + address + [3, 0, 0, 0])
        #expect(v6.sockaddrBytes(.linux) == [10, 0, 0x1E, 0x61, 0, 0, 0, 0] + address + [3, 0, 0, 0])
        #expect(v6.sockaddrBytes(.windows) == [23, 0, 0x1E, 0x61, 0, 0, 0, 0] + address + [3, 0, 0, 0])
        for layout in [NetAddress.SockaddrLayout.bsd, .linux, .windows] {
            for a in [v4, v6] {
                #expect(a.sockaddrBytes(layout).withUnsafeBytes { NetAddress(sockaddr: $0, layout: layout) } == a)
            }
            #expect([UInt8](repeating: 0, count: 28).withUnsafeBytes { NetAddress(sockaddr: $0, layout: layout) } == nil) // family 0
        }
        // This platform's layout matches its C structs.
        #if canImport(Darwin)
        #expect(NetAddress.SockaddrLayout.current == .bsd)
        #elseif os(Linux)
        #expect(NetAddress.SockaddrLayout.current == .linux)
        #elseif os(Windows)
        #expect(NetAddress.SockaddrLayout.current == .windows)
        #endif
        #if canImport(Darwin) || canImport(Glibc)
        #expect(MemoryLayout<sockaddr_in6>.size == 28 && MemoryLayout<sockaddr_in>.size == 16)
        var c = sockaddr_in6()
        let bytes = v6.sockaddrBytes(.current)
        withUnsafeMutableBytes(of: &c) { raw in raw.copyBytes(from: bytes) }
        #expect(UInt16(bigEndian: c.sin6_port) == 7777 && c.sin6_scope_id == 3 && Int32(c.sin6_family) == AF_INET6)
        #endif
    }

    @Test func resolvesNames() throws {
        let addresses = try NetAddress.resolve(host: "localhost", port: 99)
        #expect(!addresses.isEmpty && addresses.allSatisfy { $0.isLoopback && $0.port == 99 })
        #expect(try NetAddress.resolve(host: "::1", port: 5) == [NetAddress(host: "::1", port: 5)!])
    }

    // MARK: WebSocket protocol

    @Test func sha1AndBase64() {
        func hex(_ bytes: [UInt8]) -> String { bytes.map { String(format: "%02x", $0) }.joined() }
        #expect(hex(WebSocketProtocol.sha1([])) == "da39a3ee5e6b4b0d3255bfef95601890afd80709")
        #expect(hex(WebSocketProtocol.sha1(Array("abc".utf8))) == "a9993e364706816aba3e25717850c26c9cd0d89d")
        #expect(hex(WebSocketProtocol.sha1(Array("abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq".utf8)))
                == "84983e441c3bd26ebaae4aa1f95129e5e54670f1")
        #expect(hex(WebSocketProtocol.sha1([UInt8](repeating: 0x61, count: 1_000_000))) == "34aa973cd4c4daa4f61eeb2bdbad27316534016f")
        for count in 0..<40 {
            let bytes = (0..<count).map { UInt8(($0 * 37 + 11) & 0xFF) }
            #expect(WebSocketProtocol.base64(bytes) == Data(bytes).base64EncodedString())
        }
        // RFC 6455, section 1.3.
        #expect(WebSocketProtocol.acceptKey(for: "dGhlIHNhbXBsZSBub25jZQ==") == "s3pPLMBiTxaQ9kYGzzhZRbK+xOo=")
    }

    @Test func upgradeHandshake() throws {
        let request = WebSocketProtocol.upgradeRequest(host: "[::1]:7778", path: "/zone", key: "dGhlIHNhbXBsZSBub25jZQ==")
        let (parsed, used) = try WebSocketProtocol.parseUpgradeRequest(request + [0x82, 0x80])
        #expect(used == request.count)
        #expect(parsed == .init(path: "/zone", key: "dGhlIHNhbXBsZSBub25jZQ==", protocols: ["acro.net"], host: "[::1]:7778"))
        let response = WebSocketProtocol.upgradeResponse(for: parsed)
        #expect(String(decoding: response, as: UTF8.self).contains("Sec-WebSocket-Protocol: acro.net\r\n"))
        #expect(try WebSocketProtocol.parseUpgradeResponse(response, key: parsed.key) == response.count)
        #expect(throws: WebSocketProtocol.HandshakeError.self) { try WebSocketProtocol.parseUpgradeResponse(response, key: "other") }
        // A browser's request: mixed-case headers, Connection with several tokens, no subprotocol.
        let browser = Array(("GET / HTTP/1.1\r\nHost: localhost:7778\r\nconnection: keep-alive, Upgrade\r\nUPGRADE: WebSocket\r\n"
            + "Sec-WebSocket-Version: 13\r\nSec-WebSocket-Key: x3JJHMbDL1EzLkh9GBhXDw==\r\nSec-WebSocket-Extensions: permessage-deflate\r\n\r\n").utf8)
        let (fromBrowser, _) = try WebSocketProtocol.parseUpgradeRequest(browser)
        #expect(fromBrowser.protocols.isEmpty)
        #expect(!String(decoding: WebSocketProtocol.upgradeResponse(for: fromBrowser), as: UTF8.self).contains("Sec-WebSocket-Protocol"))
        #expect(!String(decoding: WebSocketProtocol.upgradeResponse(for: fromBrowser), as: UTF8.self).contains("Extensions"))
        // Incomplete, not an upgrade, too long.
        #expect(throws: WebSocketProtocol.HandshakeError.incomplete) { try WebSocketProtocol.parseUpgradeRequest(Array(request.dropLast(2))) }
        #expect(throws: WebSocketProtocol.HandshakeError.self) {
            try WebSocketProtocol.parseUpgradeRequest(Array("GET / HTTP/1.1\r\nHost: x\r\n\r\n".utf8))
        }
        #expect(throws: WebSocketProtocol.HandshakeError.self) {
            try WebSocketProtocol.parseUpgradeRequest(Array(String(decoding: request, as: UTF8.self).replacingOccurrences(of: "Version: 13", with: "Version: 8").utf8))
        }
        #expect(throws: WebSocketProtocol.HandshakeError.tooLong) { try WebSocketProtocol.parseUpgradeRequest([UInt8](repeating: 65, count: 9000)) }
    }

    @Test func framesRoundTrip() throws {
        let mask: [UInt8] = [1, 2, 3, 4]
        for size in [0, 1, 125, 126, 1200, 65535, 65536] {
            let payload = (0..<size).map { UInt8($0 & 0xFF) }
            let masked = WebSocketProtocol.frame(.binary, payload, maskKey: mask)
            let plain = WebSocketProtocol.frame(.binary, payload)
            #expect(plain.count == payload.count + (size < 126 ? 2 : size <= 65535 ? 4 : 10))
            #expect(masked.count == plain.count + 4)
            var server = WebSocketProtocol.FrameReader(expectMasked: true, maxMessageSize: 1 << 20)
            server.append(masked)
            #expect(try server.next() == .binary(payload))
            #expect(try server.next() == nil)
            var client = WebSocketProtocol.FrameReader(expectMasked: false, maxMessageSize: 1 << 20)
            client.append(plain)
            #expect(try client.next() == .binary(payload))
        }
        // Byte by byte, fragmented with a ping in the middle, then a close.
        var stream = WebSocketProtocol.frame(.binary, [1, 2], fin: false, maskKey: mask)
        stream += WebSocketProtocol.frame(.ping, [9], maskKey: mask)
        stream += WebSocketProtocol.frame(.continuation, [3], fin: false, maskKey: mask)
        stream += WebSocketProtocol.frame(.continuation, [4, 5], maskKey: mask)
        stream += WebSocketProtocol.frame(.text, Array("hi".utf8), maskKey: mask)
        stream += WebSocketProtocol.frame(.close, WebSocketProtocol.closePayload(code: 1000, reason: "bye"), maskKey: mask)
        var reader = WebSocketProtocol.FrameReader(expectMasked: true, maxMessageSize: 1200)
        var events: [WebSocketProtocol.FrameReader.Event] = []
        for byte in stream {
            reader.append([byte])
            while let event = try reader.next() { events.append(event) }
        }
        #expect(events == [.ping([9]), .binary([1, 2, 3, 4, 5]), .text(Array("hi".utf8)), .close(code: 1000, reason: "bye")])
        // Protocol errors.
        func error(_ bytes: [UInt8], masked: Bool = true, max: Int = 1200) -> WebSocketProtocol.FrameError? {
            var reader = WebSocketProtocol.FrameReader(expectMasked: masked, maxMessageSize: max)
            reader.append(bytes)
            do { _ = try reader.next(); return nil } catch { return error as? WebSocketProtocol.FrameError }
        }
        #expect(error(WebSocketProtocol.frame(.binary, [1])) != nil) // unmasked from a client
        #expect(error(WebSocketProtocol.frame(.binary, [1], maskKey: mask), masked: false) != nil) // masked from a server
        #expect(error(WebSocketProtocol.frame(.binary, [UInt8](repeating: 0, count: 1201), maskKey: mask)) == .tooBig)
        #expect(error(WebSocketProtocol.frame(.continuation, [1], maskKey: mask)) != nil)
        #expect(error([0xC2, 0x80, 0, 0, 0, 0]) != nil) // RSV1 (compression) without an extension
        #expect(error([0x83, 0x80, 0, 0, 0, 0]) != nil) // reserved opcode
        #expect(error(WebSocketProtocol.frame(.ping, [1], fin: false, maskKey: mask)) != nil) // fragmented control frame
        // A 64-bit length beyond the limit is refused before the payload arrives.
        #expect(error([0x82, 0xFF, 0x7F, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF]) == .tooBig)
    }

    @Test func webSocketURLs() {
        #expect(WebSocketURL("ws://localhost:7778/") == WebSocketURL(secure: false, host: "localhost", port: 7778, path: "/"))
        #expect(WebSocketURL("wss://example.com") == WebSocketURL(secure: true, host: "example.com", port: 443, path: "/"))
        #expect(WebSocketURL("ws://[::1]:9/zone?x=1") == WebSocketURL(secure: false, host: "::1", port: 9, path: "/zone?x=1"))
        #expect(WebSocketURL("ws://[::1]:9/")?.hostHeader == "[::1]:9")
        #expect(WebSocketURL("wss://example.com:443/")?.hostHeader == "example.com")
        #expect(WebSocketURL("wss://[::1]:9/")?.description == "wss://[::1]:9/")
        for bad in ["http://x/", "ws://", "ws://:9/", "ws://host:port/", "ws://[::1/"] { #expect(WebSocketURL(bad) == nil, "\(bad)") }
    }

    @Test func multiTransportPeerIDs() {
        let network = LoopbackNetwork()
        let a = network.makeEndpoint(), b = network.makeEndpoint(), c = network.makeEndpoint()
        let multi = MultiTransport([a, b])
        let fromC = multi.peer(c.id, on: 1)
        #expect(multi.split(fromC)! == (1, c.id))
        #expect(multi.split(PeerID(c.id.value << 8 | 7)) == nil)
        multi.send([1], to: fromC) // b sends to c
        c.send([2], to: a.id)
        c.send([3], to: b.id)
        #expect(c.receive().map { ($0.from, $0.bytes) }.elementsEqual([(b.id, [UInt8(1)])], by: { $0 == $1 }))
        let received = multi.receive()
        #expect(received.map(\.bytes) == [[2], [3]])
        #expect(received.map(\.from) == [multi.peer(c.id, on: 0), multi.peer(c.id, on: 1)])
    }

    // MARK: Sockets

    #if canImport(Darwin) || canImport(Glibc) || os(Windows)
    /// Runs server and clients on the wall clock until `done` or 5 s.
    private func pump(_ server: NetServer, _ clients: [NetClient], until done: () -> Bool) {
        let deadline = Date().addingTimeInterval(5)
        var time = 0.0
        while Date() < deadline, !done() {
            server.update(time: time)
            for client in clients { client.update(dt: 1.0 / 60.0) }
            time += 1.0 / 60.0
            Thread.sleep(forTimeInterval: 0.002)
        }
    }

    private func replicaPosition(_ client: NetClient) -> Vec3? {
        client.world.entities.first.flatMap { client.world.get(Transform.self, for: $0) }?.position
    }

    @Test func udpOverIPv6Loopback() throws {
        let serverSocket = try UDPTransport(host: "::1", port: 0)
        let clientSocket = try UDPTransport(host: "::1", port: 0)
        #expect(serverSocket.isIPv6 && serverSocket.localAddress.host == "::1")
        let world = World()
        let entity = world.spawn(Transform(position: Vec3(1, 2, 3)), Replicated())
        let server = NetServer(world: world, transport: serverSocket, security: .insecureDevelopment)
        let client = NetClient(world: World(), transport: clientSocket, server: try clientSocket.peer(host: "::1", port: serverSocket.port), security: .insecureDevelopment)
        client.interpolationDelay = 0
        world.modify(Transform.self, for: entity) { $0.position.x = 7 }
        pump(server, [client]) { replicaPosition(client) == Vec3(7, 2, 3) }
        #expect(client.clientID == NetClientID(1))
        #expect(replicaPosition(client) == Vec3(7, 2, 3))
        #expect(serverSocket.address(of: server.peer(of: NetClientID(1))!)?.host == "::1")
    }

    @Test func dualStackServerTakesIPv4AndIPv6Clients() throws {
        let serverSocket = try UDPTransport(host: "::", port: 0)
        let v4 = try UDPTransport(host: "127.0.0.1", port: 0)
        let v6 = try UDPTransport(host: "::1", port: 0)
        let world = World()
        world.spawn(Transform(position: Vec3(4, 5, 6)), Replicated())
        let server = NetServer(world: world, transport: serverSocket, security: .insecureDevelopment)
        let clients = [NetClient(world: World(), transport: v4, server: try v4.peer(host: "127.0.0.1", port: serverSocket.port), security: .insecureDevelopment),
                       NetClient(world: World(), transport: v6, server: try v6.peer(host: "::1", port: serverSocket.port), security: .insecureDevelopment)]
        for client in clients { client.interpolationDelay = 0 }
        pump(server, clients) { clients.allSatisfy { replicaPosition($0) == Vec3(4, 5, 6) } }
        #expect(clients.allSatisfy { replicaPosition($0) == Vec3(4, 5, 6) })
        // The IPv4 client shows up as plain IPv4 (unmapped), the other as IPv6.
        let families = server.clients.compactMap { server.peer(of: $0).flatMap(serverSocket.address(of:))?.family }
        #expect(Set(families) == [.ipv4, .ipv6])
        // An IPv4-only socket can't reach an IPv6 peer; a dual-stack one can reach both.
        #expect(throws: UDPTransport.Failure.self) { try v4.peer(host: "::1", port: 1) }
        #expect(try UDPTransport.dualStack().peer(host: "127.0.0.1", port: 1) == PeerID(1))
    }

    /// A NetServer with UDP and WebSocket transports: an IPv4 UDP client and an IPv6 WebSocket
    /// client in the same world, reliable messages both ways.
    @Test func serverTakesUDPAndWebSocketClients() throws {
        let udp = try UDPTransport.dualStack()
        let web = try WebSocketServerTransport(host: "::", port: 0)
        let world = World()
        let entity = world.spawn(Transform(position: Vec3(1, 1, 1)), Replicated())
        let server = NetServer(world: world, transport: MultiTransport([udp, web]), security: .insecureDevelopment)
        let udpClientSocket = try UDPTransport(host: "127.0.0.1")
        let webClientSocket = try WebSocketClientTransport(url: "ws://[::1]:\(web.port)/")
        let clients = [NetClient(world: World(), transport: udpClientSocket, server: try udpClientSocket.peer(host: "127.0.0.1", port: udp.port), security: .insecureDevelopment),
                       NetClient(world: World(), transport: webClientSocket, server: webClientSocket.server, security: .insecureDevelopment)]
        for client in clients { client.interpolationDelay = 0 }
        var serverMessages: [NetClientID: [[UInt8]]] = [:]
        var clientMessages: [[[UInt8]]] = [[], []]
        var sent = Set<Int>()
        var x: Float = 1
        pump(server, clients) {
            x += 0.05
            world.modify(Transform.self, for: entity) { $0.position.x = x }
            for (index, client) in clients.enumerated() {
                if let id = client.clientID, !sent.contains(index) {
                    client.send(message: [UInt8(index), 1])
                    server.send(message: [UInt8(index), 2], to: id)
                    sent.insert(index)
                }
                for case .message(let m) in client.pollEvents() { clientMessages[index].append(m) }
            }
            for case .message(let id, let m) in server.pollEvents() { serverMessages[id, default: []].append(m) }
            return serverMessages.count == 2 && clientMessages.allSatisfy { !$0.isEmpty }
                && clients.allSatisfy { (replicaPosition($0)?.x ?? 0) > 1.5 }
        }
        #expect(webClientSocket.state == .open)
        #expect(Set(server.clients) == [NetClientID(1), NetClientID(2)])
        #expect(clientMessages[0] == [[0, 2]] && clientMessages[1] == [[1, 2]])
        #expect(serverMessages.values.map { $0 }.sorted { $0[0][0] < $1[0][0] } == [[[0, 1]], [[1, 1]]])
        #expect(clients.allSatisfy { (replicaPosition($0)?.x ?? 0) > 1.5 })
        #expect(web.stats.upgraded == 1 && web.openPeers.count == 1)
        #expect(web.address(of: web.openPeers[0])?.host == "::1")
        // The WebSocket client hangs up: the server's connection goes away.
        webClientSocket.close()
        let deadline = Date().addingTimeInterval(2)
        while Date() < deadline, !web.openPeers.isEmpty { _ = server.transport.receive(); Thread.sleep(forTimeInterval: 0.005) }
        #expect(web.openPeers.isEmpty && web.stats.closed == 1)
    }

    /// Requests that aren't WebSocket upgrades get an HTTP error, and the connection is closed.
    @Test func webSocketServerRefusesOtherRequests() throws {
        let web = try WebSocketServerTransport(host: "127.0.0.1", port: 0)
        web.path = "/zone"
        func exchange(_ request: String) throws -> String {
            let socket = try NetSocket(family: .ipv4, kind: .stream)
            try socket.connect(NetAddress(host: "127.0.0.1", port: web.port)!)
            var answer: [UInt8] = []
            var sent = false
            var buffer = [UInt8](repeating: 0, count: 4096)
            let deadline = Date().addingTimeInterval(3)
            loop: while Date() < deadline {
                _ = web.receive()
                if !sent, socket.connectState == .connected {
                    _ = Array(request.utf8).withUnsafeBytes { socket.send($0) }
                    sent = true
                }
                if sent {
                    switch buffer.withUnsafeMutableBytes({ socket.receive(into: $0) }) {
                    case .bytes(let n):
                        answer += buffer[0..<n]
                        if String(decoding: answer, as: UTF8.self).hasPrefix("HTTP/1.1 101"), WebSocketProtocol.headerEnd(answer) != nil { break loop }
                    case .closed: break loop
                    case .wouldBlock: break
                    }
                }
                Thread.sleep(forTimeInterval: 0.002)
            }
            return String(decoding: answer, as: UTF8.self)
        }
        #expect(try exchange("GET / HTTP/1.1\r\nHost: x\r\n\r\n").hasPrefix("HTTP/1.1 400"))
        let upgrade = String(decoding: WebSocketProtocol.upgradeRequest(host: "x", path: "/other", key: "a2V5a2V5a2V5a2V5a2V5aw=="), as: UTF8.self)
        #expect(try exchange(upgrade).hasPrefix("HTTP/1.1 404"))
        let good = String(decoding: WebSocketProtocol.upgradeRequest(host: "x", path: "/zone", key: "a2V5a2V5a2V5a2V5a2V5aw=="), as: UTF8.self)
        #expect(try exchange(good).hasPrefix("HTTP/1.1 101"))
        #expect(web.stats.refused == 2 && web.stats.upgraded == 1)
    }

    /// wss:// with a self-signed certificate made by the openssl command; skipped without
    /// OpenSSL (the library or the command).
    @Test func secureWebSocket() throws {
        guard case .success = OpenSSL.shared else {
            print("NetTransportTests: no OpenSSL library, wss:// not tested")
            return
        }
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("acro-wss-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let cert = directory.appendingPathComponent("cert.pem").path, key = directory.appendingPathComponent("key.pem").path
        let openssl = ["/opt/homebrew/bin/openssl", "/usr/local/bin/openssl", "/usr/bin/openssl"].first { FileManager.default.fileExists(atPath: $0) }
        guard let openssl else {
            print("NetTransportTests: no openssl command, wss:// not tested")
            return
        }
        let process = Process()
        process.executableURL = URL(fileURLWithPath: openssl)
        process.arguments = ["req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", key, "-out", cert, "-days", "2", "-subj", "/CN=localhost"]
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        try process.run()
        process.waitUntilExit()
        try #require(process.terminationStatus == 0)

        #expect(throws: WebSocketServerTransport.Failure.self) {
            try WebSocketServerTransport(port: 0, certificate: NetTLSCertificate(certificateChainPath: cert, privateKeyPath: cert + ".missing"))
        }
        let web = try WebSocketServerTransport(host: "::", port: 0, certificate: NetTLSCertificate(certificateChainPath: cert, privateKeyPath: key))
        #expect(web.isSecure)
        let world = World()
        world.spawn(Transform(position: Vec3(9, 8, 7)), Replicated())
        // With connect tokens: over wss:// the token is checked and TLS protects the packets.
        let tokenKey = NetKey.random()
        let server = NetServer(world: world, transport: web,
                               security: .connectTokens(NetConnectTokenValidator(key: tokenKey, protocolID: 77)))
        let transport = try WebSocketClientTransport(url: "wss://localhost:\(web.port)/", verifyCertificate: false)
        #expect(transport.isChannelSecure(transport.server) && web.isChannelSecure(PeerID(1)))
        let token = try NetConnectTokenIssuer(key: tokenKey, protocolID: 77).issue(clientID: 5, serverAddresses: ["localhost"])
        let client = NetClient(world: World(), transport: transport, server: transport.server, security: .connectToken(token))
        client.interpolationDelay = 0
        pump(server, [client]) { replicaPosition(client) == Vec3(9, 8, 7) }
        #expect(transport.state == .open)
        #expect(replicaPosition(client) == Vec3(9, 8, 7))
        #expect(server.clients.compactMap { server.connectToken(of: $0)?.clientID } == [5])

        // Checking the certificate: self-signed isn't trusted, so the connection fails.
        let checked = try WebSocketClientTransport(url: "wss://localhost:\(web.port)/", verifyCertificate: true)
        let deadline = Date().addingTimeInterval(3)
        while Date() < deadline, checked.state == .connecting {
            _ = checked.receive()
            _ = web.receive()
            Thread.sleep(forTimeInterval: 0.005)
        }
        if case .closed(let why) = checked.state { #expect(why.contains("TLS")) } else { Issue.record("connected with an untrusted certificate: \(checked.state)") }

        // A plain ws:// client against the wss:// port doesn't get in.
        let plain = try WebSocketClientTransport(url: "ws://localhost:\(web.port)/")
        let plainDeadline = Date().addingTimeInterval(3)
        while Date() < plainDeadline, plain.state == .connecting {
            _ = plain.receive()
            _ = web.receive()
            Thread.sleep(forTimeInterval: 0.005)
        }
        #expect(plain.state != .open)
    }

    // MARK: WebSocket housekeeping

    /// Polls `transports` until `done` or `seconds`.
    private func poll(_ transports: [any NetTransport], seconds: Double = 3, until done: () -> Bool) {
        let deadline = Date().addingTimeInterval(seconds)
        while Date() < deadline, !done() {
            for transport in transports { _ = transport.receive() }
            Thread.sleep(forTimeInterval: 0.003)
        }
    }

    /// When NetServer drops a client (kick, timeout, version mismatch), the WebSocket server
    /// sends a close frame with the reason's code, closes the connection and frees its state.
    @Test func droppedClientsGetACloseFrame() throws {
        let web = try WebSocketServerTransport(host: "::1", port: 0)
        let world = World()
        world.spawn(Transform(position: Vec3(1, 2, 3)), Replicated())
        let server = NetServer(world: world, transport: web, security: .insecureDevelopment)
        server.timeout = 0.5
        func connect() throws -> (WebSocketClientTransport, NetClient) {
            let transport = try WebSocketClientTransport(url: "ws://[::1]:\(web.port)/")
            let client = NetClient(world: World(), transport: transport, server: transport.server, security: .insecureDevelopment)
            return (transport, client)
        }
        var time = 0.0
        func step(_ clients: [NetClient]) {
            server.update(time: time)
            for client in clients { client.update(dt: 1.0 / 60.0) }
            time += 1.0 / 60.0
            Thread.sleep(forTimeInterval: 0.002)
        }

        // Kicked: 4001.
        let (kickedSocket, kicked) = try connect()
        for _ in 0..<600 where kicked.clientID == nil { step([kicked]) }
        let kickedID = try #require(kicked.clientID)
        #expect(web.connectionCount == 1)
        server.disconnect(kickedID)
        poll([web, kickedSocket]) { web.connectionCount == 0 && kickedSocket.isSocketClosed }
        #expect(kickedSocket.closeCode == 4001 && kickedSocket.closeReason == "kicked")
        #expect(web.connectionCount == 0 && web.stats.closedByServer == 1)

        // Timed out (the client stopped sending; its socket still reads): 4000.
        let (silentSocket, silent) = try connect()
        for _ in 0..<600 where silent.clientID == nil { step([silent]) }
        #expect(silent.clientID != nil)
        for _ in 0..<60 where !server.clients.isEmpty { time += 0.05; server.update(time: time); _ = silentSocket.receive() }
        #expect(server.clients.isEmpty)
        poll([web, silentSocket]) { web.connectionCount == 0 && silentSocket.isSocketClosed }
        #expect(silentSocket.closeCode == 4000 && silentSocket.closeReason == "timed out")
        #expect(web.connectionCount == 0)

        // A typed-message protocol version the server doesn't have: 4002 "update required".
        let messages = NetServerMessages(server: server, protocolVersion: 2)
        let (oldSocket, old) = try connect()
        let oldMessages = NetClientMessages(client: old, protocolVersion: 1)
        for _ in 0..<900 where oldSocket.closeCode == nil {
            server.update(time: time)
            _ = messages.update(time: time)
            old.update(dt: 1.0 / 60.0)
            _ = oldMessages.update()
            time += 1.0 / 60.0
            Thread.sleep(forTimeInterval: 0.002)
        }
        poll([web, oldSocket]) { web.connectionCount == 0 }
        #expect(oldMessages.updateRequired != nil)
        #expect(oldSocket.closeCode == 4002 && oldSocket.closeReason == "update required")
        #expect(web.connectionCount == 0)

        // Turned away (server full): the denial, then a close frame from the server (1013).
        server.maxClients = 0
        let closedBefore = web.stats.closedByServer
        let (fullSocket, full) = try connect()
        for _ in 0..<600 where fullSocket.closeCode == nil { step([full]) }
        poll([web, fullSocket]) { web.connectionCount == 0 }
        #expect(full.state == .disconnected(.serverFull))
        #expect(fullSocket.closeCode == 1013 && fullSocket.closeReason == "server full")
        #expect(web.stats.closedByServer == closedBefore + 1) // the server closed it, not only the client
        #expect(web.connectionCount == 0)
    }

    /// A NetClient that disconnects (or gives up) closes its WebSocket with a close frame; the
    /// server answers it and frees the connection.
    @Test func clientDisconnectClosesTheWebSocket() throws {
        let web = try WebSocketServerTransport(host: "127.0.0.1", port: 0)
        let server = NetServer(world: World(), transport: web, security: .insecureDevelopment)
        let transport = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        let client = NetClient(world: World(), transport: transport, server: transport.server, security: .insecureDevelopment)
        pump(server, [client]) { client.clientID != nil }
        #expect(web.connectionCount == 1)
        client.disconnect()
        #expect(transport.closeCode == 1000)
        poll([web, transport]) { web.connectionCount == 0 && transport.isSocketClosed }
        #expect(web.connectionCount == 0 && transport.isSocketClosed)
        // closeAll + drain: every connection (handshaking ones too) closed before the server goes.
        let a = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        let b = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        poll([web, a, b]) { a.state == .open && b.state == .open }
        #expect(web.openPeers.count == 2)
        web.closeAll(reason: .shutdown)
        // The clients answer the close frames; the server then closes and frees the connections.
        poll([web, a, b]) { web.connectionCount == 0 && a.isSocketClosed && b.isSocketClosed }
        #expect(web.connectionCount == 0)
        #expect(a.closeCode == 1001 && b.closeCode == 1001 && a.closeReason == "server shutting down")
        // `drain` cuts off a client that never answers once its time is up.
        let mute = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        poll([web, mute]) { mute.state == .open }
        web.closeAll(reason: .shutdown)
        #expect(!web.drain(timeout: 0.2))
        #expect(web.connectionCount == 0)
    }

    /// Keep-alive pings both ways: answered pings keep an idle connection open; a peer that
    /// stops answering is closed with 4000 on the server and on the client.
    @Test func keepAlivePingsAndIdleTimeouts() throws {
        let web = try WebSocketServerTransport(host: "127.0.0.1", port: 0)
        web.pingInterval = 0.05
        web.idleTimeout = 0.4
        let client = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        client.pingInterval = 0.05
        client.idleTimeout = 0.4
        poll([web, client]) { client.state == .open }
        // A second of silence (no datagrams): the pings and pongs keep both sides open.
        poll([web, client], seconds: 1) { false }
        #expect(client.state == .open && web.openPeers.count == 1)
        #expect(web.stats.pingsSent >= 5 && web.stats.timedOut == 0)
        // The client stops reading (a dead peer): the server times it out.
        let start = Date()
        while Date().timeIntervalSince(start) < 3, web.stats.timedOut == 0 {
            _ = web.receive()
            Thread.sleep(forTimeInterval: 0.005)
        }
        #expect(web.stats.timedOut == 1)
        poll([web], seconds: 3) { web.connectionCount == 0 }
        #expect(web.connectionCount == 0)

        // The other way round: the server stops answering, the client times out.
        let other = try WebSocketClientTransport(url: "ws://127.0.0.1:\(web.port)/")
        other.pingInterval = 0.05
        other.idleTimeout = 0.3
        web.pingInterval = nil
        web.idleTimeout = nil
        poll([web, other]) { other.state == .open }
        #expect(other.state == .open)
        poll([other], seconds: 3) { other.state != .open }
        if case .closed(let why) = other.state { #expect(why.contains("timed out")) } else { Issue.record("still \(other.state)") }
        #expect(other.closeCode == 4000)
    }

    @Test func serverAddresses() {
        #expect(NetServerAddress("127.0.0.1:7777") == .udp(host: "127.0.0.1", port: 7777))
        #expect(NetServerAddress("udp://[::1]:7777") == .udp(host: "::1", port: 7777))
        #expect(NetServerAddress("play.example.com:7777")?.description == "play.example.com:7777")
        #expect(NetServerAddress("ws://[::1]:7778")?.description == "ws://[::1]:7778/")
        #expect(NetServerAddress("wss://play.example.com:7778/zone") == .webSocket(WebSocketURL(secure: true, host: "play.example.com", port: 7778, path: "/zone")))
        #expect(NetServerAddress("wss://play.example.com:7778")?.isWebSocket == true)
        #expect(NetServerAddress("::1:7777") == nil)
        #expect(NetServerAddress("nohost") == nil)
        #expect(NetServerAddress(":7777") == nil)
        #expect(NetCloseReason(.timedOut) == .timedOut && NetCloseReason(.kicked).code == 4001 && NetCloseReason(.requested).code == 1000)
    }
    #endif
}
