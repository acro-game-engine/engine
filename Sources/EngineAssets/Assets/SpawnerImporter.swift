#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

/// Imports a `.spawner` file (EngineScene/Gameplay/NPC/Spawner.swift): checks that it decodes
/// and warns about problems (impossible numbers, no prefab, prefabs and paths that aren't in the
/// project). It has no objects; a `Spawner` component names it in `asset`, and the "mobs" system
/// reads it again when it is reimported. A cooked game keeps it as written.
public struct SpawnerImporter: AssetImporter {
    public init() {}

    public var name: String { "spawner" }
    public var fileExtensions: [String] { ["spawner"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let spawner: SpawnerDefinition
        do { spawner = try SpawnerDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not a spawner: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in spawner.problems(exists: { DataTableImporter.exists($0, in: paths) }) { context.warn(problem) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `spawner` to a new `.spawner` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createSpawner(_ spawner: SpawnerDefinition, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try spawner.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    public func isSpawner(_ id: AssetID) -> Bool { record(id)?.importer == SpawnerImporter().name }

    /// The contents of the `.spawner` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func spawnerContents(of id: AssetID) -> SpawnerDefinition? {
        guard isSpawner(id), let data = try? fileData(of: id) else { return nil }
        return try? SpawnerDefinition.decode(data)
    }

    /// The spawner at `path` (relative to `Assets/`) or "asset:<id>".
    public func spawner(path: String) -> SpawnerDefinition? { assetID(forTableValue: path).flatMap { spawnerContents(of: $0) } }

    /// Problems with `spawner`, with paths checked against the project.
    public func spawnerProblems(_ spawner: SpawnerDefinition) -> [String] {
        spawner.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil })
    }

    /// The `.path` asset `key` names as a patrol route: its centerline every ~2 m, pausing at its
    /// control points (nil when it isn't a path).
    public func patrolRoute(_ key: String) -> MobPatrolRoute? {
        guard let id = pathBuildID(forKey: key), let (samples, closed) = pathSamples(of: id), !samples.isEmpty else { return nil }
        var points: [Vec3] = []
        var pauses: [Bool] = []
        var lastDistance: Float = -.infinity
        for (i, sample) in samples.enumerated() {
            let atControl = Swift.abs(sample.u - sample.u.rounded()) < 1e-3
            let isEnd = i == samples.count - 1
            guard atControl || isEnd || sample.distance - lastDistance >= 2 else { continue }
            if closed, isEnd, let first = points.first, length(first - sample.position) < 0.5 { break }
            points.append(sample.position)
            pauses.append(atControl || (!closed && (i == 0 || isEnd)))
            lastDistance = sample.distance
        }
        return MobPatrolRoute(points: points, pauses: pauses, closed: closed)
    }
}
