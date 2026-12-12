#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EnginePhysics
import EngineScene

// Cloth meshes (Roadmap 6A): `ClothGarment` makes the sheet a `.cloth` describes (panel, cape,
// skirt), and `ClothBinding` ties any mesh, skinned or not, to a `ClothSimulation`: its vertices
// welded into particles (UV seams share one), which of them are pinned, where the skinned mesh
// puts each one this frame (the pins' and `maxDistance`'s targets), and the simulated positions
// written back into the mesh's vertices with fresh normals and tangents for drawing.

/// The sheets a `.cloth` file makes.
public enum ClothGarment {
    /// The mesh of `profile`'s shape in its own space (nil for `mesh`, which uses the entity's):
    /// - panel: `size.x` wide along +X from x = 0 (the pole side) and `size.y` down from y = 0, facing +Z;
    /// - cape: hanging from y = 0 down `size.y`, `size.x` wide at the top (centered on x = 0) and
    ///   wider by `flare` at the hem, curved around a back at z < 0, facing -Z (away from a wearer facing +Z);
    /// - skirt: a cone around the Y axis from y = 0 down `size.y`, `size.x` around the waist.
    /// Rows run top to bottom (v = 0 at the top), columns left to right. With `skinJoint` every
    /// vertex is bound fully to that joint.
    public static func mesh(_ profile: ClothProfile, skinJoint: UInt16? = nil) -> MeshGeometry? {
        let size = profile.clampedSize, segments = profile.clampedSegments
        let flare = profile.flare.isFinite ? min(max(profile.flare, 0), 2) : 0
        let columns = segments.x, rows = segments.y
        var vertices: [MeshVertex] = []
        vertices.reserveCapacity((columns + 1) * (rows + 1))
        for j in 0...rows {
            let v = Float(j) / Float(rows)
            for i in 0...columns {
                let u = Float(i) / Float(columns)
                let position: Vec3
                switch profile.shape {
                case .mesh:
                    return nil
                case .panel:
                    position = Vec3(u * size.x, -v * size.y, 0)
                case .cape:
                    let width = size.x * (1 + flare * v)
                    let s = u * 2 - 1
                    // Around the back: the middle farther back than the edges, deeper toward the hem.
                    let depth = 0.1 * size.x * (1 + flare * v * 0.5)
                    position = Vec3(s * width / 2, -v * size.y, -depth * (1 - s * s))
                case .skirt:
                    let r0 = size.x / (2 * .pi)
                    let r = r0 * (1 + flare * v)
                    let a = u * 2 * .pi
                    // Seam at the back (-Z); the hem pulled up a touch more than straight down.
                    position = Vec3(-sinf(a) * r, -v * size.y * (1 - flare * 0.08), -cosf(a) * r)
                }
                vertices.append(MeshVertex(position: position, normal: profile.shape == .cape ? Vec3(0, 0, -1) : Vec3(0, 0, 1),
                                           uv: Vec2(u, v), tangent: Vec4(1, 0, 0, 1)))
            }
        }
        var indices: [UInt32] = []
        let stride = UInt32(columns + 1)
        for j in 0..<UInt32(rows) {
            for i in 0..<UInt32(columns) {
                let a = j * stride + i, b = a + 1, c = a + stride, d = c + 1
                // Alternate the diagonal so the sheet folds evenly both ways.
                if (i + j) % 2 == 0 { indices += [a, c, d, a, d, b] } else { indices += [a, c, b, b, c, d] }
            }
        }
        var geometry = MeshGeometry(vertices: vertices, indices: indices)
        if profile.shape == .cape {
            // Capes face away from the wearer (-Z): flip the winding to match (skirts already face out).
            for t in Swift.stride(from: 0, to: geometry.indices.count, by: 3) { geometry.indices.swapAt(t + 1, t + 2) }
        }
        if let joint = skinJoint { geometry.skin = Array(repeating: SkinInfluence(joint: joint), count: vertices.count) }
        ClothBinding.recomputeNormals(&geometry.vertices, indices: geometry.indices, particleOf: nil)
        return geometry
    }
}

/// A mesh bound to a cloth simulation (see the notes at the top of ClothMesh.swift).
public struct ClothBinding: Sendable {
    /// Each render vertex's particle.
    public let particleOf: [Int32]
    /// Particles' rest positions in the mesh's space.
    public let rest: [Vec3]
    /// Triangles as particle indices.
    public let triangles: [UInt32]
    public let pinned: [Bool]
    /// Each particle's skin (its first vertex's), nil for a rigid mesh.
    public let skin: [SkinInfluence]?
    /// The joints the skin uses (highest index + 1).
    public let jointCount: Int
    /// The source mesh: its vertices (written over by `write`) and indices.
    public let source: MeshGeometry

    public var particleCount: Int { rest.count }

    /// Welds `geometry`'s vertices (positions within 0.1 mm) into particles and pins them by `profile`'s rule.
    public init(geometry: MeshGeometry, profile: ClothProfile) {
        source = geometry
        var key: [SIMD3<Int32>: Int32] = [:]
        var particleOf: [Int32] = []
        var rest: [Vec3] = []
        var firstVertex: [Int] = []
        particleOf.reserveCapacity(geometry.vertices.count)
        for (v, vertex) in geometry.vertices.enumerated() {
            let p = vertex.position
            let q = SIMD3<Int32>(Int32(clamping: Int((p.x * 10_000).rounded())), Int32(clamping: Int((p.y * 10_000).rounded())),
                                 Int32(clamping: Int((p.z * 10_000).rounded())))
            if let existing = key[q] {
                particleOf.append(existing)
            } else {
                let index = Int32(rest.count)
                key[q] = index
                particleOf.append(index)
                rest.append(p)
                firstVertex.append(v)
            }
        }
        self.particleOf = particleOf
        self.rest = rest
        var triangles: [UInt32] = []
        triangles.reserveCapacity(geometry.indices.count)
        for t in Swift.stride(from: 0, to: geometry.indices.count - geometry.indices.count % 3, by: 3) {
            let a = particleOf[Int(geometry.indices[t])], b = particleOf[Int(geometry.indices[t + 1])], c = particleOf[Int(geometry.indices[t + 2])]
            guard a != b, b != c, a != c else { continue }
            triangles += [UInt32(a), UInt32(b), UInt32(c)]
        }
        self.triangles = triangles
        if let skin = geometry.skin, skin.count == geometry.vertices.count {
            let particleSkin = firstVertex.map { skin[$0] }
            self.skin = particleSkin
            var highest = 0
            for influence in particleSkin {
                for k in 0..<4 where influence.weights[k] > 0 { highest = max(highest, Int(influence.joints[k]) + 1) }
            }
            jointCount = highest
        } else {
            skin = nil
            jointCount = 0
        }
        pinned = Self.pins(rest: rest, particleOf: particleOf, paint: geometry.paint, profile: profile)
    }

    /// Which particles `profile.pin` holds.
    static func pins(rest: [Vec3], particleOf: [Int32], paint: [VertexPaint]?, profile: ClothProfile) -> [Bool] {
        guard !rest.isEmpty else { return [] }
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        for p in rest {
            lo = pointwiseMin(lo, p)
            hi = pointwiseMax(hi, p)
        }
        let extent = max(hi.x - lo.x, hi.y - lo.y, hi.z - lo.z)
        let depth = profile.pinDepth.isFinite ? max(profile.pinDepth, 0) : 0
        let tolerance = depth + 0.0005 + extent * 1e-4
        switch profile.pin {
        case .none:
            return Array(repeating: false, count: rest.count)
        case .top:
            return rest.map { $0.y >= hi.y - tolerance }
        case .left:
            return rest.map { $0.x <= lo.x + tolerance }
        case .right:
            return rest.map { $0.x >= hi.x - tolerance }
        case .corners:
            let edge = 0.0005 + extent * 1e-4
            return rest.map { $0.y >= hi.y - edge && ($0.x <= lo.x + tolerance || $0.x >= hi.x - tolerance) }
        case .paint:
            guard let paint, paint.count == particleOf.count else { return Array(repeating: false, count: rest.count) }
            let channel = ["r": 0, "g": 1, "b": 2, "a": 3][profile.pinPaint.lowercased()] ?? 0
            var pinned = Array(repeating: false, count: rest.count)
            for (v, particle) in particleOf.enumerated() where paint[v].color[channel] >= 0.5 { pinned[Int(particle)] = true }
            return pinned
        }
    }

    /// A simulation of this mesh with `parameters`, its particles placed by `model` (mesh to world).
    public func simulation(_ parameters: ClothParameters, model: Mat4 = .identity, joints: [Mat4]? = nil) -> ClothSimulation {
        var simulation = ClothSimulation(rest: rest, triangles: triangles, pinned: pinned, parameters: parameters)
        simulation.reset(targets(model: model, joints: joints))
        return simulation
    }

    /// Where the mesh puts every particle this frame, in world space: the rest positions skinned by
    /// `joints` (mesh space, bind pose to posed: `SkinPose.joints`) when the mesh is skinned, then
    /// placed by `model`.
    public func targets(model: Mat4, joints: [Mat4]?) -> [Vec3] {
        var out = [Vec3](repeating: .zero, count: rest.count)
        for i in rest.indices {
            var p = Vec4(rest[i], 1)
            if let skin, let joints {
                let influence = skin[i]
                var sum = Vec4.zero
                var total: Float = 0
                for k in 0..<4 {
                    let w = influence.weights[k], j = Int(influence.joints[k])
                    guard w > 0, j < joints.count else { continue }
                    sum += (joints[j] * p) * w
                    total += w
                }
                if total > 1e-5 { p = sum / total }
            }
            let world = model * p
            out[i] = Vec3(world.x, world.y, world.z)
        }
        return out
    }

    /// The source mesh's vertices at `positions` (world space, one per particle) seen from mesh
    /// space through `inverseModel`, with normals (smoothed across UV seams) and tangents (from
    /// the UVs) recomputed.
    public func write(_ positions: [Vec3], inverseModel: Mat4, into vertices: inout [MeshVertex]) {
        precondition(positions.count == rest.count)
        if vertices.count != source.vertices.count { vertices = source.vertices }
        var local = [Vec3](repeating: .zero, count: positions.count)
        for i in positions.indices {
            let p = inverseModel * Vec4(positions[i], 1)
            local[i] = Vec3(p.x, p.y, p.z)
        }
        for v in vertices.indices { vertices[v].position = local[Int(particleOf[v])] }
        Self.recomputeNormals(&vertices, indices: source.indices, particleOf: particleOf, sourceTangents: source.vertices)
    }

    /// Area-weighted vertex normals (shared by the vertices of one particle when `particleOf` is
    /// given) and tangents from the UVs, orthogonal to the normal, keeping each source tangent's w.
    static func recomputeNormals(_ vertices: inout [MeshVertex], indices: [UInt32], particleOf: [Int32]?,
                                 sourceTangents: [MeshVertex]? = nil) {
        let count = vertices.count
        let groups = particleOf.map { Int(($0.max() ?? -1) + 1) } ?? count
        var normals = [Vec3](repeating: .zero, count: groups)
        var tangents = [Vec3](repeating: .zero, count: count)
        for t in Swift.stride(from: 0, to: indices.count - indices.count % 3, by: 3) {
            let a = Int(indices[t]), b = Int(indices[t + 1]), c = Int(indices[t + 2])
            guard a < count, b < count, c < count else { continue }
            let pa = vertices[a].position, pb = vertices[b].position, pc = vertices[c].position
            let e1 = pb - pa, e2 = pc - pa
            let n = cross(e1, e2)
            for v in [a, b, c] { normals[particleOf.map { Int($0[v]) } ?? v] += n }
            let d1 = vertices[b].uv - vertices[a].uv, d2 = vertices[c].uv - vertices[a].uv
            let det = d1.x * d2.y - d2.x * d1.y
            if abs(det) > 1e-12 {
                let tangent = (e1 * d2.y - e2 * d1.y) / det
                tangents[a] += tangent; tangents[b] += tangent; tangents[c] += tangent
            }
        }
        for v in 0..<count {
            var n = normals[particleOf.map { Int($0[v]) } ?? v]
            let l = length(n)
            n = l > 1e-12 ? n / l : (length(vertices[v].normal) > 0 ? normalize(vertices[v].normal) : Vec3(0, 1, 0))
            vertices[v].normal = n
            var tangent = tangents[v] - n * dot(tangents[v], n)
            if dot(tangent, tangent) < 1e-14 {
                tangent = abs(n.x) < 0.9 ? cross(Vec3(1, 0, 0), n) : cross(Vec3(0, 1, 0), n)
                tangent = cross(n, tangent)
            }
            let w = sourceTangents.map { v < $0.count ? $0[v].tangent.w : 1 } ?? vertices[v].tangent.w
            vertices[v].tangent = Vec4(normalize(tangent), w == 0 ? 1 : w)
        }
    }
}
