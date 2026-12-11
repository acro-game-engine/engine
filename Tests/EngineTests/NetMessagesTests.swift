import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

// Message types for the tests (top level, so their default names are plain).
struct NMCastRequest: NetMessage, Equatable {
    var ability: UInt32
    var target: UInt64?
    var aim: SIMD3<Float>
}

struct NMCombatLog: NetMessage, Equatable {
    enum Kind: String, Codable { case hit, miss, crit }
    var source: UInt32
    var target: UInt32
    var kind: Kind
    var amount: Int32
}

struct NMRosterEntry: Codable, Equatable {
    var name: String
    var level: UInt8
    var rank: Int
    var note: String?
    var online: Bool
}

struct NMGuildRoster: NetMessage, Equatable {
    var guild: String
    var members: [NMRosterEntry]
}

struct NMChat: NetRequest, Equatable {
    var text: String
    @MainActor func handle(_ context: NetMessageContext) throws {
        guard !text.isEmpty else { throw NetMessageRejected("empty chat") }
        context.messages.broadcast(NMChatLine(from: context.client.value, text: text))
    }
}

struct NMChatLine: NetMessage, Equatable {
    var from: UInt32
    var text: String
}

/// Everything the compact coder has to get right.
struct NMEverything: Codable, Equatable {
    enum Effect: Codable, Equatable {
        case none
        case damage(Int, school: String)
        case heal(amount: Double)
        indirect case chain(Effect, Effect)
    }
    struct Inner: Codable, Equatable {
        var a: Int8
        var b: [UInt16]
    }
    var bool = true
    var i = -123_456_789
    var i8: Int8 = -128
    var i16: Int16 = -32768
    var i32 = Int32.min
    var i64 = Int64.max
    var u = UInt.max
    var u8: UInt8 = 255
    var u16: UInt16 = 65535
    var u32 = UInt32.max
    var u64 = UInt64.max
    var f: Float = -0.1
    var d = Double.pi
    var s = "héllo, wörld ✨"
    var empty = ""
    var some: Int? = 7
    var none: Int?
    var nested: Int?? = .some(nil)
    var optionalArray: [Int?] = [1, nil, 3]
    var inner = Inner(a: -1, b: [1, 2, 300])
    var innerOptional: Inner?
    var effects: [Effect] = [.none, .damage(42, school: "fire"), .heal(amount: 1.5), .chain(.heal(amount: 2), .damage(1, school: ""))]
    var map: [String: Int] = ["a": 1, "bb": -2]
    var intMap: [Int: String] = [3: "three", -1: "minus one"]
    var set: Set<String> = ["x", "y"]
    var vector = SIMD3<Float>(1, 2, 3)
    var bytes: [UInt8] = [0, 1, 255]
    var entity = EntityID(high: 1, low: 2)
}

struct NMKeyed: NetMessage, Equatable {
    static var netEncoding: NetMessageEncoding { .keyed }
    var a: Int
    var b: String
}

@MainActor @Suite struct NetMessagesTests {
    static let version: UInt32 = 7

    @MainActor final class Session {
        let network: LoopbackNetwork
        let server: NetServer
        let serverMessages: NetServerMessages
        var clients: [NetClient] = []
        var clientMessages: [NetClientMessages] = []
        var time = 0.0
        var serverEvents: [NetServerEvent] = []
        var clientEvents: [[NetClientEvent]] = []
        /// Clients without a typed-message layer.
        var rawClients: [NetClient] = []

        init(conditions: LinkConditions = .perfect, seed: UInt64 = 1, clients count: Int = 1, versions: [UInt32]? = nil) {
            network = LoopbackNetwork(conditions: conditions, seed: seed)
            server = NetServer(world: World(), transport: network.makeEndpoint(), security: .insecureDevelopment, secret: 99)
            serverMessages = NetServerMessages(server: server, protocolVersion: NetMessagesTests.version)
            for i in 0..<count { addClient(version: versions?[i] ?? NetMessagesTests.version) }
        }

        func addClient(version: UInt32) {
            let serverID = (server.transport as! LoopbackTransport).id
            let client = NetClient(world: World(), transport: network.makeEndpoint(), server: serverID, security: .insecureDevelopment, salt: UInt64(clients.count + 1) * 31)
            clients.append(client)
            clientMessages.append(NetClientMessages(client: client, protocolVersion: version))
            clientEvents.append([])
        }

        func run(seconds: Double, body: (Double) -> Void = { _ in }) {
            let dt = 1.0 / 60.0
            for _ in 0..<Int((seconds / dt).rounded()) {
                body(time)
                network.now = time
                server.update(time: time)
                serverEvents += serverMessages.update(time: time)
                for (i, client) in clients.enumerated() {
                    client.update(dt: dt)
                    clientEvents[i] += clientMessages[i].update()
                }
                for client in rawClients {
                    client.update(dt: dt)
                    _ = client.pollEvents()
                }
                time += dt
            }
        }
    }

    // MARK: Encoding

    @Test func compactRoundTripsEveryShape() throws {
        let value = NMEverything()
        let bytes = try NetCompactEncoder().encode(value)
        #expect(try NetCompactDecoder().decode(NMEverything.self, from: bytes) == value)
        var other = NMEverything()
        other.nested = .none
        other.innerOptional = .init(a: 5, b: [])
        other.none = 0
        other.effects = []
        other.map = [:]
        #expect(try NetCompactDecoder().decode(NMEverything.self, from: NetCompactEncoder().encode(other)) == other)
        // Every truncation is rejected (throws, never traps).
        for n in 0..<bytes.count {
            #expect(throws: (any Error).self) { try NetCompactDecoder().decode(NMEverything.self, from: Array(bytes[0..<n])) }
        }
        #expect(throws: (any Error).self) { try NetCompactDecoder().decode(NMEverything.self, from: bytes + [0]) }
    }

    @Test func compactIsSmallerThanJSON() throws {
        let cast = NMCastRequest(ability: 1234, target: 0x1234_5678, aim: SIMD3(1.5, -2, 30))
        let log = NMCombatLog(source: 17, target: 4096, kind: .crit, amount: 1250)
        let roster = NMGuildRoster(guild: "Knights of Doug", members: (0..<20).map {
            NMRosterEntry(name: "Member\($0)", level: UInt8(10 + $0), rank: $0 % 5, note: $0 % 3 == 0 ? "officer" : nil, online: $0 % 2 == 0)
        })
        var lines: [String] = []
        func compare<T: Codable>(_ name: String, _ value: T) throws -> (Int, Int, Int) {
            let compact = try NetCompactEncoder().encode(value).count
            let keyed = try NetBinaryEncoder().encode(value).count
            let encoder = JSONEncoder()
            encoder.outputFormatting = .sortedKeys
            let json = try encoder.encode(value).count
            lines.append("\(name): compact \(compact) B, keyed binary \(keyed) B, JSON \(json) B")
            return (compact, keyed, json)
        }
        let c = try compare("CastRequest", cast)
        let l = try compare("CombatLog", log)
        let r = try compare("GuildRoster(20)", roster)
        print(lines.joined(separator: "\n"))
        #expect(c.0 <= 24 && c.0 * 2 < c.2)
        #expect(l.0 <= 12 && l.0 * 4 < l.2)
        #expect(r.0 * 2 < r.2)
        #expect(c.0 < c.1 && l.0 < l.1 && r.0 < r.1)
    }

    @Test func messageIDsAreStableHashesOfNames() {
        #expect(NMCastRequest.netName == "NMCastRequest")
        #expect(NMCastRequest.netID == NetMessageFrame.id(of: "NMCastRequest"))
        #expect(NetMessageFrame.id(of: "") == 0x811C_9DC5)
        #expect(NetMessageFrame.id(of: "a") == 0xE40C_292C) // FNV-1a test vector
        #expect(NMCastRequest.netID != NMChat.netID)
    }

    // MARK: Server and client

    @Test func requestsAndEventsRoundTrip() throws {
        let session = Session(conditions: LinkConditions(latency: 0.03, jitter: 0.01, loss: 0.05), clients: 3)
        var casts: [(NetClientID, NMCastRequest)] = []
        session.serverMessages.on(NMCastRequest.self) { request, context in
            casts.append((context.client, request))
            context.reply(NMCombatLog(source: context.client.value, target: 9, kind: .hit, amount: Int32(request.ability)))
        }
        session.serverMessages.register(NMChat.self)
        var logs: [[NMCombatLog]] = [[], [], []]
        var chat: [[NMChatLine]] = [[], [], []]
        for i in 0..<3 {
            session.clientMessages[i].on(NMCombatLog.self) { logs[i].append($0) }
            session.clientMessages[i].on(NMChatLine.self) { chat[i].append($0) }
        }
        session.run(seconds: 1)
        // `.connected` on both sides only once the version check passed.
        #expect(session.serverMessages.verifiedClients.count == 3)
        #expect(session.serverEvents.filter { if case .connected = $0 { true } else { false } }.count == 3)
        for i in 0..<3 {
            #expect(session.clientMessages[i].isVerified)
            #expect(session.clientEvents[i] == [.connected(session.clients[i].clientID!)])
        }

        let request = NMCastRequest(ability: 77, target: 5, aim: SIMD3(1, 2, 3))
        #expect(session.clientMessages[1].send(request))
        #expect(session.clientMessages[2].send(NMChat(text: "hello")))
        #expect(session.clientMessages[0].send(NMChat(text: ""))) // rejected by its handler
        session.run(seconds: 1)
        #expect(casts.count == 1)
        #expect(casts.first?.0 == session.clients[1].clientID)
        #expect(casts.first?.1 == request)
        #expect(logs[1] == [NMCombatLog(source: session.clients[1].clientID!.value, target: 9, kind: .hit, amount: 77)])
        #expect(logs[0].isEmpty && logs[2].isEmpty)
        for i in 0..<3 { #expect(chat[i] == [NMChatLine(from: session.clients[2].clientID!.value, text: "hello")]) }
        #expect(session.serverMessages.stats.rejected == 1)

        // To a set of clients, and to all but one.
        let ids = session.clients.map { $0.clientID! }
        session.serverMessages.send(NMChatLine(from: 0, text: "set"), to: [ids[0], ids[2]])
        session.serverMessages.broadcast(NMChatLine(from: 0, text: "others"), except: ids[0])
        session.run(seconds: 1)
        #expect(chat[0].map(\.text) == ["hello", "set"])
        #expect(chat[1].map(\.text) == ["hello", "others"])
        #expect(chat[2].map(\.text) == ["hello", "set", "others"])
        #expect(session.serverMessages.stats.problems == 1)
        #expect(session.clientMessages.allSatisfy { $0.stats.problems == 0 })
    }

    @Test func keyedEncodingAndRawMessagesCoexist() {
        let session = Session()
        var got: [NMKeyed] = []
        session.serverMessages.on(NMKeyed.self) { m, _ in got.append(m) }
        session.run(seconds: 0.5)
        session.clientMessages[0].send(NMKeyed(a: -5, b: "k"))
        session.clients[0].send(message: [1, 2, 3]) // a plain reliable message
        session.run(seconds: 0.5)
        #expect(got == [NMKeyed(a: -5, b: "k")])
        #expect(session.serverEvents.contains(.message(session.clients[0].clientID!, [1, 2, 3])))
    }

    @Test func largeMessagesAreChunked() throws {
        let session = Session(conditions: LinkConditions(latency: 0.04, jitter: 0.02, loss: 0.1, duplicate: 0.05), seed: 4)
        session.serverMessages.maxMessageSize = 128 * 1024
        let roster = NMGuildRoster(guild: "Big Guild", members: (0..<1000).map {
            NMRosterEntry(name: "Adventurer number \($0) of the realm", level: UInt8($0 % 60), rank: $0 % 7,
                          note: $0 % 4 == 0 ? "Raids on Tuesdays and Thursdays, \($0)" : nil, online: $0 % 3 == 0)
        })
        let payload = try roster.netEncoded()
        #expect(payload.count > 45_000)
        var received: [NMGuildRoster] = []
        var uploads: [NMGuildRoster] = []
        session.clientMessages[0].on(NMGuildRoster.self) { received.append($0) }
        session.serverMessages.on(NMGuildRoster.self) { m, _ in uploads.append(m) }
        while !session.clientMessages[0].isVerified && session.time < 5 { session.run(seconds: 0.1) }
        let client = session.clients[0].clientID!
        #expect(session.serverMessages.send(roster, to: client))
        #expect(session.serverMessages.send(NMChatLine(from: 0, text: "after"), to: client))
        var after: [String] = []
        session.clientMessages[0].on(NMChatLine.self) { after.append($0.text) }
        #expect(session.clientMessages[0].send(roster))
        var seconds = 0.0
        while (received.isEmpty || uploads.isEmpty || after.isEmpty) && seconds < 10 {
            session.run(seconds: 0.25)
            seconds += 0.25
        }
        print("50 KB roster (\(payload.count) B, \(NetMessageFrame.frames(id: 1, payload: payload).count) frames) arrived both ways in \(seconds) s at 40 ms + 10% loss")
        #expect(received == [roster])
        #expect(uploads == [roster])
        #expect(after == ["after"])
        #expect(session.serverMessages.stats.chunkedSent == 1 && session.serverMessages.stats.chunkedReceived == 1)
        #expect(session.clientMessages[0].stats.chunkedReceived == 1)

        // Over the server's cap: refused from the first frame.
        session.serverMessages.maxMessageSize = 16 * 1024
        #expect(session.clientMessages[0].send(roster))
        session.run(seconds: 3)
        #expect(uploads.count == 1)
        #expect(session.serverMessages.stats.oversized == 1)
        #expect(session.serverMessages.stats.malformed == 0) // its other frames are dropped quietly
    }

    @Test func chunkTimeoutDropsAnUnfinishedMessage() {
        let session = Session()
        session.serverMessages.chunkTimeout = 1
        var got = 0
        session.serverMessages.on(NMGuildRoster.self) { _, _ in got += 1 }
        session.run(seconds: 0.5)
        // A first chunk and no more: a client that stopped mid-message.
        let first = NetMessageFrame.control(.chunkFirst) { $0.u32(NMGuildRoster.netID); $0.varint(5000); $0.bytes([UInt8](repeating: 1, count: 900)) }
        session.clients[0].send(message: first)
        session.run(seconds: 2)
        #expect(got == 0)
        #expect(session.serverMessages.stats.chunkTimeouts == 1)
    }

    @Test func versionMismatchGetsUpdateRequired() {
        let session = Session(clients: 2, versions: [NetMessagesTests.version, 6])
        var told: NetUpdateRequired?
        session.clientMessages[1].onUpdateRequired = { told = $0 }
        session.run(seconds: 2)
        #expect(session.clientMessages[0].isVerified)
        #expect(!session.clientMessages[1].isVerified)
        let update = session.clientMessages[1].updateRequired
        #expect(update == told)
        #expect(update?.clientVersion == 6 && update?.serverVersion == NetMessagesTests.version)
        #expect(update?.reason.contains("Update required") == true)
        #expect(session.clients[1].state == .disconnected(.requested))
        #expect(session.server.clients == [session.clients[0].clientID!])
        #expect(session.serverMessages.stats.versionMismatches == 1)
        // The old client never showed up as connected, on either side.
        #expect(session.clientEvents[1] == [.disconnected(.requested)])
        #expect(session.serverEvents == [.connected(session.clients[0].clientID!)])
        #expect(!session.clientMessages[1].send(NMChat(text: "hi")))
    }

    @Test func rateLimitPerClientAndType() {
        let session = Session(clients: 2)
        var handled: [NetClientID: Int] = [:]
        var chats = 0
        session.serverMessages.on(NMCastRequest.self, rateLimit: NetRateLimit(perSecond: 5, burst: 5)) { _, c in handled[c.client, default: 0] += 1 }
        session.serverMessages.on(NMChat.self, rateLimit: .unlimited) { _, _ in chats += 1 }
        session.run(seconds: 0.5)
        let a = session.clients[0].clientID!
        let b = session.clients[1].clientID!
        for _ in 0..<20 {
            session.clientMessages[0].send(NMCastRequest(ability: 1, target: nil, aim: .zero))
            session.clientMessages[0].send(NMChat(text: "spam"))
        }
        session.clientMessages[1].send(NMCastRequest(ability: 1, target: nil, aim: .zero))
        session.run(seconds: 0.2)
        #expect(handled[a] == 5) // the burst, then nothing
        #expect(handled[b] == 1) // its own bucket
        #expect(chats == 20)
        #expect(session.serverMessages.stats.rateLimited == 15)
        #expect(session.serverMessages.statsByClient[a]?.rateLimited == 15)
        // Refills at 5 per second.
        session.run(seconds: 1)
        for _ in 0..<10 { session.clientMessages[0].send(NMCastRequest(ability: 1, target: nil, aim: .zero)) }
        session.run(seconds: 0.2)
        #expect(handled[a] == 10)
    }

    @Test func unknownEarlyAndUnverifiedMessagesAreRejected() {
        let session = Session()
        session.serverMessages.passesRawMessages = false
        var problems: [NetMessageProblem] = []
        session.serverMessages.onProblem = { _, p in problems.append(p) }
        session.run(seconds: 0.5)
        let client = session.clients[0].clientID!
        // Not registered on the server.
        session.clientMessages[0].send(NMCombatLog(source: 1, target: 2, kind: .miss, amount: 0))
        // A raw message while raw messages are refused; a second hello.
        session.clients[0].send(message: [9, 9])
        session.clients[0].send(message: NetMessageFrame.control(.hello) { $0.u32(NetMessagesTests.version); $0.u8(1) })
        session.run(seconds: 0.5)
        #expect(problems.contains(.unknownID(NMCombatLog.netID)))
        #expect(session.serverMessages.stats.unknownID == 1)
        #expect(session.serverMessages.stats.malformed == 2)
        #expect(session.server.clients == [client])

        // Typed messages from a client that never sent its version are dropped, and it is kicked.
        let raw = NetClient(world: World(), transport: session.network.makeEndpoint(),
                            server: (session.server.transport as! LoopbackTransport).id, security: .insecureDevelopment, salt: 5)
        session.rawClients.append(raw)
        session.run(seconds: 0.5)
        raw.send(message: NetMessageFrame.frames(id: NMChat.netID, payload: try! NMChat(text: "x").netEncoded())[0])
        session.run(seconds: 0.5)
        #expect(session.serverMessages.stats.beforeHello == 1)
        session.serverMessages.helloTimeout = 1
        session.run(seconds: 1.5)
        #expect(session.server.clients == [client])
    }

    // MARK: Fuzz

    /// Random frames into a verified client's slot on the server, and into the client: every
    /// one rejected or handled, never a trap.
    @Test func malformedInputFuzz() throws {
        let session = Session()
        session.serverMessages.kickAfterProblems = nil
        session.serverMessages.passesRawMessages = false
        var handled = 0
        session.serverMessages.on(NMCastRequest.self, rateLimit: .unlimited) { _, _ in handled += 1 }
        session.serverMessages.on(NMGuildRoster.self, rateLimit: .unlimited) { _, _ in handled += 1 }
        session.clientMessages[0].on(NMGuildRoster.self) { _ in handled += 1 }
        session.clientMessages[0].on(NMCombatLog.self) { _ in handled += 1 }
        session.run(seconds: 0.5)
        let client = session.clients[0].clientID!
        let valid = [try NMCastRequest(ability: 3, target: 4, aim: .one).netEncoded(),
                     try NMGuildRoster(guild: "g", members: [.init(name: "n", level: 1, rank: 2, note: "x", online: true)]).netEncoded()]
        let ids = [NMCastRequest.netID, NMGuildRoster.netID, NMCombatLog.netID, 12345]
        var seed = SplitMix64(seed: 662)
        let iterations = 100_000
        var frames = 0
        let start = Date()
        for i in 0..<iterations {
            var bytes: [UInt8]
            switch i % 4 {
            case 0: // pure noise behind the marker
                bytes = [NetMessageFrame.marker] + (0..<Int(seed.next() % 64)).map { _ in UInt8(truncatingIfNeeded: seed.next()) }
            case 1: // a valid header, random payload
                bytes = NetMessageFrame.control(.single) { $0.u32(ids[Int(seed.next() % 4)]) }
                bytes += (0..<Int(seed.next() % 48)).map { _ in UInt8(truncatingIfNeeded: seed.next()) }
            case 2: // a valid message with flipped bytes, truncated or extended
                let payload = valid[Int(seed.next() % 2)]
                bytes = NetMessageFrame.control(.single) { $0.u32(i % 8 == 2 ? NMCastRequest.netID : NMGuildRoster.netID) } + payload
                for _ in 0..<(1 + Int(seed.next() % 3)) {
                    let at = 6 + Int(seed.next() % UInt64(max(1, bytes.count - 6)))
                    if at < bytes.count { bytes[at] = UInt8(truncatingIfNeeded: seed.next()) }
                }
                if seed.next() % 2 == 0 { bytes.removeLast(Int(seed.next() % UInt64(bytes.count - 6))) }
            default: // chunk frames with random sizes
                if seed.next() % 2 == 0 {
                    bytes = NetMessageFrame.control(.chunkFirst) { $0.u32(ids[Int(seed.next() % 4)]); $0.varint64(seed.next() % 4000) }
                } else {
                    bytes = NetMessageFrame.control(.chunkMore) { _ in }
                }
                bytes += (0..<Int(seed.next() % 600)).map { _ in UInt8(truncatingIfNeeded: seed.next()) }
            }
            frames += 1
            _ = session.serverMessages.process([.message(client, bytes)], time: session.time)
            _ = session.clientMessages[0].process([.message(bytes)])
        }
        // And the decoders on their own, on pure noise.
        for _ in 0..<iterations / 4 {
            let noise = (0..<Int(seed.next() % 96)).map { _ in UInt8(truncatingIfNeeded: seed.next()) }
            _ = try? NetCompactDecoder().decode(NMEverything.self, from: noise)
            _ = try? NetCompactDecoder().decode(NMGuildRoster.self, from: noise)
        }
        let elapsed = Date().timeIntervalSince(start)
        let s = session.serverMessages.stats
        print("fuzz: \(frames) frames to each side + \(iterations / 4 * 2) decodes in \(String(format: "%.2f", elapsed)) s; server: \(handled) handled, malformed \(s.malformed), unknown \(s.unknownID), oversized \(s.oversized), client problems \(session.clientMessages[0].stats.problems)")
        #expect(s.problems > iterations / 2)
        #expect(s.malformed > 0 && s.unknownID > 0 && s.oversized > 0)
        // The connection still works afterwards.
        var after = 0
        session.serverMessages.on(NMChat.self) { _, _ in after += 1 }
        // Whatever half-built chunked message the noise left is dropped by the next frame.
        _ = session.serverMessages.process([.message(client, NetMessageFrame.control(.single) { $0.u32(0) })], time: session.time)
        session.clientMessages[0].send(NMChat(text: "still here"))
        session.run(seconds: 0.5)
        #expect(after == 1)
    }
}
