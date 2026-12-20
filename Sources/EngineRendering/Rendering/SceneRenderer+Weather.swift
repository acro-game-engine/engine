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

/// `SceneRenderer`'s weather (ACRO_NEEDS item 25; the model is EngineScene's `world.weather`).
///
/// A frame whose world has `WeatherVolume`s takes the conditions at the camera and:
/// - adds the weather's fog, wind (foliage sway, cloud drift, particles), ambient and sun dimming
///   and the lightning's flashes to the environment, and its clouds (coverage, type, density,
///   darker storm bases) to an atmosphere sky's profile;
/// - renders the precipitation occlusion map: the opaque scene's depth from straight above the
///   camera (an orthographic depth pass, 80 m across), copied into a storage buffer for the lit
///   shaders (weather_occlusion.comp), with indoor `WeatherVolume`s added to the copy as roofs, so
///   floors inside them stay dry without a roof mesh;
/// - draws the lit meshes, skin, fur and terrains with the weather variants (mesh*_weather.frag,
///   mesh_skin_weather.frag, mesh_fur_weather.frag, mesh_terrain_weather.frag: wet, puddled and
///   snowed surfaces where the map says the sky is open; puddles mirror the scene through the
///   screen-space reflections when they're on) while surfaces are wet or snowy;
/// - draws camera-following precipitation, rain splashes and lightning bolts after the particles
///   (weather_precip.vert/.frag; culled by the occlusion map);
/// - chains a screen-space pass into the post-processing (weather_screen.frag): blowing dust, sand
///   or ash, fog on the sky, rain shafts, lightning in the sky and raindrops on the lens
///   (`PostProcessSettings.rainOnLens`, while the camera is under the open sky: the map's texel
///   above the camera is read back each time the map is redrawn).
/// Without `WeatherVolume`s nothing here runs and every scene renders as before.
final class WeatherRenderState {
    /// This frame's conditions at the camera (nil: no weather).
    var conditions: WeatherConditions?
    var wetness: Float = 0
    var puddles: Float = 0
    var snow: Float = 0
    var flash: Float = 0
    var sunlight: Float = 1
    var ambient: Float = 1
    var time: Float = 0
    var bolt: [Vec4] = []
    var boltLight: Float = 0
    /// The occlusion map: its world → (u, v, depth) matrix, clip matrix and size; whether it was rendered.
    var mapMatrix = Mat4.identity
    var mapClip = Mat4.identity
    var mapSize = 0
    var heightScale: Float = 1
    var heightOffset: Float = 0
    var mapReady = false
    var mapPlanned = false
    /// The last rendered map's projection and how many frames ago; while the camera stays on the
    /// same texel grid, the map is redrawn only every `mapInterval` frames (moving objects lag that much).
    var renderedClip: Mat4?
    var framesSinceMap = 0
    var reuseMap = false
    static let mapInterval = 4
    var occlusionTexture: GPUTexture?
    var occlusionBuffer: GPUBuffer?
    var emptyBuffer: GPUBuffer?
    var casters = ShadowCasterBatches()
    var copyPipeline: ComputePipeline?
    var precipPipelines: [Bool: RenderPipeline] = [:]
    var screenPipeline: RenderPipeline?
    var screenTarget: GPURenderTarget?
    var screenUniforms: WeatherScreenUniforms?
    var screenDepth: GPUTexture?
    var screenSize: (width: Int, height: Int) = (0, 0)
    var screenSetup: (viewProjection: Mat4, eye: Vec3, reversedZ: Bool)?
    var sampler: GPUSampler?
    var placeholder: GPUTexture?
    var fragmentShaders: [String: ShaderSource] = [:]
    var failed: Set<String> = []
    var lightColor = Vec3(1, 1, 1)
    var surfacesActive: Bool { wetness + puddles + snow > 0.001 }
    /// Indoor volumes added to the occlusion map this frame (world → unit shape, sphere or box).
    var indoor: [(toUnit: Mat4, sphere: Bool)] = []
    /// Raindrops on the lens: how wet it is (0-1), whether the camera was under the open sky at the
    /// last readback (nil before the first), the weather clock of the last update and whether the
    /// frame draws them.
    var lens: Float = 0
    var lensExposure: Float?
    var lensClock: Double?
    var lensSettled = false
    var lensActive = false
    /// The camera's position when the map was planned (its texel is read back for the lens).
    var mapEye = Vec3.zero

    /// The most indoor volumes the occlusion map holds (`Indoor` in weather_occlusion.comp).
    static let maxIndoorVolumes = 16

    /// Meters the occlusion map covers.
    static let mapExtent: Float = 80

    /// Particles per kind at full intensity on high quality.
    static func count(_ kind: PrecipitationKind) -> Float {
        switch kind {
        case .rain: 16000
        case .snow: 9000
        case .sand: 14000
        case .ash: 6000
        case .none: 0
        }
    }
}

/// Must match `Precip` in weather_precip.glsl (std140).
struct WeatherPrecipUniforms: BitwiseCopyable {
    var viewProj: Mat4
    var occlusion: Mat4
    var eye: Vec4
    var box: Vec4
    var velocity: Vec4
    var shape: Vec4
    var light: Vec4
    var map: Vec4
    var extra: Vec4
    var tint: Vec4
    var bolt: (Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4,
               Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4) =
        (.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero,
         .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero)
}

/// Must match `Screen` in weather_screen.frag (std140).
struct WeatherScreenUniforms: BitwiseCopyable {
    var inverseViewProj: Mat4
    var eye: Vec4
    var params: Vec4
    var dustColor: Vec4
    var fog: Vec4
    var flash: Vec4
    var shafts: Vec4
    var size: Vec4
    var lens: Vec4
}

/// Must match `Indoor` in weather_occlusion.comp (std140).
struct WeatherIndoorUniforms: BitwiseCopyable {
    var mapToWorld = Mat4.identity
    var depthRow = Vec4.zero
    var info = Vec4.zero
    var toUnit: (Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4, Mat4) =
        (.identity, .identity, .identity, .identity, .identity, .identity, .identity, .identity,
         .identity, .identity, .identity, .identity, .identity, .identity, .identity, .identity)
    var shape: (Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4, Vec4) =
        (.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero)
}

private struct WeatherDepthUniforms: BitwiseCopyable {
    var viewProj: Mat4
    var lightViewProj: Mat4
}

extension SceneRenderer {
    // MARK: - Conditions

    /// Finds the frame's weather at `eye` and applies what goes before the sky resolves: the fog's
    /// density and the wind. Clears the state when the world has no weather.
    func resolveWeather(world: World, eye: Vec3, environment: inout SceneEnvironment) {
        let state = weatherState
        state.conditions = nil
        state.wetness = 0
        state.puddles = 0
        state.snow = 0
        state.flash = 0
        state.sunlight = 1
        state.ambient = 1
        state.bolt = []
        state.indoor = []
        guard world.existingStore(WeatherVolume.self) != nil else {
            state.lens = 0
            state.lensSettled = false
            return
        }
        let node = world.weather
        if !node.readsFiles, let assets { world.useWeatherAssets { [weak assets] in assets } }
        let now = node.now
        let c = node.conditions(at: eye, time: now)
        guard c.presence > 0 else { return }
        state.conditions = c
        state.time = Float(world.time.elapsed.truncatingRemainder(dividingBy: 3600))
        let w = c.presence
        // Indoor volumes near the camera go into the occlusion map (which then keeps their floors
        // dry); the others (global ones, more than the map holds, or no map on this device) mask
        // the surfaces by how far the camera is inside them, as the sounds and the dust are.
        let mapsIndoor = device.supportsStorageBuffers && !state.failed.contains("map")
        let reach = WeatherRenderState.mapExtent * 0.5 * 1.05
        var unmapped: Float = 0
        for item in node.volumes() where item.volume.indoor {
            let v = item.volume
            if mapsIndoor, !v.isGlobal, state.indoor.count < WeatherRenderState.maxIndoorVolumes {
                let half = v.shape == .sphere ? Vec3(repeating: max(v.radius, 1e-4)) : Vec3(max(v.size.x, 1e-4), max(v.size.y, 1e-4), max(v.size.z, 1e-4)) * 0.5
                let toUnit = Mat4(translation: .zero, rotation: .identity, scale: Vec3(1 / half.x, 1 / half.y, 1 / half.z)) * item.matrix.inverse
                // The volume's footprint (its corners' bounds) against the map's square.
                var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
                for k in 0..<8 {
                    let corner = Vec3(k & 1 == 0 ? -half.x : half.x, k & 2 == 0 ? -half.y : half.y, k & 4 == 0 ? -half.z : half.z)
                    let p = item.matrix * Vec4(corner, 1)
                    lo = Vec3(min(lo.x, p.x), min(lo.y, p.y), min(lo.z, p.z))
                    hi = Vec3(max(hi.x, p.x), max(hi.y, p.y), max(hi.z, p.z))
                }
                if hi.x >= eye.x - reach, lo.x <= eye.x + reach, hi.z >= eye.z - reach, lo.z <= eye.z + reach {
                    state.indoor.append((toUnit, v.shape == .sphere))
                }
                continue
            }
            unmapped = max(unmapped, v.influence(at: eye, volumeWorld: item.matrix))
        }
        let surfacesOutdoors = 1 - unmapped
        // Surfaces lag the weather when the "weather" system runs (here, or in the process this
        // world mirrors); else they show its targets.
        if node.isMirrored || world.systemNames(in: .update).contains("weather") {
            state.wetness = node.surfaceWetness * surfacesOutdoors
            state.snow = node.surfaceSnow * surfacesOutdoors
        } else {
            state.wetness = c.wetness * w * surfacesOutdoors
            state.snow = c.snowCover * w * surfacesOutdoors
        }
        // Inside an unmapped indoor volume the floor is dry, but the map still shelters what is
        // under roofs; outside it, the whole map applies.
        state.puddles = min(c.puddles * w, state.wetness)
        updateLens(conditions: c, clock: world.time.elapsed)
        state.sunlight = 1 + (c.sunlight - 1) * w
        state.ambient = 1 + (c.ambient - 1) * w
        environment.fogDensity += c.fogDensity * w
        var wind = environment.wind
        wind.direction = Vec3(c.windDirection.x, 0, c.windDirection.y)
        wind.strength += (c.windStrength - wind.strength) * w
        wind.gustiness += (c.gustiness - wind.gustiness) * w
        environment.wind = wind
        // Lightning: every machine sees the same flashes (the schedule's seed and the weather clock).
        var strongest: (LightningFlash, Float)?
        for flash in node.flashes(conditions: c, around: now) {
            let i = flash.intensity(at: Float(now - flash.time)) * c.lightningBrightness * c.outdoors
            if i > (strongest?.1 ?? 0) { strongest = (flash, i) }
        }
        if let (flash, i) = strongest {
            state.flash = i
            if flash.bolt { state.bolt = Self.boltPoints(flash, eye: eye) }
            state.boltLight = i
        }
    }

    /// Raindrops on the lens: wetter while the camera is under the open sky in rain (about 1.5 s to
    /// settle), drying off under cover or when the rain stops (about 5 s).
    func updateLens(conditions c: WeatherConditions, clock: Double) {
        let state = weatherState
        defer { state.lensClock = clock }
        guard let open = state.lensExposure else {
            state.lens = 0
            return
        }
        let target = min(max(c.rain * c.outdoors * open, 0), 1)
        guard state.lensSettled, let last = state.lensClock else {
            // Settled at once when the camera's exposure is first known (screenshots).
            state.lens = target
            state.lensSettled = true
            return
        }
        let dt = Float(min(max(clock - last, 0), 0.25))
        let tau: Float = target > state.lens ? 1.5 : 5
        state.lens += (target - state.lens) * (1 - expf(-dt / tau))
    }

    /// A jagged polyline from the cloud base to the ground (24 points at most): xyz and half width.
    static func boltPoints(_ flash: LightningFlash, eye: Vec3) -> [Vec4] {
        var rng = WeatherHash.Generator(seed: flash.seed)
        let distance = min(flash.distance, 3000)
        let base = Vec3(eye.x + flash.direction.x * distance, eye.y - 2, eye.z + flash.direction.y * distance)
        let top = base.y + 450 + Float(rng.unit()) * 300
        let width = max(distance * 0.0018, 0.6)
        var points: [Vec4] = []
        var p = Vec3(base.x + Float(rng.unit() - 0.5) * 200, top, base.z + Float(rng.unit() - 0.5) * 200)
        let count = 20
        for i in 0..<count {
            let f = Float(i) / Float(count - 1)
            points.append(Vec4(p, width * (1.15 - f * 0.5)))
            let toward = Vec3(base.x - p.x, 0, base.z - p.z) / Float(max(count - 1 - i, 1))
            p = Vec3(p.x + toward.x + Float(rng.unit() - 0.5) * 40, top + (base.y - top) * Float(i + 1) / Float(count - 1),
                     p.z + toward.z + Float(rng.unit() - 0.5) * 40)
        }
        return points
    }

    /// The weather's clouds over an atmosphere sky's profile.
    func applyWeather(to profile: inout SkyProfile) {
        guard let c = weatherState.conditions else { return }
        let w = c.presence
        var clouds = profile.clouds
        let coverage = clouds.enabled ? clouds.coverage : 0
        clouds.enabled = true
        clouds.coverage = coverage + (c.cloudCoverage - coverage) * w
        clouds.type += (c.cloudType - clouds.type) * w
        clouds.density *= 1 + (c.cloudDensity - 1) * w
        clouds.color = clouds.color * (1 - 0.75 * c.cloudDarkness * w) * (1 + weatherState.flash * 2)
        clouds.windDirection = c.windDirection
        clouds.windSpeed += (6 + c.windStrength * 10 - clouds.windSpeed) * w
        profile.clouds = clouds
    }

    /// What goes after the sky resolved: the fog's color, ambient and the flash's light.
    func applyWeatherLight(to environment: inout SceneEnvironment) {
        let state = weatherState
        guard let c = state.conditions else { return }
        let w = c.presence
        // The fog takes the weather's hue at the sky's brightness.
        func luminance(_ v: Vec3) -> Float { v.x * 0.2126 + v.y * 0.7152 + v.z * 0.0722 }
        let brightness = luminance(environment.fogColor)
        let hue = c.fogColor / max(luminance(c.fogColor), 1e-4)
        let tinted = brightness > 1e-4 ? hue * brightness : c.fogColor
        environment.fogColor += (tinted - environment.fogColor) * min(w * min(c.fogDensity * 150, 1), 1)
        // Under a thick deck the air is as dim as the ambient light.
        environment.fogColor *= state.ambient
        // A flash multiplies the light already there (a bluish white), so it reads at any time of day without washing out.
        let flash = Vec3(0.85, 0.9, 1) * state.flash
        environment.skyColor = environment.skyColor * state.ambient * (Vec3(1, 1, 1) + flash * 2)
        environment.groundColor = environment.groundColor * state.ambient * (Vec3(1, 1, 1) + flash)
        environment.fogColor = environment.fogColor * (Vec3(1, 1, 1) + flash * 0.6)
        // The particles' light: the horizon's (the fog color is the sky's radiance near the
        // horizon, which is what lights a drop or flake from the side), the sun added when drawn.
        state.lightColor = environment.fogColor
    }

    // MARK: - Uniforms

    /// The weather fields of the frame's uniforms and the image-based lighting's scale.
    func applyWeather(to uniforms: inout FrameUniforms) {
        let state = weatherState
        guard let c = state.conditions else { return }
        uniforms.environment.y *= state.ambient * (1 + state.flash * 2)
        uniforms.weatherMap = state.mapPlanned ? state.mapMatrix : .identity
        uniforms.weather = Vec4(state.wetness, state.puddles, state.snow, state.time)
        uniforms.weatherInfo = Vec4(state.mapPlanned && device.supportsStorageBuffers ? Float(state.mapSize) : 0, c.rain * c.outdoors,
                                    c.ash > c.snow ? 0.2 : 0,
                                    0.25 * abs(state.heightScale))
    }

    // MARK: - Occlusion map

    /// Plans the occlusion map around `eye` (snapped to its texels) and batches what it draws.
    func prepareWeatherOcclusion(eye: Vec3) {
        let state = weatherState
        let wasReady = state.mapReady
        state.mapPlanned = false
        state.mapReady = false
        state.reuseMap = false
        guard let c = state.conditions, c.precipitation + state.wetness + state.snow > 0, !state.failed.contains("map") else { return }
        let size = switch quality {
        case .low: 128
        case .medium: 256
        default: 512
        }
        let extent = WeatherRenderState.mapExtent * 0.5
        state.mapEye = eye
        let clip = SceneRenderer.lightViewProjection(toLight: Vec3(0, 1, 0), center: eye, extent: extent, distance: 400, mapSize: size, snap: true)
        state.mapClip = clip
        state.mapMatrix = ShadowAtlasLayout.clipToTexture * clip
        state.framesSinceMap += 1
        if wasReady, state.mapSize == size, state.renderedClip == clip, state.framesSinceMap < WeatherRenderState.mapInterval {
            state.reuseMap = true
            state.mapPlanned = true
            return
        }
        state.mapSize = size
        // Depth is linear in height (an orthographic view straight down): depth = scale × y + offset.
        let d0 = clip * Vec4(eye.x, 0, eye.z, 1), d1 = clip * Vec4(eye.x, 1, eye.z, 1)
        state.heightScale = d1.z - d0.z
        state.heightOffset = d0.z
        // Every opaque item in the square (shadow casters or not: the ground must hold splashes),
        // except characters (skinned meshes, skin and fur), which would shelter themselves.
        let half = extent * 1.05
        let region = Bounds(center: Vec3(eye.x, eye.y, eye.z), halfExtent: Vec3(half, 100_000, half))
        let items = prep.items.compactMap { item -> RenderItem? in
            let d = item.bounds.center - region.center, r = item.bounds.halfExtent + region.halfExtent
            guard !item.transparent, item.skin < 0, abs(d.x) <= r.x, abs(d.z) <= r.z else { return nil }
            if item.material >= 0, item.material < materials.count {
                let material = materials[item.material].material
                if material.usesSkinShading || material.fur != nil { return nil }
            }
            var copy = item
            copy.castsShadows = true
            return copy
        }
        state.casters.build(items: items, tiles: [ShadowTileCulling(frustum: Frustum(viewProjection: clip))])
        state.mapPlanned = true
    }

    /// Renders the occlusion map and copies it for the lit shaders (from `renderShadows`).
    func renderWeatherOcclusion(frame: Frame) {
        let state = weatherState
        guard state.mapPlanned else { return }
        if state.reuseMap {
            state.mapReady = true
            return
        }
        state.renderedClip = state.mapClip
        state.framesSinceMap = 0
        do {
            if state.occlusionTexture?.width != state.mapSize {
                state.occlusionTexture = try device.makeTexture(TextureDescriptor(width: state.mapSize, height: state.mapSize, format: .depth32Float))
            }
            if state.sampler == nil { state.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest)) }
            if device.supportsStorageBuffers {
                if state.copyPipeline == nil {
                    state.copyPipeline = try device.makeComputePipeline(shader: ShaderSource.load(compute: "weather_occlusion", bundle: .engineResources))
                }
                let length = state.mapSize * state.mapSize * 4
                if state.occlusionBuffer?.length != length { state.occlusionBuffer = try device.makeBuffer(length: length, usage: .storage) }
            }
        } catch {
            print("SceneRenderer: weather occlusion map unavailable: \(error)")
            state.failed.insert("map")
            state.mapPlanned = false
            return
        }
        guard let texture = state.occlusionTexture else { return }
        let instances = state.casters.instances.isEmpty ? nil : frame.upload(state.casters.instances)
        frame.depthPass(into: texture) { pass in
            guard let instances else { return }
            pass.setPipeline(shadowPipeline)
            pass.setUniforms(WeatherDepthUniforms(viewProj: state.mapClip, lightViewProj: state.mapClip))
            drawShadows(pass, state.casters.batches[...], instances: instances, eye: shadowEye)
        }
        if let pipeline = state.copyPipeline, let buffer = state.occlusionBuffer, let sampler = state.sampler {
            let n = state.mapSize
            let indoor = weatherIndoorUniforms()
            frame.computePass(label: "weather occlusion") { pass in
                pass.setPipeline(pipeline)
                pass.setTexture(texture, index: 1)
                pass.setSampler(sampler, index: 1)
                pass.setStorageBuffer(buffer, index: 0)
                pass.setUniformData(indoor, index: 2)
                pass.setPushConstants(SIMD4<Int32>(Int32(n), 0, 0, 0))
                pass.dispatch(threads: ComputeSize(n, n), of: pipeline)
            }
            readLensExposure(buffer: buffer, frame: frame)
        }
        state.mapReady = true
    }

    /// The indoor volumes for weather_occlusion.comp.
    func weatherIndoorUniforms() -> WeatherIndoorUniforms {
        let state = weatherState
        var u = WeatherIndoorUniforms()
        u.mapToWorld = state.mapMatrix.inverse
        u.depthRow = Vec4(state.mapMatrix.c0.z, state.mapMatrix.c1.z, state.mapMatrix.c2.z, state.mapMatrix.c3.z)
        let count = min(state.indoor.count, WeatherRenderState.maxIndoorVolumes)
        u.info = Vec4(Float(count), 0, 0, 0)
        withUnsafeMutableBytes(of: &u.toUnit) { raw in
            let m = raw.bindMemory(to: Mat4.self)
            for i in 0..<count { m[i] = state.indoor[i].toUnit }
        }
        withUnsafeMutableBytes(of: &u.shape) { raw in
            let v = raw.bindMemory(to: Vec4.self)
            for i in 0..<count { v[i] = Vec4(state.indoor[i].sphere ? 1 : 0, 0, 0, 0) }
        }
        return u
    }

    /// Reads back the map's texel above the camera (no stall: it arrives a frame or two later) to
    /// tell whether the lens is under the open sky. Only while the frame draws lens drops.
    func readLensExposure(buffer: GPUBuffer, frame: Frame) {
        let state = weatherState
        guard state.lensActive else { return }
        let n = state.mapSize
        let m = state.mapMatrix * Vec4(state.mapEye, 1)
        let tx = Int((m.x * Float(n)).rounded(.down)), ty = Int((m.y * Float(n)).rounded(.down))
        guard tx >= 0, ty >= 0, tx < n, ty < n else { return }
        // Covered when something is more than 30 cm above the camera.
        let eyeDepth = m.z, bias = 0.3 * abs(state.heightScale)
        frame.readBack(buffer, offset: (ty * n + tx) * 4, length: 4) { [weak state] bytes in
            guard let state, bytes.count == 4 else { return }
            let top = Float(bitPattern: UInt32(bytes[0]) | UInt32(bytes[1]) << 8 | UInt32(bytes[2]) << 16 | UInt32(bytes[3]) << 24)
            state.lensExposure = eyeDepth <= top + bias ? 1 : 0
        }
    }

    /// Binds the occlusion buffer (storage buffer 3) for the weather variants.
    func bindWeather(in pass: RenderPass) {
        let state = weatherState
        guard state.conditions != nil, device.supportsStorageBuffers else { return }
        if state.occlusionBuffer == nil, state.emptyBuffer == nil { state.emptyBuffer = try? device.makeBuffer(length: 256, usage: .storage) }
        guard let buffer = (state.mapReady ? state.occlusionBuffer : nil) ?? state.emptyBuffer ?? state.occlusionBuffer else { return }
        pass.setStorageBuffer(buffer, offset: 0, index: 3, stage: .fragment)
    }

    /// The weather variant of the mesh fragment shader (mesh(_paint)(_mask)_weather.frag, or
    /// mesh_terrain_weather.frag for `terrain`), loaded on first use.
    func weatherFragmentShader(painted: Bool, alphaTested: Bool, terrain: Bool = false) -> ShaderSource? {
        let name = terrain ? "mesh_terrain_weather" : "mesh" + (painted ? "_paint" : "") + (alphaTested ? "_mask" : "") + "_weather"
        let state = weatherState
        if let shader = state.fragmentShaders[name] { return shader }
        guard !state.failed.contains(name) else { return nil }
        do {
            var shader = try ShaderSource.load(vertex: "mesh", fragment: name, bundle: .engineResources)
            if terrain, let gles = shader.glesFragment {
                // WebGL 2: the uniform-block variant, its array sized to the terrain's five values.
                shader.glesFragment = MaterialGraphCompiler.glesSettingValueCount(gles, 5)
            }
            state.fragmentShaders[name] = shader
            return shader
        } catch {
            print("SceneRenderer: weather shader \(name) unavailable: \(error)")
            state.failed.insert(name)
            return nil
        }
    }

    // MARK: - Precipitation

    /// Draws the precipitation, rain splashes and the lightning bolt (after the particles).
    func drawWeather(in pass: RenderPass, uniforms: FrameUniforms, reversedZ: Bool) {
        let state = weatherState
        guard let c = state.conditions, c.outdoors > 0 || !state.bolt.isEmpty else { return }
        guard let pipeline = precipPipeline(reversedZ: reversedZ) else { return }
        if state.placeholder == nil {
            state.placeholder = try? device.makeTexture(TextureDescriptor(width: 1, height: 1, format: .depth32Float))
        }
        if state.sampler == nil { state.sampler = try? device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest)) }
        guard let sampler = state.sampler, let depth = (state.mapReady ? state.occlusionTexture : nil) ?? state.placeholder else { return }
        let eye = Vec3(uniforms.cameraPos.x, uniforms.cameraPos.y, uniforms.cameraPos.z)
        let qualityScale: Float = switch quality {
        case .low: 0.25
        case .medium: 0.5
        case .high: 1
        default: 1.6
        }
        let wind = Vec3(c.windDirection.x, 0, c.windDirection.y)
        let sun = Vec3(uniforms.lightColor.x, uniforms.lightColor.y, uniforms.lightColor.z) * uniforms.lightDir.w * max(uniforms.lightDir.y, 0)
        let light = state.lightColor * 1.15 + sun * 0.12
        var base = WeatherPrecipUniforms(
            viewProj: uniforms.viewProj, occlusion: state.mapMatrix, eye: Vec4(eye, state.time), box: .zero, velocity: .zero,
            shape: .zero, light: Vec4(light, state.mapReady ? 1 : 0),
            map: Vec4(Float(state.mapSize), 0.15 * abs(state.heightScale), state.heightScale, state.heightOffset),
            extra: .zero, tint: .zero)
        pass.setPipeline(pipeline)
        pass.setTexture(depth, index: 1, stage: .vertex)
        pass.setSampler(sampler, index: 1, stage: .vertex)
        func draw(_ u: WeatherPrecipUniforms, instances: Int) {
            guard instances > 0 else { return }
            pass.setUniformData(u, index: 2, stage: .all)
            pass.draw(vertexCount: 6, instanceCount: instances)
        }
        let outdoors = c.outdoors
        for (kind, amount) in [(PrecipitationKind.rain, c.rain), (.snow, c.snow), (.sand, c.sand), (.ash, c.ash)] where amount * outdoors > 0.005 {
            var u = base
            let s = c.windStrength
            switch kind {
            case .rain:
                u.box = Vec4(30, 16, 30, 0)
                u.velocity = Vec4(wind * s * 4 + Vec3(0, -9, 0), 0.022)
                u.shape = Vec4(0.006, 0, 0, 0.32)
                u.tint = Vec4(0.78, 0.82, 0.88, 1)
                u.extra = Vec4(0.3, 0, 0, 0)
            case .snow:
                u.box = Vec4(24, 14, 24, 1)
                u.velocity = Vec4(wind * s * 2.5 + Vec3(0, -1.1, 0), 0)
                u.shape = Vec4(0, 0.022, 0.35, 0.9)
                u.tint = Vec4(1, 1, 1, 0.3)
                u.extra = Vec4(0.5, 0, 0, 0)
            case .sand:
                u.box = Vec4(30, 10, 30, 2)
                u.velocity = Vec4(wind * (6 + s * 7) + Vec3(0, -0.4, 0), 0.016)
                u.shape = Vec4(0.004, 0, 0, 0.22)
                u.tint = Vec4(c.dustColor * 0.95, 1.5)
                u.extra = Vec4(0.6, 0, 0, 0)
            case .ash:
                u.box = Vec4(24, 14, 24, 3)
                u.velocity = Vec4(wind * s * 1.5 + Vec3(0, -0.7, 0), 0)
                u.shape = Vec4(0, 0.03, 0.25, 0.85)
                u.tint = Vec4(0.22, 0.2, 0.19, 0.3)
                u.extra = Vec4(0.5, 0.03, 0, 0)
            case .none: continue
            }
            draw(u, instances: Int(WeatherRenderState.count(kind) * min(amount * outdoors, 1.5) * qualityScale))
            if kind == .rain, state.mapReady {
                var splash = base
                splash.box = Vec4(0, 0, 0, 4)
                splash.shape = Vec4(0, 0.09, 0, 0.35)
                splash.tint = Vec4(0.8, 0.85, 0.9, 0)
                splash.extra = Vec4(0, 0, 14, 0)
                draw(splash, instances: Int(1800 * min(amount * outdoors, 1) * qualityScale))
            }
        }
        if !state.bolt.isEmpty, state.boltLight > 0.02 {
            var u = base
            u.box = Vec4(0, 0, 0, 5)
            u.light = Vec4(Vec3(0.8, 0.85, 1) * 60 * state.boltLight, 0)
            u.extra = Vec4(0, 0, 0, Float(min(state.bolt.count, 24)))
            withUnsafeMutableBytes(of: &u.bolt) { raw in
                let points = raw.bindMemory(to: Vec4.self)
                for (i, p) in state.bolt.prefix(24).enumerated() { points[i] = p }
            }
            draw(u, instances: min(state.bolt.count, 24) - 1)
        }
        base.box = .zero
    }

    private func precipPipeline(reversedZ: Bool) -> RenderPipeline? {
        let state = weatherState
        if let pipeline = state.precipPipelines[reversedZ] { return pipeline }
        guard !state.failed.contains("precip") else { return nil }
        do {
            var descriptor = PipelineDescriptor(shader: try ShaderSource.load(named: "weather_precip", bundle: .engineResources), vertexLayout: .none)
            descriptor.cullMode = .none
            descriptor.depthWrite = false
            descriptor.depthCompare = reversedZ ? .greater : .less
            descriptor.blendMode = .premultipliedAlpha
            let pipeline = try device.makePipeline(descriptor)
            state.precipPipelines[reversedZ] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: weather precipitation unavailable: \(error)")
            state.failed.insert("precip")
            return nil
        }
    }

    // MARK: - Screen effects

    /// Chains the weather's screen pass into the post-processing (after volumetric fog and aerial perspective).
    func prepareWeatherScreen(engine: some SceneRenderHost, viewProjection: Mat4, eye: Vec3, reversedZ: Bool,
                              size: (width: Int, height: Int), environment: SceneEnvironment) {
        let state = weatherState
        state.screenUniforms = nil
        state.screenSetup = nil
        state.screenDepth = nil
        state.lensActive = false
        guard let c = state.conditions, size.width > 0, size.height > 0, let postProcessor = engine.postProcessor,
              !state.failed.contains("screen") else { return }
        let dust = c.dust * c.presence * c.outdoors
        let skyFog = 1 - expf(-c.fogDensity * c.presence * 250)
        let shafts = c.rainShafts * c.presence
        // Raindrops on the lens: the look's amount, not on low quality.
        let rainOnLens = quality == .low ? 0 : min(max(engine.postProcess?.rainOnLens ?? 0, 0), 1)
        state.lensActive = rainOnLens > 0
        if !state.lensActive {
            state.lensExposure = nil
            state.lensSettled = false
            state.lens = 0
        }
        let lens = state.lens * rainOnLens
        guard dust > 0.01 || skyFog > 0.01 || shafts > 0.01 || state.flash > 0.001 || lens > 0.005 else { return }
        func luminance(_ v: Vec3) -> Float { v.x * 0.2126 + v.y * 0.7152 + v.z * 0.0722 }
        let ambient = luminance(state.lightColor)
        let sun = uniforms.map { luminance(Vec3($0.lightColor.x, $0.lightColor.y, $0.lightColor.z) * $0.lightDir.w) * max($0.lightDir.y, 0) } ?? 0
        let dustLight = c.dustColor * (ambient * 1.1 + sun * 0.3)
        let ground = eye.y - 2
        state.screenUniforms = WeatherScreenUniforms(
            inverseViewProj: viewProjection.inverse, eye: Vec4(eye, reversedZ ? 1 : 0),
            params: Vec4(dust, state.time, c.windDirection.x, c.windDirection.y),
            dustColor: Vec4(dustLight, 4 + c.windStrength * 6),
            fog: Vec4(environment.fogColor, skyFog), flash: Vec4(Vec3(0.85, 0.9, 1) * state.flash * 1.2, 0),
            shafts: Vec4(shafts, ground + 1200, ground, 0),
            size: Vec4(1 / Float(size.width), 1 / Float(size.height), 4000, 0),
            lens: Vec4(lens, Float(size.width) / Float(size.height), state.time, 0))
        state.screenSetup = (viewProjection, eye, reversedZ)
        state.screenSize = size
        engine.postProcess = engine.postProcess ?? .passthrough
        let previous = postProcessor.sceneEffect
        postProcessor.sceneEffect = { [weak self] scene in
            let base = previous?(scene)
            return self?.runWeatherScreen(scene: base ?? scene) ?? base
        }
    }

    /// The camera's depth for the screen pass: a prepass another effect already made, else its own.
    func renderWeatherDepth(frame: Frame) {
        let state = weatherState
        guard let setup = state.screenSetup else { return }
        let size = state.screenSize
        for shared in [atmosphere.applyDepth, particleDepth?.texture, volumetric.depth, contactShadows.depth] {
            if let shared, shared.width == size.width, shared.height == size.height {
                state.screenDepth = shared
                return
            }
        }
        guard let texture = depthTexture(&particleDepthTexture, size: size) else {
            state.screenSetup = nil
            return
        }
        renderDepthPrepass(into: texture, list: list, instances: uploaded, viewProjection: setup.viewProjection, eye: setup.eye,
                           reversedZ: setup.reversedZ, frame: frame)
        state.screenDepth = texture
    }

    func runWeatherScreen(scene: GPUTexture) -> GPUTexture? {
        let state = weatherState
        guard let u = state.screenUniforms, let depth = state.screenDepth, depth.width == scene.width, depth.height == scene.height else { return nil }
        do {
            if state.screenPipeline == nil {
                var descriptor = PipelineDescriptor(
                    shader: try ShaderSource.load(vertex: "post", fragment: "weather_screen", bundle: .engineResources), vertexLayout: .none)
                descriptor.target = .color(.rgba16Float)
                descriptor.cullMode = .none
                descriptor.depthTest = false
                descriptor.depthWrite = false
                state.screenPipeline = try device.makePipeline(descriptor)
            }
            if state.screenTarget.map({ $0.texture.width != scene.width || $0.texture.height != scene.height }) ?? true {
                state.screenTarget = try device.makeRenderTarget(.color(width: scene.width, height: scene.height, format: .rgba16Float))
            }
            if state.sampler == nil { state.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest)) }
        } catch {
            print("SceneRenderer: weather screen effects unavailable: \(error)")
            state.failed.insert("screen")
            return nil
        }
        guard let pipeline = state.screenPipeline, let target = state.screenTarget, let sampler = state.sampler else { return nil }
        let pass = device.beginPass(target: target, clearColor: .zero, clearDepth: 1, label: "weather screen")
        pass.setPipeline(pipeline)
        pass.setTexture(scene, index: 1)
        pass.setTexture(depth, index: 2)
        pass.setSampler(sampler, index: 1)
        pass.setUniformData(u, index: 2, stage: .fragment)
        pass.draw(vertexCount: 3)
        device.endPass()
        return target.texture
    }

    /// `wind` with last frame's weather (foliage sways with the weather's wind).
    func weatherWind(_ wind: Wind) -> Wind {
        guard let c = weatherState.conditions else { return wind }
        var w = wind
        w.direction = Vec3(c.windDirection.x, 0, c.windDirection.y)
        w.strength += (c.windStrength - w.strength) * c.presence
        w.gustiness += (c.gustiness - w.gustiness) * c.presence
        return w
    }

    /// The weather state the renderer drew this frame (tests, tools).
    public var weatherConditions: WeatherConditions? { weatherState.conditions }
    /// Whether the occlusion map was rendered this frame.
    public var weatherOcclusionReady: Bool { weatherState.mapReady }
    /// How wet the camera's lens is (0-1, before `PostProcessSettings.rainOnLens`): 0 without rain on
    /// the lens, under cover or before the camera's exposure is known.
    public var weatherLensWetness: Float { weatherState.lens }
    /// Whether the camera was under the open sky at the last readback of the occlusion map (nil
    /// before the first, or while the frame draws no lens drops).
    public var weatherLensExposed: Bool? { weatherState.lensExposure.map { $0 > 0.5 } }
    /// How many indoor volumes the occlusion map holds this frame.
    public var weatherIndoorVolumesMapped: Int { weatherState.indoor.count }
}
