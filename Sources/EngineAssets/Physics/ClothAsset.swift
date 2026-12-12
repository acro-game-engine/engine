#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EnginePhysics
import EngineScene

// `.cloth` files (Roadmap 6A) in the asset database: reading and writing them, and resolving a
// `Cloth.cloth` key ("preset:<name>", a path under Assets/ or "asset:<id>") to a profile. The
// importer (EngineMeshBuild, ClothImporter.swift) makes the generated sheet, its material and a
// preview prefab.

extension BuiltInImporterName {
    public static let cloth = "cloth"
}

extension AssetDatabase {
    public func isClothFile(_ id: AssetID) -> Bool { record(id)?.importer == BuiltInImporterName.cloth }

    /// The contents of the `.cloth` asset `id` (nil if it isn't one or can't be read).
    public func cloth(of id: AssetID) -> ClothProfile? {
        guard isClothFile(id), let data = try? fileData(of: id) else { return nil }
        return try? ClothProfile.decode(data)
    }

    /// Writes `profile` to a new `.cloth` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createCloth(_ profile: ClothProfile, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try profile.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.cloth` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeCloth(_ profile: ClothProfile, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try profile.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }

    /// The `.cloth` asset `value` names: a path under `Assets/` (with or without the prefix) or "asset:<id>[#…]".
    public func clothID(_ value: String) -> AssetID? {
        let value = value.trimmingCharacters(in: .whitespaces)
        if value.hasPrefix(AssetReference.scheme), let reference = AssetReference(value) {
            return isClothFile(reference.asset) ? reference.asset : nil
        }
        let path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
        guard let id = id(forPath: path), isClothFile(id) else { return nil }
        return id
    }
}

/// Finds cloth profiles by key.
public enum ClothResolver {
    /// "preset:<name>", a `.cloth` path under Assets/ or "asset:<id>". Cached per file version.
    @MainActor
    public static func profile(_ key: String, assets: AssetDatabase?) -> ClothProfile? {
        let key = key.trimmingCharacters(in: .whitespaces)
        guard !key.isEmpty else { return nil }
        if key.hasPrefix("preset:") { return ClothProfile.preset(String(key.dropFirst("preset:".count))) }
        guard let assets, let id = assets.clothID(key), let record = assets.record(id) else { return nil }
        if let cached = cache[id], cached.hash == record.sourceHash { return cached.profile }
        guard let profile = assets.cloth(of: id) else { return nil }
        cache[id] = (record.sourceHash, profile)
        return profile
    }

    @MainActor private static var cache: [AssetID: (hash: String, profile: ClothProfile)] = [:]

    /// The sub-asset ids the importer makes: the generated sheet, its material and (on characters)
    /// nothing more; the preview prefab is the main object.
    public static let meshSubAsset = "mesh/cloth"
    public static let materialSubAsset = "material/cloth"
}
