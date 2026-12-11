#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Baking zone maps (ACRO_NEEDS 30): what a map is made from (`MapBakeSource`: the terrains placed
// in a scene, its paths, its buildings and water, its flight routes), the CPU renderer of the
// stylized look (height tints, hill shading, contour lines, water, roads and buildings) and of a
// shaded albedo (the realistic look without a GPU), and the tile pyramid. The editor's `map.bake`
// renders the realistic look on the GPU (a top-down orthographic view of the scene) and hands
// the image to `MapBaker.zone(…)` like the CPU looks.

/// What a zone map is baked from, in world space.
public struct MapBakeSource: Sendable {
    public struct TerrainPlacement: Sendable {
        public var terrain: Terrain
        /// Where the terrain's center is in the world (rotation and scale aren't applied).
        public var origin: Vec3
        public var name: String
        public init(terrain: Terrain, origin: Vec3 = .zero, name: String = "") {
            self.terrain = terrain
            self.origin = origin
            self.name = name
        }

        public var bounds: MapBounds {
            MapBounds(minX: origin.x - terrain.size.x / 2, minZ: origin.z - terrain.size.y / 2,
                      maxX: origin.x + terrain.size.x / 2, maxZ: origin.z + terrain.size.y / 2)
        }
    }

    /// A road, river, rail, wall or fence seen from above.
    public struct Stroke: Sendable {
        /// World x, z along the centerline.
        public var points: [Vec2]
        /// Meters across.
        public var width: Float
        public var kind: PathKind
        public var name: String
        public init(points: [Vec2], width: Float = 4, kind: PathKind = .road, name: String = "") {
            self.points = points
            self.width = width
            self.kind = kind
            self.name = name
        }
    }

    /// A building (or a pond) seen from above.
    public struct Footprint: Sendable {
        public var bounds: MapBounds
        /// Its top (meters).
        public var top: Float
        public var water: Bool
        public var name: String
        public init(bounds: MapBounds, top: Float = 0, water: Bool = false, name: String = "") {
            self.bounds = bounds
            self.top = top
            self.water = water
            self.name = name
        }
    }

    public var terrains: [TerrainPlacement] = []
    public var strokes: [Stroke] = []
    public var footprints: [Footprint] = []
    public var routes: [MapRoute] = []
    public var labels: [MapLabel] = []
    /// Ground below this height is water (nil: none).
    public var waterLevel: Float?
    /// Notes for the bake's warnings (what was skipped and why).
    public var notes: [String] = []

    public init(terrains: [TerrainPlacement] = [], strokes: [Stroke] = [], footprints: [Footprint] = [], routes: [MapRoute] = [],
                labels: [MapLabel] = [], waterLevel: Float? = nil) {
        self.terrains = terrains
        self.strokes = strokes
        self.footprints = footprints
        self.routes = routes
        self.labels = labels
        self.waterLevel = waterLevel
    }

    public var isEmpty: Bool { terrains.isEmpty && strokes.isEmpty && footprints.isEmpty }

    /// The square around everything (the terrains when there are any), padded by `padding` of its side.
    public func suggestedBounds(padding: Float = 0.02) -> MapBounds? {
        if let first = terrains.first {
            return terrains.dropFirst().reduce(first.bounds) { $0.union($1.bounds) }.squared(padding: 0)
        }
        var points: [Vec2] = strokes.flatMap(\.points)
        for f in footprints { points += [Vec2(f.bounds.minX, f.bounds.minZ), Vec2(f.bounds.maxX, f.bounds.maxZ)] }
        return MapBounds.around(points)?.squared(padding: padding)
    }

    /// The ground height at world (x, z): the highest terrain there (nil: no terrain).
    public func height(at p: Vec2) -> Float? {
        var best: Float?
        for t in terrains {
            let lx = p.x - t.origin.x, lz = p.y - t.origin.z
            guard abs(lx) <= t.terrain.size.x / 2 + 1e-3, abs(lz) <= t.terrain.size.y / 2 + 1e-3 else { continue }
            let h = t.terrain.heightAt(x: lx, z: lz) + t.origin.y
            best = max(best ?? h, h)
        }
        return best
    }

    /// The painted layers' color at world (x, z) (their flat colors blended by the splat; nil: no terrain).
    func layerColor(at p: Vec2) -> Vec3? {
        for t in terrains {
            let lx = p.x - t.origin.x, lz = p.y - t.origin.z
            guard abs(lx) <= t.terrain.size.x / 2 + 1e-3, abs(lz) <= t.terrain.size.y / 2 + 1e-3 else { continue }
            let layers = t.terrain.layers
            guard !layers.isEmpty else { return nil }
            var color = Vec3.zero, total: Float = 0
            for l in layers.indices {
                let w = t.terrain.weightAt(layer: l, x: lx, z: lz)
                guard w > 0.001 else { continue }
                color += layers[l].color * w
                total += w
            }
            return total > 0 ? color / total : layers[0].color
        }
        return nil
    }
}

/// Renders zone map images and tile pyramids (see MapBake.swift).
public enum MapBaker {
    /// The finest level's side in pixels.
    public static func finestSide(tileSize: Int, zooms: Int) -> Int { tileSize << max(zooms - 1, 0) }

    /// A zone map from `image` (the finest level, `finestSide` square; resampled if not).
    public static func zone(image: Image, bounds: MapBounds, tileSize: Int, zooms: Int, style: MapStyle, name: String, continent: String = "",
                            source: MapBakeSource? = nil, sourceText: String = "", discoveryCells: Int = 32) -> MapZone {
        var zone = MapZone(name: name, continent: continent, style: style, bounds: bounds, tileSize: tileSize, zooms: zooms,
                           discoveryCells: discoveryCells, source: sourceText, waterLevel: source?.waterLevel, labels: source?.labels ?? [],
                           routes: source?.routes ?? [])
        for (key, tile) in pyramid(image, tileSize: tileSize, zooms: zooms) { zone.setImage(tile, for: key) }
        return zone
    }

    /// Bakes `source` on the CPU in `style` (realistic: a shaded albedo; the editor renders the scene instead).
    public static func bake(_ source: MapBakeSource, bounds: MapBounds, tileSize: Int = 256, zooms: Int = 3, style: MapStyle = .stylized,
                            name: String, continent: String = "", sourceText: String = "", discoveryCells: Int = 32) -> MapZone {
        let side = finestSide(tileSize: tileSize, zooms: zooms)
        let image = style == .stylized ? renderStylized(source, bounds: bounds, side: side) : renderShaded(source, bounds: bounds, side: side)
        return zone(image: image, bounds: bounds, tileSize: tileSize, zooms: zooms, style: style, name: name, continent: continent,
                    source: source, sourceText: sourceText, discoveryCells: discoveryCells)
    }

    /// Every tile of every level: the finest cut from `image`, coarser ones halved from it.
    public static func pyramid(_ image: Image, tileSize: Int, zooms: Int) -> [MapTileKey: Image] {
        let side = finestSide(tileSize: tileSize, zooms: zooms)
        var level = image.width == side && image.height == side ? image : resample(image, to: side)
        var out: [MapTileKey: Image] = [:]
        for zoom in stride(from: zooms - 1, through: 0, by: -1) {
            let n = 1 << zoom
            for y in 0..<n {
                for x in 0..<n { out[MapTileKey(zoom: zoom, x: x, y: y)] = crop(level, x: x * tileSize, y: y * tileSize, size: tileSize) }
            }
            if zoom > 0 { level = halve(level) }
        }
        return out
    }

    static func crop(_ image: Image, x: Int, y: Int, size: Int) -> Image {
        var pixels = [UInt8](repeating: 0, count: size * size * 4)
        for row in 0..<size {
            let src = ((y + row) * image.width + x) * 4, dst = row * size * 4
            pixels.replaceSubrange(dst..<(dst + size * 4), with: image.pixels[src..<(src + size * 4)])
        }
        return Image(width: size, height: size, pixels: pixels)
    }

    /// A 2x box downsample.
    public static func halve(_ image: Image) -> Image {
        let w = max(image.width / 2, 1), h = max(image.height / 2, 1)
        var pixels = [UInt8](repeating: 0, count: w * h * 4)
        image.pixels.withUnsafeBufferPointer { src in
            for y in 0..<h {
                for x in 0..<w {
                    for c in 0..<4 {
                        let a = Int(src[((2 * y) * image.width + 2 * x) * 4 + c]), b = Int(src[((2 * y) * image.width + 2 * x + 1) * 4 + c])
                        let d = Int(src[((2 * y + 1) * image.width + 2 * x) * 4 + c]), e = Int(src[((2 * y + 1) * image.width + 2 * x + 1) * 4 + c])
                        pixels[(y * w + x) * 4 + c] = UInt8((a + b + d + e + 2) / 4)
                    }
                }
            }
        }
        return Image(width: w, height: h, pixels: pixels)
    }

    /// Bilinear resample to `side` x `side`.
    public static func resample(_ image: Image, to side: Int) -> Image {
        var pixels = [UInt8](repeating: 0, count: side * side * 4)
        let sx = Float(image.width) / Float(side), sy = Float(image.height) / Float(side)
        for y in 0..<side {
            let fy = max((Float(y) + 0.5) * sy - 0.5, 0)
            let y0 = min(Int(fy), image.height - 1), y1 = min(y0 + 1, image.height - 1), ty = fy - Float(y0)
            for x in 0..<side {
                let fx = max((Float(x) + 0.5) * sx - 0.5, 0)
                let x0 = min(Int(fx), image.width - 1), x1 = min(x0 + 1, image.width - 1), tx = fx - Float(x0)
                for c in 0..<4 {
                    let a = Float(image.pixels[(y0 * image.width + x0) * 4 + c]), b = Float(image.pixels[(y0 * image.width + x1) * 4 + c])
                    let d = Float(image.pixels[(y1 * image.width + x0) * 4 + c]), e = Float(image.pixels[(y1 * image.width + x1) * 4 + c])
                    pixels[(y * side + x) * 4 + c] = UInt8(min(max((a * (1 - tx) + b * tx) * (1 - ty) + (d * (1 - tx) + e * tx) * ty + 0.5, 0), 255))
                }
            }
        }
        return Image(width: side, height: side, pixels: pixels)
    }

    // MARK: Looks

    /// The contour interval for a height range: about a dozen lines over it, at 1, 2, 5, 10, 20, 50 … m.
    public static func contourInterval(range: Float) -> Float {
        let raw = max(range, 1) / 12
        var step: Float = 1
        while true {
            for m: Float in [1, 2, 5] where step * m >= raw { return step * m }
            step *= 10
        }
    }

    /// A canvas of linear-ish RGB floats the looks paint into.
    struct Canvas {
        var side: Int
        var rgb: [Vec3]
        init(side: Int, fill: Vec3) {
            self.side = side
            rgb = [Vec3](repeating: fill, count: side * side)
        }

        func image() -> Image {
            var pixels = [UInt8](repeating: 255, count: side * side * 4)
            for i in 0..<(side * side) {
                let c = rgb[i]
                pixels[i * 4] = UInt8(min(max(c.x, 0), 1) * 255 + 0.5)
                pixels[i * 4 + 1] = UInt8(min(max(c.y, 0), 1) * 255 + 0.5)
                pixels[i * 4 + 2] = UInt8(min(max(c.z, 0), 1) * 255 + 0.5)
            }
            return Image(width: side, height: side, pixels: pixels)
        }

        /// Blends `color` over the pixels within `width` pixels of the polyline (antialiased), once per pixel.
        mutating func stroke(_ points: [Vec2], width: Float, color: Vec3, alpha: Float = 1, dash: Float = 0) {
            guard points.count >= 2, width > 0 else { return }
            var coverage: [Int: Float] = [:]
            let half = width / 2
            var walked: Float = 0
            for k in 0..<(points.count - 1) {
                let a = points[k], b = points[k + 1]
                let d = b - a
                let len2 = max((d * d).sum(), 1e-9)
                let segLen = len2.squareRoot()
                let x0 = max(Int((min(a.x, b.x) - half - 1).rounded(.down)), 0), x1 = min(Int((max(a.x, b.x) + half + 1).rounded(.up)), side - 1)
                let y0 = max(Int((min(a.y, b.y) - half - 1).rounded(.down)), 0), y1 = min(Int((max(a.y, b.y) + half + 1).rounded(.up)), side - 1)
                if x0 <= x1, y0 <= y1 {
                    for y in y0...y1 {
                        for x in x0...x1 {
                            let p = Vec2(Float(x) + 0.5, Float(y) + 0.5)
                            let t = min(max(((p - a) * d).sum() / len2, 0), 1)
                            if dash > 0, Int((walked + t * segLen) / dash) % 2 == 1 { continue }
                            let q = a + d * t
                            let dist = ((p - q) * (p - q)).sum().squareRoot()
                            let c = min(max(half + 0.5 - dist, 0), 1)
                            if c > 0 {
                                let i = y * side + x
                                coverage[i] = max(coverage[i] ?? 0, c)
                            }
                        }
                    }
                }
                walked += segLen
            }
            for (i, c) in coverage {
                let t = c * alpha
                rgb[i] = rgb[i] * (1 - t) + color * t
            }
        }

        mutating func fill(_ x0: Float, _ y0: Float, _ x1: Float, _ y1: Float, color: Vec3, alpha: Float = 1) {
            let ix0 = max(Int(x0.rounded(.down)), 0), ix1 = min(Int(x1.rounded(.up)), side) - 1
            let iy0 = max(Int(y0.rounded(.down)), 0), iy1 = min(Int(y1.rounded(.up)), side) - 1
            guard ix0 <= ix1, iy0 <= iy1 else { return }
            for y in iy0...iy1 {
                let cy = min(Float(y + 1), y1) - max(Float(y), y0)
                for x in ix0...ix1 {
                    let cx = min(Float(x + 1), x1) - max(Float(x), x0)
                    let t = min(max(cx, 0), 1) * min(max(cy, 0), 1) * alpha
                    rgb[y * side + x] = rgb[y * side + x] * (1 - t) + color * t
                }
            }
        }
    }

    /// Heights (nan: no terrain) and layer colors on the image's pixel grid.
    static func sampleGround(_ source: MapBakeSource, bounds: MapBounds, side: Int) -> (heights: [Float], colors: [Vec3?]) {
        var heights = [Float](repeating: .nan, count: side * side)
        var colors = [Vec3?](repeating: nil, count: side * side)
        guard !source.terrains.isEmpty else { return (heights, colors) }
        let mx = bounds.width / Float(side), mz = bounds.depth / Float(side)
        for y in 0..<side {
            for x in 0..<side {
                let p = Vec2(bounds.minX + (Float(x) + 0.5) * mx, bounds.minZ + (Float(y) + 0.5) * mz)
                if let h = source.height(at: p) {
                    heights[y * side + x] = h
                    colors[y * side + x] = source.layerColor(at: p)
                }
            }
        }
        return (heights, colors)
    }

    /// Lambert hill shading from the north-west (0…1) of the height grid at pixel (x, y).
    static func hillshade(_ heights: [Float], side: Int, x: Int, y: Int, metersPerPixel: Float, exaggeration: Float) -> Float {
        func h(_ px: Int, _ py: Int) -> Float {
            let v = heights[min(max(py, 0), side - 1) * side + min(max(px, 0), side - 1)]
            return v.isNaN ? heights[y * side + x] : v
        }
        let dx = (h(x + 1, y) - h(x - 1, y)) / (2 * metersPerPixel) * exaggeration
        let dz = (h(x, y + 1) - h(x, y - 1)) / (2 * metersPerPixel) * exaggeration
        let n = normalize(Vec3(-dx, 1, -dz))
        let light = normalize(Vec3(-1, 1.3, -1))
        return max(dot(n, light), 0)
    }

    static func mix(_ a: Vec3, _ b: Vec3, _ t: Float) -> Vec3 { a + (b - a) * min(max(t, 0), 1) }

    /// Hypsometric tints: lowland green, upland tan, high brown, snowy tops.
    static func heightTint(_ t: Float) -> Vec3 {
        let stops: [(Float, Vec3)] = [(0, Vec3(0.56, 0.68, 0.44)), (0.35, Vec3(0.72, 0.75, 0.50)), (0.6, Vec3(0.80, 0.72, 0.53)),
                                      (0.85, Vec3(0.68, 0.60, 0.50)), (1, Vec3(0.94, 0.93, 0.91))]
        let t = min(max(t, 0), 1)
        for k in 0..<(stops.count - 1) where t <= stops[k + 1].0 {
            return mix(stops[k].1, stops[k + 1].1, (t - stops[k].0) / (stops[k + 1].0 - stops[k].0))
        }
        return stops.last!.1
    }

    static let parchment = Vec3(0.90, 0.86, 0.76)
    static let shallowWater = Vec3(0.60, 0.79, 0.86)
    static let deepWater = Vec3(0.30, 0.52, 0.70)
    static let shoreLine = Vec3(0.24, 0.42, 0.58)

    /// The stylized look: height tints blended with the painted layers, hill shading, contour
    /// lines (every fifth darker), water below `waterLevel` with a shore line, then buildings,
    /// rivers, roads, rails, walls and fences.
    public static func renderStylized(_ source: MapBakeSource, bounds: MapBounds, side: Int) -> Image {
        let (heights, colors) = sampleGround(source, bounds: bounds, side: side)
        let water = source.waterLevel
        var canvas = Canvas(side: side, fill: water != nil ? deepWater : parchment)
        let land = heights.filter { !$0.isNaN && (water == nil || $0 >= water!) }
        let lo = land.min() ?? 0, hi = land.max() ?? 1
        let range = max(hi - lo, 1)
        let interval = contourInterval(range: range)
        let mpp = bounds.width / Float(side)
        let exaggeration: Float = max(1, min(40 / range, 4))
        for y in 0..<side {
            for x in 0..<side {
                let i = y * side + x
                let h = heights[i]
                guard !h.isNaN else { continue }
                if let water, h < water {
                    let depth = water - h
                    canvas.rgb[i] = mix(shallowWater, deepWater, depth / 6)
                    // Shore line where a neighbor is land.
                    for (nx, ny) in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] where nx >= 0 && ny >= 0 && nx < side && ny < side {
                        let n = heights[ny * side + nx]
                        if !n.isNaN, n >= water { canvas.rgb[i] = mix(canvas.rgb[i], shoreLine, 0.7); break }
                    }
                    continue
                }
                var color = heightTint((h - lo) / range)
                if let layer = colors[i] {
                    // Keep the painted layers' hue but calm them toward the map's palette.
                    let gray = (layer.x + layer.y + layer.z) / 3
                    color = mix(color, mix(Vec3(repeating: gray), layer, 0.75) * 1.1, 0.45)
                }
                let shade = hillshade(heights, side: side, x: x, y: y, metersPerPixel: mpp, exaggeration: exaggeration)
                color = color * (0.68 + 0.48 * shade)
                // Contours: where the band changes toward the right or below.
                let band = Int((h / interval).rounded(.down))
                var line = false
                for (nx, ny) in [(x + 1, y), (x, y + 1)] where nx < side && ny < side {
                    let n = heights[ny * side + nx]
                    if !n.isNaN, (water == nil || n >= water!), Int((n / interval).rounded(.down)) != band { line = true }
                }
                if line {
                    let major = ((band % 5) + 5) % 5 == 0 || ((band + 1) % 5 + 5) % 5 == 0
                    color = mix(color, Vec3(0.42, 0.30, 0.18), major ? 0.55 : 0.28)
                }
                // A faint paper grain.
                let grain = TerrainNoise.hash(x, y, 7) * 0.035 - 0.0175
                canvas.rgb[i] = color + Vec3(repeating: grain)
            }
        }
        paintFeatures(&canvas, source, bounds: bounds, side: side, stylized: true)
        return canvas.image()
    }

    /// The realistic look without a GPU: the painted layers' colors, hill shading and water.
    public static func renderShaded(_ source: MapBakeSource, bounds: MapBounds, side: Int) -> Image {
        let (heights, colors) = sampleGround(source, bounds: bounds, side: side)
        let water = source.waterLevel
        var canvas = Canvas(side: side, fill: water != nil ? deepWater * 0.8 : Vec3(0.2, 0.22, 0.2))
        let mpp = bounds.width / Float(side)
        for y in 0..<side {
            for x in 0..<side {
                let i = y * side + x
                let h = heights[i]
                guard !h.isNaN else { continue }
                if let water, h < water {
                    canvas.rgb[i] = mix(shallowWater * 0.85, deepWater * 0.8, (water - h) / 6)
                    continue
                }
                let shade = hillshade(heights, side: side, x: x, y: y, metersPerPixel: mpp, exaggeration: 1.5)
                canvas.rgb[i] = (colors[i] ?? Vec3(0.4, 0.45, 0.35)) * (0.45 + 0.7 * shade)
            }
        }
        paintFeatures(&canvas, source, bounds: bounds, side: side, stylized: false)
        return canvas.image()
    }

    /// Buildings, then rivers, roads, rails, walls and fences.
    static func paintFeatures(_ canvas: inout Canvas, _ source: MapBakeSource, bounds: MapBounds, side: Int, stylized: Bool) {
        let ppm = Float(side) / bounds.width
        func px(_ p: Vec2) -> Vec2 { Vec2((p.x - bounds.minX) * ppm, (p.y - bounds.minZ) * ppm) }
        for f in source.footprints {
            let a = px(Vec2(f.bounds.minX, f.bounds.minZ)), b = px(Vec2(f.bounds.maxX, f.bounds.maxZ))
            if f.water {
                canvas.fill(a.x, a.y, b.x, b.y, color: shallowWater)
                continue
            }
            let shadow = max(1, min(4, f.top * ppm * 0.15))
            canvas.fill(a.x + shadow, a.y + shadow, b.x + shadow, b.y + shadow, color: .zero, alpha: 0.28)
            canvas.fill(a.x, a.y, b.x, b.y, color: stylized ? Vec3(0.66, 0.52, 0.42) : Vec3(0.55, 0.47, 0.42))
            if stylized {
                let edge = max(1, ppm * 0.25)
                canvas.fill(a.x, a.y, b.x, a.y + edge, color: Vec3(0.36, 0.26, 0.2), alpha: 0.8)
                canvas.fill(a.x, b.y - edge, b.x, b.y, color: Vec3(0.36, 0.26, 0.2), alpha: 0.8)
                canvas.fill(a.x, a.y, a.x + edge, b.y, color: Vec3(0.36, 0.26, 0.2), alpha: 0.8)
                canvas.fill(b.x - edge, a.y, b.x, b.y, color: Vec3(0.36, 0.26, 0.2), alpha: 0.8)
            }
        }
        let order: [PathKind] = [.river, .custom, .road, .rail, .wall, .fence]
        for kind in order {
            for s in source.strokes where s.kind == kind {
                let points = s.points.map(px)
                let w = max(s.width * ppm, 1.5)
                switch kind {
                case .river:
                    canvas.stroke(points, width: w + 2, color: shoreLine, alpha: stylized ? 0.8 : 0.4)
                    canvas.stroke(points, width: w, color: shallowWater)
                case .road, .custom:
                    if stylized {
                        canvas.stroke(points, width: w + 2.5, color: Vec3(0.40, 0.30, 0.21))
                        canvas.stroke(points, width: max(w, 1.5), color: Vec3(0.97, 0.91, 0.72))
                    } else {
                        canvas.stroke(points, width: w, color: Vec3(0.55, 0.48, 0.38))
                    }
                case .rail:
                    canvas.stroke(points, width: max(w * 0.5, 2), color: Vec3(0.25, 0.24, 0.24))
                    if stylized { canvas.stroke(points, width: max(w * 0.25, 1), color: Vec3(0.9, 0.88, 0.84), dash: max(6, w * 2)) }
                case .wall:
                    canvas.stroke(points, width: max(w, 2), color: Vec3(0.33, 0.30, 0.28))
                case .fence:
                    canvas.stroke(points, width: max(w * 0.6, 1), color: Vec3(0.40, 0.30, 0.22), alpha: 0.75)
                case .cable:
                    break
                }
            }
        }
    }
}

// MARK: Gathering a scene

extension AssetDatabase {
    /// What a map of `world` is made from: every placed `.terrain` and `.path` (paths placed by an
    /// entity tagged `route`, `flightPath` or `taxi` become flight routes), building footprints
    /// (mesh entities 1.5 m tall or more that aren't units, terrains, paths or ground slabs),
    /// water (meshes named or tagged "water"), and `MapIcon` labels.
    public func mapBakeSource(world: World) -> MapBakeSource {
        var source = MapBakeSource()
        var excluded: Set<Entity> = []
        var instances: [(Entity, PrefabInstance)] = []
        world.query(PrefabInstance.self) { instances.append(($0, $1)) }
        for (entity, instance) in instances.sorted(by: { $0.0.index < $1.0.index }) {
            guard let path = self.path(of: instance.prefab.asset) else { continue }
            let m = world.worldMatrix(of: entity)
            let name = world.get(Name.self, for: entity)?.value ?? path
            if path.lowercased().hasSuffix(".terrain"), let terrain = terrain(of: instance.prefab.asset) {
                source.terrains.append(.init(terrain: terrain, origin: Vec3(m.c3.x, m.c3.y, m.c3.z), name: name))
                excluded.insert(entity)
            } else if path.lowercased().hasSuffix(".path"), let build = pathBuild(of: instance.prefab.asset) {
                excluded.insert(entity)
                var ground: Terrain?
                if build.terrain.isOn, let id = assetID(forTableValue: build.terrain.asset) { ground = terrain(of: id) }
                let points = build.samples(on: ground).map { s -> Vec2 in
                    let p = m * Vec4(s.position.x, s.position.y, s.position.z, 1)
                    return Vec2(p.x, p.z)
                }
                guard points.count >= 2 else { continue }
                let tags = Set(world.get(Tags.self, for: entity)?.tags.map { $0.lowercased() } ?? [])
                if !tags.isDisjoint(with: ["route", "flightpath", "flight", "taxi"]) {
                    source.routes.append(MapRoute(name: name, kind: "flight", points: Self.thinned(points, minSpacing: 4)))
                    continue
                }
                let width = build.profiles.filter { $0.shape == .flat || $0.shape == .box }.map { $0.width + 2 * abs($0.offset.x) }.max() ?? 2
                source.strokes.append(.init(points: points, width: width, kind: build.kind, name: name))
            }
        }
        func isExcluded(_ entity: Entity) -> Bool {
            var e: Entity? = entity
            while let current = e {
                if excluded.contains(current) || world.has(Health.self, for: current) { return true }
                e = world.parent(of: current)
            }
            return false
        }
        let zone = source.suggestedBounds()
        var meshBounds: [String: Bounds] = [:]
        var renderers: [(Entity, MeshRenderer)] = []
        world.query(MeshRenderer.self) { renderers.append(($0, $1)) }
        for (entity, renderer) in renderers where renderer.isVisible && !isExcluded(entity) {
            let key = renderer.mesh.key
            let local: Bounds
            if let cached = meshBounds[key] { local = cached } else {
                guard let geometry = renderer.mesh.assetReference.flatMap({ mesh($0) }) ?? MeshGeometry.builtin(renderer.mesh),
                      !geometry.vertices.isEmpty else { continue }
                local = geometry.bounds
                meshBounds[key] = local
            }
            let m = world.worldMatrix(of: entity)
            var corners: [Vec3] = []
            for sx: Float in [-1, 1] { for sy: Float in [-1, 1] { for sz: Float in [-1, 1] {
                let c = local.center + local.halfExtent * Vec3(sx, sy, sz)
                let p = m * Vec4(c.x, c.y, c.z, 1)
                corners.append(Vec3(p.x, p.y, p.z))
            } } }
            let lo = corners.reduce(corners[0]) { pointwiseMin($0, $1) }, hi = corners.reduce(corners[0]) { pointwiseMax($0, $1) }
            let rect = MapBounds(minX: lo.x, minZ: lo.z, maxX: hi.x, maxZ: hi.z)
            let name = world.get(Name.self, for: entity)?.value ?? ""
            let tags = Set(world.get(Tags.self, for: entity)?.tags.map { $0.lowercased() } ?? [])
            if name.lowercased().contains("water") || tags.contains("water") {
                source.footprints.append(.init(bounds: rect, top: hi.y, water: true, name: name))
                continue
            }
            let height = hi.y - lo.y
            guard height >= 1.5, rect.area >= 1 else { continue }
            // Ground slabs: very flat and wide, or a large share of the zone.
            if let zone, rect.area > zone.area * 0.2 { continue }
            if height < 0.05 * max(rect.width, rect.depth) { continue }
            source.footprints.append(.init(bounds: rect, top: hi.y, name: name))
        }
        var icons: [(Entity, MapIcon)] = []
        world.query(MapIcon.self) { icons.append(($0, $1)) }
        for (entity, icon) in icons where icon.kind == "label" {
            let text = icon.label.isEmpty ? world.get(Name.self, for: entity)?.value ?? "" : icon.label
            guard !text.isEmpty else { continue }
            source.labels.append(MapLabel(text: text, position: world.mapPosition(of: entity)))
        }
        return source
    }

    /// What a map of the `.terrain` asset `id` alone (centered at the origin) is made from, with
    /// the paths that follow it.
    public func mapBakeSource(terrain id: AssetID) -> MapBakeSource? {
        guard let terrain = terrain(of: id) else { return nil }
        var source = MapBakeSource(terrains: [.init(terrain: terrain, name: path(of: id) ?? "")])
        let terrainPath = path(of: id) ?? ""
        for record in allRecords where record.path.lowercased().hasSuffix(".path") {
            guard let build = pathBuild(of: record.id), build.terrain.isOn, assetID(forTableValue: build.terrain.asset) == id else { continue }
            let offset = build.terrain.offset
            let points = build.samples(on: terrain).map { Vec2($0.position.x - offset.x, $0.position.z - offset.z) }
            guard points.count >= 2 else { continue }
            let width = build.profiles.filter { $0.shape == .flat || $0.shape == .box }.map { $0.width + 2 * abs($0.offset.x) }.max() ?? 2
            source.strokes.append(.init(points: points, width: width, kind: build.kind, name: record.path))
        }
        _ = terrainPath
        return source
    }

    /// Drops points closer than `minSpacing` to the last kept one (routes stay small in the file).
    static func thinned(_ points: [Vec2], minSpacing: Float) -> [Vec2] {
        guard let first = points.first else { return [] }
        var out = [first]
        for p in points.dropFirst() {
            let d = p - out[out.count - 1]
            if (d * d).sum() >= minSpacing * minSpacing { out.append(p) }
        }
        if let last = points.last, out.last != last { out.append(last) }
        return out
    }
}
