#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene
import EngineGameplay

/// `SceneRenderer`'s time of day and atmosphere sky (SkyAtmosphere.swift).
///
/// `prepare` resolves the frame's sky (`SkyResolver`: the scene's `.sky` profile with the
/// `SkyVolume`s around the camera blended over it, evaluated at the world's `TimeOfDay`). A clock
/// that `drivesLight` points the first directional light at the sun or the moon and colors it
/// (the world's components stay as they are, so the editor shows the clock's effect without
/// playing). With `SkyMode.atmosphere` the sky also sets the hemisphere ambient and the fog
/// color, the atmosphere's passes are set up, aerial perspective joins the post-processing
/// scene effects (before volumetric fog), and the exposure and grading get the sky's night
/// adaptation and time-of-day tint.
extension SceneRenderer {
    /// The frame's sky, or nil when the world has neither a `TimeOfDay` nor an atmosphere sky.
    /// With an atmosphere sky, `environment` gets the sky's ambient and fog colors.
    func resolveSky(world: World, environment: inout SceneEnvironment, eye: Vec3) -> SkyState? {
        let clock = world.timeOfDay()?.clock
        guard environment.sky == .atmosphere || clock != nil else {
            skyState = nil
            return nil
        }
        let fallback = RenderPrep.findLight(in: world).map { -$0.light.travelDirection(world: $0.world) } ?? normalize(Vec3(0.5, 0.75, 0.35))
        var profile = SkyResolver.blendedProfile(world: world, environment: environment, eye: eye, assets: assets)
        applyWeather(to: &profile)
        let state = SkyResolver.evaluate(profile, clock: clock, eyeHeight: eye.y, fallbackToSun: fallback)
        if environment.sky == .atmosphere {
            environment.skyColor = state.ambientSky
            environment.groundColor = state.ambientGround
            environment.ambientIntensity = 1
            environment.fogColor = state.fogColor
        }
        skyState = state
        return state
    }

    /// Sets up the atmosphere's passes for the frame (or turns them off). `views`: for
    /// `beginViews` (no single camera: no clouds or aerial perspective).
    func prepareAtmosphere(_ sky: SkyState?, environment: SceneEnvironment, eye: Vec3, view: Mat4, projection: Mat4,
                           previousViewProj: Mat4, size: (width: Int, height: Int), elapsed: Double, views: Bool = false) {
        atmosphere.applySetup = nil
        atmosphere.applyDepth = nil
        guard let sky, environment.sky == .atmosphere else {
            atmosphere.disable()
            return
        }
        _ = atmosphere.prepare(state: sky, intensity: environment.environmentIntensity, eye: eye, view: view, projection: projection,
                               previousViewProj: previousViewProj, size: size, quality: views ? .low : quality, elapsed: elapsed)
    }

    /// Chains aerial perspective into the post-processor's scene effects and applies the sky's
    /// exposure and grading (called after `prepareVolumetricFog`).
    func prepareAerialPerspective(engine: some SceneRenderHost, viewProjection: Mat4, eye: Vec3, reversedZ: Bool,
                                  size: (width: Int, height: Int)) {
        guard atmosphere.uniforms != nil, let state = skyState else { return }
        // Night adaptation and the hour's grading need the post-processing path.
        engine.postProcess = SkyResolver.graded(engine.postProcess ?? .passthrough, by: state)
        guard atmosphere.aerialActive, size.width > 0, size.height > 0, let postProcessor = engine.postProcessor else { return }
        atmosphere.applySetup = .init(viewProjection: viewProjection, eye: eye, reversedZ: reversedZ, size: size)
        let previous = postProcessor.sceneEffect
        postProcessor.sceneEffect = { [weak self] scene in
            let hazed = self?.runAerialPerspective(scene: scene)
            let input = hazed ?? scene
            return previous?(input) ?? hazed
        }
    }

    /// The camera's depth for aerial perspective: a prepass another effect already made, else its own.
    func renderAtmosphereDepth(frame: Frame) {
        guard let setup = atmosphere.applySetup else { return }
        for shared in [particleDepth?.texture, volumetric.depth, contactShadows.depth] {
            if let shared, shared.width == setup.size.width, shared.height == setup.size.height {
                atmosphere.applyDepth = shared
                return
            }
        }
        guard let texture = depthTexture(&particleDepthTexture, size: setup.size) else {
            atmosphere.applySetup = nil
            return
        }
        renderDepthPrepass(into: texture, list: list, instances: uploaded, viewProjection: setup.viewProjection, eye: setup.eye,
                           reversedZ: setup.reversedZ, frame: frame)
        atmosphere.applyDepth = texture
    }

    func runAerialPerspective(scene: GPUTexture) -> GPUTexture? {
        guard let setup = atmosphere.applySetup, let depth = atmosphere.applyDepth else { return nil }
        return atmosphere.applyAerialPerspective(scene: scene, depth: depth, viewProj: setup.viewProjection, eye: setup.eye,
                                                 reversedZ: setup.reversedZ)
    }

    /// Image-based lighting updates completed (the amortized atmosphere counts one per three frames).
    public var environmentUpdates: Int { environmentLighting.updates }
}
