#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Region packs: a streamed world's cells, cooked one asset pack per region (AssetCooker.swift),
// mounted over the base pack as the player comes near and unmounted when nobody needs them.
//
// ```swift
// let assets = AssetDatabase(mounting: basePack)
// switch assets.requestRegion(named: region.name) {   // fetches it the first time
// case .mounted: try assets.sceneData(path)           // the cell's scene, from whichever pack has it
// case .loading: break                                // ask again next frame
// case .failed(let message), .unknown(let message): print(message)
// }
// assets.unmountRegion(named: region.name)            // its assets leave the database (and the GPU)
// ```
//
// A region pack holds its cells' scene files and the assets only that region uses; assets two
// regions share stay in the base pack, so a region's assets come and go with it. Natively a
// region pack is a file next to the base pack, memory-mapped when asked for; in a browser the
// player sets `regionPackFetcher` to download it (GamePlayerWeb.swift).

/// Fetches a region pack: calls `done` (on the main actor, now or later) with the opened pack.
public typealias RegionPackFetcher = @MainActor (AssetPackManifest.Region, _ done: @escaping @MainActor (Result<AssetPack, any Error>) -> Void) -> Void

/// Where a region pack is (`AssetDatabase.requestRegion(named:)`).
public enum RegionPackState: Equatable, Sendable {
    case mounted
    case loading
    case failed(String)
    /// The base pack lists no region of that name (or no pack is mounted).
    case unknown(String)
}

/// A region pack's fetch, while it runs or after it failed.
enum RegionPackLoad {
    case loading
    case failed(String)
}

extension AssetDatabase {
    /// The region packs the mounted pack lists (none for a project's database).
    public var regionIndex: [AssetPackManifest.Region] { pack?.manifest.regions ?? [] }

    /// The names of the region packs mounted now, sorted.
    public var mountedRegions: [String] { regionPacks.keys.sorted() }

    /// The region pack that holds the scene at `path` (under `Assets/`), if one does.
    public func region(holdingScene path: String) -> AssetPackManifest.Region? {
        let path = WorldAsset.normalized(path)
        return regionIndex.first { $0.scenes.contains(path) }
    }

    /// The pack holding asset `id`: the base pack or a mounted region pack.
    func packHolding(_ id: AssetID) -> AssetPack? {
        if let name = regionAssets[id], let region = regionPacks[name] { return region }
        return pack
    }

    /// Where the scene at `path` can be read now: a mounted pack that has it (base first), nil
    /// when it is in a region pack that isn't mounted, or in no pack. Thread-safe to read from.
    public func packHolding(scene path: String) -> AssetPack? {
        let path = WorldAsset.normalized(path)
        if let pack, pack.manifest.scenes.contains(where: { $0.path == path }) { return pack }
        return regionPacks.values.first { $0.manifest.scenes.contains { $0.path == path } }
    }

    /// Mounts the region `name` if it isn't, fetching it first (`regionPackFetcher`, or the file
    /// next to the base pack, opened at once). Returns where it is now.
    @discardableResult
    public func requestRegion(named name: String) -> RegionPackState {
        if regionPacks[name] != nil { return .mounted }
        guard let base = pack else { return .unknown("no pack is mounted") }
        guard let region = regionIndex.first(where: { $0.name == name }) else {
            return .unknown("\(base.name) has no region pack '\(name)'")
        }
        switch regionLoads[name] {
        case .loading?: return .loading
        case .failed(let message)?: return .failed(message)
        case nil: break
        }
        regionLoads[name] = .loading
        let done: @MainActor (Result<AssetPack, any Error>) -> Void = { [weak self] result in
            guard let self else { return }
            do {
                try self.mountRegion(try result.get(), as: name)
                self.regionLoads[name] = nil
            } catch {
                self.regionLoads[name] = .failed("region pack \(region.file): \(error)")
                EngineLog.warning("Couldn't mount region pack \(region.file): \(error)", category: .assets)
            }
        }
        if let fetcher = regionPackFetcher {
            fetcher(region, done)
        } else {
            done(Result { try AssetPack(url: base.url.deletingLastPathComponent().appendingPathComponent(region.file)) })
        }
        if regionPacks[name] != nil { return .mounted }
        if case .failed(let message)? = regionLoads[name] { return .failed(message) }
        return .loading
    }

    /// Mounts `region` (a region pack) over the base pack as `name` (default: the region its
    /// manifest names): its assets resolve like the base pack's, its scenes become readable.
    /// Throws when no base pack is mounted or `region` was cooked for another platform or texture family.
    public func mountRegion(_ region: AssetPack, as name: String? = nil) throws {
        guard let base = pack else { throw AssetPackError.incompatible("region packs mount over a pack, and none is mounted") }
        guard region.manifest.platform == base.manifest.platform, region.manifest.textureFamily == base.manifest.textureFamily else {
            throw AssetPackError.incompatible("\(region.name) is for \(region.manifest.platform.rawValue) / \(region.manifest.textureFamily.rawValue), "
                                              + "the game's pack for \(base.manifest.platform.rawValue) / \(base.manifest.textureFamily.rawValue)")
        }
        let name = name ?? region.manifest.region ?? region.name
        if regionPacks[name] != nil { unmountRegion(named: name) }
        regionPacks[name] = region
        for entry in region.manifest.assets where records[entry.id] == nil {
            records[entry.id] = AssetRecord(
                id: entry.id, path: entry.path, importer: entry.importer, objects: entry.objectInfos, importError: nil,
                sidecar: AssetSidecar(id: entry.id, importer: entry.importer, settings: nil),
                sourceHash: entry.data?.hash ?? "", size: Int64(entry.byteCount), modified: 0)
            regionAssets[entry.id] = name
            unmountedAssets.remove(entry.id)
            setPath(entry.path, for: entry.id)
        }
        _ = bumpRevision()
    }

    /// Unmounts the region pack `name`: its assets leave the database (renderers release their
    /// GPU data on their next frame) and its scenes can't be read until it is mounted again.
    public func unmountRegion(named name: String) {
        regionLoads[name] = nil
        guard regionPacks.removeValue(forKey: name) != nil else { return }
        for (id, owner) in regionAssets where owner == name {
            regionAssets[id] = nil
            if let path = records[id]?.path { setPath(path, for: nil) }
            records[id] = nil
            loaded[id] = nil
            revisions[id] = nil
            packLoadFailures.remove(id)
            unmountedAssets.insert(id)
        }
        _ = bumpRevision()
    }

    /// The bytes of the scene file at `path` from whichever mounted pack has it (on the main actor).
    public func sceneData(_ path: String) throws -> Data {
        guard let pack else { return try Data(contentsOf: project.url(forAssetPath: WorldAsset.normalized(path))) }
        guard let holder = packHolding(scene: path) else {
            if let region = region(holdingScene: path) { throw AssetPackError.unknownScene(path, pack: region.file + " (not mounted)", available: []) }
            throw AssetPackError.unknownScene(path, pack: pack.name, available: pack.manifest.scenes.map(\.path))
        }
        return try holder.scene(WorldAsset.normalized(path))
    }
}
