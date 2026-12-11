#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Imports a `.input` file: the project's keymap (`KeybindMap`), the defaults every player
/// starts from (ACRO_NEEDS 29). It checks that the JSON decodes and warns about duplicate
/// ids, unknown categories and contexts, keyboard bindings in gamepad slots (and the other way
/// round), inputs bound twice in one context and bindings a browser keeps for itself. A keymap
/// has no objects; the game UI layer reads it (`AssetDatabase.inputMap()`).
public struct InputMapImporter: AssetImporter {
    public init() {}

    public var name: String { "input" }
    public var fileExtensions: [String] { ["input"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let map: KeybindMap
        do { map = try KeybindMap(json: context.data()) } catch {
            throw AssetError.unreadable("not an input map: \(UIBuild.describe(error))")
        }
        for issue in map.issues() { context.warn(issue) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// The project's default input map path when there is no other `.input` file.
    public static let defaultInputMapPath = "Input/default.input"

    /// The keymap in the `.input` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func inputMap(of id: AssetID) -> KeybindMap? {
        guard record(id)?.importer == InputMapImporter().name, let data = try? fileData(of: id) else { return nil }
        return try? KeybindMap(json: data)
    }

    /// The project's keymap: the `.input` file at `path` (relative to `Assets/`), else
    /// `Input/default.input`, else the first `.input` file by path. Nil when the project has none.
    public func inputMap(path: String? = nil) -> KeybindMap? {
        inputMapID(path: path).flatMap { inputMap(of: $0) }
    }

    /// The id of the asset `inputMap(path:)` reads.
    public func inputMapID(path: String? = nil) -> AssetID? {
        if let path { return id(forPath: DataTableImporter.relativePath(path)) }
        let importer = InputMapImporter().name
        if let id = id(forPath: Self.defaultInputMapPath), record(id)?.importer == importer { return id }
        return assetsByPath.filter { $0.key.hasSuffix(".input") }.sorted { $0.key < $1.key }.lazy.map(\.value)
            .first { self.record($0)?.importer == importer }
    }

    /// Writes `map` to the `.input` file at `path` (made or replaced) and imports it. Returns the import's warnings.
    @discardableResult
    public func writeInputMap(_ map: KeybindMap, to path: String) throws -> [String] {
        let path = try Self.validated(DataTableImporter.relativePath(path))
        let url = project.url(forAssetPath: path)
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try map.json().write(to: url, options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
