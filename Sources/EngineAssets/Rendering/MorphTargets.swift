#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Morph targets (blend shapes, Roadmap 8C). A `MeshGeometry` may carry `morphTargets`: named,
// sparse offsets of some of its vertices (positions, and optionally normals and tangents). A
// `BlendShapes` component on the entity drawing the mesh weighs them; `BlendShapeSystem`
// (BlendShapes.swift) adds the weighted offsets to the bind-pose vertices on the CPU and copies
// only the vertices that changed into a per-entity runtime mesh, which the skinning shaders then
// pose, so the shapes apply before skinning, as glTF specifies. (The skinning path's vertex
// shaders read a fixed vertex layout and a uniform palette on every backend, WebGL2 included, so
// there is no per-vertex delta buffer to read on the GPU; faces move a few thousand vertices,
// which the CPU blends in well under a millisecond.)

/// One morph target of a mesh: offsets of the vertices it moves (`indices`, ascending, no
/// repeats), added to them times its weight.
public struct MorphTarget: Equatable, Sendable {
    /// Its name (glTF `extras.targetNames`, "target <i>" when the file has none).
    public var name: String
    /// The weight it has when nothing sets one (glTF `mesh.weights`).
    public var defaultWeight: Float
    /// The vertices it moves.
    public var indices: [UInt32]
    /// Position offsets, one per index.
    public var positions: [Vec3]
    /// Normal offsets, one per index (nil: normals stay).
    public var normals: [Vec3]?
    /// Tangent offsets (xyz), one per index (nil: tangents stay).
    public var tangents: [Vec3]?

    public init(name: String, defaultWeight: Float = 0, indices: [UInt32], positions: [Vec3], normals: [Vec3]? = nil,
                tangents: [Vec3]? = nil) {
        self.name = name
        self.defaultWeight = defaultWeight
        self.indices = indices
        self.positions = positions
        self.normals = normals
        self.tangents = tangents
    }

    /// A target from one offset per vertex, keeping only the vertices it moves (offsets below
    /// `epsilon` in every attribute are dropped).
    public init(name: String, defaultWeight: Float = 0, dense positions: [Vec3], normals: [Vec3]? = nil, tangents: [Vec3]? = nil,
                epsilon: Float = 1e-7) {
        var indices: [UInt32] = [], p: [Vec3] = [], n: [Vec3] = [], t: [Vec3] = []
        for v in positions.indices {
            let dp = positions[v], dn = normals.map { v < $0.count ? $0[v] : .zero } ?? .zero
            let dt = tangents.map { v < $0.count ? $0[v] : .zero } ?? .zero
            func size(_ d: Vec3) -> Float { max(abs(d.x), abs(d.y), abs(d.z)) }
            let moves = max(size(dp), size(dn), size(dt)) > epsilon
            guard moves else { continue }
            indices.append(UInt32(v))
            p.append(dp)
            n.append(dn)
            t.append(dt)
        }
        self.init(name: name, defaultWeight: defaultWeight, indices: indices, positions: p,
                  normals: normals == nil ? nil : n, tangents: tangents == nil ? nil : t)
    }

    /// The same target over a mesh whose vertex `i` was vertex `source[i]` of this one (unwelded,
    /// reordered or subset meshes).
    public func remapped(source: [Int]) -> MorphTarget {
        var slot: [UInt32: Int] = [:]
        for (k, index) in indices.enumerated() { slot[index] = k }
        var out = MorphTarget(name: name, defaultWeight: defaultWeight, indices: [], positions: [],
                              normals: normals == nil ? nil : [], tangents: tangents == nil ? nil : [])
        for (i, old) in source.enumerated() {
            guard let k = slot[UInt32(old)] else { continue }
            out.indices.append(UInt32(i))
            out.positions.append(positions[k])
            out.normals?.append(normals![k])
            out.tangents?.append(tangents![k])
        }
        return out
    }

    /// The span of vertices it moves (nil for none).
    public var vertexRange: Range<Int>? {
        guard let first = indices.first, let last = indices.last else { return nil }
        return Int(first)..<(Int(last) + 1)
    }

    /// Whether its arrays agree and its indices fit `vertexCount` vertices.
    public func isValid(vertexCount: Int) -> Bool {
        positions.count == indices.count && (normals?.count ?? indices.count) == indices.count
            && (tangents?.count ?? indices.count) == indices.count && indices.allSatisfy { Int($0) < vertexCount }
    }
}

extension MeshGeometry {
    /// The names of its morph targets, in order (empty without any).
    public var morphTargetNames: [String] { morphTargets?.map(\.name) ?? [] }

    /// Its vertices with `weights` (one per morph target; missing ones use the target's default
    /// weight) applied: positions, normals (renormalized) and tangents.
    public func morphedVertices(weights: [Float]) -> [MeshVertex] {
        var out = vertices
        MorphBlender.apply(base: vertices, targets: morphTargets ?? [], weights: weights, previous: nil, into: &out)
        return out
    }
}

/// Blends morph targets into vertices, touching only those the targets move.
public enum MorphBlender {
    /// Writes `base` plus every target times its weight into `out` (which already holds the
    /// result of `previous` weights, or `base` when nil), and returns the span of vertices that
    /// may have changed (nil when nothing did). Vertices of targets whose weight was nonzero
    /// before or is now are reset from `base` first, so stale offsets go away. Normals are
    /// renormalized; tangents keep their handedness.
    @discardableResult
    public static func apply(base: [MeshVertex], targets: [MorphTarget], weights: [Float], previous: [Float]?,
                             into out: inout [MeshVertex]) -> Range<Int>? {
        if out.count != base.count { out = base }
        func weight(_ list: [Float]?, _ t: Int) -> Float {
            guard let list else { return 0 }
            let w = t < list.count ? list[t] : targets[t].defaultWeight
            return w.isFinite ? w : 0
        }
        var lo = Int.max, hi = Int.min
        var touched: [Int] = []
        for t in targets.indices {
            let now = weight(weights, t), before = previous == nil ? 0 : weight(previous, t)
            guard now != 0 || before != 0, let range = targets[t].vertexRange, range.upperBound <= base.count else { continue }
            touched.append(t)
            lo = min(lo, range.lowerBound)
            hi = max(hi, range.upperBound)
        }
        guard !touched.isEmpty else { return nil }
        for t in touched {
            for index in targets[t].indices { out[Int(index)] = base[Int(index)] }
        }
        var normalsMoved = false
        for t in touched {
            let w = weight(weights, t)
            guard w != 0 else { continue }
            let target = targets[t]
            for (k, index) in target.indices.enumerated() {
                let v = Int(index)
                out[v].position += target.positions[k] * w
                if let n = target.normals {
                    out[v].normal += n[k] * w
                    normalsMoved = true
                }
                if let tangent = target.tangents {
                    let d = tangent[k] * w
                    out[v].tangent = Vec4(out[v].tangent.x + d.x, out[v].tangent.y + d.y, out[v].tangent.z + d.z, out[v].tangent.w)
                }
            }
        }
        if normalsMoved {
            for t in touched {
                for index in targets[t].indices {
                    let v = Int(index)
                    let n = out[v].normal, len = length(n)
                    out[v].normal = len > 1e-8 && len.isFinite ? n / len : base[v].normal
                }
            }
        }
        return lo..<hi
    }
}
