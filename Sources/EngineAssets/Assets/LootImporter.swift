#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

/// Imports a `.loot` table (EngineScene/Gameplay/Loot): checks that it decodes and warns about
/// problems (impossible chances and counts, entries giving two things, formulas that don't parse,
/// referenced tables that aren't in the project or are the file itself, items missing from its
/// `itemTable`). No objects: the "loot" system reads the file again when it is reimported.
public struct LootImporter: AssetImporter {
    public init() {}

    public var name: String { "loot" }
    public var fileExtensions: [String] { ["loot"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let table: LootTable
        do { table = try LootTable.decode(context.data()) } catch {
            throw AssetError.unreadable("not a loot table: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in table.problems(exists: { DataTableImporter.exists($0, in: paths) }, path: context.assetPath) { context.warn(problem) }
        return ImportedAsset()
    }
}

/// Imports a `.vendor` file: a vendor's offers, buyback, repairs and sell rate.
public struct VendorImporter: AssetImporter {
    public init() {}

    public var name: String { "vendor" }
    public var fileExtensions: [String] { ["vendor"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let vendor: VendorDefinition
        do { vendor = try VendorDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not a vendor: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in vendor.problems(exists: { DataTableImporter.exists($0, in: paths) }) { context.warn(problem) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isLootTable(_ id: AssetID) -> Bool { record(id)?.importer == LootImporter().name }
    public func isVendorFile(_ id: AssetID) -> Bool { record(id)?.importer == VendorImporter().name }

    /// The contents of the `.loot` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func lootTableContents(of id: AssetID) -> LootTable? {
        guard isLootTable(id), let data = try? fileData(of: id) else { return nil }
        return try? LootTable.decode(data)
    }

    public func vendorContents(of id: AssetID) -> VendorDefinition? {
        guard isVendorFile(id), let data = try? fileData(of: id) else { return nil }
        return try? VendorDefinition.decode(data)
    }

    /// The loot table at `path` (relative to `Assets/`, a leading `Assets/` is allowed) or "asset:<id>".
    public func lootTable(path: String) -> LootTable? { assetID(forTableValue: path).flatMap { lootTableContents(of: $0) } }
    public func vendorDefinition(path: String) -> VendorDefinition? { assetID(forTableValue: path).flatMap { vendorContents(of: $0) } }

    /// Writes `table` to a new `.loot` file at `path` and imports it.
    @discardableResult
    public func createLootTable(_ table: LootTable, at path: String) throws -> AssetID { try createGameplayJSONAsset(table.fileData(), at: path) }

    /// Writes `vendor` to a new `.vendor` file at `path` and imports it.
    @discardableResult
    public func createVendor(_ vendor: VendorDefinition, at path: String) throws -> AssetID { try createGameplayJSONAsset(vendor.fileData(), at: path) }

    private func createGameplayJSONAsset(_ data: Data, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Problems with `table` as the project sees it: referenced tables, and its items checked
    /// against its `itemTable` when it names one.
    public func lootTableProblems(_ table: LootTable, path: String = "") -> [String] {
        let catalog = table.itemTable.isEmpty ? nil : itemCatalog(path: table.itemTable)
        return table.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil }, path: path,
                              items: catalog.map { c in { c[$0] != nil } })
    }

    public func vendorProblems(_ vendor: VendorDefinition) -> [String] {
        let catalog = vendor.itemTable.isEmpty ? nil : itemCatalog(path: vendor.itemTable)
        return vendor.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil }, items: catalog.map { c in { c[$0] != nil } })
    }
}

extension World {
    /// Points the world's loot and vendors at a project: `.loot` tables and `.vendor` files by
    /// path (or "asset:<id>"), read again when they are reimported. `addGameplay` calls it.
    public func useLootTables(from assets: @escaping () -> AssetDatabase?) {
        final class Cache {
            var tables: [String: (revision: Int, value: LootTable?)] = [:]
            var vendors: [String: (revision: Int, value: VendorDefinition?)] = [:]
        }
        let cache = Cache()
        loot.tableLoader = { key in
            guard let database = assets(), let id = database.assetID(forTableValue: key) else { return nil }
            let revision = database.revision(of: id)
            if let hit = cache.tables[key], hit.revision == revision { return hit.value }
            let value = database.lootTableContents(of: id)
            cache.tables[key] = (revision, value)
            return value
        }
        vendors.definitionLoader = { key in
            guard let database = assets(), let id = database.assetID(forTableValue: key) else { return nil }
            let revision = database.revision(of: id)
            if let hit = cache.vendors[key], hit.revision == revision { return hit.value }
            let value = database.vendorContents(of: id)
            cache.vendors[key] = (revision, value)
            return value
        }
    }
}
