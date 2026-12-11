import Engine
import Foundation

// The load-test runner (ACRO_NEEDS 34, docs/Server.md "Load testing"):
//
//   AcroBots load --bots 300 --ramp 60 --hold 120 --world-service http://127.0.0.1:9090 --out loadtest/
//
// starts swarm processes on this machine (one per core it may use; each runs its share of the bots
// on its main thread, `AcroBots swarm …`), all ramping on one schedule against the target; polls the
// servers' `/healthz` (and `GET /profile` at the end) every `pollInterval`: each zone server and the
// world service, found through the world service's `/healthz`, or the `--health` URLs given; reads
// the swarms' sample lines (client-side metrics); and writes report.json, report.md and report.html.

public struct LoadTestOptions: Sendable {
    public var bots = 50
    /// Swarm processes (0: one per 40 bots, at most the cores less two).
    public var processes = 0
    public var rampSeconds: Double = 30
    public var holdSeconds: Double = 60
    public var profiles = "mixed"
    /// The arguments that tell a swarm where to connect (`--server …`, `--world-service …`, `--login …`), passed through.
    public var targetArguments: [String] = []
    public var worldService: String?
    /// Health endpoints to poll (http://host:port; /healthz and /profile are appended).
    public var healthURLs: [String] = []
    public var pollInterval: Double = 2
    public var outputDirectory = "loadtest"
    public var label = ""
    /// The swarm executable (default: this one).
    public var executable = CommandLine.arguments[0]
    public var extraSwarmArguments: [String] = []
    public init() {}
}

/// One poll of one server.
public struct ServerSample: Codable, Sendable {
    public var t: Double
    public var up: Bool
    public var clients: Int?
    public var tickMsMean: Double?
    public var tickMsP95: Double?
    public var tickMsMax: Double?
    public var measuredTickRate: Double?
    public var overruns: Int?
    public var cpuPercent: Double?
    public var memoryMB: Double?
    public var bytesOutPerSecond: Double?
    public var bytesInPerSecond: Double?
    public var entities: Int?
    public var handoffsOut: Int?
    public var handoffsIn: Int?
    public var players: Int?
}

/// The client side over one poll interval (all swarms).
public struct ClientSample: Codable, Sendable {
    public var t: Double
    public var started: Int
    public var playing: Int
    /// Per playing bot.
    public var kbitInPerBot: Double
    public var kbitOutPerBot: Double
    public var snapshotsPerSecondPerBot: Double
    public var rttMsP95: Double
    public var castMsP95: Double
    public var errors: Int
    public var disconnects: Int
    public var refusals: Int
    /// The swarm processes' CPU (percent of one core, summed) and resident memory (MB, summed).
    public var botCPUPercent: Double
    public var botResidentMB: Double
    /// The slowest swarm loop's p95 frame time (ms) and frames over budget.
    public var loopMsP95: Double
    public var loopOverBudget: Int
}

@MainActor
public final class LoadTestRunner {
    public let options: LoadTestOptions
    private var servers: [(name: String, url: String)] = []
    private var serverSamples: [String: [ServerSample]] = [:]
    private var profiles: [String: String] = [:]
    private var clientSamples: [ClientSample] = []
    private var total = SwarmCounters()
    private var processes: [Process] = []
    private let lines = LineCollector()
    /// Per swarm pid: the newest sample, the first (its baseline memory before any bot), the CPU at the last one.
    private var newest: [Int32: SwarmSample] = [:]
    private var baseline: [Int32: SwarmSample] = [:]
    private var finals: [Int32: SwarmSample] = [:]
    private var start = 0.0
    public var log: (String) -> Void = { print($0) }

    public init(options: LoadTestOptions) { self.options = options }

    public var processCount: Int {
        if options.processes > 0 { return options.processes }
        let cores = ProcessInfo.processInfo.activeProcessorCount
        return max(1, min(max(1, cores - 2), (options.bots + 39) / 40))
    }

    public func run() throws -> LoadReport {
        discoverServers()
        log("load test: \(options.bots) bots in \(processCount) processes, ramp \(Int(options.rampSeconds)) s, hold \(Int(options.holdSeconds)) s; servers: "
            + (servers.isEmpty ? "none to poll" : servers.map { "\($0.name) \($0.url)" }.joined(separator: ", ")))
        try FileManager.default.createDirectory(atPath: options.outputDirectory, withIntermediateDirectories: true)
        start = Date().timeIntervalSince1970 + 2
        let count = processCount
        for p in 0..<count {
            let indices = stride(from: p, to: options.bots, by: count).map(String.init).joined(separator: ",")
            let process = Process()
            process.executableURL = URL(fileURLWithPath: options.executable)
            process.arguments = ["swarm", "--indices", indices, "--total", "\(options.bots)", "--ramp", "\(options.rampSeconds)",
                                 "--hold", "\(options.holdSeconds)", "--start-at", String(format: "%.3f", start), "--profile", options.profiles,
                                 "--sample", "\(options.pollInterval)"] + options.targetArguments + options.extraSwarmArguments
            let pipe = Pipe()
            process.standardOutput = pipe
            let errorLog = FileManager.default.createFile(atPath: "\(options.outputDirectory)/swarm-\(p).err", contents: nil)
                ? FileHandle(forWritingAtPath: "\(options.outputDirectory)/swarm-\(p).err") : nil
            process.standardError = errorLog ?? FileHandle.nullDevice
            lines.read(pipe.fileHandleForReading)
            try process.run()
            processes.append(process)
        }
        let end = start + options.rampSeconds + options.holdSeconds
        var nextPoll = Date().timeIntervalSince1970
        var nextLog = nextPoll
        while processes.contains(where: \.isRunning) {
            let now = Date().timeIntervalSince1970
            if now > end + 60 {
                log("swarms still running 60 s after the end: stopping them")
                for process in processes where process.isRunning { process.terminate() }
                break
            }
            if now >= nextPoll {
                nextPoll += options.pollInterval
                poll(now: now)
                // Profiles while loaded (the last one before the bots leave is kept).
                if now < end - 1 { fetchProfiles() }
                consumeLines(now: now)
                if now >= nextLog {
                    nextLog = now + 10
                    if let c = clientSamples.last {
                        let ticks = servers.compactMap { s in serverSamples[s.name]?.last.flatMap { $0.tickMsP95.map { "\(s.name) p95 \(String(format: "%.1f", $0)) ms" } } }
                        log(String(format: "t=%3.0f s: %d/%d bots playing, %.1f kbit/s down per bot, loop p95 %.1f ms, errors %d; ", now - start, c.playing, options.bots,
                                   c.kbitInPerBot, c.loopMsP95, c.errors) + ticks.joined(separator: ", "))
                    }
                }
            }
            usleep(100_000)
        }
        for process in processes { process.waitUntilExit() }
        usleep(200_000)
        consumeLines(now: Date().timeIntervalSince1970)
        poll(now: Date().timeIntervalSince1970)
        let report = makeReport()
        try report.write(to: options.outputDirectory)
        return report
    }

    // MARK: Servers

    func discoverServers() {
        servers = options.healthURLs.enumerated().map { (i, url) in ("server\(i + 1)", url) }
        guard let service = options.worldService else { return }
        servers.append(("world", service))
        guard let json = get(service, "/healthz"), let zones = json["zones"] as? [[String: Any]] else {
            log("the world service at \(service) didn't answer /healthz: polling it alone")
            return
        }
        for zone in zones {
            guard let id = zone["id"] as? String, let health = zone["healthURL"] as? String else { continue }
            let base = health.hasSuffix("/healthz") ? String(health.dropLast("/healthz".count)) : health
            servers.append(("zone \(id)", base))
        }
    }

    func get(_ base: String, _ path: String) -> [String: Any]? {
        guard let url = URL(string: base), let host = url.host else { return nil }
        guard let answer = ServerHealthEndpoint.get(host: host == "localhost" ? "127.0.0.1" : host, port: UInt16(url.port ?? 80), path: path, timeout: 1.5),
              answer.status == 200 || answer.status == 503 else { return nil }
        return (try? JSONSerialization.jsonObject(with: Data(answer.body.utf8))) as? [String: Any]
    }

    func poll(now: Double) {
        for server in servers {
            var sample = ServerSample(t: now - start, up: false)
            if let json = get(server.url, "/healthz") {
                sample.up = true
                func number(_ v: Any?) -> Double? { (v as? NSNumber)?.doubleValue }
                let profile = json["profile"] as? [String: Any]
                sample.clients = number(json["clients"]).map { Int($0) }
                sample.tickMsMean = number(profile?["tickMsMean"]) ?? number(json["tickMsMean"])
                sample.tickMsP95 = number(profile?["tickMsP95"])
                sample.tickMsMax = number(profile?["tickMsMax"]) ?? number(json["tickMsMax"])
                sample.measuredTickRate = number(json["measuredTickRate"])
                sample.overruns = number(json["overruns"]).map { Int($0) }
                sample.cpuPercent = number(json["cpuPercent"])
                sample.memoryMB = number(json["memoryMB"])
                sample.bytesOutPerSecond = number(json["bytesOutPerSecond"])
                sample.bytesInPerSecond = number(json["bytesInPerSecond"])
                sample.entities = number(json["entities"]).map { Int($0) }
                sample.players = number(json["players"]).map { Int($0) }
                if let zone = json["zone"] as? [String: Any] {
                    let stats = zone["stats"] as? [String: Any]
                    sample.handoffsOut = number(stats?["handoffsOut"]).map { Int($0) }
                    sample.handoffsIn = number(stats?["handoffsIn"]).map { Int($0) }
                    sample.players = number(zone["players"]).map { Int($0) }
                }
            }
            serverSamples[server.name, default: []].append(sample)
        }
    }

    func fetchProfiles() {
        for server in servers where server.name != "world" {
            guard let url = URL(string: server.url), let host = url.host,
                  let answer = ServerHealthEndpoint.get(host: host == "localhost" ? "127.0.0.1" : host, port: UInt16(url.port ?? 80), path: "/profile", timeout: 1.5),
                  answer.status == 200 else { continue }
            profiles[server.name] = answer.body
        }
    }

    // MARK: Swarms

    func consumeLines(now: Double) {
        var window = SwarmCounters()
        var got = false
        for line in lines.take() {
            guard let sample = try? JSONDecoder().decode(SwarmSample.self, from: Data(line.utf8)) else { continue }
            switch sample.type {
            case "start":
                baseline[sample.pid] = sample
                newest[sample.pid] = sample
            case "final":
                finals[sample.pid] = sample
            default:
                let previous = newest[sample.pid]
                newest[sample.pid] = sample
                window.merge(sample.counters)
                total.merge(sample.counters)
                got = true
                if let previous {
                    cpu[sample.pid] = (sample.cpuSeconds - previous.cpuSeconds) / max(sample.time - previous.time, 0.001) * 100
                }
                loop[sample.pid] = sample.loop.p95Ms
                over[sample.pid] = sample.loopOverBudget
            }
        }
        guard got else { return }
        let playing = newest.values.reduce(0) { $0 + $1.playing }
        let seconds = options.pollInterval
        let perBot = Double(max(playing, 1))
        clientSamples.append(ClientSample(
            t: now - start, started: newest.values.reduce(0) { $0 + $1.started }, playing: playing,
            kbitInPerBot: Double(window.bytesIn) * 8 / 1000 / seconds / perBot, kbitOutPerBot: Double(window.bytesOut) * 8 / 1000 / seconds / perBot,
            snapshotsPerSecondPerBot: Double(window.snapshots) / seconds / perBot, rttMsP95: window.rtt.percentile(0.95),
            castMsP95: window.requestLatency["cast"]?.percentile(0.95) ?? 0, errors: window.errorCount, disconnects: window.disconnectCount,
            refusals: window.refusals.values.reduce(0, +), botCPUPercent: cpu.values.reduce(0, +),
            botResidentMB: newest.values.reduce(0) { $0 + $1.residentMB }, loopMsP95: loop.values.max() ?? 0, loopOverBudget: over.values.reduce(0, +)))
    }
    private var cpu: [Int32: Double] = [:]
    private var loop: [Int32: Double] = [:]
    private var over: [Int32: Int] = [:]

    // MARK: The report

    func makeReport() -> LoadReport {
        // The steady part: after the ramp, before the bots leave.
        let steady = (options.rampSeconds + 5, options.rampSeconds + options.holdSeconds - 2)
        var serverReports: [LoadReport.Server] = []
        for server in servers {
            let samples = serverSamples[server.name] ?? []
            let held = samples.filter { $0.up && $0.t >= steady.0 && $0.t <= steady.1 }
            let use = held.isEmpty ? samples.filter(\.up) : held
            func mean(_ values: [Double]) -> Double { values.isEmpty ? 0 : values.reduce(0, +) / Double(values.count) }
            let profile = profiles[server.name].flatMap { try? JSONDecoder().decode(ServerProfileReport.self, from: Data($0.utf8)) }
            serverReports.append(LoadReport.Server(
                name: server.name, url: server.url,
                tickMsMean: mean(use.compactMap(\.tickMsMean)), tickMsP95: mean(use.compactMap(\.tickMsP95)),
                tickMsP95Worst: use.compactMap(\.tickMsP95).max() ?? 0, tickMsMax: use.compactMap(\.tickMsMax).max() ?? 0,
                measuredTickRate: mean(use.compactMap(\.measuredTickRate)), overruns: samples.compactMap(\.overruns).max() ?? 0,
                peakClients: samples.compactMap { $0.clients ?? $0.players }.max() ?? 0, peakPlayers: samples.compactMap(\.players).max(), cpuPercentMean: mean(use.compactMap(\.cpuPercent)),
                cpuPercentMax: use.compactMap(\.cpuPercent).max() ?? 0, memoryMBMax: samples.compactMap(\.memoryMB).max() ?? 0,
                kbitOutPerSecond: mean(use.compactMap(\.bytesOutPerSecond)) * 8 / 1000, kbitInPerSecond: mean(use.compactMap(\.bytesInPerSecond)) * 8 / 1000,
                handoffsOut: samples.compactMap(\.handoffsOut).max() ?? 0, handoffsIn: samples.compactMap(\.handoffsIn).max() ?? 0,
                downPolls: samples.filter { !$0.up }.count, phasesMs: profile?.phases.map { LoadReport.Phase(name: $0.name, meanMs: $0.meanMs, p95Ms: $0.p95Ms) } ?? [],
                slowestSystems: profile?.systems.prefix(8).map { LoadReport.Phase(name: $0.name, meanMs: $0.meanMs, p95Ms: $0.p95Ms) } ?? [],
                samples: samples))
        }
        let held = clientSamples.filter { $0.t >= steady.0 && $0.t <= steady.1 }
        let use = held.isEmpty ? clientSamples : held
        func mean(_ values: [Double]) -> Double { values.isEmpty ? 0 : values.reduce(0, +) / Double(values.count) }
        let peakPlaying = clientSamples.map(\.playing).max() ?? 0
        let botCPU = mean(use.map(\.botCPUPercent))
        let baseMB = baseline.values.reduce(0) { $0 + $1.residentMB }
        let peakMB = clientSamples.map(\.botResidentMB).max() ?? 0
        var client = LoadReport.Client(
            botsRequested: options.bots, peakPlaying: peakPlaying, processes: processes.count,
            kbitInPerBot: mean(use.map(\.kbitInPerBot)), kbitOutPerBot: mean(use.map(\.kbitOutPerBot)),
            snapshotsPerSecondPerBot: mean(use.map(\.snapshotsPerSecondPerBot)),
            botCPUPercent: botCPU, cpuPercentPerBot: peakPlaying > 0 ? botCPU / Double(peakPlaying) : 0,
            residentMB: peakMB, baselineMB: baseMB, mbPerBot: peakPlaying > 0 ? max(0, peakMB - baseMB) / Double(peakPlaying) : 0,
            loopMsP95Worst: use.map(\.loopMsP95).max() ?? 0, loopFramesOverBudget: clientSamples.reduce(0) { $0 + $1.loopOverBudget },
            totals: total, latency: total.requestLatency.mapValues(\.summary), chatDelivery: total.chatDelivery.mapValues(\.summary),
            rtt: total.rtt.summary, samples: clientSamples)
        if client.totals.connects == 0 { client.totals.connects = finals.values.reduce(0) { $0 + $1.counters.connects } }
        var report = LoadReport(label: options.label, startedAt: ISO8601DateFormatter().string(from: Date(timeIntervalSince1970: start)),
                                bots: options.bots, rampSeconds: options.rampSeconds, holdSeconds: options.holdSeconds, profiles: options.profiles,
                                target: options.targetArguments.joined(separator: " "), machine: LoadReport.Machine.current(),
                                servers: serverReports, client: client, limits: [])
        report.limits = report.findLimits()
        return report
    }
}

/// Collects lines from pipes on background threads.
final class LineCollector: @unchecked Sendable {
    private let lock = NSLock()
    private var lines: [String] = []
    private var partial: [ObjectIdentifier: Data] = [:]

    func read(_ handle: FileHandle) {
        let key = ObjectIdentifier(handle)
        Thread.detachNewThread { [self] in
            while true {
                let data = handle.availableData
                if data.isEmpty { break }
                lock.lock()
                var buffer = (partial[key] ?? Data()) + data
                while let newline = buffer.firstIndex(of: 10) {
                    lines.append(String(decoding: buffer[buffer.startIndex..<newline], as: UTF8.self))
                    buffer = Data(buffer[(newline + 1)...])
                }
                partial[key] = buffer
                lock.unlock()
            }
        }
    }

    func take() -> [String] {
        lock.lock()
        defer { lock.unlock() }
        let out = lines
        lines = []
        return out
    }
}
