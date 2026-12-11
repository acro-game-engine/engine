#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Game-ready sculpts: a sculpt's `simplify`, its detail levels and its `bake` low mesh, all
// decimations of the contoured surface (MeshBuildSimplify.swift) before its final vertices are
// made (`MeshBuildSculptor.assemble`), so normals split at the same 40° creases, looks split at the
// same cuts and blend bands keep their paint.
//
// - `simplify` (true, or {ratio | triangles, tolerance}): the drawn mesh. The tolerance (default a
//   quarter of a cell, about the meshing's own error) bounds how far any new edge or face lies from
//   the true surface (the sculpt's distance field), so flat carved faces fall to a few triangles while
//   curves, noise and sharp joints keep what they need.
// - Detail levels (the file's `lod`): levels 1 and 2 continue from the drawn mesh to 0.5% and 1.2% of
//   the sculpt's size (at least twice the tolerance before), about a pixel at the default switch
//   distances; vertices stay original ones, so occlusion, edge wear and paint carry over by position.
// - `bake` ({textureSize, ratio}): the drawn mesh is decimated to `ratio` of the triangles (never more
//   than 1% of the size off the surface), cut into texture charts (MeshBuildAtlas.swift) and given
//   their UVs; the full mesh rides along as `bakeSource` for the importer's bake (MeshBuildBake.swift).
//   Its detail levels decimate the low mesh further with chart boundaries kept, so they keep using
//   the same texture.

extension MeshBuildSculptor {
    /// What to do after contouring (see the notes at the top of this file).
    struct Reduction: Equatable {
        var simplify: MeshBuildSimplify?
        var bake: MeshBuildBake?
        var detailLevels = false

        var isActive: Bool { simplify != nil || bake != nil || detailLevels }
    }

    /// How far (degrees) a new face may turn from the true surface under it: the drawn mesh keeps its
    /// shading (noise bumps stay bumps), detail levels may be coarser, a bake's normals come from its texture.
    static let simplifyTurn: Float = 20
    static let levelTurn: Float = 35

    /// The sculpt's mesh decimated, baked and/or with detail levels; `full` is the contoured mesh.
    func reduced(_ full: MeshBuildSculptMesh, surface: Surface, owners: [Int32], weights: [VertexPaint]?, active: ActiveLists,
                 origin: Vec3, cell: Float, reduction: Reduction) -> MeshBuildSculptMesh? {
        let extent = hi - lo
        let longest = max(extent.x, max(extent.y, extent.z))
        // Tolerances are meters of the finished (scaled) mesh; the surface is in the sculpt's space.
        let toRaw = 1 / max(max(scale.x, max(scale.y, scale.z)), 1e-6)
        let size = longest / toRaw
        let gridCell = longest / Float(resolution) / toRaw
        let tolerance = reduction.simplify?.tolerance.flatMap { $0.isFinite && $0 > 0 ? $0 : nil } ?? gridCell * 0.25

        // Blend bands keep every vertex: their paint must stay as it was.
        var locked: [Bool] = []
        if let weights {
            locked = [Bool](repeating: false, count: surface.positions.count)
            for t in surface.triangles {
                for k in 0..<3 {
                    let a = Int(t[k]), b = Int(t[(k + 1) % 3])
                    if weights[a] != weights[b] { locked[a] = true; locked[b] = true }
                }
            }
        }
        let distance: (Vec3) -> Float = { p in
            let x = max(Int((p.x - origin.x) / cell), 0), y = max(Int((p.y - origin.y) / cell), 0), z = max(Int((p.z - origin.z) / cell), 0)
            return self.field(p, active: active.list(x, y, z))
        }
        let normalAt: (Vec3) -> Vec3 = { p in
            let x = max(Int((p.x - origin.x) / cell), 0), y = max(Int((p.y - origin.y) / cell), 0), z = max(Int((p.z - origin.z) / cell), 0)
            return self.normal(at: p, step: cell * 0.25, active: active.list(x, y, z))
        }
        var simplifier = MeshBuildSimplifier(positions: surface.positions, triangles: surface.triangles,
                                             classes: owners, locked: locked)
        let count = surface.triangles.count
        func target(_ s: MeshBuildSimplify) -> Int {
            if let triangles = s.triangles, triangles > 0 { return triangles }
            if let ratio = s.ratio, ratio.isFinite, ratio > 0 { return Int(Float(count) * min(ratio, 1)) }
            return 0
        }
        func made(_ triangles: [SIMD3<Int32>], _ classes: [Int32], charts: (charts: [MeshBuildAtlas.Chart], triangleCharts: [Int32])? = nil)
            -> MeshBuildSculptMesh? {
            let groups = owners.isEmpty ? [] : classes
            guard let g = assemble(positions: surface.positions, normals: surface.normals, triangles: triangles, groups: groups,
                                   weights: weights, charts: charts) else { return nil }
            return MeshBuildSculptMesh(geometry: g, triangleGroups: groups.isEmpty ? [] : groups.map { UInt16($0) }, groupCount: groupCount)
        }

        var result = full
        var current = tolerance
        if let simplify = reduction.simplify {
            simplifier.run(tolerance: tolerance * toRaw, target: target(simplify), distance: distance, normalAt: normalAt, turn: Self.simplifyTurn)
            let (t, c) = simplifier.result
            guard var m = made(t, c) else { return full }
            m.fullGeometry = full.geometry
            m.fullTriangleGroups = full.triangleGroups
            result = m
        }
        let levelTolerances: (Float) -> [Float] = { base in [max(base * 2, size * 0.005), max(base * 4, size * 0.012)] }

        if let bake = reduction.bake {
            let bakeTolerance = max(tolerance, size * 0.01)
            // Blend bands may thin out here (weights within 0.1 merge); the bake only needs their look.
            simplifier = MeshBuildSimplifier(positions: surface.positions, triangles: surface.triangles, classes: owners)
            simplifier.paint = weights
            simplifier.paintTolerance = 0.1
            simplifier.run(tolerance: bakeTolerance * toRaw, target: max(Int(Float(count) * bake.effectiveRatio), 12), distance: distance, normalAt: normalAt)
            current = bakeTolerance
            let (low, lowOwners) = simplifier.result
            let textureSize = bake.effectiveTextureSize
            let atlas = MeshBuildAtlas(positions: surface.positions, triangles: low, size: textureSize, padding: max(2, textureSize / 256))
            guard var baked = made(low, lowOwners, charts: (atlas.charts, atlas.triangleCharts)) else { return result }
            var source = full.geometry
            source.paint = nil
            baked.bakeSource = source
            baked.fullGeometry = full.geometry
            baked.fullTriangleGroups = full.triangleGroups
            baked.bakeRayDistance = bakeTolerance * 3 + gridCell
            if reduction.detailLevels {
                // Further decimated with chart boundaries kept (each chart's UVs are a function of position).
                let charts = Int32(atlas.charts.count)
                let classes = low.indices.map { (lowOwners.isEmpty ? 0 : lowOwners[$0]) * charts + atlas.triangleCharts[$0] }
                var further = MeshBuildSimplifier(positions: surface.positions, triangles: low, classes: classes)
                further.paint = weights
                further.paintTolerance = 0.1
                for levelTolerance in levelTolerances(current) {
                    further.run(tolerance: levelTolerance * toRaw, distance: distance, normalAt: normalAt)
                    let (t, c) = further.result
                    let levelOwners = c.map { $0 / charts }, levelCharts = c.map { $0 % charts }
                    if let m = made(t, owners.isEmpty ? [] : levelOwners, charts: (atlas.charts, levelCharts)) { baked.detailLevels.append(m) }
                }
            }
            return baked
        }

        if reduction.detailLevels {
            for levelTolerance in levelTolerances(current) {
                simplifier.run(tolerance: levelTolerance * toRaw, distance: distance, normalAt: normalAt, turn: Self.levelTurn)
                let (t, c) = simplifier.result
                if let m = made(t, c) { result.detailLevels.append(m) }
            }
        }
        return result
    }
}

extension MeshBuildPart {
    /// Problems with `simplify` and `bake` (cheap: nothing is built).
    var sculptReductionWarnings: [String] {
        var warnings: [String] = []
        if simplify != nil, shape != .sculpt { warnings.append("simplify is only used by sculpt parts; this \(shape.rawValue) ignores it") }
        if bake != nil, shape != .sculpt { warnings.append("bake is only used by sculpt parts; this \(shape.rawValue) ignores it") }
        if let simplify, shape == .sculpt {
            if let ratio = simplify.ratio, !(ratio.isFinite && ratio > 0 && ratio <= 1) {
                warnings.append("simplify ratio must be above 0 and at most 1 (the share of triangles kept); it is ignored")
            }
            if let triangles = simplify.triangles, triangles <= 0 { warnings.append("simplify triangles must be above 0; it is ignored") }
            if let tolerance = simplify.tolerance, !(tolerance.isFinite && tolerance > 0) {
                warnings.append("simplify tolerance must be a number of meters above 0; a quarter of a cell is used")
            }
        }
        if let bake, shape == .sculpt {
            if let size = bake.textureSize, size != bake.effectiveTextureSize {
                warnings.append("bake textureSize \(size) isn't a power of two in \(MeshBuildBake.textureSizes.lowerBound)..."
                                + "\(MeshBuildBake.textureSizes.upperBound); \(bake.effectiveTextureSize) is used")
            }
            if let ratio = bake.ratio, ratio != bake.effectiveRatio {
                warnings.append("bake ratio must be between 0.01 and 1 (the share of triangles kept); \(bake.effectiveRatio) is used")
            }
        }
        return warnings
    }
}
