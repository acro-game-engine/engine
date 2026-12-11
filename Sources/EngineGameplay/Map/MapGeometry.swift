#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Map geometry (ACRO_NEEDS 30): how the world, a zone map's tile pyramid and a map widget's points
// relate. Conventions, used everywhere maps are drawn:
// - The map looks down on the world's x / z plane with north up: north is -Z, east is +X. Map
//   space is (x, z) meters; on a map image u grows east (+X) and v grows south (+Z), so the
//   image's top row is the zone's north edge.
// - A heading is radians clockwise from north (0 faces -Z, pi/2 faces +X).
// - Zoom level 0 is the whole zone in one tile; level k has 2^k x 2^k tiles. Tile (x, y) of
//   level k covers u in [x, x+1) / 2^k and v in [y, y+1) / 2^k.

/// A rectangle of the world's x / z plane, meters.
public struct MapBounds: Codable, Equatable, Sendable {
    public var minX: Float
    public var minZ: Float
    public var maxX: Float
    public var maxZ: Float

    public init(minX: Float = -64, minZ: Float = -64, maxX: Float = 64, maxZ: Float = 64) {
        self.minX = minX
        self.minZ = minZ
        self.maxX = maxX
        self.maxZ = maxZ
    }

    /// A square of `size` meters around `center` (x, z).
    public init(center: Vec2, size: Float) {
        self.init(minX: center.x - size / 2, minZ: center.y - size / 2, maxX: center.x + size / 2, maxZ: center.y + size / 2)
    }

    public var width: Float { maxX - minX }
    public var depth: Float { maxZ - minZ }
    public var center: Vec2 { Vec2((minX + maxX) / 2, (minZ + maxZ) / 2) }
    public var isValid: Bool { width > 0 && depth > 0 && minX.isFinite && minZ.isFinite && maxX.isFinite && maxZ.isFinite }
    public var area: Float { max(width, 0) * max(depth, 0) }

    public func contains(_ point: Vec2) -> Bool { point.x >= minX && point.x <= maxX && point.y >= minZ && point.y <= maxZ }

    /// The smallest square around this rectangle (same center), grown by `padding` (a fraction of its side).
    public func squared(padding: Float = 0) -> MapBounds {
        let side = max(width, depth) * (1 + 2 * max(padding, 0))
        return MapBounds(center: center, size: max(side, 1))
    }

    /// Both rectangles.
    public func union(_ other: MapBounds) -> MapBounds {
        MapBounds(minX: min(minX, other.minX), minZ: min(minZ, other.minZ), maxX: max(maxX, other.maxX), maxZ: max(maxZ, other.maxZ))
    }

    /// The rectangle holding every point (nil without points).
    public static func around(_ points: [Vec2]) -> MapBounds? {
        guard let first = points.first else { return nil }
        var b = MapBounds(minX: first.x, minZ: first.y, maxX: first.x, maxZ: first.y)
        for p in points.dropFirst() {
            b.minX = min(b.minX, p.x); b.maxX = max(b.maxX, p.x)
            b.minZ = min(b.minZ, p.y); b.maxZ = max(b.maxZ, p.y)
        }
        return b
    }

    /// [minX, minZ, maxX, maxZ] (the HUD's value shape).
    public var array: [Float] { [minX, minZ, maxX, maxZ] }

    public init?(array: [Float]) {
        guard array.count == 4 else { return nil }
        self.init(minX: array[0], minZ: array[1], maxX: array[2], maxZ: array[3])
    }
}

/// A tile of a zone map's pyramid.
public struct MapTileKey: Hashable, Comparable, Sendable, CustomStringConvertible {
    public var zoom: Int
    public var x: Int
    public var y: Int

    public init(zoom: Int, x: Int, y: Int) {
        self.zoom = zoom
        self.x = x
        self.y = y
    }

    /// "z/x/y": the key in a `.mapzone` file's `tiles`.
    public var description: String { "\(zoom)/\(x)/\(y)" }
    /// "tile_z_x_y": the imported texture's sub-asset id (`asset:<id>#tile_z_x_y`).
    public var subAsset: String { "tile_\(zoom)_\(x)_\(y)" }

    public init?(_ text: String) {
        let parts = text.split(separator: "/").compactMap { Int($0) }
        guard parts.count == 3 else { return nil }
        self.init(zoom: parts[0], x: parts[1], y: parts[2])
    }

    public static func < (a: MapTileKey, b: MapTileKey) -> Bool { (a.zoom, a.y, a.x) < (b.zoom, b.y, b.x) }
}

/// World ↔ map transforms of one zone map (its bounds and tile pyramid).
public struct MapTransform: Equatable, Sendable {
    public var bounds: MapBounds
    /// Pixels per tile edge.
    public var tileSize: Int
    /// Levels in the pyramid (level 0 … zooms-1).
    public var zooms: Int

    public init(bounds: MapBounds, tileSize: Int = 256, zooms: Int = 3) {
        self.bounds = bounds
        self.tileSize = max(tileSize, 1)
        self.zooms = max(zooms, 1)
    }

    /// Map coordinates 0…1 (u east, v south) of a world point (x, z); outside the zone they leave 0…1.
    public func uv(_ world: Vec2) -> Vec2 {
        Vec2((world.x - bounds.minX) / max(bounds.width, 1e-6), (world.y - bounds.minZ) / max(bounds.depth, 1e-6))
    }

    public func uv(_ world: Vec3) -> Vec2 { uv(Vec2(world.x, world.z)) }

    /// The world point (x, z) at map coordinates `uv`.
    public func world(_ uv: Vec2) -> Vec2 {
        Vec2(bounds.minX + uv.x * bounds.width, bounds.minZ + uv.y * bounds.depth)
    }

    /// Tiles per side at `zoom`.
    public func tilesPerSide(_ zoom: Int) -> Int { 1 << min(max(zoom, 0), 20) }

    /// The image side at `zoom` in pixels.
    public func pixels(_ zoom: Int) -> Int { tilesPerSide(zoom) * tileSize }

    /// Meters per map pixel at `zoom` (along x).
    public func metersPerPixel(_ zoom: Int) -> Float { bounds.width / Float(pixels(zoom)) }

    /// The tile holding the world point at `zoom` (clamped to the zone).
    public func tile(containing world: Vec2, zoom: Int) -> MapTileKey {
        let n = tilesPerSide(zoom)
        let p = uv(world)
        let x = min(max(Int((p.x * Float(n)).rounded(.down)), 0), n - 1)
        let y = min(max(Int((p.y * Float(n)).rounded(.down)), 0), n - 1)
        return MapTileKey(zoom: zoom, x: x, y: y)
    }

    /// The world rectangle tile `key` covers.
    public func bounds(of key: MapTileKey) -> MapBounds {
        let n = Float(tilesPerSide(key.zoom))
        let a = world(Vec2(Float(key.x) / n, Float(key.y) / n))
        let b = world(Vec2(Float(key.x + 1) / n, Float(key.y + 1) / n))
        return MapBounds(minX: a.x, minZ: a.y, maxX: b.x, maxZ: b.y)
    }

    /// Every tile of every level, level 0 first.
    public var allTiles: [MapTileKey] {
        (0..<zooms).flatMap { z in
            (0..<tilesPerSide(z)).flatMap { y in (0..<tilesPerSide(z)).map { x in MapTileKey(zoom: z, x: x, y: y) } }
        }
    }

    /// The level whose pixels are closest to (but not coarser than) `pixelsPerMeter` on screen,
    /// capped at the finest level.
    public func zoom(forPixelsPerMeter pixelsPerMeter: Float) -> Int {
        for z in 0..<zooms where Float(pixels(z)) / bounds.width >= pixelsPerMeter * 0.99 { return z }
        return zooms - 1
    }

    /// Radians clockwise from north (-Z) of a direction in the world.
    public static func heading(of direction: Vec3) -> Float {
        guard direction.x * direction.x + direction.z * direction.z > 1e-12 else { return 0 }
        return atan2f(direction.x, -direction.z)
    }

    /// The world direction (x, z) of a heading.
    public static func direction(of heading: Float) -> Vec2 { Vec2(sinf(heading), -cosf(heading)) }
}

/// How a map widget places the world on screen: a center, a scale and a rotation.
public struct MapProjection: Equatable, Sendable {
    /// The world point (x, z) at `origin`.
    public var center: Vec2
    /// Points per meter.
    public var scale: Float
    /// The heading that points up (0: north up; a rotating minimap uses the player's heading).
    public var rotation: Float
    /// Where `center` is drawn (points).
    public var origin: Vec2

    public init(center: Vec2, scale: Float, rotation: Float = 0, origin: Vec2 = .zero) {
        self.center = center
        self.scale = max(scale, 1e-6)
        self.rotation = rotation
        self.origin = origin
    }

    /// Rotates `v` clockwise on screen (y down) by `angle`.
    @inline(__always) public static func rotate(_ v: Vec2, _ angle: Float) -> Vec2 {
        let c = cosf(angle), s = sinf(angle)
        return Vec2(v.x * c - v.y * s, v.x * s + v.y * c)
    }

    /// The screen point of a world point (x, z).
    public func screen(_ world: Vec2) -> Vec2 {
        origin + Self.rotate((world - center) * scale, -rotation)
    }

    public func screen(_ world: Vec3) -> Vec2 { screen(Vec2(world.x, world.z)) }

    /// The world point (x, z) under a screen point.
    public func world(_ screen: Vec2) -> Vec2 {
        center + Self.rotate(screen - origin, rotation) / scale
    }

    /// The on-screen angle (radians clockwise from up) of a heading.
    public func screenAngle(ofHeading heading: Float) -> Float { heading - rotation }
}

/// The outline icons are kept inside on a map widget.
public enum MapEdge: Equatable, Sendable {
    /// A circle of `radius` points around `center`.
    case circle(center: Vec2, radius: Float)
    /// A rectangle (points).
    case rect(minX: Float, minY: Float, maxX: Float, maxY: Float)

    /// `point` if it is inside the edge (less `inset`), else the nearest point on the edge
    /// along the line from the middle (so a tracked icon off the map sits on the rim in its
    /// direction); `clamped` says which.
    public func clamp(_ point: Vec2, inset: Float = 0) -> (point: Vec2, clamped: Bool) {
        switch self {
        case .circle(let center, let radius):
            let r = max(radius - inset, 0)
            let d = point - center
            let distance = (d * d).sum().squareRoot()
            if distance <= r { return (point, false) }
            return (center + d / max(distance, 1e-6) * r, true)
        case .rect(let minX, let minY, let maxX, let maxY):
            let x0 = minX + inset, y0 = minY + inset, x1 = maxX - inset, y1 = maxY - inset
            if point.x >= x0, point.x <= x1, point.y >= y0, point.y <= y1 { return (point, false) }
            let c = Vec2((x0 + x1) / 2, (y0 + y1) / 2)
            let d = point - c
            let hx = max((x1 - x0) / 2, 0), hy = max((y1 - y0) / 2, 0)
            let tx = abs(d.x) > 1e-6 ? hx / abs(d.x) : .infinity
            let ty = abs(d.y) > 1e-6 ? hy / abs(d.y) : .infinity
            return (c + d * min(min(tx, ty), 1), true)
        }
    }

    public func contains(_ point: Vec2) -> Bool { !clamp(point).clamped }
}

/// Which parts of a zone a player has seen: a grid of `cells` x `cells` over the zone's bounds
/// (fog of war on the world map), one bit each, row by row from the north-west corner.
public struct MapFog: Codable, Equatable, Sendable {
    public var cells: Int
    public var bits: [UInt8]

    public init(cells: Int = 32) {
        self.cells = min(max(cells, 1), 256)
        bits = [UInt8](repeating: 0, count: (self.cells * self.cells + 7) / 8)
    }

    public func isDiscovered(_ x: Int, _ y: Int) -> Bool {
        guard x >= 0, y >= 0, x < cells, y < cells else { return false }
        let i = y * cells + x
        return bits.indices.contains(i >> 3) && bits[i >> 3] & (1 << UInt8(i & 7)) != 0
    }

    /// Marks a cell; returns whether it was new.
    @discardableResult
    public mutating func discover(_ x: Int, _ y: Int) -> Bool {
        guard x >= 0, y >= 0, x < cells, y < cells else { return false }
        let i = y * cells + x
        if bits.count < (cells * cells + 7) / 8 { bits += [UInt8](repeating: 0, count: (cells * cells + 7) / 8 - bits.count) }
        let mask = UInt8(1 << UInt8(i & 7))
        guard bits[i >> 3] & mask == 0 else { return false }
        bits[i >> 3] |= mask
        return true
    }

    /// Reveals every cell within `radius` meters of `position` (x, z) on a zone of `bounds`;
    /// returns how many were new.
    @discardableResult
    public mutating func reveal(around position: Vec2, radius: Float, bounds: MapBounds) -> Int {
        guard bounds.isValid else { return 0 }
        let cw = bounds.width / Float(cells), ch = bounds.depth / Float(cells)
        let x0 = Int(((position.x - radius - bounds.minX) / cw).rounded(.down)), x1 = Int(((position.x + radius - bounds.minX) / cw).rounded(.down))
        let y0 = Int(((position.y - radius - bounds.minZ) / ch).rounded(.down)), y1 = Int(((position.y + radius - bounds.minZ) / ch).rounded(.down))
        var added = 0
        guard x1 >= 0, y1 >= 0, x0 < cells, y0 < cells else { return 0 }
        for y in max(y0, 0)...min(y1, cells - 1) {
            for x in max(x0, 0)...min(x1, cells - 1) {
                // The cell's nearest point to the position.
                let nx = min(max(position.x, bounds.minX + Float(x) * cw), bounds.minX + Float(x + 1) * cw)
                let nz = min(max(position.y, bounds.minZ + Float(y) * ch), bounds.minZ + Float(y + 1) * ch)
                let dx = nx - position.x, dz = nz - position.y
                if dx * dx + dz * dz <= radius * radius, discover(x, y) { added += 1 }
            }
        }
        return added
    }

    /// The share of cells discovered, 0…1.
    public var fraction: Float {
        var count = 0
        for y in 0..<cells { for x in 0..<cells where isDiscovered(x, y) { count += 1 } }
        return Float(count) / Float(cells * cells)
    }

    public var isEmpty: Bool { bits.allSatisfy { $0 == 0 } }

    /// "cells:base64" (compact text for character records and the HUD's values).
    public var text: String { "\(cells):" + Data(bits).base64EncodedString() }

    public init?(text: String) {
        let parts = text.split(separator: ":", maxSplits: 1)
        guard parts.count == 2, let cells = Int(parts[0]), let data = Data(base64Encoded: String(parts[1])) else { return nil }
        self.init(cells: cells)
        let bytes = [UInt8](data)
        for i in 0..<min(bytes.count, bits.count) { bits[i] = bytes[i] }
    }

    private enum CodingKeys: String, CodingKey { case cells, data }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(cells: try c.decodeIfPresent(Int.self, forKey: .cells) ?? 32)
        if let text = try c.decodeIfPresent(String.self, forKey: .data), let data = Data(base64Encoded: text) {
            let bytes = [UInt8](data)
            for i in 0..<min(bytes.count, bits.count) { bits[i] = bytes[i] }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(cells, forKey: .cells)
        try c.encode(Data(bits).base64EncodedString(), forKey: .data)
    }
}
