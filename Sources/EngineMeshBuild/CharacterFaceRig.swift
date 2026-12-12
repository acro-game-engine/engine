#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineAssets

// The Character Builder's face rig (Roadmap 8C): morph targets made in code on a character's body
// meshes, named after the standard shapes (`FaceShape.all`: blinks, wide eyes, jaw open, smiles,
// frowns, pucker, funnel, stretch, lip roll and press, brows), so `Face` expressions and lip sync
// (visemes compose from them) work on every procedural character.
//
// Each shape is a deformation around landmarks of the head: blinks turn the upper lid down over the
// eyeball (about its center; the lower lid rises a little to meet it), the jaw turns about a hinge
// below the ears with everything under the mouth line, the corners of the mouth move for smiles,
// frowns and stretches, the lips gather for pucker and funnel, the brows lift and drop. The
// realistic human uses the landmarks its head was built from (CharacterHumanBody.swift); the
// shape templates (toy humanoid, quadruped, bird, blob) estimate them from their head shapes and
// close their eyes by squashing the eye shapes. Offsets are in the meshes' bind pose, so the
// shapes apply before skinning.

/// Where a head's features are, in the body meshes' space (bind pose).
struct FaceLandmarks {
    /// Size of the head relative to the realistic human's at proportion 1 (distances and radii scale with it).
    var s: Float
    var eyes: [Vec3]
    /// The eyes have lids that close over them (else blinks squash the eye shapes).
    var hasLids: Bool
    var mouth: Vec3
    var mouthHalfWidth: Float
    var upperLip: Vec3
    var lowerLip: Vec3
    var jawPivot: Vec3
    var chin: Vec3
    var browInner: Float
    var browHeight: Float
    /// Vertices farther than this from `center` aren't part of the face.
    var center: Vec3
    var reach: Float
    /// The head bone: only vertices that mostly follow it are part of the face (not a collar or a
    /// shoulder that happens to be near).
    var headBone: Int? = nil

    /// The realistic human's landmarks (its head prims' positions, CharacterHumanBody.swift).
    static func human(_ rig: CharacterRig) -> FaceLandmarks? {
        guard let head = rig.index(of: "head") else { return nil }
        let base = rig.bones[head].position
        let s = rig.proportions.head * rig.proportions.height
        func p(_ x: Float, _ y: Float, _ z: Float) -> Vec3 { base + Vec3(x, y, z) * s }
        return FaceLandmarks(s: s, eyes: [p(0.032, 0.124, 0.071), p(-0.032, 0.124, 0.071)], hasLids: true,
                             mouth: p(0, 0.0487, 0.0995), mouthHalfWidth: 0.0222 * s, upperLip: p(0, 0.0552, 0.0935),
                             lowerLip: p(0, 0.0425, 0.0925), jawPivot: p(0, 0.088, -0.008), chin: p(0, 0.016, 0.085),
                             browInner: 0.016 * s, browHeight: p(0, 0.143, 0).y, center: p(0, 0.1, 0.03), reach: 0.16 * s, headBone: head)
    }

    /// Landmarks estimated from a shape template's head (the shapes on its head bone, facing +Z).
    static func estimated(_ rig: CharacterRig) -> FaceLandmarks? {
        // No head bone (the blob): the face is on the bone holding the eyes, and the body shape reaching it.
        let named = rig.index(of: "head")
        guard let head = named ?? rig.segments.first(where: { $0.region == .eyes })?.bone
                ?? rig.bones.indices.max(by: { rig.bones[$0].position.y < rig.bones[$1].position.y })
        else { return nil }
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        var eyeCenters: [Vec3] = []
        for segment in rig.segments where segment.bone == head || named == nil && segment.endBone == head {
            if segment.region == .accent { continue }
            let r = max(segment.radius.x, segment.radius.y)
            let a = pointwiseMin(segment.from, segment.to) - Vec3(repeating: r), b = pointwiseMax(segment.from, segment.to) + Vec3(repeating: r)
            if segment.region == .eyes {
                eyeCenters.append((segment.from + segment.to) / 2)
                continue
            }
            lo = pointwiseMin(lo, a)
            hi = pointwiseMax(hi, b)
        }
        guard lo.x <= hi.x else { return nil }
        let center = (lo + hi) / 2, radius = (hi - lo) / 2
        let s = max(radius.y, radius.x) / 0.09
        func front(_ x: Float, _ y: Float) -> Vec3 {
            let u = x / max(radius.x, 1e-4), v = y / max(radius.y, 1e-4)
            return center + Vec3(x, y, radius.z * (max(1 - u * u - v * v, 0)).squareRoot())
        }
        // Left (+X) first, then right.
        let eyes = eyeCenters.isEmpty ? [front(radius.x * 0.35, radius.y * 0.15), front(-radius.x * 0.35, radius.y * 0.15)]
            : eyeCenters.sorted { $0.x > $1.x }
        let mouth = front(0, -radius.y * 0.4)
        return FaceLandmarks(s: s, eyes: eyes, hasLids: false, mouth: mouth, mouthHalfWidth: radius.x * 0.3,
                             upperLip: mouth + Vec3(0, 0.006 * s, 0), lowerLip: mouth - Vec3(0, 0.006 * s, 0),
                             jawPivot: center + Vec3(0, -radius.y * 0.05, -radius.z * 0.2), chin: front(0, -radius.y * 0.8),
                             browInner: radius.x * 0.2, browHeight: center.y + radius.y * 0.45, center: center,
                             reach: max(radius.x, radius.y, radius.z) * 1.25,
                             headBone: named)
    }
}

enum CharacterFaceRig {
    /// `parts` with the face rig's morph targets on the meshes that make up the face (skin and
    /// lips, or the head's shapes; eyes too when they close by squashing).
    static func rigged(_ parts: [CharacterBodyPart], landmarks: FaceLandmarks) -> [CharacterBodyPart] {
        parts.map { part in
            var part = part
            let isEye = part.region == .eyes
            guard !isEye || !landmarks.hasLids else { return part }
            // The realistic head: its skin and lips only (not the shirt's collar).
            guard !landmarks.hasLids || part.name == "skin" || part.name == "lips" else { return part }
            let targets = morphTargets(part.geometry, landmarks: landmarks, eyes: isEye)
            if !targets.isEmpty { part.geometry.morphTargets = targets }
            return part
        }
    }

    static func smoothstep(_ a: Float, _ b: Float, _ x: Float) -> Float {
        let t = min(max((x - a) / (b - a), 0), 1)
        return t * t * (3 - 2 * t)
    }

    static func gauss(_ d: Vec3, _ r: Float) -> Float { expf(-dot(d, d) / (r * r)) }

    /// Turns `p` about the X axis through `pivot` by `angle` radians (positive: the front goes down).
    static func turn(_ p: Vec3, about pivot: Vec3, by angle: Float) -> Vec3 {
        let q = p - pivot, c = cosf(angle), sn = sinf(angle)
        return pivot + Vec3(q.x, q.y * c - q.z * sn, q.y * sn + q.z * c)
    }

    static func turn(normal n: Vec3, by angle: Float) -> Vec3 {
        let c = cosf(angle), sn = sinf(angle)
        return Vec3(n.x, n.y * c - n.z * sn, n.y * sn + n.z * c)
    }

    /// Every standard shape that moves some vertex of `geometry`.
    static func morphTargets(_ geometry: MeshGeometry, landmarks L: FaceLandmarks, eyes: Bool) -> [MorphTarget] {
        let s = L.s
        // Only vertices near the face are considered.
        let skin = geometry.skin
        let face = geometry.vertices.indices.filter { v in
            guard length(geometry.vertices[v].position - L.center) < L.reach else { return false }
            guard let head = L.headBone, let skin, skin.count == geometry.vertices.count else { return true }
            let influence = skin[v]
            var weight: Float = 0
            for k in 0..<4 where Int(influence.joints[k]) == head { weight += influence.weights[k] }
            return weight >= 0.5
        }
        guard !face.isEmpty else { return [] }
        var targets: [MorphTarget] = []
        func shape(_ name: String, _ delta: (Vec3, Vec3) -> (Vec3, Vec3)?) {
            var indices: [UInt32] = [], positions: [Vec3] = [], normals: [Vec3] = []
            for v in face {
                let vertex = geometry.vertices[v]
                guard let (dp, dn) = delta(vertex.position, vertex.normal),
                      max(abs(dp.x), abs(dp.y), abs(dp.z)) > 1e-6 * s || max(abs(dn.x), abs(dn.y), abs(dn.z)) > 1e-5 else { continue }
                indices.append(UInt32(v))
                positions.append(dp)
                normals.append(dn)
            }
            guard !indices.isEmpty else { return }
            targets.append(MorphTarget(name: name, indices: indices, positions: positions, normals: normals))
        }
        let sides: [(name: String, sign: Float)] = [("Left", 1), ("Right", -1)]
        func side(_ p: Vec3, _ sign: Float) -> Float { smoothstep(-0.004 * s, 0.004 * s, (p.x - L.center.x) * sign) }

        // Eyes: lids turn down over the eyeball, or the eye shapes squash.
        for (k, (name, sign)) in sides.enumerated() where k < L.eyes.count {
            // The eye on this side (the nearest one when a template has one eye or more than two).
            let eye = L.eyes.filter { ($0.x - L.center.x) * sign >= 0 }.max { abs($0.x) < abs($1.x) } ?? L.eyes[k]
            if eyes {
                guard !L.hasLids else { continue }
                shape("eyeBlink\(name)") { p, _ in
                    guard (p.x - L.center.x) * sign > 0 else { return nil }
                    return (Vec3(0, (eye.y - p.y) * 0.9, 0), .zero)
                }
                shape("eyeWide\(name)") { p, _ in
                    guard (p.x - L.center.x) * sign > 0 else { return nil }
                    return (Vec3(0, (p.y - eye.y) * 0.25, 0), .zero)
                }
                continue
            }
            guard L.hasLids else { continue }
            // Upper lid: from the opening's edge up to the crease; the lower lid lifts a little.
            func lid(_ p: Vec3, close: Float, lower: Float) -> Float {
                let q = (p - eye) / s
                guard q.z > -0.004, abs(q.x) < 0.03 else { return 0 }
                let across = 1 - smoothstep(0.017, 0.026, abs(q.x))
                let upper = smoothstep(-0.003, 0.002, q.y) * (1 - smoothstep(0.011, 0.023, q.y))
                let low = smoothstep(-0.016, -0.009, q.y) * (1 - smoothstep(-0.006, -0.002, q.y))
                return across * (upper * close + low * lower)
            }
            shape("eyeBlink\(name)") { p, n in
                let angle = lid(p, close: 1.05, lower: -0.2)
                guard angle != 0 else { return nil }
                return (turn(p, about: eye, by: angle) - p, turn(normal: n, by: angle) - n)
            }
            shape("eyeWide\(name)") { p, n in
                let angle = lid(p, close: -0.22, lower: 0.06)
                guard angle != 0 else { return nil }
                return (turn(p, about: eye, by: angle) - p, turn(normal: n, by: angle) - n)
            }
        }
        guard !eyes else { return targets }

        // Jaw: everything below the mouth line (the band wider toward the cheeks) turns about the hinge.
        func jawWeight(_ p: Vec3) -> Float {
            let q = p - L.mouth
            let band = 0.0022 * s + 0.25 * max(abs(q.x) - L.mouthHalfWidth * 0.6, 0)
            let below = 1 - smoothstep(-band, band * 0.8, q.y)
            let front = smoothstep(L.jawPivot.z - 0.01 * s, L.jawPivot.z + 0.035 * s, p.z)
            let neck = smoothstep(L.chin.y - 0.045 * s, L.chin.y - 0.005 * s, p.y)
            let width = 1 - smoothstep(0.055 * s, 0.07 * s, abs(p.x - L.center.x))
            return below * front * neck * width
        }
        shape(FaceShape.jawOpen) { p, n in
            let angle = 0.24 * jawWeight(p)
            guard angle > 0 else { return nil }
            return (turn(p, about: L.jawPivot, by: angle) - p, turn(normal: n, by: angle) - n)
        }
        // Mouth corners.
        for (name, sign) in sides {
            let corner = L.mouth + Vec3(L.mouthHalfWidth * sign, 0, -0.012 * s)
            let cheek = corner + Vec3(0.016 * sign, 0.028, -0.03) * s
            shape("mouthSmile\(name)") { p, _ in
                let g = gauss(p - corner, 0.017 * s) * side(p, sign), c = gauss(p - cheek, 0.02 * s) * side(p, sign)
                return (Vec3(0.0035 * sign, 0.0045, -0.0025) * s * g + Vec3(0, 0.0025, 0.001) * s * c, .zero)
            }
            shape("mouthFrown\(name)") { p, _ in
                let g = gauss(p - corner, 0.016 * s) * side(p, sign)
                return (Vec3(0.001 * sign, -0.0045, -0.001) * s * g, .zero)
            }
            shape("mouthStretch\(name)") { p, _ in
                let g = gauss(p - corner, 0.018 * s) * side(p, sign)
                return (Vec3(0.0045 * sign, -0.001, -0.0015) * s * g, .zero)
            }
        }
        // Lips.
        let lips = L.mouth + Vec3(0, 0, -0.006 * s)
        shape(FaceShape.mouthPucker) { p, _ in
            let g = gauss(p - lips, 0.022 * s)
            return (Vec3(-(p.x - lips.x) * 0.32, 0, 0.0045 * s) * g, .zero)
        }
        shape(FaceShape.mouthFunnel) { p, _ in
            let g = gauss(p - lips, 0.022 * s)
            let up: Float = p.y >= L.mouth.y ? 0.0018 : -0.0028
            return (Vec3(-(p.x - lips.x) * 0.2, up * s, 0.0035 * s) * g, .zero)
        }
        shape(FaceShape.mouthClose) { p, _ in
            let g = gauss(p - lips, 0.016 * s)
            return (Vec3(0, (p.y >= L.mouth.y ? -0.0012 : 0.0012) * s, 0) * g, .zero)
        }
        shape(FaceShape.mouthRollLower) { p, _ in
            let g = gauss(p - L.lowerLip, 0.011 * s) * (1 - smoothstep(-0.001 * s, 0.002 * s, p.y - L.mouth.y))
            return (Vec3(0, 0.0028, -0.004) * s * g, .zero)
        }
        // Brows (above the eyes, in front).
        let browFront = L.eyes.map(\.z).max() ?? L.center.z
        func brow(_ p: Vec3) -> Float {
            smoothstep(browFront - 0.03 * s, browFront - 0.005 * s, p.z) * gauss(Vec3(0, p.y - L.browHeight, 0), 0.016 * s)
        }
        shape(FaceShape.browInnerUp) { p, _ in
            let inner = gauss(Vec3(abs(p.x - L.center.x) - L.browInner, 0, 0), 0.016 * s)
            return (Vec3(0, 0.0045 * s, 0) * brow(p) * inner, .zero)
        }
        for (name, sign) in sides {
            shape("browDown\(name)") { p, _ in
                let w = brow(p) * side(p, sign) * gauss(Vec3(abs(p.x - L.center.x) - L.browInner * 2, 0, 0), 0.022 * s)
                return (Vec3(-0.0012 * sign, -0.0035, 0.0005) * s * w, .zero)
            }
            shape("browOuterUp\(name)") { p, _ in
                let w = brow(p) * side(p, sign) * gauss(Vec3(abs(p.x - L.center.x) - L.browInner * 3, 0, 0), 0.018 * s)
                return (Vec3(0, 0.0045, 0) * s * w, .zero)
            }
        }
        return targets
    }
}

extension CharacterRig {
    /// The face rig's landmarks: the realistic human's own, else estimated from the head shapes.
    var faceLandmarks: FaceLandmarks? { isRealisticHuman ? FaceLandmarks.human(self) : FaceLandmarks.estimated(self) }
}
