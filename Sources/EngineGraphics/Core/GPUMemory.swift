#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// GPU memory counters: read-only tallies of what the backends allocated, by kind.
//
// Backends hold a `GPUMemoryAllocation` token in each buffer, texture and render target they
// make (`GPUMemory.track`), and the token's deinit takes its bytes off again, so the counters
// follow resources as they come and go without the backends keeping lists. Metal counts each
// resource's `allocatedSize`; Vulkan, WebGPU and WebGL 2 the size of what they asked for (all
// mip levels, MSAA samples), which is close but not the driver's padding. Images the window
// system owns (the swapchain) aren't counted. The profiler and memory budgets read
// `GPUMemory.snapshot()`.

/// What a GPU allocation holds.
public enum GPUMemoryKind: String, CaseIterable, Codable, Sendable {
    /// Vertex, index, uniform and storage buffers (`makeBuffer`).
    case buffer
    /// Sampled textures (`makeTexture(levels:)`, compressed textures, storage textures).
    case texture
    /// Render targets, depth textures and the device's own scene, HDR and upscaling targets.
    case renderTarget
    /// Per-frame upload memory (the transient rings behind `setVertexData` and `Frame.upload`).
    case transient
}

/// Live bytes and resource count of one kind.
public struct GPUMemoryUsage: Codable, Equatable, Sendable {
    public var bytes: Int
    public var count: Int

    public init(bytes: Int = 0, count: Int = 0) {
        self.bytes = bytes
        self.count = count
    }
}

/// The counters at one moment.
public struct GPUMemorySnapshot: Equatable, Sendable {
    /// By kind; kinds with nothing allocated are present with zeros.
    public var usage: [GPUMemoryKind: GPUMemoryUsage]
    /// The most bytes alive at once since the counters started (or `resetPeak`).
    public var peakBytes: Int

    public init(usage: [GPUMemoryKind: GPUMemoryUsage] = [:], peakBytes: Int = 0) {
        self.usage = usage
        self.peakBytes = peakBytes
    }

    public var totalBytes: Int { usage.values.reduce(0) { $0 + $1.bytes } }
    public var totalCount: Int { usage.values.reduce(0) { $0 + $1.count } }
    public subscript(kind: GPUMemoryKind) -> GPUMemoryUsage { usage[kind] ?? GPUMemoryUsage() }
}

/// A set of counters. Backends use the shared one (`GPUMemory.shared`); tests make their own.
public final class GPUMemoryCounters: @unchecked Sendable {
    private let lock = NSLock()
    private var usage: [GPUMemoryKind: GPUMemoryUsage] = [:]
    private var total = 0
    private var peak = 0

    public init() {}

    /// Counts `bytes` of `kind` until the returned token is released.
    public func track(_ kind: GPUMemoryKind, bytes: Int) -> GPUMemoryAllocation {
        let bytes = max(bytes, 0)
        lock.withLock {
            usage[kind, default: GPUMemoryUsage()].bytes += bytes
            usage[kind, default: GPUMemoryUsage()].count += 1
            total += bytes
            peak = max(peak, total)
        }
        return GPUMemoryAllocation(kind: kind, bytes: bytes, counters: self)
    }

    fileprivate func release(_ kind: GPUMemoryKind, bytes: Int) {
        lock.withLock {
            usage[kind, default: GPUMemoryUsage()].bytes -= bytes
            usage[kind, default: GPUMemoryUsage()].count -= 1
            total -= bytes
        }
    }

    public func snapshot() -> GPUMemorySnapshot {
        lock.withLock {
            var all = usage
            for kind in GPUMemoryKind.allCases where all[kind] == nil { all[kind] = GPUMemoryUsage() }
            return GPUMemorySnapshot(usage: all, peakBytes: peak)
        }
    }

    /// Starts the peak again from what is alive now.
    public func resetPeak() {
        lock.withLock { peak = total }
    }
}

/// Keeps its bytes counted while alive (a backend resource holds it).
public final class GPUMemoryAllocation: @unchecked Sendable {
    public let kind: GPUMemoryKind
    public let bytes: Int
    private let counters: GPUMemoryCounters

    fileprivate init(kind: GPUMemoryKind, bytes: Int, counters: GPUMemoryCounters) {
        self.kind = kind
        self.bytes = bytes
        self.counters = counters
    }

    deinit { counters.release(kind, bytes: bytes) }
}

/// The GPU memory the backends allocated (see the notes at the top of this file).
public enum GPUMemory {
    /// The counters every backend reports to.
    public static let shared = GPUMemoryCounters()

    /// What is allocated now, by kind.
    public static func snapshot() -> GPUMemorySnapshot { shared.snapshot() }

    /// Counts `bytes` of `kind` in the shared counters until the token is released (backends).
    public static func track(_ kind: GPUMemoryKind, bytes: Int) -> GPUMemoryAllocation { shared.track(kind, bytes: bytes) }

    /// Bytes of a 2D texture of `format` with `mipLevels` levels (each half the size of the one
    /// before, at least 1 texel) and `samples` samples per texel.
    public static func textureBytes(width: Int, height: Int, format: TextureFormat, mipLevels: Int = 1, samples: Int = 1) -> Int {
        var total = 0
        var w = max(width, 1), h = max(height, 1)
        for _ in 0..<max(mipLevels, 1) {
            total += format.byteCount(width: w, height: h)
            w = max(w / 2, 1)
            h = max(h / 2, 1)
        }
        return total * max(samples, 1)
    }
}
