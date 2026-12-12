#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EnginePhysics
import EngineScene

// The Character Builder's cloth hook (Roadmap 6A): `CharacterBuild.cloth` garments fitted to the
// rig. `CharacterImporter` makes each garment's sheet with `ClothGarment.mesh`, moves it into the
// character's space by `clothFit`, skins it to the fit's bone and puts a `Cloth` on it with the
// fit's colliders riding the bones.

/// Where a garment sits on a rig and what keeps it off the body.
public struct CharacterClothFit: Equatable, Sendable {
    /// The bone the garment is skinned to (its pins follow it).
    public var bone: Int
    /// The sheet's own space to the character's (rest pose).
    public var placement: Mat4
    /// The sheet's size after scaling to the rig.
    public var size: Vec2
    /// Capsules on bones (bone index, both ends in that bone's space, radius).
    public var colliders: [(bone: Int, center: Vec3, end: Vec3, radius: Float)]

    public static func == (a: CharacterClothFit, b: CharacterClothFit) -> Bool {
        a.bone == b.bone && a.placement == b.placement && a.size == b.size && a.colliders.count == b.colliders.count
            && zip(a.colliders, b.colliders).allSatisfy { $0.bone == $1.bone && $0.center == $1.center && $0.end == $1.end && $0.radius == $1.radius }
    }
}

extension CharacterRig {
    /// How `profile`'s sheet fits this rig: a cape (or panel) from the shoulders down the back, a
    /// skirt around the hips, sized by the proportions; nil for the `mesh` shape (nothing to fit).
    /// `profile.bone` names the bone when it has one (else chest for capes, hips for skirts, the root
    /// when the template has neither).
    public func clothFit(_ profile: ClothProfile) -> CharacterClothFit? {
        guard profile.shape != .mesh else { return nil }
        let s = proportions.height, w = proportions.width
        let skirt = profile.shape == .skirt
        let fallback = skirt ? "hips" : "chest"
        let bone = (!profile.bone.isEmpty ? index(of: profile.bone) : nil) ?? index(of: fallback) ?? 0
        let size = profile.clampedSize * Vec2(w, 1) * s
        // The body's capsules near the garment, in their bones' spaces.
        var colliders: [(bone: Int, center: Vec3, end: Vec3, radius: Float)] = []
        let names = skirt ? ["hips", "spine", "upperLeg.L", "upperLeg.R", "lowerLeg.L", "lowerLeg.R", "body"]
            : ["hips", "spine", "chest", "neck", "upperArm.L", "upperArm.R", "upperLeg.L", "upperLeg.R", "lowerLeg.L", "lowerLeg.R", "body"]
        for segment in segments where segment.shape == .capsule || segment.shape == .sphere {
            guard names.contains(bones[segment.bone].name) else { continue }
            let origin = bones[segment.bone].position
            // The mean radius and a little more: the drawn body bulges past its segments, and a round
            // capsule is narrower than the body at the sides.
            colliders.append((segment.bone, segment.from - origin, segment.to - origin, Self.clothRadius(segment)))
        }
        let anchor = bones[bone].position
        let depth = segments.first { $0.bone == bone }.map { max(Self.clothRadius($0), 0.02) } ?? 0.1 * s
        let placement: Mat4
        if skirt {
            placement = Mat4.translation(Vec3(anchor.x, anchor.y + 0.03 * s, anchor.z))
        } else {
            // From the top of the shoulders (the upper arms' height, else the bone's top), behind the back.
            let shoulder = index(of: "upperArm.L").map { bones[$0].position.y + 0.035 * s } ?? anchor.y + depth
            placement = Mat4.translation(Vec3(anchor.x, shoulder, anchor.z - depth))
        }
        return CharacterClothFit(bone: bone, placement: placement, size: size, colliders: colliders)
    }

    /// A body segment's collider radius for cloth.
    static func clothRadius(_ segment: CharacterSegment) -> Float { (segment.radius.x + segment.radius.y) / 2 * 1.15 }
}
