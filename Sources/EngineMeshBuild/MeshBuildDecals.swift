#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets
import EngineText

// Decals: numbers on a car door, hazard stripes, a logo, panel markings, drawn on other parts'
// surfaces as a thin conforming mesh.
//
// ```json
// {"name": "Number", "shape": "decal", "parent": "Door", "position": [0, 0.1, -0.05], "text": "27", "color": [1, 1, 1],
//  "decal": {"from": "front", "size": [0.3, 0.3]}}
// ```
//
// Why a shape (`shape: "decal"` with a `decal` object) rather than a field on the target: a decal
// is placed, named, selected, mirrored and repeated like any part, it can span several targets
// (`on`), and its look is the part's own look fields, so its material is made like any other
// part's. The `decal` object holds what would clash with part keys (its own `shape`, `size`
// across the projection, `from`).
//
// - Targets: the parts named in `on` (and their mirror / repeat copies), else the decal's parent,
//   else every other part with a mesh; their meshes as built (cuts included), in the decal's
//   space (`MeshBuild.attachingDecalTargets`, run with the sculpts' gathering).
// - Projection: from the decal's origin, along `-from` (from "front": toward +Z). The decal's
//   center lands on the first target surface facing it along that line (the origin may be in
//   front of the surface or inside the part). A grid `size` wide and high across the projection
//   (turned by `angle`) is cast the same way; each grid point lands on the first facing surface
//   within `depth` of the center's depth. Points that land on nothing, on surfaces turned more
//   than 80° away, or across a step deeper than the grid allows are dropped with their cells, so
//   the decal is clipped where its targets end. The grid is refined (8 to 64 cells along its
//   longer side) until no cell's middle is further from the surface than half the offset.
// - The mesh is the landed points moved `offset` (default 1 mm) off the surface along its normal,
//   with the targets' smooth normals, facing back toward the projector; UVs run 0-1 across the
//   decal (u to the reader's right, v down).
// - Its material (`MeshBuildImporter.decalMaterial`) is alpha blended (`cutout`: alpha tested),
//   with the part's color, opacity, roughness, metallic and glow. `text` (the part's `text`,
//   `font`, `align`, `lineSpacing`), `shape` circle and stripe and a `background` are painted
//   into a texture `resolution` pixels along the longer side; `texture` (an image with alpha,
//   such as a logo) is drawn as it is, tinted by `color` when one is set.
// - Spatial checks treat decals as surface detail: they are never floating, buried or hidden.

extension MeshBuildPart {
    /// What the tool docs say about cuts, text and decals (the editor's `meshBuild.docs` topic "hardSurface", EditorBuildersMesh/MeshBuildDocs.swift).
    public static let hardSurfaceDoc = """
        Hard-surface detail. Exact cuts: a child with blend "subtract" (or "intersect") of a mesh part (not a sculpt or \
        group) is cut out of it exactly (crisp edges, the part keeps its normals, UVs and look; the cut walls take the \
        cutter's look if it sets one, e.g. a dark color for vents); the cutter isn't drawn. Cutters are closed solids in the \
        part's space; mirror/repeat cutters make rows (vents, bolt holes); cuts apply in order. Use for panel lines, \
        recesses, vents, windows, grooves; use a sculpt for soft organic blends. Text: shape "text", text ("\\n" between \
        lines), height (cap height m, default 0.1), depth (m, default 0.02, centered on z=0; 0 = flat), bevel, align \
        left|center|right, lineSpacing, font (a .ttf/.otf under Assets/, default built-in); it reads from the front (-Z), \
        centered on the part's origin; as a subtract child it engraves. Decals: shape "decal" drawn on other parts' \
        surfaces: on (part names; default its parent), position = a point on or in front of the surface, decal {from \
        front|back|left|right|top|bottom or [x,y,z] (the side it is seen from, default front), size [w,h] m, angle deg, \
        shape rect|circle|stripe (hazard stripes; stripes count), background [r,g,b] (between stripes / around text; \
        default clear), offset m (default 0.001), depth m (reach), cutout true (hard edge)}; text/font for lettering \
        or texture for a logo; color, opacity, roughness as usual. Example: {"name":"Vent","shape":"box","parent":"Hull",\
        "size":[0.3,0.02,0.1],"position":[0,0.2,-0.5],"blend":"subtract","repeat":{"count":4,"offset":[0,0.05,0]}}, \
        {"name":"No","shape":"decal","parent":"Hull","position":[0,0.5,-0.5],"text":"07","color":[1,1,1],\
        "decal":{"size":[0.3,0.2]}}.
        """

    /// A decal's settings with defaults filled in.
    struct DecalSettings {
        var from: Vec3
        var width: Float
        var height: Float
        var angle: Float
        var offset: Float
        var depth: Float?
    }

    /// The decal's settings (warnings for values that can't be used).
    func decalSettings(warnings: inout [String]) -> DecalSettings {
        let d = decal ?? MeshBuildDecal()
        var from = Vec3(0, 0, -1)
        if let given = d.from {
            if let unit = given.unit { from = unit } else {
                warnings.append("decal from must be front, back, left, right, top, bottom or a direction [x, y, z]; front is used")
            }
        }
        var size = d.size ?? Vec2(0.2, 0.2)
        if !(size.x.isFinite && size.y.isFinite && size.x > 0 && size.y > 0) {
            warnings.append("decal size must be [width, height] in meters above 0; [0.2, 0.2] is used")
            size = Vec2(0.2, 0.2)
        }
        var offset = d.offset ?? 0.001
        if !offset.isFinite || offset < 0 {
            warnings.append("decal offset must be a number of meters ≥ 0; 0.001 is used")
            offset = 0.001
        }
        var depth = d.depth
        if let given = depth, !(given.isFinite && given > 0) {
            warnings.append("decal depth must be a number of meters above 0; half the decal's larger side is used")
            depth = nil
        }
        let angle = d.angle.map { $0.isFinite ? $0 : 0 } ?? 0
        return DecalSettings(from: from, width: size.x, height: size.y, angle: angle, offset: offset, depth: depth)
    }

    /// A `decal` part's mesh in its own space, landed on its `decalTargets` (see the notes at the
    /// top of this file). Nil, with a warning, when it lands on nothing.
    func decalGeometry(warnings: inout [String]) -> MeshGeometry? {
        warnings += decalContextWarnings
        let s = decalSettings(warnings: &warnings)
        if let shape = decal?.shape, shape != .rect, !(text ?? "").isEmpty || !texture.trimmingCharacters(in: .whitespaces).isEmpty {
            warnings.append("decal shape \(shape.rawValue) is ignored: the decal draws its \(!(text ?? "").isEmpty ? "text" : "texture")")
        }
        // The targets' triangles, with their smooth normals.
        var positions: [Vec3] = [], normals: [Vec3] = [], indices: [UInt32] = []
        for target in decalTargets {
            let base = UInt32(positions.count)
            positions += target.positions
            normals += target.normals
            indices += target.indices.map { $0 + base }
        }
        guard let bvh = MeshSurfaceBVH(positions: positions, indices: indices) else {
            warnings.append("the decal has nothing to land on: name parts with a mesh in on, or hang it from one")
            return nil
        }
        let dir = -s.from
        let upHint = abs(dir.y) > 0.99 ? Vec3(0, 0, 1) : Vec3(0, 1, 0)
        var up = normalize(upHint - dir * dot(upHint, dir))
        var right = cross(dir, up)
        if s.angle != 0 {
            let a = s.angle * .pi / 180
            (right, up) = (right * cosf(a) + up * sinf(a), up * cosf(a) - right * sinf(a))
        }
        // Rays start beyond the targets' box.
        let far = length(pointwiseMax(-bvh.lo, bvh.hi)) * 2 + s.width + s.height + 1
        let facing: (Int) -> Bool = { dot(bvh.normals[$0], dir) < -0.17 }  // within 80° of facing the projector
        guard let center = bvh.firstHit(from: -dir * far, direction: dir, maxDistance: far * 2, accept: facing) else {
            warnings.append("the decal's center lands on no surface facing it along its from direction; move it over its target "
                            + "(position is a point on or in front of the surface) or change from")
            return nil
        }
        let centerDepth = center.t - far
        let reach = s.depth ?? max(s.width, s.height) / 2
        let tolerance = max(s.offset * 0.5, 0.0002)
        // The smooth normal of a landed point (the triangle's corners' normals, barycentric).
        func smoothNormal(_ p: Vec3, _ t: Int) -> Vec3 {
            let tri = bvh.triangles[t]
            let (a, b, c) = bvh.corners(t)
            let n = bvh.normals[t]
            let area = dot(cross(b - a, c - a), n)
            guard area > 1e-14, Int(tri.z) < normals.count else { return n }
            let wa = dot(cross(c - b, p - b), n) / area, wb = dot(cross(a - c, p - c), n) / area
            let blended = normals[Int(tri.x)] * wa + normals[Int(tri.y)] * wb + normals[Int(tri.z)] * (1 - wa - wb)
            let l = length(blended)
            return l > 1e-6 && dot(blended, n) > 0 ? blended / l : n
        }
        struct Landed { var depth: Float; var point: Vec3; var triangle: Int }
        func land(_ u: Float, _ v: Float) -> Landed? {
            let g = right * ((u - 0.5) * s.width) + up * ((v - 0.5) * s.height)
            guard let hit = bvh.firstHit(from: g + dir * (centerDepth - reach), direction: dir, maxDistance: reach * 2, accept: facing) else {
                return nil
            }
            let depth = centerDepth - reach + hit.t
            return Landed(depth: depth, point: g + dir * depth, triangle: hit.triangle)
        }
        let longer = max(s.width, s.height)
        var cells = 8
        var grid: [[Landed?]] = []
        var nu = 1, nv = 1
        while true {
            nu = max(Int((Float(cells) * s.width / longer).rounded()), 1)
            nv = max(Int((Float(cells) * s.height / longer).rounded()), 1)
            grid = (0...nv).map { j in (0...nu).map { i in land(Float(i) / Float(nu), Float(j) / Float(nv)) } }
            guard cells < 64 else { break }
            // The largest gap between a cell's middle and the surface under it.
            var worst: Float = 0
            for j in 0..<nv {
                for i in 0..<nu {
                    guard let a = grid[j][i], let b = grid[j][i + 1], let c = grid[j + 1][i + 1], let d = grid[j + 1][i],
                          let m = land((Float(i) + 0.5) / Float(nu), (Float(j) + 0.5) / Float(nv)) else { continue }
                    worst = max(worst, abs((a.depth + b.depth + c.depth + d.depth) / 4 - m.depth))
                }
            }
            if worst <= tolerance { break }
            cells *= 2
        }
        // Cells across a step deeper than about 70° of slope are dropped.
        let cellSize = max(s.width / Float(nu), s.height / Float(nv))
        var g = MeshGeometry(vertices: [], indices: [])
        var vertexOf = [[Int32]](repeating: [Int32](repeating: -1, count: nu + 1), count: nv + 1)
        func vertex(_ i: Int, _ j: Int) -> UInt32 {
            if vertexOf[j][i] >= 0 { return UInt32(vertexOf[j][i]) }
            let l = grid[j][i]!
            let n = smoothNormal(l.point, l.triangle)
            let lift = bvh.normals[l.triangle]
            g.vertices.append(MeshVertex(position: l.point + lift * s.offset, normal: n, uv: Vec2(Float(i) / Float(nu), 1 - Float(j) / Float(nv))))
            vertexOf[j][i] = Int32(g.vertices.count - 1)
            return UInt32(g.vertices.count - 1)
        }
        for j in 0..<nv {
            for i in 0..<nu {
                let corners = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)]
                let landed = corners.filter { grid[$0.1][$0.0] != nil }
                guard landed.count >= 3 else { continue }
                let depths = landed.map { grid[$0.1][$0.0]!.depth }
                guard depths.max()! - depths.min()! <= cellSize * 3 else { continue }
                if landed.count == 4 {
                    let v = corners.map { vertex($0.0, $0.1) }
                    g.indices += [v[0], v[1], v[2], v[0], v[2], v[3]]
                } else {
                    let v = landed.map { vertex($0.0, $0.1) }
                    g.indices += [v[0], v[1], v[2]]
                }
            }
        }
        guard !g.indices.isEmpty else {
            warnings.append("the decal lands on no surface it can follow; move it over its target or make it smaller")
            return nil
        }
        return g
    }

    // MARK: Textures

    /// The decal's texture (RGBA, sRGB, rows top to bottom) when it paints text, a circle, stripes
    /// or a background; nil for a plain rect (or a `texture`), which needs none.
    func decalImage(warnings: inout [String]) -> Image? {
        let d = decal ?? MeshBuildDecal()
        let hasText = !(text ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let mark = d.shape ?? .rect
        guard hasText || mark != .rect || d.background != nil else { return nil }
        var ignored: [String] = []
        let s = decalSettings(warnings: &ignored)
        let longer = min(max(d.resolution ?? 256, 16), 2048)
        if let r = d.resolution, r != longer { warnings.append("decal resolution must be 16-2048 pixels; \(longer) is used") }
        let width = max(Int((Float(longer) * s.width / max(s.width, s.height)).rounded()), 4)
        let height = max(Int((Float(longer) * s.height / max(s.width, s.height)).rounded()), 4)
        var coverage = [Float](repeating: 0, count: width * height)
        if hasText {
            var textWarnings: [String] = []
            if let layout = textLayout(height: 1, warnings: &textWarnings) {
                // Fit the block into the decal with a small margin, centered.
                let extent = pointwiseMax(layout.hi - layout.lo, Vec2(1e-4, 1e-4))
                let scale = min(Float(width) * 0.92 / extent.x, Float(height) * 0.92 / extent.y)
                let middle = (layout.lo + layout.hi) / 2
                let contours = layout.glyphs.flatMap { $0 }.map { contour in
                    contour.map { Vec2(Float(width) / 2 + ($0.x - middle.x) * scale, Float(height) / 2 - ($0.y - middle.y) * scale) }
                }
                coverage = MeshBuildRaster.coverage(contours, width: width, height: height)
            }
            warnings += textWarnings
        } else {
            let stripes = max(d.stripes ?? 6, 1)
            let period = s.width / Float(stripes)
            let samples = 4
            for y in 0..<height {
                for x in 0..<width {
                    var covered = 0
                    for sy in 0..<samples {
                        for sx in 0..<samples {
                            // Meters across the decal: u right, v up from its bottom-left corner.
                            let u = (Float(x) + (Float(sx) + 0.5) / Float(samples)) / Float(width) * s.width
                            let v = (1 - (Float(y) + (Float(sy) + 0.5) / Float(samples)) / Float(height)) * s.height
                            let inside: Bool = switch mark {
                            case .rect: true
                            case .circle:
                                pow((u / s.width - 0.5) * 2, 2) + pow((v / s.height - 0.5) * 2, 2) <= 1
                            case .stripe:
                                Int(((u + v) / period).rounded(.down)) % 2 == 0
                            }
                            if inside { covered += 1 }
                        }
                    }
                    coverage[y * width + x] = Float(covered) / Float(samples * samples)
                }
            }
        }
        // Colors as sRGB bytes; the material's base color is white, so the texture is the color.
        func byte(_ x: Float) -> UInt8 { UInt8(min(max(x, 0), 1) * 255 + 0.5) }
        let ink = texture.trimmingCharacters(in: .whitespaces).isEmpty ? color : Vec3(1, 1, 1)
        let back = d.background
        var pixels = [UInt8](repeating: 0, count: width * height * 4)
        for i in 0..<(width * height) {
            let c = coverage[i]
            let rgb: Vec3, alpha: Float
            if let back {
                rgb = back + (ink - back) * c
                alpha = 1
            } else {
                rgb = ink  // the ink's color under transparent pixels too, so filtering doesn't darken the edges
                alpha = c
            }
            pixels[i * 4] = byte(rgb.x)
            pixels[i * 4 + 1] = byte(rgb.y)
            pixels[i * 4 + 2] = byte(rgb.z)
            pixels[i * 4 + 3] = byte(alpha)
        }
        return Image(width: width, height: height, pixels: pixels)
    }
}

// MARK: - Material

extension MeshBuildImporter {
    /// A decal part's material: alpha blended (or tested, `cutout`) with its painted texture, or
    /// its `texture` tinted by its color (white when the color is left at the default).
    static func decalMaterial(for part: MeshBuildPart, texture: AssetReference?, _ asset: inout ImportedAsset,
                              _ namer: inout SubAssetNamer, _ context: inout ImportContext) -> MaterialAsset {
        var material = Self.material(for: part, texture: texture)
        let opacity = min(max(part.opacity, 0), 1)
        var warnings: [String] = []
        if texture == nil, let image = part.decalImage(warnings: &warnings) {
            let id = namer.id(kind: "texture", name: "\(part.name) decal", index: 0)
            asset.add(id, name: "\(part.name) decal", .texture(TextureAsset(image: image, isSRGB: true)))
            material.texture = context.reference(id)
            material.baseColor = Vec4(1, 1, 1, opacity)
        } else if texture != nil, part.color == MeshBuildPart().color {
            material.baseColor = Vec4(1, 1, 1, opacity)
        }
        for warning in warnings { context.warn("part '\(part.name)': \(warning)") }
        material.uvScale = Vec2(1, 1)
        material.addressMode = .clampToEdge
        if part.decal?.cutout == true {
            material.alphaMode = .mask
            material.alphaCutoff = 0.5
        } else {
            material.alphaMode = .blend
        }
        return material
    }
}

// MARK: - Targets

extension MeshBuild {
    /// The build with every decal's targets resolved into its own space (`decalTargets`) and
    /// problems naming them in `decalContextWarnings` (see the notes at the top of this file).
    /// Called by `gatheringSculpts`, after the cuts, so every consumer of a build's meshes sees them.
    public func attachingDecalTargets(sources: [String]? = nil) -> MeshBuild {
        guard parts.contains(where: { $0.shape == .decal }) else { return self }
        var out = self
        var firstIndex: [String: Int] = [:]
        for (i, part) in parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        let sources = sources.flatMap { $0.count == parts.count ? $0 : nil }
        var matrices: [Int: Mat4] = [:]
        func world(_ i: Int, depth: Int = 0) -> Mat4 {
            if let m = matrices[i] { return m }
            var m = parts[i].transform.matrix
            if let p = firstIndex[parts[i].parent], p != i, depth < parts.count { m = world(p, depth: depth + 1) * m }
            matrices[i] = m
            return m
        }
        func apply(_ m: Mat4, _ p: Vec3, w: Float) -> Vec3 {
            let r = m * Vec4(p.x, p.y, p.z, w)
            return Vec3(r.x, r.y, r.z)
        }
        // Parts that draw nothing of their own (sculpt children, cutters) aren't targets.
        let drawn: Set<String> = {
            guard parts.contains(where: { !$0.sculptChildren.isEmpty || !$0.cutChildren.isEmpty }) else { return Set(parts.map(\.name)) }
            var hidden: Set<String> = []
            for part in parts {
                for child in part.sculptChildren + part.cutChildren { hidden.insert(child.part.name) }
            }
            return Set(parts.map(\.name)).subtracting(hidden)
        }()
        var meshes: [Int: MeshGeometry?] = [:]
        for (i, part) in parts.enumerated() where part.shape == .decal {
            var names = (part.on ?? []).map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
            var warnings: [String] = []
            var indices: [Int] = []
            if names.isEmpty {
                if let p = firstIndex[part.parent], p != i, parts[p].shape != .group, parts[p].shape != .decal {
                    names = [part.parent]
                } else {
                    indices = parts.indices.filter { $0 != i && drawn.contains(parts[$0].name) && ![.decal, .group, .foliage].contains(parts[$0].shape) }
                }
            }
            for name in names {
                guard let first = firstIndex[name] else {
                    warnings.append("on names '\(name)', which isn't a part")
                    continue
                }
                indices.append(first)
                if let sources { indices += parts.indices.filter { $0 != first && sources[$0] == name && parts[$0].name != name } }
            }
            let toPart = world(i).inverse
            var targets: [MeshBuildFoliageTarget] = []
            var used: Set<Int> = []
            for j in indices where used.insert(j).inserted {
                let target = parts[j]
                guard j != i, target.shape != .decal, target.shape != .group, target.shape != .foliage, drawn.contains(target.name) else {
                    if names.contains(target.name) {
                        warnings.append("a decal can't land on '\(target.name)' (\(j == i ? "itself" : "a \(target.shape.rawValue)"))")
                    }
                    continue
                }
                if meshes[j] == nil { meshes[j] = target.geometry() }
                guard let g = meshes[j] ?? nil, !g.indices.isEmpty else {
                    if names.contains(target.name) { warnings.append("'\(target.name)' has no mesh to land on") }
                    continue
                }
                let m = toPart * world(j)
                // A mirror copy's mesh is reflected by its reflection, which the decal undoes on its own mesh.
                let r = part.reflection
                var t = MeshBuildFoliageTarget(name: target.name)
                t.positions = g.vertices.map { apply(m, $0.position, w: 1) * r }
                t.normals = g.vertices.map { v in
                    let n = apply(m, v.normal, w: 0) * r
                    let l = length(n)
                    return l > 1e-9 ? n / l : n
                }
                t.indices = r.x * r.y * r.z < 0 ? Self.flippedWinding(g.indices) : g.indices
                targets.append(t)
            }
            out.parts[i].decalTargets = targets
            out.parts[i].decalContextWarnings = warnings
        }
        return out
    }

    static func flippedWinding(_ indices: [UInt32]) -> [UInt32] {
        var out = indices
        for t in stride(from: 0, to: out.count - 2, by: 3) { out.swapAt(t + 1, t + 2) }
        return out
    }

    /// Geometry warnings of cut parts, text and decals (which need the whole build: targets,
    /// cutters), each prefixed with its part; part of `sculptWarnings()`, what the tools report.
    func hardSurfaceWarnings(_ sculpting: MeshBuildSculpting) -> [String] {
        var warnings: [String] = []
        for (i, part) in sculpting.build.parts.enumerated() where !sculpting.sculpted.contains(i) {
            guard part.shape == .decal || !part.cutChildren.isEmpty else { continue }
            var produced: [String] = []
            _ = part.geometry(warnings: &produced)
            var base = part
            base.cutChildren = []
            let known = part.fieldWarnings + (part.shape == .decal ? [] : base.shapeWarnings)  // reported with the part itself
            warnings += produced.filter { !known.contains($0) }.map { "part '\(part.name)': \($0)" }
            if part.shape == .decal {
                var imageWarnings: [String] = []
                _ = part.decalImage(warnings: &imageWarnings)
                warnings += imageWarnings.filter { !produced.contains($0) }.map { "part '\(part.name)': \($0)" }
            }
        }
        return warnings
    }
}
