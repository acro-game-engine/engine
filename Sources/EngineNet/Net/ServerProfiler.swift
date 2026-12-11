// The server profiler (ACRO_NEEDS item 6): per-system time per tick (from `World.systemTimer`)
// and per-phase time (simulation, then the network's receive, capture, relevance, encode and
// send from `NetServer.lastTimings`), kept over the last `window` ticks as mean / p95 / max.
// The dedicated server keeps one (`DedicatedServer.profiler`: a summary in `/healthz`, the whole
// report at `/profile`), as does the editor's network play (MCP `server.profile`).
//
// ```swift
// let profiler = ServerProfiler(world: world)        // installs world.systemTimer
// // every tick:
// let started = monotonicNanoseconds()
// world.update(dt: dt)
// let simulated = monotonicNanoseconds()
// server.update(time: time)
// profiler.record(tickMs: ms(since: started), simulationMs: ms(started, simulated), net: server.lastTimings)
// print(profiler.report())
// ```
import EngineCore
import EngineScene

/// One series' numbers over the profiler's window (milliseconds per tick).
public struct ServerProfileStat: Codable, Equatable, Sendable {
    public var name: String
    public var meanMs: Double
    public var p95Ms: Double
    public var maxMs: Double
    public init(name: String, meanMs: Double, p95Ms: Double, maxMs: Double) {
        self.name = name
        self.meanMs = meanMs
        self.p95Ms = p95Ms
        self.maxMs = maxMs
    }
}

/// `ServerProfiler.report()`: the whole tick, its phases and every system.
public struct ServerProfileReport: Codable, Equatable, Sendable {
    /// Ticks the numbers cover (at most the window).
    public var ticks: Int
    /// The whole tick (simulation and network).
    public var tick: ServerProfileStat
    /// "simulation" (`world.update`: every system, physics in its fixed steps), then the
    /// network's "receive", "capture", "relevance", "encode" and "send" (snapshot ticks only
    /// count snapshot work; see `NetServerTimings`), and "other" (the rest of the tick).
    public var phases: [ServerProfileStat]
    /// Each system (`World.addSystem` names), slowest mean first.
    public var systems: [ServerProfileStat]
    /// Threads the job system runs on (the network's snapshots; physics islands).
    public var threads: Int
    public var clients: Int
    public var entities: Int
}

/// The few numbers `/healthz` carries: tick mean / p95 / max, phase means and the slowest systems.
public struct ServerProfileSummary: Codable, Equatable, Sendable {
    public var tickMsMean: Double
    public var tickMsP95: Double
    public var tickMsMax: Double
    /// Mean milliseconds per tick by phase.
    public var phasesMs: [String: Double]
    /// The five slowest systems by mean milliseconds per tick.
    public var slowestSystemsMs: [String: Double]
    public var threads: Int
}

@MainActor
public final class ServerProfiler {
    public let world: World
    /// Ticks kept (default 200: 10 s at 20 Hz).
    public let window: Int
    public private(set) var ticksRecorded = 0
    /// Threads reported (the network's job system).
    public var threads: Int = JobSystem.shared.threadCount
    public var clients = 0
    /// Milliseconds spent per phase and per system since start (never reset; Prometheus counters).
    public private(set) var phaseTotalsMs: [String: Double] = [:]
    public private(set) var systemTotalsMs: [String: Double] = [:]
    /// The last recorded tick's milliseconds.
    public private(set) var lastTickMs: Double = 0

    private struct Series {
        var values: [Double]
        var next = 0
        var count = 0
        init(window: Int) { values = Array(repeating: 0, count: window) }
        mutating func add(_ v: Double) {
            values[next] = v
            next = (next + 1) % values.count
            count = Swift.min(count + 1, values.count)
        }
        func stat(_ name: String) -> ServerProfileStat {
            let live = Array(values.prefix(count))
            guard !live.isEmpty else { return ServerProfileStat(name: name, meanMs: 0, p95Ms: 0, maxMs: 0) }
            let sorted = live.sorted()
            let p95 = sorted[Swift.min(sorted.count - 1, Int((Double(sorted.count - 1) * 0.95).rounded()))]
            func r(_ v: Double) -> Double { (v * 1000).rounded() / 1000 }
            return ServerProfileStat(name: name, meanMs: r(live.reduce(0, +) / Double(live.count)), p95Ms: r(p95), maxMs: r(sorted.last ?? 0))
        }
    }

    private var tick: Series
    private var phases: [String: Series] = [:]
    private var systems: [String: Series] = [:]
    private var systemOrder: [String] = []
    static let phaseNames = ["simulation", "receive", "capture", "relevance", "encode", "send", "other"]

    /// Installs a `WorldSystemTimer` on `world` (replacing any).
    public init(world: World, window: Int = 200) {
        self.world = world
        self.window = Swift.max(window, 1)
        tick = Series(window: self.window)
        for name in Self.phaseNames { phases[name] = Series(window: self.window) }
        world.systemTimer = WorldSystemTimer()
    }

    /// Records one tick: its whole time, the part in `world.update` (`simulationMs`) and the
    /// network's phases (`NetServer.lastTimings`; nil for a world without a server). Takes the
    /// systems' times from `world.systemTimer`. Without `simulationMs` the systems' sum stands
    /// for it; without `tickMs`, simulation plus the network.
    public func record(tickMs: Double? = nil, simulationMs: Double? = nil, net: NetServerTimings?) {
        ticksRecorded += 1
        let n = net ?? NetServerTimings()
        let netTotal = n.receiveMs + n.captureMs + n.relevanceMs + n.encodeMs + n.sendMs
        var ran: [String: Double] = [:]
        for (name, ns) in world.systemTimer?.take() ?? [] { ran[name] = Double(ns) / 1e6 }
        let simulationMs = simulationMs ?? ran.values.reduce(0, +)
        let tickMs = tickMs ?? simulationMs + (net.map { $0.totalMs > 0 ? $0.totalMs : netTotal } ?? 0)
        tick.add(tickMs)
        let values: [String: Double] = ["simulation": simulationMs, "receive": n.receiveMs, "capture": n.captureMs,
                                        "relevance": n.relevanceMs, "encode": n.encodeMs, "send": n.sendMs,
                                        "other": Swift.max(0, tickMs - simulationMs - netTotal)]
        for (name, value) in values {
            phases[name]?.add(value)
            phaseTotalsMs[name, default: 0] += value
        }
        lastTickMs = tickMs
        for (name, ms) in ran { systemTotalsMs[name, default: 0] += ms }
        if net != nil, n.snapshot { clients = n.clients }
        for name in ran.keys where systems[name] == nil {
            systems[name] = Series(window: window)
            systemOrder.append(name)
        }
        for name in systemOrder { systems[name]?.add(ran[name] ?? 0) }
    }

    /// Mean / p95 / max per tick of the tick, its phases and every system, over the window.
    public func report() -> ServerProfileReport {
        let systemStats = systemOrder.compactMap { name in systems[name]?.stat(name) }
            .sorted { $0.meanMs != $1.meanMs ? $0.meanMs > $1.meanMs : $0.name < $1.name }
        return ServerProfileReport(ticks: tick.count, tick: tick.stat("tick"),
                                   phases: Self.phaseNames.compactMap { phases[$0]?.stat($0) }, systems: systemStats,
                                   threads: threads, clients: clients, entities: world.entityCount)
    }

    /// The `/healthz` summary.
    public func summary() -> ServerProfileSummary {
        let report = report()
        var phasesMs: [String: Double] = [:]
        for phase in report.phases { phasesMs[phase.name] = phase.meanMs }
        var slowest: [String: Double] = [:]
        for system in report.systems.prefix(5) { slowest[system.name] = system.meanMs }
        return ServerProfileSummary(tickMsMean: report.tick.meanMs, tickMsP95: report.tick.p95Ms, tickMsMax: report.tick.maxMs,
                                    phasesMs: phasesMs, slowestSystemsMs: slowest, threads: report.threads)
    }

    /// Forgets everything recorded (systems keep their order).
    public func reset() {
        ticksRecorded = 0
        tick = Series(window: window)
        for name in Self.phaseNames { phases[name] = Series(window: window) }
        for name in systemOrder { systems[name] = Series(window: window) }
        _ = world.systemTimer?.take()
    }
}
