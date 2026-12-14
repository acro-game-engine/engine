#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets

// Painted colour variation: a part's `paint` strokes (`MeshBuildPaint`) break up its single
// colour the way an albedo map varies real skin (redder cheeks, nose and ears, a lighter
// forehead, darker nostrils and eye sockets, lips blending into the skin) or a stylized
// character's painted blush, without textures or UVs.
//
// ```json
// "paint": [
//   {"center": [0.04, 1.6, -0.08], "radius": [0.03, 0.025, 0.03], "color": [1, 0.86, 0.84], "mode": "multiply", "strength": 0.6},
//   {"points": [412, 413], "color": [0.55, 0.3, 0.28], "strength": 0.5}
// ]
// ```
//
// - A stroke reaches a soft spot (`center`, `radius` one number or [x, y, z], `falloff` the fading
//   outer part of the radius, smoothstep) in the part's space, or on a `cage` the cage `points` it
//   lists: their weight (1 at the listed points, 0 elsewhere) goes through the same subdivision
//   stencils as the points, so the colour fades smoothly over the neighbouring faces.
// - A welded mirrored cage paints both halves: point strokes through the weld (a point and its
//   mirror image are the same file point), spots reflected across each weld plane. Mirror copies
//   are reflected with their paint.
// - `mode` "mix" (default) turns the surface toward `color`; "multiply" multiplies it in (tone
//   independent: [1, 0.85, 0.85] reddens any skin alike). `roughness` scales the roughness.
//   Strokes apply in file order, each over the result of the ones before.
// - The result is the mesh's vertex paint (`VertexPaint`): a factor on the material's base colour
//   (mix: target / base colour, the base colour being what the part's material gets: the skin
//   tone for skin looks), so the lit, skin (mesh_skin_paint.frag) and texture looks all draw it.
//   Paint is computed per vertex before deformers, so it is as fine as the mesh: dense on cages
//   and curves, coarse on a plain box. Sculpts (their paint carries look blending), foliage and eyes ignore it.
// - Without `paint` nothing changes: no paint stream, the same mesh as before.

extension MeshBuildPart {
    /// What the tool docs say about paint (the editor's `meshBuild.docs` topic "looks", EditorBuildersMesh/MeshBuildDocs.swift).
    public static let paintDoc = """
        Paint (colour variation, no textures): any part except sculpt, foliage and eye parts takes `paint`, a list of strokes \
        applied in order: {"center":[x,y,z] (meters in the part's space, before deformers), "radius":r or [rx,ry,rz] \
        (default 0.05), "falloff":0-1 (default 1, the fading outer part of the radius), "color":[r,g,b] sRGB, \
        "strength":0-1 (default 1), "mode":"mix"|"multiply" (default mix: toward color; multiply: times color, tone \
        independent, e.g. [1,0.85,0.85] reddens), "roughness": factor (optional)}; on a cage, {"points":[i,...]} instead of \
        center paints cage points (fades over their neighbouring faces as the cage smooths). A welded mirrored cage paints \
        both halves. Works with every look, including skin and lips (it multiplies the skin tone). Keep skin paint subtle: \
        multiply strengths 0.3-0.7 with colours within 10-20% of white. Paint is per vertex, as fine as the mesh.
        """

    /// The part's paint strokes that do something (a colour, positive strength).
    var activePaint: [MeshBuildPaint] {
        guard paintable else { return [] }
        return (paint ?? []).filter { stroke in
            guard let c = stroke.color, c.x.isFinite, c.y.isFinite, c.z.isFinite else { return false }
            let s = stroke.strength ?? 1
            return s.isFinite && s > 0 && (stroke.center != nil || !(stroke.points ?? []).isEmpty)
        }
    }

    /// Whether the part's shape draws paint.
    public var paintable: Bool { shape != .sculpt && shape != .foliage && shape != .group && !isEyeball }

    /// Problems with `paint` (cheap: no mesh is built).
    var paintWarnings: [String] {
        guard let paint, !paint.isEmpty else { return [] }
        if !paintable { return ["paint is not drawn on \(isEyeball ? "eye" : shape.rawValue) parts; it is ignored"] }
        var warnings: [String] = []
        for (k, stroke) in paint.enumerated() {
            let name = "paint \(k + 1)"
            if stroke.color == nil { warnings.append("\(name) has no color; it does nothing") }
            if let mode = stroke.mode, MeshBuildPaintMode(mode) == nil {
                warnings.append("\(name): unknown mode '\(mode)'; modes: mix, multiply")
            }
            if let s = stroke.strength, !(s.isFinite && (0...1).contains(s)) { warnings.append("\(name): strength must be 0...1") }
            if let f = stroke.falloff, !(f.isFinite && (0...1).contains(f)) { warnings.append("\(name): falloff must be 0...1") }
            if let r = stroke.radius?.value, !(r.x > 0 && r.y > 0 && r.z > 0 && r.x.isFinite && r.y.isFinite && r.z.isFinite) {
                warnings.append("\(name): radius must be above 0")
            }
            if let r = stroke.roughness, !(r.isFinite && r >= 0) { warnings.append("\(name): roughness must be a factor ≥ 0") }
            let hasPoints = !(stroke.points ?? []).isEmpty
            if stroke.center == nil && !hasPoints { warnings.append("\(name) needs a center (a spot) or points (cage points)") }
            if stroke.center != nil && hasPoints { warnings.append("\(name) has both center and points; the points are used") }
            if hasPoints && shape != .cage { warnings.append("\(name): points only paint cage parts; use center and radius") }
            if hasPoints, shape == .cage, let count = fileCage?.points.count, let bad = stroke.points?.filter({ $0 < 0 || $0 >= count }),
               !bad.isEmpty {
                warnings.append("\(name): points \(MeshBuildCage.list(bad)) aren't points of the cage (0...\(count - 1)); they were ignored")
            }
        }
        return warnings
    }

    /// The colour (linear) the part's material starts from, which `mix` strokes divide by.
    var paintBaseColor: Vec3 {
        let defaults = MeshBuildPart()
        let texture = !self.texture.trimmingCharacters(in: .whitespaces).isEmpty
        if let surface = surfaceLook, surface == .skin || surface == .lips, color == defaults.color, !texture {
            return MeshBuildColor.linear(fromSRGB: skinTone.sRGB * (surface == .lips ? Vec3(0.9, 0.66, 0.66) : Vec3(1, 1, 1)))
        }
        return MeshBuildColor.linear(fromSRGB: color)
    }

    /// `geometry` (the part's shape before deformers and reflection) with its `paint` as vertex
    /// paint; unchanged without paint. `cage`: the cage mesh `geometry` came from, for point strokes.
    func applyingPaint(to geometry: MeshGeometry, cage: MeshBuildCageMesh?) -> MeshGeometry {
        let strokes = activePaint
        guard !strokes.isEmpty, !geometry.vertices.isEmpty else { return geometry }
        var g = geometry
        let base = paintBaseColor
        let safeBase = Vec3(max(base.x, 1e-4), max(base.y, 1e-4), max(base.z, 1e-4))
        var factor = [Vec3](repeating: Vec3(1, 1, 1), count: g.vertices.count)
        var rough = [Float](repeating: 1, count: g.vertices.count)
        let planes = shape == .cage ? cageWeldPlanes : []
        for stroke in strokes {
            let weights: [Float]
            if let points = stroke.points, !points.isEmpty {
                guard let cage, cage.vertexPoints.count == g.vertices.count else { continue }
                weights = Self.cageWeights(points, cage: cage)
            } else if let center = stroke.center {
                weights = Self.spotWeights(center: center, radius: stroke.radius?.value ?? Vec3(repeating: 0.05),
                                           falloff: stroke.falloff ?? 1, planes: planes, positions: g.vertices.map(\.position))
            } else {
                continue
            }
            let strength = min(max(stroke.strength ?? 1, 0), 1)
            let color = MeshBuildColor.linear(fromSRGB: pointwiseMax(stroke.color ?? Vec3(1, 1, 1), .zero))
            let mode = stroke.mode.flatMap(MeshBuildPaintMode.init) ?? .mix
            let target = mode == .mix ? color / safeBase : color
            let r = stroke.roughness.map { $0.isFinite ? max($0, 0) : 1 }
            for v in weights.indices {
                let w = weights[v] * strength
                guard w > 0 else { continue }
                switch mode {
                case .mix: factor[v] = factor[v] + (target - factor[v]) * w
                case .multiply: factor[v] = factor[v] * (Vec3(1, 1, 1) + (target - Vec3(1, 1, 1)) * w)
                }
                if let r { rough[v] += (rough[v] * r - rough[v]) * w }
            }
        }
        g.paint = factor.indices.map { VertexPaint(color: Vec4(factor[$0], 1), surface: Vec4(rough[$0], 1, 1, 0)) }
        return g
    }

    /// Each vertex's weight (0...1) of a spot: 1 inside (1 - falloff) of the radius, fading
    /// (smoothstep) to 0 at the radius; the largest of the spot and its images across `planes`.
    static func spotWeights(center: Vec3, radius: Vec3, falloff: Float, planes: [(normal: Vec3, offset: Float)],
                            positions: [Vec3]) -> [Float] {
        let r = Vec3(max(abs(radius.x), 1e-6), max(abs(radius.y), 1e-6), max(abs(radius.z), 1e-6))
        let inner = 1 - min(max(falloff.isFinite ? falloff : 1, 0), 1)
        var centers = [center]
        for plane in planes {
            centers += centers.map { $0 - plane.normal * (2 * (dot(plane.normal, $0) + plane.offset)) }
        }
        return positions.map { p in
            var best: Float = 0
            for c in centers {
                let d = length((p - c) / r)
                guard d < 1 else { continue }
                let t = inner >= 1 ? 0 : min(max((d - inner) / (1 - inner), 0), 1)  // falloff 0: a hard edge
                best = max(best, 1 - t * t * (3 - 2 * t))
            }
            return best
        }
    }

    /// Each vertex's weight (0...1) of the file's cage `points`: 1 at the listed points (and their
    /// mirror images), 0 at the others, smoothed through the cage's subdivision stencils.
    static func cageWeights(_ points: [Int], cage: MeshBuildCageMesh) -> [Float] {
        let listed = Set(points)
        var w = cage.pointSources.map { listed.contains($0.point) ? Vec3(1, 0, 0) : .zero }
        for stencil in cage.stencils { w = stencil.apply(w) }
        return cage.vertexPoints.map { min(max(w[Int($0)].x, 0), 1) }
    }
}

/// How a paint stroke combines with the surface.
public enum MeshBuildPaintMode: Sendable {
    case mix, multiply

    /// The mode `name` names ("mix", "multiply", a few aliases), nil if none.
    public init?(_ name: String) {
        switch name.lowercased().filter({ $0.isLetter }) {
        case "mix", "blend", "paint", "normal": self = .mix
        case "multiply", "mul", "tint": self = .multiply
        default: return nil
        }
    }
}
