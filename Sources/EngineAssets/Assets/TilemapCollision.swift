#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EnginePhysics
import EngineScene

// Collision built from a tilemap's tiles: each colliding layer's tiles become as few
// `Collider2D` shapes as possible. Solid (`full`) tiles are merged into rectangles (greedy: the
// widest run, then as many rows down as fit); other rectangular shapes (`top`, `bottom`, one-way
// platforms) merge along their row; ramps and polygons stay one convex shape per tile.

/// One merged collision shape, in the map's world space (bottom-left corner at the origin).
public struct TilemapColliderShape: Equatable, Sendable {
    public var name: String
    /// Where the shape's origin sits (the box center; the cell center for polygons).
    public var position: Vec2
    /// In the shape's own frame, which is turned by `angle`.
    public var shape: ColliderShape2D
    public var isOneWay: Bool
    /// The layer it came from.
    public var layer: String
    /// Cells it covers.
    public var cellCount: Int
    /// Radians about z (counterclockwise) the shape's entity is turned by: a one-way platform's
    /// side bodies land on is its local +y, so a turned or flipped one-way tile turns its shape
    /// (0 for every other shape, which is laid out in map space).
    public var angle: Float = 0

    /// The `Collider2D` for it (static unless the entity gets a `RigidBody2D`).
    public var collider: Collider2D { Collider2D(shape, isOneWay: isOneWay) }

    /// The shape entity's `Transform` with the map's bottom-left corner at `origin`.
    public func transform(at origin: Vec2 = .zero) -> Transform {
        Transform(position: Vec3(origin.x + position.x, origin.y + position.y, 0),
                  rotation: angle == 0 ? Quat.identity : Quat(angle: angle, axis: Vec3(0, 0, 1)))
    }
}

extension Tilemap {
    /// A rectangle within a cell in quarter-cell steps (0...4), y up.
    private struct QuarterRect: Hashable {
        var x0, y0, x1, y1: Int
        var oneWay: Bool
        /// A one-way rectangle's landing side in quarter turns clockwise from up (0 otherwise).
        var facing: Int = 0
        var spansWidth: Bool { x0 == 0 && x1 == 4 }
        var isFull: Bool { x0 == 0 && y0 == 0 && x1 == 4 && y1 == 4 && !oneWay }
    }

    /// Every collision shape of the map's colliding layers (see the notes at the top of this file).
    public func collisionShapes() -> [TilemapColliderShape] {
        var map = self
        map.normalize()
        var shapes: [TilemapColliderShape] = []
        let size = cellSize
        let w = cols, h = rowCount
        var info: [Int: TilemapTile] = [:]
        for tile in tileset.tiles where tile.collision != .none { info[tile.index] = tile }
        guard !info.isEmpty else { return [] }
        if isIsometric { return map.isometricShapes(info) }

        for (li, layer) in map.layers.enumerated() where layer.collision {
            var rects = [QuarterRect?](repeating: nil, count: w * h)
            var polygons: [(x: Int, y: Int, points: [Vec2])] = []
            for y in 0..<h {
                for x in 0..<w {
                    let cell = map.cell(layer: li, x: x, y: y)
                    guard !cell.isEmpty, let tile = info[cell.tile] else { continue }
                    let placed = tile.collision.outline(points: tile.points).map { cell.place($0) }
                    guard placed.count >= 3 else { continue }
                    if tile.collision.isRectangle {
                        let xs = placed.map(\.x), ys = placed.map(\.y)
                        func q(_ v: Float) -> Int { Int((v * 4).rounded()) }
                        rects[y * w + x] = QuarterRect(x0: q(xs.min()!), y0: q(ys.min()!), x1: q(xs.max()!), y1: q(ys.max()!), oneWay: tile.oneWay,
                                                       facing: tile.oneWay ? Self.facing(of: cell) : 0)
                    } else {
                        polygons.append((x, y, placed))
                    }
                }
            }

            func box(_ x0: Int, _ yTop: Int, _ x1: Int, _ yBottom: Int, _ r: QuarterRect, cells: Int, name: String) {
                // Cells x0...x1 (left to right), yTop...yBottom (rows, top to bottom); r gives the part of each cell.
                let left = Float(x0) * size.x + Float(r.x0) / 4 * size.x
                let right = Float(x1) * size.x + Float(r.x1) / 4 * size.x
                let bottom = Float(h - 1 - yBottom) * size.y + Float(r.y0) / 4 * size.y
                let top = Float(h - 1 - yTop) * size.y + Float(r.y1) / 4 * size.y
                guard right > left, top > bottom else { return }
                // A turned one-way box is laid out in its own frame (width and height swap on its side).
                let half = Vec2((right - left) / 2, (top - bottom) / 2)
                shapes.append(TilemapColliderShape(
                    name: name, position: Vec2((left + right) / 2, (bottom + top) / 2),
                    shape: .box(halfExtents: r.facing % 2 == 1 ? Vec2(half.y, half.x) : half), isOneWay: r.oneWay, layer: layer.name,
                    cellCount: cells, angle: Self.angle(facing: r.facing)))
            }

            // Solid tiles: greedy rectangles.
            var used = [Bool](repeating: false, count: w * h)
            func solid(_ x: Int, _ y: Int) -> Bool { !used[y * w + x] && rects[y * w + x]?.isFull == true }
            for y in 0..<h {
                var x = 0
                while x < w {
                    guard solid(x, y) else { x += 1; continue }
                    var x1 = x
                    while x1 + 1 < w && solid(x1 + 1, y) { x1 += 1 }
                    var y1 = y
                    while y1 + 1 < h && (x...x1).allSatisfy({ solid($0, y1 + 1) }) { y1 += 1 }
                    for yy in y...y1 { for xx in x...x1 { used[yy * w + xx] = true } }
                    box(x, y, x1, y1, QuarterRect(x0: 0, y0: 0, x1: 4, y1: 4, oneWay: false), cells: (x1 - x + 1) * (y1 - y + 1),
                        name: "\(layer.name) solid \(x)_\(y)")
                    x = x1 + 1
                }
            }

            // Other rectangles: runs along the row when they span the cell's width.
            for y in 0..<h {
                var x = 0
                while x < w {
                    guard !used[y * w + x], let r = rects[y * w + x] else { x += 1; continue }
                    var x1 = x
                    if r.spansWidth {
                        while x1 + 1 < w && !used[y * w + x1 + 1] && rects[y * w + x1 + 1] == r { x1 += 1 }
                    }
                    for xx in x...x1 { used[y * w + xx] = true }
                    box(x, y, x1, y, r, cells: x1 - x + 1, name: "\(layer.name) \(r.oneWay ? "platform" : "edge") \(x)_\(y)")
                    x = x1 + 1
                }
            }

            // Ramps and polygons: one convex shape per cell, around the cell's center.
            for p in polygons {
                let center = Vec2((Float(p.x) + 0.5) * size.x, (Float(h - 1 - p.y) + 0.5) * size.y)
                var points = p.points.map { Vec2(($0.x - 0.5) * size.x, ($0.y - 0.5) * size.y) }
                let cell = map.cell(layer: li, x: p.x, y: p.y)
                let oneWay = info[cell.tile]?.oneWay ?? false
                let angle = oneWay ? Self.angle(facing: Self.facing(of: cell)) : 0
                if angle != 0 {
                    // Into the turned frame: rotate by -angle.
                    let c = cos(angle), s = sin(angle)
                    points = points.map { Vec2(c * $0.x + s * $0.y, -s * $0.x + c * $0.y) }
                }
                shapes.append(TilemapColliderShape(name: "\(layer.name) shape \(p.x)_\(p.y)", position: center,
                                                   shape: .polygon(points: points), isOneWay: oneWay, layer: layer.name, cellCount: 1,
                                                   angle: angle))
            }
        }
        return shapes
    }

    /// Collision of an isometric map: each shape is laid out in the cell seen from above, so `full`
    /// is the whole diamond. Blocks of full tiles merge; `oneWay` means nothing without an up.
    private func isometricShapes(_ info: [Int: TilemapTile]) -> [TilemapColliderShape] {
        var shapes: [TilemapColliderShape] = []
        let w = cols, h = rowCount
        func add(_ points: [Vec2], center: Vec2, layer: String, cells: Int, name: String) {
            shapes.append(TilemapColliderShape(name: name, position: center, shape: .polygon(points: points.map { $0 - center }), isOneWay: false,
                                               layer: layer, cellCount: cells))
        }
        for (li, layer) in layers.enumerated() where layer.collision {
            var used = [Bool](repeating: false, count: w * h)
            func solid(_ x: Int, _ y: Int) -> Bool {
                let cell = self.cell(layer: li, x: x, y: y)
                return !used[y * w + x] && !cell.isEmpty && info[cell.tile]?.collision == .full
            }
            for y in 0..<h {
                for x in 0..<w {
                    if solid(x, y) {
                        var x1 = x, y1 = y
                        while x1 + 1 < w && solid(x1 + 1, y) { x1 += 1 }
                        while y1 + 1 < h && (x...x1).allSatisfy({ solid($0, y1 + 1) }) { y1 += 1 }
                        for yy in y...y1 { for xx in x...x1 { used[yy * w + xx] = true } }
                        let corners = outline(x, y, x1, y1)
                        add(corners.reversed(), center: (corners[0] + corners[2]) / 2, layer: layer.name, cells: (x1 - x + 1) * (y1 - y + 1),
                            name: "\(layer.name) solid \(x)_\(y)")
                    } else if !used[y * w + x] {
                        let cell = self.cell(layer: li, x: x, y: y)
                        guard !cell.isEmpty, let tile = info[cell.tile] else { continue }
                        let outline = tile.collision.outline(points: tile.points)
                        guard outline.count >= 3 else { continue }
                        let center = cellCenter(x: x, y: y)
                        let points = outline.map { p -> Vec2 in
                            // Flips mirror the picture on screen, so its shape too.
                            let d = gridPoint(Float(x) + p.x, Float(y) + 1 - p.y) - center
                            return center + Vec2(cell.flipX ? -d.x : d.x, cell.flipY ? -d.y : d.y)
                        }
                        add(points, center: center, layer: layer.name, cells: 1, name: "\(layer.name) shape \(x)_\(y)")
                    }
                }
            }
        }
        return shapes
    }

    /// Where a cell's tile's up side points after its flips and turns, in quarter turns clockwise.
    static func facing(of cell: TileCell) -> Int {
        let up = cell.place(Vec2(0.5, 1)) - cell.place(Vec2(0.5, 0))
        if up.y > 0.5 { return 0 }
        if up.x > 0.5 { return 1 }
        return up.y < -0.5 ? 2 : 3
    }

    /// The counterclockwise angle of `facing` quarter turns clockwise.
    static func angle(facing: Int) -> Float { facing == 0 ? 0 : -Float(facing) * .pi / 2 }
}

extension World {
    /// Spawns one static `Collider2D` entity per collision shape of `map`, with the map's
    /// bottom-left corner at `origin` (roots; parent them to move them with something). For a map
    /// without a placed prefab, whose `Collision` node does the same.
    @MainActor @discardableResult
    public func spawnTilemapColliders(_ map: Tilemap, at origin: Vec2 = .zero) -> [Entity] {
        map.collisionShapes().map { shape in
            spawn(shape.transform(at: origin), Name(shape.name), shape.collider)
        }
    }
}
