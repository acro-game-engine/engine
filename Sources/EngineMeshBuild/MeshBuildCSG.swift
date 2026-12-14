#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Exact mesh booleans for the mesh builder's cuts (MeshBuildCuts.swift): subtract, intersect and
// union of closed triangle meshes, keeping each face's normals, texture coordinates and vertex
// paint, so a cut keeps the part's shading and look and the new faces are crisp.
//
// - Binary space partitioning as in Evan Wallace's csg.js: each solid's faces become a BSP tree
//   (a node per plane, coplanar faces stored at the node), and each solid's faces are clipped by
//   the other's tree (split by its planes, the pieces inside or outside dropped). Coplanar faces
//   follow csg.js's rules, so cutters flush with a face cut cleanly and a face is never kept twice.
//   Positions are doubles; a vertex is on a plane within `epsilon` (1e-5 of the operands' size).
// - Faces of the target far from the cutter (their boxes apart) can't change: they skip the
//   clipping, so a vent in a big panel only splits the faces under it.
// - Trees are built and walked without recursion (a convex solid's tree is a chain as long as
//   its face count), so deep trees are safe on any thread.
// - Cleanup: split points made separately on either side of an edge are welded (within
//   `epsilon`), loops that collapse are dropped, and vertices of one face that lie on an edge of
//   another (T-junctions, where a split face meets an unsplit one) are inserted into that edge,
//   so a closed input gives a closed output: every edge has exactly one face on each side.
//   Convex faces are fanned from a corner, or from their center when they have collinear corners.
// - Deterministic: the same inputs give the same triangles in the same order (no hashing order
//   reaches the output).

/// A solid for `MeshCSG`: faces with their vertices' attributes and a tag per face (the look
/// group it is drawn with).
struct MeshCSGSolid: Sendable {
    struct Vertex: Sendable {
        var p: SIMD3<Double>
        var normal: Vec3
        var uv: Vec2
        var paintColor: Vec4
        var paintSurface: Vec4

        func lerp(_ o: Vertex, _ t: Double) -> Vertex {
            let f = Float(t)
            return Vertex(p: p + (o.p - p) * t, normal: normal + (o.normal - normal) * f, uv: uv + (o.uv - uv) * f,
                          paintColor: paintColor + (o.paintColor - paintColor) * f,
                          paintSurface: paintSurface + (o.paintSurface - paintSurface) * f)
        }
    }

    struct Plane: Sendable {
        var n: SIMD3<Double>
        var w: Double
        var flipped: Plane { Plane(n: -n, w: -w) }
    }

    struct Polygon: Sendable {
        var vertices: [Vertex]
        var plane: Plane
        var tag: Int32

        var flipped: Polygon {
            var p = self
            p.vertices.reverse()
            for i in p.vertices.indices { p.vertices[i].normal = -p.vertices[i].normal }
            p.plane = plane.flipped
            return p
        }

        var lo: SIMD3<Double> { vertices.dropFirst().reduce(vertices[0].p) { pointwiseMin($0, $1.p) } }
        var hi: SIMD3<Double> { vertices.dropFirst().reduce(vertices[0].p) { pointwiseMax($0, $1.p) } }
    }

    var polygons: [Polygon]
    /// Whether the input carried vertex paint (the output keeps it).
    var painted: Bool

    var lo: SIMD3<Double> { polygons.reduce(SIMD3(repeating: .infinity)) { pointwiseMin($0, $1.lo) } }
    var hi: SIMD3<Double> { polygons.reduce(SIMD3(repeating: -.infinity)) { pointwiseMax($0, $1.hi) } }

    var flipped: MeshCSGSolid { MeshCSGSolid(polygons: polygons.map(\.flipped), painted: painted) }

    /// The triangles of `geometry` (moved by `rotation` and `translation`), tagged `tag`.
    /// Triangles without an area are left out.
    init(_ geometry: MeshGeometry, rotation: Quat = .identity, translation: Vec3 = .zero, tag: Int32 = 0) {
        polygons = []
        painted = geometry.paint != nil
        polygons.reserveCapacity(geometry.indices.count / 3)
        let paint = geometry.paint
        let moved = rotation != .identity || translation != .zero
        func vertex(_ i: Int) -> Vertex {
            let v = geometry.vertices[i]
            let p = moved ? rotation * v.position + translation : v.position
            let n = moved ? rotation * v.normal : v.normal
            let vp = paint.flatMap { i < $0.count ? $0[i] : nil } ?? .none
            return Vertex(p: SIMD3(Double(p.x), Double(p.y), Double(p.z)), normal: n, uv: v.uv, paintColor: vp.color,
                          paintSurface: vp.surface)
        }
        var t = 0
        while t + 2 < geometry.indices.count {
            let a = Int(geometry.indices[t]), b = Int(geometry.indices[t + 1]), c = Int(geometry.indices[t + 2])
            t += 3
            guard a < geometry.vertices.count, b < geometry.vertices.count, c < geometry.vertices.count else { continue }
            let va = vertex(a), vb = vertex(b), vc = vertex(c)
            let n = dcross(vb.p - va.p, vc.p - va.p)
            let l = (n * n).sum().squareRoot()
            guard l > 1e-14 else { continue }
            let unit = n / l
            polygons.append(Polygon(vertices: [va, vb, vc], plane: Plane(n: unit, w: (unit * va.p).sum()), tag: tag))
        }
    }

    init(polygons: [Polygon], painted: Bool) {
        self.polygons = polygons
        self.painted = painted
    }
}

@inline(__always) func dcross(_ a: SIMD3<Double>, _ b: SIMD3<Double>) -> SIMD3<Double> {
    SIMD3(a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x)
}

/// BSP mesh booleans (see the notes at the top of this file).
enum MeshCSG {
    /// How a vertex or polygon lies against a plane (csg.js's classes).
    private static let onPlane = 0, inFront = 1, behind = 2, spanning = 3

    /// A BSP tree over flat arrays: node 0 is the root.
    struct Tree {
        var planes: [MeshCSGSolid.Plane] = []
        var fronts: [Int32] = []
        var backs: [Int32] = []
        let epsilon: Double

        init(_ polygons: [MeshCSGSolid.Polygon], epsilon: Double) {
            self.epsilon = epsilon
            guard !polygons.isEmpty else { return }
            planes.append(polygons[0].plane)
            fronts.append(-1)
            backs.append(-1)
            var work: [(Int, [MeshCSGSolid.Polygon])] = [(0, polygons)]
            while let (node, list) = work.popLast() {
                var f: [MeshCSGSolid.Polygon] = [], b: [MeshCSGSolid.Polygon] = []
                var onFront: [MeshCSGSolid.Polygon] = [], onBack: [MeshCSGSolid.Polygon] = []  // coplanar: stay at the node
                for polygon in list {
                    MeshCSG.split(polygon, by: planes[node], epsilon: epsilon, coplanarFront: &onFront, coplanarBack: &onBack,
                                  front: &f, back: &b)
                }
                if !f.isEmpty {
                    if fronts[node] < 0 { fronts[node] = Int32(add(f[0].plane)) }
                    work.append((Int(fronts[node]), f))
                }
                if !b.isEmpty {
                    if backs[node] < 0 { backs[node] = Int32(add(b[0].plane)) }
                    work.append((Int(backs[node]), b))
                }
            }
        }

        private mutating func add(_ plane: MeshCSGSolid.Plane) -> Int {
            planes.append(plane)
            fronts.append(-1)
            backs.append(-1)
            return planes.count - 1
        }

        /// The tree of the solid's complement: planes flipped, front and back swapped.
        var inverted: Tree {
            var t = self
            t.planes = planes.map(\.flipped)
            (t.fronts, t.backs) = (backs, fronts)
            return t
        }

        /// The parts of `polygons` outside the solid (csg.js `clipPolygons`): coplanar faces
        /// facing the same way as the node's plane count as in front, others as behind.
        func clip(_ polygons: [MeshCSGSolid.Polygon]) -> [MeshCSGSolid.Polygon] {
            guard !planes.isEmpty else { return polygons }
            var kept: [MeshCSGSolid.Polygon] = []
            var work: [(Int, [MeshCSGSolid.Polygon])] = [(0, polygons)]
            while let (node, list) = work.popLast() {
                var f: [MeshCSGSolid.Polygon] = [], b: [MeshCSGSolid.Polygon] = []
                var onFront: [MeshCSGSolid.Polygon] = [], onBack: [MeshCSGSolid.Polygon] = []
                for polygon in list {
                    MeshCSG.split(polygon, by: planes[node], epsilon: epsilon, coplanarFront: &onFront, coplanarBack: &onBack, front: &f, back: &b)
                    f += onFront
                    b += onBack
                    onFront.removeAll(keepingCapacity: true)
                    onBack.removeAll(keepingCapacity: true)
                }
                // The back side first, so the stack visits the front side first: output order follows the tree.
                if backs[node] >= 0, !b.isEmpty { work.append((Int(backs[node]), b)) }
                if fronts[node] >= 0 {
                    if !f.isEmpty { work.append((Int(fronts[node]), f)) }
                } else {
                    kept += f
                }
            }
            return kept
        }
    }

    /// Splits `polygon` by `plane` into the four lists (csg.js `splitPolygon`). Pieces keep the
    /// polygon's plane and tag.
    static func split(_ polygon: MeshCSGSolid.Polygon, by plane: MeshCSGSolid.Plane, epsilon: Double,
                      coplanarFront: inout [MeshCSGSolid.Polygon], coplanarBack: inout [MeshCSGSolid.Polygon],
                      front: inout [MeshCSGSolid.Polygon], back: inout [MeshCSGSolid.Polygon]) {
        var type = 0
        var types: [Int] = []
        var distances: [Double] = []
        types.reserveCapacity(polygon.vertices.count)
        distances.reserveCapacity(polygon.vertices.count)
        for v in polygon.vertices {
            let t = (plane.n * v.p).sum() - plane.w
            let k = t < -epsilon ? behind : t > epsilon ? inFront : onPlane
            type |= k
            types.append(k)
            distances.append(t)
        }
        switch type {
        case onPlane:
            if (plane.n * polygon.plane.n).sum() > 0 { coplanarFront.append(polygon) } else { coplanarBack.append(polygon) }
        case inFront: front.append(polygon)
        case behind: back.append(polygon)
        default:
            var f: [MeshCSGSolid.Vertex] = [], b: [MeshCSGSolid.Vertex] = []
            let n = polygon.vertices.count
            for i in 0..<n {
                let j = (i + 1) % n
                let ti = types[i], tj = types[j]
                let vi = polygon.vertices[i], vj = polygon.vertices[j]
                if ti != behind { f.append(vi) }
                if ti != inFront { b.append(vi) }
                if ti | tj == spanning {
                    // Always interpolate from the vertex in front, so both faces sharing the edge make the same point.
                    let (from, to, df, dt) = ti == inFront ? (vi, vj, distances[i], distances[j]) : (vj, vi, distances[j], distances[i])
                    let v = from.lerp(to, df / (df - dt))
                    f.append(v)
                    b.append(v)
                }
            }
            if f.count >= 3 { front.append(MeshCSGSolid.Polygon(vertices: f, plane: polygon.plane, tag: polygon.tag)) }
            if b.count >= 3 { back.append(MeshCSGSolid.Polygon(vertices: b, plane: polygon.plane, tag: polygon.tag)) }
        }
    }

    /// The plane tolerance for operands spanning `lo`...`hi`.
    static func epsilon(_ lo: SIMD3<Double>, _ hi: SIMD3<Double>) -> Double {
        let e = hi - lo
        return 1e-5 * max(max(e.x, e.y, e.z), 1e-3)
    }

    /// Whether `polygon`'s box keeps clear of the box `lo`...`hi` by more than `margin`.
    private static func apart(_ polygon: MeshCSGSolid.Polygon, _ lo: SIMD3<Double>, _ hi: SIMD3<Double>, margin: Double) -> Bool {
        let plo = polygon.lo, phi = polygon.hi
        return plo.x > hi.x + margin || plo.y > hi.y + margin || plo.z > hi.z + margin
            || phi.x < lo.x - margin || phi.y < lo.y - margin || phi.z < lo.z - margin
    }

    /// `a` minus `b`. The faces `b` adds (the walls of the cut) face into the hole, with `b`'s tags.
    static func subtract(_ a: MeshCSGSolid, _ b: MeshCSGSolid) -> MeshCSGSolid {
        guard !a.polygons.isEmpty, !b.polygons.isEmpty else { return a }
        let blo = b.lo, bhi = b.hi
        let eps = epsilon(pointwiseMin(a.lo, blo), pointwiseMax(a.hi, bhi))
        var near: [MeshCSGSolid.Polygon] = [], far: [MeshCSGSolid.Polygon] = []
        for p in a.polygons { if apart(p, blo, bhi, margin: eps * 4) { far.append(p) } else { near.append(p) } }
        guard !near.isEmpty else { return a }
        // csg.js: a.invert(); a.clipTo(b); b.clipTo(a); b.invert(); b.clipTo(a); b.invert(); a.build(b); a.invert().
        let treeAInverted = Tree(a.polygons, epsilon: eps).inverted
        let treeB = Tree(b.polygons, epsilon: eps)
        let keptA = treeB.clip(near.map(\.flipped)).map(\.flipped)
        let b1 = treeAInverted.clip(b.polygons)
        let b2 = treeAInverted.clip(b1.map(\.flipped))  // still flipped: the cut's walls face into the hole
        return MeshCSGSolid(polygons: far + keptA + b2, painted: a.painted)
    }

    /// Where `a` and `b` overlap. The faces `b` adds keep `b`'s tags.
    static func intersect(_ a: MeshCSGSolid, _ b: MeshCSGSolid) -> MeshCSGSolid {
        guard !a.polygons.isEmpty, !b.polygons.isEmpty else { return MeshCSGSolid(polygons: [], painted: a.painted) }
        let blo = b.lo, bhi = b.hi
        let eps = epsilon(pointwiseMin(a.lo, blo), pointwiseMax(a.hi, bhi))
        let near = a.polygons.filter { !apart($0, blo, bhi, margin: eps * 4) }
        // csg.js: a.invert(); b.clipTo(a); b.invert(); a.clipTo(b); b.clipTo(a); a.build(b); a.invert().
        let treeAInverted = Tree(a.polygons, epsilon: eps).inverted
        let treeBInverted = Tree(b.polygons, epsilon: eps).inverted
        let b1 = treeAInverted.clip(b.polygons)
        let keptA = treeBInverted.clip(near.map(\.flipped)).map(\.flipped)
        let b2 = treeAInverted.clip(b1.map(\.flipped)).map(\.flipped)
        return MeshCSGSolid(polygons: keptA + b2, painted: a.painted)
    }

    /// `a` joined with `b` (cutters that overlap each other, before they cut).
    static func union(_ a: MeshCSGSolid, _ b: MeshCSGSolid) -> MeshCSGSolid {
        guard !a.polygons.isEmpty else { return b }
        guard !b.polygons.isEmpty else { return a }
        let eps = epsilon(pointwiseMin(a.lo, b.lo), pointwiseMax(a.hi, b.hi))
        // csg.js: a.clipTo(b); b.clipTo(a); b.invert(); b.clipTo(a); b.invert(); a.build(b).
        let treeA = Tree(a.polygons, epsilon: eps), treeB = Tree(b.polygons, epsilon: eps)
        let keptA = treeB.clip(a.polygons)
        let b1 = treeA.clip(b.polygons)
        let b2 = treeA.clip(b1.map(\.flipped)).map(\.flipped)
        return MeshCSGSolid(polygons: keptA + b2, painted: a.painted || b.painted)
    }
}

// MARK: - Cleanup and triangles

extension MeshCSGSolid {
    /// The solid as a mesh (see "Cleanup" at the top of this file) with each triangle's tag, and
    /// how many edges (by welded position) don't have one face on each side (0: closed).
    func mesh() -> (geometry: MeshGeometry, tags: [Int32], openEdges: Int) {
        guard !polygons.isEmpty else { return (MeshGeometry(vertices: [], indices: []), [], 0) }
        let eps = MeshCSG.epsilon(lo, hi)
        let weld = eps * 2
        // 1. Weld positions: a point joins an earlier one within `weld` (grid cells of that size, 27 neighbours).
        var points: [SIMD3<Double>] = []
        var cells: [SIMD3<Int64>: [Int32]] = [:]
        func cell(_ p: SIMD3<Double>) -> SIMD3<Int64> {
            SIMD3(Int64((p.x / weld).rounded(.down)), Int64((p.y / weld).rounded(.down)), Int64((p.z / weld).rounded(.down)))
        }
        func id(_ p: SIMD3<Double>) -> Int32 {
            let c = cell(p)
            var best: Int32 = -1, bestDistance = Double.infinity
            for dx in -1...1 {
                for dy in -1...1 {
                    for dz in -1...1 {
                        guard let list = cells[c &+ SIMD3(Int64(dx), Int64(dy), Int64(dz))] else { continue }
                        for k in list {
                            let d = points[Int(k)] - p
                            let d2 = (d * d).sum()
                            if d2 <= weld * weld && (best < 0 || d2 < bestDistance || (d2 == bestDistance && k < best)) { (best, bestDistance) = (k, d2) }
                        }
                    }
                }
            }
            if best >= 0 { return best }
            points.append(p)
            cells[c, default: []].append(Int32(points.count - 1))
            return Int32(points.count - 1)
        }
        struct Loop {
            var ids: [Int32]
            var vertices: [Vertex]
            var tag: Int32
            var normal: SIMD3<Double>
        }
        var loops: [Loop] = []
        loops.reserveCapacity(polygons.count)
        for polygon in polygons {
            var ids: [Int32] = [], vertices: [Vertex] = []
            for v in polygon.vertices {
                let k = id(v.p)
                if ids.last == k { continue }
                ids.append(k)
                vertices.append(v)
            }
            while ids.count > 1, ids.first == ids.last {
                ids.removeLast()
                vertices.removeLast()
            }
            guard Set(ids).count >= 3 else { continue }
            loops.append(Loop(ids: ids, vertices: vertices, tag: polygon.tag, normal: polygon.plane.n))
        }

        // 2. T-junctions: points of unmatched edges lying inside other unmatched edges are inserted there.
        struct Edge: Hashable { var a: Int32; var b: Int32 }
        for _ in 0..<4 {
            var directed: [Edge: Int] = [:]
            for loop in loops {
                for i in loop.ids.indices { directed[Edge(a: loop.ids[i], b: loop.ids[(i + 1) % loop.ids.count]), default: 0] += 1 }
            }
            var candidates: [Int32] = []
            var isCandidate = [Bool](repeating: false, count: points.count)
            var unmatched: [(loop: Int, edge: Int)] = []
            for (l, loop) in loops.enumerated() {
                for i in loop.ids.indices {
                    let a = loop.ids[i], b = loop.ids[(i + 1) % loop.ids.count]
                    guard (directed[Edge(a: b, b: a)] ?? 0) == 0 else { continue }
                    unmatched.append((l, i))
                    for k in [a, b] where !isCandidate[Int(k)] {
                        isCandidate[Int(k)] = true
                        candidates.append(k)
                    }
                }
            }
            guard !unmatched.isEmpty else { break }
            // Candidates in a coarse grid.
            let lo = points.reduce(SIMD3<Double>(repeating: .infinity)) { pointwiseMin($0, $1) }
            let hi = points.reduce(SIMD3<Double>(repeating: -.infinity)) { pointwiseMax($0, $1) }
            let extent = max((hi - lo).max(), 1e-9)
            let size = max(extent / max(Double(candidates.count).squareRoot(), 1), weld * 4)
            var grid: [SIMD3<Int64>: [Int32]] = [:]
            func gridCell(_ p: SIMD3<Double>) -> SIMD3<Int64> {
                let q = (p - lo) / size
                return SIMD3(Int64(q.x.rounded(.down)), Int64(q.y.rounded(.down)), Int64(q.z.rounded(.down)))
            }
            for k in candidates { grid[gridCell(points[Int(k)]), default: []].append(k) }
            var inserts: [Int: [Int: [(Double, Int32)]]] = [:]  // loop → edge → (t, point)
            for (l, e) in unmatched {
                let loop = loops[l]
                let a = loop.ids[e], b = loop.ids[(e + 1) % loop.ids.count]
                let pa = points[Int(a)], pb = points[Int(b)]
                let d = pb - pa
                let length2 = (d * d).sum()
                guard length2 > weld * weld else { continue }
                let clo = gridCell(pointwiseMin(pa, pb) - SIMD3(repeating: weld)), chi = gridCell(pointwiseMax(pa, pb) + SIMD3(repeating: weld))
                let cellCount = (chi &- clo &+ SIMD3(repeating: 1))
                guard cellCount.x * cellCount.y * cellCount.z <= 4096 else { continue }
                var found: [(Double, Int32)] = []
                for x in clo.x...chi.x {
                    for y in clo.y...chi.y {
                        for z in clo.z...chi.z {
                            guard let list = grid[SIMD3(x, y, z)] else { continue }
                            for k in list where k != a && k != b {
                                let q = points[Int(k)] - pa
                                let t = (q * d).sum() / length2
                                guard t > 1e-9, t < 1 - 1e-9 else { continue }
                                let off = q - d * t
                                if (off * off).sum() <= weld * weld { found.append((t, k)) }
                            }
                        }
                    }
                }
                if !found.isEmpty { inserts[l, default: [:]][e] = found.sorted { $0.0 != $1.0 ? $0.0 < $1.0 : $0.1 < $1.1 } }
            }
            guard !inserts.isEmpty else { break }
            for l in inserts.keys.sorted() {
                let byEdge = inserts[l]!
                let loop = loops[l]
                var ids: [Int32] = [], vertices: [Vertex] = []
                for i in loop.ids.indices {
                    ids.append(loop.ids[i])
                    vertices.append(loop.vertices[i])
                    guard let list = byEdge[i] else { continue }
                    let va = loop.vertices[i], vb = loop.vertices[(i + 1) % loop.ids.count]
                    for (t, k) in list where ids.last != k {
                        var v = va.lerp(vb, t)
                        v.p = points[Int(k)]
                        ids.append(k)
                        vertices.append(v)
                    }
                }
                loops[l].ids = ids
                loops[l].vertices = vertices
            }
        }

        // 3. Triangles: vertices shared when position, normal, UV, paint and tag agree.
        struct VertexKey: Hashable {
            var id: Int32
            var tag: Int32
            var bits: [UInt32]
        }
        var geometry = MeshGeometry(vertices: [], indices: [])
        var paint: [VertexPaint] = []
        var tags: [Int32] = []
        var shared: [VertexKey: UInt32] = [:]
        func index(_ k: Int32, _ v: Vertex, tag: Int32) -> UInt32 {
            let n = v.normal, l = length(n)
            let normal = l > 1e-12 ? n / l : n
            var bits = [normal.x.bitPattern, normal.y.bitPattern, normal.z.bitPattern, v.uv.x.bitPattern, v.uv.y.bitPattern]
            if painted {
                bits += [v.paintColor.x, v.paintColor.y, v.paintColor.z, v.paintColor.w,
                         v.paintSurface.x, v.paintSurface.y, v.paintSurface.z, v.paintSurface.w].map(\.bitPattern)
            }
            let key = VertexKey(id: k, tag: tag, bits: bits)
            if let i = shared[key] { return i }
            let p = points[Int(k)]
            geometry.vertices.append(MeshVertex(position: Vec3(Float(p.x), Float(p.y), Float(p.z)), normal: normal, uv: v.uv))
            if painted { paint.append(VertexPaint(color: v.paintColor, surface: v.paintSurface)) }
            let i = UInt32(geometry.vertices.count - 1)
            shared[key] = i
            return i
        }
        var centerID = Int32(points.count)
        for loop in loops {
            let n = loop.ids.count
            guard n >= 3 else { continue }
            // Collinear (or, after welding, very slightly reflex) corners: fan from the center instead, so
            // no triangle is flat or folds back over its neighbours. A corner counts when it lies within
            // the weld distance of the line through its neighbours, or bends against the loop's normal.
            var collinear = false
            for i in 0..<n {
                let a = points[Int(loop.ids[(i + n - 1) % n])], b = points[Int(loop.ids[i])], c = points[Int(loop.ids[(i + 1) % n])]
                let x = dcross(b - a, c - b)
                let ac = c - a, length2 = (ac * ac).sum()
                let off = dcross(b - a, ac)
                let distance2 = length2 > 0 ? (off * off).sum() / length2 : ((b - a) * (b - a)).sum()
                if distance2 <= weld * weld || (x * loop.normal).sum() <= 0 { collinear = true; break }
            }
            if !collinear {
                for i in 1..<(n - 1) {
                    geometry.indices += [index(loop.ids[0], loop.vertices[0], tag: loop.tag), index(loop.ids[i], loop.vertices[i], tag: loop.tag),
                                         index(loop.ids[i + 1], loop.vertices[i + 1], tag: loop.tag)]
                    tags.append(loop.tag)
                }
                continue
            }
            var center = loop.vertices[0]
            var sum = SIMD3<Double>.zero
            var normal = Vec3.zero, uv = Vec2.zero, pc = Vec4.zero, ps = Vec4.zero
            for v in loop.vertices {
                sum += v.p
                normal += v.normal
                uv += v.uv
                pc += v.paintColor
                ps += v.paintSurface
            }
            let count = Float(n)
            center.p = sum / Double(n)
            (center.normal, center.uv, center.paintColor, center.paintSurface) = (normal / count, uv / count, pc / count, ps / count)
            points.append(center.p)
            let c = centerID
            centerID += 1
            for i in 0..<n {
                let j = (i + 1) % n
                let pa = points[Int(loop.ids[i])], pb = points[Int(loop.ids[j])]
                let x = dcross(pa - center.p, pb - center.p)
                guard (x * x).sum() > 0 else { continue }
                geometry.indices += [index(c, center, tag: loop.tag), index(loop.ids[i], loop.vertices[i], tag: loop.tag),
                                     index(loop.ids[j], loop.vertices[j], tag: loop.tag)]
                tags.append(loop.tag)
            }
        }
        if painted { geometry.paint = paint }

        // Open edges (by welded position): 0 for a closed result.
        var counts: [Edge: Int] = [:]
        var ids: [Int32] = []
        var byPosition: [SIMD3<Float>: Int32] = [:]
        for v in geometry.vertices {
            if let k = byPosition[v.position] { ids.append(k) } else {
                byPosition[v.position] = Int32(byPosition.count)
                ids.append(Int32(byPosition.count - 1))
            }
        }
        var t = 0
        while t + 2 < geometry.indices.count {
            let v = [ids[Int(geometry.indices[t])], ids[Int(geometry.indices[t + 1])], ids[Int(geometry.indices[t + 2])]]
            t += 3
            for k in 0..<3 { counts[Edge(a: v[k], b: v[(k + 1) % 3]), default: 0] += 1 }
        }
        var open = 0
        for (edge, count) in counts where (counts[Edge(a: edge.b, b: edge.a)] ?? 0) != count { open += 1 }
        return (geometry, tags, open)
    }
}
