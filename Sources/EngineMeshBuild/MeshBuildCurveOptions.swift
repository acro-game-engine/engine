#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Steering curves (all optional; parts without these keys build exactly as before):
//
// - A loft's `path` is a curved spine (bananas, swan necks, horns, fenders, tusks): its sections
//   are placed `at` 0...1 of the path's length and carried along it by rotation-minimizing frames
//   (the same as a sweep's), so the skin bends with the path without twisting. A section's size is
//   then [across, other] = [right, up] of the direction of travel; a path that starts straight up
//   keeps an axis-y loft's [x, z], so adding a path to a bottle bends it without turning it.
// - A section's `rotate` (degrees, right-handed about the loft's axis or the spine) turns it; the
//   turn is interpolated between sections like the size. `twist` (degrees) on a loft adds a turn
//   that grows evenly from the first section to the last.
// - A sweep's (or a loft spine's) `up` is a direction the section's up keeps as close to as the path
//   allows, instead of the frame being carried along without turning: a handrail or a road whose
//   profile stays level around bends. Where the path runs along `up` the frame is carried through.
// - A sweep's `twist`: a number turns the section that many degrees from the start to the end (evenly
//   by length, right-handed about the direction of travel); a list gives the turn at each path point
//   (interpolated between them): twisted ribbons, drill bits, rope strands, propeller-like blades.
//
// ```json
// {"name": "Banana", "shape": "loft", "path": [[0,0,0],[0.06,0.1,0],[0.07,0.18,0],[0.03,0.24,0]],
//  "sections": [{"at": 0, "size": [0.01, 0.01]}, {"at": 0.15, "size": [0.035, 0.035], "roundness": 1.6},
//               {"at": 0.8, "size": [0.04, 0.036], "roundness": 1.6, "rotate": 10}, {"at": 1, "size": [0.012, 0.012]}]},
// {"name": "Rail", "shape": "sweep", "path": [...], "profile": [...], "up": [0, 1, 0]},
// {"name": "Strand", "shape": "sweep", "path": [[0,0,0],[0,1,0]], "profile": [[-0.02,-0.005],[0.02,-0.005],[0.02,0.005],[-0.02,0.005]], "twist": 720}
// ```

extension MeshBuildPart {
    /// Problems with `up`, `twist` and a loft's `path` (cheap: no mesh is built).
    var curveOptionWarnings: [String] {
        var warnings: [String] = []
        let name = shape.rawValue
        if shape != .sweep && shape != .loft {
            let unused = [("up", up != nil), ("twist", twist != nil)].filter(\.1).map(\.0)
            if !unused.isEmpty { warnings.append("\(unused.joined(separator: ", ")) only steers sweep and loft parts; this \(name) ignores it") }
        }
        if shape == .loft {
            if up != nil && path == nil { warnings.append("up only steers a loft along a path; this loft has none, so it ignores it") }
            if case .perPoint = twist {
                warnings.append("a loft's twist is one number of degrees (give a section `rotate` for turns along it); the list was ignored")
            }
        }
        return warnings
    }

    /// A loft's `twist` in degrees, if it is one number.
    public var loftTwist: Float? {
        if case .total(let degrees) = twist { return degrees }
        return nil
    }
}

extension MeshGeometry {
    /// Turns the frames of `samples` toward an `up` hint and by a `twist` (see the notes at the top of this file).
    static func orient(_ samples: inout [PathSample], up hint: Vec3?, twist: MeshBuildTwist?, pointCount: Int, closed: Bool,
                       shape: String, warnings: inout [String]) {
        if let hint {
            if !(hint.x.isFinite && hint.y.isFinite && hint.z.isFinite) || length(hint) < 1e-6 {
                warnings.append("\(shape) up must be a direction [x, y, z] that isn't all 0; it was ignored")
            } else {
                let h = normalize(hint)
                var previous: (up: Vec3, tangent: Vec3)?
                for i in samples.indices {
                    let t = samples[i].tangent
                    let projected = h - t * dot(h, t)
                    let l = length(projected)
                    // Carried from the sample before where the path runs (nearly) along the hint.
                    let carried = previous.map { rotate($0.up, from: $0.tangent, to: t) } ?? samples[i].up
                    let w = min(max((l - 0.05) / 0.2, 0), 1)
                    var u = l > 1e-6 ? carried * (1 - w) + projected / l * w : carried
                    u -= t * dot(u, t)
                    if length(u) > 1e-6 { samples[i].up = normalize(u) }
                    previous = (samples[i].up, t)
                }
            }
        }
        guard let twist else { return }
        var angles: [Float]
        switch twist {
        case .total(let degrees):
            guard degrees.isFinite else {
                warnings.append("\(shape) twist must be a number of degrees; it was ignored")
                return
            }
            if closed && abs(remainderf(degrees, 360)) > 1e-3 {
                warnings.append("a closed \(shape)'s twist should be whole turns (360, 720…) or the loop's ends don't line up; "
                                + "the last ring is joined to the first")
            }
            var lengths: [Float] = [0]
            for i in 1..<samples.count { lengths.append(lengths[i - 1] + length(samples[i].position - samples[i - 1].position)) }
            let total = max(lengths[lengths.count - 1], 1e-9)
            angles = lengths.map { degrees * $0 / total }
        case .perPoint(let raw):
            if raw.count != pointCount {
                warnings.append("\(shape) twist has \(raw.count) values for \(pointCount) path points; missing ones are 0, extras are ignored")
            }
            if raw.contains(where: { !$0.isFinite }) { warnings.append("\(shape) twist values must be numbers of degrees; others were taken as 0") }
            let values = (0..<pointCount).map { $0 < raw.count && raw[$0].isFinite ? raw[$0] : 0 }
            func value(_ k: Int) -> Float { closed ? values[((k % pointCount) + pointCount) % pointCount] : values[min(max(k, 0), pointCount - 1)] }
            angles = samples.map { s in
                let k = Int(s.param.rounded(.down)), f = s.param - Float(k)
                return value(k) + (value(k + 1) - value(k)) * f
            }
        }
        for i in samples.indices where angles[i] != 0 {
            let a = angles[i] * .pi / 180, t = samples[i].tangent, u = samples[i].up
            samples[i].up = normalize(u * cosf(a) + cross(t, u) * sinf(a))
        }
    }

    /// Each kept loft section's `rotate` and the loft's `twist`, degrees; nil when nothing turns.
    static func loftTurns(_ sections: [MeshBuildSection], number: [Int], twist: Float?,
                          warnings: inout [String]) -> (rotate: [Float], twist: Float)? {
        var total = twist ?? 0
        if !total.isFinite {
            warnings.append("loft twist must be a number of degrees; it was ignored")
            total = 0
        }
        let rotate: [Float] = sections.enumerated().map { i, s in
            guard let r = s.rotate else { return 0 }
            guard r.isFinite else {
                warnings.append("loft section \(number[i]): rotate must be a number of degrees; 0 was used")
                return 0
            }
            return r
        }
        guard total != 0 || rotate.contains(where: { $0 != 0 }) else { return nil }
        return (rotate, total)
    }

    /// `ts` (fractions 0...1) with `extra` added where no stop is within 1e-3.
    static func merged(_ ts: [Float], _ extra: [Float]) -> [Float] {
        var all = ts
        for t in extra where !all.contains(where: { abs($0 - t) < 1e-3 }) { all.append(t) }
        return all.sorted()
    }
}

/// A loft's curved spine: a smooth path through its points with rotation-minimizing frames,
/// measured by length.
struct LoftSpine {
    var samples: [MeshGeometry.PathSample]
    var lengths: [Float]
    var length: Float

    init?(_ raw: [Vec3], up: Vec3?, ringStep: Float, warnings: inout [String]) {
        var points: [Vec3] = []
        var bad = 0
        for p in raw {
            guard p.x.isFinite && p.y.isFinite && p.z.isFinite else { bad += 1; continue }
            if let last = points.last, EngineCore.length(p - last) <= 1e-6 { continue }
            points.append(p)
        }
        if bad > 0 { warnings.append("loft path: \(bad) point(s) that aren't numbers were left out") }
        guard points.count >= 2 else {
            warnings.append("a loft's path needs at least 2 different [x, y, z] points (it has \(points.count)); nothing was built")
            return nil
        }
        var s = MeshGeometry.smoothSamples(points, scales: Array(repeating: 1, count: points.count), closed: false, ringStep: ringStep)
        guard s.count >= 2 else { return nil }
        // A path that starts mostly up (or down) keeps an axis-y loft's sections ([x, z]) instead of a sweep's.
        let t0 = s[0].tangent
        MeshGeometry.frame(&s, closed: false, reference: abs(t0.y) > 0.7 ? Vec3(0, 0, t0.y > 0 ? 1 : -1) : nil)
        if up != nil {
            MeshGeometry.orient(&s, up: up, twist: nil, pointCount: points.count, closed: false, shape: "loft", warnings: &warnings)
        }
        var lengths: [Float] = [0]
        for i in 1..<s.count { lengths.append(lengths[i - 1] + EngineCore.length(s[i].position - s[i - 1].position)) }
        samples = s
        self.lengths = lengths
        length = max(lengths[lengths.count - 1], 1e-6)
    }

    /// The spine's point, direction of travel and section axes `along` meters from its start.
    func frame(at along: Float) -> (position: Vec3, tangent: Vec3, right: Vec3, up: Vec3) {
        let x = min(max(along, 0), lengths[lengths.count - 1])
        var lo = 0, hi = lengths.count - 1
        while hi - lo > 1 {
            let mid = (lo + hi) / 2
            if lengths[mid] <= x { lo = mid } else { hi = mid }
        }
        let a = samples[lo], b = samples[hi]
        let span = lengths[hi] - lengths[lo]
        let t = span > 1e-9 ? (x - lengths[lo]) / span : 0
        let position = a.position + (b.position - a.position) * t
        var tangent = a.tangent + (b.tangent - a.tangent) * t
        tangent = EngineCore.length(tangent) > 1e-9 ? normalize(tangent) : a.tangent
        var up = a.up + (b.up - a.up) * t
        up -= tangent * dot(up, tangent)
        up = EngineCore.length(up) > 1e-6 ? normalize(up) : a.up
        return (position, tangent, normalize(cross(tangent, up)), up)
    }

    /// The fractions (between 0 and 1, ends left out) of the span `from`...`to` meters where the spine has a sample.
    func stops(from a: Float, to b: Float) -> [Float] {
        guard b - a > 1e-6 else { return [] }
        return lengths.filter { $0 > a + 1e-5 && $0 < b - 1e-5 }.map { ($0 - a) / (b - a) }
    }
}

/// Where a loft section sits, in the part's space before `size` (meters as written): its center,
/// the directions its [across, other] run (turned by its `rotate` and the loft's `twist`) and the
/// direction of travel. `metersPerAt` is how far one unit of the section's `at` moves it (1 on an
/// axis, the path's length on a spine). For editors drawing and dragging sections.
public struct MeshBuildSectionFrame: Equatable, Sendable {
    public var center: Vec3
    public var across: Vec3
    public var other: Vec3
    public var forward: Vec3
    public var metersPerAt: Float
}

extension MeshBuildPart {
    /// Each loft section's frame, in file order (empty for other shapes or a spine that can't be built).
    public var loftSectionFrames: [MeshBuildSectionFrame] {
        guard shape == .loft, let sections, !sections.isEmpty else { return [] }
        let axis = axis ?? .y
        var ignored: [String] = []
        var spine: LoftSpine?
        if let path {
            guard let built = LoftSpine(path, up: up, ringStep: 1, warnings: &ignored) else { return [] }
            spine = built
        }
        let alongs = sections.map { $0.at.split(axis).along }.filter(\.isFinite)
        let lo = alongs.min() ?? 0, hi = alongs.max() ?? 1
        let total = loftTwist.map { $0.isFinite ? $0 : 0 } ?? 0
        let (au, av) = axis.sectionAxes
        var eu = Vec3.zero, ev = Vec3.zero, ea = Vec3.zero
        eu[au] = 1
        ev[av] = 1
        ea[axis.index] = 1
        // The same sense as the mesh: right-handed about the axis or the direction of travel.
        let sign: Float = spine == nil && dot(cross(eu, ev), ea) > 0 ? 1 : -1
        return sections.map { section in
            let (rawAlong, offset) = section.at.split(axis)
            let along = rawAlong.isFinite ? rawAlong : 0
            var degrees = section.rotate.map { $0.isFinite ? $0 : 0 } ?? 0
            degrees += total * (along - lo) / max(hi - lo, 1e-6)
            let a = degrees * sign * .pi / 180, c = cosf(a), s = sinf(a)
            var center = ea * along + eu * offset.x + ev * offset.y
            var right = eu, up = ev, forward = ea, scale: Float = 1
            if let spine {
                let f = spine.frame(at: min(max(along, 0), 1) * spine.length)
                (right, up, forward, scale) = (f.right, f.up, f.tangent, spine.length)
                center = f.position + right * offset.x + up * offset.y
            }
            return MeshBuildSectionFrame(center: center, across: right * c + up * s, other: up * c - right * s, forward: forward,
                                         metersPerAt: scale)
        }
    }
}
