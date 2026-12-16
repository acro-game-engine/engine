#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EngineGameplay
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineText

/// Rotates its entity about `axis` at `speed` radians per second while the world's systems run
/// (play mode, built games). The starter scene uses it so that pressing Play visibly does
/// something. Runs from `World.addBuiltinAnimationSystems()`.
public struct Spin: Component, Equatable, Sendable {
    public static let componentName = "Spin"
    public static var fieldHints: [String: FieldHints] {
        ["speed": FieldHints(step: 0.05, tooltip: "Radians per second"), "axis": FieldHints(step: 0.1)]
    }

    public var axis: Vec3
    public var speed: Float

    public init(axis: Vec3 = Vec3(0, 1, 0), speed: Float = 1) {
        self.axis = axis
        self.speed = speed
    }
}

extension World {
    /// Registers the data-driven animation systems: `Spin`, `FieldAnimator`, `LightFlicker`
    /// (all in `.update`), `TimeOfDay` (the "timeOfDay" system), `CameraPath` (`.lateUpdate`, after gameplay moved its targets) and
    /// `TilemapMotion` (`.lateUpdate`, after the camera moved: placed tilemaps' parallax and tiles).
    /// They need no game module, so every host that runs a scene's systems calls this: the
    /// editor's play mode (`addEditorSystems`), `GamePlayer` (built games) and `GameRunner`.
    /// Idempotent. Scenes without those components pay one count check per system per frame.
    @MainActor public func addBuiltinAnimationSystems() {
        guard !systemNames(in: .update).contains("builtin.spin") else { return }
        // Declared systems (Roadmap 7A) run in parallel with the declared systems they don't conflict with.
        addSystem("builtin.spin", stage: .update, access: SystemAccess.components(reads: [Spin.self], writes: [Transform.self])) { world in
            let dt = world.time.delta
            world.queryMutating(Transform.self, Spin.self) { _, transform, spin in
                guard spin.speed != 0, length(spin.axis) > 0 else { return }
                transform.rotation = (Quat(angle: spin.speed * dt, axis: normalize(spin.axis)) * transform.rotation).normalized
            }
        }
        addSystem("builtin.fieldAnimator", stage: .update) { world in world.runFieldAnimators() }
        addSystem("builtin.lightFlicker", stage: .update,
                  access: SystemAccess.components(writes: [LightFlicker.self, PointLight.self, SpotLight.self])) { world in world.runLightFlickers() }
        addSystem("builtin.cameraPath", stage: .lateUpdate) { world in world.runCameraPaths() }
        addSystem("builtin.tilemapMotion", stage: .lateUpdate) { world in world.runTilemapMotion() }
        // The world's clock (`TimeOfDay`), which moves the sun and the sky.
        addTimeOfDaySystem()
    }
}
