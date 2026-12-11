#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineRendering
import EngineScene
import EngineGameplay
import EngineUI
import EngineViewport
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineNet

// The gameplay HUD's maps (ACRO_NEEDS 30): the `minimap` and `worldMap` values for the map
// widgets (HUDMap.swift), pings, and the live top-down view the minimap falls back to where no
// zone map is baked.
//
// minimap: {zoneName, player: {x, z, heading}, zone: {name, asset, bounds, tileSize, zooms} |
//           live: {texture, bounds}, markers: [{kind, x, z, label, state, color, tracked, radius, entity}]}
// worldMap: {title, zone, continent, current, player, markers,
//            zones: [{name, asset, bounds, tileSize, zooms, discovered: "cells:base64", labels: [{text, x, z, size}],
//                     routes: [{name, kind, points: [x, z, x, z, …]}]}]}

/// The minimap and world map side of `GameplayHUD` (`hud.map`).
@MainActor
public final class GameplayHUDMap {
    /// Meters around the player the minimap's markers come from (tracked ones and quest areas always come).
    public var minimapRange: Float = 250
    /// Seconds a ping shows.
    public var pingDuration: Double = 4
    /// What a ping does besides showing on this player's maps (a game sends it to the party).
    public var onPing: ((Vec2) -> Void)?
    /// The live view's texture size (pixels) and the meters it covers around the player.
    public var liveSize = 512
    public var liveMeters: Float = 240
    /// Seconds between live view refreshes (also when the player moved a fifth of its size).
    public var liveInterval: Double = 1
    /// Switches the world map's view: "zone" or "continent" (written as the value's `view`; "" leaves it to the player).
    public var worldMapView = ""
    /// Whether the live view renders where no zone map is baked (on by default).
    public var liveFallback = true
    /// The last frame's work: markers written and seconds spent.
    public private(set) var stats = (markers: 0, seconds: 0.0, liveRenders: 0)

    public private(set) var pings: [(position: Vec2, until: Double)] = []
    private var clock: Double = 0
    private weak var world: World?
    private var liveTarget: RenderTarget?
    private var liveRequest: (center: Vec2, size: Float)?
    private var liveShown: (bounds: MapBounds, at: Double)?
    /// The registered texture key of the live view ("texture:map.live" for layouts).
    public static let liveTextureKey = "map.live"

    public init() {}

    /// Adds a ping at world (x, z) (`onPing` hears it too).
    public func ping(_ position: Vec2) {
        pings.append((position, clock + pingDuration))
        onPing?(position)
    }

    // MARK: Values

    func write(into out: inout [String: JSONValue], hud: GameplayHUD, player: Entity?, minimap: Bool, worldMap: Bool, time: Double) {
        let started = Date()
        clock = time
        world = hud.world
        pings.removeAll { $0.until < clock }
        let world = hud.world
        guard let player, world.isAlive(player) else {
            if minimap { out["minimap"] = .object([:]) }
            if worldMap { out["worldMap"] = .object([:]) }
            return
        }
        let position = world.mapPosition(of: player)
        let heading = world.mapHeading(of: player)
        let playerValue = JSONValue.object(["x": .double(Double(position.x)), "z": .double(Double(position.y)), "heading": .double(Double(heading))])
        let zone = world.maps.zone(at: position)
        var markerCount = 0
        if minimap {
            var kinds = Set<String>()
            for view in hud.targets { for w in view.build.widgets where w.type == .minimap { kinds.formUnion(MapMarkerKind.parse(w.filter)) } }
            if kinds.isEmpty { kinds = MapMarkerKind.defaults }
            let markers = world.mapMarkers(for: player, options: MapMarkerOptions(kinds: kinds, range: minimapRange))
            var fields: [String: JSONValue] = ["player": playerValue, "zoneName": .string(zone?.name ?? ""),
                                               "markers": .array(markers.map(Self.json) + pingValues)]
            if let zone, !zone.tiles.isEmpty {
                fields["zone"] = Self.zoneValue(zone, fog: nil, full: false)
                liveRequest = nil
            } else if liveFallback {
                liveRequest = (position, liveMeters)
                if let shown = liveShown { fields["live"] = .object(["texture": .string(UIBuildView.registeredTexturePrefix + Self.liveTextureKey),
                                                                     "bounds": .array(shown.bounds.array.map { .double(Double($0)) })]) }
            }
            markerCount += markers.count
            out["minimap"] = .object(fields)
        } else {
            liveRequest = nil
        }
        if worldMap {
            let continent = zone?.continent ?? ""
            let zones = zone == nil ? world.maps.zones : world.maps.zones(of: continent)
            let discovery = world.get(MapDiscovery.self, for: player)
            var kinds = MapMarkerKind.defaults
            for view in hud.targets { for w in view.build.widgets where w.type == .worldMap && !w.filter.isEmpty { kinds = MapMarkerKind.parse(w.filter) } }
            let markers = world.mapMarkers(for: player, options: MapMarkerOptions(kinds: kinds, range: nil, worldMap: true))
            markerCount += markers.count
            let title = zone.map { $0.continent.isEmpty ? $0.name : "\($0.name) · \($0.continent)" } ?? "World Map"
            out["worldMap"] = .object([
                "title": .string(title), "zone": .string(zone?.name ?? ""), "continent": .string(continent),
                "current": .int(Int64(zones.firstIndex { $0.name == zone?.name } ?? 0)), "player": playerValue,
                "zones": .array(zones.map { Self.zoneValue($0, fog: discovery?.zones[$0.name] ?? (discovery == nil ? nil : MapFog(cells: $0.discoveryCells)), full: true) }),
                "markers": .array(markers.map(Self.json) + pingValues), "view": .string(worldMapView),
            ])
        }
        stats.markers = markerCount
        stats.seconds = Date().timeIntervalSince(started)
    }

    private var pingValues: [JSONValue] {
        pings.map { .object(["kind": .string(MapMarkerKind.ping), "x": .double(Double($0.position.x)), "z": .double(Double($0.position.y)),
                             "label": .string("Ping")]) }
    }

    static func json(_ m: MapMarker) -> JSONValue {
        var fields: [String: JSONValue] = ["kind": .string(m.kind), "x": .double(Double(m.position.x)), "z": .double(Double(m.position.z)),
                                           "label": .string(m.label)]
        if !m.state.isEmpty { fields["state"] = .string(m.state) }
        if !m.color.isEmpty { fields["color"] = .string(m.color) }
        if m.tracked { fields["tracked"] = .bool(true) }
        if m.radius > 0 { fields["radius"] = .double(Double(m.radius)) }
        if !m.quest.isEmpty { fields["quest"] = .string(m.quest) }
        if let e = m.entity { fields["entity"] = .entity(e) }
        return .object(fields)
    }

    static func zoneValue(_ zone: MapZoneInfo, fog: MapFog?, full: Bool) -> JSONValue {
        var fields: [String: JSONValue] = [
            "name": .string(zone.name), "asset": .string(zone.tiles.isEmpty ? "" : zone.asset),
            "bounds": .array(zone.bounds.array.map { .double(Double($0)) }), "tileSize": .int(Int64(zone.tileSize)), "zooms": .int(Int64(zone.zooms)),
        ]
        if full {
            if let fog { fields["discovered"] = .string(fog.text) }
            fields["labels"] = .array(zone.labels.map { .object(["text": .string($0.text), "x": .double(Double($0.position.x)),
                                                                 "z": .double(Double($0.position.y)), "size": .double(Double($0.size))]) })
            fields["routes"] = .array(zone.routes.map { route in
                .object(["name": .string(route.name), "kind": .string(route.kind),
                         "points": .array(route.points.flatMap { [JSONValue.double(Double($0.x)), .double(Double($0.y))] })])
            })
        }
        return .object(fields)
    }

    // MARK: Events

    /// A map widget's event: a ping (click on the map) or a marker clicked (targets it when it is a unit).
    func handle(action: String, value: JSONValue, hud: GameplayHUD, player: Entity) -> Bool {
        if action == "ping", let x = value.number("x"), let z = value.number("z") {
            ping(Vec2(Float(x), Float(z)))
            return true
        }
        if action == UIBuildHUD.use, case .entity(let unit)? = value["entity"], hud.world.isAlive(unit), hud.world.has(Health.self, for: unit) {
            if let targets = hud.client?.targets { _ = targets.setTarget(unit, focus: false) } else { hud.world.setTarget(unit, for: player) }
        }
        return true
    }

    // MARK: Live view

    /// Renders the top-down view around the player when the minimap wants one (no zone map baked
    /// there): every `liveInterval` seconds or when the player left the middle fifth of the view.
    /// Hosts call it through `GameUILayer.renderMapView(renderer:frame:)` before their scene render.
    public func renderLiveView(renderer: SceneRenderer, frame: Frame) {
        guard let request = liveRequest, let world else { return }
        if let shown = liveShown {
            let d = request.center - shown.bounds.center
            let moved = (d * d).sum().squareRoot() > shown.bounds.width * 0.2
            if !moved, clock - shown.at < liveInterval { return }
        }
        if liveTarget == nil { liveTarget = try? RenderTarget(device: renderer.device, width: liveSize, height: liveSize, label: "minimap live view") }
        guard let target = liveTarget else { return }
        let bounds = MapBounds(center: request.center, size: request.size)
        let view = Self.topDownView(bounds: bounds, height: 400, depth: 1000)
        renderer.beginViews(world: world, frame: frame, shadowFocus: view)
        renderer.renderView(view, into: target, frame: frame)
        renderer.registerTexture(target.texture, key: Self.liveTextureKey)
        liveShown = (bounds, clock)
        stats.liveRenders += 1
    }

    /// A top-down orthographic view of `bounds` (north up on the image), from `height` meters up.
    public static func topDownView(bounds: MapBounds, height: Float, depth: Float, clearColor: Vec4 = Vec4(0.08, 0.1, 0.12, 1)) -> SceneView {
        let c = bounds.center
        let eye = Vec3(c.x, height, c.y)
        let view = Mat4.lookAt(eye: eye, target: Vec3(c.x, height - 1, c.y), up: Vec3(0, 0, -1))
        let hw = bounds.width / 2, hd = bounds.depth / 2
        let projection = Mat4.orthographic(left: -hw, right: hw, bottom: -hd, top: hd, near: 0.1, far: depth)
        return SceneView(view: view, projection: projection, reversedZ: false, clearColor: clearColor)
    }
}
