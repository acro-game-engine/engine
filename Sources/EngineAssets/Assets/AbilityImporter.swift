#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

/// Imports an `.ability` file (EngineScene/Gameplay/Abilities): checks that it decodes and warns
/// about problems (impossible numbers, effects missing what they need, formulas that don't parse,
/// auras, prefabs and abilities that aren't in the project). It has no objects; the "abilities"
/// system reads the file again whenever it is reimported (hot reload). A cooked game keeps it as written.
public struct AbilityImporter: AssetImporter {
    public init() {}

    public var name: String { "ability" }
    public var fileExtensions: [String] { ["ability"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let ability: AbilityDefinition
        do { ability = try AbilityDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not an ability: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in ability.problems(exists: { DataTableImporter.exists($0, in: paths) }, path: context.assetPath) { context.warn(problem) }
        return ImportedAsset()
    }
}

/// Imports a `.aura` file: a buff or debuff that abilities apply by path.
public struct AuraImporter: AssetImporter {
    public init() {}

    public var name: String { "aura" }
    public var fileExtensions: [String] { ["aura"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let aura: AuraDefinition
        do { aura = try AuraDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not an aura: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in aura.problems(exists: { DataTableImporter.exists($0, in: paths) }) { context.warn(problem) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `ability` to a new `.ability` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createAbility(_ ability: AbilityDefinition, at path: String) throws -> AssetID {
        try createJSONAsset(ability.fileData(), at: path)
    }

    /// Writes `aura` to a new `.aura` file at `path` and imports it.
    @discardableResult
    public func createAura(_ aura: AuraDefinition, at path: String) throws -> AssetID {
        try createJSONAsset(aura.fileData(), at: path)
    }

    private func createJSONAsset(_ data: Data, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    public func isAbility(_ id: AssetID) -> Bool { record(id)?.importer == AbilityImporter().name }
    public func isAura(_ id: AssetID) -> Bool { record(id)?.importer == AuraImporter().name }

    /// The contents of the `.ability` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func abilityContents(of id: AssetID) -> AbilityDefinition? {
        guard isAbility(id), let data = try? fileData(of: id) else { return nil }
        return try? AbilityDefinition.decode(data)
    }

    public func auraContents(of id: AssetID) -> AuraDefinition? {
        guard isAura(id), let data = try? fileData(of: id) else { return nil }
        return try? AuraDefinition.decode(data)
    }

    /// The ability at `path` (relative to `Assets/`, a leading `Assets/` is allowed) or "asset:<id>".
    public func ability(path: String) -> AbilityDefinition? { assetID(forTableValue: path).flatMap { abilityContents(of: $0) } }
    public func aura(path: String) -> AuraDefinition? { assetID(forTableValue: path).flatMap { auraContents(of: $0) } }

    /// Overwrites the `.ability` (or `.aura`) asset `id` with `data` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeAbilityFile(_ data: Data, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try data.write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }

    /// Problems with `ability`, with paths checked against the project.
    public func abilityProblems(_ ability: AbilityDefinition, path: String = "") -> [String] {
        ability.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil }, path: path)
    }
}

extension World {
    /// Points the world's abilities at a project: `.ability` and `.aura` files by path (or
    /// "asset:<id>"), read again when they are reimported, and summons and projectile visuals
    /// spawned from prefabs. `addGameplay` calls it.
    public func useAbilities(from assets: @escaping () -> AssetDatabase?) {
        final class Cache {
            var abilities: [String: (revision: Int, value: AbilityDefinition?)] = [:]
            var auras: [String: (revision: Int, value: AuraDefinition?)] = [:]
        }
        let cache = Cache()
        abilities.abilityLoader = { key in
            guard let database = assets(), let id = database.assetID(forTableValue: key) else { return nil }
            let revision = database.revision(of: id)
            if let hit = cache.abilities[key], hit.revision == revision { return hit.value }
            let value = database.abilityContents(of: id)
            cache.abilities[key] = (revision, value)
            return value
        }
        abilities.auraLoader = { key in
            guard let database = assets(), let id = database.assetID(forTableValue: key) else { return nil }
            let revision = database.revision(of: id)
            if let hit = cache.auras[key], hit.revision == revision { return hit.value }
            let value = database.auraContents(of: id)
            cache.auras[key] = (revision, value)
            return value
        }
        abilities.spawnPrefab = { path, world in
            guard let database = assets(), let id = database.assetID(forTableValue: path), let prefab = database.prefab(AssetReference(id)) else { return nil }
            return world.instantiate(prefab).first
        }
    }
}
