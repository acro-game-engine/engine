#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Automatic texture atlases for baked sculpts (MeshBuildBake.swift): the low mesh is cut into
// charts, each chart is flattened, and the charts are packed into one square texture.
//
// In the spirit of xatlas (Jonathan Young's fork of Ignacio Castaño's thekla_atlas), which first
// grows nearly planar charts and projects them orthogonally before falling back to LSCM (Lévy et
// al., "Least Squares Conformal Maps for Automatic Texture Atlas Generation", 2002) for curved
// ones, but simpler, since a decimated sculpt is mostly broad, gently curved patches:
// - Charts: region growing over edge-adjacent triangles from the largest unassigned one, taking a
//   neighbor while its normal stays within 45° of the chart's (area-weighted) average normal and
//   within 60° of the seed's. Every triangle in a chart faces its projection plane, so each chart
//   projects without flips; the stretch is at most 1 / cos 60° = 2x, typically under 1.2x.
// - Flattening: orthogonal projection onto the plane of the chart's average normal, turned to
//   the rotation (of 18 tried) with the smallest bounding rectangle.
// - Packing: one texel density for every chart (texels per meter, so detail is even), rectangles
//   sorted by height and placed in shelves (Jylänki, "A Thousand Ways to Pack the Bin", 2010),
//   each with a gutter of `padding` texels; the density shrinks until everything fits.
// Each chart's UV is an affine function of the position (`Chart.uv`), so any vertex of a chart,
// including those of a further decimated detail level, gets its texture coordinates from it.

struct MeshBuildAtlas: Sendable {
    /// A chart's projection: uv = (dot(p - origin, u), dot(p - origin, v)) + offset, in 0...1.
    struct Chart: Sendable {
        var origin: Vec3
        var u: Vec3
        var v: Vec3
        var offset: Vec2

        @inline(__always) func uv(_ p: Vec3) -> Vec2 {
            let d = p - origin
            return Vec2(dot(d, u), dot(d, v)) + offset
        }
    }

    /// Per triangle of the mesh it was made for: its chart.
    var triangleCharts: [Int32]
    var charts: [Chart]
    /// Texels per meter (in the positions' space) at the atlas's size.
    var texelsPerMeter: Float

    /// Charts and packing for `triangles` over `positions` (see the notes at the top of this file).
    init(positions: [Vec3], triangles: [SIMD3<Int32>], size: Int, padding: Int) {
        let count = triangles.count
        var normals = [Vec3](repeating: Vec3(0, 1, 0), count: count)
        var areas = [Float](repeating: 0, count: count)
        for (t, tri) in triangles.enumerated() {
            let c = cross(positions[Int(tri.y)] - positions[Int(tri.x)], positions[Int(tri.z)] - positions[Int(tri.x)])
            let l = length(c)
            if l > 0 && l.isFinite { normals[t] = c / l; areas[t] = l / 2 }
        }
        // Edge neighbors.
        var neighbors = [SIMD3<Int32>](repeating: SIMD3(-1, -1, -1), count: count)
        var firstFace: [UInt64: Int32] = [:]
        firstFace.reserveCapacity(count * 3 / 2)
        for (t, tri) in triangles.enumerated() {
            for k in 0..<3 {
                let key = MeshBuildSimplifier.edgeKey(tri[k], tri[(k + 1) % 3])
                if let other = firstFace[key] {
                    if other >= 0 {
                        let o = Int(other)
                        for j in 0..<3 where neighbors[o][j] < 0 && MeshBuildSimplifier.edgeKey(triangles[o][j], triangles[o][(j + 1) % 3]) == key {
                            neighbors[o][j] = Int32(t)
                            break
                        }
                        neighbors[t][k] = other
                    }
                    firstFace[key] = -1  // a third face on the edge joins no chart across it
                } else {
                    firstFace[key] = Int32(t)
                }
            }
        }

        // Charts by region growing, largest triangles first.
        let cosChart = cosf(45 * .pi / 180), cosSeed = cosf(60 * .pi / 180)
        var chartOf = [Int32](repeating: -1, count: count)
        var members: [[Int32]] = []
        let order = (0..<count).sorted { areas[$0] > areas[$1] }
        var queue: [Int32] = []
        for seed in order where chartOf[seed] < 0 {
            let id = Int32(members.count)
            var list: [Int32] = [Int32(seed)]
            chartOf[seed] = id
            var sum = normals[seed] * max(areas[seed], 1e-12)
            let seedNormal = normals[seed]
            queue.removeAll(keepingCapacity: true)
            queue.append(Int32(seed))
            var head = 0
            while head < queue.count {
                let t = Int(queue[head])
                head += 1
                for k in 0..<3 {
                    let o = Int(neighbors[t][k])
                    guard o >= 0, chartOf[o] < 0 else { continue }
                    let average = normalize(sum)
                    guard dot(normals[o], average) >= cosChart, dot(normals[o], seedNormal) >= cosSeed else { continue }
                    chartOf[o] = id
                    list.append(Int32(o))
                    sum += normals[o] * max(areas[o], 1e-12)
                    queue.append(Int32(o))
                }
            }
            members.append(list)
        }

        // Each chart's plane and best rotation; its rectangle in meters.
        struct Flat { var origin: Vec3; var u: Vec3; var v: Vec3; var lo: Vec2; var hi: Vec2 }
        var flats: [Flat] = []
        var totalArea: Float = 0
        for list in members {
            var sum = Vec3.zero
            var vertices: [Int32] = []
            for t in list {
                sum += normals[Int(t)] * max(areas[Int(t)], 1e-12)
                for k in 0..<3 where !vertices.contains(triangles[Int(t)][k]) { vertices.append(triangles[Int(t)][k]) }
            }
            let n = length(sum) > 0 ? normalize(sum) : Vec3(0, 1, 0)
            var u0 = abs(n.y) < 0.9 ? cross(Vec3(0, 1, 0), n) : cross(Vec3(1, 0, 0), n)
            u0 = normalize(u0)
            let v0 = cross(n, u0)
            let origin = positions[Int(vertices[0])]
            let flat = vertices.map { i -> Vec2 in
                let d = positions[Int(i)] - origin
                return Vec2(dot(d, u0), dot(d, v0))
            }
            var best = Flat(origin: origin, u: u0, v: v0, lo: .zero, hi: .zero)
            var bestArea = Float.infinity
            for step in 0..<18 {
                let a = Float(step) * 5 * .pi / 180
                let c = cosf(a), s = sinf(a)
                var lo = Vec2(repeating: .infinity), hi = Vec2(repeating: -.infinity)
                for f in flat {
                    let r = Vec2(c * f.x - s * f.y, s * f.x + c * f.y)
                    lo = pointwiseMin(lo, r)
                    hi = pointwiseMax(hi, r)
                }
                var size = hi - lo
                var u = u0 * c - v0 * s, v = u0 * s + v0 * c
                // Wider than tall (shelves pack better).
                if size.y > size.x {
                    (u, v) = (v, -u)
                    let rlo = lo, rhi = hi
                    lo = Vec2(rlo.y, -rhi.x)
                    hi = Vec2(rhi.y, -rlo.x)
                    size = hi - lo
                }
                let area = size.x * size.y
                if area < bestArea - 1e-12 {
                    bestArea = area
                    best = Flat(origin: origin, u: u, v: v, lo: lo, hi: hi)
                }
            }
            flats.append(best)
            for t in list { totalArea += areas[Int(t)] }
        }

        // Shelf packing, shrinking the density until it fits.
        let order2 = flats.indices.sorted { (flats[$0].hi.y - flats[$0].lo.y) > (flats[$1].hi.y - flats[$1].lo.y) }
        var density = (Float(size * size) * 0.55 / max(totalArea, 1e-12)).squareRoot()
        var placed = [Vec2](repeating: .zero, count: flats.count)
        let pad = Float(padding)
        for _ in 0..<60 {
            var x: Float = 0, y: Float = 0, row: Float = 0
            var fits = true
            for i in order2 {
                let w = (flats[i].hi.x - flats[i].lo.x) * density + 2 * pad
                let h = (flats[i].hi.y - flats[i].lo.y) * density + 2 * pad
                if x + w > Float(size) {
                    x = 0
                    y += row
                    row = 0
                }
                if w > Float(size) || y + h > Float(size) { fits = false; break }
                placed[i] = Vec2(x, y)
                x += w.rounded(.up)
                row = max(row, h.rounded(.up))
            }
            if fits { break }
            density *= 0.93
        }
        let inv = 1 / Float(size)
        charts = flats.indices.map { i in
            let f = flats[i]
            // uv = ((rotated - lo) * density + placed + pad) / size
            let scale = density * inv
            let offset = (placed[i] + Vec2(pad, pad) - f.lo * density) * inv
            return Chart(origin: f.origin, u: f.u * scale, v: f.v * scale, offset: offset)
        }
        triangleCharts = chartOf
        texelsPerMeter = density
    }
}
