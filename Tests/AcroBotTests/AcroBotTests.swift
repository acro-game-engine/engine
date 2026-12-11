#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import AcroBotKit
import Engine
import EngineMCP

// Bot clients and load testing (ACRO_NEEDS 34, docs/Server.md "Load testing"): bots against a real
// `DedicatedServer` with the load-test world on a loopback network, a playtest played over the
// network, profiles, the latency histogram and the report.

@MainActor @Suite(.serialized) struct AcroBotTests {
    /// A dedicated server with the load-test world and a swarm of bots on one loopback network.
    @MainActor final class Session {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.01), seed: 34)
        let server: DedicatedServer
        let swarm: BotSwarm

        init(bots: Int, profiles: String, world options: LoadTestWorldOptions = Session.smallWorld) throws {
            var serverOptions = DedicatedServerOptions()
            serverOptions.healthPort = nil
            serverOptions.avatars = true
            serverOptions.insecureDevelopment = true
            serverOptions.maxClients = 64
            serverOptions.relevanceRadius = 100
            server = DedicatedServer(world: LoadTestWorld.make(options), transport: network.makeEndpoint(), options: serverOptions, name: "LoadTest",
                                     log: ServerLog(format: .json, write: { _ in }))
            let serverID = (server.net.transport as! LoopbackTransport).id
            var swarmOptions = SwarmOptions()
            swarmOptions.indices = Array(0..<bots)
            swarmOptions.total = bots
            let network = self.network
            swarm = BotSwarm(options: swarmOptions, profiles: try BotProfileMix(profiles), authority: DirectAuthority(addresses: ["127.0.0.1:7777"], key: nil),
                             makeTransport: { _ in (network.makeEndpoint(), serverID) })
        }

        static var smallWorld: LoadTestWorldOptions {
            var o = LoadTestWorldOptions()
            o.camps = 2
            o.perCamp = 6
            o.mapSize = 80
            o.hubSpacing = 40
            return o
        }

        /// The server and the bots in lockstep at 20 Hz for `seconds` of server time.
        func run(seconds: Double) {
            for _ in 0..<Int(seconds * 20) {
                network.now = server.time
                server.step()
                swarm.step(dt: 0.05, now: server.time)
            }
        }
    }

    /// Bots connect, fight the wolves through typed cast and target requests, chat and group, and
    /// every request gets a reply; nothing errors or disconnects.
    @Test func botsPlayAgainstADedicatedServer() throws {
        let session = try Session(bots: 6, profiles: "fighter:1,social:1")
        session.run(seconds: 45)
        let t = session.swarm.metrics.total
        #expect(t.connects == 6)
        #expect(session.swarm.bots.filter { $0.isPlaying }.count == 6)
        #expect(session.server.net.clients.count == 6)
        #expect(t.errorCount == 0, "errors: \(t.errors)")
        #expect(t.disconnectCount == 0)
        #expect((t.requests["cast"] ?? 0) > 5)
        #expect((t.requestLatency["cast"]?.count ?? 0) > 5, "cast replies: \(t.requestLatency.mapValues(\.count))")
        #expect((t.requestLatency["target"]?.count ?? 0) > 0)
        #expect(t.kills > 0, "refusals: \(t.refusals)")
        #expect((t.chatSent["say"] ?? 0) > 0 && (t.chatReceived["say"] ?? 0) > 0, "chat \(t.chatSent) \(t.chatReceived)")
        #expect((t.requestLatency["chat"]?.count ?? 0) > 0)
        #expect(t.bytesIn > 0 && t.bytesOut > 0 && t.snapshots > 6 * 20 * 30)
        // The server saw their casts.
        #expect(session.server.world.abilities.lastSequence > 0)
    }

    /// The quest loop: take the Wolf Cull from a Warden, kill three wolves, turn it in.
    @Test func botsTakeAndTurnInQuests() throws {
        var profile = BotProfile()
        profile.name = "quester"
        profile.weights = ["quest": 1]
        profile.chat.sayPerMinute = 0
        profile.chat.whisperPerMinute = 0
        profile.groupChance = 0
        profile.guildChance = 0
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("quester-\(getpid()).json")
        try profile.json().write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        let session = try Session(bots: 2, profiles: url.path)
        session.run(seconds: 90)
        let t = session.swarm.metrics.total
        #expect(t.questsAccepted >= 1, "quest requests \(t.requests["quest"] ?? 0), refusals \(t.refusals)")
        #expect(t.kills >= 3)
        #expect(t.questsTurnedIn >= 1, "kills \(t.kills), refusals \(t.refusals)")
        #expect(t.errorCount == 0)
    }

    /// A playtest file played over the network: held movement, a chat tool step with an
    /// expectation, an assertion on the bot's client world.
    @Test func playtestRunsAsABotScript() throws {
        let playtest = Playtest(name: "walk and say", steps: [
            .frames(20),
            .action("right", duration: 2),
            .frames(150),
            .tool("chat.send", .object(["channel": .string("say"), "text": .string("hello from a script")]), expect: .object(["ok": .bool(true)]),
                  label: "say hello"),
            .assert(PlaytestAssertion(label: "the bot sees its spawn hub", entity: "Warden", exists: true)),
            .tool("net.start", .object(["clients": .int(1)])),
        ])
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("botscript-\(getpid())")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        try playtest.json().write(to: dir.appendingPathComponent("walk.playtest.json"))
        var profile = BotProfile()
        profile.script = "walk.playtest.json"
        profile.scriptRepeat = false
        try profile.json().write(to: dir.appendingPathComponent("scripted.json"))
        let session = try Session(bots: 1, profiles: dir.appendingPathComponent("scripted.json").path)
        session.run(seconds: 1)
        let start = try #require(session.swarm.bots[0].position)
        session.run(seconds: 8)
        let end = try #require(session.swarm.bots[0].position)
        let t = session.swarm.metrics.total
        #expect(t.scriptSteps == 6)
        #expect(t.scriptFailures.isEmpty, "\(t.scriptFailures)")
        #expect(end.x - start.x > 8, "walked \(end.x - start.x) m right")
        #expect(abs(end.z - start.z) < 1)
        #expect(t.chatSent["say"] == 1 && t.requestLatency["chat"]?.count == 1)
    }

    @Test func profilesDecodeWithDefaultsAndMix() throws {
        let json = #"{"name": "custom", "weights": {"fight": 2, "idle": 1}, "chat": {"sayPerMinute": 3}, "speed": 4}"#
        let profile = try JSONDecoder().decode(BotProfile.self, from: Data(json.utf8))
        #expect(profile.name == "custom" && profile.speed == 4 && profile.chat.sayPerMinute == 3)
        #expect(profile.chat.whisperPerMinute == BotProfile().chat.whisperPerMinute)
        #expect(profile.weight(.fight) == 2 && profile.weight(.wander) == 0)
        #expect(profile.abilities == BotProfile().abilities)
        #expect(throws: DecodingError.self) { try JSONDecoder().decode(BotProfile.self, from: Data(#"{"weights": {"dance": 1}}"#.utf8)) }
        for name in BotProfile.builtInNames {
            let p = try #require(BotProfile.builtIn(name))
            #expect(try JSONDecoder().decode(BotProfile.self, from: p.json()) == p)
        }
        let mix = try BotProfileMix("fighter:3,social:1")
        let fighters = (0..<400).filter { mix.profile(for: $0).name == "fighter" }.count
        #expect(abs(fighters - 300) < 10)
        #expect(BotIdentity(index: 0).name == "Botaaa" && BotIdentity(index: 27).name == "Botabb" && BotIdentity(index: 5).owner == "character-100005")
    }

    @Test func histogramPercentilesAndMerge() {
        var a = LatencyHistogram()
        for i in 1...100 { a.record(Double(i)) }
        #expect(abs(a.mean - 50.5) < 1e-9 && a.max == 100)
        #expect(abs(a.percentile(0.5) - 50) / 50 < 0.16)
        #expect(abs(a.percentile(0.95) - 95) / 95 < 0.16)
        var b = LatencyHistogram()
        b.record(1000)
        a.merge(b)
        #expect(a.count == 101 && a.max == 1000 && a.percentile(1) == 1000)
        #expect(LatencyHistogram().percentile(0.95) == 0)
    }

    @Test func reportRendersAndNamesLimits() throws {
        var counters = SwarmCounters()
        counters.connects = 300
        counters.disconnects["timedOut"] = 2
        counters.requestLatency["cast", default: LatencyHistogram()].record(40)
        counters.requests["cast"] = 1
        let samples = (0..<10).map { ServerSample(t: Double($0) * 2, up: true, clients: 300, tickMsMean: 20, tickMsP95: $0 == 5 ? 70 : 30, tickMsMax: 80) }
        let server = LoadReport.Server(name: "zone west", url: "http://127.0.0.1:8101", tickMsMean: 20, tickMsP95: 32, tickMsP95Worst: 70, tickMsMax: 80,
                                       measuredTickRate: 20, overruns: 0, peakClients: 302, peakPlayers: 300, cpuPercentMean: 80, cpuPercentMax: 95, memoryMBMax: 200,
                                       kbitOutPerSecond: 9000, kbitInPerSecond: 800, handoffsOut: 10, handoffsIn: 12, downPolls: 0, phasesMs: [], slowestSystems: [],
                                       samples: samples)
        let client = LoadReport.Client(botsRequested: 300, peakPlaying: 300, processes: 8, kbitInPerBot: 30, kbitOutPerBot: 3, snapshotsPerSecondPerBot: 20,
                                       botCPUPercent: 400, cpuPercentPerBot: 1.3, residentMB: 900, baselineMB: 200, mbPerBot: 2.3, loopMsP95Worst: 10,
                                       loopFramesOverBudget: 0, totals: counters, latency: counters.requestLatency.mapValues(\.summary), chatDelivery: [:],
                                       rtt: LatencyHistogram().summary, samples: [])
        var report = LoadReport(label: "test", startedAt: "now", bots: 300, rampSeconds: 60, holdSeconds: 120, profiles: "mixed", target: "--world-service x",
                                machine: .current(), servers: [server], client: client, limits: [])
        report.limits = report.findLimits()
        #expect(report.limits.contains { $0.contains("zone west: tick p95 reached 70.0 ms") })
        #expect(report.limits.contains { $0.contains("2 disconnects") })
        let md = report.markdown()
        #expect(md.contains("| zone west | 300 / 302 |") && md.contains("| cast | 1 | 1 |"))
        let html = report.html()
        #expect(html.contains("<svg") && html.contains("<table>") && html.contains("Server tick p95"))
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("loadreport-\(getpid())")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        try report.write(to: dir.path)
        let decoded = try JSONDecoder().decode(LoadReport.self, from: Data(contentsOf: dir.appendingPathComponent("report.json")))
        #expect(decoded.servers.first?.samples.count == 10 && decoded.client.totals.connects == 300)
    }
}
#endif
