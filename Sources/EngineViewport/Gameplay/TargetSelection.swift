#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineAssets
import EngineUI
import EngineRendering

// Click- and tab-targeting with the engine's picking and cameras (ACRO_NEEDS 9). The rules are in
// EngineScene/Gameplay/Targeting; this adds the parts that need meshes and cameras.

extension World {
    /// Click-targeting: selects the unit `ray` hits first for `viewer` (picked against meshes, so
    /// a wall in front hides what is behind it; a hit on a body part, weapon or other child of a
    /// unit selects the unit). Returns the unit, or nil when the ray hits no unit (the target
    /// stays as it was) or it can't be targeted.
    @discardableResult
    public func clickTarget(_ ray: Ray, picker: ScenePicker, for viewer: Entity) -> Entity? {
        guard let hit = picker.pick(ray, in: self), let unit = damageable(hit.entity) else { return nil }
        return setTarget(unit, for: viewer) == nil ? unit : nil
    }

    /// The eye and flattened forward direction of a camera entity (it looks down its -Z).
    public func cameraEyeAndForward(_ camera: Entity) -> (eye: Vec3, forward: Vec3) {
        let m = worldMatrix(of: camera)
        let f = m * Vec4(0, 0, -1, 0)
        return (Vec3(m.c3.x, m.c3.y, m.c3.z), Vec3(f.x, f.y, f.z))
    }

    /// Tab-targeting from a camera entity (see `tabTarget(for:eye:forward:)`).
    @discardableResult
    public func tabTarget(for viewer: Entity, camera: Entity, range: Float? = nil, angle: Float? = nil) -> Entity? {
        let view = cameraEyeAndForward(camera)
        return tabTarget(for: viewer, eye: view.eye, forward: view.forward, range: range, angle: angle)
    }
}
