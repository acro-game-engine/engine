/// Which animators the scene animation system poses (`World.animationPoses`; ACRO_NEEDS item 6).
///
/// A headless server shows nothing, so sampling clips and writing every bone's `Transform` is
/// wasted work except where gameplay reads the bones. With `.gameplay` every animator still
/// advances (times, crossfades, state machine transitions, animation events, which gameplay
/// listens to), but only animators with a `Hitbox` or `Hurtbox` on one of their targets are
/// sampled and written. Dedicated servers (`GameServer`) set it; the editor and games keep `.all`.
public enum AnimationPosePolicy: String, Codable, Sendable {
    case all
    case gameplay
}
