// Android smoke test (docs/Android.md): a small lit scene drawn by `SceneRenderer` with the UI on
// top, in a NativeActivity (the library is libAndroidSmoke.so; the manifest's
// android.app.lib_name). It shows the touches (a ring per finger, a log line per touch change),
// the safe area (an outline), the drawable size and frame rate, and device motion. It also checks
// that the main dispatch queue and @MainActor tasks run on the activity's main thread. Only in the
// package with ENGINE_ANDROID=1.
//
// Build, package, install and run on the emulator and take a screenshot:
//   Scripts/android-emulator-smoke.sh
import Engine
#if os(Android)
import Foundation

@MainActor
final class AndroidSmoke: Game {
    private let world = World()
    private var renderer: SceneRenderer!
    private var frames = 0
    private var spinner: Entity?

    func setup(engine: Engine) throws {
        renderer = try SceneRenderer(engine: engine)
        try renderer.registerMaterial(Material(shading: .blinnPhong, baseColor: Vec4(0.6, 0.6, 0.58, 1), checker: true, specular: 0.1),
                                      key: "checker")
        _ = world.spawn(Transform.looking(from: Vec3(0, 4, 9), at: Vec3(0, 1, 0)),
                        Camera(fovY: .pi / 3, near: 0.1, far: 200, clearColor: Vec4(0.55, 0.62, 0.74, 1)))
        _ = world.spawn(Transform(rotation: .lookRotation(forward: -Vec3(0.45, 0.8, 0.35))), DirectionalLight(intensity: 1.3, shadowExtent: 14))
        _ = world.spawn(Transform(position: Vec3(0, -0.5, 0), scale: Vec3(20, 1, 20)),
                        MeshRenderer(mesh: .cube, material: MaterialHandle("checker"), castsShadows: false))
        for i in 0..<3 {
            _ = world.spawn(Transform(position: Vec3(Float(i) * 1.8 - 1.8, 0.6, 1), scale: Vec3(repeating: 0.8)),
                            MeshRenderer(mesh: .sphere, tint: Vec3(0.3 + Float(i) * 0.3, 0.5, 0.9 - Float(i) * 0.3)))
        }
        spinner = world.spawn(Transform(position: Vec3(0, 1.6, -1), scale: Vec3(repeating: 1.2)),
                              MeshRenderer(mesh: .cube, tint: Vec3(0.95, 0.6, 0.2)))
        engine.world = world
        let size = engine.ui.framebufferSize
        EngineLog.info("AndroidSmoke: started, \(engine.device.deviceName), \(size.width)x\(size.height) px at \(engine.ui.scale)x")
        // Audio: miniaudio's AAudio (or OpenSL ES) backend.
        EngineLog.info("AndroidSmoke: audio device \(engine.audio.device.name)")
        // The main queue and the main actor's executor run from the activity's looper.
        DispatchQueue.main.async { EngineLog.info("AndroidSmoke: DispatchQueue.main ran") }
        Task { @MainActor in EngineLog.info("AndroidSmoke: a @MainActor task ran") }
    }

    func update(engine: Engine, dt: Float) {
        frames += 1
        if let spinner {
            world.modify(Transform.self, for: spinner) { $0.rotation = Quat(angle: Float(engine.time), axis: normalize(Vec3(0.3, 1, 0.2))) }
        }
        for event in engine.input.touchEvents {
            EngineLog.info("AndroidSmoke: touch #\(event.id) \(event.phase) at \(Int(event.position.x)), \(Int(event.position.y)) pt")
        }
        if engine.input.wasPressed(.escape) { EngineLog.info("AndroidSmoke: Back pressed (Key.escape)") }
        let ui = engine.ui
        let size = ui.framebufferSize
        let points = ui.size
        let safe = engine.safeAreaInsets
        let area = UIRect(x: safe.left, y: safe.top, width: points.x - safe.left - safe.right, height: points.y - safe.top - safe.bottom)
        ui.strokeRect(area.inset(by: 2), color: UIColor(0.2, 1, 0.4), width: 3, radii: UICornerRadii(12))
        let motion = engine.input.deviceMotion
        var lines = [
            "Acro on Android: frame \(frames), \(Int(engine.stats.fps.rounded())) fps",
            "\(size.width)x\(size.height) px at \(ui.scale)x",
            "safe area: top \(Int(safe.top)) left \(Int(safe.left)) bottom \(Int(safe.bottom)) right \(Int(safe.right))",
            "touches: \(engine.input.touches.count)",
            motion.isAvailable ? "gravity: \(motion.gravity)" : "no device motion",
        ]
        for touch in engine.input.touches { lines.append("  #\(touch.id) \(touch.phase) at \(Int(touch.position.x)), \(Int(touch.position.y))") }
        ui.fillRect(UIRect(x: area.x + 12, y: area.y + 12, width: min(area.width - 24, 420), height: Float(lines.count) * 24 + 16),
                    color: UIColor(0, 0, 0, 0.55), radii: UICornerRadii(8))
        for (i, line) in lines.enumerated() {
            ui.drawText(line, at: Vec2(area.x + 22, area.y + 20 + Float(i) * 24), size: 17, color: .white)
        }
        for touch in engine.input.touches {
            ui.strokeRect(UIRect(x: touch.position.x - 40, y: touch.position.y - 40, width: 80, height: 80),
                          color: UIColor(1, 0.85, 0.2), width: 4, radii: UICornerRadii(40))
        }
        if frames == 120 {
            EngineLog.info("AndroidSmoke: 120 frames, \(Int(engine.stats.fps.rounded())) fps, motion \(motion.isAvailable ? "\(motion.gravity)" : "unavailable")")
        }
    }

    func renderOffscreen(engine: Engine, frame: Frame) {
        renderer.renderOffscreen(world: world, engine: engine, frame: frame)
    }

    func render(engine: Engine, pass: RenderPass) {
        renderer.draw(pass)
    }
}

/// NativeActivity → ANativeActivity_onCreate (CAndroid) → here, on the main thread.
@_cdecl("acro_android_main")
public func androidMain() {
    Engine.runApp {
        (try Engine(config: EngineConfig(title: "AndroidSmoke", showDebugOverlay: false)), AndroidSmoke())
    }
}
#endif
