#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// A generated test world for streaming (`world.generate`, the Demo's `world` scene, the streaming
// tests): rolling biomes of forest, meadow and villages on 256 m cells, made of built-in meshes
// (cube, cylinder, cone, sphere) with the default material and per-entity tints, so every cell
// draws instanced and needs no assets. Deterministic: the same seed and cell give the same
// entities on every machine (integer hashing only; positions are rounded to centimeters).
//
// Per cell: the "main" level (ground tile, trees as trunk + crown pairs, houses as body + roof
// pairs, a road along every fourth row), the "detail" level (bushes, rocks, fence posts) and a
// proxy (colored boxes summarizing the main level's trees and houses per 64 m block).

/// How `WorldGenerator` builds a test world. Every key is optional.
public struct WorldGeneratorSettings: Codable, Equatable, Sendable {
    /// "test" (the only kind so far).
    public var kind: String
    public var seed: Int
    /// Cells across (x) and deep (z) (default 16 x 16: 4 x 4 km with 256 m cells).
    public var cells: [Int]
    /// Scales how many things each cell holds (default 1: about 150 main and 120 detail entities).
    public var density: Float

    public init(kind: String = "test", seed: Int = 1, cells: [Int] = [16, 16], density: Float = 1) {
        self.kind = kind
        self.seed = seed
        self.cells = cells
        self.density = density
    }

    private enum CodingKeys: String, CodingKey { case kind, seed, cells, density }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WorldGeneratorSettings()
        kind = try c.decodeIfPresent(String.self, forKey: .kind) ?? d.kind
        seed = try c.decodeIfPresent(Int.self, forKey: .seed) ?? d.seed
        cells = try c.decodeIfPresent([Int].self, forKey: .cells) ?? d.cells
        density = try c.decodeIfPresent(Float.self, forKey: .density) ?? d.density
    }

    /// Cells across and deep, at least 1 each.
    public var size: (x: Int, z: Int) { (max(cells.first ?? 16, 1), max(cells.count > 1 ? cells[1] : cells.first ?? 16, 1)) }
}

/// Builds the test world. See the notes at the top of this file.
public enum WorldGenerator {
    /// What a generated cell is mostly.
    public enum Biome: String, Sendable { case forest, meadow, village }

    /// One entity: its parent's index in the cell (nil: a root) and its components.
    public typealias Entry = (parent: Int?, components: [any Component])

    // MARK: Randomness (integers only, so every platform agrees)

    static func hash(_ values: Int...) -> UInt64 {
        var h: UInt64 = 0x9E37_79B9_7F4A_7C15
        for v in values {
            h ^= UInt64(bitPattern: Int64(v)) &+ 0x9E37_79B9_7F4A_7C15 &+ (h << 6) &+ (h >> 2)
            h = (h ^ (h >> 33)) &* 0xFF51_AFD7_ED55_8CCD
            h = (h ^ (h >> 33)) &* 0xC4CE_B9FE_1A85_EC53
            h ^= h >> 33
        }
        return h
    }

    struct Random {
        var state: UInt64
        mutating func next() -> UInt64 {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            var z = state
            z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
            z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
            return z ^ (z >> 31)
        }
        /// 0 ..< 1 in steps of 1/65536.
        mutating func unit() -> Float { Float(next() >> 48) / 65536 }
        mutating func range(_ low: Float, _ high: Float) -> Float { low + (high - low) * unit() }
    }

    /// Smooth value noise in 0...1 over cells (`scale` cells per feature).
    static func noise(_ seed: Int, _ x: Float, _ z: Float) -> Float {
        let x0 = Int((x).rounded(.down)), z0 = Int((z).rounded(.down))
        let fx = x - Float(x0), fz = z - Float(z0)
        func corner(_ cx: Int, _ cz: Int) -> Float { Float(hash(seed, cx, cz) >> 48) / 65536 }
        let sx = fx * fx * (3 - 2 * fx), sz = fz * fz * (3 - 2 * fz)
        let a = corner(x0, z0) + (corner(x0 + 1, z0) - corner(x0, z0)) * sx
        let b = corner(x0, z0 + 1) + (corner(x0 + 1, z0 + 1) - corner(x0, z0 + 1)) * sx
        return a + (b - a) * sz
    }

    /// The biome of `cell`.
    public static func biome(_ cell: WorldCell, seed: Int) -> Biome {
        let n = noise(seed, Float(cell.x) / 3.5, Float(cell.z) / 3.5)
        return n < 0.42 ? .forest : n < 0.72 ? .meadow : .village
    }

    static func centimeters(_ v: Float) -> Float { (v * 100).rounded() / 100 }
    static func position(_ x: Float, _ y: Float, _ z: Float) -> Vec3 { Vec3(centimeters(x), centimeters(y), centimeters(z)) }

    static func renderer(_ mesh: MeshHandle, _ tint: Vec3, shadows: Bool = true) -> MeshRenderer {
        MeshRenderer(mesh: mesh, material: .default, tint: Vec3(centimeters(tint.x), centimeters(tint.y), centimeters(tint.z)),
                     castsShadows: shadows)
    }

    static let groundColors: [Biome: Vec3] = [.forest: Vec3(0.18, 0.3, 0.12), .meadow: Vec3(0.36, 0.48, 0.2), .village: Vec3(0.42, 0.44, 0.3)]
    static let roadColor = Vec3(0.45, 0.4, 0.32)

    // MARK: Cells

    /// The entities of `cell` at the detail level named `level` ("main" or "detail"; others are empty).
    public static func entities(_ cell: WorldCell, level: String, layout: WorldGridLayout, settings: WorldGeneratorSettings) -> [Entry] {
        let size = settings.size
        guard cell.x >= 0, cell.z >= 0, cell.x < size.x, cell.z < size.z else { return [] }
        let corner = layout.minCorner(of: cell), s = max(layout.cellSize, 1)
        let biome = biome(cell, seed: settings.seed)
        var random = Random(state: hash(settings.seed, cell.x, cell.z, level == "main" ? 1 : 2))
        var entries: [Entry] = []
        let density = max(settings.density, 0)
        // A road along every fourth row of cells (z), 8 m wide through the middle.
        let road = cell.z % 4 == 1
        func clearOfRoad(_ z: Float) -> Bool { !road || abs(z - (corner.y + s / 2)) > 9 }

        switch level {
        case "main":
            entries.append((nil, [Transform(position: position(corner.x + s / 2, -0.5, corner.y + s / 2), scale: Vec3(s, 1, s)),
                                  renderer(.cube, groundColors[biome]!, shadows: false)]))
            if road {
                entries.append((nil, [Transform(position: position(corner.x + s / 2, -0.45, corner.y + s / 2), scale: Vec3(s, 1, 8)),
                                      renderer(.cube, roadColor, shadows: false)]))
            }
            let trees = Int(Float(biome == .forest ? 70 : biome == .meadow ? 18 : 8) * density)
            for _ in 0..<trees {
                let x = corner.x + random.range(2, s - 2), z = corner.y + random.range(2, s - 2)
                guard clearOfRoad(z) else { continue }
                let height = random.range(5, 11), girth = random.range(0.35, 0.6)
                let conifer = random.unit() < (biome == .forest ? 0.6 : 0.3)
                let trunk = entries.count
                entries.append((nil, [Transform(position: position(x, height * 0.3, z), scale: Vec3(girth, height * 0.6, girth)),
                                      renderer(.cylinder, Vec3(0.3, 0.2, 0.12))]))
                let green = Vec3(random.range(0.08, 0.16), random.range(0.25, 0.4), random.range(0.06, 0.12))
                let crown = random.range(2.2, 3.6)
                // The crown is a child of the trunk (so cells have hierarchy), placed in the trunk's space.
                let local = conifer
                    ? Transform(position: Vec3(0, 0.75, 0), scale: Vec3(crown * 1.4 / girth, 0.9, crown * 1.4 / girth))
                    : Transform(position: Vec3(0, 0.62, 0), scale: Vec3(crown * 2 / girth, crown * 1.6 / (height * 0.6), crown * 2 / girth))
                entries.append((trunk, [local, renderer(conifer ? .cone : .sphere, green)]))
            }
            let houses = biome == .village ? Int(14 * density) : biome == .meadow ? Int(2 * density) : 0
            for _ in 0..<houses {
                let x = corner.x + random.range(12, s - 12), z = corner.y + random.range(12, s - 12)
                guard clearOfRoad(z) else { continue }
                let w = random.range(6, 11), d = random.range(6, 10), h = random.range(3.5, 6)
                let turn = random.unit() < 0.5 ? Quat.identity : Quat(angle: .pi / 2, axis: Vec3(0, 1, 0))
                let body = entries.count
                entries.append((nil, [Transform(position: position(x, h / 2, z), rotation: turn, scale: Vec3(w, h, d)),
                                      renderer(.cube, Vec3(random.range(0.6, 0.8), random.range(0.55, 0.7), random.range(0.45, 0.55)))]))
                entries.append((body, [Transform(position: Vec3(0, 0.5 + 0.25, 0), scale: Vec3(1.08, 0.5, 1.08)),
                                       renderer(.cone, Vec3(0.45, 0.16, 0.12))]))
            }
        case "detail":
            let count = Int(Float(biome == .forest ? 90 : biome == .meadow ? 120 : 60) * density)
            for i in 0..<count {
                let x = corner.x + random.range(1, s - 1), z = corner.y + random.range(1, s - 1)
                guard clearOfRoad(z) else { continue }
                let pick = random.unit()
                if biome == .village && i % 3 == 0 {
                    // Fence posts.
                    entries.append((nil, [Transform(position: position(x, 0.6, z), scale: Vec3(0.15, 1.2, 0.15)),
                                          renderer(.cube, Vec3(0.4, 0.3, 0.2))]))
                } else if pick < 0.55 {
                    let r = random.range(0.4, 1.0)
                    entries.append((nil, [Transform(position: position(x, r * 0.4, z), scale: Vec3(r * 1.6, r, r * 1.6)),
                                          renderer(.sphere, Vec3(random.range(0.1, 0.2), random.range(0.3, 0.45), random.range(0.08, 0.14)), shadows: false)]))
                } else {
                    let r = random.range(0.3, 1.2)
                    entries.append((nil, [Transform(position: position(x, r * 0.3, z), scale: Vec3(r * 1.3, r * 0.8, r)),
                                          renderer(.sphere, Vec3(0.45, 0.44, 0.42))]))
                }
            }
        default:
            break
        }
        return entries
    }

    /// `cell` at `level` as a prepared scene (any thread).
    public static func preparedScene(_ cell: WorldCell, level: String, layout: WorldGridLayout, settings: WorldGeneratorSettings) -> PreparedScene {
        PreparedScene(name: "\(cell.fileName).\(level)", entities: entities(cell, level: level, layout: layout, settings: settings))
    }

    /// Colored boxes summarizing `cell`'s main level: per 64 m block, one box around its trees
    /// (crown color, mean height) and one around its houses.
    public static func proxy(_ cell: WorldCell, layout: WorldGridLayout, settings: WorldGeneratorSettings) -> WorldCellProxy {
        let size = settings.size
        guard cell.x >= 0, cell.z >= 0, cell.x < size.x, cell.z < size.z else { return WorldCellProxy() }
        let biome = biome(cell, seed: settings.seed)
        let corner = layout.minCorner(of: cell), s = max(layout.cellSize, 1)
        var boxes = [WorldProxyBox(min: Vec3(corner.x, -1, corner.y), max: Vec3(corner.x + s, 0, corner.y + s), color: groundColors[biome]!)]
        // Trees and houses (roots of the main level) by block.
        struct Block { var low = Vec3(repeating: .infinity), high = Vec3(repeating: -.infinity), color = Vec3.zero, count = 0 }
        var trees: [Int: Block] = [:], houses: [Int: Block] = [:]
        let blocks = max(Int((s / 64).rounded()), 1), block = s / Float(blocks)
        let entries = entities(cell, level: "main", layout: layout, settings: settings)
        for (index, entry) in entries.enumerated() where entry.parent == nil && index > 0 {
            guard let t = entry.components.first as? Transform, let r = entry.components.last as? MeshRenderer, r.mesh != .cube || t.scale.y > 2 else { continue }
            let bx = min(Int((t.position.x - corner.x) / block), blocks - 1), bz = min(Int((t.position.z - corner.y) / block), blocks - 1)
            let key = bz * blocks + bx
            if r.mesh == .cylinder {
                // A tree: its crown is the next entry.
                let height = t.position.y / 0.3
                let crown = entries.indices.contains(index + 1) ? (entries[index + 1].components.last as? MeshRenderer)?.tint ?? Vec3(0.1, 0.3, 0.1) : Vec3(0.1, 0.3, 0.1)
                trees[key, default: Block()].low = pointwiseMin(trees[key, default: Block()].low, Vec3(t.position.x - 2.5, 0, t.position.z - 2.5))
                trees[key]!.high = pointwiseMax(trees[key]!.high, Vec3(t.position.x + 2.5, height * 0.85, t.position.z + 2.5))
                trees[key]!.color += crown
                trees[key]!.count += 1
            } else if r.mesh == .cube {
                houses[key, default: Block()].low = pointwiseMin(houses[key, default: Block()].low, Vec3(t.position.x - t.scale.x / 2, 0, t.position.z - t.scale.z / 2))
                houses[key]!.high = pointwiseMax(houses[key]!.high, Vec3(t.position.x + t.scale.x / 2, t.scale.y, t.position.z + t.scale.z / 2))
                houses[key]!.color += r.tint
                houses[key]!.count += 1
            }
        }
        for key in trees.keys.sorted() where trees[key]!.count >= 2 {
            let b = trees[key]!
            // A forest block reads as a lower, solid mass from afar.
            boxes.append(WorldProxyBox(min: b.low, max: Vec3(b.high.x, b.high.y * 0.8, b.high.z), color: b.color / Float(b.count)))
        }
        for key in houses.keys.sorted() {
            let b = houses[key]!
            boxes.append(WorldProxyBox(min: b.low, max: b.high, color: b.color / Float(b.count)))
        }
        return WorldCellProxy(boxes: boxes)
    }

    /// The entities that draw `proxy`'s boxes (one cube each, no shadows).
    public static func proxyEntities(_ proxy: WorldCellProxy) -> [Entry] {
        proxy.boxes.map { box in
            let size = pointwiseMax(box.max - box.min, Vec3(repeating: 0.01))
            return (nil, [Transform(position: (box.min + box.max) / 2, scale: size), MeshRenderer(mesh: .cube, material: .default, tint: box.color,
                                                                                                    castsShadows: false)] as [any Component])
        }
    }

    /// The world file for a generated world whose cell scenes are at `world.defaultScenePath`
    /// (`world.generate` writes them), proxies inline.
    public static func world(settings: WorldGeneratorSettings, layout: WorldGridLayout = WorldGridLayout(),
                             streaming: WorldStreamingSettings = WorldStreamingSettings(), worldPath: String) -> WorldAsset {
        var world = WorldAsset(layout: layout, streaming: streaming, generator: settings)
        let size = settings.size
        world.bounds = WorldBounds(min: WorldCell(0, 0), max: WorldCell(size.x - 1, size.z - 1))
        for z in 0..<size.z {
            for x in 0..<size.x {
                let cell = WorldCell(x, z)
                var entry = WorldCellEntry(cell: cell)
                for level in streaming.levels.map(\.name) where ["main", "detail"].contains(level) {
                    entry.levels[level] = [world.defaultScenePath(cell, level: level, worldPath: worldPath)]
                }
                entry.proxy = proxy(cell, layout: layout, settings: settings)
                world.cells.append(entry)
            }
        }
        return world
    }
}

/// Streams a generated world straight from `WorldGenerator`, without files: each cell is built
/// in its background job (the Demo's `world` scene, tests). With `throughFiles`, each cell is
/// also written as scene file bytes and decoded back in the job, which costs what loading a
/// cooked cell costs.
@MainActor
public final class WorldGeneratedCells: WorldCellSource {
    public let layout: WorldGridLayout
    public let settings: WorldGeneratorSettings
    public let levels: [String]
    public var throughFiles: Bool
    let types: ComponentTypeTable

    public init(layout: WorldGridLayout = WorldGridLayout(), settings: WorldGeneratorSettings = WorldGeneratorSettings(),
                levels: [String] = ["main", "detail"], throughFiles: Bool = true) {
        self.layout = layout
        self.settings = settings
        self.levels = levels
        self.throughFiles = throughFiles
        types = ComponentRegistry.snapshot()
    }

    public func content(for cell: WorldCell, level: Int) -> WorldCellRequest {
        let size = settings.size
        guard cell.x >= 0, cell.z >= 0, cell.x < size.x, cell.z < size.z else { return .none }
        let layout = layout, settings = settings, types = types, files = throughFiles
        if level == WorldStreamer.proxyLevel {
            return .load {
                WorldCellContent(scenes: [PreparedScene(name: "\(cell.fileName).proxy",
                                                        entities: WorldGenerator.proxyEntities(WorldGenerator.proxy(cell, layout: layout, settings: settings)))])
            }
        }
        guard levels.indices.contains(level) else { return .none }
        let name = levels[level]
        return .load {
            let scene = WorldGenerator.preparedScene(cell, level: name, layout: layout, settings: settings)
            guard files else { return WorldCellContent(scenes: [scene]) }
            return WorldCellContent(scenes: [try PreparedScene(scene.fileData(), types: types, name: scene.name)])
        }
    }
}
