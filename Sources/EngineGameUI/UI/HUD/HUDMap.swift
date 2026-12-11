#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene
import EngineGameplay
import EngineText
import EngineUI
import EngineViewport
import EngineBackends
import EnginePhysics
import EngineAudio
import EngineRendering
import EngineNet

// The map widgets of the MMO HUD kit (ACRO_NEEDS 30): `minimap` and `worldMap`. Both draw the
// zone maps' baked tiles as textured quads on the GPU (the tiles are textures of the `.mapzone`
// asset, `asset:<id>#tile_z_x_y`; a tile still loading is drawn from a coarser level), a live
// top-down view when no zone is baked (`GameplayHUD` renders it), and the markers the gameplay
// HUD writes (`minimap` / `worldMap` values, see GameplayHUD+Map.swift). Nothing is composited on
// the CPU: a frame is a few dozen quads.

/// A zone as the map widgets read it from their value.
struct HUDMapZone {
    var name = ""
    var asset = ""
    var bounds = MapBounds()
    var tileSize = 256
    var zooms = 1
    var fog: MapFog?
    var labels: [(text: String, position: Vec2, size: Float)] = []
    var routes: [(name: String, kind: String, points: [Vec2])] = []

    init?(_ value: JSONValue?) {
        guard let value, value.objectFields != nil, let bounds = value["bounds"]?.arrayItems?.compactMap({ UIBuild.number($0).map(Float.init) }),
              let b = MapBounds(array: bounds), b.isValid else { return nil }
        name = value.text("name")
        asset = value.text("asset")
        self.bounds = b
        tileSize = Int(value.number("tileSize") ?? 256)
        zooms = max(Int(value.number("zooms") ?? 1), 1)
        let discovered = value.text("discovered")
        if !discovered.isEmpty { fog = MapFog(text: discovered) }
        labels = (value["labels"]?.arrayItems ?? []).map { ($0.text("text"), Vec2($0.float("x"), $0.float("z")), $0.float("size")) }
        routes = (value["routes"]?.arrayItems ?? []).map { route in
            let flat = (route["points"]?.arrayItems ?? []).compactMap { UIBuild.number($0).map(Float.init) }
            let points = stride(from: 0, to: flat.count - 1, by: 2).map { Vec2(flat[$0], flat[$0 + 1]) }
            return (route.text("name"), route.text("kind"), points)
        }
    }

    var transform: MapTransform { MapTransform(bounds: bounds, tileSize: tileSize, zooms: zooms) }

    /// The texture of `key`, else of the nearest coarser tile that is loaded (with the part of it `key` covers).
    func texture(_ key: MapTileKey, images: ((String) -> GPUTexture?)?) -> (GPUTexture, UIRect)? {
        guard !asset.isEmpty, let images else { return nil }
        var k = key, uv = UIRect.unit
        while true {
            if let texture = images(asset + "#" + k.subAsset) { return (texture, uv) }
            guard k.zoom > 0 else { return nil }
            uv = UIRect(x: (Float(k.x % 2) + uv.x) / 2, y: (Float(k.y % 2) + uv.y) / 2, width: uv.width / 2, height: uv.height / 2)
            k = MapTileKey(zoom: k.zoom - 1, x: k.x / 2, y: k.y / 2)
        }
    }
}

/// A marker as the map widgets read it.
struct HUDMapMarker {
    var kind: String
    var position: Vec2
    var label: String
    var state: String
    var color: String
    var tracked: Bool
    var radius: Float
    var data: JSONValue

    init(_ value: JSONValue) {
        kind = value.text("kind")
        position = Vec2(value.float("x"), value.float("z"))
        label = value.text("label")
        state = value.text("state")
        color = value.text("color")
        tracked = value.flag("tracked")
        radius = value.float("radius")
        data = value
    }

    var tooltip: JSONValue {
        let lines = label.split(separator: "\n").map(String.init)
        guard let first = lines.first else { return .array([]) }
        var out: [JSONValue] = [HUDTooltipLine(first, color: HUDMapDraw.titleColor(kind, state)).json]
        out += lines.dropFirst().map { HUDTooltipLine($0, color: "#D8D8D8").json }
        return .array(out)
    }
}

/// Drawing shared by the minimap and the world map.
@MainActor
enum HUDMapDraw {
    nonisolated static func titleColor(_ kind: String, _ state: String) -> String {
        switch kind {
        case MapMarkerKind.questGiver, MapMarkerKind.questTurnIn, MapMarkerKind.questArea: state == "active" ? "#BBBBBB" : "#FFD100"
        case MapMarkerKind.party: "#66B3FF"
        case MapMarkerKind.mob: "#FF5A4A"
        default: "#FFFFFF"
        }
    }

    /// The tiles of `zone` over the world rectangle `view`, through `projection`; `circle` cuts them to a round minimap.
    static func tiles(_ list: UIDrawList, zone: HUDMapZone, projection: MapProjection, view: MapBounds, images: ((String) -> GPUTexture?)?,
                      circle: (center: Vec2, radius: Float)?, tint: UIColor = .white) -> Int {
        let transform = zone.transform
        let zoom = transform.zoom(forPixelsPerMeter: projection.scale * list.effectiveScale)
        let clipped = MapBounds(minX: max(view.minX, zone.bounds.minX), minZ: max(view.minZ, zone.bounds.minZ),
                                maxX: min(view.maxX, zone.bounds.maxX), maxZ: min(view.maxZ, zone.bounds.maxZ))
        guard clipped.isValid else { return 0 }
        let a = transform.tile(containing: Vec2(clipped.minX, clipped.minZ), zoom: zoom)
        let b = transform.tile(containing: Vec2(clipped.maxX, clipped.maxZ), zoom: zoom)
        var drawn = 0
        for y in a.y...b.y {
            for x in a.x...b.x {
                let key = MapTileKey(zoom: zoom, x: x, y: y)
                let rect = transform.bounds(of: key)
                guard let (texture, uv) = zone.texture(key, images: images) else { continue }
                quad(list, texture: texture, rect: rect, uv: uv, projection: projection, circle: circle, tint: tint)
                drawn += 1
            }
        }
        return drawn
    }

    /// A world rectangle drawn through `projection` (rotated with it), textured or solid.
    static func quad(_ list: UIDrawList, texture: GPUTexture?, rect: MapBounds, uv: UIRect = .unit, projection: MapProjection,
                     circle: (center: Vec2, radius: Float)?, tint: UIColor) {
        let corners = [
            UIQuadCorner(position: projection.screen(Vec2(rect.minX, rect.minZ)), uv: Vec2(uv.x, uv.y), color: tint),
            UIQuadCorner(position: projection.screen(Vec2(rect.maxX, rect.minZ)), uv: Vec2(uv.maxX, uv.y), color: tint),
            UIQuadCorner(position: projection.screen(Vec2(rect.maxX, rect.maxZ)), uv: Vec2(uv.maxX, uv.maxY), color: tint),
            UIQuadCorner(position: projection.screen(Vec2(rect.minX, rect.maxZ)), uv: Vec2(uv.x, uv.maxY), color: tint),
        ]
        if let circle {
            list.drawTexturedQuad(texture, corners: corners, circle: circle.center, radius: circle.radius)
        } else if let texture {
            list.drawTexturedQuad(texture, corners: corners)
        } else {
            list.fillConvexPolygon(corners.map(\.position), color: tint)
        }
    }

    /// A circle of `radius` points as a polygon.
    static func circlePolygon(center: Vec2, radius: Float, sides: Int = 32) -> [Vec2] {
        (0..<sides).map { k -> Vec2 in
            let a = Float(k) / Float(sides) * 2 * .pi
            return center + Vec2(cosf(a), sinf(a)) * radius
        }
    }

    /// A quest area: a translucent gold disc with a rim.
    static func area(_ list: UIDrawList, center: Vec2, radius: Float, mask: (center: Vec2, radius: Float)?, active: Bool = true) {
        let fill = active ? UIColor(1, 0.82, 0.2, 0.22) : UIColor(0.8, 0.8, 0.8, 0.15)
        let edge = active ? UIColor(1, 0.85, 0.3, 0.75) : UIColor(0.85, 0.85, 0.85, 0.5)
        let ring = circlePolygon(center: center, radius: radius, sides: max(24, min(96, Int(radius / 2))))
        guard let mask else {
            list.fillConvexPolygon(ring, color: fill)
            for k in ring.indices { list.drawLine(from: ring[k], to: ring[(k + 1) % ring.count], width: 1.5, color: edge) }
            return
        }
        // Cut to the round minimap on the GPU: a fan of triangles and the rim as thin quads, each masked by the map's circle.
        for k in ring.indices {
            let p = ring[k], q = ring[(k + 1) % ring.count]
            list.drawTexturedQuad(nil, corners: [UIQuadCorner(position: center, uv: .zero, color: fill), UIQuadCorner(position: p, uv: .zero, color: fill),
                                                 UIQuadCorner(position: q, uv: .zero, color: fill), UIQuadCorner(position: q, uv: .zero, color: fill)],
                                  circle: mask.center, radius: mask.radius)
            let d = q - p, len = max((d * d).sum().squareRoot(), 1e-6)
            let n = Vec2(-d.y, d.x) / len * 0.75
            list.drawTexturedQuad(nil, corners: [UIQuadCorner(position: p + n, uv: .zero, color: edge), UIQuadCorner(position: q + n, uv: .zero, color: edge),
                                                 UIQuadCorner(position: q - n, uv: .zero, color: edge), UIQuadCorner(position: p - n, uv: .zero, color: edge)],
                                  circle: mask.center, radius: mask.radius)
        }
    }

    /// A marker's icon centered at `p`, `size` points across.
    static func marker(_ list: UIDrawList, _ m: HUDMapMarker, at p: Vec2, size: Float, theme: UITheme, layout: (String, Float) -> TextLayout,
                       time: Double = 0) {
        let r = size / 2
        let custom = UIBuild.hexColor(m.color).map { UIColor($0.x, $0.y, $0.z, 1) }
        func disc(_ color: UIColor, letter: String) {
            list.fillRect(UIRect(x: p.x - r - 1, y: p.y - r - 1, width: size + 2, height: size + 2), color: UIColor(0, 0, 0, 0.7), radii: UICornerRadii(r + 1))
            list.fillRect(UIRect(x: p.x - r, y: p.y - r, width: size, height: size),
                          fill: .linearGradient(start: color.mixed(with: .white, 0.25), end: color.mixed(with: .black, 0.25)), radii: UICornerRadii(r))
            glyph(letter, size: size * 0.7, color: UIColor(1, 1, 1, 0.95))
        }
        func glyph(_ text: String, size: Float, color: UIColor) {
            guard !text.isEmpty else { return }
            let line = layout(text, size)
            let origin = Vec2(p.x - line.width / 2, p.y - line.height / 2)
            list.drawText(line, font: theme.font, at: origin + Vec2(1, 1), color: UIColor(0, 0, 0, 0.85))
            list.drawText(line, font: theme.font, at: origin, color: color)
        }
        func diamond(_ color: UIColor) {
            let o = r + 1
            list.fillConvexPolygon([p + Vec2(0, -o), p + Vec2(o, 0), p + Vec2(0, o), p + Vec2(-o, 0)], color: UIColor(0, 0, 0, 0.75))
            list.fillConvexPolygon([p + Vec2(0, -r * 0.8), p + Vec2(r * 0.8, 0), p + Vec2(0, r * 0.8), p + Vec2(-r * 0.8, 0)], color: color)
        }
        switch m.kind {
        case MapMarkerKind.party:
            let color = custom ?? (m.state == "dead" ? UIColor(0.55, 0.55, 0.55) : UIColor(0.3, 0.62, 1))
            let d = size * 0.62
            list.fillRect(UIRect(x: p.x - d / 2 - 1.5, y: p.y - d / 2 - 1.5, width: d + 3, height: d + 3), color: UIColor(0, 0, 0, 0.8), radii: UICornerRadii(d))
            list.fillRect(UIRect(x: p.x - d / 2, y: p.y - d / 2, width: d, height: d), color: color, radii: UICornerRadii(d))
        case MapMarkerKind.questGiver:
            glyph("!", size: size * 1.35, color: custom ?? UIColor(1, 0.82, 0.1))
        case MapMarkerKind.questTurnIn:
            glyph("?", size: size * 1.35, color: custom ?? (m.state == "ready" ? UIColor(1, 0.82, 0.1) : UIColor(0.72, 0.72, 0.72)))
        case MapMarkerKind.vendor: disc(custom ?? UIColor(0.85, 0.62, 0.16), letter: "V")
        case MapMarkerKind.flightMaster: disc(custom ?? UIColor(0.22, 0.62, 0.32), letter: "F")
        case MapMarkerKind.innkeeper: disc(custom ?? UIColor(0.55, 0.36, 0.7), letter: "I")
        case MapMarkerKind.trainer: disc(custom ?? UIColor(0.25, 0.45, 0.8), letter: "T")
        case MapMarkerKind.gathering: diamond(custom ?? UIColor(0.95, 0.6, 0.2))
        case MapMarkerKind.mob:
            let d = size * 0.5
            list.fillRect(UIRect(x: p.x - d / 2 - 1, y: p.y - d / 2 - 1, width: d + 2, height: d + 2), color: UIColor(0, 0, 0, 0.7), radii: UICornerRadii(d))
            list.fillRect(UIRect(x: p.x - d / 2, y: p.y - d / 2, width: d, height: d), color: custom ?? UIColor(0.95, 0.25, 0.2), radii: UICornerRadii(d))
        case MapMarkerKind.ping:
            let phase = Float((time * 1.6).truncatingRemainder(dividingBy: 1))
            let ring = size * (0.6 + phase)
            list.strokeRect(UIRect(x: p.x - ring / 2, y: p.y - ring / 2, width: ring, height: ring), color: UIColor(1, 0.9, 0.3, 1 - phase),
                            width: 2, radii: UICornerRadii(ring))
            list.fillRect(UIRect(x: p.x - 3, y: p.y - 3, width: 6, height: 6), color: UIColor(1, 0.9, 0.3), radii: UICornerRadii(3))
        default:
            diamond(custom ?? UIColor(0.95, 0.95, 0.9))
        }
    }

    /// The player's arrow pointing at `angle` (radians clockwise from up).
    static func arrow(_ list: UIDrawList, at p: Vec2, angle: Float, size: Float, color: UIColor = UIColor(1, 0.95, 0.75)) {
        func pt(_ x: Float, _ y: Float) -> Vec2 { p + MapProjection.rotate(Vec2(x, y) * size, angle) }
        let outline: Float = 1.25
        list.fillConvexPolygon([pt(0, -0.62 * outline), pt(0.45 * outline, 0.5 * outline), pt(0, 0.28 * outline)], color: UIColor(0, 0, 0, 0.85))
        list.fillConvexPolygon([pt(0, -0.62 * outline), pt(0, 0.28 * outline), pt(-0.45 * outline, 0.5 * outline)], color: UIColor(0, 0, 0, 0.85))
        list.fillTriangle(pt(0, -0.62), pt(0.42, 0.48), pt(0, 0.26), color: color)
        list.fillTriangle(pt(0, -0.62), pt(0, 0.26), pt(-0.42, 0.48), color: color.mixed(with: .black, 0.25))
    }

    /// A small arrow on the rim at `p` pointing outward along `direction` (a tracked marker off the map).
    static func rimArrow(_ list: UIDrawList, at p: Vec2, direction: Vec2, color: UIColor, size: Float) {
        let len = max((direction * direction).sum().squareRoot(), 1e-6)
        let d = direction / len, n = Vec2(-d.y, d.x)
        let tip = p + d * size * 0.5, base = p - d * size * 0.35
        list.fillTriangle(tip + d, base + n * (size * 0.45 + 1), base - n * (size * 0.45 + 1), color: UIColor(0, 0, 0, 0.8))
        list.fillTriangle(tip, base + n * size * 0.4, base - n * size * 0.4, color: color)
    }

    static func markerColor(_ m: HUDMapMarker) -> UIColor {
        if let c = UIBuild.hexColor(m.color) { return UIColor(c.x, c.y, c.z, 1) }
        switch m.kind {
        case MapMarkerKind.party: return UIColor(0.3, 0.62, 1)
        case MapMarkerKind.questGiver, MapMarkerKind.questTurnIn: return UIColor(1, 0.82, 0.1)
        case MapMarkerKind.mob: return UIColor(0.95, 0.25, 0.2)
        default: return UIColor(0.95, 0.95, 0.9)
        }
    }
}

// MARK: Minimap

/// The minimap: the zone map around the player (rotating with it or north up), zoom buttons and
/// wheel, the player's arrow, markers with tooltips, tracked markers on the rim, click to ping.
/// Round when its corner radius is at least half its size.
@MainActor
final class HUDMinimap: HUDWidget {
    /// Zoom steps from the layout's `mapRadius`: each step in halves the meters shown.
    private(set) var zoomStep = 0
    static let zoomRange = -2...3
    /// Quads drawn last frame (tiles), for tests and stats.
    private(set) var lastTileCount = 0
    private var time: Double = 0

    override func measureContent(width: Float?) -> Vec2 { Vec2(160 * s, 160 * s) }

    var isRound: Bool {
        let r = contentRect
        return spec.cornerRadius * 2 >= min(r.width, r.height) - 1
    }

    /// Meters from the middle to the edge at the current zoom.
    var radiusMeters: Float { (spec.mapRadius > 0 ? spec.mapRadius : 90) * powf(2, Float(-zoomStep)) }

    var edgeRadius: Float { min(contentRect.width, contentRect.height) / 2 }

    var rotating: Bool { spec.variant == "rotating" }

    var player: (position: Vec2, heading: Float) {
        let p = data?["player"]
        return (Vec2(p?.float("x") ?? 0, p?.float("z") ?? 0), p?.float("heading") ?? 0)
    }

    /// How the world is drawn right now.
    var projection: MapProjection {
        let p = player
        return MapProjection(center: p.position, scale: edgeRadius / max(radiusMeters, 1), rotation: rotating ? p.heading : 0, origin: contentRect.center)
    }

    var edge: MapEdge {
        let r = contentRect
        return isRound ? .circle(center: r.center, radius: edgeRadius) : .rect(minX: r.x, minY: r.y, maxX: r.maxX, maxY: r.maxY)
    }

    var iconSize: Float { spec.cellSize > 0 ? spec.cellSize : 14 * s }

    var markers: [HUDMapMarker] { (data?["markers"]?.arrayItems ?? []).map(HUDMapMarker.init) }

    /// Where each marker is drawn: inside the map, on the rim (tracked, `clamped`), or not at all.
    func placements() -> [(marker: HUDMapMarker, point: Vec2, clamped: Bool)] {
        let projection = self.projection, edge = self.edge
        var out: [(HUDMapMarker, Vec2, Bool)] = []
        for m in markers where m.kind != MapMarkerKind.questArea {
            let p = projection.screen(m.position)
            let (q, clamped) = edge.clamp(p, inset: iconSize * 0.5 + 1)
            if clamped && !(m.tracked || m.kind == MapMarkerKind.party) { continue }
            out.append((m, q, clamped))
        }
        return out
    }

    /// The zoom buttons (+ above −) at the bottom right.
    var zoomButtons: (zoomIn: UIRect, zoomOut: UIRect) {
        let r = contentRect, b = max(16 * s, iconSize * 1.15)
        let center = r.center
        // On a round map they sit on the rim at about 4:30.
        let anchor = isRound ? center + Vec2(0.72, 0.72) * edgeRadius : Vec2(r.maxX - b * 0.75, r.maxY - b * 0.75)
        return (UIRect(x: anchor.x - b / 2, y: anchor.y - b * 1.15 - b / 2, width: b, height: b),
                UIRect(x: anchor.x - b / 2, y: anchor.y - b / 2, width: b, height: b))
    }

    func zoom(by steps: Int) {
        let next = min(max(zoomStep + steps, Self.zoomRange.lowerBound), Self.zoomRange.upperBound)
        guard next != zoomStep else { return }
        zoomStep = next
        setNeedsDisplay()
    }

    override func cell(at point: Vec2) -> HUDCell? {
        guard edge.contains(point) || zoomButtons.zoomIn.contains(point) || zoomButtons.zoomOut.contains(point) else { return nil }
        if zoomButtons.zoomIn.contains(point) { return HUDCell(index: -2, rect: zoomButtons.zoomIn, data: .object(["tooltip": .string("Zoom in")]), action: "zoomIn") }
        if zoomButtons.zoomOut.contains(point) { return HUDCell(index: -3, rect: zoomButtons.zoomOut, data: .object(["tooltip": .string("Zoom out")]), action: "zoomOut") }
        let hit = iconSize * 0.6 + 2
        for (k, placed) in placements().enumerated().reversed() {
            let d = placed.point - point
            if (d * d).sum() <= hit * hit {
                var data = placed.marker.data
                if var fields = data.objectFields { fields["tooltip"] = placed.marker.tooltip; data = .object(fields) }
                return HUDCell(index: k, rect: UIRect(x: placed.point.x - hit, y: placed.point.y - hit, width: 2 * hit, height: 2 * hit), data: data)
            }
        }
        // Quest areas under the pointer.
        let projection = self.projection
        for (k, m) in markers.enumerated() where m.kind == MapMarkerKind.questArea {
            let d = projection.screen(m.position) - point
            let r = m.radius * projection.scale
            if (d * d).sum() <= r * r {
                var fields = m.data.objectFields ?? [:]
                fields["tooltip"] = m.tooltip
                return HUDCell(index: 1000 + k, rect: UIRect(x: point.x - 4, y: point.y - 4, width: 8, height: 8), data: .object(fields))
            }
        }
        // The map itself: a click pings there.
        let world = projection.world(point)
        return HUDCell(index: -1, rect: UIRect(x: point.x, y: point.y, width: 1, height: 1),
                       data: .object(["x": .double(Double(world.x)), "z": .double(Double(world.y))]), action: "ping")
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .scroll(let delta, let position):
            guard edge.contains(position) else { return false }
            zoom(by: delta.y > 0 ? 1 : delta.y < 0 ? -1 : 0)
            return true
        case .pointerUp(let e):
            if let cell = cell(at: e.position), cell.action == "zoomIn" || cell.action == "zoomOut" {
                zoom(by: cell.action == "zoomIn" ? 1 : -1)
                _ = super.handleEvent(.pointerUp(PointerEvent(position: Vec2(-1e6, -1e6), button: e.button)))  // ends the press
                return true
            }
            return super.handleEvent(event)
        default:
            return super.handleEvent(event)
        }
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        time += 1.0 / 60
        let r = contentRect
        let round = isRound
        let circle = round ? (center: r.center, radius: edgeRadius) : nil
        let projection = self.projection
        if !round { list.pushClip(r) }
        defer { if !round { list.popClip() } }
        // Backdrop.
        if round {
            list.fillRect(UIRect(x: r.center.x - edgeRadius, y: r.center.y - edgeRadius, width: 2 * edgeRadius, height: 2 * edgeRadius),
                          color: UIColor(0.07, 0.09, 0.11, 0.92), radii: UICornerRadii(edgeRadius))
        } else {
            list.fillRect(r, color: UIColor(0.07, 0.09, 0.11, 0.92), radii: UICornerRadii(spec.cornerRadius))
        }
        // Tiles: the zone's, else the live top-down view, else a plain grid.
        let view = MapBounds(center: projection.center, size: radiusMeters * 2 * 1.42)
        lastTileCount = 0
        if let zone = HUDMapZone(data?["zone"]) {
            lastTileCount = HUDMapDraw.tiles(list, zone: zone, projection: projection, view: view, images: owner.images, circle: circle)
        }
        if lastTileCount == 0, let live = data?["live"], let b = live["bounds"]?.arrayItems?.compactMap({ UIBuild.number($0).map(Float.init) }),
           let bounds = MapBounds(array: b), let texture = owner.images?(live.text("texture")) {
            HUDMapDraw.quad(list, texture: texture, rect: bounds, projection: projection, circle: circle, tint: .white)
            lastTileCount = 1
        }
        if lastTileCount == 0 { drawGrid(list, projection: projection, circle: circle) }
        // Quest areas, then markers, then the player.
        for m in markers where m.kind == MapMarkerKind.questArea {
            HUDMapDraw.area(list, center: projection.screen(m.position), radius: m.radius * projection.scale, mask: circle, active: m.state != "inactive")
        }
        let layout: (String, Float) -> TextLayout = { [unowned self] in self.layout($0, size: $1) }
        for placed in placements() {
            if placed.clamped {
                let direction = placed.point - r.center
                HUDMapDraw.rimArrow(list, at: placed.point, direction: direction, color: HUDMapDraw.markerColor(placed.marker), size: iconSize * 0.9)
            } else {
                HUDMapDraw.marker(list, placed.marker, at: placed.point, size: iconSize, theme: theme, layout: layout, time: time)
            }
        }
        let p = player
        HUDMapDraw.arrow(list, at: r.center, angle: projection.screenAngle(ofHeading: p.heading), size: iconSize * 1.25)
        // Rim, north mark, zone name, zoom buttons.
        if round {
            list.strokeRect(UIRect(x: r.center.x - edgeRadius, y: r.center.y - edgeRadius, width: 2 * edgeRadius, height: 2 * edgeRadius),
                            color: UIColor(0.78, 0.66, 0.4, 0.95), width: max(2, 3 * s), radii: UICornerRadii(edgeRadius))
        } else {
            list.strokeRect(r, color: UIColor(0.78, 0.66, 0.4, 0.95), width: max(2, 2 * s), radii: UICornerRadii(spec.cornerRadius))
        }
        let north = MapProjection.rotate(Vec2(0, -1), -projection.rotation)
        let northPoint = round ? r.center + north * (edgeRadius - 1) : edge.clamp(r.center + north * max(r.width, r.height), inset: 8 * s).point
        list.fillRect(UIRect(x: northPoint.x - 8 * s, y: northPoint.y - 8 * s, width: 16 * s, height: 16 * s), color: UIColor(0.1, 0.1, 0.12, 0.95),
                      radii: UICornerRadii(8 * s))
        drawText("N", in: UIRect(x: northPoint.x - 8 * s, y: northPoint.y - 8 * s, width: 16 * s, height: 16 * s), size: 10 * s,
                 color: UIColor(1, 0.85, 0.45), align: .center, list: list)
        let name = data?.text("zoneName") ?? ""
        if !name.isEmpty {
            let y = round ? r.center.y - edgeRadius - 2 : r.y + 2
            drawText(name, in: UIRect(x: r.x - 20 * s, y: round ? y - 16 * s : y, width: r.width + 40 * s, height: 16 * s), size: 12 * s,
                     color: UIColor(1, 0.86, 0.45), align: .center, list: list)
        }
        let buttons = zoomButtons
        for (rect, text) in [(buttons.zoomIn, "+"), (buttons.zoomOut, "−")] {
            list.fillRect(rect, color: UIColor(0.12, 0.13, 0.16, 0.95), radii: UICornerRadii(rect.width / 2))
            list.strokeRect(rect, color: UIColor(0.78, 0.66, 0.4, 0.9), width: 1, radii: UICornerRadii(rect.width / 2))
            drawText(text, in: rect, size: rect.height * 0.7, color: UIColor(1, 0.92, 0.7), align: .center, shadow: false, list: list)
        }
    }

    private func drawGrid(_ list: UIDrawList, projection: MapProjection, circle: (center: Vec2, radius: Float)?) {
        let step: Float = radiusMeters > 120 ? 50 : 25
        let c = projection.center, extent = radiusMeters * 1.45
        var x = ((c.x - extent) / step).rounded(.down) * step
        let color = UIColor(0.5, 0.6, 0.7, 0.14)
        while x <= c.x + extent {
            line(list, Vec2(x, c.y - extent), Vec2(x, c.y + extent), projection, circle, color)
            x += step
        }
        var z = ((c.y - extent) / step).rounded(.down) * step
        while z <= c.y + extent {
            line(list, Vec2(c.x - extent, z), Vec2(c.x + extent, z), projection, circle, color)
            z += step
        }
    }

    private func line(_ list: UIDrawList, _ a: Vec2, _ b: Vec2, _ projection: MapProjection, _ circle: (center: Vec2, radius: Float)?, _ color: UIColor) {
        var p = projection.screen(a), q = projection.screen(b)
        if let circle {
            // Cut the line to the circle.
            let d = q - p, f = p - circle.center
            let A = (d * d).sum(), B = 2 * (f * d).sum(), C = (f * f).sum() - circle.radius * circle.radius
            let disc = B * B - 4 * A * C
            guard disc > 0, A > 0 else { return }
            let t0 = max((-B - disc.squareRoot()) / (2 * A), 0), t1 = min((-B + disc.squareRoot()) / (2 * A), 1)
            guard t1 > t0 else { return }
            (p, q) = (p + d * t0, p + d * t1)
        }
        list.drawLine(from: p, to: q, width: 1, color: color)
    }
}

// MARK: World map

/// The world map: the zone (or the continent's zones) with fog of war, quest areas, flight
/// routes, place names, markers, the player and the party; drag pans, the wheel zooms, the
/// corner buttons switch zone / continent, a click pings.
@MainActor
final class HUDWorldMap: HUDWidget {
    enum Mode: String { case zone, continent }
    private(set) var mode: Mode = .zone
    /// The world point at the middle and points per meter, once the player pans or zooms (nil: fitted).
    private(set) var userView: (center: Vec2, scale: Float)?
    private var zones: [HUDMapZone] = []
    private var current = 0
    private var dragStart: (pointer: Vec2, center: Vec2, moved: Bool)?
    private var shownZone = ""
    private var appliedView = ""
    private var time: Double = 0
    /// Tiles drawn last frame.
    private(set) var lastTileCount = 0

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
        mode = spec.variant == "continent" ? .continent : .zone
    }

    override func measureContent(width: Float?) -> Vec2 { Vec2(640 * s, 440 * s) }

    override func dataChanged(from old: JSONValue?) {
        zones = (data?["zones"]?.arrayItems ?? []).compactMap { HUDMapZone($0) }
        current = Int(data?.number("current") ?? 0)
        let view = data?.text("view") ?? ""
        if view != appliedView {
            appliedView = view
            if let next = Mode(rawValue: view) { setMode(next) }
        }
        let name = data?.text("zone") ?? ""
        if name != shownZone {
            shownZone = name
            userView = nil
        }
    }

    var currentZone: HUDMapZone? { zones.indices.contains(current) ? zones[current] : zones.first }

    /// The world rectangle the fitted view shows.
    var fittedBounds: MapBounds? {
        switch mode {
        case .zone: return currentZone?.bounds
        case .continent:
            guard let first = zones.first else { return nil }
            return zones.dropFirst().reduce(first.bounds) { $0.union($1.bounds) }
        }
    }

    var mapRect: UIRect { contentRect }

    var projection: MapProjection {
        let r = mapRect
        if let userView { return MapProjection(center: userView.center, scale: userView.scale, origin: r.center) }
        guard let b = fittedBounds else { return MapProjection(center: .zero, scale: 1, origin: r.center) }
        var scale = min(r.width / b.width, r.height / b.depth)
        if mode == .zone, spec.mapRadius > 0 { scale = max(scale, min(r.width, r.height) / 2 / spec.mapRadius) }
        return MapProjection(center: b.center, scale: scale, origin: r.center)
    }

    var iconSize: Float { spec.cellSize > 0 ? spec.cellSize : 16 * s }

    var buttons: [(rect: UIRect, action: String, text: String)] {
        let r = mapRect, h = 22 * s, w = 78 * s
        let y = r.y + 8 * s
        return [(UIRect(x: r.maxX - 2 * w - 14 * s, y: y, width: w, height: h), "zoneView", "Zone"),
                (UIRect(x: r.maxX - w - 8 * s, y: y, width: w, height: h), "continentView", "Continent"),
                (UIRect(x: r.maxX - 30 * s, y: y + h + 6 * s, width: 22 * s, height: 22 * s), "zoomIn", "+"),
                (UIRect(x: r.maxX - 30 * s, y: y + 2 * h + 10 * s, width: 22 * s, height: 22 * s), "zoomOut", "−")]
    }

    var markers: [HUDMapMarker] { (data?["markers"]?.arrayItems ?? []).map(HUDMapMarker.init) }

    func setMode(_ next: Mode) {
        mode = next
        userView = nil
        setNeedsDisplay()
    }

    func zoom(by factor: Float, around point: Vec2? = nil) {
        let p = projection
        let anchor = point ?? p.origin
        let world = p.world(anchor)
        let scale = min(max(p.scale * factor, 0.01), 40)
        // Keep the world point under the anchor in place.
        let center = world - (anchor - p.origin) / scale
        userView = (center, scale)
        setNeedsDisplay()
    }

    override func cell(at point: Vec2) -> HUDCell? {
        guard mapRect.contains(point) else { return nil }
        for (k, b) in buttons.enumerated() where b.rect.contains(point) {
            return HUDCell(index: -10 - k, rect: b.rect, data: .object([:]), action: b.action)
        }
        let projection = self.projection
        let hit = iconSize * 0.6 + 2
        for (k, placed) in placements(projection).enumerated().reversed() {
            let d = placed.point - point
            if (d * d).sum() <= hit * hit {
                var fields = placed.marker.data.objectFields ?? [:]
                fields["tooltip"] = placed.marker.tooltip
                let q = placed.point
                return HUDCell(index: k, rect: UIRect(x: q.x - hit, y: q.y - hit, width: 2 * hit, height: 2 * hit), data: .object(fields))
            }
        }
        for (k, m) in markers.enumerated() where m.kind == MapMarkerKind.questArea {
            let d = projection.screen(m.position) - point
            let r = m.radius * projection.scale
            if (d * d).sum() <= r * r {
                var fields = m.data.objectFields ?? [:]
                fields["tooltip"] = m.tooltip
                return HUDCell(index: 1000 + k, rect: UIRect(x: point.x - 4, y: point.y - 4, width: 8, height: 8), data: .object(fields))
            }
        }
        let world = projection.world(point)
        var tooltip: JSONValue = .null
        if mode == .continent, let zone = zones.first(where: { $0.bounds.contains(world) }) { tooltip = .string(zone.name) }
        return HUDCell(index: -1, rect: UIRect(x: point.x, y: point.y, width: 1, height: 1),
                       data: .object(["x": .double(Double(world.x)), "z": .double(Double(world.y)), "tooltip": tooltip]), action: "ping")
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .scroll(let delta, let position):
            guard mapRect.contains(position), delta.y != 0 else { return false }
            zoom(by: delta.y > 0 ? 1.25 : 0.8, around: position)
            return true
        case .pointerDown(let e):
            guard mapRect.contains(e.position) else { return false }
            if let b = buttons.first(where: { $0.rect.contains(e.position) }) {
                switch b.action {
                case "zoneView": setMode(.zone)
                case "continentView": setMode(.continent)
                case "zoomIn": zoom(by: 1.5)
                default: zoom(by: 1 / 1.5)
                }
                return true
            }
            dragStart = (e.position, projection.center, false)
            return true
        case .pointerDrag(let e):
            guard var start = dragStart else { return false }
            let d = e.position - start.pointer
            if (d * d).sum() > 16 { start.moved = true }
            dragStart = start
            if start.moved {
                let p = projection
                userView = (start.center - d / p.scale, p.scale)
                setNeedsDisplay()
            }
            return true
        case .pointerUp(let e):
            guard let start = dragStart else { return false }
            dragStart = nil
            if !start.moved, let cell = cell(at: e.position) {
                send(e.button == .right ? UIBuildHUD.alternate : (cell.action ?? UIBuildHUD.use), cell: cell)
            }
            return true
        default:
            return false
        }
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        time += 1.0 / 60
        let r = mapRect
        list.pushClip(r)
        defer { list.popClip() }
        list.fillRect(r, color: UIColor(0.11, 0.14, 0.18, 1), radii: UICornerRadii(spec.cornerRadius))
        let projection = self.projection
        let a = projection.world(Vec2(r.x, r.y)), b = projection.world(Vec2(r.maxX, r.maxY))
        let view = MapBounds(minX: min(a.x, b.x), minZ: min(a.y, b.y), maxX: max(a.x, b.x), maxZ: max(a.y, b.y))
        let shown: [HUDMapZone] = mode == .continent ? zones : currentZone.map { [$0] } ?? []
        lastTileCount = 0
        for zone in shown {
            let n = HUDMapDraw.tiles(list, zone: zone, projection: projection, view: view, images: owner.images, circle: nil)
            if n == 0 {
                // No tiles (not baked, or the preview): its outline on a parchment ground.
                HUDMapDraw.quad(list, texture: nil, rect: zone.bounds, projection: projection, circle: nil, tint: UIColor(0.36, 0.4, 0.33))
            }
            lastTileCount += n
            drawFog(list, zone: zone, projection: projection)
            let outlineA = projection.screen(Vec2(zone.bounds.minX, zone.bounds.minZ)), outlineB = projection.screen(Vec2(zone.bounds.maxX, zone.bounds.maxZ))
            list.strokeRect(UIRect(x: outlineA.x, y: outlineA.y, width: outlineB.x - outlineA.x, height: outlineB.y - outlineA.y),
                            color: UIColor(0.85, 0.75, 0.5, mode == .continent ? 0.8 : 0.35), width: mode == .continent ? 2 : 1)
        }
        // Everything else stays on the map image: routes and areas are cut to it, markers off it
        // sit on its edge as arrows (party and tracked ones) or aren't drawn.
        let image = imageRect(projection) ?? r
        list.pushClip(image)
        // Flight routes.
        for zone in shown {
            for route in zone.routes where route.points.count >= 2 {
                let points = route.points.map(projection.screen)
                for k in 0..<(points.count - 1) {
                    list.drawLine(from: points[k], to: points[k + 1], width: 4 * s, color: UIColor(0, 0, 0, 0.45), cap: .round)
                }
                for k in 0..<(points.count - 1) where k % 2 == 0 || route.kind != "flight" {
                    list.drawLine(from: points[k], to: points[k + 1], width: 2 * s, color: UIColor(0.55, 0.85, 1, 0.95), cap: .round)
                }
                for end in [points[0], points[points.count - 1]] {
                    list.fillRect(UIRect(x: end.x - 4 * s, y: end.y - 4 * s, width: 8 * s, height: 8 * s), color: UIColor(0.55, 0.85, 1), radii: UICornerRadii(4 * s))
                }
            }
        }
        // Place names where discovered.
        for zone in shown {
            for label in zone.labels where isDiscovered(zone, label.position) {
                let size = (label.size > 0 ? label.size : 15) * s * (mode == .continent ? 0.8 : 1)
                let p = projection.screen(label.position)
                drawText(label.text, in: UIRect(x: p.x - 150 * s, y: p.y - size, width: 300 * s, height: size * 2), size: size,
                         color: UIColor(1, 0.93, 0.75), align: .center, list: list)
            }
            if mode == .continent {
                // Near the zone's north edge, clear of its place names.
                let p = projection.screen(Vec2(zone.bounds.center.x, zone.bounds.minZ)) + Vec2(0, 22 * s)
                drawText(zone.name, in: UIRect(x: p.x - 150 * s, y: p.y - 12 * s, width: 300 * s, height: 24 * s), size: 18 * s,
                         color: UIColor(1, 0.85, 0.4), align: .center, list: list)
            }
        }
        // Quest areas, markers, player.
        for m in markers where m.kind == MapMarkerKind.questArea {
            let p = projection.screen(m.position), radius = max(m.radius * projection.scale, 6 * s)
            list.fillRect(UIRect(x: p.x - radius, y: p.y - radius, width: 2 * radius, height: 2 * radius), color: UIColor(1, 0.82, 0.2, 0.22),
                          radii: UICornerRadii(radius))
            list.strokeRect(UIRect(x: p.x - radius, y: p.y - radius, width: 2 * radius, height: 2 * radius), color: UIColor(1, 0.85, 0.3, 0.8),
                            width: 1.5, radii: UICornerRadii(radius))
        }
        let layout: (String, Float) -> TextLayout = { [unowned self] in self.layout($0, size: $1) }
        for placed in placements(projection) {
            if placed.clamped {
                HUDMapDraw.rimArrow(list, at: placed.point, direction: placed.direction, color: HUDMapDraw.markerColor(placed.marker), size: iconSize * 0.9)
            } else {
                HUDMapDraw.marker(list, placed.marker, at: placed.point, size: iconSize, theme: theme, layout: layout, time: time)
            }
        }
        if let player = data?["player"], player.objectFields != nil {
            let p = projection.screen(Vec2(player.float("x"), player.float("z")))
            let edge = MapEdge.rect(minX: image.x, minY: image.y, maxX: image.maxX, maxY: image.maxY)
            let (q, clamped) = edge.clamp(p, inset: iconSize * 0.6)
            if clamped {
                HUDMapDraw.rimArrow(list, at: q, direction: p - image.center, color: UIColor(1, 0.95, 0.75), size: iconSize)
            } else {
                HUDMapDraw.arrow(list, at: p, angle: player.float("heading"), size: iconSize * 1.4)
            }
        }
        list.popClip()
        // Buttons and the pointer's coordinates.
        for b in buttons {
            let active = (b.action == "zoneView" && mode == .zone) || (b.action == "continentView" && mode == .continent)
            list.fillRect(b.rect, color: active ? UIColor(0.55, 0.42, 0.16, 0.95) : UIColor(0.1, 0.11, 0.14, 0.9), radii: UICornerRadii(5 * s))
            list.strokeRect(b.rect, color: UIColor(0.85, 0.72, 0.45, 0.9), width: 1, radii: UICornerRadii(5 * s))
            drawText(b.text, in: b.rect, size: 12 * s, color: UIColor(1, 0.93, 0.75), align: .center, list: list)
        }
        if let context, isHovered, r.contains(context.pointerPosition) {
            let w = projection.world(context.pointerPosition)
            drawText(String(format: "%.0f, %.0f", w.x, w.y), in: UIRect(x: r.x + 8 * s, y: r.maxY - 22 * s, width: 200 * s, height: 18 * s),
                     size: 12 * s, color: UIColor(0.9, 0.9, 0.85), list: list)
        }
    }

    /// The map image on screen: the shown zones' bounds, within the widget (nil: no zones).
    func imageRect(_ projection: MapProjection) -> UIRect? {
        let shown: [HUDMapZone] = mode == .continent ? zones : currentZone.map { [$0] } ?? []
        guard let first = shown.first else { return nil }
        let b = shown.dropFirst().reduce(first.bounds) { $0.union($1.bounds) }
        let p = projection.screen(Vec2(b.minX, b.minZ)), q = projection.screen(Vec2(b.maxX, b.maxZ))
        let rect = UIRect(x: min(p.x, q.x), y: min(p.y, q.y), width: abs(q.x - p.x), height: abs(q.y - p.y))
        return rect.intersection(mapRect)
    }

    /// Where each marker (but quest areas) is drawn: on the map image, on its edge (party and
    /// tracked markers off it, `clamped`, pointing `direction`), or not at all.
    func placements(_ projection: MapProjection) -> [(marker: HUDMapMarker, point: Vec2, clamped: Bool, direction: Vec2)] {
        guard let image = imageRect(projection) else { return [] }
        let edge = MapEdge.rect(minX: image.x, minY: image.y, maxX: image.maxX, maxY: image.maxY)
        var out: [(HUDMapMarker, Vec2, Bool, Vec2)] = []
        for m in markers where m.kind != MapMarkerKind.questArea {
            let p = projection.screen(m.position)
            let (q, clamped) = edge.clamp(p, inset: iconSize * 0.6)
            if clamped && !(m.tracked || m.kind == MapMarkerKind.party) { continue }
            out.append((m, q, clamped, p - image.center))
        }
        return out
    }

    func isDiscovered(_ zone: HUDMapZone, _ point: Vec2) -> Bool {
        guard let fog = zone.fog else { return true }
        let uv = zone.transform.uv(point)
        return fog.isDiscovered(Int(uv.x * Float(fog.cells)), Int(uv.y * Float(fog.cells)))
    }

    /// Dims the cells the player hasn't discovered (runs of cells per row as one rect).
    private func drawFog(_ list: UIDrawList, zone: HUDMapZone, projection: MapProjection) {
        guard let fog = zone.fog else { return }
        let n = fog.cells
        let cw = zone.bounds.width / Float(n), ch = zone.bounds.depth / Float(n)
        let color = UIColor(0.04, 0.05, 0.07, 0.84)
        for y in 0..<n {
            var x = 0
            while x < n {
                guard !fog.isDiscovered(x, y) else { x += 1; continue }
                var end = x
                while end + 1 < n, !fog.isDiscovered(end + 1, y) { end += 1 }
                let a = projection.screen(Vec2(zone.bounds.minX + Float(x) * cw, zone.bounds.minZ + Float(y) * ch))
                let b = projection.screen(Vec2(zone.bounds.minX + Float(end + 1) * cw, zone.bounds.minZ + Float(y + 1) * ch))
                // Not antialiased, so neighboring runs meet without seams.
                list.fillConvexPolygon([a, Vec2(b.x, a.y), b, Vec2(a.x, b.y)], color: color)
                x = end + 1
            }
        }
    }
}
