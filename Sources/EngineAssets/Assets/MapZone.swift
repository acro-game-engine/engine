#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Zone maps (`.mapzone`, ACRO_NEEDS 30): a zone's map baked in the editor (`map.bake`, the
// **Bake Map** buttons) from its terrain and scene: the zone's world bounds, a tile pyramid of
// PNG images (level 0 is the whole zone in one tile, level k has 2^k x 2^k), its style, name and
// continent, place labels and flight routes. The importer turns every tile into a texture
// (`asset:<id>#tile_z_x_y`), so the minimap and world map draw them on the GPU.
// See MapGeometry.swift (EngineScene) for the world ↔ map conventions.

/// A map's look.
public enum MapStyle: String, Codable, CaseIterable, Sendable {
    /// Height tints, hill shading, contour lines, water, roads from paths, buildings from the scene.
    case stylized
    /// A top-down orthographic render of the scene (in the editor; a shaded albedo without a GPU).
    case realistic
}

/// The contents of a `.mapzone` file.
public struct MapZone: Codable, Equatable, Sendable {
    public static let minTileSize = 64
    public static let maxTileSize = 1024
    public static let maxZooms = 6
    /// The largest finest-level image a bake makes (pixels per side).
    public static let maxImageSide = 8192

    /// The zone's name (fog of war and the world map key on it; default: the file name).
    public var name: String
    /// Zones of one continent are drawn together on the world map's continent view.
    public var continent: String
    public var style: MapStyle
    /// The world rectangle the map covers (square, so tiles are square).
    public var bounds: MapBounds
    /// Pixels per tile edge.
    public var tileSize: Int
    /// Levels in the pyramid.
    public var zooms: Int
    /// Cells per side of the fog-of-war grid.
    public var discoveryCells: Int
    /// What it was baked from (a scene or `.terrain` path) and how (for `map.bake` again).
    public var source: String
    /// Below this height (meters) the stylized bake draws water (nil: none).
    public var waterLevel: Float?
    public var labels: [MapLabel]
    public var routes: [MapRoute]
    /// "z/x/y" → PNG, base64.
    public var tiles: [String: String]

    public init(name: String = "", continent: String = "", style: MapStyle = .stylized, bounds: MapBounds = MapBounds(), tileSize: Int = 256,
                zooms: Int = 3, discoveryCells: Int = 32, source: String = "", waterLevel: Float? = nil, labels: [MapLabel] = [],
                routes: [MapRoute] = [], tiles: [String: String] = [:]) {
        self.name = name
        self.continent = continent
        self.style = style
        self.bounds = bounds
        self.tileSize = tileSize
        self.zooms = zooms
        self.discoveryCells = discoveryCells
        self.source = source
        self.waterLevel = waterLevel
        self.labels = labels
        self.routes = routes
        self.tiles = tiles
    }

    private enum CodingKeys: String, CodingKey {
        case name, continent, style, bounds, tileSize, zooms, discoveryCells, source, waterLevel, labels, routes, tiles
    }

    /// Every key is optional.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = MapZone()
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? d.name,
                  continent: try c.decodeIfPresent(String.self, forKey: .continent) ?? d.continent,
                  style: try c.decodeIfPresent(MapStyle.self, forKey: .style) ?? d.style,
                  bounds: try c.decodeIfPresent(MapBounds.self, forKey: .bounds) ?? d.bounds,
                  tileSize: try c.decodeIfPresent(Int.self, forKey: .tileSize) ?? d.tileSize,
                  zooms: try c.decodeIfPresent(Int.self, forKey: .zooms) ?? d.zooms,
                  discoveryCells: try c.decodeIfPresent(Int.self, forKey: .discoveryCells) ?? d.discoveryCells,
                  source: try c.decodeIfPresent(String.self, forKey: .source) ?? d.source,
                  waterLevel: try c.decodeIfPresent(Float.self, forKey: .waterLevel),
                  labels: try c.decodeIfPresent([MapLabel].self, forKey: .labels) ?? [],
                  routes: try c.decodeIfPresent([MapRoute].self, forKey: .routes) ?? [],
                  tiles: try c.decodeIfPresent([String: String].self, forKey: .tiles) ?? [:])
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    public var transform: MapTransform { MapTransform(bounds: bounds, tileSize: tileSize, zooms: zooms) }

    /// The decoded image of a tile (nil: missing or unreadable).
    public func image(_ key: MapTileKey) -> Image? {
        guard let text = tiles[key.description], let data = Data(base64Encoded: text) else { return nil }
        return try? ImageDecoder.decode(data)
    }

    /// Sets a tile's image.
    public mutating func setImage(_ image: Image, for key: MapTileKey) {
        tiles[key.description] = image.pngData().base64EncodedString()
    }

    /// What the runtime knows of it (`asset`: "asset:<id>" of the file, whose tiles are textures).
    public func info(asset: String, fallbackName: String = "") -> MapZoneInfo {
        MapZoneInfo(name: name.isEmpty ? fallbackName : name, continent: continent, bounds: bounds, tileSize: tileSize, zooms: zooms,
                    style: style.rawValue, discoveryCells: discoveryCells, asset: asset, tiles: Set(tiles.keys), labels: labels, routes: routes)
    }

    /// Problems: bad bounds, sizes, missing or unreadable tiles.
    public func problems(checkImages: Bool = true) -> [String] {
        var out: [String] = []
        if !bounds.isValid { out.append("bounds must have a positive width and depth") }
        if abs(bounds.width - bounds.depth) > max(bounds.width, bounds.depth) * 0.001 {
            out.append("bounds aren't square (\(bounds.width) x \(bounds.depth) m): tiles stretch")
        }
        if tileSize < Self.minTileSize || tileSize > Self.maxTileSize || tileSize & (tileSize - 1) != 0 {
            out.append("tileSize \(tileSize) should be a power of two from \(Self.minTileSize) to \(Self.maxTileSize)")
        }
        if zooms < 1 || zooms > Self.maxZooms { out.append("zooms \(zooms) should be 1 to \(Self.maxZooms)") }
        if discoveryCells < 1 || discoveryCells > 256 { out.append("discoveryCells \(discoveryCells) should be 1 to 256") }
        if tiles.isEmpty {
            out.append("no tiles yet: bake it (map.bake, or Bake Map in the inspector); games fall back to a live top-down view")
            return out
        }
        let transform = self.transform
        var missing: [String] = []
        for key in transform.allTiles where tiles[key.description] == nil { missing.append(key.description) }
        if !missing.isEmpty {
            out.append("\(missing.count) tile\(missing.count == 1 ? "" : "s") missing (\(missing.prefix(4).joined(separator: ", "))\(missing.count > 4 ? ", …" : "")): bake it again")
        }
        let extra = tiles.keys.filter { key in MapTileKey(key).map { $0.zoom >= zooms || $0.x >= transform.tilesPerSide($0.zoom) || $0.y >= transform.tilesPerSide($0.zoom) } ?? true }
        if !extra.isEmpty { out.append("\(extra.count) tile key\(extra.count == 1 ? "" : "s") outside the pyramid (\(extra.sorted().prefix(3).joined(separator: ", ")))") }
        if checkImages {
            for (key, text) in tiles.sorted(by: { $0.key < $1.key }) {
                guard let data = Data(base64Encoded: text), let image = try? ImageDecoder.decode(data) else {
                    out.append("tile \(key) isn't a readable PNG")
                    continue
                }
                if image.width != tileSize || image.height != tileSize {
                    out.append("tile \(key) is \(image.width) x \(image.height), not \(tileSize) x \(tileSize)")
                }
            }
        }
        for (i, route) in routes.enumerated() where route.points.count < 2 { out.append("route \(i + 1) (\(route.name)) has fewer than two points") }
        return out
    }

    /// "Elmsbrook Vale: 3 zoom levels of 256 px tiles over 512 x 512 m (stylized)".
    public var summary: String {
        "\(name.isEmpty ? "zone" : name): \(zooms) zoom level\(zooms == 1 ? "" : "s") of \(tileSize) px tiles over \(Int(bounds.width)) x \(Int(bounds.depth)) m "
            + "(\(style.rawValue)\(continent.isEmpty ? "" : ", continent \(continent)")), \(tiles.count) tiles, \(routes.count) routes, \(labels.count) labels"
    }
}

/// Imports `.mapzone` files: every tile becomes a texture `tile_z_x_y`; problems are warnings.
public struct MapZoneImporter: AssetImporter {
    public init() {}

    public var name: String { "mapzone" }
    public var fileExtensions: [String] { ["mapzone"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let zone: MapZone
        do { zone = try AssetJSON.decoder().decode(MapZone.self, from: context.data()) } catch {
            throw AssetError.unreadable("not a zone map: \(error)")
        }
        for problem in zone.problems(checkImages: false) { context.warn(problem) }
        var asset = ImportedAsset()
        for (key, text) in zone.tiles.sorted(by: { $0.key < $1.key }) {
            guard let tile = MapTileKey(key) else { continue }
            guard let data = Data(base64Encoded: text), let image = try? ImageDecoder.decode(data) else {
                context.warn("tile \(key) isn't a readable PNG")
                continue
            }
            if image.width != zone.tileSize || image.height != zone.tileSize {
                context.warn("tile \(key) is \(image.width) x \(image.height), not \(zone.tileSize) x \(zone.tileSize)")
            }
            asset.add(tile.subAsset, name: tile.subAsset, .texture(TextureAsset(image: image, isSRGB: true, generatesMipmaps: true)))
        }
        return asset
    }
}

extension AssetDatabase {
    public func isMapZoneFile(_ id: AssetID) -> Bool { record(id)?.importer == MapZoneImporter().name }

    /// The contents of the `.mapzone` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func mapZone(of id: AssetID) -> MapZone? {
        guard isMapZoneFile(id), let data = try? fileData(of: id) else { return nil }
        return try? AssetJSON.decoder().decode(MapZone.self, from: data)
    }

    /// Writes `zone` to a new `.mapzone` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createMapZone(_ zone: MapZone, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try zone.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.mapzone` asset `id` and reimports it. Returns the import's warnings and errors.
    @discardableResult
    public func writeMapZone(_ zone: MapZone, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try zone.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }

    /// Every `.mapzone` in the project as runtime zone info (name: the file's `name`, else its file name).
    public func mapZoneInfos() -> [MapZoneInfo] {
        allRecords.filter { $0.importer == MapZoneImporter().name }.compactMap { record in
            guard let zone = mapZone(of: record.id) else { return nil }
            let stem = record.path.split(separator: "/").last.map { String($0.split(separator: ".").first ?? "") } ?? record.path
            return zone.info(asset: AssetReference(record.id).description, fallbackName: stem)
        }
    }
}

/// The project's zone maps, reread when a `.mapzone` changes.
@MainActor
final class MapZoneIndex {
    var signature: [AssetID: Int] = [:]
    var infos: [MapZoneInfo] = []
    weak var database: AssetDatabase?
    var databaseRevision = -1

    func refresh(_ database: AssetDatabase) -> [MapZoneInfo] {
        // Nothing was imported since the last look.
        if database === self.database, database.revision == databaseRevision { return infos }
        self.database = database
        databaseRevision = database.revision
        var now: [AssetID: Int] = [:]
        for record in database.allRecords where record.importer == MapZoneImporter().name { now[record.id] = database.revision(of: record.id) }
        if now != signature {
            signature = now
            infos = database.mapZoneInfos()
        }
        return infos
    }
}

extension World {
    /// Reads zone maps from the project's `.mapzone` files (`world.maps.zones`), following edits.
    public func useMapZones(from assets: @escaping () -> AssetDatabase?) {
        let index = MapZoneIndex()
        maps.loader = { assets().map { index.refresh($0) } }
    }
}
