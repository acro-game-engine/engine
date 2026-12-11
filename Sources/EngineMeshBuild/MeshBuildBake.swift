#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Baking a sculpt's full mesh onto its low mesh (a sculpt's `bake`, MeshBuildSculptReduce.swift):
// one RGBA texture in the low mesh's atlas UVs (MeshBuildAtlas.swift) holding the full mesh's
// normal in the low mesh's tangent space (RGB) and its ambient occlusion (A). The material reads
// it from the occlusion slot (`MaterialAsset.bakedSurface`, mesh_surface.glsl) under its look.
//
// - Rays (the "ray distance" or cage-less bake of xNormal, Substance and Blender): from each texel's
//   point on the low mesh, along its interpolated normal both ways up to `rayDistance` (three times
//   the decimation's tolerance plus a cell: the full surface is never further), the full mesh's
//   front-facing hit nearest the low surface wins; its normal is the full mesh's interpolated vertex
//   normal there (split at its 40° creases, so carved edges stay crisp). No hit: the low normal.
// - Tangent space: the texel's frame is built exactly as the lit shader builds it from the
//   interpolated vertex attributes (mesh_surface.glsl: n = normalize(normal); t = tangent minus its
//   part along n, normalized; b = cross(n, t) x the sign of the interpolated tangent.w), from the
//   tangents the low mesh is drawn with (`MeshGeometry.generateTangents`, MikkTSpace-style
//   per-vertex frames). Baker and renderer share the frame, which is what MikkTSpace exists to
//   guarantee, so flat areas bake to exactly (0.5, 0.5, 1).
// - Occlusion: the full mesh's per-vertex occlusion (MeshBuildAO.swift, with the model's other parts
//   when the file's `ao` is on) interpolated at the hit, so cavities finer than the low mesh darken.
// - Texels: triangles are rasterized in UV space at texel centers, plus a texel's width outside their
//   edges (clamped to the edge), so bilinear filtering at chart borders reads baked values; the
//   gutters are then filled by repeated dilation and the rest of the texture with the average, which
//   keeps mip maps from pulling flat normals across chart borders for the first few levels.

enum MeshBuildSurfaceBaker {
    /// A bounding volume hierarchy of a mesh's triangles for ray casts (median splits, up to 4 per leaf).
    final class RayTree: @unchecked Sendable {
        private var boxes: [Float] = []            // 6 per node
        private var links: [Int32] = []            // 2 per node: (first, count) for leaves, (right, -1) for inner
        let triangleCount: Int

        init(_ g: MeshGeometry) {
            let count = g.indices.count / 3
            triangleCount = count
            guard count > 0 else { return }
            // Corners and centers in flat buffers; the tree is built by median selection (no sorts, no closures).
            let corner = UnsafeMutablePointer<Float>.allocate(capacity: count * 9)
            let center = UnsafeMutablePointer<Float>.allocate(capacity: count * 3)
            let slots = UnsafeMutablePointer<Int32>.allocate(capacity: count)
            defer { corner.deallocate(); center.deallocate(); slots.deallocate() }
            g.vertices.withUnsafeBufferPointer { vertices in
                g.indices.withUnsafeBufferPointer { indices in
                    var t = 0
                    while t < count {
                        var cx: Float = 0, cy: Float = 0, cz: Float = 0
                        for k in 0..<3 {
                            let p = vertices[Int(indices[t * 3 + k])].position
                            corner[t * 9 + k * 3] = p.x
                            corner[t * 9 + k * 3 + 1] = p.y
                            corner[t * 9 + k * 3 + 2] = p.z
                            cx += p.x; cy += p.y; cz += p.z
                        }
                        center[t * 3] = cx; center[t * 3 + 1] = cy; center[t * 3 + 2] = cz
                        slots[t] = Int32(t)
                        t += 1
                    }
                }
            }
            /// Reorders slots lo..<hi so slot k holds the median by `axis` (smaller before, larger after).
            func select(_ lo: Int, _ hi: Int, _ k: Int, _ axis: Int) {
                var l = lo, r = hi - 1
                while l < r {
                    let pivot = center[Int(slots[(l + r) / 2]) * 3 + axis]
                    var i = l, j = r
                    while i <= j {
                        while center[Int(slots[i]) * 3 + axis] < pivot { i += 1 }
                        while center[Int(slots[j]) * 3 + axis] > pivot { j -= 1 }
                        if i <= j {
                            let tmp = slots[i]; slots[i] = slots[j]; slots[j] = tmp
                            i += 1; j -= 1
                        }
                    }
                    if k <= j { r = j } else if k >= i { l = i } else { return }
                }
            }
            func build(_ lo: Int, _ hi: Int) -> Int {
                let node = boxes.count / 6
                var lx = Float.infinity, ly = Float.infinity, lz = Float.infinity
                var hx = -Float.infinity, hy = -Float.infinity, hz = -Float.infinity
                var s = lo
                while s < hi {
                    let t = Int(slots[s]) * 9
                    for k in 0..<3 {
                        let x = corner[t + k * 3], y = corner[t + k * 3 + 1], z = corner[t + k * 3 + 2]
                        lx = min(lx, x); ly = min(ly, y); lz = min(lz, z)
                        hx = max(hx, x); hy = max(hy, y); hz = max(hz, z)
                    }
                    s += 1
                }
                boxes += [lx, ly, lz, hx, hy, hz]
                links += [Int32(lo), Int32(hi - lo)]
                guard hi - lo > 4 else { return node }
                let ex = hx - lx, ey = hy - ly, ez = hz - lz
                let axis = ex >= ey && ex >= ez ? 0 : ey >= ez ? 1 : 2
                let mid = (lo + hi) / 2
                select(lo, hi, mid, axis)
                _ = build(lo, mid)
                let right = build(mid, hi)
                links[node * 2] = Int32(right)
                links[node * 2 + 1] = -1
                return node
            }
            _ = build(0, count)
            // Flat copies for the queries, in tree order: corner a, edge 1, edge 2 per slot.
            flat.deallocate(); ids.deallocate(); boxPointer.deallocate(); linkPointer.deallocate()
            flat = .allocate(capacity: count * 9)
            ids = .allocate(capacity: count)
            boxPointer = .allocate(capacity: boxes.count)
            linkPointer = .allocate(capacity: links.count)
            for s in 0..<count {
                let t = Int(slots[s]) * 9
                ids[s] = slots[s]
                for k in 0..<3 {
                    flat[s * 9 + k] = corner[t + k]
                    flat[s * 9 + 3 + k] = corner[t + 3 + k] - corner[t + k]
                    flat[s * 9 + 6 + k] = corner[t + 6 + k] - corner[t + k]
                }
            }
            for i in boxes.indices { boxPointer[i] = boxes[i] }
            for i in links.indices { linkPointer[i] = links[i] }
        }

        // Flat, manually allocated buffers and scalar math for the queries: they run per texel, and
        // unoptimized builds pay dearly for arrays and SIMD types (as MeshBuildMeshSDF.swift notes).
        private var flat = UnsafeMutablePointer<Float>.allocate(capacity: 1)
        private var ids = UnsafeMutablePointer<Int32>.allocate(capacity: 1)
        private var boxPointer = UnsafeMutablePointer<Float>.allocate(capacity: 1)
        private var linkPointer = UnsafeMutablePointer<Int32>.allocate(capacity: 1)

        deinit {
            flat.deallocate()
            ids.deallocate()
            boxPointer.deallocate()
            linkPointer.deallocate()
        }

        /// The front-facing (normal along `n`) hit on the line p + t n, |t| <= `reach`, with the
        /// smallest |t|: (triangle, barycentric weights of corners 1 and 2, t), or nil.
        func nearestHit(_ p: Vec3, _ n: Vec3, reach: Float) -> (Int, Float, Float)? {
            guard triangleCount > 0 else { return nil }
            let nx = n.x, ny = n.y, nz = n.z
            let ox = p.x - nx * reach, oy = p.y - ny * reach, oz = p.z - nz * reach
            let length = 2 * reach
            let ix: Float = nx != 0 ? 1 / nx : 1e30, iy: Float = ny != 0 ? 1 / ny : 1e30, iz: Float = nz != 0 ? 1 / nz : 1e30
            let boxes = boxPointer, links = linkPointer, tris = flat
            var bestTriangle = -1
            var bestU: Float = 0, bestV: Float = 0, bestGap = Float.infinity
            let stack = UnsafeMutablePointer<Int32>.allocate(capacity: 128)
            defer { stack.deallocate() }
            var top = 1
            stack[0] = 0
            while top > 0 {
                top -= 1
                let node = Int(stack[top])
                let b = node * 6
                var a0 = (boxes[b] - ox) * ix, a1 = (boxes[b + 3] - ox) * ix
                if a0 > a1 { swap(&a0, &a1) }
                var c0 = (boxes[b + 1] - oy) * iy, c1 = (boxes[b + 4] - oy) * iy
                if c0 > c1 { swap(&c0, &c1) }
                var d0 = (boxes[b + 2] - oz) * iz, d1 = (boxes[b + 5] - oz) * iz
                if d0 > d1 { swap(&d0, &d1) }
                let t0 = max(max(a0, c0), max(d0, 0)), t1 = min(min(a1, c1), min(d1, length))
                if t0 > t1 { continue }
                // The closest |t - reach| this box can hold.
                let gap: Float = reach < t0 ? t0 - reach : reach > t1 ? reach - t1 : 0
                if gap >= bestGap { continue }
                let first = Int(links[node * 2]), count = Int(links[node * 2 + 1])
                if count < 0 {
                    if top + 2 <= 128 {
                        stack[top] = Int32(first)
                        stack[top + 1] = Int32(node + 1)
                        top += 2
                    }
                    continue
                }
                var s = first
                while s < first + count {
                    let c = s * 9
                    s += 1
                    let e1x = tris[c + 3], e1y = tris[c + 4], e1z = tris[c + 5]
                    let e2x = tris[c + 6], e2y = tris[c + 7], e2z = tris[c + 8]
                    // Only faces looking the same way as the low surface (not the far side of a thin part).
                    let fx = e1y * e2z - e1z * e2y, fy = e1z * e2x - e1x * e2z, fz = e1x * e2y - e1y * e2x
                    if fx * nx + fy * ny + fz * nz <= 0 { continue }
                    let px = ny * e2z - nz * e2y, py = nz * e2x - nx * e2z, pz = nx * e2y - ny * e2x
                    let det = e1x * px + e1y * py + e1z * pz
                    if abs(det) < 1e-14 { continue }
                    let id = 1 / det
                    let tx = ox - tris[c], ty = oy - tris[c + 1], tz = oz - tris[c + 2]
                    let u = (tx * px + ty * py + tz * pz) * id
                    if u < -1e-5 || u > 1 + 1e-5 { continue }
                    let qx = ty * e1z - tz * e1y, qy = tz * e1x - tx * e1z, qz = tx * e1y - ty * e1x
                    let v = (nx * qx + ny * qy + nz * qz) * id
                    if v < -1e-5 || u + v > 1 + 1e-5 { continue }
                    let t = (e2x * qx + e2y * qy + e2z * qz) * id
                    if t < 0 || t > length { continue }
                    let g = abs(t - reach)
                    if g < bestGap {
                        bestGap = g
                        bestTriangle = Int(ids[s - 1])
                        bestU = u
                        bestV = v
                    }
                }
            }
            return bestTriangle >= 0 ? (bestTriangle, bestU, bestV) : nil
        }

        /// The distance to the nearest triangle (either side) hit by the ray `origin + t dir`,
        /// 0 < t <= `maxT` (`dir` unit length), or nil. For the occlusion bake (MeshBuildAO.swift).
        func nearestDistance(_ origin: Vec3, _ dir: Vec3, maxT: Float) -> Float? {
            guard triangleCount > 0 else { return nil }
            let ox = origin.x, oy = origin.y, oz = origin.z
            let dx = dir.x, dy = dir.y, dz = dir.z
            let ix: Float = dx != 0 ? 1 / dx : 1e30, iy: Float = dy != 0 ? 1 / dy : 1e30, iz: Float = dz != 0 ? 1 / dz : 1e30
            let boxes = boxPointer, links = linkPointer, tris = flat
            var limit = maxT
            var found = false
            return withUnsafeTemporaryAllocation(of: Int32.self, capacity: 128) { stack -> Float? in
                var top = 1
                stack[0] = 0
                while top > 0 {
                    top -= 1
                    let node = Int(stack[top])
                    let b = node * 6
                    var a0 = (boxes[b] - ox) * ix, a1 = (boxes[b + 3] - ox) * ix
                    if a0 > a1 { swap(&a0, &a1) }
                    var c0 = (boxes[b + 1] - oy) * iy, c1 = (boxes[b + 4] - oy) * iy
                    if c0 > c1 { swap(&c0, &c1) }
                    var d0 = (boxes[b + 2] - oz) * iz, d1 = (boxes[b + 5] - oz) * iz
                    if d0 > d1 { swap(&d0, &d1) }
                    let t0 = max(max(a0, c0), max(d0, 0)), t1 = min(min(a1, c1), min(d1, limit))
                    if t0 > t1 { continue }
                    let first = Int(links[node * 2]), count = Int(links[node * 2 + 1])
                    if count < 0 {
                        if top + 2 <= 128 {
                            stack[top] = Int32(first)
                            stack[top + 1] = Int32(node + 1)
                            top += 2
                        }
                        continue
                    }
                    var s = first
                    while s < first + count {
                        let c = s * 9
                        s += 1
                        let e1x = tris[c + 3], e1y = tris[c + 4], e1z = tris[c + 5]
                        let e2x = tris[c + 6], e2y = tris[c + 7], e2z = tris[c + 8]
                        let px = dy * e2z - dz * e2y, py = dz * e2x - dx * e2z, pz = dx * e2y - dy * e2x
                        let det = e1x * px + e1y * py + e1z * pz
                        if abs(det) < 1e-20 { continue }
                        let id = 1 / det
                        let tx = ox - tris[c], ty = oy - tris[c + 1], tz = oz - tris[c + 2]
                        let u = (tx * px + ty * py + tz * pz) * id
                        if u < 0 || u > 1 { continue }
                        let qx = ty * e1z - tz * e1y, qy = tz * e1x - tx * e1z, qz = tx * e1y - ty * e1x
                        let v = (dx * qx + dy * qy + dz * qz) * id
                        if v < 0 || u + v > 1 { continue }
                        let t = (e2x * qx + e2y * qy + e2z * qz) * id
                        if t > 0 && t <= limit {
                            limit = t
                            found = true
                        }
                    }
                }
                return found ? limit : nil
            }
        }
    }

    /// The baked texture for the `low` meshes (all in one atlas, each with UVs and tangents) from
    /// `high` (same space) and its per-vertex `occlusion` (nil: none).
    static func bake(low: [MeshGeometry], high: MeshGeometry, occlusion: [Float]?, size: Int, rayDistance: Float) -> Image {
        let tree = RayTree(high)
        let texels = size * size
        // Which low triangle each texel samples, and where (barycentric weights of corners 1 and 2);
        // flat buffers, since this runs per texel (unoptimized builds pay dearly for array accesses).
        let owner = UnsafeMutablePointer<Int32>.allocate(capacity: texels)
        let inside = UnsafeMutablePointer<Bool>.allocate(capacity: texels)
        let weight1 = UnsafeMutablePointer<Float>.allocate(capacity: texels), weight2 = UnsafeMutablePointer<Float>.allocate(capacity: texels)
        owner.initialize(repeating: -1, count: texels)
        inside.initialize(repeating: false, count: texels)
        weight1.initialize(repeating: 0, count: texels)
        weight2.initialize(repeating: 0, count: texels)
        defer { owner.deallocate(); inside.deallocate(); weight1.deallocate(); weight2.deallocate() }
        var triangles: [(mesh: Int, first: Int)] = []
        for (m, g) in low.enumerated() {
            for t in stride(from: 0, to: g.indices.count - 2, by: 3) {
                let id = Int32(triangles.count)
                triangles.append((m, t))
                let uv = (0..<3).map { g.vertices[Int(g.indices[t + $0])].uv * Float(size) }
                let lo = pointwiseMin(uv[0], pointwiseMin(uv[1], uv[2])), hi = pointwiseMax(uv[0], pointwiseMax(uv[1], uv[2]))
                let x0 = max(Int((lo.x - 1.5).rounded(.down)), 0), x1 = min(Int((hi.x + 1.5).rounded(.up)), size - 1)
                let y0 = max(Int((lo.y - 1.5).rounded(.down)), 0), y1 = min(Int((hi.y + 1.5).rounded(.up)), size - 1)
                guard x0 <= x1, y0 <= y1 else { continue }
                let e1 = uv[1] - uv[0], e2 = uv[2] - uv[0]
                let det = e1.x * e2.y - e1.y * e2.x
                guard abs(det) > 1e-12 else { continue }
                // How far outside an edge a texel center may be (in barycentric units per pixel).
                let edges = [uv[2] - uv[1], uv[0] - uv[2], uv[1] - uv[0]]
                let heights = edges.map { abs(det) / max(($0.x * $0.x + $0.y * $0.y).squareRoot(), 1e-9) }
                let h0 = heights[0], h1 = heights[1], h2 = heights[2]
                let ux = uv[0].x, uy = uv[0].y, e1x = e1.x, e1y = e1.y, e2x = e2.x, e2y = e2.y
                var y = y0
                while y <= y1 {
                    defer { y += 1 }
                    var x = x0
                    while x <= x1 {
                        defer { x += 1 }
                        let px = Float(x) + 0.5 - ux, py = Float(y) + 0.5 - uy
                        let b1 = (px * e2y - py * e2x) / det, b2 = (e1x * py - e1y * px) / det
                        let b0 = 1 - b1 - b2
                        let isInside = b0 >= 0 && b1 >= 0 && b2 >= 0
                        let index = y * size + x
                        if isInside {
                            guard !inside[index] else { continue }
                            inside[index] = true
                            owner[index] = id
                            weight1[index] = b1
                            weight2[index] = b2
                        } else {
                            guard !inside[index], owner[index] < 0 else { continue }
                            // Within a texel of the edges: clamped onto the triangle.
                            let far = max(-b0 * h0, max(-b1 * h1, -b2 * h2))
                            guard far <= 1.0 else { continue }
                            var c0 = max(b0, 0), c1 = max(b1, 0), c2 = max(b2, 0)
                            let sum = max(c0 + c1 + c2, 1e-9)
                            c0 /= sum; c1 /= sum; c2 /= sum
                            owner[index] = id
                            weight1[index] = c1
                            weight2[index] = c2
                        }
                    }
                }
            }
        }

        let highAO = occlusion ?? []
        let w1 = SharedPointer(UnsafePointer(weight1)), w2 = SharedPointer(UnsafePointer(weight2)), tris = triangles
        let owners = SharedPointer(UnsafePointer(owner))
        let pixels: [UInt8] = TileNoise.parallelRows(size, size * 4, initial: UInt8(0)) { y, out in
                for x in 0..<size {
                    let index = y * size + x
                    let id = Int(owners[index])
                    guard id >= 0 else { continue }
                    let (m, first) = tris[id]
                    let g = low[m]
                    let b1 = w1[index], b2 = w2[index], b0 = 1 - b1 - b2
                    let v0 = g.vertices[Int(g.indices[first])], v1 = g.vertices[Int(g.indices[first + 1])]
                    let v2 = g.vertices[Int(g.indices[first + 2])]
                    let p = v0.position * b0 + v1.position * b1 + v2.position * b2
                    let raw = v0.normal * b0 + v1.normal * b1 + v2.normal * b2
                    let n = length(raw) > 0 ? normalize(raw) : Vec3(0, 1, 0)
                    let tangent = v0.tangent * b0 + v1.tangent * b1 + v2.tangent * b2
                    var t = Vec3(tangent.x, tangent.y, tangent.z)
                    t -= n * dot(n, t)
                    t = length(t) > 1e-6 ? normalize(t) : normalize(cross(n, abs(n.x) < 0.9 ? Vec3(1, 0, 0) : Vec3(0, 1, 0)))
                    let bt = cross(n, t) * (tangent.w < 0 ? -1 : 1)
                    var normal = n
                    var ao: Float = 1
                    if let hit = tree.nearestHit(p, n, reach: rayDistance) {
                        let (tri, u, v) = hit
                        let i0 = Int(high.indices[tri * 3]), i1 = Int(high.indices[tri * 3 + 1]), i2 = Int(high.indices[tri * 3 + 2])
                        let w0 = 1 - u - v
                        let hn = high.vertices[i0].normal * w0 + high.vertices[i1].normal * u + high.vertices[i2].normal * v
                        if length(hn) > 0 { normal = normalize(hn) }
                        if !highAO.isEmpty { ao = highAO[i0] * w0 + highAO[i1] * u + highAO[i2] * v }
                    }
                    let m3 = Vec3(dot(normal, t), dot(normal, bt), dot(normal, n))
                    out[x * 4] = TileNoise.unitByte(m3.x * 0.5 + 0.5)
                    out[x * 4 + 1] = TileNoise.unitByte(m3.y * 0.5 + 0.5)
                    out[x * 4 + 2] = TileNoise.unitByte(m3.z * 0.5 + 0.5)
                    out[x * 4 + 3] = TileNoise.unitByte(ao)
                }
        }
        let covered = (0..<texels).map { owner[$0] >= 0 }
        return Image(width: size, height: size, pixels: dilated(pixels, covered: covered, size: size))
    }

    /// Fills uncovered texels from their covered neighbors (several rings), then the rest with the average.
    static func dilated(_ source: [UInt8], covered coveredArray: [Bool], size: Int) -> [UInt8] {
        let count = size * size
        let pixels = UnsafeMutablePointer<UInt8>.allocate(capacity: count * 4)
        let covered = UnsafeMutablePointer<Bool>.allocate(capacity: count)
        let queued = UnsafeMutablePointer<Bool>.allocate(capacity: count)
        defer { pixels.deallocate(); covered.deallocate(); queued.deallocate() }
        source.withUnsafeBufferPointer { pixels.initialize(from: $0.baseAddress!, count: count * 4) }
        coveredArray.withUnsafeBufferPointer { covered.initialize(from: $0.baseAddress!, count: count) }
        queued.initialize(repeating: false, count: count)
        var sum = (0, 0, 0, 0), filled = 0
        var frontier: [Int32] = []
        var i = 0
        while i < count {
            defer { i += 1 }
            guard covered[i] else { continue }
            sum = (sum.0 + Int(pixels[i * 4]), sum.1 + Int(pixels[i * 4 + 1]), sum.2 + Int(pixels[i * 4 + 2]), sum.3 + Int(pixels[i * 4 + 3]))
            filled += 1
        }
        let average: (UInt8, UInt8, UInt8, UInt8) = filled > 0
            ? (UInt8(sum.0 / filled), UInt8(sum.1 / filled), UInt8(sum.2 / filled), UInt8(sum.3 / filled)) : (128, 128, 255, 255)
        @inline(__always) func queueNeighbors(_ i: Int, _ list: inout [Int32]) {
            let x = i % size, y = i / size
            var dy = -1
            while dy <= 1 {
                var dx = -1
                while dx <= 1 {
                    let xx = x + dx, yy = y + dy
                    if (dx != 0 || dy != 0) && xx >= 0 && yy >= 0 && xx < size && yy < size {
                        let j = yy * size + xx
                        if !covered[j] && !queued[j] { queued[j] = true; list.append(Int32(j)) }
                    }
                    dx += 1
                }
                dy += 1
            }
        }
        i = 0
        while i < count {
            defer { i += 1 }
            // Only covered texels at the edge of their chart have uncovered neighbors.
            if covered[i] { queueNeighbors(i, &frontier) }
        }
        var ring = 0
        while ring < max(4, size / 64) && !frontier.isEmpty {
            ring += 1
            var values: [(Int, Int, Int, Int, Int)] = []
            values.reserveCapacity(frontier.count)
            for f in frontier {
                let i = Int(f), x = i % size, y = i / size
                var a = (0, 0, 0, 0), n = 0
                for dy in -1...1 {
                    for dx in -1...1 where dx != 0 || dy != 0 {
                        let xx = x + dx, yy = y + dy
                        guard xx >= 0, yy >= 0, xx < size, yy < size, covered[yy * size + xx] else { continue }
                        let j = (yy * size + xx) * 4
                        a = (a.0 + Int(pixels[j]), a.1 + Int(pixels[j + 1]), a.2 + Int(pixels[j + 2]), a.3 + Int(pixels[j + 3]))
                        n += 1
                    }
                }
                if n > 0 { values.append((i, a.0 / n, a.1 / n, a.2 / n, a.3 / n)) }
            }
            for v in values {
                pixels[v.0 * 4] = UInt8(v.1); pixels[v.0 * 4 + 1] = UInt8(v.2)
                pixels[v.0 * 4 + 2] = UInt8(v.3); pixels[v.0 * 4 + 3] = UInt8(v.4)
                covered[v.0] = true
            }
            var next: [Int32] = []
            for v in values { queueNeighbors(v.0, &next) }
            frontier = next
        }
        i = 0
        while i < count {
            defer { i += 1 }
            guard !covered[i] else { continue }
            pixels[i * 4] = average.0; pixels[i * 4 + 1] = average.1; pixels[i * 4 + 2] = average.2; pixels[i * 4 + 3] = average.3
        }
        return Array(UnsafeBufferPointer(start: pixels, count: count * 4))
    }
}
