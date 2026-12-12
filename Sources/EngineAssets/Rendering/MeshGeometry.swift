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

/// The vertex format of `SceneRenderer` meshes (vertex buffer 0).
public struct MeshVertex: Equatable, Sendable, BitwiseCopyable {
    public var position: Vec3
    public var normal: Vec3
    public var uv: Vec2
    /// xyz: the direction of increasing U, w: ±1, the handedness of the tangent frame: the
    /// bitangent (toward decreasing V, "up" in the texture) is `cross(normal, tangent.xyz) * w`
    /// (glTF `TANGENT`). All zero when unknown; `SceneRenderer.registerMesh` then generates
    /// them (`MeshGeometry.generateTangents()`). A magnitude of w below 1 is baked ambient
    /// occlusion that the lit shader multiplies into the ambient light (mesh builds bake it, see
    /// MeshBuildAO.swift); only the sign is the handedness.
    public var tangent: Vec4

    public init(position: Vec3, normal: Vec3, uv: Vec2 = .zero, tangent: Vec4 = .zero) {
        self.position = position
        self.normal = normal
        self.uv = uv
        self.tangent = tangent
    }

    package static let layout = VertexLayout(
        stride: MemoryLayout<MeshVertex>.stride,
        attributes: [
            VertexAttribute(location: 0, format: .float3, offset: MemoryLayout<MeshVertex>.offset(of: \.position)!),
            VertexAttribute(location: 1, format: .float3, offset: MemoryLayout<MeshVertex>.offset(of: \.normal)!),
            VertexAttribute(location: 2, format: .float2, offset: MemoryLayout<MeshVertex>.offset(of: \.uv)!),
            VertexAttribute(location: 13, format: .float4, offset: MemoryLayout<MeshVertex>.offset(of: \.tangent)!),
        ])
}

/// The vertex format of skinned `SceneRenderer` meshes: `MeshVertex` followed by four joint
/// indices (as floats, indices into the mesh's joint palette) and their weights, attributes 14
/// and 15 (96 bytes). Pipelines that read only the `MeshVertex` attributes can draw it with this
/// stride.
public struct SkinnedMeshVertex: Equatable, Sendable, BitwiseCopyable {
    public var vertex: MeshVertex
    public var joints: Vec4
    public var weights: Vec4

    public init(_ vertex: MeshVertex, skin: SkinInfluence) {
        self.vertex = vertex
        joints = Vec4(Float(skin.joints.x), Float(skin.joints.y), Float(skin.joints.z), Float(skin.joints.w))
        weights = skin.weights
    }

    package static let layout = VertexLayout(
        stride: MemoryLayout<SkinnedMeshVertex>.stride,
        attributes: MeshVertex.layout.attributes + [
            VertexAttribute(location: 14, format: .float4, offset: MemoryLayout<SkinnedMeshVertex>.offset(of: \.joints)!),
            VertexAttribute(location: 15, format: .float4, offset: MemoryLayout<SkinnedMeshVertex>.offset(of: \.weights)!),
        ])
}

/// How a vertex follows a skeleton: up to four joints (indices into its skin's joint list,
/// glTF `JOINTS_0`) and their weights (`WEIGHTS_0`, summing to 1; unused slots weigh 0).
public struct SkinInfluence: Equatable, Sendable {
    public var joints: SIMD4<UInt16>
    public var weights: Vec4

    public init(joints: SIMD4<UInt16>, weights: Vec4) {
        self.joints = joints
        self.weights = weights
    }

    /// Fully bound to one joint.
    public init(joint: UInt16) {
        self.init(joints: SIMD4(joint, 0, 0, 0), weights: Vec4(1, 0, 0, 0))
    }
}

/// Mesh data on the CPU: triangles with counter-clockwise front faces. Register it with
/// `SceneRenderer.registerMesh(_:key:)` to upload it.
public struct MeshGeometry: Sendable {
    public var vertices: [MeshVertex]
    public var indices: [UInt32]
    /// One `SkinInfluence` per vertex for a skinned mesh (uploaded as `SkinnedMeshVertex`es and
    /// drawn with the skinning shaders, posed by an entity's `Skin`), nil for a rigid one.
    public var skin: [SkinInfluence]?
    /// One `VertexPaint` per vertex for a painted mesh (uploaded to vertex buffer 2 and drawn with
    /// the vertex paint shaders; ignored on skinned meshes), nil for none: such meshes draw exactly
    /// as before, with no paint stream.
    public var paint: [VertexPaint]?
    /// Blend shapes (MorphTargets.swift): sparse vertex offsets a `BlendShapes` component weighs,
    /// applied before skinning. nil for none.
    public var morphTargets: [MorphTarget]? = nil

    public init(vertices: [MeshVertex], indices: [UInt32], skin: [SkinInfluence]? = nil, paint: [VertexPaint]? = nil) {
        self.vertices = vertices
        self.indices = indices
        self.skin = skin
        self.paint = paint
    }

    /// Bounds of the vertex positions.
    public var bounds: Bounds { Bounds(enclosing: vertices.lazy.map(\.position)) }

    /// For a skinned mesh, the bounds of the vertices each joint moves (indexed by joint; nil
    /// for joints no vertex weighs), in mesh space. A skinned vertex is a weighted average of
    /// its joints' matrices applied to it, so the union of these boxes transformed by their
    /// joint matrices contains the posed mesh (`Skin.bounds`).
    public var jointBounds: [Bounds?] {
        guard let skin else { return [] }
        var lo: [Vec3] = [], hi: [Vec3] = []
        for (vertex, influence) in zip(vertices, skin) {
            for k in 0..<4 where influence.weights[k] > 0 {
                let j = Int(influence.joints[k])
                if j >= lo.count {
                    lo += Array(repeating: Vec3(repeating: .infinity), count: j + 1 - lo.count)
                    hi += Array(repeating: Vec3(repeating: -.infinity), count: j + 1 - hi.count)
                }
                lo[j] = pointwiseMin(lo[j], vertex.position)
                hi[j] = pointwiseMax(hi[j], vertex.position)
            }
        }
        return zip(lo, hi).map { lo, hi in lo.x <= hi.x ? Bounds(center: (lo + hi) / 2, halfExtent: (hi - lo) / 2) : nil }
    }

    /// A cube of size `size` centered on the origin, with per-face normals and 0–1 UVs on each face.
    public static func cube(size: Float = 1) -> MeshGeometry {
        let h = size / 2
        // (normal, u, v) with u × v = normal, so each face winds counter-clockwise from outside.
        let x = Vec3(1, 0, 0), y = Vec3(0, 1, 0), z = Vec3(0, 0, 1)
        let faces = [(x, -z, y), (-x, z, y), (y, x, -z), (-y, x, z), (z, x, y), (-z, -x, y)]
        var geometry = MeshGeometry(vertices: [], indices: [])
        for (n, u, v) in faces {
            let base = UInt32(geometry.vertices.count)
            for (a, b) in [(-1, -1), (1, -1), (1, 1), (-1, 1)] as [(Float, Float)] {
                geometry.vertices.append(MeshVertex(
                    position: (n + u * a + v * b) * h, normal: n, uv: Vec2((a + 1) / 2, (1 - b) / 2)))
            }
            geometry.indices += [base, base + 1, base + 2, base, base + 2, base + 3]
        }
        return geometry
    }

    /// A single-sided `size` x `size` plane in XZ facing +Y, centered on the origin, split into
    /// `segments` x `segments` quads.
    public static func plane(size: Float = 1, segments: Int = 1) -> MeshGeometry {
        precondition(segments >= 1)
        var geometry = MeshGeometry(vertices: [], indices: [])
        let n = segments + 1
        for j in 0..<n {
            for i in 0..<n {
                let u = Float(i) / Float(segments), v = Float(j) / Float(segments)
                geometry.vertices.append(MeshVertex(
                    position: Vec3((u - 0.5) * size, 0, (v - 0.5) * size), normal: Vec3(0, 1, 0), uv: Vec2(u, v)))
            }
        }
        for j in 0..<segments {
            for i in 0..<segments {
                let a = UInt32(j * n + i), b = a + 1, c = a + UInt32(n), d = c + 1
                // Counter-clockwise seen from +Y: a (−x,−z), c (−x,+z), d (+x,+z), b (+x,−z).
                geometry.indices += [a, c, d, a, d, b]
            }
        }
        return geometry
    }

    /// A UV sphere of `radius` centered on the origin, with `segments` slices around Y and
    /// `rings` stacks from pole to pole.
    public static func sphere(radius: Float = 0.5, segments: Int = 32, rings: Int = 16) -> MeshGeometry {
        precondition(segments >= 3 && rings >= 2)
        var geometry = MeshGeometry(vertices: [], indices: [])
        for ring in 0...rings {
            let v = Float(ring) / Float(rings)
            let theta = v * .pi  // from +Y down
            for segment in 0...segments {
                let u = Float(segment) / Float(segments)
                let phi = u * 2 * .pi
                let n = Vec3(sinf(theta) * sinf(phi), cosf(theta), sinf(theta) * cosf(phi))
                geometry.vertices.append(MeshVertex(position: n * radius, normal: n, uv: Vec2(u, v)))
            }
        }
        let stride = UInt32(segments + 1)
        for ring in 0..<UInt32(rings) {
            for segment in 0..<UInt32(segments) {
                let a = ring * stride + segment, b = a + 1, c = a + stride, d = c + 1
                // Counter-clockwise seen from outside: a (top, φ), c (below), d (below, φ+), b (top, φ+).
                if ring != 0 { geometry.indices += [a, c, b] }
                if ring != UInt32(rings) - 1 { geometry.indices += [b, c, d] }
            }
        }
        return geometry
    }
}

// MARK: - Tangents

extension MeshGeometry {
    /// Whether every vertex has a tangent frame (a nonzero handedness in `tangent.w`).
    public var hasTangents: Bool { !vertices.isEmpty && vertices.allSatisfy { $0.tangent.w != 0 } }

    /// Computes `MeshVertex.tangent` for every vertex from positions, normals and UVs, in the
    /// spirit of MikkTSpace: each triangle corner contributes its UV gradient direction
    /// (∂p/∂u for the tangent, ∂p/∂v for the handedness), projected onto the vertex's normal
    /// plane, normalized and weighted by the corner's angle; the sum is orthonormalized
    /// against the normal. Unlike MikkTSpace, vertices are never split, so a vertex shared by
    /// triangles with mirrored UVs gets one averaged frame. Vertices without usable UVs get an
    /// arbitrary tangent perpendicular to their normal.
    public mutating func generateTangents() {
        let count = vertices.count
        var tangents = [Vec3](repeating: .zero, count: count)
        var bitangents = [Vec3](repeating: .zero, count: count)
        for t in stride(from: 0, to: indices.count - 2, by: 3) {
            let corners = (Int(indices[t]), Int(indices[t + 1]), Int(indices[t + 2]))
            let ids = [corners.0, corners.1, corners.2]
            let p = ids.map { vertices[$0].position }, uv = ids.map { vertices[$0].uv }
            let e1 = p[1] - p[0], e2 = p[2] - p[0]
            let d1 = uv[1] - uv[0], d2 = uv[2] - uv[0]
            let det = d1.x * d2.y - d2.x * d1.y
            guard abs(det) > 1e-12, det.isFinite else { continue }
            // ∂p/∂u and ∂p/∂v of the triangle's planar UV mapping.
            let dpdu = (e1 * d2.y - e2 * d1.y) / det
            let dpdv = (e2 * d1.x - e1 * d2.x) / det
            for k in 0..<3 {
                let a = p[(k + 1) % 3] - p[k], b = p[(k + 2) % 3] - p[k]
                let la = length(a), lb = length(b)
                guard la > 0, lb > 0 else { continue }
                let angle = acosf(min(max(dot(a, b) / (la * lb), -1), 1))
                let n = vertices[ids[k]].normal
                let tu = dpdu - n * dot(n, dpdu), tv = dpdv - n * dot(n, dpdv)
                let lu = length(tu), lv = length(tv)
                if lu > 0, lu.isFinite { tangents[ids[k]] += tu / lu * angle }
                if lv > 0, lv.isFinite { bitangents[ids[k]] += tv / lv * angle }
            }
        }
        for i in 0..<count {
            let n = vertices[i].normal
            var t = tangents[i] - n * dot(n, tangents[i])
            var len = length(t)
            if !(len > 1e-8) || !len.isFinite {
                // No UV gradient: any direction in the normal's plane.
                t = abs(n.x) < 0.9 ? cross(n, Vec3(1, 0, 0)) : cross(n, Vec3(0, 1, 0))
                t = cross(t, n)
                len = length(t)
                if !(len > 0) { t = Vec3(1, 0, 0); len = 1 }
            }
            t /= len
            // The shader's bitangent cross(n, t) * w must point toward decreasing V.
            let w: Float = dot(cross(n, t), bitangents[i]) > 0 ? -1 : 1
            vertices[i].tangent = Vec4(t, w)
        }
    }

    /// A copy with tangents generated where they are missing (`hasTangents` false).
    public func withTangents() -> MeshGeometry {
        if hasTangents { return self }
        var copy = self
        copy.generateTangents()
        return copy
    }
}
