#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineViewport
import EngineScene
import EngineGameplay
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineUI
import EngineRendering
import EngineNet

// The GPU profiler: per-pass GPU times, draws, triangles and memory for every frame, kept in a
// ring by `GPUProfileRecorder` (`Engine.gpuProfiler`), summarized into captures that compare.
//
// Pass times come from the backends' per-pass timestamps (`RenderDevice.gpuPassTimes`: Metal
// counter samples, Vulkan timestamp queries, WebGPU timestamp queries, WebGL 2's timer query
// extension), which lag the CPU by a frame or two. They exclude time the GPU waits (for a
// drawable, on macOS), unlike the command buffer's span or the frame time, which presentation
// caps: measure GPU cost with them. A pass name that repeats in a frame (several shadow
// cascades) is numbered from the second on: "shadow", "shadow#2".
//
// Captures are compact JSON (milliseconds rounded to 3 decimals). `GPUProfileComparison` answers
// "which pass got slower" between two of them: per pass, the change in median, sorted by it, with
// a one-line `summary`.

/// One pass's GPU time in a frame.
public struct GPUProfilePass: Codable, Equatable, Sendable {
    public var name: String
    public var ms: Double

    public init(name: String, ms: Double) {
        self.name = name
        self.ms = ms
    }
}

/// One frame as the GPU profiler records it.
public struct GPUProfileFrame: Codable, Equatable, Sendable {
    /// The engine's frame number.
    public var index: Int
    /// GPU time per pass of the most recent frame the GPU finished (empty when the backend can't time passes).
    public var passes: [GPUProfilePass]
    /// CPU time of `Game.update` and of recording the frame.
    public var updateMs: Double
    public var renderMs: Double
    /// Wall time between frames (capped by presentation on macOS: not GPU cost).
    public var frameMs: Double
    public var draws: Int
    public var triangles: Int
    /// GPU memory the backends allocated (`GPUMemory`).
    public var gpuMemoryBytes: Int

    public init(index: Int, passes: [GPUProfilePass], updateMs: Double = 0, renderMs: Double = 0, frameMs: Double = 0,
                draws: Int = 0, triangles: Int = 0, gpuMemoryBytes: Int = 0) {
        self.index = index
        self.passes = passes
        self.updateMs = updateMs
        self.renderMs = renderMs
        self.frameMs = frameMs
        self.draws = draws
        self.triangles = triangles
        self.gpuMemoryBytes = gpuMemoryBytes
    }

    /// The frame `stats` describe, passes numbered by occurrence.
    public init(index: Int, stats: FrameStats, gpuMemoryBytes: Int) {
        self.init(index: index, passes: Self.numbered(stats.gpuPassTimes), updateMs: stats.updateTime * 1000,
                  renderMs: stats.renderTime * 1000, frameMs: stats.frameTime * 1000, draws: stats.drawCalls,
                  triangles: stats.triangles, gpuMemoryBytes: gpuMemoryBytes)
    }

    /// The sum of the passes.
    public var gpuMs: Double { passes.reduce(0) { $0 + $1.ms } }

    /// `times` with repeated names numbered from the second on ("shadow", "shadow#2").
    public static func numbered(_ times: [GPUPassTime]) -> [GPUProfilePass] {
        var seen: [String: Int] = [:]
        return times.map { pass in
            let occurrence = seen[pass.name, default: 0]
            seen[pass.name] = occurrence + 1
            return GPUProfilePass(name: occurrence == 0 ? pass.name : "\(pass.name)#\(occurrence + 1)", ms: pass.seconds * 1000)
        }
    }
}

/// Statistics of one value over a capture's frames, in milliseconds (or units, for counts).
public struct GPUProfileStat: Codable, Equatable, Sendable {
    /// Median: what comparisons use (hitches don't move it).
    public var ms: Double
    public var mean: Double
    public var p95: Double
    public var max: Double

    public init(ms: Double, mean: Double, p95: Double, max: Double) {
        self.ms = ms
        self.mean = mean
        self.p95 = p95
        self.max = max
    }

    /// Of `values` (zeros when empty), rounded to 3 decimals.
    public init(_ values: [Double]) {
        guard !values.isEmpty else {
            self.init(ms: 0, mean: 0, p95: 0, max: 0)
            return
        }
        let sorted = values.sorted()
        func at(_ fraction: Double) -> Double { sorted[min(Int((Double(sorted.count - 1) * fraction).rounded()), sorted.count - 1)] }
        self.init(ms: GPUProfileCapture.round(at(0.5)), mean: GPUProfileCapture.round(values.reduce(0, +) / Double(values.count)),
                  p95: GPUProfileCapture.round(at(0.95)), max: GPUProfileCapture.round(sorted.last!))
    }
}

/// One pass's statistics in a capture.
public struct GPUProfilePassStat: Codable, Equatable, Sendable {
    public var pass: String
    /// Median GPU milliseconds over the frames it ran in.
    public var ms: Double
    public var mean: Double
    public var p95: Double
    /// Its share of the median frame's GPU time (0-1).
    public var share: Double
    /// How many of the capture's frames it ran in.
    public var frames: Int
}

/// Frames summarized: per-pass GPU time, totals, draws, triangles and memory (see the notes at the top).
public struct GPUProfileCapture: Codable, Equatable, Sendable {
    public var name: String
    /// "metal", "vulkan", "webgpu", "webgl2"; and the GPU.
    public var backend: String
    public var device: String
    public var frames: Int
    /// Whether the backend reported pass times (false: every pass list is empty, nothing to compare).
    public var timed: Bool
    /// Passes slowest first (by median).
    public var passes: [GPUProfilePassStat]
    /// The sum of the passes per frame.
    public var gpu: GPUProfileStat
    public var update: GPUProfileStat
    public var render: GPUProfileStat
    /// Wall time between frames: capped by presentation on macOS, so not GPU cost.
    public var frame: GPUProfileStat
    public var draws: GPUProfileStat
    public var triangles: GPUProfileStat
    /// GPU memory the backends allocated, the most during the capture.
    public var gpuMemoryMB: Double

    public init(name: String, frames: [GPUProfileFrame], backend: String = "", device: String = "") {
        self.name = name
        self.backend = backend
        self.device = device
        self.frames = frames.count
        timed = frames.contains { !$0.passes.isEmpty }
        let timedFrames = frames.filter { !$0.passes.isEmpty }
        gpu = GPUProfileStat(timedFrames.map(\.gpuMs))
        update = GPUProfileStat(frames.map(\.updateMs))
        render = GPUProfileStat(frames.map(\.renderMs))
        frame = GPUProfileStat(frames.map(\.frameMs))
        draws = GPUProfileStat(frames.map { Double($0.draws) })
        triangles = GPUProfileStat(frames.map { Double($0.triangles) })
        gpuMemoryMB = MemoryBudgetCheck.megabytes(frames.map(\.gpuMemoryBytes).max() ?? 0)
        var order: [String] = []
        var times: [String: [Double]] = [:]
        for frame in timedFrames {
            for pass in frame.passes {
                if times[pass.name] == nil { order.append(pass.name) }
                times[pass.name, default: []].append(pass.ms)
            }
        }
        let total = gpu.ms
        passes = order.map { name in
            let stat = GPUProfileStat(times[name]!)
            return GPUProfilePassStat(pass: name, ms: stat.ms, mean: stat.mean, p95: stat.p95,
                                      share: total > 0 ? Self.round(stat.ms / total) : 0, frames: times[name]!.count)
        }.sorted { $0.ms != $1.ms ? $0.ms > $1.ms : $0.pass < $1.pass }
    }

    static func round(_ value: Double) -> Double { (value * 1000).rounded() / 1000 }

    /// The `count` slowest passes.
    public func top(_ count: Int) -> [GPUProfilePassStat] { Array(passes.prefix(max(count, 0))) }

    public func pass(_ name: String) -> GPUProfilePassStat? { passes.first { $0.pass == name } }

    public func jsonData() throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        return try encoder.encode(self)
    }

    public func save(to url: URL) throws {
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        #if os(WASI)
        try jsonData().write(to: url)  // no temporary files in WASI
        #else
        try jsonData().write(to: url, options: .atomic)
        #endif
    }

    public static func load(from url: URL) throws -> GPUProfileCapture {
        try JSONDecoder().decode(GPUProfileCapture.self, from: Data(contentsOf: url))
    }
}

/// How one pass changed between two captures.
public struct GPUProfilePassDelta: Codable, Equatable, Sendable {
    public var pass: String
    /// Median milliseconds before and after (nil: the pass didn't run in that capture).
    public var before: Double?
    public var after: Double?
    /// after - before, in milliseconds (a missing side counts as 0).
    public var delta: Double
    /// The change relative to before (nil when the pass is new).
    public var percent: Double?
}

/// Two captures compared: which passes got slower or faster (see the notes at the top).
public struct GPUProfileComparison: Codable, Equatable, Sendable {
    public var before: String
    public var after: String
    /// One line: the pass that got slower the most, or that nothing changed beyond noise.
    public var summary: String
    /// Passes that got slower beyond `threshold`, most first (new passes included).
    public var slower: [GPUProfilePassDelta]
    /// Passes that got faster beyond it, most first (removed passes included).
    public var faster: [GPUProfilePassDelta]
    /// How many passes changed less than the threshold.
    public var unchanged: Int
    /// The sum of the passes (median), before and after, and the change.
    public var gpu: GPUProfilePassDelta
    public var draws: [Double]
    public var triangles: [Double]
    public var gpuMemoryMB: [Double]
    /// A pass counts as changed when its median moved by more than this many milliseconds and
    /// more than `thresholdPercent` of before.
    public var thresholdMs: Double
    public var thresholdPercent: Double
    /// Something makes the comparison doubtful (different backends or GPUs, untimed captures).
    public var warnings: [String]

    public init(_ a: GPUProfileCapture, _ b: GPUProfileCapture, thresholdMs: Double = 0.05, thresholdPercent: Double = 5) {
        before = a.name
        after = b.name
        self.thresholdMs = thresholdMs
        self.thresholdPercent = thresholdPercent
        var warnings: [String] = []
        if a.backend != b.backend { warnings.append("different backends: \(a.backend) vs \(b.backend)") }
        if a.device != b.device { warnings.append("different GPUs: \(a.device) vs \(b.device)") }
        if !a.timed || !b.timed { warnings.append("no per-pass GPU times in \(!a.timed ? a.name : b.name) (the backend can't time passes)") }
        self.warnings = warnings
        let names = a.passes.map(\.pass) + b.passes.map(\.pass).filter { name in !a.passes.contains { $0.pass == name } }
        var changed: [GPUProfilePassDelta] = []
        var unchanged = 0
        for name in names {
            let x = a.pass(name)?.ms, y = b.pass(name)?.ms
            let delta = Self.delta(name, x, y)
            let big = abs(delta.delta) > thresholdMs && (x.map { $0 > 0 ? abs(delta.delta) / $0 * 100 > thresholdPercent : true } ?? true)
            if big { changed.append(delta) } else { unchanged += 1 }
        }
        slower = changed.filter { $0.delta > 0 }.sorted { $0.delta > $1.delta }
        faster = changed.filter { $0.delta < 0 }.sorted { $0.delta < $1.delta }
        self.unchanged = unchanged
        gpu = Self.delta("gpu", a.timed ? a.gpu.ms : nil, b.timed ? b.gpu.ms : nil)
        draws = [a.draws.ms, b.draws.ms]
        triangles = [a.triangles.ms, b.triangles.ms]
        gpuMemoryMB = [a.gpuMemoryMB, b.gpuMemoryMB]
        func describe(_ d: GPUProfilePassDelta) -> String {
            let from = d.before.map { String(format: "%.3f", $0) } ?? "absent"
            let to = d.after.map { String(format: "%.3f", $0) } ?? "absent"
            let percent = d.percent.map { String(format: " (%+.0f%%)", $0) } ?? ""
            return "\(d.pass) \(from) -> \(to) ms" + String(format: ", %+.3f ms", d.delta) + percent
        }
        if let worst = slower.first {
            summary = "slower: " + describe(worst) + (slower.count > 1 ? "; \(slower.count - 1) more slower" : "")
                + (faster.isEmpty ? "" : "; \(faster.count) faster") + "; GPU total " + String(format: "%+.3f ms", gpu.delta)
        } else if let best = faster.first {
            summary = "no pass got slower; faster: " + describe(best) + "; GPU total " + String(format: "%+.3f ms", gpu.delta)
        } else {
            summary = "no pass changed by more than \(thresholdMs) ms and \(thresholdPercent)%; GPU total " + String(format: "%+.3f ms", gpu.delta)
        }
    }

    private static func delta(_ name: String, _ x: Double?, _ y: Double?) -> GPUProfilePassDelta {
        let delta = GPUProfileCapture.round((y ?? 0) - (x ?? 0))
        let percent = x.flatMap { $0 > 0 ? (delta / $0 * 1000).rounded() / 10 : nil }
        return GPUProfilePassDelta(pass: name, before: x, after: y, delta: delta, percent: percent)
    }
}

/// Keeps the last frames (`capacity`, default 600) and the captures made of them by name. The
/// engine records a frame at the end of each (`Engine.gpuProfiler`).
@MainActor
public final class GPUProfileRecorder {
    /// Frames kept (at least 1).
    public var capacity = 600 {
        didSet {
            capacity = Swift.max(capacity, 1)
            if ring.count > capacity { ring = Array(frames.suffix(capacity)); ringStart = 0 }
        }
    }
    private var ring: [GPUProfileFrame] = []
    private var ringStart = 0
    /// Bumped by every frame recorded (the panel redraws when it changes).
    public private(set) var revision = 0
    /// Captures by name, the newest last in `captureOrder`.
    public private(set) var captures: [String: GPUProfileCapture] = [:]
    public private(set) var captureOrder: [String] = []
    /// The backend and GPU captures record.
    public var backend = ""
    public var device = ""
    private var waiting: [(count: Int, frames: [GPUProfileFrame], name: String, done: @MainActor (GPUProfileCapture) -> Void)] = []

    public init() {}

    /// The kept frames, oldest first.
    public var frames: [GPUProfileFrame] {
        ring.count < capacity || ringStart == 0 ? ring : Array(ring[ringStart...] + ring[..<ringStart])
    }

    /// The newest `count` frames, oldest first.
    public func recent(_ count: Int) -> [GPUProfileFrame] { Array(frames.suffix(Swift.max(count, 0))) }

    public func record(_ frame: GPUProfileFrame) {
        if ring.count < capacity {
            ring.append(frame)
        } else {
            ring[ringStart] = frame
            ringStart = (ringStart + 1) % capacity
        }
        revision += 1
        guard !waiting.isEmpty else { return }
        var finished: [(GPUProfileCapture, @MainActor (GPUProfileCapture) -> Void)] = []
        for i in waiting.indices.reversed() {
            waiting[i].frames.append(frame)
            if waiting[i].frames.count >= waiting[i].count {
                let wait = waiting.remove(at: i)
                finished.append((store(GPUProfileCapture(name: wait.name, frames: wait.frames, backend: backend, device: device)), wait.done))
            }
        }
        for (capture, done) in finished.reversed() { done(capture) }
    }

    /// Captures the next `frames` frames as `name` (default "capture-N"), then calls `done`.
    public func capture(frames: Int, name: String? = nil, done: @escaping @MainActor (GPUProfileCapture) -> Void) {
        let name = name ?? nextName()
        waiting.append((Swift.max(frames, 1), [], name, done))
    }

    /// A capture of the newest `frames` frames already recorded, stored as `name`.
    @discardableResult
    public func captureRecent(frames: Int, name: String? = nil) -> GPUProfileCapture {
        store(GPUProfileCapture(name: name ?? nextName(), frames: recent(frames), backend: backend, device: device))
    }

    /// Keeps `capture` under its name (replacing one of that name).
    @discardableResult
    public func store(_ capture: GPUProfileCapture) -> GPUProfileCapture {
        if captures[capture.name] != nil { captureOrder.removeAll { $0 == capture.name } }
        captures[capture.name] = capture
        captureOrder.append(capture.name)
        return capture
    }

    /// Whether captures are waiting for frames.
    public var isCapturing: Bool { !waiting.isEmpty }

    private func nextName() -> String {
        var n = captureOrder.count + 1
        while captures["capture-\(n)"] != nil { n += 1 }
        return "capture-\(n)"
    }

    /// Forgets the frames (not the captures).
    public func clearFrames() {
        ring.removeAll()
        ringStart = 0
        revision += 1
    }
}

// MARK: - Memory

/// The process's memory, measured.
public enum ProcessMemory {
    /// Resident memory in bytes (macOS: the task's physical footprint, as Activity Monitor shows;
    /// Linux: resident set), nil where it isn't read yet (Windows, the browser).
    public static func residentBytes() -> Int? {
        #if canImport(Darwin)
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
        let result = withUnsafeMutablePointer(to: &info) { pointer in
            pointer.withMemoryRebound(to: integer_t.self, capacity: Int(count)) { task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count) }
        }
        return result == KERN_SUCCESS ? Int(info.phys_footprint) : nil
        #elseif os(Linux)
        guard let text = try? String(contentsOfFile: "/proc/self/statm", encoding: .utf8) else { return nil }
        let fields = text.split(separator: " ")
        guard fields.count > 1, let pages = Int(fields[1]) else { return nil }
        return pages * Int(sysconf(Int32(_SC_PAGESIZE)))
        #else
        return nil
        #endif
    }
}

/// Builds `MemoryReport`s of the running engine: GPU memory by kind (`GPUMemory`), the process,
/// the loaded assets by kind, and what systems register.
@MainActor
public enum MemoryTracker {
    /// A system's memory: CPU and GPU bytes now.
    public typealias Provider = @MainActor () -> (cpuBytes: Int, gpuBytes: Int)

    private static var providers: [(id: String, provider: Provider)] = []

    /// Adds `system` (reported as `cpu.<system>` or `gpu.<system>` by where its bytes are, or
    /// both) to every report; registering a name again replaces it. GPU bytes are for memory the
    /// backends don't allocate (it would count twice with the `gpu.*` kinds otherwise).
    public static func register(_ system: String, _ provider: @escaping Provider) {
        providers.removeAll { $0.id == system }
        providers.append((system, provider))
    }

    public static func unregister(_ system: String) {
        providers.removeAll { $0.id == system }
    }

    /// The report: `gpu.*` from `gpu`, `cpu.process`, `asset.*` from `assets`' loaded assets, and the registered systems.
    public static func report(gpu: GPUMemorySnapshot = GPUMemory.snapshot(), assets: AssetDatabase? = nil,
                              process: Int? = ProcessMemory.residentBytes()) -> MemoryReport {
        var entries = GPUMemoryKind.allCases.map { kind in
            MemoryEntry(id: "gpu." + kind.rawValue, gpuBytes: gpu[kind].bytes, count: gpu[kind].count)
        }
        if let process { entries.append(MemoryEntry(id: "cpu.process", cpuBytes: process)) }
        for (id, provider) in providers {
            let bytes = provider()
            if bytes.cpuBytes > 0 || bytes.gpuBytes == 0 { entries.append(MemoryEntry(id: "cpu." + id, cpuBytes: bytes.cpuBytes)) }
            if bytes.gpuBytes > 0 { entries.append(MemoryEntry(id: "gpu." + id, gpuBytes: bytes.gpuBytes)) }
        }
        // The assets' GPU estimates are already inside the measured gpu.* entries.
        entries += (assets?.memoryEntries() ?? []).map { MemoryEntry(id: $0.id, cpuBytes: $0.cpuBytes, gpuBytes: $0.gpuBytes, count: $0.count) }
        return MemoryReport(entries: entries, measured: true)
    }
}
