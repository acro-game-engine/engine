import Engine
import Foundation

// Many bots in one process (ACRO_NEEDS 34): one loop on the main thread updates every bot at the
// tick rate (20 Hz), starting them on the ramp schedule. The networking clients are main-actor
// objects, so a process runs its bots on one thread; the load-test runner (LoadTestRunner.swift)
// starts one swarm process per core it may use. Every `sampleInterval` the swarm writes one JSON
// line (`SwarmSample`) to standard output: what its bots measured in that window, its CPU and
// memory, and how long its loop took.

public struct SwarmOptions: Sendable {
    /// The global indices of this process's bots.
    public var indices: [Int] = []
    /// All bots of the run (for the ramp: bot i starts at startAt + ramp * i / total).
    public var total = 1
    public var rampSeconds: Double = 30
    /// Wall-clock (Unix) time the ramp begins; nil: now.
    public var startAt: Double?
    /// Seconds after the ramp before the bots log off.
    public var holdSeconds: Double = 60
    public var tickRate: Double = 20
    public var sampleInterval: Double = 2
    public var protocolVersion: UInt32 = 1
    /// Most bots started per frame (each start may block on a login or token request).
    public var startsPerFrame = 4
    /// Each bot sends opt-in client telemetry there (the account service; docs/LiveOps.md), as a
    /// game client would: session start and end, zone changes, deaths, quest completions, frame rates.
    public var telemetryURL: String?
    public init() {}
}

/// One line of a swarm's output.
public struct SwarmSample: Codable, Sendable {
    public var type: String
    /// Unix time.
    public var time: Double
    public var pid: Int32
    public var bots: Int
    public var started: Int
    public var playing: Int
    public var cpuSeconds: Double
    public var residentMB: Double
    /// The loop's busy milliseconds per frame (window), and frames over the frame budget.
    public var loop: LatencySummary
    public var loopOverBudget: Int
    public var frames: Int
    public var counters: SwarmCounters
}

@MainActor
public final class BotSwarm {
    public let options: SwarmOptions
    public let metrics = SwarmMetrics()
    public let roster = BotRoster()
    public private(set) var bots: [Bot] = []
    /// Where sample lines go (default: standard output).
    public var output: (String) -> Void = { line in FileHandle.standardOutput.write(Data((line + "\n").utf8)) }
    private var loopWindow = LatencyHistogram()
    private var overBudget = 0
    private var frames = 0

    public init(options: SwarmOptions, profiles: BotProfileMix, authority: any BotAuthority,
                makeTransport: ((NetServerAddress) throws -> (any NetTransport, PeerID))? = nil) {
        self.options = options
        LoadTestWorld.registerComponents()
        for index in options.indices {
            let bot = Bot(identity: BotIdentity(index: index), profile: profiles.profile(for: index), authority: authority,
                          metrics: metrics, roster: roster, protocolVersion: options.protocolVersion)
            if let makeTransport { bot.makeTransport = makeTransport }
            if let url = options.telemetryURL {
                bot.telemetry = TelemetryClient(app: "AcroBots", baseURL: url, installID: "bot-\(index)")
                bot.telemetry?.record("session.start")
            }
            bots.append(bot)
        }
    }

    /// Runs the ramp and the hold, then logs every bot off. Returns everything measured.
    @discardableResult
    public func run() -> SwarmCounters {
        let wallStart = options.startAt ?? Date().timeIntervalSince1970
        // Monotonic time of the ramp's start.
        let origin = ProcessUsage.monotonic() + (wallStart - Date().timeIntervalSince1970)
        let total = max(options.total, 1)
        let startTimes = bots.map { origin + options.rampSeconds * Double($0.identity.index) / Double(total) }
        let end = origin + options.rampSeconds + options.holdSeconds
        let frame = 1 / options.tickRate
        var last = ProcessUsage.monotonic()
        var nextSample = last + options.sampleInterval
        var nextStart = 0
        emit("start", now: last)
        while true {
            let now = ProcessUsage.monotonic()
            if now >= end { break }
            let dt = min(max(now - last, 0), 0.25)
            last = now
            var starts = 0
            while nextStart < bots.count, startTimes[nextStart] <= now, starts < options.startsPerFrame {
                bots[nextStart].start(now: now)
                nextStart += 1
                starts += 1
            }
            for bot in bots.prefix(nextStart) { bot.update(dt: dt, now: now) }
            let busy = ProcessUsage.monotonic() - now
            loopWindow.record(busy * 1000)
            frames += 1
            if busy > frame { overBudget += 1 }
            if now >= nextSample {
                nextSample += options.sampleInterval
                emit("sample", now: now)
            }
            let wait = frame - (ProcessUsage.monotonic() - now)
            if wait > 0 { usleep(UInt32(wait * 1_000_000)) }
        }
        for bot in bots { bot.stop() }
        // Let the goodbyes go out.
        usleep(100_000)
        emit("final", now: ProcessUsage.monotonic())
        return metrics.total
    }

    /// Updates every started bot once (tests drive the swarm frame by frame).
    public func step(dt: Double, now: Double) {
        for bot in bots {
            if bot.state == .waiting { bot.start(now: now) }
            bot.update(dt: dt, now: now)
        }
    }

    private func emit(_ type: String, now: Double) {
        let counters = type == "final" ? metrics.total : metrics.takeWindow()
        let sample = SwarmSample(type: type, time: Date().timeIntervalSince1970, pid: getpid(), bots: bots.count,
                                 started: bots.filter { $0.state != .waiting }.count, playing: bots.filter(\.isPlaying).count,
                                 cpuSeconds: ProcessUsage.cpuSeconds(), residentMB: ProcessUsage.residentMB(), loop: loopWindow.summary,
                                 loopOverBudget: overBudget, frames: frames, counters: counters)
        loopWindow = LatencyHistogram()
        overBudget = 0
        frames = 0
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        if let data = try? encoder.encode(sample) { output(String(decoding: data, as: UTF8.self)) }
    }
}
