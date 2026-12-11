#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineAssets

// Baked ambient occlusion for mesh builds: how much of the sky each vertex sees past the model's
// other parts (and its own folds), so parts darken where they meet: contact shadows under a lid,
// between planks, around a bolt, under a jaw, between fingers. On unless the file says `"ao": false`.
//
// The whole model (all parts at rest, in model space) goes into one bounding volume hierarchy of
// its triangles (MeshBuildSurfaceBaker.RayTree); from every vertex, 48 cosine-distributed rays
// (a Fibonacci spiral over its normal's hemisphere, turned by an angle hashed from the vertex's
// position so neighbors don't share one pattern) are traced against the exact triangles up to a
// reach of a tenth of the model's size. A hit occludes by how close it is (a smoothstep from 1 at
// the surface to 0 at the reach), so creases and contacts darken while far parts add little. The
// values are then smoothed along the mesh (over about a quarter of the reach), across split
// normals and UV seams (vertices at one position), but not across hard edges. Meshes are first
// tessellated to about three-quarters of the reach per edge, so a box face can darken in the
// middle where something touches it. Parts with `wear` darken their creases more.
//
// (Until importer version 19 the rays marched through a voxel grid of the surfaces, about 2 cm
// cells on a person, sampled nearest: neighboring vertices sharing one fixed ray pattern switched
// hit / miss at the same cell faces, which drew rectangular steps on dense cage surfaces.)
//
// The result rides in `MeshVertex.tangent.w`: its sign stays the tangent frame's handedness and
// its magnitude (below 1) is the occlusion, which the lit shader multiplies into the ambient
// light like an occlusion texture (mesh_surface.glsl). Meshes without baked occlusion have
// |w| = 1 and are unchanged.

/// Mesh build ambient occlusion (see the notes at the top of this file).
enum MeshBuildAO {
    /// A part's mesh placed in the model.
    struct Placed {
        var geometry: MeshGeometry
        var rotation: Quat
        var translation: Vec3
        /// Darkens creases more (the part's `wear`).
        var wear: Float
    }

    /// Settings derived from the model's size: ray reach and tessellation edge, meters.
    struct Scale {
        var reach: Float
        var edge: Float

        init(extent: Float) {
            // A tenth of the model (Substance's default max occluder distance relative to the
            // bounds): about 17 cm on a person, 4 cm on a teapot.
            reach = min(max(extent * 0.1, 0.03), 0.3)
            // Occlusion is smooth over about `reach`, so vertices most of a reach apart carry it;
            // finer splitting only multiplies triangles (and bake time). The same edges as before
            // importer 19, so models keep their triangle counts (plants stay under their limits).
            edge = min(max(extent * 0.075, 0.02), 0.2)
        }
    }

    static let rayCount = 48
    /// Fixed cosine-weighted directions in a z-up frame (a Fibonacci spiral).
    static let directions: [Vec3] = (0..<rayCount).map { i in
        let r = ((Float(i) + 0.5) / Float(rayCount)).squareRoot()
        let phi = Float(i) * 2.399_963
        let z = (1 - r * r).squareRoot()
        // Keep every ray at least ~12° above the surface so flat faces don't occlude themselves.
        return normalize(Vec3(r * cosf(phi), r * sinf(phi), max(z, 0.2)))
    }

    /// A vertex in model space. A struct, not a tuple: debug builds look up a tuple's type metadata
    /// on every access through generic code (arrays, pointers), and the bake reads these per ray.
    struct Point {
        var p: Vec3
        var n: Vec3
    }

    /// Per vertex of each placed mesh, its occlusion factor (1: open sky, toward 0: enclosed).
    static func bake(_ parts: [Placed], scale: Scale) -> [[Float]] {
        // Model-space positions and normals, and all triangles in one mesh for the ray tree.
        var world: [[Point]] = []
        var all = MeshGeometry(vertices: [], indices: [])
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        for part in parts {
            let placed = part.geometry.vertices.map { v in
                Point(p: part.rotation * v.position + part.translation, n: part.rotation * v.normal)
            }
            let base = UInt32(all.vertices.count)
            for v in placed {
                lo = pointwiseMin(lo, v.p)
                hi = pointwiseMax(hi, v.p)
                all.vertices.append(MeshVertex(position: v.p, normal: v.n))
            }
            all.indices += part.geometry.indices.map { $0 + base }
            world.append(placed)
        }
        guard lo.x <= hi.x else { return parts.map { _ in [] } }
        let tree = MeshBuildSurfaceBaker.RayTree(all)
        let reach = scale.reach
        // Rays start just off the surface: far below any feature, far above float noise.
        let bias = max(length(hi - lo) * 2e-5, 1e-5)
        var result: [[Float]] = []
        for (part, placed) in zip(parts, world) {
            let count = placed.count
            guard count > 0 else {
                result.append([])
                continue
            }
            let creases = 1 + min(max(part.wear, 0), 1) * 1.2
            let chunk = 256
            let chunks = (count + chunk - 1) / chunk
            let values: [Float] = placed.withUnsafeBufferPointer { buffer in
                let vertices = SharedPointer(buffer.baseAddress!)
                return TileNoise.parallelRows(chunks, chunk, initial: Float(1)) { c, out in
                    forEachIndex(0..<min(chunk, count - c * chunk)) { k in
                        out[k] = occlusionAt(vertices[c * chunk + k], tree, reach: reach, bias: bias, creases: creases)
                    }
                }
            }
            result.append(smoothed(Array(values.prefix(count)), geometry: part.geometry, radius: reach * 0.25))
        }
        return result
    }

    /// `values` (one per vertex of `geometry`) averaged three times with their neighbors along the
    /// mesh's edges, which evens out the ray pattern's noise. Vertices at one position count as one
    /// (split normals and UV seams don't show), but neighbors whose normals differ by more than
    /// about 60° don't mix, so a box's faces keep their own values at a hard edge, and neighbors
    /// fade out past `radius` (a Gaussian), so long edges of a coarse mesh don't wash out a contact.
    static func smoothed(_ values: [Float], geometry: MeshGeometry, radius: Float) -> [Float] {
        let vertices = geometry.vertices, indices = geometry.indices
        guard values.count == vertices.count, !vertices.isEmpty else { return values }
        // Weld by position.
        var groupOf = [Int](repeating: 0, count: vertices.count)
        var byPosition: [SIMD3<UInt32>: Int] = [:]
        var groupCount = 0
        for (i, v) in vertices.enumerated() {
            let key = SIMD3(v.position.x.bitPattern, v.position.y.bitPattern, v.position.z.bitPattern)
            if let g = byPosition[key] {
                groupOf[i] = g
            } else {
                byPosition[key] = groupCount
                groupOf[i] = groupCount
                groupCount += 1
            }
        }
        // Each group's vertices and its neighbor groups (compressed rows).
        var memberStart = [Int](repeating: 0, count: groupCount + 1)
        for g in groupOf { memberStart[g + 1] += 1 }
        for g in 0..<groupCount { memberStart[g + 1] += memberStart[g] }
        var members = [Int](repeating: 0, count: vertices.count)
        var fill = memberStart
        for (i, g) in groupOf.enumerated() {
            members[fill[g]] = i
            fill[g] += 1
        }
        var edges: [SIMD2<Int32>] = []
        edges.reserveCapacity(indices.count * 2)
        for t in stride(from: 0, to: indices.count - 2, by: 3) {
            let a = Int32(groupOf[Int(indices[t])]), b = Int32(groupOf[Int(indices[t + 1])]), c = Int32(groupOf[Int(indices[t + 2])])
            for (p, q) in [(a, b), (b, c), (c, a)] where p != q {
                edges.append(SIMD2(p, q))
                edges.append(SIMD2(q, p))
            }
        }
        edges.sort { $0.x != $1.x ? $0.x < $1.x : $0.y < $1.y }
        var neighborStart = [Int](repeating: 0, count: groupCount + 1)
        var neighbors: [Int32] = []
        neighbors.reserveCapacity(edges.count / 2)
        var e = 0
        for g in 0..<groupCount {
            neighborStart[g] = neighbors.count
            var last: Int32 = -1
            while e < edges.count, edges[e].x == Int32(g) {
                if edges[e].y != last {
                    neighbors.append(edges[e].y)
                    last = edges[e].y
                }
                e += 1
            }
        }
        neighborStart[groupCount] = neighbors.count
        let normals = vertices.map { v -> Vec3 in
            let l = length(v.normal)
            return l > 1e-6 ? v.normal / l : Vec3(0, 1, 0)
        }
        let falloff = 1 / max(radius * radius, 1e-12)
        var a = values
        for _ in 0..<3 {
            var next = a
            for i in vertices.indices {
                let g = groupOf[i], n = normals[i], p = vertices[i].position
                var sum: Float = 0, weight: Float = 0
                func add(_ group: Int) {
                    for m in memberStart[group]..<memberStart[group + 1] {
                        let u = members[m]
                        let d = dot(n, normals[u])
                        guard d > 0.5 else { continue }
                        let gap = vertices[u].position - p
                        let w = (d - 0.5) * 2 * expf(-dot(gap, gap) * falloff)
                        sum += a[u] * w
                        weight += w
                    }
                }
                add(g)
                for k in neighborStart[g]..<neighborStart[g + 1] { add(Int(neighbors[k])) }
                if weight > 0 { next[i] = sum / weight }
            }
            a = next
        }
        return a
    }

    /// The occlusion factor at one vertex (model space).
    private static func occlusionAt(_ v: Point, _ tree: MeshBuildSurfaceBaker.RayTree, reach: Float, bias: Float,
                                    creases: Float) -> Float {
        let n = length(v.n) > 1e-6 ? normalize(v.n) : Vec3(0, 1, 0)
        var t = normalize(cross(n, abs(n.x) < 0.9 ? Vec3(1, 0, 0) : Vec3(0, 1, 0)))
        var b = cross(n, t)
        // Turn the pattern by an angle hashed from the position: neighbors get different rays, so
        // their misses don't line up into contours (the smoothing evens out the difference).
        var h = v.p.x.bitPattern &* 0x9E37_79B1 ^ v.p.y.bitPattern &* 0x85EB_CA77 ^ v.p.z.bitPattern &* 0xC2B2_AE3D
        h ^= h >> 15
        h = h &* 0x2C1B_3C6D
        h ^= h >> 12
        let angle = Float(h & 0xFFFF) / 65536 * 2 * .pi
        let c = cosf(angle), s = sinf(angle)
        (t, b) = (t * c + b * s, b * c - t * s)
        let origin = v.p + n * bias
        var occlusion: Float = 0
        let directions = Self.directions
        forEachIndex(0..<directions.count) { di in
            let d = directions[di]
            let dir = t * d.x + b * d.y + n * d.z
            if let hit = tree.nearestDistance(origin, dir, maxT: reach) {
                let f = 1 - hit / reach
                occlusion += f * f * (3 - 2 * f)
            }
        }
        let open = 1 - occlusion / Float(directions.count)
        return powf(max(open, 0), creases)
    }

    /// Writes `occlusion` into the tangents' w (generating tangents first).
    static func store(_ occlusion: [Float], in geometry: inout MeshGeometry) {
        guard occlusion.count == geometry.vertices.count else { return }
        if !geometry.hasTangents { geometry.generateTangents() }
        for i in geometry.vertices.indices {
            let w = geometry.vertices[i].tangent.w
            geometry.vertices[i].tangent.w = (w < 0 ? -1 : 1) * min(max(occlusion[i], 0.05), 1)
        }
    }
}
