#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGameplay
import EngineGraphics
import EngineScene

// The physically based sky and volumetric clouds of `SkyMode.atmosphere` for `SceneRenderer`
// (ACRO_NEEDS item 23, Roadmap 4A). Shaders: atmosphere.glsl (the overview and sources),
// clouds.glsl. Everything is fragment passes into 2D targets, so it runs on every backend.
//
// Per frame, before the scene pass (`render`, from `renderShadows`):
// 1. transmittance (256 x 64) and multiple-scattering (32 x 32) LUTs, only when the air changes;
// 2. the cloud noises and weather map, once (cloud_noise.frag);
// 3. the sky-view LUT (256 x 128) from the eye's altitude, both lights;
// 4. aerial perspective froxels (32^3 as 1024 x 32) for the main camera (medium and up);
// 5. clouds: the march at a quarter (medium, high) or half (ultra) of the render size, then the
//    temporal resolve into one of two history targets (off on low and on WebGL 2);
// 6. the cloud shadow map (256 x 256 around the camera) that contact_shadows.comp folds into
//    the sun's screen-space shadow mask (needs compute: not on WebGL 2).
// The scene pass then draws the sky (sky_atmosphere.frag, `drawSky`); image-based lighting
// prefilters env_base_atmosphere.frag's image of it (`EnvironmentLighting`, amortized over three
// frames); post-processing applies aerial perspective to the opaque pixels (`applyAerialPerspective`).

/// Uniform buffer 2 of the atmosphere passes. Must match `Atmosphere` in atmosphere.glsl.
struct AtmosphereUniforms: BitwiseCopyable, Equatable {
    var inverseViewProj = Mat4.identity
    var params = Vec4.zero
    var extra = Vec4.zero
    var planet = Vec4.zero
    var rayleigh = Vec4.zero
    var mie = Vec4.zero
    var mieExtra = Vec4.zero
    var ozone = Vec4.zero
    var groundAlbedo = Vec4.zero
    var sunDirection = Vec4.zero
    var sunIlluminance = Vec4.zero
    var moonDirection = Vec4.zero
    var moonIlluminance = Vec4.zero
    var nightSky = Vec4.zero
    var skyTint = Vec4.zero
    var starRotation = Mat4.identity
    var cloudLayer = Vec4.zero
    var cloudParams = Vec4.zero
    var cloudWind = Vec4.zero
    var cloudColor = Vec4.zero
    var cloudLight = Vec4.zero
    var cloudLightColor = Vec4.zero
    var cloudAmbient = Vec4.zero
    var cloudShadow = Vec4.zero
    var screen = Vec4.zero
    var cloudSteps = Vec4.zero
    var viewProj = Mat4.identity
    var previousViewProj = Mat4.identity
    var eye = Vec4.zero
}

/// What each quality tier spends on the sky (`AtmosphereRenderer.Settings.forQuality`).
public struct AtmosphereQuality: Equatable, Sendable {
    /// Clouds at all, and the cloud target's size as a divisor of the render size.
    public var clouds: Bool
    public var cloudDivisor: Int
    /// Samples along each view ray and toward the light.
    public var cloudSteps: Int
    public var cloudLightSteps: Int
    /// The detail noise's erosion.
    public var cloudDetail: Bool
    /// Cloud shadows on the ground (through the contact shadow mask).
    public var cloudShadows: Bool
    /// Aerial perspective over the scene (needs the depth prepass).
    public var aerialPerspective: Bool

    /// Off on low (sky and its lighting only), cheap on medium, full on high, half-resolution clouds on ultra.
    public static func forQuality(_ quality: RenderQuality, backend: GraphicsBackend) -> AtmosphereQuality {
        var q: AtmosphereQuality
        switch quality {
        case .low: q = AtmosphereQuality(clouds: false, cloudDivisor: 4, cloudSteps: 0, cloudLightSteps: 0, cloudDetail: false,
                                         cloudShadows: false, aerialPerspective: false)
        case .medium: q = AtmosphereQuality(clouds: true, cloudDivisor: 4, cloudSteps: 32, cloudLightSteps: 3, cloudDetail: false,
                                            cloudShadows: true, aerialPerspective: true)
        case .high: q = AtmosphereQuality(clouds: true, cloudDivisor: 4, cloudSteps: 64, cloudLightSteps: 5, cloudDetail: true,
                                          cloudShadows: true, aerialPerspective: true)
        case .ultra: q = AtmosphereQuality(clouds: true, cloudDivisor: 2, cloudSteps: 96, cloudLightSteps: 6, cloudDetail: true,
                                           cloudShadows: true, aerialPerspective: true)
        }
        if backend == .webgl2 {
            // No compute (cloud shadows ride on the contact shadow pass) and integrated GPUs: clouds off.
            q.clouds = false
            q.cloudShadows = false
        }
        return q
    }
}

/// Renders `SkyMode.atmosphere` (see the comment at the top of this file).
@MainActor
final class AtmosphereRenderer {
    let device: RenderDevice
    private let placeholder: GPUTexture
    private let wrapSampler: GPUSampler
    private let clampSampler: GPUSampler
    private let pointSampler: GPUSampler

    private struct Pipelines {
        var transmittance, multiScatter, skyView, aerial, noise, clouds, resolve, shadow, environment, apply: RenderPipeline
    }

    private var pipelines: Pipelines?
    private var skyPipelines: [Bool: RenderPipeline] = [:]
    private var failed = false

    private var transmittance: GPURenderTarget?
    private var multiScatter: GPURenderTarget?
    private var skyView: GPURenderTarget?
    private var aerial: GPURenderTarget?
    private var shapeNoise: GPURenderTarget?
    private var detailNoise: GPURenderTarget?
    private var weather: GPURenderTarget?
    private var weatherSeed: Int?
    private var cloudRaw: GPURenderTarget?
    private var cloudHistory: [GPURenderTarget] = []
    private var historyIndex = 0
    private var historyValid = false
    private var cloudShadowMap: GPURenderTarget?
    /// The air the LUTs were made for.
    private var lutKey: AtmosphereUniforms?
    private var frameIndex: Float = 0

    /// This frame's setup (nil: no atmosphere sky this frame).
    private(set) var uniforms: AtmosphereUniforms?
    private(set) var settings = AtmosphereQuality.forQuality(.high, backend: .metal)
    /// The main view the clouds were marched for (the sky draws them only there).
    private var mainView: (view: Mat4, projection: Mat4)?
    /// Whether the frame has clouds / a cloud shadow map / aerial perspective.
    private(set) var cloudsActive = false
    private(set) var cloudShadowsActive = false
    private(set) var aerialActive = false
    /// The cloud shadow map's placement: center (x, z), extent, ground height.
    private(set) var cloudShadowPlacement = Vec4.zero
    private(set) var cloudLightDirection = Vec3(0, 1, 0)
    /// The frame's sky state (for stats and tools).
    private(set) var state: SkyState?
    /// Aerial perspective's view this frame (set by `SceneRenderer.prepareAerialPerspective`) and its depth prepass.
    struct ApplySetup {
        var viewProjection: Mat4
        var eye: Vec3
        var reversedZ: Bool
        var size: (width: Int, height: Int)
    }
    var applySetup: ApplySetup?
    var applyDepth: GPUTexture?

    /// No atmosphere this frame.
    func disable() {
        uniforms = nil
        cloudsActive = false
        cloudShadowsActive = false
        aerialActive = false
        state = nil
        historyValid = false
    }

    init(device: RenderDevice, placeholder: GPUTexture) throws {
        self.device = device
        self.placeholder = placeholder
        wrapSampler = try device.makeSampler(SamplerDescriptor(filter: .linear, addressMode: .repeat))
        clampSampler = try device.makeSampler(SamplerDescriptor(filter: .linear))
        pointSampler = try device.makeSampler(SamplerDescriptor(filter: .nearest))
    }

    /// The texture the environment's base pass reads (the sky-view LUT), nil before the first frame.
    var skyViewTexture: GPUTexture? { skyView?.texture }
    var cloudShadowTexture: GPUTexture? { cloudShadowsActive ? cloudShadowMap?.texture : nil }

    /// Sets up the frame: `state` from `SkyResolver`, the main camera's `view` and unjittered
    /// `projection`, last frame's view-projection, the render size and the elapsed world time
    /// (the wind's drift). Returns false when the atmosphere can't run (pipelines failed).
    func prepare(state: SkyState, intensity: Float, eye: Vec3, view: Mat4, projection: Mat4, previousViewProj: Mat4,
                 size: (width: Int, height: Int), quality: RenderQuality, elapsed: Double) -> Bool {
        uniforms = nil
        cloudsActive = false
        cloudShadowsActive = false
        aerialActive = false
        self.state = nil
        guard !failed else { return false }
        do { try makePipelines() } catch {
            print("SceneRenderer: atmosphere sky unavailable: \(error)")
            failed = true
            return false
        }
        self.state = state
        settings = AtmosphereQuality.forQuality(quality, backend: device.backend)
        let p = state.profile
        let a = p.atmosphere
        let c = p.clouds
        let tint = state.tint
        var u = AtmosphereUniforms()
        var rotation = view
        rotation.c3 = Vec4(0, 0, 0, 1)
        u.inverseViewProj = (projection * rotation).inverse
        u.params = Vec4(2, intensity, 1, 0)
        u.planet = Vec4(max(a.planetRadius, 1), max(a.planetRadius, 1) + max(a.atmosphereHeight, 1), max(eye.y, 1) * 0.001,
                        max(a.multipleScattering, 0))
        u.rayleigh = Vec4(a.rayleighScattering * 1e-3, max(a.rayleighScaleHeight, 0.01))
        u.mie = Vec4(a.mieColor * (a.mieScattering * 1e-3), max(a.mieScaleHeight, 0.01))
        let apRange: Float = 32
        u.mieExtra = Vec4(max(a.mieAbsorption, 0) * 1e-3, min(max(a.mieAnisotropy, -0.99), 0.99), max(a.aerialPerspectiveScale, 0) * 0.001, apRange)
        u.ozone = Vec4(a.ozoneAbsorption * 1e-3, 0)
        u.groundAlbedo = Vec4(a.groundAlbedo, max(a.starBrightness, 0))
        u.sunDirection = Vec4(state.sunDirection, cosf(a.sunDiameter * 0.5 * .pi / 180))
        // The engine's lights are in "a white Lambert surface facing them reflects color x intensity"
        // units, pi times a physical illuminance's; the sky is scaled to match.
        u.sunIlluminance = Vec4(state.sunIlluminance * .pi, 10 * max(a.sunDiskIntensity, 0))
        u.moonDirection = Vec4(state.moonDirection, cosf(a.moonDiameter * 0.5 * .pi / 180))
        u.moonIlluminance = Vec4(state.moonIlluminance * .pi, state.moonIllumination)
        u.nightSky = Vec4(a.nightSkyColor * tint.sky, state.night)
        u.skyTint = Vec4(tint.sky, 0)
        u.starRotation = state.clock?.starRotation ?? .identity
        // Clouds: the light that reaches the layer (the brighter of the sun and the moon).
        let cloudAltitude = (c.bottom + c.top) * 0.0005
        let sunAtClouds = state.sunIlluminance * AtmosphereModel.transmittance(a, altitude: cloudAltitude, direction: state.sunDirection)
        let moonAtClouds = state.moonIlluminance * AtmosphereModel.transmittance(a, altitude: cloudAltitude, direction: state.moonDirection)
        let useMoon = max(moonAtClouds.x, moonAtClouds.y, moonAtClouds.z) > max(sunAtClouds.x, sunAtClouds.y, sunAtClouds.z)
        cloudLightDirection = useMoon ? state.moonDirection : state.sunDirection
        let coverage = c.enabled ? min(max(c.coverage, 0), 1) : 0
        let hasClouds = coverage > 0.001 && c.top > c.bottom
        u.cloudLayer = Vec4(max(c.bottom, 0) * 0.001, max(c.top, c.bottom + 1) * 0.001, coverage, min(max(c.type, 0), 1))
        u.cloudParams = Vec4(max(c.density, 0), min(max(c.detail, 0), 1), max(c.silverLining, 0), max(c.weatherScale, 0.1))
        let windLength = (c.windDirection.x * c.windDirection.x + c.windDirection.y * c.windDirection.y).squareRoot()
        let direction = windLength > 1e-4 ? c.windDirection / windLength : Vec2(1, 0)
        // The drift wraps at a distance every noise tiles at (5 km, 0.9 km and the weather tile).
        let wrap = Double(max(c.weatherScale, 0.1)) * 45
        let drift = (elapsed * Double(c.windSpeed) * 0.001).truncatingRemainder(dividingBy: wrap)
        u.cloudWind = Vec4(Float(Double(direction.x) * drift), Float(Double(direction.y) * drift), Float(c.seed % 97) * 0.137,
                           min(max(c.shadowStrength, 0), 1))
        u.cloudColor = Vec4(c.color * tint.clouds, hasClouds ? 1 : 0)
        u.cloudLight = Vec4(cloudLightDirection, 0)
        u.cloudLightColor = Vec4((useMoon ? moonAtClouds : sunAtClouds) * tint.clouds * .pi, 0)
        u.cloudAmbient = Vec4(state.ambientSky * 1.5 * tint.clouds + a.nightSkyColor, 0)
        u.eye = Vec4(eye, 40)
        u.viewProj = projection * view
        u.previousViewProj = previousViewProj
        // The cloud shadow map, 12 km around the camera, moved in whole texels.
        let extent: Float = 12000
        let texel = extent / 256
        let center = Vec2((eye.x / texel).rounded() * texel, (eye.z / texel).rounded() * texel)
        cloudShadowPlacement = Vec4(center.x, center.y, extent, 0)
        u.cloudShadow = cloudShadowPlacement
        let cloudSize = (width: max((size.width + settings.cloudDivisor - 1) / settings.cloudDivisor, 1),
                         height: max((size.height + settings.cloudDivisor - 1) / settings.cloudDivisor, 1))
        u.screen = Vec4(Float(size.width), Float(size.height), Float(cloudSize.width), Float(cloudSize.height))
        u.cloudSteps = Vec4(Float(settings.cloudSteps), Float(settings.cloudLightSteps), settings.cloudDetail ? 1 : 0, frameIndex)
        cloudsActive = settings.clouds && hasClouds
        cloudShadowsActive = cloudsActive && settings.cloudShadows && device.supportsCompute && c.shadowStrength > 0
        aerialActive = settings.aerialPerspective && a.aerialPerspectiveScale > 0
        if !cloudsActive { historyValid = false }
        do {
            try makeTargets(cloudSize: cloudsActive ? cloudSize : nil)
        } catch {
            print("SceneRenderer: atmosphere targets unavailable: \(error)")
            failed = true
            return false
        }
        mainView = (view, projection)
        uniforms = u
        return true
    }

    /// The key image-based lighting compares to decide whether to prefilter again: the uniforms
    /// without what only the view changes.
    var environmentKey: AtmosphereUniforms? {
        guard var u = uniforms else { return nil }
        u.inverseViewProj = .identity
        u.viewProj = .identity
        u.previousViewProj = .identity
        u.eye = .zero
        u.screen = .zero
        u.cloudSteps = .zero
        u.cloudWind = Vec4(0, 0, 0, u.cloudWind.w)
        u.cloudShadow = .zero
        u.starRotation = .identity
        // The eye's altitude matters in steps of 100 m; directions in steps of about a quarter
        // degree and light in 2% steps, so a clock running at a normal pace re-lights the scene
        // every second or so instead of every frame.
        u.planet.z = (u.planet.z * 10).rounded() / 10
        func direction(_ v: Vec4) -> Vec4 { Vec4((v.x * 256).rounded() / 256, (v.y * 256).rounded() / 256, (v.z * 256).rounded() / 256, v.w) }
        func light(_ v: Vec4) -> Vec4 {
            func q(_ x: Float) -> Float { x <= 1e-6 ? 0 : exp2f((log2f(x) * 35).rounded() / 35) }
            return Vec4(q(v.x), q(v.y), q(v.z), v.w)
        }
        u.sunDirection = direction(u.sunDirection)
        u.moonDirection = direction(u.moonDirection)
        u.cloudLight = direction(u.cloudLight)
        u.sunIlluminance = light(u.sunIlluminance)
        u.moonIlluminance = light(u.moonIlluminance)
        u.cloudLightColor = light(u.cloudLightColor)
        u.cloudAmbient = light(u.cloudAmbient)
        u.nightSky = light(u.nightSky)
        u.nightSky.w = (u.nightSky.w * 50).rounded() / 50
        u.skyTint = light(u.skyTint)
        u.cloudColor = light(u.cloudColor)
        return u
    }

    private func makePipelines() throws {
        guard pipelines == nil else { return }
        func pipeline(_ fragment: String, format: TextureFormat = .rgba16Float) throws -> RenderPipeline {
            var descriptor = PipelineDescriptor(
                shader: try ShaderSource.load(vertex: "post", fragment: fragment, bundle: .engineResources), vertexLayout: .none)
            descriptor.target = .color(format)
            descriptor.cullMode = .none
            descriptor.depthTest = false
            descriptor.depthWrite = false
            return try device.makePipeline(descriptor)
        }
        pipelines = Pipelines(
            transmittance: try pipeline("sky_transmittance"), multiScatter: try pipeline("sky_multiscatter"),
            skyView: try pipeline("sky_view"), aerial: try pipeline("sky_aerial"), noise: try pipeline("cloud_noise"),
            clouds: try pipeline("clouds"), resolve: try pipeline("clouds_resolve"), shadow: try pipeline("cloud_shadow"),
            environment: try pipeline("env_base_atmosphere"), apply: try pipeline("atmosphere_apply"))
    }

    private func makeTargets(cloudSize: (width: Int, height: Int)?) throws {
        func target(_ w: Int, _ h: Int, _ format: TextureFormat = .rgba16Float) throws -> GPURenderTarget {
            try device.makeRenderTarget(.color(width: w, height: h, format: format))
        }
        if transmittance == nil {
            transmittance = try target(256, 64)
            multiScatter = try target(32, 32)
            skyView = try target(256, 128)
            aerial = try target(1024, 32)
        }
        guard let cloudSize else { return }
        if shapeNoise == nil {
            shapeNoise = try target(528, 528)
            detailNoise = try target(272, 136)
            weather = try target(256, 256)
            cloudShadowMap = try target(256, 256)
        }
        if cloudRaw.map({ $0.width != cloudSize.width || $0.height != cloudSize.height }) ?? true {
            cloudRaw = try target(cloudSize.width, cloudSize.height)
            cloudHistory = [try target(cloudSize.width, cloudSize.height), try target(cloudSize.width, cloudSize.height)]
            historyValid = false
        }
    }

    /// One fullscreen triangle into `target`.
    private func fullscreen(_ target: GPURenderTarget, _ pipeline: RenderPipeline, label: String, _ setup: (RenderPass) -> Void) {
        let pass = device.beginPass(target: target, clearColor: .zero, clearDepth: 1, label: label)
        pass.setPipeline(pipeline)
        setup(pass)
        pass.draw(vertexCount: 3)
        device.endPass()
    }

    /// Records the frame's passes (outside any pass, before the environment and the scene).
    func render() {
        guard var u = uniforms, let pipelines, let transmittance, let multiScatter, let skyView, let aerial else { return }
        frameIndex += 1
        // 1. The air's LUTs, when it changed.
        var air = u
        air.inverseViewProj = .identity
        air.planet.z = 0
        let key = AtmosphereUniforms(planet: air.planet, rayleigh: air.rayleigh, mie: air.mie,
                                     mieExtra: Vec4(air.mieExtra.x, air.mieExtra.y, 0, 0), ozone: air.ozone,
                                     groundAlbedo: Vec4(air.groundAlbedo.x, air.groundAlbedo.y, air.groundAlbedo.z, 0))
        if key != lutKey {
            fullscreen(transmittance, pipelines.transmittance, label: "sky luts") { $0.setUniformData(u, index: 2, stage: .fragment) }
            fullscreen(multiScatter, pipelines.multiScatter, label: "sky luts") { pass in
                pass.setUniformData(u, index: 2, stage: .fragment)
                pass.setTexture(transmittance.texture, index: 1)
                pass.setSampler(clampSampler, index: 1)
            }
            lutKey = key
        }
        // 3. Sky view.
        fullscreen(skyView, pipelines.skyView, label: "sky view") { pass in
            pass.setUniformData(u, index: 2, stage: .fragment)
            pass.setTexture(transmittance.texture, index: 1)
            pass.setTexture(multiScatter.texture, index: 2)
            pass.setSampler(clampSampler, index: 1)
        }
        // 4. Aerial perspective.
        if aerialActive {
            fullscreen(aerial, pipelines.aerial, label: "aerial perspective") { pass in
                pass.setUniformData(u, index: 2, stage: .fragment)
                pass.setTexture(transmittance.texture, index: 1)
                pass.setTexture(multiScatter.texture, index: 2)
                pass.setSampler(clampSampler, index: 1)
            }
        }
        guard cloudsActive, let shapeNoise, let detailNoise, let weather, let cloudRaw, cloudHistory.count == 2 else { return }
        // 2. Noises, once (the weather map again when the seed changes).
        if weatherSeed == nil {
            for (target, mode) in [(shapeNoise, 0), (detailNoise, 1)] {
                fullscreen(target, pipelines.noise, label: "cloud noise") { pass in
                    pass.setPushConstants(Vec4(Float(mode), 0, 0, 0))
                }
            }
        }
        let seed = state?.profile.clouds.seed ?? 1
        if weatherSeed != seed {
            fullscreen(weather, pipelines.noise, label: "cloud noise") { pass in
                pass.setPushConstants(Vec4(2, Float(seed % 1000), 0, 0))
            }
            weatherSeed = seed
        }
        // 5. The march and the temporal resolve.
        u.cloudSteps.w = frameIndex
        fullscreen(cloudRaw, pipelines.clouds, label: "clouds") { pass in
            pass.setUniformData(u, index: 2, stage: .fragment)
            pass.setTexture(shapeNoise.texture, index: 1)
            pass.setTexture(detailNoise.texture, index: 2)
            pass.setTexture(weather.texture, index: 3)
            pass.setTexture(skyView.texture, index: 4)
            pass.setSampler(wrapSampler, index: 1)
        }
        let previous = cloudHistory[historyIndex]
        historyIndex = 1 - historyIndex
        let next = cloudHistory[historyIndex]
        let valid = historyValid
        fullscreen(next, pipelines.resolve, label: "clouds resolve") { pass in
            pass.setUniformData(u, index: 2, stage: .fragment)
            pass.setTexture(cloudRaw.texture, index: 1)
            pass.setTexture(previous.texture, index: 2)
            pass.setSampler(pointSampler, index: 1)
            pass.setSampler(clampSampler, index: 2)
            pass.setPushConstants(Vec4(valid ? 1 : 0, 0.1, 0, 0))
        }
        historyValid = true
        // 6. Cloud shadows.
        if cloudShadowsActive, let cloudShadowMap {
            fullscreen(cloudShadowMap, pipelines.shadow, label: "cloud shadows") { pass in
                pass.setUniformData(u, index: 2, stage: .fragment)
                pass.setTexture(shapeNoise.texture, index: 1)
                pass.setTexture(detailNoise.texture, index: 2)
                pass.setTexture(weather.texture, index: 3)
                pass.setSampler(wrapSampler, index: 1)
            }
        }
    }

    /// Records the environment's base image (512 x 256) into the current pass target setup by
    /// `EnvironmentLighting` (binds uniform 2, texture 1 and sampler 1).
    func bindEnvironmentBase(in pass: RenderPass) -> Bool {
        guard let uniforms, let pipelines, let skyView else { return false }
        pass.setPipeline(pipelines.environment)
        pass.setUniformData(uniforms, index: 2, stage: .fragment)
        pass.setTexture(skyView.texture, index: 1)
        pass.setSampler(wrapSampler, index: 1)
        return true
    }

    /// Draws the sky for a view (the main one gets the clouds): like `EnvironmentLighting.drawSky`.
    func drawSky(in pass: RenderPass, view: Mat4, projection: Mat4, reversedZ: Bool, encoded: Bool, intensity: Float) {
        guard var u = uniforms, let pipeline = skyPipeline(reversedZ: reversedZ), let skyView, let transmittance else { return }
        var rotation = view
        rotation.c3 = Vec4(0, 0, 0, 1)
        u.inverseViewProj = (projection * rotation).inverse
        u.params.y = intensity
        let isMain = !encoded && mainView.map { $0.view == view } == true
        let clouds = isMain && cloudsActive && !cloudHistory.isEmpty
        u.extra = Vec4(reversedZ ? 0 : 1, encoded ? 1 : 0, projection.c2.w == 0 ? 1 : 0, clouds ? 1 : 0)
        if !isMain {
            u.viewProj = projection * view
            u.previousViewProj = u.viewProj
        }
        pass.setPipeline(pipeline)
        pass.setUniformData(u, index: 2)
        pass.setTexture(skyView.texture, index: 1)
        pass.setTexture(transmittance.texture, index: 2)
        pass.setTexture(clouds ? cloudHistory[historyIndex].texture : placeholder, index: 3)
        pass.setSampler(wrapSampler, index: 1)
        pass.setSampler(clampSampler, index: 2)
        pass.draw(vertexCount: 3)
    }

    private func skyPipeline(reversedZ: Bool) -> RenderPipeline? {
        if let pipeline = skyPipelines[reversedZ] { return pipeline }
        do {
            var descriptor = PipelineDescriptor(shader: try ShaderSource.load(named: "sky_atmosphere", bundle: .engineResources),
                                                vertexLayout: .none)
            descriptor.cullMode = .none
            descriptor.depthWrite = false
            descriptor.depthCompare = reversedZ ? .greaterEqual : .lessEqual
            descriptor.writesMotionVectors = true
            let pipeline = try device.makePipeline(descriptor)
            skyPipelines[reversedZ] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: atmosphere sky pipeline creation failed: \(error)")
            failed = true
            uniforms = nil
            return nil
        }
    }

    /// Must match the push constants of atmosphere_apply.frag.
    struct ApplyConstants {
        var inverseViewProj: Mat4
        var eye: Vec4
        var params: Vec4
    }

    private var applyTarget: GPURenderTarget?

    /// Aerial perspective over the HDR `scene` with the prepass `depth` (same size), seen with
    /// `viewProj` (as rendered, jittered) from `eye`. Nil leaves the scene as is.
    func applyAerialPerspective(scene: GPUTexture, depth: GPUTexture, viewProj: Mat4, eye: Vec3, reversedZ: Bool) -> GPUTexture? {
        guard aerialActive, let u = uniforms, let pipelines, let aerial, depth.width == scene.width, depth.height == scene.height else { return nil }
        do {
            if applyTarget.map({ $0.texture.width != scene.width || $0.texture.height != scene.height }) ?? true {
                applyTarget = try device.makeRenderTarget(.color(width: scene.width, height: scene.height, format: .rgba16Float))
            }
        } catch {
            print("SceneRenderer: aerial perspective unavailable: \(error)")
            aerialActive = false
            return nil
        }
        guard let applyTarget else { return nil }
        fullscreen(applyTarget, pipelines.apply, label: "aerial apply") { pass in
            pass.setTexture(scene, index: 1)
            pass.setTexture(depth, index: 2)
            pass.setTexture(aerial.texture, index: 3)
            pass.setSampler(pointSampler, index: 1)
            pass.setSampler(clampSampler, index: 2)
            pass.setPushConstants(ApplyConstants(
                inverseViewProj: viewProj.inverse, eye: Vec4(eye, reversedZ ? 1 : 0),
                params: Vec4(u.mieExtra.z, u.mieExtra.w, 1 / Float(scene.width), 1 / Float(scene.height))))
        }
        return applyTarget.texture
    }
}
