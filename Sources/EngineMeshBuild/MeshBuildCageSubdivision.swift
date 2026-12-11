#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineAssets

// Catmull-Clark subdivision with semi-sharp creases, the way OpenSubdiv does it (Sdc "catmark"
// scheme, uniform creasing, boundary edges sharpened: VTX_BOUNDARY_EDGE_ONLY). Pure and
// platform independent; MeshBuildCage.swift turns its result into a part's mesh.
//
// Rules (Catmull & Clark 1978; DeRose, Kass & Truong, "Subdivision Surfaces in Character
// Animation", SIGGRAPH 1998; OpenSubdiv sdc/crease.cpp and sdc/catmarkScheme.h):
// - Face point: the average of the face's points.
// - Edge point: smooth (sharpness 0) (v0 + v1 + f0 + f1) / 4 with the two faces' points; sharp
//   (sharpness >= 1, a boundary edge, or an edge of 3+ faces) the midpoint; in between, the two
//   blended by the sharpness.
// - Vertex point by rule, from the number of sharp edges at it (sharpness > 0): smooth (0 or 1, a
//   "dart") (Q + 2R + (n - 3)v) / n with Q the faces' and R the edges' midpoints' averages; crease
//   (2) (6v + a + b) / 8 along the two sharp edges; corner (3+, or a corner point) stays put.
//   When the rule changes from this level to the next (a semi-sharp edge wears off), the old and
//   new rules' points are blended by the average sharpness of the edges that wore off, capped at 1
//   (OpenSubdiv's `ComputeFractionalWeightAtVertex`).
// - Children's sharpness: each level takes 1 off (uniform rule; 10 is "infinite" and stays).
// - Limit: after the last level every point is moved to where it would end up after infinitely
//   many levels (smooth: n/(n+5) of itself, 4/(n(n+5)) per edge neighbour and 1/(n(n+5)) per
//   diagonal; crease: (a + 4v + b) / 6; corner: itself), and smooth points get the limit
//   surface's normal from its tangent masks (Halstead, Kass & DeRose 1993).
//
// Every level's points are weighted sums of the previous level's (`MeshBuildCageStencil` rows);
// the cage's own points stay first at every level (point i of the cage is point i of each level),
// so a rigging pass can weight the cage and carry the weights to the smooth mesh.

/// Sparse rows: row r is Σ weight · parent point.
public struct MeshBuildCageStencil: Equatable, Sendable {
    public var start: [Int32] = [0]
    public var index: [Int32] = []
    public var weight: [Float] = []

    public var rows: Int { start.count - 1 }

    /// Row `r` as (parent index, weight) pairs.
    public func row(_ r: Int) -> [(Int, Float)] {
        (Int(start[r])..<Int(start[r + 1])).map { (Int(index[$0]), weight[$0]) }
    }

    mutating func append(_ entries: [(Int32, Float)]) {
        // Merge repeated indices (small rows: linear is fine).
        var merged: [(Int32, Float)] = []
        merged.reserveCapacity(entries.count)
        for (i, w) in entries {
            if let k = merged.firstIndex(where: { $0.0 == i }) { merged[k].1 += w } else { merged.append((i, w)) }
        }
        for (i, w) in merged where w != 0 {
            index.append(i)
            weight.append(w)
        }
        start.append(Int32(index.count))
    }

    func apply(_ points: [Vec3]) -> [Vec3] {
        var out = [Vec3](repeating: .zero, count: rows)
        for r in 0..<rows {
            var p = Vec3.zero
            for k in Int(start[r])..<Int(start[r + 1]) { p += points[Int(index[k])] * weight[k] }
            out[r] = p
        }
        return out
    }
}

/// One level of a subdivided cage: its faces, edges and sharpness.
struct MeshBuildCageLevel {
    var vertexCount: Int
    /// Face f's points are `faceVerts[faceStart[f]..<faceStart[f + 1]]`, counter-clockwise from outside.
    var faceStart: [Int32]
    var faceVerts: [Int32]
    /// Parallel to `faceVerts`: the edge from that corner to the next.
    var faceEdges: [Int32] = []
    var edgeA: [Int32] = []
    var edgeB: [Int32] = []
    /// As written (0...10), before boundaries are counted.
    var edgeSharpness: [Float] = []
    var edgeFaceCount: [Int32] = []
    var edgeFaces: [[Int32]] = []
    var vertexSharpness: [Float]
    var vertexEdges: [[Int32]] = []
    var vertexFaces: [[Int32]] = []

    var faceCount: Int { faceStart.count - 1 }

    func face(_ f: Int) -> ArraySlice<Int32> { faceVerts[Int(faceStart[f])..<Int(faceStart[f + 1])] }

    static func key(_ a: Int32, _ b: Int32) -> UInt64 {
        let lo = min(a, b), hi = max(a, b)
        return UInt64(UInt32(bitPattern: lo)) << 32 | UInt64(UInt32(bitPattern: hi))
    }

    /// Builds the edges and adjacency; `sharpness(key)` gives each edge's written sharpness.
    init(vertexCount: Int, faceStart: [Int32], faceVerts: [Int32], vertexSharpness: [Float], sharpness: (UInt64) -> Float) {
        self.vertexCount = vertexCount
        self.faceStart = faceStart
        self.faceVerts = faceVerts
        self.vertexSharpness = vertexSharpness
        var edgeOf: [UInt64: Int32] = [:]
        edgeOf.reserveCapacity(faceVerts.count)
        faceEdges = [Int32](repeating: 0, count: faceVerts.count)
        vertexEdges = [[Int32]](repeating: [], count: vertexCount)
        vertexFaces = [[Int32]](repeating: [], count: vertexCount)
        for f in 0..<(faceStart.count - 1) {
            let s = Int(faceStart[f]), e = Int(faceStart[f + 1]), n = e - s
            for k in 0..<n {
                let a = faceVerts[s + k], b = faceVerts[s + (k + 1) % n]
                let key = Self.key(a, b)
                let edge: Int32
                if let existing = edgeOf[key] {
                    edge = existing
                } else {
                    edge = Int32(edgeA.count)
                    edgeOf[key] = edge
                    edgeA.append(a)
                    edgeB.append(b)
                    edgeSharpness.append(sharpness(key))
                    edgeFaces.append([])
                    vertexEdges[Int(a)].append(edge)
                    vertexEdges[Int(b)].append(edge)
                }
                faceEdges[s + k] = edge
                edgeFaces[Int(edge)].append(Int32(f))
                vertexFaces[Int(a)].append(Int32(f))
            }
        }
        edgeFaceCount = edgeFaces.map { Int32($0.count) }
    }

    /// The edge's sharpness for the rules: boundary and non-manifold edges are sharp for good.
    func effectiveSharpness(_ e: Int) -> Float {
        edgeFaceCount[e] == 2 ? edgeSharpness[e] : MeshBuildCrease.infinite
    }

    static func decrement(_ s: Float) -> Float {
        s >= MeshBuildCrease.infinite ? MeshBuildCrease.infinite : max(s - 1, 0)
    }

    enum Rule { case smooth, crease, corner }

    /// The rule at vertex `v` with edge sharpness from `sharp` and its own `corner` sharpness.
    func rule(_ v: Int, vertexSharp: Float, sharp: (Int) -> Float) -> Rule {
        if vertexFaces[v].isEmpty || vertexSharp > 0 { return .corner }
        let count = vertexEdges[v].reduce(0) { $0 + (sharp(Int($1)) > 0 ? 1 : 0) }
        return count > 2 ? .corner : count == 2 ? .crease : .smooth
    }

    func other(_ e: Int, _ v: Int32) -> Int32 { edgeA[e] == v ? edgeB[e] : edgeA[e] }

    /// One Catmull-Clark step: the next level and the rows that make its points from this level's.
    func refined() -> (MeshBuildCageLevel, MeshBuildCageStencil) {
        let V = vertexCount, E = edgeA.count, F = faceCount
        var stencil = MeshBuildCageStencil()
        stencil.start.reserveCapacity(V + E + F + 1)
        func faceRow(_ f: Int, scale: Float) -> [(Int32, Float)] {
            let verts = face(f)
            let w = scale / Float(verts.count)
            return verts.map { ($0, w) }
        }
        // Vertex points first, so the cage's points keep their indices.
        for v in 0..<V {
            let parentSharp: (Int) -> Float = { effectiveSharpness($0) }
            let nextSharp: (Int) -> Float = { e in edgeFaceCount[e] == 2 ? Self.decrement(edgeSharpness[e]) : MeshBuildCrease.infinite }
            let parentRule = rule(v, vertexSharp: vertexSharpness[v], sharp: parentSharp)
            var row = vertexRow(v, rule: parentRule, sharp: parentSharp)
            if parentRule != .smooth {
                // A crease wearing off: blend toward the next level's rule.
                let childRule = rule(v, vertexSharp: Self.decrement(vertexSharpness[v]), sharp: nextSharp)
                if childRule != parentRule {
                    var sum: Float = 0, count = 0
                    if vertexSharpness[v] > 0 && Self.decrement(vertexSharpness[v]) <= 0 { sum += vertexSharpness[v]; count += 1 }
                    for e in vertexEdges[v] {
                        let s = effectiveSharpness(Int(e))
                        if s > 0 && Self.decrement(s) <= 0 { sum += s; count += 1 }
                    }
                    let w = count == 0 ? 0 : min(sum / Float(count), 1)
                    if w < 1 {
                        let child = vertexRow(v, rule: childRule, sharp: nextSharp)
                        row = row.map { ($0.0, $0.1 * w) } + child.map { ($0.0, $0.1 * (1 - w)) }
                    }
                }
            }
            stencil.append(row)
        }
        for e in 0..<E {
            let a = edgeA[e], b = edgeB[e]
            let s = effectiveSharpness(e)
            let sharpRow: [(Int32, Float)] = [(a, 0.5), (b, 0.5)]
            if s >= 1 {
                stencil.append(sharpRow)
                continue
            }
            var smooth: [(Int32, Float)] = [(a, 0.25), (b, 0.25)]
            for f in edgeFaces[e] { smooth += faceRow(Int(f), scale: 0.25) }
            if s <= 0 {
                stencil.append(smooth)
            } else {
                stencil.append(smooth.map { ($0.0, $0.1 * (1 - s)) } + sharpRow.map { ($0.0, $0.1 * s) })
            }
        }
        for f in 0..<F { stencil.append(faceRow(f, scale: 1)) }

        // Child faces: a quad per corner (corner, next edge's point, face point, previous edge's point).
        var childStart: [Int32] = [0], childVerts: [Int32] = []
        childVerts.reserveCapacity(faceVerts.count * 4)
        var childSharp: [UInt64: Float] = [:]
        for f in 0..<F {
            let s = Int(faceStart[f]), n = Int(faceStart[f + 1]) - s
            let fp = Int32(V + E + f)
            for k in 0..<n {
                let v = faceVerts[s + k]
                let next = Int32(V) + faceEdges[s + k], prev = Int32(V) + faceEdges[s + (k + n - 1) % n]
                childVerts += [v, next, fp, prev]
                childStart.append(Int32(childVerts.count))
            }
        }
        for e in 0..<E where edgeSharpness[e] > 0 && edgeFaceCount[e] == 2 {
            let s = Self.decrement(edgeSharpness[e])
            guard s > 0 else { continue }
            let mid = Int32(V + e)
            childSharp[Self.key(edgeA[e], mid)] = s
            childSharp[Self.key(mid, edgeB[e])] = s
        }
        var childVertexSharpness = [Float](repeating: 0, count: V + E + F)
        for v in 0..<V { childVertexSharpness[v] = Self.decrement(vertexSharpness[v]) }
        let child = MeshBuildCageLevel(vertexCount: V + E + F, faceStart: childStart, faceVerts: childVerts,
                                       vertexSharpness: childVertexSharpness) { childSharp[$0] ?? 0 }
        return (child, stencil)
    }

    /// The vertex point's row under rule `r`, with `sharp` telling which edges are sharp.
    private func vertexRow(_ v: Int, rule r: Rule, sharp: (Int) -> Float) -> [(Int32, Float)] {
        let vi = Int32(v)
        switch r {
        case .corner: return [(vi, 1)]
        case .crease:
            // Along the two sharp edges: (6v + a + b) / 8.
            let sharpEdges = vertexEdges[v].filter { sharp(Int($0)) > 0 }
            guard sharpEdges.count >= 2 else { return [(vi, 1)] }
            return [(vi, 0.75), (other(Int(sharpEdges[0]), vi), 0.125), (other(Int(sharpEdges[1]), vi), 0.125)]
        case .smooth:
            // (Q + 2R + (n - 3) v) / n: Q the faces' points' average, R the edges' midpoints' average.
            let edges = vertexEdges[v], faces = vertexFaces[v]
            let n = Float(edges.count)
            guard n >= 2, !faces.isEmpty else { return [(vi, 1)] }
            var row: [(Int32, Float)] = [(vi, (n - 3) / n)]
            let q = 1 / (n * Float(faces.count))
            for f in faces {
                let verts = face(Int(f))
                for p in verts { row.append((p, q / Float(verts.count))) }
            }
            let r = 1 / (n * n)
            for e in edges {
                row.append((vi, r))
                row.append((other(Int(e), vi), r))
            }
            return row
        }
    }

    // MARK: Limit

    /// The ring around smooth vertex `v` of a quad mesh, in order: edge neighbours and the
    /// diagonal of the quad after each. Nil where the ring isn't a simple closed fan of quads.
    func ring(_ v: Int) -> (edges: [Int32], diagonals: [Int32])? {
        let faces = vertexFaces[v]
        guard faces.count >= 3, faces.count == vertexEdges[v].count else { return nil }
        // In each quad: (previous, diagonal, next) around its corner at v.
        var byPrevious: [Int32: (diagonal: Int32, next: Int32)] = [:]
        for f in faces {
            let verts = Array(face(Int(f)))
            guard verts.count == 4, let k = verts.firstIndex(of: Int32(v)) else { return nil }
            let previous = verts[(k + 3) % 4]
            guard byPrevious[previous] == nil else { return nil }
            byPrevious[previous] = (verts[(k + 2) % 4], verts[(k + 1) % 4])
        }
        guard let first = byPrevious.keys.min() else { return nil }
        var edges: [Int32] = [], diagonals: [Int32] = []
        var current = first
        for _ in 0..<faces.count {
            guard let step = byPrevious[current] else { return nil }
            edges.append(current)
            diagonals.append(step.diagonal)
            current = step.next
        }
        return current == first ? (edges, diagonals) : nil
    }

    /// Rows moving every point to the limit surface (a quad mesh: level 1 or more).
    func limitStencil() -> MeshBuildCageStencil {
        var stencil = MeshBuildCageStencil()
        for v in 0..<vertexCount {
            let vi = Int32(v)
            switch rule(v, vertexSharp: vertexSharpness[v], sharp: { effectiveSharpness($0) }) {
            case .corner:
                stencil.append([(vi, 1)])
            case .crease:
                let sharpEdges = vertexEdges[v].filter { effectiveSharpness(Int($0)) > 0 }
                stencil.append([(vi, 4 / 6), (other(Int(sharpEdges[0]), vi), 1 / 6), (other(Int(sharpEdges[1]), vi), 1 / 6)])
            case .smooth:
                guard let ring = ring(v) else {
                    stencil.append([(vi, 1)])
                    continue
                }
                let n = Float(ring.edges.count), d = n * (n + 5)
                var row: [(Int32, Float)] = [(vi, n / (n + 5))]
                for e in ring.edges { row.append((e, 4 / d)) }
                for f in ring.diagonals { row.append((f, 1 / d)) }
                stencil.append(row)
            }
        }
        return stencil
    }

    /// The limit surface's normal at smooth vertex `v` (from this level's points), nil where it has
    /// no ordered ring of quads. Halstead, Kass & DeRose 1993 tangent masks; the sign is the caller's.
    func limitNormal(_ v: Int, points: [Vec3]) -> Vec3? {
        guard let ring = ring(v) else { return nil }
        let n = ring.edges.count
        let theta = 2 * Float.pi / Float(n)
        let a = 1 + cosf(theta) + cosf(theta / 2) * (2 * (9 + cosf(theta))).squareRoot()
        var t1 = Vec3.zero, t2 = Vec3.zero
        for i in 0..<n {
            let c0 = cosf(theta * Float(i)), c1 = cosf(theta * Float(i + 1))
            let s0 = sinf(theta * Float(i)), s1 = sinf(theta * Float(i + 1))
            let e = points[Int(ring.edges[i])], f = points[Int(ring.diagonals[i])]
            t1 += e * (a * c0) + f * (c0 + c1)
            t2 += e * (a * s0) + f * (s0 + s1)
        }
        let normal = cross(t1, t2)
        let l = length(normal)
        return l > 1e-12 ? normal / l : nil
    }
}
