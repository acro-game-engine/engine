#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Maps at runtime (ACRO_NEEDS 30): `world.maps` holds the zone maps the game knows (`MapZoneInfo`:
// bounds, tile pyramid and the `.mapzone` asset their tiles come from; EngineAssets'
// `useMapZones(from:)` reads them from the project), each player's discovered areas
// (`MapDiscovery`, revealed by the "map" system on the authority, replicated to its owner only
// and saved in the character record's `values["map.discovered"]`) and the markers a minimap or
// world map shows (`world.mapMarkers(for:options:)`: party, quest givers and turn-ins by quest
// state, quest areas, vendors, flight masters, gathering nodes, mobs, `MapIcon`s).

/// A place name drawn on a zone map.
public struct MapLabel: Codable, Equatable, Sendable {
    public var text: String
    /// World x, z.
    public var position: Vec2
    /// Points at the zone view (0: the default).
    public var size: Float

    public init(text: String = "", position: Vec2 = .zero, size: Float = 0) {
        self.text = text
        self.position = position
        self.size = size
    }

    private enum CodingKeys: String, CodingKey { case text, position, size }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(text: try c.decodeIfPresent(String.self, forKey: .text) ?? "", position: try c.decodeIfPresent(Vec2.self, forKey: .position) ?? .zero,
                  size: try c.decodeIfPresent(Float.self, forKey: .size) ?? 0)
    }
}

/// A route drawn on the world map: a flight path (a `.path` placed by an entity tagged `route`,
/// `flightPath` or `taxi`), baked into the zone map.
public struct MapRoute: Codable, Equatable, Sendable {
    public var name: String
    /// "flight" (default) or "road".
    public var kind: String
    /// World x, z along the route.
    public var points: [Vec2]

    public init(name: String = "", kind: String = "flight", points: [Vec2] = []) {
        self.name = name
        self.kind = kind
        self.points = points
    }

    private enum CodingKeys: String, CodingKey { case name, kind, points }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "", kind: try c.decodeIfPresent(String.self, forKey: .kind) ?? "flight",
                  points: try c.decodeIfPresent([Vec2].self, forKey: .points) ?? [])
    }
}

/// What the runtime knows of one zone map (a `.mapzone` without its tile images).
public struct MapZoneInfo: Equatable, Sendable {
    /// The zone's name (fog of war and the world map's zone list key on it).
    public var name: String
    /// Zones of one continent are drawn together on the continent view.
    public var continent: String
    public var bounds: MapBounds
    public var tileSize: Int
    public var zooms: Int
    /// "stylized" or "realistic".
    public var style: String
    /// Cells per side of the fog-of-war grid.
    public var discoveryCells: Int
    /// "asset:<id>" of the `.mapzone`: tile (z, x, y) is the texture `asset:<id>#tile_z_x_y` (empty: no tiles).
    public var asset: String
    /// Which tiles exist ("z/x/y").
    public var tiles: Set<String>
    public var labels: [MapLabel]
    public var routes: [MapRoute]

    public init(name: String, continent: String = "", bounds: MapBounds, tileSize: Int = 256, zooms: Int = 3, style: String = "stylized",
                discoveryCells: Int = 32, asset: String = "", tiles: Set<String> = [], labels: [MapLabel] = [], routes: [MapRoute] = []) {
        self.name = name
        self.continent = continent
        self.bounds = bounds
        self.tileSize = tileSize
        self.zooms = zooms
        self.style = style
        self.discoveryCells = discoveryCells
        self.asset = asset
        self.tiles = tiles
        self.labels = labels
        self.routes = routes
    }

    public var transform: MapTransform { MapTransform(bounds: bounds, tileSize: tileSize, zooms: zooms) }

    /// The texture reference of a tile ("asset:<id>#tile_z_x_y"), nil when the zone has no such tile.
    public func texture(_ key: MapTileKey) -> String? {
        guard !asset.isEmpty, tiles.contains(key.description) else { return nil }
        return asset + "#" + key.subAsset
    }
}

/// Puts an entity on the minimap and world map (or changes how it shows). Entities without one
/// still show by what they are: units with `Vendor` as vendors, `Tag` "flightMaster" / "taxi" as
/// flight masters, "gather" / "herb" / "ore" / "node" as gathering nodes, quest NPCs by the
/// player's quest states, mobs (`MobBehavior`) when the map asks for them.
public struct MapIcon: Component, Equatable, Sendable {
    public static let componentName = "MapIcon"
    public static var fieldHints: [String: FieldHints] {
        ["kind": FieldHints(tooltip: "auto (by components and tags), poi, vendor, flightMaster, innkeeper, trainer, gathering, mob, questGiver, label (a place name on the world map), hidden (never shown)"),
         "label": FieldHints(tooltip: "The hover text (default: its Name)"),
         "color": FieldHints(tooltip: "#RRGGBB (default: the kind's color)"),
         "minimap": FieldHints(tooltip: "Shown on the minimap"),
         "worldMap": FieldHints(tooltip: "Shown on the world map"),
         "track": FieldHints(tooltip: "Kept on the minimap's rim when out of range (an arrow toward it)")]
    }

    public var kind: String
    public var label: String
    public var color: String
    public var minimap: Bool
    public var worldMap: Bool
    public var track: Bool

    public init(kind: String = "poi", label: String = "", color: String = "", minimap: Bool = true, worldMap: Bool = true, track: Bool = false) {
        self.kind = kind
        self.label = label
        self.color = color
        self.minimap = minimap
        self.worldMap = worldMap
        self.track = track
    }

    private enum CodingKeys: String, CodingKey { case kind, label, color, minimap, worldMap, track }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = MapIcon()
        self.init(kind: try c.value(.kind, d.kind), label: try c.value(.label, d.label), color: try c.value(.color, d.color),
                  minimap: try c.value(.minimap, d.minimap), worldMap: try c.value(.worldMap, d.worldMap), track: try c.value(.track, d.track))
    }
}

/// A player's discovered areas per zone (fog of war). The "map" system reveals them on the
/// authority; it replicates to its owner only and is saved with the character.
public struct MapDiscovery: Component, ReplicationScoped, Equatable, Sendable {
    public static let componentName = "MapDiscovery"
    public static let replicationAudience = ReplicationAudience.owner
    public static var fieldHints: [String: FieldHints] {
        ["zones": FieldHints(readOnly: true, tooltip: "Zone name → discovered cells"),
         "radius": FieldHints(range: 1...1000, step: 1, tooltip: "Meters around the player revealed as it moves (0: the world's `maps.revealRadius`)")]
    }

    public var zones: [String: MapFog]
    public var radius: Float

    public init(zones: [String: MapFog] = [:], radius: Float = 0) {
        self.zones = zones
        self.radius = radius
    }

    private enum CodingKeys: String, CodingKey { case zones, radius }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(zones: try c.decodeIfPresent([String: MapFog].self, forKey: .zones) ?? [:], radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? 0)
    }

    /// The `CharacterRecord.values` key it is saved under.
    public static let recordKey = "map.discovered"

    /// The character record text: {"zone": "cells:base64", …} as JSON.
    public var recordText: String {
        let texts = zones.filter { !$0.value.isEmpty }.mapValues(\.text)
        // JSONEncoder: WASIFoundation has no JSONSerialization.
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        guard let data = try? encoder.encode(texts) else { return "{}" }
        return String(decoding: data, as: UTF8.self)
    }

    public init?(recordText: String) {
        guard let object = try? JSONDecoder().decode([String: String].self, from: Data(recordText.utf8)) else { return nil }
        var zones: [String: MapFog] = [:]
        for (zone, text) in object { if let fog = MapFog(text: text) { zones[zone] = fog } }
        self.init(zones: zones)
    }
}

/// Counters (`world.maps.stats`).
public struct MapStats: Equatable, Sendable {
    /// Cells newly discovered.
    public var revealed = 0
    /// Characters marked for a save because they discovered something.
    public var saves = 0
}

/// The world's maps: zones, discovery settings (`World.maps`).
@MainActor
public final class MapState {
    /// The zones by name (`register`, or EngineAssets' `useMapZones(from:)` through `loader`).
    public var zones: [MapZoneInfo] {
        if let loader, let loaded = loader() { return loaded + registered.filter { r in !loaded.contains { $0.name == r.name } } }
        return registered
    }
    /// Reads the project's zone maps (EngineAssets sets it); nil: only registered ones.
    public var loader: (() -> [MapZoneInfo]?)?
    var registered: [MapZoneInfo] = []
    /// Meters around a player revealed as it moves.
    public var revealRadius: Float = 40
    /// Whether this world reveals (a server or single player; a client mirror reads the replicated component).
    public var isAuthority = true
    /// Players without a `MapDiscovery` get one when they are in a zone (entities with `Inventory.owner` and `Caster.player`).
    public var addsDiscoveryToPlayers = true
    /// Seconds between discovery passes.
    public var interval: Double = 0.25
    var sinceLast: Double = .infinity
    public internal(set) var stats = MapStats()

    public init() {}

    public func register(_ zone: MapZoneInfo) {
        registered.removeAll { $0.name == zone.name }
        registered.append(zone)
    }

    public func unregisterAll() { registered.removeAll() }

    /// The zone named `name`.
    public func zone(named name: String) -> MapZoneInfo? { zones.first { $0.name == name } }

    /// The zone whose bounds hold the world point (x, z): the smallest one when zones overlap.
    public func zone(at point: Vec2) -> MapZoneInfo? {
        zones.filter { $0.bounds.contains(point) }.min { $0.bounds.area < $1.bounds.area }
    }

    /// The zones of `continent` ("": every zone).
    public func zones(of continent: String) -> [MapZoneInfo] {
        continent.isEmpty ? zones : zones.filter { $0.continent == continent }
    }
}

@MainActor
enum MapAttachment {
    private struct Entry {
        weak var world: World?
        let state: MapState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> MapState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = MapState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's zone maps and discovery settings.
    public var maps: MapState { MapAttachment.state(for: self) }

    /// The world position of `entity` (x, z).
    public func mapPosition(of entity: Entity) -> Vec2 {
        let m = worldMatrix(of: entity)
        return Vec2(m.c3.x, m.c3.z)
    }

    /// The heading (radians clockwise from north) `entity` faces: its `abilities.forward` in the world.
    public func mapHeading(of entity: Entity) -> Float {
        let f = abilityFacing(entity)
        return MapTransform.heading(of: f)
    }

    // MARK: Discovery

    /// Reveals the zone cells around every player with a `MapDiscovery` (and gives players one,
    /// `maps.addsDiscoveryToPlayers`); marks characters that discovered something for the next
    /// save. The "map" gameplay system calls it each frame; it runs every `maps.interval` seconds.
    public func updateMapDiscovery(dt: Double? = nil) {
        let state = maps
        guard state.isAuthority else { return }
        state.sinceLast += dt ?? Double(time.delta)
        guard state.sinceLast >= state.interval else { return }
        state.sinceLast = 0
        let zones = state.zones
        guard !zones.isEmpty else { return }
        if state.addsDiscoveryToPlayers {
            var players: [Entity] = []
            query(Caster.self) { entity, caster in
                if caster.player, !self.has(MapDiscovery.self, for: entity), !(self.get(Inventory.self, for: entity)?.owner ?? "").isEmpty { players.append(entity) }
            }
            for player in players { add(MapDiscovery(), to: player) }
        }
        var found: [(Entity, MapDiscovery)] = []
        query(MapDiscovery.self) { found.append(($0, $1)) }
        for (entity, discovery) in found {
            var next = discovery
            if revealMap(around: entity, in: &next, zones: zones) > 0 {
                add(next, to: entity)
                if characters.tracked[entity] != nil {
                    saveCharacter(entity, now: false, reason: "map")
                    state.stats.saves += 1
                }
            }
        }
    }

    /// Reveals the cells around `entity` in `discovery` for the zones it stands in; returns how many were new.
    @discardableResult
    func revealMap(around entity: Entity, in discovery: inout MapDiscovery, zones: [MapZoneInfo]) -> Int {
        let p = mapPosition(of: entity)
        let radius = discovery.radius > 0 ? discovery.radius : maps.revealRadius
        var added = 0
        for zone in zones where zone.bounds.contains(p) || MapBounds(minX: zone.bounds.minX - radius, minZ: zone.bounds.minZ - radius,
                                                                       maxX: zone.bounds.maxX + radius, maxZ: zone.bounds.maxZ + radius).contains(p) {
            var fog = discovery.zones[zone.name] ?? MapFog(cells: zone.discoveryCells)
            if fog.cells != min(max(zone.discoveryCells, 1), 256) { fog = MapFog(cells: zone.discoveryCells) }
            let n = fog.reveal(around: p, radius: radius, bounds: zone.bounds)
            if n > 0 {
                discovery.zones[zone.name] = fog
                added += n
            }
        }
        maps.stats.revealed += added
        return added
    }

    /// Reveals the cells within `radius` meters of `point` for `player` now (a quest or an item that shows a region).
    @discardableResult
    public func revealMap(for player: Entity, at point: Vec2, radius: Float) -> Int {
        var discovery = get(MapDiscovery.self, for: player) ?? MapDiscovery()
        var added = 0
        for zone in maps.zones where zone.bounds.contains(point) {
            var fog = discovery.zones[zone.name] ?? MapFog(cells: zone.discoveryCells)
            added += fog.reveal(around: point, radius: radius, bounds: zone.bounds)
            discovery.zones[zone.name] = fog
        }
        add(discovery, to: player)
        return added
    }

    /// The part of zone `zone` `player` has discovered (nil: nothing yet).
    public func mapFog(of player: Entity, zone: String) -> MapFog? { get(MapDiscovery.self, for: player)?.zones[zone] }
}
