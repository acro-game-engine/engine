#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The cells of a `.world` file, for `WorldStreamer`: each (cell, level) is the scene files the
// file lists for it, read and decoded in a background job; a cell's terrain tile (a `.terrain`
// prefab) joins its main level; its proxy is its proxy scene or its boxes.
//
// In a project (the editor's play mode, GameRunner) scene files are read from `Assets/`. In a
// cooked game they come from the packs: when a cell's scenes are in a region pack that isn't
// mounted yet, the cell answers `.pending` and the pack is fetched (AssetDatabase+Regions.swift);
// region packs stay mounted while any of their cells is in, and the last `keepsIdleRegions`
// unused ones are kept a while longer in case the player turns back.

/// A `WorldCellSource` over a `.world` file. See the notes at the top of this file.
@MainActor
public final class WorldCellFiles: WorldCellSource {
    public let world: WorldAsset
    /// The `.world`'s path under `Assets/`.
    public let worldPath: String
    public private(set) weak var assets: AssetDatabase?
    /// Region packs no cell uses any more that stay mounted (default 4).
    public var keepsIdleRegions = 4
    /// Builds a cell's proxy instead of its file's (impostors and merged HLOD meshes plug in here):
    /// return nil to use the file's.
    public var proxyBuilder: ((WorldCell, WorldCellProxy?) -> WorldCellRequest?)?

    private let entries: [WorldCell: WorldCellEntry]
    private let types: ComponentTypeTable
    private var regionUse: [String: Int] = [:]
    private var idleRegions: [String] = []
    private var acquired: [WorldCell: [Int: [String]]] = [:]

    public init(world: WorldAsset, worldPath: String, assets: AssetDatabase) {
        self.world = world
        self.worldPath = WorldAsset.normalized(worldPath)
        self.assets = assets
        entries = world.entriesByCell
        types = ComponentRegistry.snapshot()
    }

    /// Region packs in use now, by name, with how many (cell, level)s use each.
    public var regionsInUse: [String: Int] { regionUse.filter { $0.value > 0 } }

    public func content(for cell: WorldCell, level: Int) -> WorldCellRequest {
        guard let entry = entries[cell], let assets else { return .none }
        if level == WorldStreamer.proxyLevel {
            if let custom = proxyBuilder?(cell, entry.proxy) { return custom }
            guard let proxy = entry.proxy, !proxy.isEmpty else { return .none }
            if let scene = proxy.scene { return load([scene], cell: cell, level: level, terrain: nil, assets: assets) }
            return .ready(WorldCellContent(scenes: [PreparedScene(name: "\(cell.fileName).proxy", entities: WorldGenerator.proxyEntities(proxy))]))
        }
        guard world.streaming.levels.indices.contains(level) else { return .none }
        let paths = entry.levels[world.streaming.levels[level].name] ?? []
        let terrain = level == 0 ? entry.terrain : nil
        if paths.isEmpty && terrain == nil { return .none }
        return load(paths, cell: cell, level: level, terrain: terrain, assets: assets)
    }

    public func released(_ cell: WorldCell, level: Int) {
        guard let names = acquired[cell]?.removeValue(forKey: level) else { return }
        if acquired[cell]?.isEmpty == true { acquired[cell] = nil }
        for name in names {
            regionUse[name, default: 1] -= 1
            if regionUse[name]! <= 0 {
                regionUse[name] = nil
                idleRegions.removeAll { $0 == name }
                idleRegions.append(name)
            }
        }
        while idleRegions.count > max(keepsIdleRegions, 0) {
            assets?.unmountRegion(named: idleRegions.removeFirst())
        }
    }

    private func load(_ paths: [String], cell: WorldCell, level: Int, terrain: String?, assets: AssetDatabase) -> WorldCellRequest {
        let types = types
        let paths = paths.map(WorldAsset.normalized)
        let finish = terrain.map { Self.terrainFinish(WorldAsset.normalized($0), assets: assets) }
        guard assets.isMounted else {
            let urls = paths.map { assets.project.url(forAssetPath: $0) }
            return .load {
                WorldCellContent(scenes: try zip(paths, urls).map { try PreparedScene(Data(contentsOf: $1), types: types, name: $0) }, finish: finish)
            }
        }
        // A cooked game: every scene's pack must be mounted first.
        var readers: [(String, AssetPack)] = []
        var regions: [String] = []
        for path in paths {
            if let region = assets.region(holdingScene: path) {
                switch assets.requestRegion(named: region.name) {
                case .mounted: regions.append(region.name)
                case .loading: return .pending
                case .failed(let message), .unknown(let message):
                    return .load { throw AssetPackError.damaged("cell \(cell): \(message)") }
                }
            }
            guard let holder = assets.packHolding(scene: path) else {
                let name = assets.pack?.name ?? "the pack"
                return .load { throw AssetPackError.unknownScene(path, pack: name, available: []) }
            }
            readers.append((path, holder))
        }
        for name in Set(regions) {
            regionUse[name, default: 0] += 1
            idleRegions.removeAll { $0 == name }
            acquired[cell, default: [:]][level, default: []].append(name)
        }
        let reading = readers
        return .load {
            WorldCellContent(scenes: try reading.map { try PreparedScene($1.scene($0), types: types, name: $0) }, finish: finish)
        }
    }

    /// Adds the terrain tile at `path` (its prefab: chunks, colliders, scatter) under the cell's root.
    private static func terrainFinish(_ path: String, assets: AssetDatabase) -> @MainActor @Sendable (World, Entity) -> Void {
        { [weak assets] world, root in
            guard let assets, let id = assets.id(forPath: path) else {
                EngineLog.warning("World streaming: no terrain \(path)", category: .assets)
                return
            }
            let reference = AssetReference(id)
            guard let prefab = assets.prefab(reference), let template = try? prefab.template(prefabs: { assets.prefab($0) }) else {
                EngineLog.warning("World streaming: terrain \(path) didn't load", category: .assets)
                return
            }
            _ = try? world.instantiatePrefab(template, reference: reference, under: root)
        }
    }
}
