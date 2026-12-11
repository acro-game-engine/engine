#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// The grid a streamed world is cut into (`.world` files, WorldStreamer.swift): square cells on
// the XZ plane, `cellSize` meters wide (default 256), cell (0, 0) starting at `origin`. Cells
// are grouped into square regions of `regionSize` cells, which are what the editor edits at
// once and what an export packs together (one asset pack per region, fetched as the player
// moves). Heights don't matter: a cell is a column.

/// A cell of a streamed world's grid, by column (`x`) and row (`z`). Encodes as `[x, z]`.
public struct WorldCell: Hashable, Comparable, Codable, Sendable, CustomStringConvertible {
    public var x: Int
    public var z: Int

    public init(_ x: Int, _ z: Int) {
        self.x = x
        self.z = z
    }

    public init(from decoder: any Decoder) throws {
        var container = try decoder.unkeyedContainer()
        x = try container.decode(Int.self)
        z = try container.decode(Int.self)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.unkeyedContainer()
        try container.encode(x)
        try container.encode(z)
    }

    /// Row by row, then column.
    public static func < (a: WorldCell, b: WorldCell) -> Bool { (a.z, a.x) < (b.z, b.x) }

    public var description: String { "\(x),\(z)" }

    /// "x_z" (negative numbers as "m3"), for file names.
    public var fileName: String {
        func part(_ v: Int) -> String { v < 0 ? "m\(-v)" : "\(v)" }
        return "\(part(x))_\(part(z))"
    }
}

/// How a world is cut into cells and regions. Every key is optional in files.
public struct WorldGridLayout: Equatable, Codable, Sendable {
    /// Meters per cell side (default 256).
    public var cellSize: Float
    /// Where cell (0, 0)'s lower corner is, on X and Z (default 0, 0).
    public var origin: Vec2
    /// Cells per region side (default 4: 1 km regions with 256 m cells).
    public var regionSize: Int

    public init(cellSize: Float = 256, origin: Vec2 = .zero, regionSize: Int = 4) {
        self.cellSize = cellSize
        self.origin = origin
        self.regionSize = regionSize
    }

    private enum CodingKeys: String, CodingKey { case cellSize, origin, regionSize }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WorldGridLayout()
        cellSize = try c.decodeIfPresent(Float.self, forKey: .cellSize) ?? d.cellSize
        origin = try c.decodeIfPresent(Vec2.self, forKey: .origin) ?? d.origin
        regionSize = try c.decodeIfPresent(Int.self, forKey: .regionSize) ?? d.regionSize
    }

    /// The cell size used for math (at least 1 m).
    var size: Float { max(cellSize, 1) }

    /// The cell `position` is over.
    public func cell(containing position: Vec3) -> WorldCell {
        WorldCell(Int(((position.x - origin.x) / size).rounded(.down)), Int(((position.z - origin.y) / size).rounded(.down)))
    }

    /// The lower (x, z) corner of `cell`.
    public func minCorner(of cell: WorldCell) -> Vec2 {
        Vec2(origin.x + Float(cell.x) * size, origin.y + Float(cell.z) * size)
    }

    /// The center of `cell` at height `y`.
    public func center(of cell: WorldCell, y: Float = 0) -> Vec3 {
        let corner = minCorner(of: cell)
        return Vec3(corner.x + size / 2, y, corner.y + size / 2)
    }

    /// The horizontal distance from `position` to the nearest point of `cell` (0 inside it).
    public func distance(from position: Vec3, to cell: WorldCell) -> Float {
        let corner = minCorner(of: cell)
        let dx = max(corner.x - position.x, 0, position.x - (corner.x + size))
        let dz = max(corner.y - position.z, 0, position.z - (corner.y + size))
        return (dx * dx + dz * dz).squareRoot()
    }

    /// Every cell some point of which is within `radius` of `position` (horizontally), row by row.
    public func cells(within radius: Float, of position: Vec3) -> [WorldCell] {
        let r = max(radius, 0)
        let low = cell(containing: Vec3(position.x - r, 0, position.z - r))
        let high = cell(containing: Vec3(position.x + r, 0, position.z + r))
        var cells: [WorldCell] = []
        for z in low.z...high.z {
            for x in low.x...high.x {
                let cell = WorldCell(x, z)
                if distance(from: position, to: cell) <= r { cells.append(cell) }
            }
        }
        return cells
    }

    /// The region `cell` belongs to (regions are `regionSize` cells square, region (0, 0) holds cell (0, 0)).
    public func region(of cell: WorldCell) -> WorldCell {
        let n = max(regionSize, 1)
        func floorDiv(_ a: Int, _ b: Int) -> Int { a >= 0 ? a / b : -((-a + b - 1) / b) }
        return WorldCell(floorDiv(cell.x, n), floorDiv(cell.z, n))
    }

    /// The cells of `region`, row by row.
    public func cells(inRegion region: WorldCell) -> [WorldCell] {
        let n = max(regionSize, 1)
        return (0..<n).flatMap { dz in (0..<n).map { dx in WorldCell(region.x * n + dx, region.z * n + dz) } }
    }
}
