#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// The isometric counterpart of `TilemapStarter`: 24 tiles of 32 x 32 pixels in 8 columns, standing
/// on 32 x 16 diamonds. `tilemap.new` writes it next to a new isometric map.
///
/// - Flat: 0 grass, 1 flowers, 2 dirt, 3 sand, 4 stone, 5 planks, 6 cobble, 7 dark stone,
///   8...11 water (animated, tag "water", collides).
/// - Standing (all collide): 12 grass block, 13 stone block, 14 brick wall, 15 crate, 16 tree,
///   17 bush, 18 rock, 19 pillar, 20 stone slab, 21 wood slab, 22 / 23 lamp (animated).
public enum TilemapStarterIsometric {
    public static let tileSize = 32
    public static let cellHeight = 16
    public static let columns = 8
    public static let count = 24

    public static var tiles: [TilemapTile] {
        let names = [12: "grass block", 13: "stone block", 14: "brick wall", 15: "crate", 16: "tree", 17: "bush", 18: "rock", 19: "pillar",
                     20: "stone slab", 21: "wood slab"]
        return [TilemapTile(index: 8, name: "water", collision: .full, tags: ["water"], animation: TilemapAnimation(frames: [8, 9, 10, 11], fps: 4))]
            + (12...21).map { TilemapTile(index: $0, name: names[$0] ?? "", collision: .full) }
            + [TilemapTile(index: 22, name: "lamp", collision: .full, animation: TilemapAnimation(frames: [22, 23], fps: 3))]
    }

    public static func tileset(imagePath path: String) -> TilemapTileset {
        TilemapTileset(source: .image(path: path), filter: "nearest", tiles: tiles)
    }

    /// The 256 x 96 tile set image.
    public static func image() -> Image {
        var p = Painter()
        let grass = (96, 170, 78), dirt = (150, 106, 68), stone = (140, 142, 152), wood = (172, 122, 72), brick = (166, 78, 58)
        p.tile = 0; p.flat(grass, speck: (112, 188, 90))
        p.tile = 1; p.flat(grass, speck: (112, 188, 90))
        for (x, y, c) in [(10, 23, (250, 220, 90)), (17, 20, (240, 240, 250)), (21, 25, (236, 120, 150)), (14, 27, (240, 240, 250))] {
            p.set(x, y, c); p.set(x + 1, y, c)
        }
        p.tile = 2; p.flat(dirt, speck: (170, 124, 82))
        p.tile = 3; p.flat((224, 200, 138), speck: (236, 216, 160))
        p.tile = 4; p.flat(stone, speck: (150, 152, 162), edge: (112, 114, 126))
        p.tile = 5; p.flat(wood, speck: (180, 130, 78)) { x, y in (x - 2 * y + 64) % 16 < 2 }
        p.tile = 6; p.flat((128, 124, 120), speck: (146, 142, 136)) { x, y in (x + 2 * y) % 16 < 2 || (x - 2 * y + 64) % 16 < 2 }
        p.tile = 7; p.flat((84, 82, 98), speck: (94, 92, 108), edge: (64, 62, 78))
        for f in 0..<4 {
            p.tile = 8 + f
            p.flat((52, 118, 200), speck: (60, 128, 208)) { x, y in (x + 2 * y + f * 8) % 32 < 3 && (x - 2 * y + 64) % 32 < 14 }
        }
        p.tile = 12; p.block(height: 16, top: grass, side: dirt)
        p.tile = 13; p.block(height: 16, top: (164, 166, 176), side: stone)
        p.tile = 14; p.block(height: 16, top: (186, 104, 80), side: brick) { x, y in y % 5 == 0 || (x + (y / 5 % 2) * 4) % 8 == 0 }
        p.tile = 15; p.block(height: 14, top: (196, 146, 90), side: wood) { x, y in y < 2 || y > 11 || x < 2 || x > 13 }
        p.tile = 16
        p.shade(radius: 8)
        for y in 14..<25 { for x in 14..<18 { p.set(x, y, x < 16 ? (128, 86, 50) : (98, 64, 38)) } }
        p.ball(x: 15.5, y: 9, rx: 11, ry: 9, (70, 146, 66))
        p.tile = 17; p.shade(radius: 11); p.ball(x: 15.5, y: 20, rx: 9, ry: 6.5, (84, 156, 72))
        p.tile = 18; p.shade(radius: 11); p.ball(x: 15.5, y: 21, rx: 9, ry: 5.5, (138, 138, 148))
        p.tile = 19
        p.shade(radius: 8)
        for y in 2..<26 {
            for x in 11..<21 { p.set(x, y, y < 5 || y > 22 ? (196, 194, 204) : x < 14 ? (184, 182, 194) : x < 18 ? (164, 162, 174) : (124, 122, 136)) }
        }
        p.tile = 20; p.block(height: 6, top: (164, 166, 176), side: stone)
        p.tile = 21; p.block(height: 6, top: (196, 146, 90), side: wood)
        for f in 0..<2 {
            p.tile = 22 + f
            p.shade(radius: 6)
            for y in 9..<25 { p.set(15, y, (76, 76, 90)); p.set(16, y, (54, 54, 66)) }
            p.ball(x: 15.5, y: 6, rx: 4.5, ry: 4.5, f == 0 ? (255, 214, 110) : (255, 190, 80))
        }
        return Image(width: columns * tileSize, height: count / columns * tileSize, pixels: p.pixels)
    }

    private typealias Color = (Int, Int, Int)

    /// Paints in tile pixels, (0, 0) the tile's top left; the diamond fills the bottom 16 rows.
    private struct Painter {
        var pixels = [UInt8](repeating: 0, count: columns * tileSize * (count / columns) * tileSize * 4)
        var tile = 0

        mutating func set(_ x: Int, _ y: Int, _ c: Color) {
            guard (0..<tileSize).contains(x), (0..<tileSize).contains(y) else { return }
            let i = ((tile / columns * tileSize + y) * columns * tileSize + tile % columns * tileSize + x) * 4
            for (k, v) in [c.0, c.1, c.2, 255].enumerated() { pixels[i + k] = UInt8(min(max(v, 0), 255)) }
        }

        /// Half the pixels across row `row` (0..<16) of the diamond. Neighbors fit without gaps or overlap.
        static func half(_ row: Int) -> Int { row < 8 ? 2 * row + 1 : 2 * (15 - row) + 1 }

        static func scaled(_ c: Color, _ f: Float) -> Color { (Int(Float(c.0) * f), Int(Float(c.1) * f), Int(Float(c.2) * f)) }

        /// The diamond, `lift` pixels up, speckled; darker (or `edge`) on its lower rim and where `line` says.
        mutating func flat(_ color: Color, speck: Color, edge: Color? = nil, lift: Int = 0, line: (Int, Int) -> Bool = { _, _ in false }) {
            for row in 0..<16 {
                let half = Self.half(row)
                for x in (16 - half)..<(16 + half) {
                    let rim = edge != nil && row >= 8 && (x < 18 - half || x >= 14 + half)
                    let noise = (x * 7 + row * 13 + (x * row) % 11) % 9
                    set(x, 16 + row - lift, rim ? edge! : line(x, row) ? Self.scaled(color, tile < 12 && tile > 7 ? 1.35 : 0.8) : noise == 0 ? speck : color)
                }
            }
        }

        /// A box standing on the diamond: a lit top, a left side and a darker right one. `line`
        /// darkens side pixels by (across 0..<16, down from the top).
        mutating func block(height: Int, top: Color, side: Color, line: (Int, Int) -> Bool = { _, _ in false }) {
            for x in 0..<32 {
                // The diamond's lowest row in this column.
                let bottom = (8..<16).last { x >= 16 - Self.half($0) && x < 16 + Self.half($0) } ?? 7
                for d in 0..<height {
                    let light: Float = (x < 16 ? 0.86 : 0.64) * (line(x % 16, d) ? 0.8 : 1)
                    set(x, 16 + bottom - height + 1 + d, Self.scaled(side, light))
                }
            }
            flat(top, speck: Self.scaled(top, 1.06), lift: height)
        }

        /// A dark patch on the ground around the cell's center.
        mutating func shade(radius: Float) {
            for y in 16..<32 {
                for x in 0..<32 {
                    let dx = (Float(x) - 15.5) / radius, dy = (Float(y) - 23.5) / (radius / 2)
                    if dx * dx + dy * dy < 1 { set(x, y, (58, 98, 56)) }
                }
            }
        }

        /// A round shape lit from the top left.
        mutating func ball(x cx: Float, y cy: Float, rx: Float, ry: Float, _ color: Color) {
            for y in 0..<32 {
                for x in 0..<32 {
                    let dx = (Float(x) - cx) / rx, dy = (Float(y) - cy) / ry
                    guard dx * dx + dy * dy < 1 else { continue }
                    let light = 1 - 0.28 * (dx + dy)
                    set(x, y, Self.scaled(color, light > 1.15 ? 1.2 : light > 0.9 ? 1 : 0.78))
                }
            }
        }
    }
}
