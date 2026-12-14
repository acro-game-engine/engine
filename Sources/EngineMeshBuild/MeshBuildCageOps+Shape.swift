#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// The cage operations that move points without changing faces (MeshBuildCageOps.swift): move,
// scale and rotate (with a soft `falloff`), relax and flatten / projectTo.
//
// - falloff (meters): a point outside the selection follows by smoothstep(1 - d / falloff),
//   d its distance to the nearest selected point, so a pulled cheek drags its surroundings.
// - relax is Taubin's λ|μ smoothing (1995; λ = strength, μ = 1 / (0.1 - 1 / λ)), which evens out
//   the points without shrinking the cage the way plain averaging does. Open-border points
//   average only along the border (corners where it turns stay put); points on a welded mirror
//   plane average with their mirrored neighbours and stay on the plane.

extension MeshBuildCageWork {
    /// How much each point follows a selection: 1 inside, smoothstep over `falloff` meters outside.
    func weights(_ selected: Set<Int>, falloff: Float?) -> [Int: Float] {
        var out = Dictionary(uniqueKeysWithValues: selected.map { ($0, Float(1)) })
        guard let falloff, falloff > 0, falloff.isFinite else { return out }
        let chosen = selected.map { points[$0] }
        for i in points.indices where out[i] == nil {
            let d = chosen.reduce(Float.infinity) { min($0, length($1 - points[i])) }
            guard d < falloff else { continue }
            let t = 1 - d / falloff
            out[i] = t * t * (3 - 2 * t)
        }
        return out
    }

    mutating func transform(_ op: MeshBuildCageOp, _ f: (Vec3) -> Vec3) throws {
        let selected = try selectedPoints(op)
        let w = weights(selected, falloff: op.falloff)
        for (i, weight) in w {
            let target = f(points[i])
            move(i, to: points[i] + (target - points[i]) * weight)
        }
        resultPoints = w.keys.sorted()
    }

    mutating func moveOp(_ op: MeshBuildCageOp) throws {
        let selected = try selectedPoints(op)
        let delta: Vec3
        if let to = op.to {
            delta = to - center(selected)
        } else {
            guard let by = op.by?.values, by.count == 3 else { throw MeshBuildCageOpError("move needs `by` [x, y, z] meters or `to` [x, y, z]") }
            delta = Vec3(by[0], by[1], by[2])
        }
        try transform(op) { $0 + delta }
    }

    mutating func scaleOp(_ op: MeshBuildCageOp) throws {
        let selected = try selectedPoints(op)
        guard let factor = op.by?.vector, all(factor .>= 0) else { throw MeshBuildCageOpError("scale needs `by`: a factor or [x, y, z], 0 or more") }
        let pivot = op.about ?? center(selected)
        try transform(op) { pivot + ($0 - pivot) * factor }
    }

    mutating func rotateOp(_ op: MeshBuildCageOp) throws {
        let selected = try selectedPoints(op)
        let degrees = try require(op.degrees, "degrees ([x, y, z], or one angle with `axis`)").values
        let turn: Quat
        switch degrees.count {
        case 3: turn = Quat(eulerDegrees: Vec3(degrees[0], degrees[1], degrees[2]))
        case 1:
            let axis = try (op.axis ?? .named("y")).unit() ?? Vec3(0, 1, 0)
            turn = Quat(angle: degrees[0] * .pi / 180, axis: axis)
        default: throw MeshBuildCageOpError("degrees is [x, y, z] or one angle")
        }
        let pivot = op.about ?? center(selected)
        try transform(op) { pivot + turn * ($0 - pivot) }
    }

    mutating func relax(_ op: MeshBuildCageOp) throws {
        let selected = try selectedPoints(op, allByDefault: true)
        let iterations = min(max(op.iterations ?? 4, 1), 100)
        let lambda = min(max(op.strength ?? 0.5, 0.01), 0.9)
        let mu = 1 / (0.1 - 1 / lambda)
        let users = edgeFaces()
        let nbrs = neighbours()
        // Open-border points smooth along the border only.
        var borderNeighbours: [Int: [Int]] = [:]
        for (k, faces) in users where faces.count == 1 {
            let (a, b) = Self.unkey(k)
            guard !isSeamEdge((a, b)) else { continue }
            borderNeighbours[a, default: []].append(b)
            borderNeighbours[b, default: []].append(a)
        }
        let order = selected.sorted()
        for _ in 0..<iterations {
            for factor in [lambda, mu] {
                var next = points
                for i in order {
                    var sum = Vec3.zero, weight: Float = 0
                    if let border = borderNeighbours[i] {
                        guard border.count == 2 else { continue }
                        for j in border { sum += points[j]; weight += 1 }
                    } else if let s = seamOf[i].first {
                        // Its mirror image's neighbours are the mirror images of its own.
                        let seam = edit.seams[s]
                        for j in nbrs[i] {
                            if seamOf[j].contains(s) { sum += points[j]; weight += 1 } else { sum += seam.project(points[j]) * 2; weight += 2 }
                        }
                    } else {
                        for j in nbrs[i] { sum += points[j]; weight += 1 }
                    }
                    guard weight > 0 else { continue }
                    next[i] = points[i] + (sum / weight - points[i]) * factor
                }
                for i in order { move(i, to: next[i]) }
                for i in order { for s in seamOf[i] { points[i] = edit.seams[s].project(points[i]) } }
            }
        }
        resultPoints = order
    }

    mutating func flatten(_ op: MeshBuildCageOp) throws {
        let selected = try selectedPoints(op)
        let amount = min(max(op.amount ?? 1, 0), 1)
        if let sphere = op.sphere, op.op == .projectTo {
            guard sphere.radius > 0, sphere.radius.isFinite else { throw MeshBuildCageOpError("a sphere needs a radius over 0") }
            let c = sphere.center ?? .zero
            for i in selected {
                let d = points[i] - c
                let l = length(d)
                guard l > 1e-9 else { continue }
                move(i, to: points[i] + (c + d / l * sphere.radius - points[i]) * amount)
            }
            resultPoints = selected.sorted()
            return
        }
        let origin: Vec3, normal: Vec3
        if let plane = op.plane {
            guard let n = try plane.normal.unit() else { throw MeshBuildCageOpError("a plane needs a normal direction") }
            origin = plane.point ?? .zero
            normal = n
        } else {
            guard op.op == .flatten else { throw MeshBuildCageOpError("projectTo needs `plane` {point, normal} or `sphere` {center, radius}") }
            let normals = pointNormals()
            let sum = symmetric(selected.reduce(Vec3.zero) { $0 + normals[$1] }, touching: selected)
            guard length(sum) > 1e-9 else { throw MeshBuildCageOpError("the points face every way; give a `plane`") }
            origin = center(selected)
            normal = normalize(sum)
        }
        for i in selected { move(i, to: points[i] - normal * (dot(points[i] - origin, normal) * amount)) }
        resultPoints = selected.sorted()
    }
}
