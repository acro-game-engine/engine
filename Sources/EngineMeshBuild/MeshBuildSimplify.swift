#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Sculpt decimation (a sculpt's `simplify`, its detail levels and its `bake` low mesh): fewer
// triangles where the surface is flat or gently curved, the same shape within a tolerance.
//
// The method is Garland and Heckbert's quadric error metric ("Surface Simplification Using
// Quadric Error Metrics", SIGGRAPH 1997) with half-edge collapses in the style of meshoptimizer's
// simplifier (Arseny Kapoulkine, src/simplifier.cpp): a vertex merges into one of its neighbors
// (so every kept vertex is an original one, on the surface, with its own field normal and paint),
// ordered by the error the merge adds, in passes that each collapse non-overlapping edges.
//
// - Quadrics: each vertex starts with the area-weighted planes of its triangles; a collapse u→v
//   costs Q_u(p_v) / area (the mean squared distance from v to the planes u stood for) and adds
//   Q_u to Q_v. Feature edges add planes through the edge perpendicular to each side's face
//   (Garland-Heckbert's boundary constraint), so feature lines don't wander.
// - Features (meshoptimizer's vertex kinds): an edge is a feature where its two triangles belong
//   to different classes (look boundaries, texture charts) or meet at more than the crease angle
//   (40°, the sculpt's hard-edge split). A vertex on two feature edges lies on a feature line and
//   may only slide along it (collapse along one of its feature edges); a vertex on one or three or
//   more (an end, a corner, a junction) and every `locked` vertex (blend bands of vertex paint,
//   non-manifold spots) never moves. Seams therefore stay where they were, only with fewer points.
// - Validity: the link condition (the edge's two ends share only the two opposite vertices, so the
//   surface stays a manifold), no triangle may turn more than ~75° (no flips or folds), and when a
//   `distance` function is given (the sculpt's signed distance field) every new edge's midpoint and
//   triangle's center must lie within the tolerance of the true surface: a bound on how far the
//   silhouette moves, which the quadric alone (a mean) doesn't give.
// - Runs are progressive: `run` can be called again with a larger tolerance or a smaller target
//   (detail levels), continuing from the previous result.

/// A welded triangle surface being decimated (see the notes at the top of this file).
struct MeshBuildSimplifier {
    /// The quadric of a set of planes: the symmetric 4x4 matrix's 10 entries, plus the total area.
    struct Quadric {
        var a00 = 0.0, a01 = 0.0, a02 = 0.0, a11 = 0.0, a12 = 0.0, a22 = 0.0
        var b0 = 0.0, b1 = 0.0, b2 = 0.0, c = 0.0
        var weight = 0.0

        /// Adds the plane n·p + d = 0 (n unit) weighted by `w`.
        mutating func addPlane(_ n: Vec3, _ d: Double, weight w: Double, countsArea: Bool = true) {
            let x = Double(n.x), y = Double(n.y), z = Double(n.z)
            a00 += w * x * x; a01 += w * x * y; a02 += w * x * z
            a11 += w * y * y; a12 += w * y * z; a22 += w * z * z
            b0 += w * x * d; b1 += w * y * d; b2 += w * z * d
            c += w * d * d
            if countsArea { weight += w }
        }

        mutating func add(_ q: Quadric) {
            a00 += q.a00; a01 += q.a01; a02 += q.a02; a11 += q.a11; a12 += q.a12; a22 += q.a22
            b0 += q.b0; b1 += q.b1; b2 += q.b2; c += q.c
            weight += q.weight
        }

        /// The weighted sum of squared distances from `p` to the planes.
        func error(_ p: Vec3) -> Double {
            let x = Double(p.x), y = Double(p.y), z = Double(p.z)
            let r = x * (a00 * x + a01 * y + a02 * z) + y * (a01 * x + a11 * y + a12 * z) + z * (a02 * x + a12 * y + a22 * z)
            return max(r + 2 * (b0 * x + b1 * y + b2 * z) + c, 0)
        }
    }

    static let creaseAngle: Float = 40

    let positions: [Vec3]
    /// Live triangles (a dead one has x = -1).
    private(set) var triangles: [SIMD3<Int32>]
    /// Each triangle's class: edges between different classes are features.
    let classes: [Int32]
    private var quadrics: [Quadric]
    private var locked: [Bool]
    /// Feature edges (smaller index << 32 | larger) and each vertex's count of them.
    private var features: Set<UInt64> = []
    private var featureCount: [Int32]
    private(set) var liveCount: Int
    /// Per-vertex paint (blend weights): a vertex only merges into a neighbor whose paint is within
    /// `paintTolerance` in every channel (nil: no check). Used where blend bands may thin out (bakes).
    var paint: [VertexPaint]?
    var paintTolerance: Float = 0
    /// Each vertex's cheapest collapse when last looked at, and whether its neighborhood changed since.
    private var bestError: [Double]
    private var bestTarget: [Int32]
    private var stale: [Bool]

    /// `classes`: one per triangle (empty: one class); `locked`: vertices that must stay (empty: none).
    init(positions: [Vec3], triangles: [SIMD3<Int32>], classes: [Int32] = [], locked: [Bool] = []) {
        self.positions = positions
        self.triangles = triangles
        self.classes = classes.count == triangles.count ? classes : [Int32](repeating: 0, count: triangles.count)
        let n = positions.count
        var locked = locked.count == n ? locked : [Bool](repeating: false, count: n)
        quadrics = [Quadric](repeating: Quadric(), count: n)
        featureCount = [Int32](repeating: 0, count: n)
        liveCount = triangles.count
        bestError = [Double](repeating: .infinity, count: n)
        bestTarget = [Int32](repeating: -1, count: n)
        stale = [Bool](repeating: true, count: n)

        // Face planes into the vertices' quadrics.
        var faceNormals = [Vec3](repeating: .zero, count: triangles.count)
        for (t, tri) in triangles.enumerated() {
            let a = positions[Int(tri.x)], b = positions[Int(tri.y)], c = positions[Int(tri.z)]
            let cr = cross(b - a, c - a)
            let len = length(cr)
            guard len > 0, len.isFinite else { continue }
            let normal = cr / len
            faceNormals[t] = normal
            let area = Double(len) / 2
            let d = -Double(dot(normal, a))
            for k in 0..<3 { quadrics[Int(tri[k])].addPlane(normal, d, weight: area) }
        }
        // Edges: each with its triangles (two on a manifold surface).
        var edgeFaces: [UInt64: (Int32, Int32, Int32)] = [:]  // first, second, count
        edgeFaces.reserveCapacity(triangles.count * 3 / 2)
        for (t, tri) in triangles.enumerated() {
            for k in 0..<3 {
                let key = Self.edgeKey(tri[k], tri[(k + 1) % 3])
                if let e = edgeFaces[key] {
                    edgeFaces[key] = (e.0, e.2 == 1 ? Int32(t) : e.1, e.2 + 1)
                } else {
                    edgeFaces[key] = (Int32(t), -1, 1)
                }
            }
        }
        let cosCrease = cosf(Self.creaseAngle * .pi / 180)
        for (key, e) in edgeFaces {
            let u = Int32(truncatingIfNeeded: key >> 32), v = Int32(truncatingIfNeeded: key & 0xffff_ffff)
            guard e.2 == 2 else {
                // An open or non-manifold edge: its ends stay.
                locked[Int(u)] = true
                locked[Int(v)] = true
                continue
            }
            let f0 = Int(e.0), f1 = Int(e.1)
            let sharp = dot(faceNormals[f0], faceNormals[f1]) < cosCrease
            guard sharp || self.classes[f0] != self.classes[f1] else { continue }
            features.insert(key)
            featureCount[Int(u)] += 1
            featureCount[Int(v)] += 1
            // Planes through the edge, perpendicular to each side.
            let pu = positions[Int(u)], pv = positions[Int(v)]
            let edge = pv - pu
            let length2 = Double(dot(edge, edge))
            for f in [f0, f1] {
                let m = cross(edge, faceNormals[f])
                let ml = length(m)
                guard ml > 0 else { continue }
                let n = m / ml
                let d = -Double(dot(n, pu))
                quadrics[Int(u)].addPlane(n, d, weight: length2, countsArea: false)
                quadrics[Int(v)].addPlane(n, d, weight: length2, countsArea: false)
            }
        }
        self.locked = locked
    }

    static func close(_ a: VertexPaint, _ b: VertexPaint, _ tolerance: Float) -> Bool {
        let c = a.color - b.color, d = a.surface - b.surface
        return max(max(max(abs(c.x), abs(c.y)), max(abs(c.z), abs(c.w))), max(max(abs(d.x), abs(d.y)), max(abs(d.z), abs(d.w)))) <= tolerance
    }

    @inline(__always) static func edgeKey(_ a: Int32, _ b: Int32) -> UInt64 {
        let lo = UInt64(UInt32(bitPattern: min(a, b))), hi = UInt64(UInt32(bitPattern: max(a, b)))
        return lo << 32 | hi
    }

    /// The live triangles and their classes.
    var result: (triangles: [SIMD3<Int32>], classes: [Int32]) {
        var t: [SIMD3<Int32>] = [], c: [Int32] = []
        t.reserveCapacity(liveCount)
        c.reserveCapacity(liveCount)
        for i in triangles.indices where triangles[i].x >= 0 {
            t.append(triangles[i])
            c.append(classes[i])
        }
        return (t, c)
    }

    /// Collapses edges until about `target` triangles are left (0: as few as the tolerance allows)
    /// or no collapse stays within `tolerance` (meters in the positions' space). `distance`: the
    /// signed distance to the true surface, checked at new edges and triangles.
    /// `normalAt`: the true surface's normal, which every new triangle must face within `turn` degrees of
    /// at its center: a triangle bridging a concave corner lies near both surfaces but faces neither, and
    /// big flat triangles over small bumps would lose their shading.
    mutating func run(tolerance: Float, target: Int = 0, distance: ((Vec3) -> Float)? = nil, normalAt: ((Vec3) -> Vec3)? = nil,
                      turn: Float = 53) {
        let cosFacing = cosf(min(max(turn, 1), 89) * .pi / 180)
        // A new run has new limits: every vertex is looked at again.
        for v in stale.indices { stale[v] = true }
        guard tolerance > 0, tolerance.isFinite else { return }
        let limit = Double(tolerance) * Double(tolerance)
        let n = positions.count
        let cosTurn: Float = 0.25
        for _ in 0..<64 {
            guard liveCount > target else { return }
            // Each vertex's live triangles (compressed rows).
            var start = [Int32](repeating: 0, count: n + 1)
            for tri in triangles where tri.x >= 0 { for k in 0..<3 { start[Int(tri[k]) + 1] += 1 } }
            for v in 0..<n { start[v + 1] += start[v] }
            var fill = Array(start.dropLast())
            var incident = [Int32](repeating: 0, count: Int(start[n]))
            for (t, tri) in triangles.enumerated() where tri.x >= 0 {
                for k in 0..<3 {
                    incident[Int(fill[Int(tri[k])])] = Int32(t)
                    fill[Int(tri[k])] += 1
                }
            }

            // Each movable vertex's cheapest allowed collapse.
            // Only vertices whose neighborhood changed are looked at again (`stale`).
            var candidates: [(error: Double, u: Int32, v: Int32)] = []
            for u in 0..<n where !locked[u] && start[u + 1] > start[u] {
                if !stale[u] {
                    if bestTarget[u] >= 0, bestError[u] <= limit { candidates.append((bestError[u], Int32(u), bestTarget[u])) }
                    continue
                }
                stale[u] = false
                bestTarget[u] = -1
                let fc = featureCount[u]
                guard fc == 0 || fc == 2 else { continue }
                let q = quadrics[u]
                let w = max(q.weight, 1e-20)
                var best = Double.infinity, bestV: Int32 = -1
                for k in Int(start[u])..<Int(start[u + 1]) {
                    let tri = triangles[Int(incident[k])]
                    for j in 0..<3 {
                        let v = tri[j]
                        guard Int(v) != u else { continue }
                        if fc == 2 && !features.contains(Self.edgeKey(Int32(u), v)) { continue }
                        if let paint, !Self.close(paint[u], paint[Int(v)], paintTolerance) { continue }
                        let e = q.error(positions[Int(v)]) / w
                        if e < best { (best, bestV) = (e, v) }
                    }
                }
                (bestError[u], bestTarget[u]) = (best, bestV)
                if bestV >= 0, best <= limit { candidates.append((best, Int32(u), bestV)) }
            }
            guard !candidates.isEmpty else { return }
            candidates.sort { $0.error < $1.error }

            // Collapse the cheapest ones that don't touch each other's neighborhoods.
            let goal = target > 0 ? max((liveCount - target) / 2, 2) : Int.max
            var removed = 0
            var touched = [Bool](repeating: false, count: n)
            var ringU: [Int32] = [], ringV: [Int32] = []
            for candidate in candidates {
                guard removed < goal, liveCount > target else { break }
                let u = Int(candidate.u), v = Int(candidate.v)
                guard !touched[u], !touched[v] else { continue }
                let pv = positions[v]
                // Link condition: the shared neighbors are exactly the edge's opposite vertices.
                ringU.removeAll(keepingCapacity: true)
                ringV.removeAll(keepingCapacity: true)
                var opposite = 0
                for k in Int(start[u])..<Int(start[u + 1]) {
                    let tri = triangles[Int(incident[k])]
                    let hasV = tri.x == Int32(v) || tri.y == Int32(v) || tri.z == Int32(v)
                    if hasV { opposite += 1 }
                    for j in 0..<3 where Int(tri[j]) != u && !ringU.contains(tri[j]) { ringU.append(tri[j]) }
                }
                guard opposite == 2, ringU.count >= 3 else { bestTarget[u] = -1; continue }  // not again until its neighborhood changes
                for k in Int(start[v])..<Int(start[v + 1]) {
                    let tri = triangles[Int(incident[k])]
                    for j in 0..<3 where Int(tri[j]) != v && !ringV.contains(tri[j]) { ringV.append(tri[j]) }
                }
                var shared = 0
                for w in ringU where ringV.contains(w) { shared += 1 }
                guard shared == 2 else { bestTarget[u] = -1; continue }  // not again until its neighborhood changes
                // No triangle may flip or turn sharply; new edges and faces stay near the surface.
                var valid = true
                for k in Int(start[u])..<Int(start[u + 1]) where valid {
                    let tri = triangles[Int(incident[k])]
                    if tri.x == Int32(v) || tri.y == Int32(v) || tri.z == Int32(v) { continue }
                    let a = positions[Int(tri.x)], b = positions[Int(tri.y)], c = positions[Int(tri.z)]
                    let before = cross(b - a, c - a)
                    let a2 = Int(tri.x) == u ? pv : a, b2 = Int(tri.y) == u ? pv : b, c2 = Int(tri.z) == u ? pv : c
                    let after = cross(b2 - a2, c2 - a2)
                    let lb = length(before), la = length(after)
                    guard la > 1e-12, lb > 0, dot(before, after) > cosTurn * lb * la else { valid = false; break }
                    if let distance {
                        if abs(distance((a2 + b2 + c2) / 3)) > tolerance { valid = false; break }
                    }
                    // A face that keeps its direction (a collapse within a flat area) faces as it did.
                    if let normalAt, dot(before, after) < 0.9986 * lb * la, dot(after, normalAt((a2 + b2 + c2) / 3)) < cosFacing * la {
                        valid = false
                        break
                    }
                }
                if valid, let distance {
                    for w in ringU where Int(w) != v {
                        if abs(distance((pv + positions[Int(w)]) / 2)) > tolerance { valid = false; break }
                    }
                }
                guard valid else { bestTarget[u] = -1; continue }  // not again until its neighborhood changes

                // Collapse u into v.
                for k in Int(start[u])..<Int(start[u + 1]) {
                    let t = Int(incident[k])
                    var tri = triangles[t]
                    if tri.x == Int32(v) || tri.y == Int32(v) || tri.z == Int32(v) {
                        triangles[t] = SIMD3(-1, -1, -1)
                        liveCount -= 1
                        removed += 1
                    } else {
                        for j in 0..<3 where Int(tri[j]) == u { tri[j] = Int32(v) }
                        triangles[t] = tri
                    }
                }
                quadrics[v].add(quadrics[u])
                if featureCount[u] > 0 {
                    for w in ringU {
                        let old = Self.edgeKey(Int32(u), w)
                        guard features.remove(old) != nil else { continue }
                        featureCount[u] -= 1
                        featureCount[Int(w)] -= 1
                        guard Int(w) != v else { continue }
                        if features.insert(Self.edgeKey(Int32(v), w)).inserted {
                            featureCount[v] += 1
                            featureCount[Int(w)] += 1
                        }
                    }
                }
                touched[u] = true
                for w in ringU {
                    touched[Int(w)] = true
                    stale[Int(w)] = true
                }
            }
            guard removed > 0 else { return }
        }
    }
}
