import Foundation
import Testing
@testable import EngineAssets
@testable import EngineCore
@testable import EngineNet
@testable import EngineRendering
@testable import EngineScene
@testable import EngineGameplay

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
}
