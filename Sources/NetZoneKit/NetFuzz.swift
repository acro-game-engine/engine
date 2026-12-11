#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineNet

// A fuzzer for everything that decodes packets from the network (ACRO_NEEDS item 3, "a fuzzer
// runs a day against the decoder without a crash"; docs/Networking.md, "Fuzzing"). Four live
// server / client pairs over a lossy LoopbackNetwork exchange real traffic (snapshots of moving
// entities, inputs, reliable messages): two with connect tokens and encryption, two in
// insecure development mode, whose plaintext decoders (connection header, acks, reliable
// messages, client updates, snapshot fragments, snapshots, compression) are then reachable.
// Every step, random and mutated copies of recorded packets (bit flips, interesting values,
// truncation, extension, splices, changed kinds) are injected into each endpoint as if they came
// from its peer, or from strangers; mutated connect tokens go through the token decoder and
// validator. What it checks: no crash, no hang; the secure pairs never disconnect and keep
// delivering messages (an unauthenticated packet must not affect them); the servers never send
// strangers more bytes than they sent (no amplification). Insecure pairs may legitimately be
// disconnected by a forged packet; they are rebuilt and counted.

@MainActor
public final class NetDecoderFuzzer {
    public struct Report: Sendable {
        public var packets = 0
        public var tokens = 0
        public var seconds = 0.0
        public var steps = 0
        /// What the secure servers and clients dropped, summed.
        public var serverSecurity = NetSecurityStats()
        public var clientSecurity = NetSecurityStats()
        /// Packets the insecure endpoints rejected as malformed.
        public var insecureRejected = 0
        /// Insecure pairs rebuilt after a forged packet ended their connection.
        public var insecureReconnects = 0
        /// Secure pairs that lost their connection (must stay 0).
        public var secureDisconnects = 0
        /// Reliable messages the secure servers received during the run (must keep growing).
        public var secureMessages = 0
        /// Bytes strangers injected into the servers, and bytes the servers sent back to them.
        public var strangerBytesIn = 0
        public var strangerBytesOut = 0
        /// Mutated tokens that still decoded / still validated (the latter must stay 0).
        public var tokensDecoded = 0
        public var tokensValidated = 0

        public var healthy: Bool {
            secureDisconnects == 0 && tokensValidated == 0 && strangerBytesOut <= strangerBytesIn && secureMessages > 0
        }

        public var summary: String {
            let s = serverSecurity, c = clientSecurity
            return "\(packets) packets + \(tokens) tokens in \(String(format: "%.0f", seconds)) s (\(steps) steps): "
                + "secure servers dropped \(s.total) (forged \(s.forgedPackets), replayed \(s.replayedPackets), stale \(s.stalePackets), "
                + "tokens \(s.rejectedTokens) + expired \(s.expiredTokens), challenges \(s.rejectedChallenges), duplicates \(s.duplicateClients), "
                + "other mode \(s.unexpectedPackets)), secure clients dropped \(c.total) (forged \(c.forgedPackets), replayed \(c.replayedPackets), "
                + "stale \(c.stalePackets)), insecure rejected \(insecureRejected), insecure reconnects \(insecureReconnects), "
                + "secure disconnects \(secureDisconnects), secure messages \(secureMessages), "
                + "strangers \(strangerBytesIn) B in / \(strangerBytesOut) B out, mutated tokens decoded \(tokensDecoded) validated \(tokensValidated)"
                + (healthy ? "" : " UNHEALTHY")
        }
    }

    /// Wraps an endpoint: records what it received (the corpus), adds injected datagrams, and
    /// drops (but counts) what it sends to strangers.
    final class Tap: NetTransport {
        let inner: LoopbackTransport
        var peer: PeerID?
        var injected: [NetDatagram] = []
        var recent: [[UInt8]] = []
        var first: [[UInt8]] = []
        var bytesToStrangers = 0
        private var cursor = 0

        init(_ inner: LoopbackTransport) { self.inner = inner }

        func send(_ bytes: [UInt8], to peer: PeerID) {
            guard peer == self.peer || self.peer == nil else {
                bytesToStrangers += bytes.count
                return
            }
            inner.send(bytes, to: peer)
        }

        func receive() -> [NetDatagram] {
            let real = inner.receive()
            for datagram in real {
                if first.count < 24 {
                    first.append(datagram.bytes)
                } else if recent.count < 256 {
                    recent.append(datagram.bytes)
                } else {
                    recent[cursor] = datagram.bytes
                    cursor = (cursor + 1) % 256
                }
            }
            defer { injected = [] }
            return real + injected
        }

        var corpus: [[UInt8]] { first + recent }
    }

    @MainActor final class Pair {
        let secure: Bool
        let network: LoopbackNetwork
        let serverTap: Tap
        let clientTap: Tap
        let server: NetServer
        let client: NetClient
        let token: NetConnectToken?
        var movers: [Entity] = []
        var time = 0.0
        var messages = 0

        init(secure: Bool, key: NetKey, seed: UInt64) throws {
            self.secure = secure
            network = LoopbackNetwork(conditions: LinkConditions(latency: 0.02, jitter: 0.01, loss: 0.02, duplicate: 0.02), seed: seed)
            serverTap = Tap(network.makeEndpoint())
            clientTap = Tap(network.makeEndpoint())
            serverTap.peer = clientTap.inner.id
            clientTap.peer = serverTap.inner.id
            let world = World()
            if secure {
                let validator = NetConnectTokenValidator(key: key, protocolID: NetZone.protocolID)
                server = NetServer(world: world, transport: serverTap, security: .connectTokens(validator))
                let issued = try NetZone.developmentToken(key: key, serverAddress: "loopback")
                token = issued
                client = NetClient(world: World(), transport: clientTap, server: serverTap.inner.id, security: .connectToken(issued))
            } else {
                server = NetServer(world: world, transport: serverTap, security: .insecureDevelopment)
                token = nil
                client = NetClient(world: World(), transport: clientTap, server: serverTap.inner.id, security: .insecureDevelopment)
            }
            server.handshakeRateLimit = .unlimited
            server.timeout = 3
            client.timeout = 3
            for i in 0..<12 {
                movers.append(world.spawn(Transform(position: Vec3(Float(i), 0, 0)), Name("mover \(i)"),
                                          Replicated(components: NetZone.replicated)))
            }
        }

        func step() {
            let dt = 1.0 / 30.0
            network.now = time
            for (i, entity) in movers.enumerated() {
                let angle = Float(time) + Float(i)
                server.world.modify(Transform.self, for: entity) { $0.position = Vec3(cos(angle) * 5, Float(i), sin(angle) * 5) }
            }
            server.update(time: time)
            for event in server.pollEvents() {
                if case .message(let id, _) = event {
                    messages += 1
                    server.send(message: [UInt8](repeating: UInt8(truncatingIfNeeded: messages), count: 20), to: id)
                }
                if case .connected(let id) = event { _ = server.takeInputs(from: id, max: 64) }
            }
            for id in server.clients { _ = server.takeInputs(from: id, max: 64) }
            client.update(dt: dt)
            _ = client.pollEvents()
            if client.clientID != nil {
                client.sendInput(NetZone.encode(x: Float(time), z: 1))
                if Int(time * 30) % 3 == 0 { client.send(message: Array("hello \(time)".utf8)) }
            }
            time += dt
        }

        var connected: Bool { client.clientID != nil && !server.clients.isEmpty }
    }

    private var rng: Generator
    private let key = NetKey.random()
    private var pairs: [Pair] = []
    private var report = Report()
    private var spentSecure = NetSecurityStats()

    public init(seed: UInt64) {
        rng = Generator(state: seed)
    }

    /// Runs until `packets` were injected or `seconds` passed (whichever is set and first);
    /// `progress` gets the report every `reportEvery` seconds.
    public func run(packets: Int?, seconds: Double?, reportEvery: Double = 10, progress: (Report) -> Void = { _ in }) -> Report {
        let start = Date()
        var nextProgress = reportEvery
        pairs = (0..<4).map { try! Pair(secure: $0 < 2, key: key, seed: rng.next()) }
        for pair in pairs { warm(pair) }
        while true {
            let elapsed = Date().timeIntervalSince(start)
            report.seconds = elapsed
            if let packets, report.packets >= packets { break }
            if let seconds, elapsed >= seconds { break }
            if elapsed >= nextProgress {
                nextProgress += reportEvery
                progress(snapshot())
            }
            fuzzStep()
        }
        return snapshot()
    }

    private func warm(_ pair: Pair) {
        for _ in 0..<90 where !pair.connected || pair.time < 1 { pair.step() }
    }

    private func snapshot() -> Report {
        var r = report
        for pair in pairs where pair.secure {
            r.serverSecurity = r.serverSecurity + pair.server.securityStats
            r.clientSecurity = r.clientSecurity + pair.client.securityStats
            r.secureMessages += pair.messages
        }
        for pair in pairs where !pair.secure { r.insecureRejected += pair.server.rejectedPackets + pair.client.stats.malformed }
        for pair in pairs { r.strangerBytesOut += pair.serverTap.bytesToStrangers }
        r.serverSecurity = r.serverSecurity + spentSecure
        return r
    }

    private func fuzzStep() {
        report.steps += 1
        for index in pairs.indices {
            let pair = pairs[index]
            // Into the server from its client (or strangers), into the client from its server.
            inject(into: pair.serverTap, corpus: pair.serverTap.corpus + pair.clientTap.corpus, legit: pair.clientTap.inner.id, count: 120,
                   strangers: true, plaintext: !pair.secure)
            inject(into: pair.clientTap, corpus: pair.clientTap.corpus + pair.serverTap.corpus, legit: pair.serverTap.inner.id, count: 80,
                   strangers: false, plaintext: !pair.secure)
            pair.step()
            if !pair.connected {
                if pair.secure {
                    report.secureDisconnects += 1
                } else {
                    report.insecureReconnects += 1
                }
                retire(index)
            }
        }
        // A fresh token each time (the pairs' tokens expire after 5 minutes of a long run).
        if report.steps % 4 == 0, let token = try? NetZone.developmentToken(key: key, serverAddress: "loopback") { fuzzTokens(token, count: 64) }
    }

    private func retire(_ index: Int) {
        let old = pairs[index]
        if old.secure {
            spentSecure = spentSecure + old.server.securityStats
            report.secureMessages += old.messages
        } else {
            report.insecureRejected += old.server.rejectedPackets + old.client.stats.malformed
        }
        report.strangerBytesOut += old.serverTap.bytesToStrangers
        let pair = try! Pair(secure: old.secure, key: key, seed: rng.next())
        warm(pair)
        pairs[index] = pair
    }

    private func inject(into tap: Tap, corpus: [[UInt8]], legit: PeerID, count: Int, strangers: Bool, plaintext: Bool) {
        for _ in 0..<count {
            let base: [UInt8]
            if corpus.isEmpty || rng.below(16) == 0 {
                base = (0..<rng.below(1300)).map { _ in UInt8(truncatingIfNeeded: rng.next()) }
            } else {
                base = corpus[rng.below(corpus.count)]
            }
            var bytes = rng.below(20) == 0 ? base : mutate(base, corpus: corpus)
            if bytes.count > 1400 { bytes.removeLast(bytes.count - 1400) }
            let stranger = strangers && rng.below(5) == 0
            let from = stranger ? PeerID(1000 + UInt64(rng.below(64))) : legit
            // A forged plaintext "disconnect" (kind 7) ends an insecure connection, as it may;
            // mostly make it a keep-alive so the pair lives long enough to reach deeper decoders.
            if plaintext, !stranger, bytes.count > 3, bytes[3] == 7, rng.below(32) != 0 { bytes[3] = 6 }
            if stranger { report.strangerBytesIn += bytes.count }
            tap.injected.append(NetDatagram(from: from, bytes: bytes))
            report.packets += 1
        }
    }

    private func mutate(_ input: [UInt8], corpus: [[UInt8]]) -> [UInt8] {
        var b = input
        let interesting8: [UInt8] = [0, 1, 2, 0x7F, 0x80, 0xFE, 0xFF, 64, 16]
        let interesting32: [UInt32] = [0, 1, 0x7F, 0x80, 0xFF, 0xFFFF, 0x8000_0000, 0x7FFF_FFFF, 0xFFFF_FFFF, 1200, 1000, 65535]
        for _ in 0..<(1 + rng.below(4)) {
            switch rng.below(11) {
            case 0 where !b.isEmpty: // flip a bit
                let i = rng.below(b.count)
                b[i] ^= 1 << UInt8(rng.below(8))
            case 1 where !b.isEmpty: // a random byte
                b[rng.below(b.count)] = UInt8(truncatingIfNeeded: rng.next())
            case 2 where !b.isEmpty: // an interesting byte
                b[rng.below(b.count)] = interesting8[rng.below(interesting8.count)]
            case 3 where b.count > 4: // an interesting 32-bit value
                let i = rng.below(b.count - 3)
                let v = interesting32[rng.below(interesting32.count)]
                for k in 0..<4 { b[i + k] = UInt8(truncatingIfNeeded: v >> (8 * UInt32(k))) }
            case 4 where !b.isEmpty: // truncate
                b.removeLast(1 + rng.below(b.count))
            case 5: // extend
                b += (0..<(1 + rng.below(64))).map { _ in UInt8(truncatingIfNeeded: rng.next()) }
            case 6: // insert a byte
                b.insert(UInt8(truncatingIfNeeded: rng.next()), at: rng.below(b.count + 1))
            case 7 where b.count > 1: // delete a range
                let i = rng.below(b.count)
                b.removeSubrange(i..<min(b.count, i + 1 + rng.below(16)))
            case 8 where b.count > 3: // another packet kind
                b[3] = UInt8(rng.below(16))
            case 9 where !corpus.isEmpty: // splice with another packet
                let other = corpus[rng.below(corpus.count)]
                let cut = rng.below(b.count + 1)
                let from = rng.below(other.count + 1)
                b = Array(b[..<cut]) + Array(other[from...])
            case 10 where b.count > 8: // a varint-looking run
                let i = rng.below(b.count - 4)
                for k in 0..<4 { b[i + k] = 0x80 | UInt8(rng.below(128)) }
            default:
                break
            }
        }
        return b
    }

    private func fuzzTokens(_ token: NetConnectToken, count: Int) {
        let encoded = token.encoded()
        let validator = NetConnectTokenValidator(key: key, protocolID: NetZone.protocolID)
        for _ in 0..<count {
            let bytes = mutate(encoded, corpus: [])
            report.tokens += 1
            guard bytes != encoded, let decoded = try? NetConnectToken(decoding: bytes) else { continue }
            report.tokensDecoded += 1
            // The public part may differ harmlessly (keys, addresses: the client's copy); what
            // the server trusts is the sealed part and the fields it authenticates.
            if decoded.sealedPrivateData != token.sealedPrivateData || decoded.protocolID != token.protocolID
                || decoded.expireTime != token.expireTime, case .success = validator.validate(decoded) {
                report.tokensValidated += 1
            }
        }
    }

    struct Generator {
        var state: UInt64
        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var z = state
            z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
            z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
            return z ^ (z >> 31)
        }
        mutating func below(_ n: Int) -> Int { n <= 1 ? 0 : Int(next() % UInt64(n)) }
    }
}

extension NetSecurityStats {
    static func + (a: Self, b: Self) -> Self {
        var r = a
        r.rejectedTokens += b.rejectedTokens
        r.expiredTokens += b.expiredTokens
        r.forgedPackets += b.forgedPackets
        r.replayedPackets += b.replayedPackets
        r.stalePackets += b.stalePackets
        r.rateLimited += b.rateLimited
        r.rejectedChallenges += b.rejectedChallenges
        r.duplicateClients += b.duplicateClients
        r.unexpectedPackets += b.unexpectedPackets
        return r
    }
}
