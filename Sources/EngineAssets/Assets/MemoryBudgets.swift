#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics

// Memory reports and budgets.
//
// A `MemoryReport` lists memory by entry, each with an id that says what it is:
//
// - `asset.<kind>`: imported assets of a kind (`texture`, `mesh`, `material`, `prefab`,
//   `animation`, `animationGraph`, `audio`), CPU copies and the GPU memory they take once uploaded
//   (estimated from their sizes; textures as the cook compresses them).
// - `gpu.<kind>`: what the backends allocated (`GPUMemory`: `buffer`, `texture`, `renderTarget`,
//   `transient`), measured.
// - `cpu.process`: the process's resident memory, measured; `cpu.<system>` and `gpu.<system>`
//   entries that systems register (`MemoryTracker`).
//
// Budgets live in Project.json, per platform (`macos`, `windows`, `linux`, `web`) over a `default`
// that every platform starts from, in megabytes by key:
//
// ```json
// "memory": { "budgets": {
//   "default": { "gpu": 2048, "cpu": 4096, "asset.texture": 1024, "maxAsset.texture": 64 },
//   "web":     { "gpu": 512, "asset.texture": 256, "maxAsset.texture": 16 }
// } }
// ```
//
// Keys: `gpu` (all GPU memory: the `gpu.*` entries, or the assets' GPU estimate when nothing was
// measured), `cpu` (`cpu.process`, else the CPU entries' sum), any entry id (`asset.texture`,
// `gpu.renderTarget`: that entry's CPU + GPU bytes), and `maxAsset.<kind>` (one asset of that kind,
// checked at import). Going over a budget warns at import and fails `Editor --memory-check`
// (exit code 3) and `GameRunner --memory-check`.

/// Megabytes by budget key (see the notes above).
public typealias MemoryBudget = [String: Double]

/// `Project.json`'s `memory` section.
public struct MemoryBudgetSettings: Codable, Equatable, Sendable {
    /// Budgets by platform (`macos`, `windows`, `linux`, `web`, `ios`), each over `default`.
    public var budgets: [String: MemoryBudget]

    public init(budgets: [String: MemoryBudget] = [:]) {
        self.budgets = budgets
    }

    public static let defaultKey = "default"

    /// `platform`'s budget: `default` with the platform's own keys over it.
    public func budget(for platform: String) -> MemoryBudget {
        var merged = budgets[Self.defaultKey] ?? [:]
        if platform != Self.defaultKey {
            for (key, value) in budgets[platform] ?? [:] { merged[key] = value }
        }
        return merged
    }

    /// The platforms with a budget of their own (and `default`), sorted.
    public var platforms: [String] { budgets.keys.sorted() }

    /// Why a budget can't be used (an unknown platform, a negative or non-finite limit); nil when fine.
    public func validationError() -> String? {
        let known = Set(CookPlatform.allCases.map(\.rawValue) + [Self.defaultKey])
        for (platform, budget) in budgets {
            guard known.contains(platform) else {
                return "memory.budgets: '\(platform)' isn't a platform (\(known.sorted().joined(separator: ", ")))"
            }
            for (key, value) in budget where !(value.isFinite && value >= 0) {
                return "memory.budgets.\(platform).\(key) must be a number of megabytes ≥ 0"
            }
        }
        return nil
    }
}

/// One line of a `MemoryReport`.
public struct MemoryEntry: Codable, Equatable, Sendable {
    /// What it is: `asset.texture`, `gpu.renderTarget`, `cpu.process`… (see the notes above).
    public var id: String
    public var cpuBytes: Int
    public var gpuBytes: Int
    /// How many assets or resources, when counted.
    public var count: Int?

    public init(id: String, cpuBytes: Int = 0, gpuBytes: Int = 0, count: Int? = nil) {
        self.id = id
        self.cpuBytes = cpuBytes
        self.gpuBytes = gpuBytes
        self.count = count
    }

    public var bytes: Int { cpuBytes + gpuBytes }
    /// `asset`, `gpu` or `cpu`: the part of the id before the dot.
    public var group: String { String(id.prefix { $0 != "." }) }
}

/// Memory by entry, measured or estimated (see the notes above).
public struct MemoryReport: Codable, Equatable, Sendable {
    public var entries: [MemoryEntry]
    /// Whether the GPU entries were measured on a running device (false: estimates only).
    public var measured: Bool

    public init(entries: [MemoryEntry] = [], measured: Bool = false) {
        self.entries = entries
        self.measured = measured
    }

    public func entry(_ id: String) -> MemoryEntry? { entries.first { $0.id == id } }

    /// All GPU memory: the measured `gpu.*` entries, else the assets' GPU estimates.
    public var gpuBytes: Int {
        let measuredGPU = entries.filter { $0.group == "gpu" }
        if !measuredGPU.isEmpty { return measuredGPU.reduce(0) { $0 + $1.gpuBytes } }
        return entries.reduce(0) { $0 + $1.gpuBytes }
    }

    /// All CPU memory: `cpu.process` when measured, else the entries' CPU bytes.
    public var cpuBytes: Int {
        if let process = entry("cpu.process") { return process.cpuBytes }
        return entries.reduce(0) { $0 + $1.cpuBytes }
    }

    /// Bytes a budget key measures, nil for a key this report has nothing for.
    public func bytes(forBudgetKey key: String) -> Int? {
        switch key {
        case "gpu": return gpuBytes
        case "cpu": return cpuBytes
        default: return key.hasPrefix(MemoryBudgetCheck.maxAssetPrefix) ? nil : entry(key)?.bytes
        }
    }
}

/// A budget gone over.
public struct MemoryBudgetViolation: Codable, Equatable, Sendable {
    /// The budget key (`gpu`, `asset.texture`, `maxAsset.texture`).
    public var key: String
    /// The platform whose budget it is.
    public var platform: String
    public var usedMB: Double
    public var budgetMB: Double
    /// The asset (path) for `maxAsset.*`.
    public var asset: String?

    public init(key: String, platform: String, usedMB: Double, budgetMB: Double, asset: String? = nil) {
        self.key = key
        self.platform = platform
        self.usedMB = usedMB
        self.budgetMB = budgetMB
        self.asset = asset
    }

    public var message: String {
        let used = String(format: "%.1f", usedMB), budget = String(format: "%.1f", budgetMB)
        // "macOS", not the key "macos".
        let platform = CookPlatform(rawValue: self.platform)?.title ?? self.platform
        if let asset { return "\(asset): \(used) MB, over the \(platform) budget of \(budget) MB per \(key.dropFirst(MemoryBudgetCheck.maxAssetPrefix.count)) (\(key))" }
        return "\(key) uses \(used) MB, over the \(platform) budget of \(budget) MB"
    }
}

/// Compares reports to budgets.
public enum MemoryBudgetCheck {
    public static let maxAssetPrefix = "maxAsset."
    static let megabyte = 1024.0 * 1024.0

    public static func megabytes(_ bytes: Int) -> Double { (Double(bytes) / megabyte * 100).rounded() / 100 }

    /// The budget keys `report` goes over, in key order.
    public static func violations(_ report: MemoryReport, budget: MemoryBudget, platform: String) -> [MemoryBudgetViolation] {
        budget.keys.sorted().compactMap { key in
            guard let limit = budget[key], let bytes = report.bytes(forBudgetKey: key), Double(bytes) > limit * megabyte else { return nil }
            return MemoryBudgetViolation(key: key, platform: platform, usedMB: megabytes(bytes), budgetMB: limit)
        }
    }

    /// The per-asset budgets (`maxAsset.<kind>`) of one platform's `budget` that an asset goes over.
    public static func assetViolations(_ estimate: AssetMemoryEstimate, path: String, budget: MemoryBudget, platform: String) -> [MemoryBudgetViolation] {
        estimate.byKind.keys.sorted().compactMap { kind in
            let key = maxAssetPrefix + kind, bytes = estimate.byKind[kind]!.bytes
            guard let limit = budget[key], Double(bytes) > limit * megabyte else { return nil }
            return MemoryBudgetViolation(key: key, platform: platform, usedMB: megabytes(bytes), budgetMB: limit, asset: path)
        }
    }

    /// The per-asset budgets one asset goes over, for every platform with a budget; a limit a
    /// platform takes from `default` is reported once, as default's.
    public static func assetViolations(_ estimate: AssetMemoryEstimate, path: String, settings: MemoryBudgetSettings) -> [MemoryBudgetViolation] {
        settings.platforms.flatMap { platform in
            assetViolations(estimate, path: path, budget: settings.budget(for: platform), platform: platform).filter { violation in
                platform == MemoryBudgetSettings.defaultKey || settings.budgets[platform]?[violation.key] != nil
                    || settings.budgets[MemoryBudgetSettings.defaultKey] == nil
            }
        }
    }
}

/// An imported asset's memory by asset kind (`texture`, `mesh`…), CPU copy and GPU upload.
public struct AssetMemoryEstimate: Equatable, Sendable {
    public struct Usage: Equatable, Sendable {
        public var cpuBytes = 0
        public var gpuBytes = 0
        public var count = 0
        public var bytes: Int { cpuBytes + gpuBytes }
    }

    public var byKind: [String: Usage] = [:]

    public init() {}

    public var bytes: Int { byKind.values.reduce(0) { $0 + $1.bytes } }

    mutating func add(_ kind: String, cpu: Int, gpu: Int) {
        byKind[kind, default: Usage()].cpuBytes += cpu
        byKind[kind, default: Usage()].gpuBytes += gpu
        byKind[kind, default: Usage()].count += 1
    }

    /// Estimates `asset`'s objects. `compressedTextures`: RGBA8 textures take the GPU memory of a
    /// block-compressed copy (1 byte per texel, as `--cook` makes them), else 4 bytes per texel.
    public static func of(_ asset: ImportedAsset, compressedTextures: Bool = false) -> AssetMemoryEstimate {
        var estimate = AssetMemoryEstimate()
        for object in asset.objects {
            switch object.value {
            case .mesh(let mesh):
                let bytes = mesh.vertices.count * MemoryLayout<MeshVertex>.stride + mesh.indices.count * 4
                    + (mesh.skin?.count ?? 0) * MemoryLayout<SkinInfluence>.stride + (mesh.paint?.count ?? 0) * MemoryLayout<VertexPaint>.stride
                estimate.add(AssetKind.mesh.rawValue, cpu: bytes, gpu: bytes)
            case .texture(let texture):
                let (cpu, gpu) = textureBytes(texture, compressed: compressedTextures)
                estimate.add(AssetKind.texture.rawValue, cpu: cpu, gpu: gpu)
            case .animation(let clip):
                let floats = clip.channels.reduce(0) { $0 + $1.sampler.times.count + $1.sampler.values.count }
                estimate.add(AssetKind.animation.rawValue, cpu: floats * 4, gpu: 0)
            case .prefab(let prefab):
                func nodes(_ list: [PrefabNode]) -> Int { list.reduce(list.count) { $0 + nodes($1.children) } }
                estimate.add(AssetKind.prefab.rawValue, cpu: max(nodes(prefab.roots), 1) * 256 + (prefab.scene?.count ?? 0), gpu: 0)
            case .material:
                estimate.add(AssetKind.material.rawValue, cpu: 512, gpu: 0)
            case .animationGraph:
                estimate.add(AssetKind.animationGraph.rawValue, cpu: 2048, gpu: 0)
            }
        }
        return estimate
    }

    /// CPU bytes of the pixels and GPU bytes of the uploaded texture (with its mip chain).
    static func textureBytes(_ texture: TextureAsset, compressed: Bool) -> (cpu: Int, gpu: Int) {
        func chain(_ bytes: Int) -> Int { texture.generatesMipmaps ? bytes * 4 / 3 : bytes }
        switch texture.pixels {
        case .rgba8(let image):
            let texels = image.width * image.height
            return (texels * 4, chain(texels * (compressed ? 1 : 4)))
        case .rgbaFloat(let image):
            let texels = image.width * image.height
            return (texels * 16, chain(texels * (compressed ? 1 : 8)))
        case .compressed(_, let levels):
            let bytes = levels.reduce(0) { $0 + $1.pixels.count }
            return (bytes, bytes)
        }
    }
}

extension AssetDatabase {
    /// The loaded assets' memory by kind (`asset.<kind>` entries, estimated), plus `asset.audio`
    /// (the sound files' sizes) when `includeAudio`. Only assets in memory count unless
    /// `loadAll`, which loads (and imports, if needed) every asset first: what the whole
    /// project would take, for `Editor --memory-check`.
    public func memoryEntries(loadAll: Bool = false, compressedTextures: Bool? = nil, includeAudio: Bool = true) -> [MemoryEntry] {
        let compressed = compressedTextures ?? ((project.settings.build?.textures ?? .compress) == .compress)
        if loadAll { for record in allRecords where record.importer != nil { _ = asset(record.id) } }
        var totals: [String: AssetMemoryEstimate.Usage] = [:]
        for (_, asset) in loaded {
            for (kind, usage) in AssetMemoryEstimate.of(asset, compressedTextures: compressed).byKind {
                totals[kind, default: .init()].cpuBytes += usage.cpuBytes
                totals[kind, default: .init()].gpuBytes += usage.gpuBytes
                totals[kind, default: .init()].count += usage.count
            }
        }
        if includeAudio {
            let sounds = allRecords.filter { $0.importer == AudioImporter().name }
            if !sounds.isEmpty {
                totals["audio"] = .init(cpuBytes: sounds.reduce(0) { $0 + Int($1.size) }, gpuBytes: 0, count: sounds.count)
            }
        }
        return totals.keys.sorted().map { kind in
            let usage = totals[kind]!
            return MemoryEntry(id: "asset." + kind, cpuBytes: usage.cpuBytes, gpuBytes: usage.gpuBytes, count: usage.count)
        }
    }

    /// The project's memory budgets (Project.json `memory`), empty when it has none.
    public var memoryBudgets: MemoryBudgetSettings { project.settings.memory ?? MemoryBudgetSettings() }

    /// Warnings for an asset just imported (each starts with `path`): its per-asset budgets
    /// (`maxAsset.<kind>`), and the type budgets (`asset.<kind>`) the loaded assets of its kinds now go over.
    func memoryBudgetWarnings(for asset: ImportedAsset, path: String) -> [String] {
        let settings = memoryBudgets
        guard !settings.budgets.isEmpty else { return [] }
        let compressed = (project.settings.build?.textures ?? .compress) == .compress
        let estimate = AssetMemoryEstimate.of(asset, compressedTextures: compressed)
        var warnings = MemoryBudgetCheck.assetViolations(estimate, path: path, settings: settings).map(\.message)
        let kinds = Set(estimate.byKind.keys.map { "asset." + $0 })
        guard settings.budgets.values.contains(where: { budget in budget.keys.contains(where: kinds.contains) }) else { return warnings }
        let report = MemoryReport(entries: memoryEntries(compressedTextures: compressed, includeAudio: false))
        for platform in settings.platforms {
            for violation in MemoryBudgetCheck.violations(report, budget: settings.budget(for: platform), platform: platform)
            where kinds.contains(violation.key) {
                // A platform whose limit is the default's reports once, as default.
                if platform != MemoryBudgetSettings.defaultKey, settings.budgets[platform]?[violation.key] == nil,
                   settings.budgets[MemoryBudgetSettings.defaultKey] != nil { continue }
                warnings.append("\(path): with it, the loaded assets' " + violation.message)
            }
        }
        return warnings
    }
}
