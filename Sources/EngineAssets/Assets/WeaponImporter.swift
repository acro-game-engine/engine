#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

/// Imports a `.weapon` file (EngineGameplay/Weapons, Roadmap 6B): checks that it decodes and
/// warns about problems (impossible numbers, settings for another fire mode, effects and prefabs
/// that aren't in the project or are the wrong kind). It has no objects; the "weapons" system
/// reads the file again whenever it is reimported (hot reload). A cooked game keeps it as written.
public struct WeaponImporter: AssetImporter {
    public init() {}

    public var name: String { "weapon" }
    public var fileExtensions: [String] { ["weapon"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let weapon: WeaponDefinition
        do { weapon = try WeaponDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not a weapon: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in weapon.problems(exists: { DataTableImporter.exists($0, in: paths) }) { context.warn(problem) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `weapon` to a new `.weapon` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createWeapon(_ weapon: WeaponDefinition, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try weapon.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    public func isWeapon(_ id: AssetID) -> Bool { record(id)?.importer == WeaponImporter().name }

    /// The contents of the `.weapon` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func weaponContents(of id: AssetID) -> WeaponDefinition? {
        guard isWeapon(id), let data = try? fileData(of: id) else { return nil }
        return try? WeaponDefinition.decode(data)
    }

    /// The weapon at `path` (relative to `Assets/`, a leading `Assets/` is allowed) or "asset:<id>".
    public func weapon(path: String) -> WeaponDefinition? { assetID(forTableValue: path).flatMap { weaponContents(of: $0) } }

    /// Problems with `weapon`, with paths checked against the project (and `ammo.item` against
    /// `itemExists`, e.g. the project's item tables, when given).
    public func weaponProblems(_ weapon: WeaponDefinition, itemExists: ((String) -> Bool)? = nil) -> [String] {
        weapon.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil }, itemExists: itemExists)
    }
}

extension World {
    /// Points the world's weapons at a project: `.weapon` files by path (or "asset:<id>"), read
    /// again when they are reimported, and projectile visuals spawned from prefabs. `addGameplay` calls it.
    public func useWeapons(from assets: @escaping () -> AssetDatabase?) {
        final class Cache {
            var weapons: [String: (revision: Int, value: WeaponDefinition?)] = [:]
        }
        let cache = Cache()
        weapons.weaponLoader = { key in
            guard let database = assets(), let id = database.assetID(forTableValue: key) else { return nil }
            let revision = database.revision(of: id)
            if let hit = cache.weapons[key], hit.revision == revision { return hit.value }
            let value = database.weaponContents(of: id)
            cache.weapons[key] = (revision, value)
            return value
        }
        weapons.spawnVisual = { path, world in
            guard let database = assets(), let id = database.assetID(forTableValue: path) else { return nil }
            let reference = database.asset(id)?.main.map { AssetReference(id, subAsset: $0) }
                ?? database.references(of: .prefab).first { $0.asset == id }
            guard let reference, let prefab = database.prefab(reference) else { return nil }
            return world.instantiate(prefab).first
        }
    }
}
