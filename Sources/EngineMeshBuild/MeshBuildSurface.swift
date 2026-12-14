#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Questions about a mesh build's actual geometry, answered on the CPU: where a ray meets the
// model, the closest point on a part's surface, a part's outline in a cutting plane, how far
// apart two parts are (or how deep one sinks into the other), and whether a mesh is closed,
// intersects itself or has walls too thin to see. The editor's `meshBuild.query` tool and its
// spatial checks use them; anything that attaches to a model's surface (parts placed on it,
// decals projected onto it) can too.
//
// - Placement (`MeshBuild.placedParts()`): each drawn part's generated geometry
//   (`MeshBuildPart.geometry()`) placed through the parent chain in the rest pose, the way the
//   importer builds the prefab: the file's parts, then the `mirror` / `repeat` copies; a sculpt
//   is one mesh (its children are part of it, not parts of their own); groups have no mesh.
// - `MeshSurfaceBVH`: one placed part's triangles in the model's space (degenerate ones
//   dropped) under a bounding volume hierarchy (median splits along the longest axis, up to 4
//   triangles a leaf). Rays, closest points, box queries and pairs of nearby triangles (with
//   another hierarchy or itself) skip whole boxes, so queries cost about log(triangles).
// - `MeshBuildSurface`: every placed part's hierarchy, with the queries over parts. Normals are
//   the triangles' geometric normals (counter-clockwise front faces point out).
// - Inside tests count crossings along three skewed rays and take the majority: exact for
//   closed meshes, a fair guess for nearly closed ones. Penetration is measured on points spread
//   over a part's surface by area (`surfaceSamples`), so its cost doesn't grow with the mesh.

/// One drawn part of a mesh build, placed in the model's space (rest pose).
public struct MeshBuildPlacedPart: Sendable {
    /// The part as the importer draws it (a copy of a `mirror` / `repeat` part has its own name).
    public var part: MeshBuildPart
    /// The part's space to the model's: its transform through the parent chain.
    public var matrix: Mat4
    /// The part's mesh in its own space (sizes applied; nil for groups and empty meshes).
    public var geometry: MeshGeometry?

    public var name: String { part.name }
}

extension MeshBuild {
    /// Every drawn part (groups included, sculpt children left out: they are their sculpt's mesh)
    /// with its matrix and mesh, in the importer's order: the file's parts, then the copies. A
    /// missing parent or a parent loop hangs the part from the root, as in the importer.
    public func placedParts(file: StaticString = #fileID, line: UInt = #line) -> [MeshBuildPlacedPart] {
        let expansion = expansion(file: file, line: line)
        let parts = expansion.build.gatheringSculpts(sources: expansion.sources).drawnParts
        var firstIndex: [String: Int] = [:]
        for (i, part) in parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        var matrices: [Int: Mat4] = [:]
        func world(_ i: Int, _ visiting: Set<Int>) -> Mat4 {
            if let m = matrices[i] { return m }
            var m = parts[i].transform.matrix
            if let p = firstIndex[parts[i].parent], p != i, !visiting.contains(p) {
                m = world(p, visiting.union([i])) * m
            }
            matrices[i] = m
            return m
        }
        return parts.indices.map { i in
            let g = parts[i].geometry()
            let usable = g.flatMap { $0.indices.isEmpty || $0.vertices.isEmpty ? nil : $0 }
            return MeshBuildPlacedPart(part: parts[i], matrix: world(i, [i]), geometry: usable)
        }
    }
}

// MARK: - One mesh's hierarchy

/// A triangle mesh in one space under a bounding volume hierarchy (see the notes at the top of
/// MeshBuildSurface.swift).
public final class MeshSurfaceBVH: Sendable {
    /// Vertex positions.
    public let positions: [Vec3]
    /// Triangles (vertex indices), reordered so each leaf holds a run of them.
    public let triangles: [SIMD3<Int32>]
    /// Each triangle's unit geometric normal (counter-clockwise front face).
    public let normals: [Vec3]
    /// Each triangle's area, m².
    public let areas: [Float]
    /// The mesh's box.
    public let lo: Vec3
    public let hi: Vec3
    private let nodeLo: [Vec3]
    private let nodeHi: [Vec3]
    /// Leaf: first triangle; inner: the right child (the left child is the next node).
    private let nodeFirst: [Int32]
    /// Leaf: its triangle count; inner: -1.
    private let nodeCount: [Int32]

    /// The triangles of `geometry` with every position moved by `matrix`. Nil when no triangle has an area.
    public convenience init?(_ geometry: MeshGeometry, matrix: Mat4 = .identity) {
        let points = geometry.vertices.map { v -> Vec3 in
            let r = matrix * Vec4(v.position.x, v.position.y, v.position.z, 1)
            return Vec3(r.x, r.y, r.z)
        }
        self.init(positions: points, indices: geometry.indices)
    }

    /// Triangles `indices` (three per triangle) over `positions`. Nil when no triangle has an area.
    public init?(positions: [Vec3], indices: [UInt32]) {
        var tris: [SIMD3<Int32>] = []
        tris.reserveCapacity(indices.count / 3)
        var t = 0
        while t + 2 < indices.count {
            let a = Int(indices[t]), b = Int(indices[t + 1]), c = Int(indices[t + 2])
            t += 3
            guard a < positions.count, b < positions.count, c < positions.count else { continue }
            let n = cross(positions[b] - positions[a], positions[c] - positions[a])
            guard length(n) > 1e-12 else { continue }
            tris.append(SIMD3(Int32(a), Int32(b), Int32(c)))
        }
        guard !tris.isEmpty else { return nil }
        var centroids: [Vec3] = [], triLo: [Vec3] = [], triHi: [Vec3] = []
        centroids.reserveCapacity(tris.count)
        triLo.reserveCapacity(tris.count)
        triHi.reserveCapacity(tris.count)
        for tri in tris {
            let a = positions[Int(tri.x)], b = positions[Int(tri.y)], c = positions[Int(tri.z)]
            centroids.append((a + b + c) / 3)
            triLo.append(pointwiseMin(a, pointwiseMin(b, c)))
            triHi.append(pointwiseMax(a, pointwiseMax(b, c)))
        }
        var order = Array(tris.indices)
        var nodeLo: [Vec3] = [], nodeHi: [Vec3] = [], nodeFirst: [Int32] = [], nodeCount: [Int32] = []
        nodeLo.reserveCapacity(tris.count / 2)
        // Splits at the middle of the centroids' extent along its longest axis (a partition, linear
        // per level), or in half by count when that leaves one side empty.
        func build(_ range: Range<Int>) -> Int {
            var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
            var clo = Vec3(repeating: .infinity), chi = Vec3(repeating: -.infinity)
            for k in range {
                let t = order[k]
                lo = pointwiseMin(lo, triLo[t])
                hi = pointwiseMax(hi, triHi[t])
                clo = pointwiseMin(clo, centroids[t])
                chi = pointwiseMax(chi, centroids[t])
            }
            let node = nodeLo.count
            nodeLo.append(lo)
            nodeHi.append(hi)
            nodeFirst.append(Int32(range.lowerBound))
            nodeCount.append(Int32(range.count))
            guard range.count > 4 else { return node }
            let e = chi - clo
            let axis = e.x >= e.y && e.x >= e.z ? 0 : e.y >= e.z ? 1 : 2
            let split = (clo[axis] + chi[axis]) / 2
            var i = range.lowerBound, j = range.upperBound - 1
            while i <= j {
                if centroids[order[i]][axis] < split {
                    i += 1
                } else {
                    order.swapAt(i, j)
                    j -= 1
                }
            }
            var mid = i
            if mid == range.lowerBound || mid == range.upperBound { mid = range.lowerBound + range.count / 2 }
            _ = build(range.lowerBound..<mid)
            let right = build(mid..<range.upperBound)
            nodeFirst[node] = Int32(right)
            nodeCount[node] = -1
            return node
        }
        _ = build(0..<tris.count)
        let sorted = order.map { tris[$0] }
        self.positions = positions
        triangles = sorted
        var normals: [Vec3] = [], areas: [Float] = []
        normals.reserveCapacity(sorted.count)
        areas.reserveCapacity(sorted.count)
        for tri in sorted {
            let n = cross(positions[Int(tri.y)] - positions[Int(tri.x)], positions[Int(tri.z)] - positions[Int(tri.x)])
            let l = length(n)
            normals.append(n / l)
            areas.append(l / 2)
        }
        self.normals = normals
        self.areas = areas
        self.nodeLo = nodeLo
        self.nodeHi = nodeHi
        self.nodeFirst = nodeFirst
        self.nodeCount = nodeCount
        lo = nodeLo[0]
        hi = nodeHi[0]
    }

    /// Triangle `t`'s corners.
    @inline(__always) public func corners(_ t: Int) -> (Vec3, Vec3, Vec3) {
        let tri = triangles[t]
        return (positions[Int(tri.x)], positions[Int(tri.y)], positions[Int(tri.z)])
    }

    public var surfaceArea: Float { areas.reduce(0, +) }

    // MARK: Rays

    /// Every triangle the ray `origin + t * direction` (0 < t <= `maxDistance`) crosses: (t, triangle),
    /// nearest first. `direction` needn't be a unit vector (t is in its units).
    public func raycast(from origin: Vec3, direction: Vec3, maxDistance: Float = .infinity) -> [(t: Float, triangle: Int)] {
        var hits: [(t: Float, triangle: Int)] = []
        let inverse = Vec3(1 / direction.x, 1 / direction.y, 1 / direction.z)
        var stack: [Int] = [0]
        while let node = stack.popLast() {
            guard Self.rayHitsBox(origin, inverse, nodeLo[node], nodeHi[node], maxDistance) else { continue }
            if nodeCount[node] >= 0 {
                let first = Int(nodeFirst[node])
                for t in first..<(first + Int(nodeCount[node])) {
                    let (a, b, c) = corners(t)
                    if let d = Self.rayTriangle(origin, direction, a, b, c), d > 0, d <= maxDistance { hits.append((d, t)) }
                }
            } else {
                stack.append(Int(nodeFirst[node]))
                stack.append(node + 1)
            }
        }
        // A ray through a shared corner or edge crosses several triangles at once: count it once.
        var merged: [(t: Float, triangle: Int)] = []
        for hit in hits.sorted(by: { $0.t < $1.t }) {
            if let last = merged.last, hit.t - last.t <= 1e-5 * max(1, hit.t), dot(normals[last.triangle], direction) * dot(normals[hit.triangle], direction) > 0 {
                continue
            }
            merged.append(hit)
        }
        return merged
    }

    /// The nearest triangle the ray crosses (0 < t <= `maxDistance`), skipping boxes beyond it.
    public func firstHit(from origin: Vec3, direction: Vec3, maxDistance: Float = .infinity,
                         accept: ((Int) -> Bool)? = nil) -> (t: Float, triangle: Int)? {
        var best: (t: Float, triangle: Int)?
        var limit = maxDistance
        let inverse = Vec3(1 / direction.x, 1 / direction.y, 1 / direction.z)
        var stack: [Int] = [0]
        while let node = stack.popLast() {
            guard Self.rayHitsBox(origin, inverse, nodeLo[node], nodeHi[node], limit) else { continue }
            if nodeCount[node] >= 0 {
                let first = Int(nodeFirst[node])
                for t in first..<(first + Int(nodeCount[node])) {
                    let (a, b, c) = corners(t)
                    if let d = Self.rayTriangle(origin, direction, a, b, c), d > 0, d <= limit, accept?(t) ?? true {
                        best = (d, t)
                        limit = d
                    }
                }
            } else {
                stack.append(Int(nodeFirst[node]))
                stack.append(node + 1)
            }
        }
        return best
    }

    /// Whether `p` is inside the mesh: the majority of three skewed rays crossing it an odd number
    /// of times (exact for a closed mesh).
    public func contains(_ p: Vec3) -> Bool {
        guard p.x >= lo.x, p.y >= lo.y, p.z >= lo.z, p.x <= hi.x, p.y <= hi.y, p.z <= hi.z else { return false }
        var votes = 0
        for d in Self.parityDirections where raycast(from: p, direction: d).count % 2 == 1 {
            votes += 1
            if votes == 2 { return true }
        }
        return false
    }

    static let parityDirections: [Vec3] = [normalize(Vec3(0.5377, 0.8291, 0.1532)), normalize(Vec3(-0.6731, 0.2113, 0.7088)),
                                           normalize(Vec3(0.1789, -0.7412, -0.6471))]

    // MARK: Closest points

    /// The closest point of the mesh to `p` within `maxDistance`: the point, its triangle and the distance.
    public func closestPoint(to p: Vec3, maxDistance: Float = .infinity) -> (point: Vec3, triangle: Int, distance: Float)? {
        var best = maxDistance == .infinity ? Float.greatestFiniteMagnitude : maxDistance * maxDistance
        var found: (Vec3, Int)?
        var stack: [Int] = [0]
        while let node = stack.popLast() {
            guard Self.boxDistanceSquared(p, nodeLo[node], nodeHi[node]) <= best else { continue }
            if nodeCount[node] >= 0 {
                let first = Int(nodeFirst[node])
                for t in first..<(first + Int(nodeCount[node])) {
                    let (a, b, c) = corners(t)
                    let q = Self.closestPointOnTriangle(p, a, b, c)
                    let d = dot(q - p, q - p)
                    if d <= best {
                        best = d
                        found = (q, t)
                    }
                }
            } else {
                // The nearer child last, so it is searched first.
                let left = node + 1, right = Int(nodeFirst[node])
                let dl = Self.boxDistanceSquared(p, nodeLo[left], nodeHi[left]), dr = Self.boxDistanceSquared(p, nodeLo[right], nodeHi[right])
                if dl <= dr {
                    stack.append(right)
                    stack.append(left)
                } else {
                    stack.append(left)
                    stack.append(right)
                }
            }
        }
        return found.map { ($0.0, $0.1, best.squareRoot()) }
    }

    /// Calls `visit` with every triangle whose box overlaps `boxLo...boxHi`.
    public func forEachTriangle(overlapping boxLo: Vec3, _ boxHi: Vec3, _ visit: (Int) -> Void) {
        var stack: [Int] = [0]
        while let node = stack.popLast() {
            guard Self.boxesOverlap(nodeLo[node], nodeHi[node], boxLo, boxHi) else { continue }
            if nodeCount[node] >= 0 {
                let first = Int(nodeFirst[node])
                for t in first..<(first + Int(nodeCount[node])) {
                    let (a, b, c) = corners(t)
                    if Self.boxesOverlap(pointwiseMin(a, pointwiseMin(b, c)), pointwiseMax(a, pointwiseMax(b, c)), boxLo, boxHi) { visit(t) }
                }
            } else {
                stack.append(Int(nodeFirst[node]))
                stack.append(node + 1)
            }
        }
    }

    // MARK: Pairs of triangles

    /// Calls `visit(i, j)` for pairs of a triangle `i` of this mesh and `j` of `other` whose boxes
    /// are within `margin` of each other (`other` === self: each pair once, i < j). Stops when
    /// `visit` returns false.
    public func forEachPair(with other: MeshSurfaceBVH, margin: Float = 0, _ visit: (Int, Int) -> Bool) {
        let same = other === self
        var stack: [(Int, Int)] = [(0, 0)]
        let grow = Vec3(repeating: margin)
        while let (a, b) = stack.popLast() {
            if same && b < a { continue }
            guard Self.boxesOverlap(nodeLo[a] - grow, nodeHi[a] + grow, other.nodeLo[b], other.nodeHi[b]) else { continue }
            let leafA = nodeCount[a] >= 0, leafB = other.nodeCount[b] >= 0
            if leafA && leafB {
                let fa = Int(nodeFirst[a]), fb = Int(other.nodeFirst[b])
                for i in fa..<(fa + Int(nodeCount[a])) {
                    for j in fb..<(fb + Int(other.nodeCount[b])) where !same || i < j {
                        if !visit(i, j) { return }
                    }
                }
            } else if same && a == b {
                let l = a + 1, r = Int(nodeFirst[a])
                stack.append((l, l))
                stack.append((r, r))
                stack.append((l, r))
            } else if leafB || (!leafA && volume(a) >= other.volume(b)) {
                let l = a + 1, r = Int(nodeFirst[a])
                stack.append(same ? (min(l, b), max(l, b)) : (l, b))
                stack.append(same ? (min(r, b), max(r, b)) : (r, b))
            } else {
                let l = b + 1, r = Int(other.nodeFirst[b])
                stack.append(same ? (min(a, l), max(a, l)) : (a, l))
                stack.append(same ? (min(a, r), max(a, r)) : (a, r))
            }
        }
    }

    private func volume(_ node: Int) -> Float {
        let e = nodeHi[node] - nodeLo[node]
        return e.x * e.y * e.z + e.x + e.y + e.z
    }

    /// The closest points between this mesh and `other`, at most `maxDistance` apart: (distance,
    /// point on this mesh, point on `other`); distance 0 where triangles cross. Nil when they are
    /// further apart than that. `budget` caps the triangle pairs measured (the best found so far
    /// is returned when it runs out).
    public func closestPoints(to other: MeshSurfaceBVH, maxDistance: Float, budget: Int = 200_000)
        -> (distance: Float, a: Vec3, b: Vec3)? {
        var best: (distance: Float, a: Vec3, b: Vec3)?
        var limit = maxDistance
        var left = budget
        // Pairs closest box-first: a best-first search keeps the pairs measured few.
        var heap: [(Float, Int, Int)] = [(Self.boxGap(nodeLo[0], nodeHi[0], other.nodeLo[0], other.nodeHi[0]), 0, 0)]
        func push(_ a: Int, _ b: Int) {
            let gap = Self.boxGap(nodeLo[a], nodeHi[a], other.nodeLo[b], other.nodeHi[b])
            guard gap <= limit else { return }
            heap.append((gap, a, b))
            var i = heap.count - 1
            while i > 0 {
                let parent = (i - 1) / 2
                guard heap[parent].0 > heap[i].0 else { break }
                heap.swapAt(parent, i)
                i = parent
            }
        }
        func pop() -> (Float, Int, Int)? {
            guard let top = heap.first else { return nil }
            let last = heap.removeLast()
            if !heap.isEmpty {
                heap[0] = last
                var i = 0
                while true {
                    let l = 2 * i + 1, r = l + 1
                    var m = i
                    if l < heap.count, heap[l].0 < heap[m].0 { m = l }
                    if r < heap.count, heap[r].0 < heap[m].0 { m = r }
                    guard m != i else { break }
                    heap.swapAt(m, i)
                    i = m
                }
            }
            return top
        }
        while let (gap, a, b) = pop() {
            guard gap <= limit, left > 0 else { break }
            let leafA = nodeCount[a] >= 0, leafB = other.nodeCount[b] >= 0
            if leafA && leafB {
                let fa = Int(nodeFirst[a]), fb = Int(other.nodeFirst[b])
                for i in fa..<(fa + Int(nodeCount[a])) {
                    let (a0, a1, a2) = corners(i)
                    for j in fb..<(fb + Int(other.nodeCount[b])) {
                        left -= 1
                        let (b0, b1, b2) = other.corners(j)
                        let r = Self.triangleDistance(a0, a1, a2, b0, b1, b2)
                        if r.distance <= limit {
                            best = r
                            limit = r.distance
                            if limit == 0 { return best }
                        }
                    }
                }
            } else if leafB || (!leafA && volume(a) >= other.volume(b)) {
                push(a + 1, b)
                push(Int(nodeFirst[a]), b)
            } else {
                push(a, b + 1)
                push(a, Int(other.nodeFirst[b]))
            }
        }
        return best
    }

    /// Points spread over the surface by area: `count` triangles picked at even steps of the
    /// running area (largest share first, deterministic), each giving its centroid, normal and
    /// triangle. Fewer when the mesh has fewer triangles.
    public func surfaceSamples(_ count: Int) -> [(point: Vec3, normal: Vec3, triangle: Int)] {
        let total = surfaceArea
        guard total > 0, count > 0 else { return [] }
        var result: [(point: Vec3, normal: Vec3, triangle: Int)] = []
        if triangles.count <= count {
            for t in triangles.indices {
                let (a, b, c) = corners(t)
                result.append(((a + b + c) / 3, normals[t], t))
            }
            return result
        }
        let step = total / Float(count)
        var next = step / 2, running: Float = 0
        for t in triangles.indices {
            running += areas[t]
            if running >= next {
                let (a, b, c) = corners(t)
                result.append(((a + b + c) / 3, normals[t], t))
                while next <= running { next += step }
                if result.count >= count { break }
            }
        }
        return result
    }

    // MARK: Topology

    /// For each vertex, an id shared by every vertex at the same position (to 0.1 mm).
    func weldedVertices() -> [Int32] {
        var ids: [Int64: Int32] = [:]
        ids.reserveCapacity(positions.count)
        return positions.map { p -> Int32 in
            func q(_ x: Float) -> Int64 { Int64(min(max((x * 1e4).rounded(), -1_000_000), 1_000_000)) & 0x1F_FFFF }
            let key = q(p.x) << 42 | q(p.y) << 21 | q(p.z)
            if let id = ids[key] { return id }
            let id = Int32(ids.count)
            ids[key] = id
            return id
        }
    }

    /// Edges of the mesh with vertices welded by position (to 0.1 mm): how many have one face
    /// (open) and how many three or more (non-manifold).
    public func edgeReport() -> (edges: Int, open: Int, nonManifold: Int) {
        let welded = weldedVertices()
        var counts: [Int64: Int32] = [:]
        counts.reserveCapacity(triangles.count * 3 / 2)
        for tri in triangles {
            let a = welded[Int(tri.x)], b = welded[Int(tri.y)], c = welded[Int(tri.z)]
            guard a != b, b != c, a != c else { continue }
            counts[Int64(min(a, b)) << 32 | Int64(max(a, b)), default: 0] += 1
            counts[Int64(min(b, c)) << 32 | Int64(max(b, c)), default: 0] += 1
            counts[Int64(min(c, a)) << 32 | Int64(max(c, a)), default: 0] += 1
        }
        var open = 0, many = 0
        for c in counts.values {
            if c == 1 { open += 1 } else if c > 2 { many += 1 }
        }
        return (counts.count, open, many)
    }

    /// Pairs of triangles that cross each other and share no corner (vertices welded to 0.1 mm),
    /// up to `limit` pairs, measuring at most `budget` pairs of nearby triangles.
    public func selfIntersections(limit: Int = 64, budget: Int = 400_000) -> [(Int, Int)] {
        let welded = weldedVertices()
        let corner = triangles.map { SIMD3(welded[Int($0.x)], welded[Int($0.y)], welded[Int($0.z)]) }
        var found: [(Int, Int)] = []
        var left = budget
        forEachPair(with: self) { i, j in
            left -= 1
            guard left > 0 else { return false }
            let p = corner[i], q = corner[j]
            for k in 0..<3 where p[k] == q.x || p[k] == q.y || p[k] == q.z { return true }
            let (a0, a1, a2) = corners(i), (b0, b1, b2) = corners(j)
            if Self.trianglesCross(a0, a1, a2, b0, b1, b2) {
                found.append((i, j))
                if found.count >= limit { return false }
            }
            return true
        }
        return found
    }

    // MARK: Geometry helpers

    @inline(__always) static func boxesOverlap(_ alo: Vec3, _ ahi: Vec3, _ blo: Vec3, _ bhi: Vec3) -> Bool {
        alo.x <= bhi.x && blo.x <= ahi.x && alo.y <= bhi.y && blo.y <= ahi.y && alo.z <= bhi.z && blo.z <= ahi.z
    }

    @inline(__always) static func boxGap(_ alo: Vec3, _ ahi: Vec3, _ blo: Vec3, _ bhi: Vec3) -> Float {
        length(pointwiseMax(pointwiseMax(alo - bhi, blo - ahi), .zero))
    }

    @inline(__always) static func boxDistanceSquared(_ p: Vec3, _ lo: Vec3, _ hi: Vec3) -> Float {
        let d = pointwiseMax(pointwiseMax(lo - p, p - hi), .zero)
        return dot(d, d)
    }

    @inline(__always) static func rayHitsBox(_ o: Vec3, _ inverse: Vec3, _ lo: Vec3, _ hi: Vec3, _ maxT: Float) -> Bool {
        var t0: Float = 0, t1 = maxT
        for k in 0..<3 {
            // Boxes grow by 1 µm, so a ray grazing a box's side (along a sphere's axis through its pole) isn't lost.
            let l = lo[k] - 1e-6, h = hi[k] + 1e-6
            if !inverse[k].isFinite {  // parallel to the slab
                guard o[k] >= l, o[k] <= h else { return false }
                continue
            }
            var a = (l - o[k]) * inverse[k], b = (h - o[k]) * inverse[k]
            if a > b { swap(&a, &b) }
            t0 = max(t0, a)
            t1 = min(t1, b * 1.000001 + 1e-7)
            if t0 > t1 { return false }
        }
        return true
    }

    /// Möller–Trumbore: the ray parameter where it crosses triangle a b c (either side), nil if it misses.
    @inline(__always) public static func rayTriangle(_ o: Vec3, _ d: Vec3, _ a: Vec3, _ b: Vec3, _ c: Vec3) -> Float? {
        let e1 = b - a, e2 = c - a
        let h = cross(d, e2)
        let det = dot(e1, h)
        guard abs(det) > 1e-14 else { return nil }
        let f = 1 / det
        let s = o - a
        // A little slack, so a ray through a shared corner or edge (a sphere's pole) can't slip
        // between the triangles by rounding; the doubled hits are merged by `raycast`.
        let e: Float = 1e-6
        let u = f * dot(s, h)
        guard u >= -e, u <= 1 + e else { return nil }
        let q = cross(s, e1)
        let v = f * dot(d, q)
        guard v >= -e, u + v <= 1 + e else { return nil }
        return f * dot(e2, q)
    }

    /// The point of triangle a b c closest to `p` (Ericson, Real-Time Collision Detection, 5.1.5).
    public static func closestPointOnTriangle(_ p: Vec3, _ a: Vec3, _ b: Vec3, _ c: Vec3) -> Vec3 {
        let ab = b - a, ac = c - a, ap = p - a
        let d1 = dot(ab, ap), d2 = dot(ac, ap)
        if d1 <= 0 && d2 <= 0 { return a }
        let bp = p - b
        let d3 = dot(ab, bp), d4 = dot(ac, bp)
        if d3 >= 0 && d4 <= d3 { return b }
        let vc = d1 * d4 - d3 * d2
        if vc <= 0 && d1 >= 0 && d3 <= 0 { return a + ab * (d1 / (d1 - d3)) }
        let cp = p - c
        let d5 = dot(ab, cp), d6 = dot(ac, cp)
        if d6 >= 0 && d5 <= d6 { return c }
        let vb = d5 * d2 - d1 * d6
        if vb <= 0 && d2 >= 0 && d6 <= 0 { return a + ac * (d2 / (d2 - d6)) }
        let va = d3 * d6 - d5 * d4
        if va <= 0 && (d4 - d3) >= 0 && (d5 - d6) >= 0 { return b + (c - b) * ((d4 - d3) / ((d4 - d3) + (d5 - d6))) }
        let denom = 1 / (va + vb + vc)
        return a + ab * (vb * denom) + ac * (vc * denom)
    }

    /// The closest points of segments p1 q1 and p2 q2 (Ericson 5.1.9).
    static func closestPointsOnSegments(_ p1: Vec3, _ q1: Vec3, _ p2: Vec3, _ q2: Vec3) -> (Vec3, Vec3) {
        let d1 = q1 - p1, d2 = q2 - p2, r = p1 - p2
        let a = dot(d1, d1), e = dot(d2, d2), f = dot(d2, r)
        var s: Float = 0, t: Float = 0
        if a <= 1e-14 && e <= 1e-14 { return (p1, p2) }
        if a <= 1e-14 {
            t = min(max(f / e, 0), 1)
        } else {
            let c = dot(d1, r)
            if e <= 1e-14 {
                s = min(max(-c / a, 0), 1)
            } else {
                let b = dot(d1, d2), denom = a * e - b * b
                s = denom != 0 ? min(max((b * f - c * e) / denom, 0), 1) : 0
                t = (b * s + f) / e
                if t < 0 {
                    t = 0
                    s = min(max(-c / a, 0), 1)
                } else if t > 1 {
                    t = 1
                    s = min(max((b - c) / a, 0), 1)
                }
            }
        }
        return (p1 + d1 * s, p2 + d2 * t)
    }

    /// Whether triangles a and b cross: an edge of one passes through the other (touching
    /// coplanar triangles don't count).
    public static func trianglesCross(_ a0: Vec3, _ a1: Vec3, _ a2: Vec3, _ b0: Vec3, _ b1: Vec3, _ b2: Vec3) -> Bool {
        func edgeCrosses(_ p: Vec3, _ q: Vec3, _ t0: Vec3, _ t1: Vec3, _ t2: Vec3) -> Bool {
            // The edge's ends must lie on opposite sides of the triangle's plane: an edge in (or within
            // rounding of) the plane only touches it, and Möller-Trumbore is noise there (thin coplanar
            // slivers, such as exact cuts leave on a bevel, would otherwise "cross" their neighbours).
            let n = cross(t1 - t0, t2 - t0), area = length(n)
            guard area > 0 else { return false }
            let sp = dot(p - t0, n) / area, sq = dot(q - t0, n) / area
            let tolerance = 1e-6 * max(length(q - p), 1e-3)
            guard (sp > tolerance && sq < -tolerance) || (sp < -tolerance && sq > tolerance) else { return false }
            guard let t = rayTriangle(p, q - p, t0, t1, t2) else { return false }
            return t > 1e-6 && t < 1 - 1e-6
        }
        return edgeCrosses(a0, a1, b0, b1, b2) || edgeCrosses(a1, a2, b0, b1, b2) || edgeCrosses(a2, a0, b0, b1, b2)
            || edgeCrosses(b0, b1, a0, a1, a2) || edgeCrosses(b1, b2, a0, a1, a2) || edgeCrosses(b2, b0, a0, a1, a2)
    }

    /// The distance between triangles a and b and their closest points (0 where they cross).
    public static func triangleDistance(_ a0: Vec3, _ a1: Vec3, _ a2: Vec3, _ b0: Vec3, _ b1: Vec3, _ b2: Vec3)
        -> (distance: Float, a: Vec3, b: Vec3) {
        if trianglesCross(a0, a1, a2, b0, b1, b2) {
            // A point on the crossing: where an edge passes through the other triangle.
            for (p, q, t0, t1, t2) in [(a0, a1, b0, b1, b2), (a1, a2, b0, b1, b2), (a2, a0, b0, b1, b2),
                                       (b0, b1, a0, a1, a2), (b1, b2, a0, a1, a2), (b2, b0, a0, a1, a2)] {
                if let t = rayTriangle(p, q - p, t0, t1, t2), t > 1e-6, t < 1 - 1e-6 {
                    let x = p + (q - p) * t
                    return (0, x, x)
                }
            }
        }
        var best: (distance: Float, a: Vec3, b: Vec3) = (.greatestFiniteMagnitude, a0, b0)
        func consider(_ p: Vec3, _ q: Vec3) {
            let d = dot(p - q, p - q)
            if d < best.distance { best = (d, p, q) }
        }
        for p in [a0, a1, a2] { consider(p, closestPointOnTriangle(p, b0, b1, b2)) }
        for q in [b0, b1, b2] { consider(closestPointOnTriangle(q, a0, a1, a2), q) }
        for (p, q) in [(a0, a1), (a1, a2), (a2, a0)] {
            for (r, s) in [(b0, b1), (b1, b2), (b2, b0)] {
                let (x, y) = closestPointsOnSegments(p, q, r, s)
                consider(x, y)
            }
        }
        return (best.distance.squareRoot(), best.a, best.b)
    }
}

// MARK: - A whole build

/// Every placed part of a mesh build with its triangles under a hierarchy, and the queries over
/// them (see the notes at the top of MeshBuildSurface.swift). Build it once and ask many questions.
public final class MeshBuildSurface: @unchecked Sendable {
    /// One placed part with a mesh.
    public struct Part: Sendable {
        public var placed: MeshBuildPlacedPart
        /// Its triangles in the model's space.
        public var mesh: MeshSurfaceBVH
        /// Its index in the placed parts the surface was made from.
        public var index: Int
        public var name: String { placed.part.name }
    }

    /// Where a ray or a closest-point query met a part.
    public struct Hit: Sendable {
        /// The point in the model's space.
        public var point: Vec3
        /// The triangle's outward normal there (unit).
        public var normal: Vec3
        /// Index into `parts`.
        public var part: Int
        public var name: String
        /// Along the ray (meters), or from the query point.
        public var distance: Float
        public var triangle: Int
        /// A ray: whether it enters the surface there (the front face); closest points: true.
        public var entering: Bool
    }

    /// How two parts sit against each other (`proximity(_:_:)`).
    public struct Proximity: Sendable {
        /// The gap between their surfaces (0 when they touch or cross).
        public var distance: Float
        /// The closest points (where they cross, a point on the crossing).
        public var pointA: Vec3
        public var pointB: Vec3
        /// Whether their surfaces cross.
        public var crossing: Bool
        /// How deep the deeper of the two goes into the other (the furthest sample point inside it
        /// from its surface), 0 when neither is inside the other or the other isn't closed.
        public var depth: Float
        /// The share of A's surface inside B, and of B's inside A (0-1; 0 when the other isn't closed).
        public var insideA: Float
        public var insideB: Float
        /// The deepest inside point and the nearest point of the other surface (nil: none inside).
        public var deepest: (point: Vec3, surface: Vec3)?
        /// Which part `deepest` belongs to: 0 for A, 1 for B.
        public var deepestPart: Int
    }

    /// Placed parts with a mesh, in placement order.
    public let parts: [Part]
    /// The parts (groups included) without a mesh.
    public let groups: [MeshBuildPlacedPart]
    /// Whether each part is closed, worked out when first asked (guarded by `lock`).
    private var closedCache: [Bool?]
    private let lock = NSLock()

    public convenience init(_ build: MeshBuild) {
        self.init(placed: build.placedParts())
    }

    public init(placed: [MeshBuildPlacedPart]) {
        var parts: [Part] = [], groups: [MeshBuildPlacedPart] = []
        for (i, p) in placed.enumerated() {
            if let g = p.geometry, let mesh = MeshSurfaceBVH(g, matrix: p.matrix) {
                parts.append(Part(placed: p, mesh: mesh, index: i))
            } else {
                groups.append(p)
            }
        }
        self.parts = parts
        self.groups = groups
        closedCache = [Bool?](repeating: nil, count: parts.count)
    }

    /// The index of the first part named `name`.
    public func index(of name: String) -> Int? { parts.firstIndex { $0.name == name } }

    /// Whether part `i`'s surface is closed (every edge has a face on both sides, vertices welded by position).
    public func isClosed(_ i: Int) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        if let known = closedCache[i] { return known }
        let closed = parts[i].mesh.edgeReport().open == 0
        closedCache[i] = closed
        return closed
    }

    /// The overall box of the parts (nil: none).
    public var bounds: (lo: Vec3, hi: Vec3)? {
        guard !parts.isEmpty else { return nil }
        return (parts.map(\.mesh.lo).reduce(Vec3(repeating: .infinity), pointwiseMin),
                parts.map(\.mesh.hi).reduce(Vec3(repeating: -.infinity), pointwiseMax))
    }

    private func hit(_ part: Int, triangle: Int, point: Vec3, distance: Float, direction: Vec3?) -> Hit {
        let n = parts[part].mesh.normals[triangle]
        return Hit(point: point, normal: n, part: part, name: parts[part].name, distance: distance, triangle: triangle,
                   entering: direction.map { dot($0, n) < 0 } ?? true)
    }

    /// Where the ray from `origin` along `direction` crosses the parts (`only`: just those, by
    /// index), nearest first, at most `limit` hits within `maxDistance` meters.
    public func raycast(from origin: Vec3, direction: Vec3, maxDistance: Float = .infinity, only: Set<Int>? = nil,
                        limit: Int = 64) -> [Hit] {
        let l = length(direction)
        guard l > 0 else { return [] }
        let d = direction / l
        var hits: [Hit] = []
        for (i, part) in parts.enumerated() where only?.contains(i) ?? true {
            for (t, triangle) in part.mesh.raycast(from: origin, direction: d, maxDistance: maxDistance) {
                hits.append(hit(i, triangle: triangle, point: origin + d * t, distance: t, direction: d))
            }
        }
        return Array(hits.sorted { $0.distance < $1.distance }.prefix(limit))
    }

    /// The nearest point of the parts' surfaces (`only`: just those) to `p`.
    public func closestPoint(to p: Vec3, only: Set<Int>? = nil) -> Hit? {
        var best: Hit?
        for (i, part) in parts.enumerated() where only?.contains(i) ?? true {
            let limit = best?.distance ?? .infinity
            guard MeshSurfaceBVH.boxDistanceSquared(p, part.mesh.lo, part.mesh.hi) <= limit * limit || best == nil,
                  let c = part.mesh.closestPoint(to: p, maxDistance: limit) else { continue }
            if best == nil || c.distance < best!.distance { best = hit(i, triangle: c.triangle, point: c.point, distance: c.distance, direction: nil) }
        }
        return best
    }

    /// Part `part`'s surface seen from `toViewer` (a direction from the model toward the eye):
    /// the first point of that part along the line through `through` (default: its box's center)
    /// looking back along `-toViewer`. Other parts don't block it. Nil when the line misses the part.
    public func surfacePoint(part: Int, toViewer: Vec3, through: Vec3? = nil) -> Hit? {
        let l = length(toViewer)
        guard l > 0 else { return nil }
        let toward = toViewer / l
        let mesh = parts[part].mesh
        let center = through ?? (mesh.lo + mesh.hi) / 2
        let reach = length(mesh.hi - mesh.lo) + length(center - (mesh.lo + mesh.hi) / 2) + 1
        let origin = center + toward * reach
        guard let first = mesh.firstHit(from: origin, direction: -toward, maxDistance: reach * 2) else { return nil }
        return hit(part, triangle: first.triangle, point: origin - toward * first.t, distance: first.t, direction: -toward)
    }

    // MARK: Sections

    /// One part's outline where a plane cuts it.
    public struct Section: Sendable {
        public var part: Int
        public var name: String
        /// Chains of points in the model's space (closed loops repeat no point; see `closed`).
        public var polylines: [[Vec3]]
        public var closed: [Bool]
        /// The cut's box in the model's space.
        public var lo: Vec3
        public var hi: Vec3
    }

    /// Each part's cut by the plane where coordinate `axis` (0 x, 1 y, 2 z) equals `value`, its
    /// segments chained into polylines and simplified to `tolerance` meters (Douglas–Peucker).
    public func section(axis: Int, at value: Float, only: Set<Int>? = nil, tolerance: Float = 0.001) -> [Section] {
        var result: [Section] = []
        for (i, part) in parts.enumerated() where only?.contains(i) ?? true {
            let mesh = part.mesh
            guard mesh.lo[axis] <= value, mesh.hi[axis] >= value else { continue }
            var segments: [(Vec3, Vec3)] = []
            var lo = mesh.lo, hi = mesh.hi
            lo[axis] = value - 1e-6
            hi[axis] = value + 1e-6
            mesh.forEachTriangle(overlapping: lo, hi) { t in
                let (a, b, c) = mesh.corners(t)
                if let s = Self.cut(a, b, c, axis: axis, value: value) { segments.append(s) }
            }
            guard !segments.isEmpty else { continue }
            let chains = Self.chain(segments)
            var polylines: [[Vec3]] = [], closed: [Bool] = []
            var clo = Vec3(repeating: .infinity), chi = Vec3(repeating: -.infinity)
            for (points, isClosed) in chains {
                for p in points {
                    clo = pointwiseMin(clo, p)
                    chi = pointwiseMax(chi, p)
                }
                polylines.append(Self.simplify(points, closed: isClosed, tolerance: tolerance))
                closed.append(isClosed)
            }
            result.append(Section(part: i, name: part.name, polylines: polylines, closed: closed, lo: clo, hi: chi))
        }
        return result
    }

    /// The segment where the plane cuts triangle a b c (nil: it doesn't, or only touches a corner).
    static func cut(_ a: Vec3, _ b: Vec3, _ c: Vec3, axis: Int, value: Float) -> (Vec3, Vec3)? {
        let p = [a, b, c]
        // Points exactly on the plane count as above it, so a mesh edge on the plane is cut once.
        let side = p.map { $0[axis] >= value }
        guard side.contains(true), side.contains(false) else { return nil }
        var ends: [Vec3] = []
        for k in 0..<3 where side[k] != side[(k + 1) % 3] {
            let u = p[k], v = p[(k + 1) % 3]
            let t = (value - u[axis]) / (v[axis] - u[axis])
            var x = u + (v - u) * t
            x[axis] = value
            ends.append(x)
        }
        return ends.count == 2 ? (ends[0], ends[1]) : nil
    }

    /// Segments joined at shared ends (to 0.01 mm) into chains: (points, closed).
    static func chain(_ segments: [(Vec3, Vec3)]) -> [([Vec3], Bool)] {
        func key(_ p: Vec3) -> SIMD3<Int32> {
            SIMD3(Int32((p.x * 1e5).rounded()), Int32((p.y * 1e5).rounded()), Int32((p.z * 1e5).rounded()))
        }
        var ends: [SIMD3<Int32>: [Int]] = [:]
        for (i, s) in segments.enumerated() {
            ends[key(s.0), default: []].append(i)
            ends[key(s.1), default: []].append(i)
        }
        var used = [Bool](repeating: false, count: segments.count)
        var chains: [([Vec3], Bool)] = []
        func next(from p: Vec3) -> (Int, Vec3)? {
            for i in ends[key(p)] ?? [] where !used[i] {
                let s = segments[i]
                return (i, key(s.0) == key(p) ? s.1 : s.0)
            }
            return nil
        }
        for start in segments.indices where !used[start] {
            used[start] = true
            var points = [segments[start].0, segments[start].1]
            while let (i, p) = next(from: points[points.count - 1]) {
                used[i] = true
                points.append(p)
            }
            // Extend backwards from the start as well (an open chain begun in its middle).
            while let (i, p) = next(from: points[0]) {
                used[i] = true
                points.insert(p, at: 0)
            }
            let isClosed = points.count > 3 && key(points[0]) == key(points[points.count - 1])
            if isClosed { points.removeLast() }
            chains.append((points, isClosed))
        }
        return chains
    }

    /// Douglas–Peucker simplification of a chain (a closed one is split at its two furthest points).
    static func simplify(_ points: [Vec3], closed: Bool, tolerance: Float) -> [Vec3] {
        guard points.count > 3 else { return points }
        func run(_ p: ArraySlice<Vec3>) -> [Vec3] {
            guard p.count > 2, let first = p.first, let last = p.last else { return Array(p) }
            let d = last - first, l2 = dot(d, d)
            var worst = 0, worstDistance: Float = -1
            for k in (p.startIndex + 1)..<(p.endIndex - 1) {
                let q = p[k] - first
                let t = l2 > 0 ? min(max(dot(q, d) / l2, 0), 1) : 0
                let e = length(q - d * t)
                if e > worstDistance { (worst, worstDistance) = (k, e) }
            }
            guard worstDistance > tolerance else { return [first, last] }
            let left = run(p[p.startIndex...worst]), right = run(p[worst..<p.endIndex])
            return Array(left.dropLast()) + right
        }
        guard closed else { return run(points[...]) }
        // Split at the point furthest from the first.
        var far = 0, farDistance: Float = -1
        for (k, p) in points.enumerated() where length(p - points[0]) > farDistance { (far, farDistance) = (k, length(p - points[0])) }
        let a = run(points[0...far]), b = run((points[far...] + [points[0]])[...])
        return Array(a.dropLast()) + Array(b.dropLast())
    }

    // MARK: Two parts

    /// How parts `a` and `b` sit against each other: the gap between their surfaces or, where they
    /// cross, how deep one goes into the other (measured on `samples` points of each surface;
    /// only into a closed part). `maxDistance`: gaps beyond it are reported as that.
    public func proximity(_ a: Int, _ b: Int, samples: Int = 96, maxDistance: Float = .infinity) -> Proximity {
        let ma = parts[a].mesh, mb = parts[b].mesh
        let limit = maxDistance == .infinity ? max(length(ma.hi - ma.lo), length(mb.hi - mb.lo)) + MeshSurfaceBVH.boxGap(ma.lo, ma.hi, mb.lo, mb.hi) + 1 : maxDistance
        let closest = ma.closestPoints(to: mb, maxDistance: limit)
        var result = Proximity(distance: closest?.distance ?? limit, pointA: closest?.a ?? ma.lo, pointB: closest?.b ?? mb.lo,
                               crossing: closest?.distance == 0, depth: 0, insideA: 0, insideB: 0, deepest: nil, deepestPart: 0)
        guard MeshSurfaceBVH.boxesOverlap(ma.lo, ma.hi, mb.lo, mb.hi) else { return result }
        let a2b = inside(of: b, samplesOf: a, count: samples), b2a = inside(of: a, samplesOf: b, count: samples)
        result.insideA = a2b.share
        result.insideB = b2a.share
        if let d = a2b.deepest, d.depth >= (b2a.deepest?.depth ?? 0) {
            result.depth = d.depth
            result.deepest = (d.point, d.surface)
            result.deepestPart = 0
        } else if let d = b2a.deepest {
            result.depth = d.depth
            result.deepest = (d.point, d.surface)
            result.deepestPart = 1
        }
        return result
    }

    /// How much of part `inner`'s surface is inside part `outer` (closed parts only; else 0):
    /// the share of `count` area-spread samples inside, and the deepest of them with its distance
    /// to `outer`'s surface and the nearest point there.
    public func inside(of outer: Int, samplesOf inner: Int, count: Int = 96)
        -> (share: Float, deepest: (point: Vec3, surface: Vec3, depth: Float)?) {
        guard isClosed(outer) else { return (0, nil) }
        let mo = parts[outer].mesh
        let samples = parts[inner].mesh.surfaceSamples(count)
        guard !samples.isEmpty else { return (0, nil) }
        var insideCount = 0
        var deepest: (point: Vec3, surface: Vec3, depth: Float)?
        for s in samples where mo.contains(s.point) {
            insideCount += 1
            if let c = mo.closestPoint(to: s.point), c.distance > (deepest?.depth ?? 0) { deepest = (s.point, c.point, c.distance) }
        }
        return (Float(insideCount) / Float(samples.count), deepest)
    }

    // MARK: One part

    /// The thinnest wall of part `i` (closed parts): from `samples` points spread over its surface,
    /// the distance straight in to where the surface is left again. Nil for open parts or when no
    /// ray finds the other side.
    public func thinnestWall(_ i: Int, samples: Int = 128) -> (thickness: Float, point: Vec3)? {
        guard isClosed(i) else { return nil }
        let mesh = parts[i].mesh
        let reach = length(mesh.hi - mesh.lo) + 1
        var best: (thickness: Float, point: Vec3)?
        for s in mesh.surfaceSamples(samples) {
            let inward = -s.normal
            let origin = s.point + inward * 1e-6
            // Leaving the solid: the far side's outward normal points along the ray.
            guard let hit = mesh.firstHit(from: origin, direction: inward, maxDistance: reach,
                                          accept: { $0 != s.triangle }) else { continue }
            guard dot(mesh.normals[hit.triangle], inward) > 0.2 else { continue }
            if best == nil || hit.t < best!.thickness { best = (hit.t, s.point) }
        }
        return best
    }
}
