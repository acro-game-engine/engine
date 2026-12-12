import Foundation
import Testing
@testable import EngineAssets
@testable import EngineCore
@testable import EngineNet
@testable import EngineRendering
@testable import EngineScene
@testable import EngineGameplay
@testable import EngineGraphics
@testable import EngineBackends
@testable import Engine

// Weather (ACRO_NEEDS 25): the deterministic schedule (servers agree), transitions and zone
// blending, lightning, surfaces, gameplay modifiers, replication to clients and the occlusion
// test the lit shaders use.

@MainActor @Suite struct WeatherTests {
    // MARK: Schedule

    @Test func scheduleIsDeterministicAcrossServers() throws {
        let profile = WeatherPreset.greyhollow.profile
        // Two "servers": separate profile copies decoded from the file, asked in different orders.
        let copy = try WeatherProfile.decode(profile.fileData())
        let start = 1_800_000_000.0
        let times = (0..<400).map { start + Double($0) * 977.3 }
        let a = times.map { WeatherSchedule.state(profile, zone: "Greyhollow", at: $0) }
        let b = times.reversed().map { WeatherSchedule.state(copy, zone: "Greyhollow", at: $0) }.reversed()
        #expect(Array(a) == Array(b))
        // Every answer covers its time, and segments chain: one ends where the next starts.
        for (t, s) in zip(times, a) { #expect(s.start <= t && t < s.end) }
        let timeline = WeatherSchedule.timeline(profile, zone: "Greyhollow", from: start, to: start + 86400 * 3)
        for (x, y) in zip(timeline, timeline.dropFirst()) {
            #expect(abs(x.end - y.start) < 1e-6)
            #expect(y.previous == x.type)
            // Only the types `next` allows follow (the chain restarts at the weekly boundary).
            if y.start.truncatingRemainder(dividingBy: WeatherSchedule.period) != 0 {
                #expect(profile.type(named: x.type)!.next[y.type] != nil, "\(x.type) -> \(y.type)")
            }
        }
        // Durations stay in each type's range (but at the weekly restart).
        for s in timeline where s.end.truncatingRemainder(dividingBy: WeatherSchedule.period) != 0 {
            let range = profile.type(named: s.type)!.duration
            #expect(Float(s.end - s.start) >= range.x - 1e-3 && Float(s.end - s.start) <= range.y + 1e-3)
        }
        // Over a week it visits every type, and different zones get different weather.
        let week = WeatherSchedule.timeline(profile, zone: "Greyhollow", from: start, to: start + 7 * 86400)
        #expect(Set(week.map(\.type)) == Set(profile.types.map(\.name)))
        let other = WeatherSchedule.timeline(profile, zone: "Mistlake", from: start, to: start + 7 * 86400)
        #expect(week.map(\.type) != other.map(\.type))
        // A single-type preset never changes.
        let rain = WeatherSchedule.timeline(WeatherPreset.rain.profile, zone: "z", from: start, to: start + 86400)
        #expect(Set(rain.map(\.type)) == ["heavyRain"])
    }

    @Test func periodBoundaryKeepsPrevious() {
        let profile = WeatherPreset.temperate.profile
        let boundary = (1_800_000_000.0 / WeatherSchedule.period).rounded(.up) * WeatherSchedule.period
        let before = WeatherSchedule.state(profile, zone: "z", at: boundary - 1)
        let after = WeatherSchedule.state(profile, zone: "z", at: boundary + 1)
        #expect(after.start == boundary)
        #expect(after.previous == before.type)
    }

    // MARK: Transitions and zones

    @Test func transitionsBlendSmoothly() {
        let world = World()
        _ = world.spawn(Name("Weather"), WeatherVolume(profile: "preset:temperate", zone: "home", isGlobal: true))
        var now = 1_800_000_000.0
        world.weather.clock = { now }
        // Force a storm over clear weather: it blends in over the transition.
        world.weather.force(zone: "home", profileKey: "preset:clear", type: "clear", duration: 100, transition: 0)
        world.weather.force(zone: "home", profileKey: "preset:temperate", type: "storm", duration: 1000, transition: 60)
        let start = world.weather.conditions(at: .zero)
        #expect(start.rain < 0.01)
        var last = start.rain
        for _ in 0..<12 {
            now += 5
            let c = world.weather.conditions(at: .zero)
            #expect(c.rain >= last - 1e-5)
            last = c.rain
        }
        #expect(abs(last - 1) < 1e-4)
        let mid = WeatherConditions(WeatherType.builtin("clear")!, windDirection: Vec2(1, 0), zone: "a")
            .blended(to: WeatherConditions(WeatherType.builtin("storm")!, windDirection: Vec2(0, 1), zone: "a"), 0.5)
        #expect(abs(mid.rain - 0.5) < 1e-5)
        #expect(abs(mid.cloudCoverage - (0.25 + 1) / 2) < 1e-5)
        #expect(abs((mid.windDirection * mid.windDirection).sum().squareRoot() - 1) < 1e-4)
        #expect(mid.sounds["builtin:heavyRain"].map { abs($0 - 0.5) < 1e-5 } == true)
        // The override expires back to the schedule.
        now += 2000
        #expect(world.weather.state(zone: "home", profileKey: "preset:temperate").forced == false)
    }

    @Test func neighboringZonesBlendAtBorders() {
        let world = World()
        _ = world.spawn(Name("Greyhollow"), Transform(position: Vec3(-100, 0, 0)),
                        WeatherVolume(profile: "preset:rain", zone: "greyhollow", size: Vec3(200, 200, 200), blendDistance: 40))
        _ = world.spawn(Name("Saltpan"), Transform(position: Vec3(140, 0, 0)),
                        WeatherVolume(profile: "preset:sandstorm", zone: "saltpan", size: Vec3(200, 200, 200), blendDistance: 40))
        world.propagateTransforms()
        world.weather.clock = { 1_800_000_000 }
        let west = world.weather.conditions(at: Vec3(-100, 0, 0))
        #expect(west.rain > 0.7 && west.sand == 0)
        // Between the two (both blend regions overlap here): some of each.
        let border = world.weather.conditions(at: Vec3(20, 0, 0))
        #expect(border.rain > 0.05 && border.sand > 0.05)
        let east = world.weather.conditions(at: Vec3(140, 0, 0))
        #expect(east.sand > 0.8 && east.rain == 0)
        // Far from both: no weather at all.
        #expect(world.weather.conditions(at: Vec3(0, 0, 5000)).presence == 0)
        #expect(Set(world.weather.zones().map(\.zone)) == ["greyhollow", "saltpan"])
    }

    @Test func indoorVolumesMaskWeatherAndModifiersApply() {
        let world = World()
        _ = world.spawn(Name("Fog"), WeatherVolume(profile: "preset:fog", zone: "moor", isGlobal: true))
        _ = world.spawn(Name("Inn"), Transform(position: Vec3(50, 0, 0)), WeatherVolume(profile: "", indoor: true, size: Vec3(10, 6, 10), blendDistance: 1))
        world.propagateTransforms()
        world.weather.clock = { 1_800_000_000 }
        #expect(world.weather.conditions(at: .zero).outdoors == 1)
        #expect(world.weather.conditions(at: Vec3(50, 0, 0)).outdoors == 0)
        #expect(world.weather.modifier("aggroRadius", at: .zero) < 0.9)
        #expect(world.weather.modifier("unknown", at: .zero) == 1)
        // Mobs notice players at the weather's shorter radius.
        let mob = world.spawn(Transform(), MobBehavior(aggroRadius: 20))
        let player = world.spawn(Transform())
        #expect(abs(world.aggroRadius(of: mob, against: player) - 20 * WeatherType.builtin("fog")!.modifiers["aggroRadius"]!) < 1e-4)
    }

    @Test func surfacesWetAndDryOverTime() {
        let world = World()
        let volume = world.spawn(Name("Weather"), WeatherVolume(profile: "preset:rain", zone: "z", isGlobal: true))
        world.weather.clock = { 1_800_000_000 }
        world.addWeatherSystem()
        world.update(dt: 1.0 / 60)
        #expect(abs(world.weather.surfaceWetness - 1) < 1e-4, "settled at once on the first update")
        world.modify(WeatherVolume.self, for: volume) { $0.profile = "preset:clear" }
        for _ in 0..<60 { world.update(dt: 1) }
        let wet = world.weather.surfaceWetness
        #expect(wet < 1 && wet > 0.8, "drying takes minutes (\(wet))")
        world.modify(WeatherVolume.self, for: volume) { $0.profile = "preset:snow" }
        for _ in 0..<600 { world.update(dt: 1) }
        #expect(world.weather.surfaceSnow > 0.7, "two settling times reach 86% of the 0.9 cover")
    }

    // MARK: Lightning

    @Test func lightningIsSharedAndThunderIsDelayed() {
        let seed = WeatherSchedule.seed(profile: WeatherPreset.storm.profile, zone: "storm")
        var flashes: [LightningFlash] = []
        var t = 1_800_000_000.0
        while t < 1_800_000_000 + 600 {
            for f in LightningFlash.flashes(zoneSeed: seed, rate: 5, around: t, window: 1) where !flashes.contains(where: { $0.time == f.time }) {
                flashes.append(f)
            }
            t += 1
        }
        // About five a minute.
        #expect(flashes.count > 25 && flashes.count < 80)
        // A second machine finds the same ones.
        let again = LightningFlash.flashes(zoneSeed: seed, rate: 5, around: flashes[3].time + 0.2)
        #expect(again.contains(flashes[3]))
        for f in flashes {
            #expect(f.strokes.count >= 2 && f.strokes.count <= 4)
            #expect(abs(f.thunderDelay - f.distance / 343) < 1e-4)
            #expect(f.intensity(at: 0.01) > 0.2)
            #expect(f.intensity(at: 1.5) == 0)
        }
    }

    // MARK: Profiles

    @Test func profilesDecodeFromBuiltinsAndWarn() throws {
        let profile = try WeatherProfile.decode(Data(#"{"types": [{"base": "storm", "lightning": 9, "next": {"fog": 1}}, {"base": "fog"}]}"#.utf8))
        #expect(profile.types[0].name == "storm")
        #expect(profile.types[0].lightning == 9)
        #expect(profile.types[0].precipitation == .rain)
        #expect(profile.types[1].fogDensity == WeatherType.builtin("fog")!.fogDensity)
        #expect(profile.validationWarnings().isEmpty, "\(profile.validationWarnings())")
        for preset in WeatherPreset.allCases { #expect(preset.profile.validationWarnings().isEmpty, "\(preset): \(preset.profile.validationWarnings())") }
        let bad = try WeatherProfile.decode(Data(#"{"types": [{"name": "x", "intensity": 3, "next": {"nowhere": 1}, "duration": [5, 2]}]}"#.utf8))
        let warnings = bad.validationWarnings()
        #expect(warnings.contains { $0.contains("intensity") })
        #expect(warnings.contains { $0.contains("nowhere") })
        #expect(warnings.contains { $0.contains("duration") })
        #expect(throws: (any Error).self) { try WeatherProfile.decode(Data(#"{"types": [{"base": "hail"}]}"#.utf8)) }
        // Round trip.
        #expect(try WeatherProfile.decode(WeatherPreset.frostquill.profile.fileData()) == WeatherPreset.frostquill.profile)
    }

    // MARK: Replication

    @Test func serverReplicatesZoneWeatherToClients() {
        let network = LoopbackNetwork(conditions: .perfect, seed: 7)
        let serverWorld = World()
        let server = NetServer(world: serverWorld, transport: network.makeEndpoint(), security: .insecureDevelopment, secret: 9)
        let serverMessages = NetServerMessages(server: server, protocolVersion: 1)
        _ = serverWorld.spawn(Name("Greyhollow"), WeatherVolume(profile: "preset:greyhollow", zone: "greyhollow", isGlobal: true))
        var wall = 1_800_000_000.0
        serverWorld.weather.clock = { wall }
        let weatherServer = NetWeatherServer(messages: serverMessages, world: serverWorld)
        weatherServer.interval = 5
        var time = 0.0
        var clients: [(NetClient, NetClientMessages, NetWeatherClient, World)] = []
        func addClient(skew: Double) {
            let world = World()
            // The client's volume names the zone but not the profile it uses: the server decides.
            _ = world.spawn(Name("Greyhollow"), WeatherVolume(profile: "preset:greyhollow", zone: "greyhollow", isGlobal: true))
            let client = NetClient(world: world, transport: network.makeEndpoint(), server: (server.transport as! LoopbackTransport).id,
                                   security: .insecureDevelopment, salt: UInt64(clients.count + 1) * 31)
            let messages = NetClientMessages(client: client, protocolVersion: 1)
            // Its wall clock is off by `skew` seconds; the server's clock fixes it.
            clients.append((client, messages, NetWeatherClient(messages: messages, world: world, clock: { wall + skew }), world))
        }
        func run(_ seconds: Double) {
            let dt = 1.0 / 60
            for _ in 0..<Int(seconds / dt) {
                network.now = time
                server.update(time: time)
                _ = serverMessages.update(time: time)
                weatherServer.update(time: time)
                for (client, messages, _, _) in clients {
                    client.update(dt: dt)
                    _ = messages.update()
                }
                time += dt
                wall += dt
            }
        }
        addClient(skew: 400)
        run(2)
        let expected = serverWorld.weather.state(zone: "greyhollow", profileKey: "preset:greyhollow")
        let client = clients[0].3.weather
        #expect(client.replicated["greyhollow"] == expected)
        #expect(abs(client.now - serverWorld.weather.now) < 0.2, "the client follows the server's clock")
        #expect(client.state(zone: "greyhollow", profileKey: "preset:greyhollow") == expected)
        // A GM forces a storm: clients follow at once, with the same transition.
        serverWorld.weather.force(zone: "greyhollow", profileKey: "preset:greyhollow", type: "storm", duration: 600)
        addClient(skew: -50)
        run(0.5)
        for c in clients {
            let s = c.3.weather.state(zone: "greyhollow", profileKey: "preset:greyhollow")
            #expect(s.type == "storm" && s.forced)
            #expect(abs(c.3.weather.conditions(at: .zero).rain - serverWorld.weather.conditions(at: .zero).rain) < 0.02)
        }
        #expect(weatherServer.sent >= 3)
    }

    // MARK: Occlusion

    /// The lit shaders' test (weather_surface.glsl `weatherExposure`) on the CPU: a surface is
    /// open to the sky unless the occlusion map holds something above it.
    @Test func occlusionMapSheltersWhatIsUnderARoof() {
        let eye = Vec3(0, 1.7, 0)
        let extent: Float = 40, size = 256
        let clip = SceneRenderer.lightViewProjection(toLight: Vec3(0, 1, 0), center: eye, extent: extent, distance: 400, mapSize: size, snap: true)
        let map = ShadowAtlasLayout.clipToTexture * clip
        // A roof 3 m up over x in -6...0, z in -3...1, the ground elsewhere (depth of the topmost surface per texel).
        func depth(of y: Float, at x: Float, _ z: Float) -> Float { (map * Vec4(x, y, z, 1)).z }
        var texels = [Float](repeating: 1, count: size * size)
        for ty in 0..<size {
            for tx in 0..<size {
                // The texel's world position: invert the map along x and z at ground height.
                let u = (Float(tx) + 0.5) / Float(size), v = (Float(ty) + 0.5) / Float(size)
                let inverse = map.inverse
                let p = inverse * Vec4(u, v, depth(of: 0, at: eye.x, eye.z), 1)
                let roof = p.x > -6 && p.x < 0 && p.z > -3 && p.z < 1
                texels[ty * size + tx] = depth(of: roof ? 3.2 : 0, at: p.x, p.z)
            }
        }
        func exposure(_ p: Vec3) -> Float {
            let m = map * Vec4(p.x, p.y + 0.04, p.z, 1)
            let t = Vec2(m.x, m.y) * Float(size) - 0.5
            let cx = Int(t.x.rounded(.down)), cy = Int(t.y.rounded(.down))
            let f = t - Vec2(Float(cx), Float(cy))
            var open = [Float](repeating: 0, count: 4)
            for k in 0..<4 {
                let x = min(max(cx + (k & 1), 0), size - 1), y = min(max(cy + (k >> 1), 0), size - 1)
                open[k] = m.z <= texels[y * size + x] + 0.25 * ((map * Vec4(0, 1, 0, 1)).z - (map * Vec4(0, 0, 0, 1)).z).magnitude ? 1 : 0
            }
            return (open[0] * (1 - f.x) + open[1] * f.x) * (1 - f.y) + (open[2] * (1 - f.x) + open[3] * f.x) * f.y
        }
        #expect(exposure(Vec3(-3, 0, -1)) == 0, "the floor under the roof stays dry")
        #expect(exposure(Vec3(-3, 3.2, -1)) == 1, "the roof itself is open")
        #expect(exposure(Vec3(5, 0, 5)) == 1, "the open yard")
        // Depth grows downward (nearer the sky = smaller), linearly in height.
        #expect(depth(of: 3, at: 0, 0) < depth(of: 0, at: 0, 0))
    }

    // MARK: Roadmap 9A

    /// `rainOnLens` (raindrops on the lens): off by default, decoded when missing, round-trips,
    /// warns outside 0...1 and blends like the other amounts.
    @Test func weather9ARainOnLensSettingDefaultsOffAndBlends() throws {
        #expect(PostProcessSettings().rainOnLens == 0)
        let decoded = try JSONDecoder().decode(PostProcessSettings.self, from: Data("{}".utf8))
        #expect(decoded.rainOnLens == 0)
        var look = PostProcessSettings()
        look.rainOnLens = 0.8
        let back = try JSONDecoder().decode(PostProcessSettings.self, from: JSONEncoder().encode(look))
        #expect(back.rainOnLens == 0.8 && back == look)
        look.rainOnLens = 1.5
        #expect(look.validationWarnings().contains { $0.contains("rainOnLens") })
        look.rainOnLens = 1
        #expect(abs(PostProcessSettings().blended(to: look, weight: 0.25).rainOnLens - 0.25) < 1e-5)
        #expect(PostProcessSettings.fieldHints["rainOnLens"] != nil)
    }

    /// The new variants exist for every backend and keep the plain ones untouched.
    @Test func weather9AShaderSources() throws {
        let shaders = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("Sources/EngineCore/Shaders")
        func read(_ name: String) throws -> String { try String(contentsOf: shaders.appendingPathComponent(name), encoding: .utf8) }
        for name in ["mesh_skin_weather.frag", "mesh_fur_weather.frag"] {
            for ext in ["spv", "metal", "wgsl", "gles"] {
                #expect(FileManager.default.fileExists(atPath: shaders.appendingPathComponent("\(name).\(ext)").path), "\(name).\(ext)")
            }
        }
        let skin = try read("mesh_skin_weather.frag")
        #expect(skin.contains("#define WEATHER_SURFACE") && skin.contains("#define SKIN_SHADING") && skin.contains("-DWEATHER_NO_MAP"))
        #expect(try read("mesh_fur_weather.frag").contains("#define FUR_WEATHER"))
        #expect(try read("mesh_fur.frag").contains("#include \"fur_shading.glsl\""))
        let surface = try read("weather_surface.glsl")
        #expect(surface.contains("void weatherFur(") && surface.contains("void weatherRippleReflection("))
        #expect(surface.contains("curvature"), "puddles only on flat ground")
        #expect(try read("mesh_surface.glsl").contains("weatherRippleReflection(screenSpace, vWorldPos)"))
        let occlusion = try read("weather_occlusion.comp")
        #expect(occlusion.contains("uniform Indoor") && occlusion.contains("toUnit[16]"))
        #expect(WeatherRenderState.maxIndoorVolumes == 16)
        #expect(MemoryLayout<WeatherIndoorUniforms>.size == 64 + 32 + 16 * 64 + 16 * 16)
        #expect(MemoryLayout<WeatherIndoorUniforms>.size <= maxUniformDataSize)
        #expect(try read("weather_screen.frag").contains("vec4 lens;"))
        #expect(MemoryLayout<WeatherScreenUniforms>.size == 64 + 8 * 16)
    }
}

// MARK: - Roadmap 9A on the GPU

@MainActor private final class Weather9AHost: SceneRenderHost {
    let device: RenderDevice
    let quality: RenderQuality
    let debugDraw = DebugDraw()
    let renderSize = (width: 96, height: 64)
    var aspectRatio: Float { 96.0 / 64.0 }
    var clearColor = Vec4(0, 0, 0, 1)
    var clearDepth: Float = 1
    var postProcess: PostProcessSettings?
    let postProcessor: PostProcessor?

    init(device: RenderDevice, quality: RenderQuality) throws {
        self.device = device
        self.quality = quality
        postProcessor = try PostProcessor(device: device)
    }

    func jittered(_ projection: Mat4) -> Mat4 { projection }
}

/// Puddle reflections, wet skin, indoor volumes in the occlusion map and raindrops on the lens
/// (Roadmap 9A), rendered on Metal and Vulkan.
@MainActor @Suite(.serialized) struct Weather9AGPUTests {
    enum Scene {
        /// A rough dark floor in standing water under a bright block, seen low (the 8A mirror scene).
        case puddle
        /// A grey floor seen from above, an indoor volume (no roof) over its left half.
        case indoor
        /// Two skin spheres: one in the open, one under a roof.
        case skin
        /// The camera in the open (`roofed`: under a roof) in rain.
        case lens(roofed: Bool)
    }

    /// A one-type profile: `rain` falling (0 none), surfaces soaked, puddles everywhere flat.
    static func soaked(rain: Float, puddles: Float) -> WeatherProfile {
        WeatherProfile(types: [WeatherType(name: "soaked", precipitation: rain > 0 ? .rain : .none, intensity: rain, wetness: 1,
                                           puddles: puddles)])
    }

    static func world(_ scene: Scene, look: PostProcessSettings, weather: Bool) -> World {
        let world = World()
        _ = world.spawn(look)
        _ = world.spawn(SceneEnvironment(skyColor: Vec3(0.5, 0.55, 0.6), groundColor: Vec3(0.3, 0.3, 0.3), ambientIntensity: 0.35,
                                         fogDensity: 0))
        func box(_ position: Vec3, _ scale: Vec3, _ material: String) {
            _ = world.spawn(Transform(position: position, scale: scale), MeshRenderer(mesh: .cube, material: MaterialHandle(material)))
        }
        var profile = soaked(rain: 0, puddles: 0)
        switch scene {
        case .puddle:
            profile = soaked(rain: 0, puddles: 1)
            let toLight = normalize(Vec3(0.3, 1, 0.6))
            _ = world.spawn(Transform(rotation: .lookRotation(forward: -toLight)), DirectionalLight(intensity: 1.5, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 0.35, 2.5), at: Vec3(0, 0.25, 0)),
                            Camera(fovY: 50 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.02, 0.02, 0.02, 1)))
            box(Vec3(0, -0.05, 0), Vec3(8, 0.1, 8), "w9a.asphalt")
            box(Vec3(0, 0.4, -0.5), Vec3(0.8, 0.8, 0.4), "w9a.white")
        case .indoor:
            _ = world.spawn(Transform(rotation: .lookRotation(forward: normalize(Vec3(0.2, -1, -0.3)))),
                            DirectionalLight(intensity: 1.5, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 6, 2.5), at: Vec3(0, 0, -0.5)),
                            Camera(fovY: 60 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.02, 0.02, 0.02, 1)))
            box(Vec3(0, -0.05, 0), Vec3(12, 0.1, 12), "w9a.grey")
            // A room with no roof mesh: x < 0, 3 m tall.
            _ = world.spawn(Transform(position: Vec3(-3, 1, 0)), WeatherVolume(profile: "w9a", zone: "w9a", indoor: true, size: Vec3(6, 3, 12),
                                                                                blendDistance: 0))
        case .skin:
            _ = world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.4, 1, 0.8)))),
                            DirectionalLight(intensity: 0.6, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 0.6, 5), at: Vec3(0, 0.5, 0)),
                            Camera(fovY: 50 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.02, 0.02, 0.02, 1)))
            _ = world.spawn(Transform(position: Vec3(-1.3, 0.5, 0), scale: Vec3(repeating: 0.9)),
                            MeshRenderer(mesh: .sphere, material: MaterialHandle("w9a.skin")))
            _ = world.spawn(Transform(position: Vec3(1.3, 0.5, 0), scale: Vec3(repeating: 0.9)),
                            MeshRenderer(mesh: .sphere, material: MaterialHandle("w9a.skin")))
            // The right sphere's roof, above the camera's view.
            box(Vec3(1.3, 2.2, 0), Vec3(1.6, 0.1, 1.6), "w9a.grey")
        case .lens(let roofed):
            profile = soaked(rain: 1, puddles: 0)
            _ = world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.3, 1, 0.6)))),
                            DirectionalLight(intensity: 1.5, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 1.7, 2), at: Vec3(0, 1, -2)),
                            Camera(fovY: 60 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.2, 0.25, 0.3, 1)))
            box(Vec3(0, -0.05, 0), Vec3(20, 0.1, 20), "w9a.grey")
            if roofed { box(Vec3(0, 3, 2), Vec3(4, 0.2, 4), "w9a.grey") }
        }
        if weather {
            let soaked = profile
            world.weather.profiles = { $0 == "w9a" ? soaked : nil }
            world.weather.clock = { 1_800_000_000 }
            _ = world.spawn(WeatherVolume(profile: "w9a", zone: "w9a", isGlobal: true))
        }
        world.propagateTransforms()
        return world
    }

    struct Result {
        var pixels: [UInt8]
        var indoorMapped: Int
        var lensWetness: Float
        var lensExposed: Bool?
    }

    /// The main view's pixels (RGBA8) after `frames` frames, per backend.
    static func render(_ scene: Scene, look: PostProcessSettings = PostProcessSettings(), weather: Bool = true,
                       quality: RenderQuality = .high, frames count: Int = 8) throws -> [String: Result] {
        var out: [String: Result] = [:]
        try TestDevices.forEachBackend { device, frames in
            let host = try Weather9AHost(device: device, quality: quality)
            let renderer = try SceneRenderer(device: device, quality: quality)
            try renderer.registerMaterial(Material(baseColor: Vec4(0.8, 0.8, 0.8, 1), roughness: 0.9), key: "w9a.white")
            try renderer.registerMaterial(Material(baseColor: Vec4(0.5, 0.5, 0.5, 1), roughness: 0.9), key: "w9a.grey")
            try renderer.registerMaterial(Material(baseColor: Vec4(0.18, 0.18, 0.19, 1), roughness: 0.9), key: "w9a.asphalt")
            try renderer.registerMaterial(Material.skin(.medium), key: "w9a.skin")
            let world = world(scene, look: look, weather: weather)
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 96, height: 64, multisampled: false))
            var pixels: [UInt8]?
            for _ in 0..<count {
                try frames.run { frame in
                    renderer.prepare(world: world, engine: host)
                    renderer.renderShadows(frame: frame)
                    frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                    _ = host.postProcessor?.sceneEffect?(target.texture)
                    device.readBack(target) { pixels = $0.pixels }
                }
            }
            device.waitIdle()
            if let folder = ProcessInfo.processInfo.environment["W9A_DUMP"], let pixels {
                let name = "\(scene)-\(weather ? "wet" : "dry")\(look.screenSpaceReflections ? "-ssr" : "")".replacingOccurrences(of: " ", with: "")
                try? Image(width: 96, height: 64, pixels: pixels)
                    .writePNG(to: URL(fileURLWithPath: folder).appendingPathComponent("\(name)-\(device.backend).png"))
            }
            out["\(device.backend)"] = Result(pixels: try #require(pixels), indoorMapped: renderer.weatherIndoorVolumesMapped,
                                              lensWetness: renderer.weatherLensWetness, lensExposed: renderer.weatherLensExposed)
        }
        return out
    }

    static func luminance(_ p: [UInt8], x: Range<Int>, y: Range<Int>) -> Double {
        var sum = 0, n = 0
        for row in y { for col in x { sum += Int(p[(row * 96 + col) * 4]) + Int(p[(row * 96 + col) * 4 + 1]) + Int(p[(row * 96 + col) * 4 + 2]); n += 3 } }
        return Double(sum) / Double(max(n, 1))
    }

    /// The mean change of the pixels in the box that show something in `a` (brighter than the background).
    static func difference(_ a: [UInt8], _ b: [UInt8], x: Range<Int>, y: Range<Int>) -> Double {
        var sum = 0, n = 0
        for row in y {
            for col in x where Int(a[(row * 96 + col) * 4]) > 60 {
                for c in 0..<3 { sum += abs(Int(a[(row * 96 + col) * 4 + c]) - Int(b[(row * 96 + col) * 4 + c])); n += 1 }
            }
        }
        return Double(sum) / Double(max(n, 1))
    }

    @Test func weather9APuddlesMirrorTheBlockThroughScreenSpaceReflections() throws {
        let probesOnly = try Self.render(.puddle)
        var look = PostProcessSettings()
        look.screenSpaceReflections = true
        let traced = try Self.render(.puddle, look: look, frames: 12)
        for (backend, plain) in probesOnly {
            let mirrored = try #require(traced[backend]).pixels
            // Below the block the puddle shows it (brighter); without the trace it shows the dark sky.
            var best = 0.0
            for y in 36..<60 {
                best = max(best, Self.luminance(mirrored, x: 38..<58, y: y..<(y + 1)) - Self.luminance(plain.pixels, x: 38..<58, y: y..<(y + 1)))
            }
            #expect(best > 10, "\(backend): the brightest gain under the block is \(best)")
            let side = abs(Self.luminance(mirrored, x: 0..<10, y: 50..<64) - Self.luminance(plain.pixels, x: 0..<10, y: 50..<64))
            #expect(side < 6, "\(backend): side changed by \(side)")
        }
    }

    @Test func weather9AIndoorVolumeKeepsItsFloorDryWithoutARoof() throws {
        let dry = try Self.render(.indoor, weather: false, frames: 3)
        let wet = try Self.render(.indoor, frames: 3)
        for (backend, plain) in dry {
            let result = try #require(wet[backend])
            #expect(result.indoorMapped == 1, "\(backend)")
            // Left of the middle (x < 0, inside the room) as dry as without weather; right of it darker.
            let insideDry = Self.luminance(plain.pixels, x: 8..<40, y: 16..<48), inside = Self.luminance(result.pixels, x: 8..<40, y: 16..<48)
            let outsideDry = Self.luminance(plain.pixels, x: 56..<88, y: 16..<48), outside = Self.luminance(result.pixels, x: 56..<88, y: 16..<48)
            #expect(abs(inside - insideDry) < 3, "\(backend): the room's floor \(insideDry) -> \(inside)")
            #expect(outside < outsideDry - 15, "\(backend): the yard \(outsideDry) -> \(outside)")
        }
    }

    @Test func weather9ASkinGetsWetUnderTheOpenSkyOnly() throws {
        // Low quality: pre-integrated skin, no screen-space scattering pass to run in the test.
        let dry = try Self.render(.skin, weather: false, quality: .low, frames: 3)
        let wet = try Self.render(.skin, quality: .low, frames: 3)
        for (backend, plain) in dry {
            let soaked = try #require(wet[backend]).pixels
            // The open sphere (left half of the image) changes; the roofed one (right half) doesn't.
            let open = Self.difference(plain.pixels, soaked, x: 4..<44, y: 14..<50)
            let roofed = Self.difference(plain.pixels, soaked, x: 52..<92, y: 14..<50)
            #expect(open > 3, "\(backend): the open sphere changed by \(open)")
            #expect(roofed < open * 0.35, "\(backend): the roofed sphere changed by \(roofed) (open \(open))")
        }
    }

    @Test func weather9ALensGetsRainOnlyUnderTheOpenSky() throws {
        var look = PostProcessSettings()
        look.rainOnLens = 1
        let open = try Self.render(.lens(roofed: false), look: look)
        let roofed = try Self.render(.lens(roofed: true), look: look)
        let low = try Self.render(.lens(roofed: false), look: look, quality: .low, frames: 4)
        let off = try Self.render(.lens(roofed: false), frames: 4)
        for (backend, result) in open {
            #expect(result.lensExposed == true, "\(backend)")
            #expect(result.lensWetness > 0.9, "\(backend): \(result.lensWetness)")
            let covered = try #require(roofed[backend])
            #expect(covered.lensExposed == false, "\(backend)")
            #expect(covered.lensWetness < 0.05, "\(backend): \(covered.lensWetness)")
            #expect(try #require(low[backend]).lensWetness == 0, "\(backend): off on low")
            #expect(try #require(off[backend]).lensExposed == nil, "\(backend): no readback without rainOnLens")
        }
    }
}
