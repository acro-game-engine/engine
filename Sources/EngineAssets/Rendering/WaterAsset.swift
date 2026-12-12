#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// `.water` files (Roadmap 5A): the importer validates a `WaterProfile` (problems become
// warnings); `World.useWaterAssets` lets `world.water` (and so the renderer and buoyancy) read
// them by path or "asset:<id>" as well as "preset:<name>", cached per file version. The model is
// EngineScene/Water.

public struct WaterImporter: AssetImporter {
    public init() {}

    public var name: String { "water" }
    public var fileExtensions: [String] { ["water"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let profile: WaterProfile
        do { profile = try WaterProfile.decode(context.data()) } catch {
            throw AssetError.unreadable("not a water profile: \(error)")
        }
        for warning in profile.validationWarnings() { context.warn(warning) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isWaterProfile(_ id: AssetID) -> Bool { record(id)?.importer == WaterImporter().name }

    /// The contents of the `.water` asset `id` (nil if it isn't one or can't be read).
    public func waterProfile(of id: AssetID) -> WaterProfile? {
        guard isWaterProfile(id), let data = try? fileData(of: id) else { return nil }
        return try? WaterProfile.decode(data)
    }

    /// Writes `profile` to a new `.water` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createWater(_ profile: WaterProfile, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try profile.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.water` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeWater(_ profile: WaterProfile, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try profile.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}

/// Finds water profiles by key.
public enum WaterResolver {
    /// "preset:<name>", a `.water` path under Assets/ or "asset:<id>". Cached per file version.
    @MainActor
    public static func profile(_ key: String, assets: AssetDatabase?) -> WaterProfile? {
        let key = key.trimmingCharacters(in: .whitespaces)
        guard !key.isEmpty else { return nil }
        if key.hasPrefix("preset:") { return WaterPreset.named(String(key.dropFirst("preset:".count)))?.profile }
        guard let assets else { return nil }
        let id: AssetID?
        if let reference = AssetReference(key) {
            id = reference.asset
        } else {
            id = assets.id(forPath: key.hasPrefix("Assets/") ? String(key.dropFirst("Assets/".count)) : key)
        }
        guard let id, let record = assets.record(id), record.importer == WaterImporter().name else { return nil }
        if let cached = cache[id], cached.hash == record.sourceHash { return cached.profile }
        guard let data = try? assets.fileData(of: id), let profile = try? WaterProfile.decode(data) else { return nil }
        cache[id] = (record.sourceHash, profile)
        return profile
    }

    @MainActor private static var cache: [AssetID: (hash: String, profile: WaterProfile)] = [:]
}

extension World {
    /// Lets `water` read `.water` files from `assets` (presets always work).
    @MainActor public func useWaterAssets(_ assets: @escaping @MainActor () -> AssetDatabase?) {
        water.profiles = { key in WaterResolver.profile(key, assets: assets()) }
    }
}

/// The Terrain and Path builders' water hooks (Roadmap 5A): a lake filled to a height in a
/// terrain's basin, and a river along a path.
public enum WaterHooks {
    /// A lake: the box (center at the water level, size in XZ) around the terrain cells a flood
    /// from `seed` reaches below `level`, how many grid samples it covers and its deepest point.
    public struct Lake: Equatable, Sendable {
        public var center: Vec3
        public var size: Vec2
        public var samples: Int
        public var maxDepth: Float
    }

    /// Floods `terrain` (placed with its center at `origin`) from world XZ `seed` over every grid
    /// sample below world height `level` reachable without climbing above it (4-connected), and
    /// returns the box around them, one cell wider each side. Nil when `seed` is outside the
    /// terrain or above `level`. A flood that reaches the terrain's edge spills out of it (the
    /// box then covers the whole region it reached; lower `level` for a closed lake).
    public static func lake(in terrain: Terrain, origin: Vec3, level: Float, seed: Vec2) -> Lake? {
        let n = terrain.res, cells = n - 1
        guard cells > 0 else { return nil }
        let local = level - origin.y
        let g = terrain.gridPosition(seed.x - origin.x, seed.y - origin.z)
        let sx = Int(g.x.rounded()), sz = Int(g.y.rounded())
        guard sx >= 0, sz >= 0, sx < n, sz < n, terrain.height(x: sx, z: sz) < local else { return nil }
        var seen = [Bool](repeating: false, count: n * n)
        var stack = [(sx, sz)]
        seen[sz * n + sx] = true
        var lo = (sx, sz), hi = (sx, sz)
        var count = 0
        var deepest: Float = 0
        while let (x, z) = stack.popLast() {
            count += 1
            deepest = max(deepest, local - terrain.height(x: x, z: z))
            lo = (min(lo.0, x), min(lo.1, z))
            hi = (max(hi.0, x), max(hi.1, z))
            for (dx, dz) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
                let nx = x + dx, nz = z + dz
                guard nx >= 0, nz >= 0, nx < n, nz < n, !seen[nz * n + nx] else { continue }
                seen[nz * n + nx] = true
                if terrain.height(x: nx, z: nz) < local { stack.append((nx, nz)) }
            }
        }
        let a = terrain.position(x: max(lo.0 - 1, 0), z: max(lo.1 - 1, 0))
        let b = terrain.position(x: min(hi.0 + 1, cells), z: min(hi.1 + 1, cells))
        let center = Vec3(origin.x + (a.x + b.x) / 2, level, origin.z + (a.y + b.y) / 2)
        return Lake(center: center, size: Vec2(b.x - a.x, b.y - a.y), samples: count, maxDepth: deepest)
    }

    /// The `WaterBody` points of a river along `samples` (a path's, in its space) placed by
    /// `matrix`: the centerline every `spacing` meters or so (at most 256 points), lowered by
    /// `surfaceOffset`, and the width (`width`, else the widest sample's width times `baseWidth`).
    public static func river(samples: [PathSample], matrix: Mat4, baseWidth: Float, surfaceOffset: Float = 0,
                             spacing: Float = 4) -> (points: [Vec3], width: Float) {
        guard let first = samples.first else { return ([], baseWidth) }
        var kept: [PathSample] = [first]
        for s in samples.dropFirst() where s.distance - kept[kept.count - 1].distance >= spacing { kept.append(s) }
        if let last = samples.last, kept.last != last { kept.append(last) }
        while kept.count > 256 { kept = stride(from: 0, to: kept.count, by: 2).map { kept[$0] } + [kept[kept.count - 1]] }
        let points = kept.map { s -> Vec3 in
            let p = matrix * Vec4(s.position.x, s.position.y + surfaceOffset, s.position.z, 1)
            return Vec3(p.x, p.y, p.z)
        }
        let widest = samples.map(\.width).max() ?? 1
        return (points, baseWidth * widest)
    }
}
