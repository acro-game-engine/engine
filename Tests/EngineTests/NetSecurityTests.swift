import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EnginePhysics
@testable import EngineNet
import NetZoneKit

/// Encrypted, authenticated connections (ACRO_NEEDS item 3): connect tokens, the token
/// handshake, per-session ChaCha20-Poly1305, replay protection, handshake rate limits, no
/// amplification, and a million fuzzed packets.
@MainActor @Suite struct NetSecurityTests {
    static let protocolID: UInt64 = 0xAC20_0000_0000_0003
    let key = NetKey.random()
    var issuer: NetConnectTokenIssuer { NetConnectTokenIssuer(key: key, protocolID: Self.protocolID) }

    /// A transport that lets a test see, change, drop or add what an endpoint receives.
    final class Intercept: NetTransport {
        let inner: LoopbackTransport
        var filter: ([NetDatagram]) -> [NetDatagram] = { $0 }
        var sent: [[UInt8]] = []
        var received: [[UInt8]] = []
        /// Pretend to be a TLS channel (wss://).
        var channelSecure = false
        init(_ inner: LoopbackTransport) { self.inner = inner }
        func isChannelSecure(_ peer: PeerID) -> Bool { channelSecure }
        var id: PeerID { inner.id }
        func send(_ bytes: [UInt8], to peer: PeerID) {
            sent.append(bytes)
            inner.send(bytes, to: peer)
        }
        func receive() -> [NetDatagram] {
            let datagrams = filter(inner.receive())
            received += datagrams.map(\.bytes)
            return datagrams
        }
    }

    @MainActor final class Session {
        let network: LoopbackNetwork
        let serverEnd: Intercept
        let server: NetServer
        var clients: [NetClient] = []
        var clientEnds: [Intercept] = []
        var time = 0.0
        var serverEvents: [NetServerEvent] = []
        var clientEvents: [[NetClientEvent]] = []

        init(conditions: LinkConditions = .perfect, seed: UInt64 = 1, security: NetServerSecurity) {
            network = LoopbackNetwork(conditions: conditions, seed: seed)
            serverEnd = Intercept(network.makeEndpoint())
            server = NetServer(world: World(), transport: serverEnd, security: security)
        }

        @discardableResult
        func addClient(_ security: NetClientSecurity, connectTimeout: Double = 5, tls: Bool = false) -> NetClient {
            let end = Intercept(network.makeEndpoint())
            end.channelSecure = tls
            let client = NetClient(world: World(), transport: end, server: serverEnd.id, security: security)
            client.connectTimeout = connectTimeout
            clients.append(client)
            clientEnds.append(end)
            clientEvents.append([])
            return client
        }

        func run(seconds: Double, body: (Double) -> Void = { _ in }) {
            let dt = 1.0 / 60.0
            for _ in 0..<Int((seconds / dt).rounded()) {
                body(time)
                network.now = time
                server.update(time: time)
                serverEvents += server.pollEvents()
                for (i, client) in clients.enumerated() {
                    client.update(dt: dt)
                    clientEvents[i] += client.pollEvents()
                }
                time += dt
            }
        }
    }

    func secureSession(conditions: LinkConditions = .perfect, seed: UInt64 = 1, addresses: Set<String>? = nil) -> Session {
        Session(conditions: conditions, seed: seed,
                security: .connectTokens(NetConnectTokenValidator(key: key, protocolID: Self.protocolID, serverAddresses: addresses)))
    }

    // MARK: Tokens

    @Test func tokenRoundTripAndValidation() throws {
        let now: UInt64 = 1_800_000_000
        let token = try issuer.issue(clientID: 42, serverAddresses: ["zone1.example.com:7777", "[2001:db8::1]:7777"],
                                     userData: Array("character 9".utf8), validFor: 30, now: now)
        #expect(token.encoded().count == 8 + 24 + 1 + 1 + 22 + 1 + 18 + 64 + NetConnectToken.sealedSize)
        let decoded = try NetConnectToken(decoding: token.encoded())
        #expect(decoded == token)
        #expect(decoded.expireTime == now + 30 && decoded.serverAddresses.count == 2)

        let validator = NetConnectTokenValidator(key: key, protocolID: Self.protocolID, clock: { now + 10 })
        let contents = try validator.validate(decoded).get()
        #expect(contents.clientID == 42)
        #expect(contents.userData == Array("character 9".utf8))
        #expect(contents.clientToServerKey == token.clientToServerKey && contents.serverToClientKey == token.serverToClientKey)

        // Every check.
        #expect(NetConnectTokenValidator(key: .random(), protocolID: Self.protocolID, clock: { now }).validate(token) == .failure(.forged))
        #expect(NetConnectTokenValidator(key: key, protocolID: 7, clock: { now }).validate(token) == .failure(.wrongProtocol))
        #expect(NetConnectTokenValidator(key: key, protocolID: Self.protocolID, clock: { now + 30 }).validate(token) == .failure(.expired))
        #expect(NetConnectTokenValidator(key: key, protocolID: Self.protocolID, serverAddresses: ["zone2.example.com:7777"], clock: { now })
                    .validate(token) == .failure(.wrongServer))
        #expect((try? NetConnectTokenValidator(key: key, protocolID: Self.protocolID, serverAddresses: ["[2001:db8::1]:7777"], clock: { now })
                    .validate(token).get()) != nil)
        // The expire time is authenticated: extending it breaks the token.
        var extended = token
        extended.expireTime += 3600
        #expect(validator.validate(extended) == .failure(.forged))
        // Any changed byte of the sealed part breaks it.
        for i in stride(from: 0, to: NetConnectToken.sealedSize, by: 7) {
            var tampered = token
            tampered.sealedPrivateData[i] ^= 0x01
            #expect(validator.validate(tampered) == .failure(.forged))
        }
        // Malformed encodings throw.
        let bytes = token.encoded()
        for cut in [0, 7, 8, 40, bytes.count - 1] { #expect(throws: NetSecurityError.self) { try NetConnectToken(decoding: Array(bytes.prefix(cut))) } }
        #expect(throws: NetSecurityError.self) { try NetConnectToken(decoding: bytes + [0]) }
        // Issuer limits.
        #expect(throws: NetSecurityError.self) { try issuer.issue(clientID: 1, serverAddresses: []) }
        #expect(throws: NetSecurityError.self) { try issuer.issue(clientID: 1, serverAddresses: ["a"], userData: [UInt8](repeating: 0, count: 257)) }
        #expect(throws: NetSecurityError.self) { try issuer.issue(clientID: 1, serverAddresses: (0..<9).map { "s\($0):1" }) }
        // Keys print as hex and back, never in descriptions.
        #expect(NetKey(hex: key.hex) == key && NetKey(hex: "00") == nil && !"\(key)".contains(key.hex))
        // Two tokens never share keys.
        let other = try issuer.issue(clientID: 42, serverAddresses: ["a:1"])
        #expect(other.clientToServerKey != token.clientToServerKey && other.sealedPrivateData != token.sealedPrivateData)
    }

    @Test func replayWindowAndSessionKeys() {
        var window = NetReplayWindow()
        #expect(window.check(0) == .fresh)
        window.record(0)
        #expect(window.check(0) == .replayed)
        window.record(5)
        #expect(window.check(3) == .fresh) // out of order within the window
        window.record(3)
        #expect(window.check(3) == .replayed)
        window.record(300)
        #expect(window.check(44) == .stale && window.check(45) == .fresh && window.check(299) == .fresh)
        #expect(window.check(UInt64.max) == .stale)

        // Per-connection keys: the same token's keys with another salt or server nonce give other keys.
        let tokenKey = NetKey.random()
        let nonce = [UInt8](repeating: 1, count: 16)
        let a = NetPacketCrypto.sessionKey(tokenKey, salt: 1, serverNonce: nonce, direction: "c2s")
        let b = NetPacketCrypto.sessionKey(tokenKey, salt: 2, serverNonce: nonce, direction: "c2s")
        let c = NetPacketCrypto.sessionKey(tokenKey, salt: 1, serverNonce: [UInt8](repeating: 2, count: 16), direction: "c2s")
        let d = NetPacketCrypto.sessionKey(tokenKey, salt: 1, serverNonce: nonce, direction: "s2c")
        let packet = NetPacket.make(.keepAlive) { $0.bytes([1, 2, 3]) }
        let sealed = NetPacketCrypto.seal(packet, key: a, sequence: 9, protocolID: 1)
        #expect(sealed.count == packet.count + NetPacketCrypto.overhead)
        #expect(NetPacketCrypto.open(sealed, key: a, protocolID: 1) == packet)
        for other in [b, c, d] { #expect(NetPacketCrypto.open(sealed, key: other, protocolID: 1) == nil) }
        #expect(NetPacketCrypto.open(sealed, key: a, protocolID: 2) == nil) // protocol id is authenticated
    }

    // MARK: Connections

    @Test func tokenClientsConnectAndExchangeEncryptedUnderLoss() throws {
        let session = secureSession(conditions: LinkConditions(latency: 0.04, jitter: 0.03, loss: 0.1, duplicate: 0.1), seed: 11)
        let entity = session.server.world.spawn(Transform(position: Vec3(1, 2, 3)), Replicated(components: [Transform.componentName]))
        for i in 0..<3 {
            session.addClient(.connectToken(try issuer.issue(clientID: UInt64(100 + i), serverAddresses: ["test:1"], userData: [UInt8(i)])))
        }
        let secret = Array("the secret plan: meet at the old mill".utf8)
        var sentByClients = 0
        session.run(seconds: 4) { time in
            for client in session.clients where client.clientID != nil && Int(time * 60) % 20 == 0 {
                if client.send(message: secret + [UInt8(sentByClients % 256)]) { sentByClients += 1 }
            }
            for id in session.server.clients where Int(time * 60) % 30 == 0 {
                session.server.send(message: secret, to: id)
            }
            session.server.world.modify(Transform.self, for: entity) { $0.position.x = Float(time) }
        }
        #expect(session.clients.allSatisfy { $0.clientID != nil })
        #expect(Set(session.server.clients.compactMap { session.server.connectToken(of: $0)?.clientID }) == [100, 101, 102])
        for id in session.server.clients {
            let token = session.server.connectToken(of: id)!
            #expect(token.userData == [UInt8(token.clientID - 100)])
        }
        // Messages arrive (in order, once) both ways.
        let serverMessages = session.serverEvents.compactMap { if case .message(_, let m) = $0 { m } else { nil } }
        #expect(serverMessages.count >= sentByClients - 9 && serverMessages.count > 20) // the last few may be in flight
        #expect(session.clientEvents.allSatisfy { $0.filter { if case .message = $0 { true } else { false } }.count > 5 })
        #expect(session.clients.allSatisfy { ($0.newestState(of: session.server.world.ensureID(of: entity)!)?.components[Transform.componentName]) != nil })
        // Nothing on the wire carries the plaintext.
        let wire = session.serverEnd.sent + session.serverEnd.received
        #expect(wire.count > 500)
        #expect(!wire.contains { $0.count >= secret.count && contains($0, Array(secret.prefix(16))) })
        // Duplicated packets (10% of them) were dropped as replays; nothing else was.
        #expect(session.server.securityStats.replayedPackets > 0 && session.server.securityStats.forgedPackets == 0)
        #expect(session.clients.allSatisfy { $0.securityStats.forgedPackets == 0 })
    }

    @Test func clientWithoutValidTokenCannotConnect() throws {
        let now = NetClock.unixTime()
        let session = secureSession(addresses: ["zone1:7777"])
        let cases: [(String, NetClientSecurity)] = [
            ("insecure", .insecureDevelopment),
            ("wrong key", .connectToken(try NetConnectTokenIssuer(key: .random(), protocolID: Self.protocolID).issue(clientID: 1, serverAddresses: ["zone1:7777"]))),
            ("wrong protocol", .connectToken(try NetConnectTokenIssuer(key: key, protocolID: 99).issue(clientID: 2, serverAddresses: ["zone1:7777"]))),
            ("expired", .connectToken(try issuer.issue(clientID: 3, serverAddresses: ["zone1:7777"], validFor: 10, now: now - 60))),
            ("other server", .connectToken(try issuer.issue(clientID: 4, serverAddresses: ["zone2:7777"]))),
            ("tampered", .connectToken(try { () throws -> NetConnectToken in
                var token = try issuer.issue(clientID: 5, serverAddresses: ["zone1:7777"])
                token.sealedPrivateData[100] ^= 0x40
                return token
            }())),
            ("swapped keys", .connectToken(try { () throws -> NetConnectToken in
                // A real token with the client's keys replaced (someone else's sealed part).
                var token = try issuer.issue(clientID: 6, serverAddresses: ["zone1:7777"])
                token.clientToServerKey = .random()
                token.serverToClientKey = .random()
                return token
            }())),
        ]
        for (_, security) in cases { session.addClient(security, connectTimeout: 1.5) }
        let good = session.addClient(.connectToken(try issuer.issue(clientID: 7, serverAddresses: ["zone1:7777"])))
        session.run(seconds: 2)
        for (i, (name, _)) in cases.enumerated() {
            #expect(session.clients[i].state == .disconnected(.connectTimedOut), "\(name)")
            #expect(session.clientEvents[i] == [.disconnected(.connectTimedOut)], "\(name)")
        }
        #expect(good.clientID == NetClientID(1))
        #expect(session.server.clients == [NetClientID(1)])
        let stats = session.server.securityStats
        #expect(stats.unexpectedPackets > 0) // the insecure client's requests
        #expect(stats.rejectedTokens > 0 && stats.expiredTokens > 0)
        // The swapped keys can't open the server's challenge.
        #expect(session.clients[cases.count - 1].securityStats.forgedPackets > 0)
    }

    @Test func modifiedReplayedAndStalePacketsAreDropped() throws {
        let session = secureSession(seed: 3)
        let client = session.addClient(.connectToken(try issuer.issue(clientID: 1, serverAddresses: ["a"])))
        session.run(seconds: 0.5)
        #expect(client.clientID != nil)
        let baseline = session.server.securityStats

        var early: [[UInt8]] = [] // the client's first connected packets, replayed much later
        var recordingEarly = true
        var modified = 0, replayed = 0, stale = 0
        var expectStale = false
        session.serverEnd.filter = { datagrams in
            var out: [NetDatagram] = []
            for d in datagrams {
                if recordingEarly { early.append(d.bytes) }
                if early.count >= 20 { recordingEarly = false }
                out.append(d)
                guard d.bytes.count > 20 else { continue }
                // A copy with one bit changed after the header and sequence (ciphertext or tag).
                var changed = d.bytes
                changed[12 + (modified * 7) % (changed.count - 12)] ^= UInt8(1 << (modified % 8))
                out.insert(NetDatagram(from: d.from, bytes: changed), at: out.count - 1)
                modified += 1
                // And the original again (a replay).
                out.append(d)
                replayed += 1
            }
            if expectStale, !early.isEmpty {
                out.append(NetDatagram(from: session.clientEnds[0].id, bytes: early.removeFirst()))
                stale += 1
            }
            return out
        }
        var sent = 0
        session.run(seconds: 15) { time in
            // Once the client sent 300 more packets than the early ones, those are stale.
            expectStale = (client.connectionStats?.packetsSent ?? 0) > 400
            if Int(time * 60) % 6 == 0, client.send(message: [UInt8(sent % 256), 1, 2, 3]) { sent += 1 }
        }
        let serverMessages = session.serverEvents.compactMap { if case .message(_, let m) = $0 { m } else { nil } }
        let stats = session.server.securityStats
        #expect(modified > 300 && stale > 10)
        #expect(stats.forgedPackets - baseline.forgedPackets == modified)
        #expect(stats.replayedPackets - baseline.replayedPackets == replayed)
        #expect(stats.stalePackets - baseline.stalePackets == stale)
        // The connection never noticed: every message arrived once, in order, unchanged.
        #expect(client.clientID != nil && session.server.clients.count == 1)
        #expect(serverMessages.count >= sent - 3)
        #expect(serverMessages.enumerated().allSatisfy { $0.element == [UInt8($0.offset % 256), 1, 2, 3] })

        // The client side drops modified server packets the same way.
        var toClient = 0
        session.clientEnds[0].filter = { datagrams in
            datagrams.flatMap { d -> [NetDatagram] in
                var changed = d.bytes
                changed[changed.count - 1] ^= 0x80 // the tag
                toClient += 1
                return [NetDatagram(from: d.from, bytes: changed), d]
            }
        }
        let before = client.securityStats.forgedPackets
        session.run(seconds: 1)
        #expect(client.securityStats.forgedPackets - before == toClient && toClient >= 30)
        #expect(client.clientID != nil)
    }

    @Test func handshakeDoesNotAmplifyAndIsRateLimited() throws {
        let network = LoopbackNetwork()
        let serverEnd = network.makeEndpoint()
        let server = NetServer(world: World(), transport: serverEnd,
                               security: .connectTokens(NetConnectTokenValidator(key: key, protocolID: Self.protocolID)))
        let token = try issuer.issue(clientID: 77, serverAddresses: ["a"])
        func request(salt: UInt64, _ token: NetConnectToken = token) -> [UInt8] {
            NetPacket.make(.tokenRequest) { w in
                w.u64(token.protocolID)
                w.u64(token.expireTime)
                w.u64(salt)
                w.bytes(token.sealedPrivateData)
            }
        }
        // A sniffed request replayed from someone else's address: a challenge goes there, but
        // it is a tenth of the request's size and useless without the token's keys.
        let victim = network.makeEndpoint()
        let attacker = network.makeEndpoint()
        _ = victim
        var sent = 0
        for salt in 0..<100 as Range<UInt64> {
            let packet = request(salt: salt)
            sent += packet.count
            attacker.send(packet, to: serverEnd.id)
        }
        // Garbage and forged tokens get nothing.
        let forged = try NetConnectTokenIssuer(key: .random(), protocolID: Self.protocolID).issue(clientID: 1, serverAddresses: ["a"])
        let strangers = (0..<50).map { _ in network.makeEndpoint() }
        for (i, s) in strangers.enumerated() {
            s.send(request(salt: UInt64(i), forged), to: serverEnd.id)
            s.send([0x53, 0x4E, NetPacket.version, NetPacket.Kind.tokenResponse.rawValue] + [UInt8](repeating: 7, count: 800), to: serverEnd.id)
        }
        server.update(time: 0)
        let answers = attacker.receive()
        let received = answers.reduce(0) { $0 + $1.bytes.count }
        #expect(answers.count == 20) // the burst; the other 80 were over the rate limit
        #expect(server.securityStats.rateLimited == 80)
        #expect(answers.allSatisfy { $0.bytes.count == 4 + 8 + 8 + 16 + 16 + 16 })
        #expect(received * 10 <= sent)
        #expect(strangers.allSatisfy { $0.receive().isEmpty })
        #expect(server.securityStats.rejectedTokens == 100 && server.clients.isEmpty)

        // The limit refills at 10 per second.
        for salt in 200..<230 as Range<UInt64> { attacker.send(request(salt: salt), to: serverEnd.id) }
        server.update(time: 1)
        #expect(attacker.receive().count == 10)

        // A response whose mac is wrong, or bound to another address, is refused.
        let c2s = token.clientToServerKey.bytes
        func response(salt: UInt64, nonce: [UInt8], mac: [UInt8]) -> [UInt8] {
            let inner = NetPacketCrypto.seal(NetPacket.make(.tokenResponse) { $0.bytes(nonce); $0.bytes(mac) }, key: c2s, sequence: 5,
                                             protocolID: Self.protocolID)
            return NetPacket.make(.tokenResponse) { w in
                w.u64(token.protocolID)
                w.u64(token.expireTime)
                w.u64(salt)
                w.bytes(token.sealedPrivateData)
            } + inner.dropFirst(NetPacket.headerSize)
        }
        let challenge = NetPacketCrypto.open(answers[0].bytes, key: token.serverToClientKey.bytes, protocolID: Self.protocolID)!
        var r = ByteReader(challenge)
        r.offset = NetPacket.headerSize
        let salt = try r.u64(), nonce = try r.bytes(16), mac = try r.bytes(16)
        let elsewhere = network.makeEndpoint()
        elsewhere.send(response(salt: salt, nonce: nonce, mac: mac), to: serverEnd.id)
        attacker.send(response(salt: salt, nonce: nonce, mac: [UInt8](repeating: 0, count: 16)), to: serverEnd.id)
        server.update(time: 2)
        #expect(server.clients.isEmpty && server.securityStats.rejectedChallenges == 2)
        // From the right address, with the keys, it connects, once.
        attacker.send(response(salt: salt, nonce: nonce, mac: mac), to: serverEnd.id)
        server.update(time: 2.1)
        #expect(server.clients == [NetClientID(1)] && server.connectToken(of: NetClientID(1))?.clientID == 77)
        server.disconnect(NetClientID(1))
        attacker.send(response(salt: salt, nonce: nonce, mac: mac), to: serverEnd.id)
        server.update(time: 2.2)
        #expect(server.clients.isEmpty && server.securityStats.rejectedChallenges == 3) // a challenge admits once
    }

    @Test func oneConnectionPerTokenClientIDAndServerFull() throws {
        let session = secureSession(seed: 5)
        session.server.maxClients = 2
        let shared = try issuer.issue(clientID: 9, serverAddresses: ["a"])
        let first = session.addClient(.connectToken(shared))
        session.run(seconds: 0.5)
        let second = session.addClient(.connectToken(shared), connectTimeout: 1)
        session.run(seconds: 1.5)
        #expect(first.clientID != nil && second.state == .disconnected(.connectTimedOut))
        #expect(session.server.securityStats.duplicateClients > 0)
        // Server full: told so (encrypted, to the token's holder only).
        session.addClient(.connectToken(try issuer.issue(clientID: 10, serverAddresses: ["a"])))
        let third = session.addClient(.connectToken(try issuer.issue(clientID: 11, serverAddresses: ["a"])))
        session.run(seconds: 0.5)
        #expect(third.state == .disconnected(.serverFull))
        // Once the first leaves, the same token connects again (new session keys).
        first.disconnect()
        session.run(seconds: 0.2)
        let again = session.addClient(.connectToken(shared))
        session.run(seconds: 0.5)
        #expect(again.clientID != nil && again.clientID != first.clientID)
    }

    /// Over a TLS channel (wss://) the token is still required, but the server answers it with
    /// `accepted` directly and packets carry no second encryption (what browser clients, which
    /// have no swift-crypto, rely on). Peers on other channels of the same server still encrypt.
    @Test func tlsChannelsNeedTokensButNotPacketEncryption() throws {
        let session = secureSession(seed: 9)
        var tlsPeers: Set<PeerID> = []
        final class Server: NetTransport {
            let inner: Intercept
            var tlsPeers: () -> Set<PeerID>
            init(_ inner: Intercept, tlsPeers: @escaping () -> Set<PeerID>) { self.inner = inner; self.tlsPeers = tlsPeers }
            func send(_ bytes: [UInt8], to peer: PeerID) { inner.send(bytes, to: peer) }
            func receive() -> [NetDatagram] { inner.receive() }
            func isChannelSecure(_ peer: PeerID) -> Bool { tlsPeers().contains(peer) }
        }
        let server = NetServer(world: World(), transport: Server(session.serverEnd, tlsPeers: { tlsPeers }),
                               security: .connectTokens(NetConnectTokenValidator(key: key, protocolID: Self.protocolID)))
        func client(_ security: NetClientSecurity, tls: Bool) -> (NetClient, Intercept) {
            let end = Intercept(session.network.makeEndpoint())
            end.channelSecure = tls
            if tls { tlsPeers.insert(end.id) }
            let c = NetClient(world: World(), transport: end, server: session.serverEnd.id, security: security)
            c.connectTimeout = 1
            return (c, end)
        }
        let (web, webEnd) = client(.connectToken(try issuer.issue(clientID: 1, serverAddresses: ["a"])), tls: true)
        let (udp, udpEnd) = client(.connectToken(try issuer.issue(clientID: 2, serverAddresses: ["a"])), tls: false)
        let (noToken, _) = client(.insecureDevelopment, tls: true)
        let (forged, _) = client(.connectToken(try NetConnectTokenIssuer(key: .random(), protocolID: Self.protocolID)
            .issue(clientID: 3, serverAddresses: ["a"])), tls: true)
        let clients = [web, udp, noToken, forged]
        let marker = Array("plaintext inside TLS".utf8)
        var time = 0.0
        for frame in 0..<120 {
            session.network.now = time
            server.update(time: time)
            _ = server.pollEvents()
            for c in clients {
                c.update(dt: 1.0 / 60)
                _ = c.pollEvents()
            }
            if frame % 10 == 0 { web.send(message: marker); udp.send(message: marker) }
            time += 1.0 / 60
        }
        #expect(web.clientID != nil && udp.clientID != nil)
        #expect(noToken.state == .disconnected(.connectTimedOut) && forged.state == .disconnected(.connectTimedOut))
        #expect(Set(server.clients.compactMap { server.connectToken(of: $0)?.clientID }) == [1, 2])
        func carries(_ wire: [[UInt8]]) -> Bool { wire.contains { contains($0, marker) } }
        #expect(carries(webEnd.sent)) // TLS would encrypt these
        #expect(!carries(udpEnd.sent))
        // No challenge over TLS: the first answer to the web client was `accepted`.
        #expect(NetPacket.parse(webEnd.received.first ?? [])?.0 == .accepted)
        #expect(NetPacket.parse(udpEnd.received.first ?? [])?.0 == .tokenChallenge)
    }

    // MARK: Fuzzing

    /// A million random and mutated packets at secure and insecure servers and clients (see
    /// NetDecoderFuzzer); `NetZone fuzz --seconds 86400` (Scripts/net-fuzz.sh) is the long run.
    @Test func fuzzOneMillionPackets() {
        let report = NetDecoderFuzzer(seed: 0xF022).run(packets: 1_000_000, seconds: nil)
        print("NetDecoderFuzzer: \(report.summary)")
        #expect(report.packets >= 1_000_000)
        #expect(report.healthy)
        #expect(report.secureDisconnects == 0 && report.tokensValidated == 0)
        #expect(report.serverSecurity.forgedPackets > 10_000 && report.clientSecurity.forgedPackets > 10_000)
        #expect(report.insecureRejected > 100_000)
        #expect(report.strangerBytesOut <= report.strangerBytesIn / 100)
    }

    private func contains(_ haystack: [UInt8], _ needle: [UInt8]) -> Bool {
        guard haystack.count >= needle.count else { return false }
        for i in 0...(haystack.count - needle.count) where haystack[i..<(i + needle.count)].elementsEqual(needle) { return true }
        return false
    }
}
