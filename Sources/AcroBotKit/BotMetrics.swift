import Foundation

// Client-side metrics of a swarm (ACRO_NEEDS 34): one `SwarmMetrics` per process that every bot
// records into (so a bot carries no histograms of its own), merged across processes by the
// load-test runner.

/// A latency histogram with log-spaced buckets from 0.1 ms to ~100 s (mergeable, fixed size).
public struct LatencyHistogram: Codable, Equatable, Sendable {
    /// Bucket i holds values in [base * ratio^(i-1), base * ratio^i) ms; bucket 0 everything below `base`.
    static let base = 0.1
    static let ratio = 1.15
    static let bucketCount = 100
    public var buckets: [Int]
    public var count = 0
    public var sum = 0.0
    public var max = 0.0

    public init() { buckets = Array(repeating: 0, count: Self.bucketCount) }

    public mutating func record(_ ms: Double) {
        guard ms.isFinite, ms >= 0 else { return }
        let i = ms < Self.base ? 0 : Swift.min(Self.bucketCount - 1, 1 + Int(log(ms / Self.base) / log(Self.ratio)))
        buckets[i] += 1
        count += 1
        sum += ms
        max = Swift.max(max, ms)
    }

    public mutating func merge(_ other: LatencyHistogram) {
        for i in buckets.indices where i < other.buckets.count { buckets[i] += other.buckets[i] }
        count += other.count
        sum += other.sum
        max = Swift.max(max, other.max)
    }

    public var mean: Double { count == 0 ? 0 : sum / Double(count) }

    /// The value at quantile `q` (0-1): the upper edge of the bucket it falls in, capped at the max.
    public func percentile(_ q: Double) -> Double {
        guard count > 0 else { return 0 }
        let rank = Swift.max(1, Int((Double(count) * q).rounded(.up)))
        var seen = 0
        for (i, n) in buckets.enumerated() {
            seen += n
            if seen >= rank {
                let upper = i == 0 ? Self.base : Self.base * pow(Self.ratio, Double(i))
                return Swift.min(upper, max)
            }
        }
        return max
    }

    public var summary: LatencySummary {
        LatencySummary(count: count, meanMs: (mean * 10).rounded() / 10, p50Ms: (percentile(0.5) * 10).rounded() / 10,
                       p95Ms: (percentile(0.95) * 10).rounded() / 10, p99Ms: (percentile(0.99) * 10).rounded() / 10, maxMs: (max * 10).rounded() / 10)
    }
}

public struct LatencySummary: Codable, Equatable, Sendable {
    public var count: Int
    public var meanMs: Double
    public var p50Ms: Double
    public var p95Ms: Double
    public var p99Ms: Double
    public var maxMs: Double
}

/// What a swarm process measured: counters, request latency per message type, chat delivery,
/// RTT, traffic. `window` is reset each sample; `total` keeps everything.
public struct SwarmCounters: Codable, Equatable, Sendable {
    /// Request kind ("cast", "target", "loot", "inventory", "quest", "social", "chat") → latency from send to reply.
    public var requestLatency: [String: LatencyHistogram] = [:]
    /// Requests sent per kind, and replies that refused them (by kind and reason: "cast.outOfRange").
    public var requests: [String: Int] = [:]
    public var refusals: [String: Int] = [:]
    /// Errors: things that should not happen in a healthy run (connect failures, timeouts, malformed packets…).
    public var errors: [String: Int] = [:]
    /// Disconnects by reason.
    public var disconnects: [String: Int] = [:]
    public var connects = 0
    public var reconnects = 0
    public var zoneSwitches = 0
    public var redirects = 0
    /// Chat lines sent and received per channel, and their delivery time (sender's clock to receiver's).
    public var chatSent: [String: Int] = [:]
    public var chatReceived: [String: Int] = [:]
    public var chatDelivery: [String: LatencyHistogram] = [:]
    public var rtt = LatencyHistogram()
    /// Gameplay that happened.
    public var kills = 0
    public var lootWindows = 0
    public var itemsLooted = 0
    public var equipped = 0
    public var questsAccepted = 0
    public var questsTurnedIn = 0
    public var groupInvites = 0
    public var groupsJoined = 0
    public var guildsCreated = 0
    public var guildsJoined = 0
    public var deaths = 0
    public var activities: [String: Int] = [:]
    public var scriptSteps = 0
    public var scriptFailures: [String: Int] = [:]
    /// Traffic and snapshots (all connections of all bots).
    public var bytesIn = 0
    public var bytesOut = 0
    public var snapshots = 0

    public init() {}

    public mutating func merge(_ o: SwarmCounters) {
        for (k, v) in o.requestLatency { requestLatency[k, default: LatencyHistogram()].merge(v) }
        for (k, v) in o.requests { requests[k, default: 0] += v }
        for (k, v) in o.refusals { refusals[k, default: 0] += v }
        for (k, v) in o.errors { errors[k, default: 0] += v }
        for (k, v) in o.disconnects { disconnects[k, default: 0] += v }
        connects += o.connects
        reconnects += o.reconnects
        zoneSwitches += o.zoneSwitches
        redirects += o.redirects
        for (k, v) in o.chatSent { chatSent[k, default: 0] += v }
        for (k, v) in o.chatReceived { chatReceived[k, default: 0] += v }
        for (k, v) in o.chatDelivery { chatDelivery[k, default: LatencyHistogram()].merge(v) }
        rtt.merge(o.rtt)
        kills += o.kills
        lootWindows += o.lootWindows
        itemsLooted += o.itemsLooted
        equipped += o.equipped
        questsAccepted += o.questsAccepted
        questsTurnedIn += o.questsTurnedIn
        groupInvites += o.groupInvites
        groupsJoined += o.groupsJoined
        guildsCreated += o.guildsCreated
        guildsJoined += o.guildsJoined
        deaths += o.deaths
        for (k, v) in o.activities { activities[k, default: 0] += v }
        scriptSteps += o.scriptSteps
        for (k, v) in o.scriptFailures { scriptFailures[k, default: 0] += v }
        bytesIn += o.bytesIn
        bytesOut += o.bytesOut
        snapshots += o.snapshots
    }

    public var errorCount: Int { errors.values.reduce(0, +) }
    public var disconnectCount: Int { disconnects.values.reduce(0, +) }
}

@MainActor
public final class SwarmMetrics {
    public private(set) var total = SwarmCounters()
    public private(set) var window = SwarmCounters()

    public init() {}

    func edit(_ change: (inout SwarmCounters) -> Void) {
        change(&total)
        change(&window)
    }

    func request(_ kind: String) { edit { $0.requests[kind, default: 0] += 1 } }
    func reply(_ kind: String, ms: Double, accepted: Bool, reason: String) {
        edit {
            $0.requestLatency[kind, default: LatencyHistogram()].record(ms)
            if !accepted { $0.refusals["\(kind).\(reason.isEmpty ? "refused" : reason)", default: 0] += 1 }
        }
    }
    func error(_ what: String) { edit { $0.errors[what, default: 0] += 1 } }

    /// Takes the window (and starts a new one).
    public func takeWindow() -> SwarmCounters {
        defer { window = SwarmCounters() }
        return window
    }
}

/// This process's CPU seconds (user + system) and resident memory (MB).
public enum ProcessUsage {
    public static func cpuSeconds() -> Double {
        var usage = rusage()
        #if os(Linux)
        getrusage(__rusage_who_t(RUSAGE_SELF.rawValue), &usage)  // glibc imports RUSAGE_SELF as an enum
        #else
        getrusage(RUSAGE_SELF, &usage)
        #endif
        func seconds(_ t: timeval) -> Double { Double(t.tv_sec) + Double(t.tv_usec) / 1e6 }
        return seconds(usage.ru_utime) + seconds(usage.ru_stime)
    }

    /// The current resident size (macOS: the task's physical footprint; Linux: /proc/self/statm).
    public static func residentMB() -> Double {
        #if canImport(Darwin)
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
        let result = withUnsafeMutablePointer(to: &info) { pointer in
            pointer.withMemoryRebound(to: integer_t.self, capacity: Int(count)) { task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count) }
        }
        guard result == KERN_SUCCESS else { return 0 }
        return Double(info.phys_footprint) / 1_048_576
        #else
        guard let text = try? String(contentsOfFile: "/proc/self/statm", encoding: .utf8) else { return 0 }
        let fields = text.split(separator: " ")
        guard fields.count > 1, let pages = Double(fields[1]) else { return 0 }
        return pages * Double(sysconf(Int32(_SC_PAGESIZE))) / 1_048_576
        #endif
    }

    public static func monotonic() -> Double {
        var t = timespec()
        clock_gettime(CLOCK_MONOTONIC, &t)
        return Double(t.tv_sec) + Double(t.tv_nsec) / 1e9
    }
}
