#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// `.world` files (ACRO_NEEDS item 19, Roadmap 10B): a big world cut into square cells that stream
// in and out around the player (EngineScene/Streaming/WorldStreamer.swift). The file is the grid,
// the streaming settings and, per cell, what it holds at each detail level: scene files (one or
// more per level), a terrain tile (part of the main level; large terrain plugs its tiles in here)
// and a proxy for when it is far away. Every key is optional:
//
// ```json
// {
//   "cellSize": 256, "origin": [0, 0], "regionSize": 4,
//   "streaming": {"levels": [{"name": "main", "loadRadius": 640}, {"name": "detail", "loadRadius": 320}],
//                 "proxyRadius": 2048, "hysteresis": 64, "entitiesPerFrame": 256},
//   "folder": "Worlds/Vale Cells",
//   "cells": [
//     {"cell": [0, 0], "levels": {"main": ["Worlds/Vale Cells/0_0.main.scene"]},
//      "terrain": "Terrain/Vale 0_0.terrain",
//      "proxy": {"boxes": [[0, 0, 0, 256, 2, 256, 0.3, 0.45, 0.2]], "scene": "Worlds/Vale Cells/0_0.proxy.scene"}}
//   ]
// }
// ```
//
// A cell's proxy is what shows beyond the main level's radius: a scene of its own (`scene`, e.g.
// impostors or merged HLOD meshes baked for it) or, failing that, colored `boxes` (min, max,
// color) the generator or `world.bakeProxies` summarize the cell's content with. The editor edits
// a region (`regionSize` x `regionSize` cells) at a time and an export cooks one asset pack per
// region, which the web build fetches as the player moves (AssetCooker.swift, `regions`).

/// A colored box standing in for part of a distant cell: `[minX, minY, minZ, maxX, maxY, maxZ, r, g, b]` in files.
public struct WorldProxyBox: Codable, Equatable, Sendable {
    public var min: Vec3
    public var max: Vec3
    /// Linear RGB.
    public var color: Vec3

    public init(min: Vec3, max: Vec3, color: Vec3) {
        self.min = min
        self.max = max
        self.color = color
    }

    public init(from decoder: any Decoder) throws {
        var c = try decoder.unkeyedContainer()
        var v: [Float] = []
        while !c.isAtEnd { v.append(try c.decode(Float.self)) }
        guard v.count >= 6 else { throw DecodingError.dataCorruptedError(in: c, debugDescription: "a proxy box is [minX, minY, minZ, maxX, maxY, maxZ, r, g, b]") }
        min = Vec3(v[0], v[1], v[2])
        max = Vec3(v[3], v[4], v[5])
        color = v.count >= 9 ? Vec3(v[6], v[7], v[8]) : Vec3(0.5, 0.5, 0.5)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.unkeyedContainer()
        // Centimeters are plenty for a distant stand-in; it keeps files short.
        for value in [min.x, min.y, min.z, max.x, max.y, max.z] { try c.encode((value * 100).rounded() / 100) }
        for value in [color.x, color.y, color.z] { try c.encode((value * 1000).rounded() / 1000) }
    }
}

/// What a cell shows when it is far away (beyond the main level, within `proxyRadius`).
public struct WorldCellProxy: Codable, Equatable, Sendable {
    /// A scene file to show instead of the boxes (impostors, merged meshes).
    public var scene: String?
    public var boxes: [WorldProxyBox]

    public init(scene: String? = nil, boxes: [WorldProxyBox] = []) {
        self.scene = scene
        self.boxes = boxes
    }

    private enum CodingKeys: String, CodingKey { case scene, boxes }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        scene = try c.decodeIfPresent(String.self, forKey: .scene)
        boxes = try c.decodeIfPresent([WorldProxyBox].self, forKey: .boxes) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encodeIfPresent(scene, forKey: .scene)
        if !boxes.isEmpty { try c.encode(boxes, forKey: .boxes) }
    }

    public var isEmpty: Bool { scene == nil && boxes.isEmpty }
}

/// One cell of a `.world`: what it holds at each detail level.
public struct WorldCellEntry: Codable, Equatable, Sendable {
    public var cell: WorldCell
    /// Scene files (paths under `Assets/`) by detail level name.
    public var levels: [String: [String]]
    /// A terrain tile (a `.terrain` path) loaded with the main level.
    public var terrain: String?
    public var proxy: WorldCellProxy?

    public init(cell: WorldCell, levels: [String: [String]] = [:], terrain: String? = nil, proxy: WorldCellProxy? = nil) {
        self.cell = cell
        self.levels = levels
        self.terrain = terrain
        self.proxy = proxy
    }

    private enum CodingKeys: String, CodingKey { case cell, levels, terrain, proxy }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        cell = try c.decodeIfPresent(WorldCell.self, forKey: .cell) ?? WorldCell(0, 0)
        levels = try c.decodeIfPresent([String: [String]].self, forKey: .levels) ?? [:]
        terrain = try c.decodeIfPresent(String.self, forKey: .terrain)
        proxy = try c.decodeIfPresent(WorldCellProxy.self, forKey: .proxy)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(cell, forKey: .cell)
        if !levels.isEmpty { try c.encode(levels, forKey: .levels) }
        try c.encodeIfPresent(terrain, forKey: .terrain)
        if let proxy, !proxy.isEmpty { try c.encode(proxy, forKey: .proxy) }
    }

    /// Every file the cell names (scenes, terrain, proxy scene).
    public var files: [String] {
        levels.keys.sorted().flatMap { levels[$0]! } + [terrain, proxy?.scene].compactMap { $0 }
    }

    /// Whether it holds nothing at all.
    public var isEmpty: Bool { levels.values.allSatisfy(\.isEmpty) && terrain == nil && (proxy?.isEmpty ?? true) }
}

/// A `.world` file. See the notes at the top of this file.
public struct WorldAsset: Codable, Equatable, Sendable {
    public var layout: WorldGridLayout
    public var streaming: WorldStreamingSettings
    /// Where the editor writes new cell scenes (a folder under `Assets/`); nil: "<world name> Cells" next to the file.
    public var folder: String?
    /// The cells that hold something, in any order.
    public var cells: [WorldCellEntry]
    /// The cells the world spans (inclusive); nil: the cells listed. Streaming never asks beyond them.
    public var bounds: WorldBounds?
    /// How `world.generate` made it (informational).
    public var generator: WorldGeneratorSettings?

    public init(layout: WorldGridLayout = WorldGridLayout(), streaming: WorldStreamingSettings = WorldStreamingSettings(), folder: String? = nil,
                cells: [WorldCellEntry] = [], bounds: WorldBounds? = nil, generator: WorldGeneratorSettings? = nil) {
        self.layout = layout
        self.streaming = streaming
        self.folder = folder
        self.cells = cells
        self.bounds = bounds
        self.generator = generator
    }

    private enum CodingKeys: String, CodingKey { case cellSize, origin, regionSize, streaming, folder, cells, bounds, generator }

    public init(from decoder: any Decoder) throws {
        layout = try WorldGridLayout(from: decoder)
        let c = try decoder.container(keyedBy: CodingKeys.self)
        streaming = try c.decodeIfPresent(WorldStreamingSettings.self, forKey: .streaming) ?? WorldStreamingSettings()
        folder = try c.decodeIfPresent(String.self, forKey: .folder)
        cells = try c.decodeIfPresent([WorldCellEntry].self, forKey: .cells) ?? []
        bounds = try c.decodeIfPresent(WorldBounds.self, forKey: .bounds)
        generator = try c.decodeIfPresent(WorldGeneratorSettings.self, forKey: .generator)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(layout.cellSize, forKey: .cellSize)
        try c.encode(layout.origin, forKey: .origin)
        try c.encode(layout.regionSize, forKey: .regionSize)
        try c.encode(streaming, forKey: .streaming)
        try c.encodeIfPresent(folder, forKey: .folder)
        try c.encode(cells.sorted { $0.cell < $1.cell }, forKey: .cells)
        try c.encodeIfPresent(bounds, forKey: .bounds)
        try c.encodeIfPresent(generator, forKey: .generator)
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }
    public static func decode(_ data: Data) throws -> WorldAsset { try AssetJSON.decoder().decode(WorldAsset.self, from: data) }

    /// The entry of `cell`, if it holds something.
    public func entry(_ cell: WorldCell) -> WorldCellEntry? { cells.first { $0.cell == cell } }

    /// Entries by cell (the last wins when a cell is listed twice).
    public var entriesByCell: [WorldCell: WorldCellEntry] { Dictionary(cells.map { ($0.cell, $0) }, uniquingKeysWith: { _, last in last }) }

    /// `bounds`, else the cells listed (nil when there are none).
    public var effectiveBounds: WorldBounds? {
        if let bounds { return bounds }
        guard let first = cells.first?.cell else { return nil }
        var low = first, high = first
        for entry in cells {
            low = WorldCell(min(low.x, entry.cell.x), min(low.z, entry.cell.z))
            high = WorldCell(max(high.x, entry.cell.x), max(high.z, entry.cell.z))
        }
        return WorldBounds(min: low, max: high)
    }

    /// The regions that hold cells, sorted.
    public var regions: [WorldCell] { Set(cells.map { layout.region(of: $0.cell) }).sorted() }

    /// The folder new cell scenes go in, for the world at `path` (under `Assets/`).
    public func cellFolder(worldPath path: String) -> String {
        if let folder, !folder.isEmpty { return folder }
        let name = path.pathLastComponent.replacingOccurrences(of: ".world", with: "")
        let parent = path.contains("/") ? String(path[..<path.lastIndex(of: "/")!]) + "/" : ""
        return parent + name + " Cells"
    }

    /// The path a cell's scene at `level` gets by default.
    public func defaultScenePath(_ cell: WorldCell, level: String, worldPath: String) -> String {
        "\(cellFolder(worldPath: worldPath))/\(cell.fileName).\(level).scene"
    }

    /// Problems worth a warning. `exists` says whether a path under `Assets/` is a file of the project (nil: not checked).
    public func validationWarnings(exists: ((String) -> Bool)? = nil) -> [String] {
        var warnings = streaming.validationWarnings().map { "streaming: \($0)" }
        if layout.cellSize < 8 { warnings.append("cellSize \(layout.cellSize) m is very small (default 256)") }
        if layout.regionSize < 1 { warnings.append("regionSize must be at least 1") }
        var seen = Set<WorldCell>()
        let levelNames = Set(streaming.levels.map(\.name))
        for entry in cells {
            if !seen.insert(entry.cell).inserted { warnings.append("cell \(entry.cell) is listed twice (the last one is used)") }
            if let bounds, !bounds.contains(entry.cell) { warnings.append("cell \(entry.cell) is outside bounds \(bounds.min)...\(bounds.max): it never streams") }
            for name in entry.levels.keys.sorted() where !levelNames.contains(name) {
                warnings.append("cell \(entry.cell): level '\(name)' isn't one of the streaming levels (\(streaming.levels.map(\.name).joined(separator: ", ")))")
            }
            if let exists {
                for file in entry.files where !exists(Self.normalized(file)) {
                    warnings.append("cell \(entry.cell): no file \(file) in the project")
                }
            }
        }
        return warnings
    }

    /// A path as the database lists it (without a leading "Assets/").
    public static func normalized(_ path: String) -> String {
        let trimmed = path.trimmingCharacters(in: .whitespaces)
        return trimmed.hasPrefix("Assets/") ? String(trimmed.dropFirst("Assets/".count)) : trimmed
    }
}

/// An inclusive rectangle of cells.
public struct WorldBounds: Codable, Equatable, Sendable {
    public var min: WorldCell
    public var max: WorldCell

    public init(min: WorldCell, max: WorldCell) {
        self.min = min
        self.max = max
    }

    public func contains(_ cell: WorldCell) -> Bool { cell.x >= min.x && cell.z >= min.z && cell.x <= max.x && cell.z <= max.z }

    /// Cells across and deep.
    public var size: (x: Int, z: Int) { (max.x - min.x + 1, max.z - min.z + 1) }

    /// Every cell, row by row.
    public var cells: [WorldCell] {
        guard max.x >= min.x, max.z >= min.z else { return [] }
        return (min.z...max.z).flatMap { z in (min.x...max.x).map { WorldCell($0, z) } }
    }
}

/// The `.world` importer: checks the file (problems are warnings: unknown levels, missing cell
/// files, cells outside the bounds, odd streaming settings). Imports nothing; games read the file
/// as written (`AssetDatabase.worldAsset(of:)`; cooked packs ship it as is).
public struct WorldImporter: AssetImporter {
    public init() {}

    public var name: String { "world" }
    public var fileExtensions: [String] { ["world"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let world: WorldAsset
        do { world = try WorldAsset.decode(context.data()) } catch {
            throw AssetError.unreadable("not a world: \(error)")
        }
        let paths = context.assetsByPath
        for warning in world.validationWarnings(exists: paths.isEmpty ? nil : { paths[$0] != nil }) { context.warn(warning) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isWorldFile(_ id: AssetID) -> Bool { record(id)?.importer == WorldImporter().name }

    /// The contents of the `.world` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func worldAsset(of id: AssetID) -> WorldAsset? {
        guard isWorldFile(id), let data = try? fileData(of: id) else { return nil }
        return try? WorldAsset.decode(data)
    }

    /// The `.world` at `key`: a path under `Assets/` (with or without the prefix) or "asset:<id>".
    public func worldAsset(_ key: String) -> (id: AssetID, world: WorldAsset)? {
        let id = AssetReference(key)?.asset ?? id(forPath: WorldAsset.normalized(key))
        guard let id, let world = worldAsset(of: id) else { return nil }
        return (id, world)
    }

    /// Writes `world` to a new `.world` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createWorld(_ world: WorldAsset, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try world.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.world` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeWorld(_ world: WorldAsset, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try world.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
