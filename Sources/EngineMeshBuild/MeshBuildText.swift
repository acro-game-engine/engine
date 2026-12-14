#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets
import EngineText

// The `text` shape: letters as solid geometry (labels, raised lettering, signs, and, as a cutter,
// engraved or stencilled text).
//
// ```json
// {"name": "Label", "shape": "text", "text": "CARGO\n07", "height": 0.08, "depth": 0.01, "align": "center", "bevel": 0.001}
// ```
//
// - Layout: `text` lines (split at "\n"; the two characters backslash, n work too) are set in
//   `font` (nil or "": the engine's built-in Inter Regular; else a .ttf / .otf file under Assets/)
//   with the font's advances and kerning. `height` is the cap height ("H"'s top) in meters,
//   `lineSpacing` multiplies the font's line spacing, `align` lines them up (left: they start at
//   the origin, center (default): centered on it, right: they end at it). Vertically the block is
//   centered on the origin, from the first line's cap height to the last line's baseline.
// - Orientation: the letters lie in the part's XY plane and read from the front of the model
//   (-Z, the engine's forward), so the first letter is at +X; rotate the part [0, 180, 0] to
//   face the back.
// - Geometry: each glyph's contours (curves flattened, steps from `segments`) are nested by
//   containment into outlines and holes, and each outline is an extrude with its holes
//   (MeshBuildProfileOptions.swift): `depth` meters deep, centered on z = 0 (default 0.02), with
//   `bevel` (and `chamfer`) rounding its front and back edges. `depth` 0 draws flat letters (one
//   face toward -Z, no inside: not usable as a cutter or sculpt child). `size` multiplies the
//   result, so leave it at [1, 1, 1].
// - As a cutter (`blend: "subtract"` under a mesh part, MeshBuildCuts.swift) it engraves the
//   letters; as a sculpt child it is the field of its mesh.
// - Text decals (MeshBuildDecals.swift) rasterize the same outlines into a texture.

// MARK: - Fonts

/// The fonts text parts use: the built-in Inter and project fonts by path under `Assets/`.
/// The importer registers a project font's bytes when it reads them (so a changed font file
/// reimports the model); other callers find it under `assetsFolder`.
public enum MeshBuildFonts {
    private static let lock = NSLock()
    nonisolated(unsafe) private static var fonts: [String: Font] = [:]
    nonisolated(unsafe) private static var builtIn: Font?
    nonisolated(unsafe) private static var folder: URL?

    /// The project's `Assets/` folder, where font paths are looked up when they weren't registered.
    public static var assetsFolder: URL? {
        get { lock.lock(); defer { lock.unlock() }; return folder }
        set { lock.lock(); folder = newValue; lock.unlock() }
    }

    /// Makes `data` the font at `path` (relative to `Assets/`); false when it isn't a font.
    @discardableResult
    public static func register(_ path: String, data: Data) -> Bool {
        guard let font = try? Font(data: [UInt8](data)) else { return false }
        lock.lock()
        fonts[normalized(path)] = font
        lock.unlock()
        return true
    }

    static func normalized(_ path: String) -> String {
        var p = path.trimmingCharacters(in: .whitespaces)
        if p.hasPrefix("Assets/") { p.removeFirst("Assets/".count) }
        return p
    }

    /// The font for a part's `font` field and a warning when it can't be used (Inter is then used).
    static func font(_ path: String?) -> (font: Font?, warning: String?) {
        let p = normalized(path ?? "")
        lock.lock()
        defer { lock.unlock() }
        if !p.isEmpty {
            if let font = fonts[p] { return (font, nil) }
            if let folder, let font = try? Font(contentsOf: folder.appendingPathComponent(p)) {
                fonts[p] = font
                return (font, nil)
            }
        }
        if builtIn == nil { builtIn = try? Font.bundledUI() }
        return (builtIn, p.isEmpty ? nil : "no font file '\(p)' under Assets/ (a .ttf or .otf); the built-in font is used")
    }
}

extension MeshBuildImporter {
    /// Reads the project fonts the file's parts name (as dependencies of the import) into `MeshBuildFonts`.
    static func registerFonts(_ file: MeshBuild, _ context: inout ImportContext) {
        var root = context.sourceURL
        for _ in context.assetPath.split(separator: "/") { root.deleteLastPathComponent() }
        MeshBuildFonts.assetsFolder = root
        let paths = Set(file.parts.compactMap(\.font).map(MeshBuildFonts.normalized).filter { !$0.isEmpty }).sorted()
        let up = String(repeating: "../", count: max(context.assetPath.split(separator: "/").count - 1, 0))
        for path in paths {
            if let data = try? context.readDependency(relativePath: up + path) { MeshBuildFonts.register(path, data: data) }
        }
    }
}

// MARK: - Layout

/// Text set in a font: glyph contours in meters, reading coordinates (x to the reader's right, y up).
struct MeshBuildTextLayout {
    /// Each drawn glyph's contours, in the font's winding.
    var glyphs: [[[Vec2]]] = []
    var lo = Vec2(repeating: .infinity)
    var hi = Vec2(repeating: -.infinity)
    /// Characters the font has no glyph for (left out).
    var missing: [Character] = []

    /// `text` with its cap height `height` (meters), lines spaced `lineSpacing` times the font's,
    /// lined up by `align` and centered vertically on the origin.
    init(_ text: String, font: Font, height: Float, align: MeshBuildTextAlign, lineSpacing: Float, curveSteps: Int) {
        let lines = text.replacingOccurrences(of: "\\n", with: "\n").split(separator: "\n", omittingEmptySubsequences: false)
        let scale = height / max(font.capHeight, 1e-3)
        let lineStep = font.lineHeight * lineSpacing
        var perLine: [(glyphs: [[[Vec2]]], width: Float)] = []
        for (k, line) in lines.enumerated() {
            var pen: Float = 0
            var previous: Font.Glyph = 0
            var glyphs: [[[Vec2]]] = []
            let baseline = -Float(k) * lineStep
            for character in line {
                guard let scalar = character.unicodeScalars.first else { continue }
                let glyph = font.glyph(for: scalar)
                if glyph == 0 {
                    if !character.isWhitespace && !missing.contains(character) { missing.append(character) }
                    if character.isWhitespace { pen += font.advance(of: font.glyph(for: " ")) }
                    previous = 0
                    continue
                }
                if previous != 0 { pen += font.kerning(previous, glyph) }
                let contours = font.outline(of: glyph, curveSteps: curveSteps).map(Self.simplified).filter { $0.count >= 3 }
                if !contours.isEmpty { glyphs.append(contours.map { $0.map { Vec2($0.x + pen, $0.y + baseline) } }) }
                pen += font.advance(of: glyph)
                previous = glyph
            }
            perLine.append((glyphs, pen))
        }
        let top = font.capHeight, bottom = -Float(max(lines.count - 1, 0)) * lineStep
        let middle = (top + bottom) / 2
        for line in perLine {
            let shift: Float = switch align {
            case .left: 0
            case .center: -line.width / 2
            case .right: -line.width
            }
            for glyph in line.glyphs {
                let placed = glyph.map { $0.map { Vec2(($0.x + shift) * scale, ($0.y - middle) * scale) } }
                for contour in placed {
                    for p in contour {
                        lo = pointwiseMin(lo, p)
                        hi = pointwiseMax(hi, p)
                    }
                }
                glyphs.append(placed)
            }
        }
    }

    /// One glyph's contours as outlines with their holes (nested by containment: a contour inside
    /// an even number of others is an outline, inside an odd number a hole of the smallest outline
    /// around it). Outlines counter-clockwise, holes clockwise.
    /// A contour without repeated points and corners within 0.002 em of the line through their
    /// neighbours: flattened curves that are nearly straight leave such points, and exact cuts would
    /// turn them into micron-thin slivers.
    static func simplified(_ contour: [Vec2]) -> [Vec2] {
        var points = contour
        var changed = true
        while changed && points.count > 3 {
            changed = false
            var i = 0
            while i < points.count && points.count > 3 {
                let n = points.count
                let a = points[(i + n - 1) % n], b = points[i], c = points[(i + 1) % n]
                let ac = c - a, ab = b - a, l = (ac * ac).sum().squareRoot(), ab2 = (ab * ab).sum()
                let off = l > 1e-9 ? abs(ac.x * ab.y - ac.y * ab.x) / l : ab2.squareRoot()
                if off < 0.002 || ab2 < 1e-12 {
                    points.remove(at: i)
                    changed = true
                } else {
                    i += 1
                }
            }
        }
        return points
    }

    static func shapes(_ contours: [[Vec2]]) -> [(outer: [Vec2], holes: [[Vec2]])] {
        let areas = contours.map { abs(MeshGeometry.doubleSignedArea($0)) }
        let usable = contours.indices.filter { contours[$0].count >= 3 && areas[$0] > 1e-12 }
        var containers: [Int: [Int]] = [:]
        for i in usable {
            containers[i] = usable.filter { j in
                j != i && areas[j] > areas[i] && MeshGeometry.pointInPolygon(contours[i][0], contours[j])
            }
        }
        var result: [(outer: [Vec2], holes: [[Vec2]])] = []
        var outerIndex: [Int: Int] = [:]
        func oriented(_ c: [Vec2], counterClockwise: Bool) -> [Vec2] {
            (MeshGeometry.doubleSignedArea(c) > 0) == counterClockwise ? c : c.reversed()
        }
        for i in usable where containers[i]!.count % 2 == 0 {
            outerIndex[i] = result.count
            result.append((oriented(contours[i], counterClockwise: true), []))
        }
        for i in usable where containers[i]!.count % 2 == 1 {
            // The smallest outline around it.
            guard let owner = containers[i]!.filter({ outerIndex[$0] != nil }).min(by: { areas[$0] < areas[$1] }),
                  let k = outerIndex[owner] else { continue }
            result[k].holes.append(oriented(contours[i], counterClockwise: false))
        }
        return result
    }
}

// MARK: - Geometry

extension MeshBuildPart {
    /// A `text` part's default cap height and depth, meters.
    public static let defaultTextHeight: Float = 0.1
    public static let defaultTextDepth: Float = 0.02

    /// Curve steps for glyph outlines from `segments` (24: 4 per curve).
    var glyphCurveSteps: Int { min(max(min(max(segments, 3), 128) / 6, 2), 12) }

    /// The text set in this part's font, or nil (with a warning) when there is nothing to draw.
    func textLayout(height: Float, warnings: inout [String]) -> MeshBuildTextLayout? {
        let string = text ?? ""
        guard !string.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            warnings.append("a \(shape.rawValue) part needs some text; nothing was built")
            return nil
        }
        let (loaded, fontWarning) = MeshBuildFonts.font(font)
        if let fontWarning { warnings.append(fontWarning) }
        guard let loaded else {
            warnings.append("the built-in font couldn't be loaded; nothing was built")
            return nil
        }
        let spacing = lineSpacing.map { $0.isFinite && $0 > 0 ? $0 : 1 } ?? 1
        let layout = MeshBuildTextLayout(string, font: loaded, height: height, align: align ?? .center, lineSpacing: spacing,
                                         curveSteps: glyphCurveSteps)
        if !layout.missing.isEmpty {
            warnings.append("the font has no letters for \(layout.missing.map { "'\($0)'" }.joined(separator: ", ")); they were left out")
        }
        return layout.glyphs.isEmpty ? nil : layout
    }

    /// A `text` part's mesh in its own space before `size` (see the notes at the top of this file).
    func textGeometry(warnings: inout [String]) -> MeshGeometry? {
        var h = height ?? Self.defaultTextHeight
        if !h.isFinite || h <= 0 {
            warnings.append("text height must be a number of meters above 0; \(Self.defaultTextHeight) is used")
            h = Self.defaultTextHeight
        }
        var d = depth ?? Self.defaultTextDepth
        if !d.isFinite || d < 0 {
            warnings.append("text depth must be a number of meters ≥ 0; \(Self.defaultTextDepth) is used")
            d = Self.defaultTextDepth
        }
        guard let layout = textLayout(height: h, warnings: &warnings) else { return nil }
        let bevel = bevel.map { $0.isFinite ? max($0, 0) : 0 } ?? 0
        let segments = min(max(segments, 3), 128)
        var g = MeshGeometry(vertices: [], indices: [])
        var glyphWarnings: [String] = []
        let size = pointwiseMax(layout.hi - layout.lo, Vec2(1e-6, 1e-6))
        for glyph in layout.glyphs {
            for shape in MeshBuildTextLayout.shapes(glyph) {
                if d == 0 {
                    // Flat: one face toward -Z. Mirroring x keeps reading order from the front and turns the
                    // counter-clockwise triangles to face -Z.
                    guard let triangles = MeshGeometry.triangulate(outer: shape.outer, holes: shape.holes) else { continue }
                    let points = ([shape.outer] + shape.holes).flatMap { $0 }
                    let base = UInt32(g.vertices.count)
                    for p in points {
                        let t = (p - layout.lo) / size
                        g.vertices.append(MeshVertex(position: Vec3(-p.x, p.y, 0), normal: Vec3(0, 0, -1), uv: Vec2(t.x, 1 - t.y)))
                    }
                    for (a, b, c) in triangles { g.indices += [base + UInt32(a), base + UInt32(b), base + UInt32(c)] }
                    continue
                }
                let mirror = { (c: [Vec2]) in c.map { Vec2(-$0.x, $0.y) } }
                var produced: [String] = []
                let built = bevel > 0
                    ? MeshGeometry.extrude(profile: mirror(shape.outer), holes: shape.holes.map(mirror), depth: d, bevel: bevel,
                                           chamfer: chamfer ?? false, segments: segments, warnings: &produced)
                    : shape.holes.isEmpty
                        ? MeshGeometry.extrude(profile: mirror(shape.outer), depth: d, warnings: &produced)
                        : MeshGeometry.extrude(profile: mirror(shape.outer), holes: shape.holes.map(mirror), depth: d, bevel: 0,
                                               chamfer: false, segments: segments, warnings: &produced)
                for w in produced where !glyphWarnings.contains(w) { glyphWarnings.append(w) }
                guard let piece = built else { continue }
                let base = UInt32(g.vertices.count)
                g.vertices += piece.vertices
                g.indices += piece.indices.map { $0 + base }
            }
        }
        warnings += glyphWarnings.map { "a letter's outline: \($0)" }
        guard !g.indices.isEmpty else {
            warnings.append("the text's letters couldn't be built; nothing was built")
            return nil
        }
        return g
    }

    /// Cheap checks of the text and decal fields on this part alone.
    var hardSurfaceFieldWarnings: [String] {
        var warnings: [String] = []
        let usesText = shape == .text || shape == .decal
        if text != nil, !usesText { warnings.append("text is only used by text and decal parts; this \(shape.rawValue) ignores it") }
        if font != nil, !usesText { warnings.append("font is only used by text and decal parts; this \(shape.rawValue) ignores it") }
        let textOnly = [("height", height != nil), ("depth", depth != nil)].filter(\.1).map(\.0)
        if !textOnly.isEmpty, shape != .text {
            warnings.append("\(textOnly.joined(separator: " and ")) \(textOnly.count == 1 ? "is" : "are") only used by text parts; this \(shape.rawValue) ignores \(textOnly.count == 1 ? "it" : "them")")
        }
        if (align != nil || lineSpacing != nil), !usesText {
            warnings.append("align and lineSpacing are only used by text and decal parts; this \(shape.rawValue) ignores them")
        }
        if decal != nil, shape != .decal { warnings.append("decal settings are only used by decal parts; this \(shape.rawValue) ignores them") }
        return warnings
    }
}

// MARK: - Rasterizing

/// Coverage of filled polygons on a pixel grid, for decal textures (MeshBuildDecals.swift).
enum MeshBuildRaster {
    /// Per pixel (rows top to bottom), how much of it the contours cover (nonzero winding),
    /// 0...1: four sub-rows per pixel, exact spans across. Contours are in pixels, y down.
    static func coverage(_ contours: [[Vec2]], width: Int, height: Int) -> [Float] {
        var result = [Float](repeating: 0, count: width * height)
        var edges: [(a: Vec2, b: Vec2)] = []
        for c in contours where c.count >= 3 {
            for i in c.indices {
                let a = c[i], b = c[(i + 1) % c.count]
                if a.y != b.y { edges.append((a, b)) }
            }
        }
        guard !edges.isEmpty else { return result }
        // Edges by the rows they span.
        var byRow = [[Int]](repeating: [], count: height)
        for (k, e) in edges.enumerated() {
            let y0 = max(Int(min(e.a.y, e.b.y).rounded(.down)), 0), y1 = min(Int(max(e.a.y, e.b.y).rounded(.down)), height - 1)
            guard y0 <= y1 else { continue }
            for y in y0...y1 { byRow[y].append(k) }
        }
        let sub = 4
        var crossings: [(x: Float, w: Int)] = []
        for row in 0..<height {
            for s in 0..<sub {
                let y = Float(row) + (Float(s) + 0.5) / Float(sub)
                crossings.removeAll(keepingCapacity: true)
                for k in byRow[row] {
                    let (a, b) = edges[k]
                    guard (a.y <= y && y < b.y) || (b.y <= y && y < a.y) else { continue }
                    let x = a.x + (y - a.y) * (b.x - a.x) / (b.y - a.y)
                    crossings.append((x, b.y > a.y ? 1 : -1))
                }
                guard !crossings.isEmpty else { continue }
                crossings.sort { $0.x < $1.x }
                var winding = 0
                for k in 0..<crossings.count - 1 {
                    winding += crossings[k].w
                    guard winding != 0 else { continue }
                    let x0 = max(crossings[k].x, 0), x1 = min(crossings[k + 1].x, Float(width))
                    guard x1 > x0 else { continue }
                    var px = Int(x0)
                    while px < width, Float(px) < x1 {
                        let overlap = min(x1, Float(px + 1)) - max(x0, Float(px))
                        if overlap > 0 { result[row * width + px] += overlap / Float(sub) }
                        px += 1
                    }
                }
            }
        }
        for i in result.indices { result[i] = min(result[i], 1) }
        return result
    }
}
