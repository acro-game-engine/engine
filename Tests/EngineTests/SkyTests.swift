import Foundation
import Testing
@testable import EngineAssets
@testable import EngineCore
@testable import EngineNet
@testable import EngineScene
@testable import EngineGameplay

/// Time of day, sky profiles and the world clock online (ACRO_NEEDS item 23).
@MainActor @Suite struct SkyTests {
    static func close(_ a: Vec3, _ b: Vec3, _ tolerance: Float = 1e-3) -> Bool {
        abs(a.x - b.x) <= tolerance && abs(a.y - b.y) <= tolerance && abs(a.z - b.z) <= tolerance
    }

    // MARK: Sun and moon

    @Test func sunDirectionFollowsTheClock() {
        // At the equator on an equinox (declination 0), the sun rises due east, culminates at the
        // zenith and sets due west; at midnight it is straight down.
        func sun(_ hour: Float, latitude: Float = 0) -> Vec3 {
            TimeOfDay.celestialDirection(hourAngle: (hour - 12) * .pi / 12, declination: 0, latitude: latitude * .pi / 180)
        }
        #expect(Self.close(sun(12), Vec3(0, 1, 0)))
        #expect(Self.close(sun(6), Vec3(1, 0, 0)))    // east = +X
        #expect(Self.close(sun(18), Vec3(-1, 0, 0)))  // west
        #expect(Self.close(sun(0), Vec3(0, -1, 0)))
        // At 40° N the equinox noon sun stands 50° high, due south (+Z: north is -Z).
        let noon = sun(12, latitude: 40)
        #expect(abs(asinf(noon.y) * 180 / .pi - 50) < 0.01)
        #expect(noon.z > 0 && abs(noon.x) < 1e-5)
        // The southern hemisphere sees it in the north.
        #expect(sun(12, latitude: -40).z < 0)
        // northAngle turns the compass: 90° puts "east" where north was... still a unit vector.
        let turned = TimeOfDay.celestialDirection(hourAngle: -.pi / 2, declination: 0, latitude: 0, northAngle: .pi / 2)
        #expect(Self.close(turned, Vec3(0, 0, -1)))
    }

    @Test func seasonsChangeTheDay() {
        var summer = TimeOfDay(time: 12, latitude: 40, dayOfYear: 172)
        var winter = summer
        winter.dayOfYear = 355
        // Midsummer noon at 40° N: 90 - 40 + 23.44 ≈ 73.4°; midwinter ≈ 26.6°.
        #expect(abs(summer.sunElevation - 73.44) < 0.3)
        #expect(abs(winter.sunElevation - 26.56) < 0.3)
        // At 19:00 the summer sun is still up (long days), the winter one long gone.
        summer.time = 19
        winter.time = 19
        #expect(summer.sunElevation > 0)
        #expect(winter.sunElevation < -10)
    }

    @Test func moonPhaseSetsItsPlace() {
        var clock = TimeOfDay(time: 0, latitude: 0, dayOfYear: 80, moonPhase: 0.5)
        // A full moon is opposite the sun: high at midnight.
        #expect(clock.moonDirection.y > 0.95)
        clock.moonPhase = 0
        // A new moon travels with the sun: down at midnight.
        #expect(clock.moonDirection.y < -0.95)
    }

    @Test func clockAdvancesAndWraps() {
        let clock = TimeOfDay(time: 23, dayLength: 240, speed: 1, moonPhase: 0.9, moonCycleDays: 10)
        // 240 s per day: 20 s is 2 hours.
        let later = clock.advanced(by: 20)
        #expect(abs(later.time - 1) < 1e-3)
        #expect(later.day == 1)
        #expect(abs(later.moonPhase - (0.9 + 2.0 / 24 / 10)) < 1e-4)
        let backward = TimeOfDay(time: 0.5, dayLength: 240, speed: -1).advanced(by: 10)
        #expect(abs(backward.time - 23.5) < 1e-3 && backward.day == -1)
        #expect(TimeOfDay(speed: 0).advanced(by: 100) == TimeOfDay(speed: 0))
        #expect(TimeOfDay.hourDifference(from: 23, to: 1) == 2)
        #expect(TimeOfDay.hourDifference(from: 1, to: 23) == -2)
    }

    @Test func systemStartsAtStartTimeAndRuns() {
        let world = World()
        world.spawn(TimeOfDay(time: 3, dayLength: 24, speed: 1, startTime: 8))
        world.addTimeOfDaySystem()
        world.addTimeOfDaySystem()  // idempotent
        world.update(dt: 0.5)  // starts at 8, then half an hour (24 s days: 1 h per s)
        #expect(abs(world.timeOfDay()!.clock.time - 8.5) < 1e-3)
    }

    // MARK: Network sync

    @Test func clientEasesTowardTheServerAndSnapsOnJumps() {
        let server = TimeOfDay(time: 10, dayLength: 1440, speed: 1)
        let sync = TimeOfDaySync(server)
        // Close: eased by the rate, keeping the server's settings.
        var client = TimeOfDay(time: 9.9, dayLength: 100, speed: 3)
        client = client.corrected(toward: sync, elapsed: 0, rate: 0.5)
        #expect(abs(client.time - 9.95) < 1e-4)
        #expect(client.dayLength == 1440 && client.speed == 1)
        // Across midnight it goes the short way.
        let late = TimeOfDay(time: 23.9).corrected(toward: TimeOfDaySync(TimeOfDay(time: 0.1)), elapsed: 0, rate: 0.5)
        #expect(abs(late.time - 0.0) < 1e-3 || abs(late.time - 24) < 1e-3)
        // Far (a join, a GM setting the hour): snaps.
        let snapped = TimeOfDay(time: 2).corrected(toward: sync, elapsed: 60, rate: 0.1)
        #expect(abs(snapped.time - 11) < 1e-3)  // 60 s of a 24-minute day is an hour
        #expect(NetTimeOfDayServer.jumped(from: nil, to: server, after: 0))
        #expect(!NetTimeOfDayServer.jumped(from: server, to: server.advanced(by: 30), after: 30))
        var jumped = server.advanced(by: 30)
        jumped.time += 3
        #expect(NetTimeOfDayServer.jumped(from: server, to: jumped, after: 30))
        var faster = server
        faster.speed = 10
        #expect(NetTimeOfDayServer.jumped(from: server, to: faster, after: 0))
    }

    @Test func serverClockReplicatesToClients() {
        let network = LoopbackNetwork(conditions: .perfect, seed: 3)
        let serverWorld = World()
        let server = NetServer(world: serverWorld, transport: network.makeEndpoint(), security: .insecureDevelopment, secret: 5)
        let serverMessages = NetServerMessages(server: server, protocolVersion: 1)
        let clock = serverWorld.spawn(Name("Clock"), TimeOfDay(time: 15, dayLength: 240, speed: 1))
        let timeServer = NetTimeOfDayServer(messages: serverMessages, world: serverWorld)
        timeServer.interval = 1
        var time = 0.0
        var clients: [(NetClient, NetClientMessages, NetTimeOfDayClient, World)] = []
        func addClient() {
            let world = World()
            let client = NetClient(world: world, transport: network.makeEndpoint(), server: (server.transport as! LoopbackTransport).id,
                                   security: .insecureDevelopment, salt: UInt64(clients.count + 1) * 17)
            let messages = NetClientMessages(client: client, protocolVersion: 1)
            clients.append((client, messages, NetTimeOfDayClient(messages: messages, world: world, clock: { time }), world))
        }
        func run(_ seconds: Double) {
            let dt = 1.0 / 60
            for _ in 0..<Int(seconds / dt) {
                network.now = time
                serverWorld.update(dt: dt)
                server.update(time: time)
                _ = serverMessages.update(time: time)
                timeServer.update(time: time)
                for (client, messages, timeClient, world) in clients {
                    client.update(dt: dt)
                    _ = messages.update()
                    world.update(dt: dt)
                    timeClient.update()
                }
                time += dt
            }
        }
        addClient()
        run(3)
        let serverClock = serverWorld.timeOfDay()!.clock
        // The client world got a clock (it had none) that runs with the server's.
        let first = clients[0].3.timeOfDay()!.clock
        #expect(abs(TimeOfDay.hourDifference(from: first.time, to: serverClock.time)) < 0.02)
        #expect(first.dayLength == 240)
        // A late joiner gets it at once (no wait for the periodic sync).
        addClient()
        run(0.3)
        #expect(abs(TimeOfDay.hourDifference(from: clients[1].3.timeOfDay()!.clock.time, to: serverWorld.timeOfDay()!.clock.time)) < 0.02)
        // A GM sets the hour: everyone follows right away.
        serverWorld.modify(TimeOfDay.self, for: clock) { $0.time = 4 }
        run(0.3)
        for c in clients {
            #expect(abs(TimeOfDay.hourDifference(from: c.3.timeOfDay()!.clock.time, to: serverWorld.timeOfDay()!.clock.time)) < 0.02)
        }
        #expect(timeServer.sent >= 4)
    }

    // MARK: Profiles

    @Test func profilesDecodeWithDefaultsAndWarn() throws {
        let profile = try SkyProfile.decode(Data(#"{"clouds": {"coverage": 0.8}, "tints": [{"hour": 6, "exposure": 0.5}]}"#.utf8))
        #expect(profile.clouds.coverage == 0.8)
        #expect(profile.clouds.bottom == SkyClouds().bottom)
        #expect(profile.atmosphere == SkyAtmosphere())
        #expect(profile.tints[0].sky == Vec3(1, 1, 1))
        #expect(SkyProfile().validationWarnings().isEmpty)
        for preset in SkyPreset.allCases { #expect(preset.profile.validationWarnings().isEmpty, "\(preset)") }
        var bad = SkyProfile()
        bad.clouds.top = 100
        bad.clouds.coverage = 2
        bad.tints = [SkyTint(hour: 30), SkyTint(hour: 30)]
        let warnings = bad.validationWarnings()
        #expect(warnings.contains { $0.contains("clouds.top") })
        #expect(warnings.contains { $0.contains("coverage") })
        #expect(warnings.contains { $0.contains("two tints") })
        // Round trip.
        #expect(try SkyProfile.decode(SkyPreset.red.profile.fileData()) == SkyPreset.red.profile)
    }

    @Test func tintsInterpolateAroundTheClock() {
        var profile = SkyProfile()
        profile.tints = [SkyTint(hour: 20, exposure: 2), SkyTint(hour: 4, exposure: 0), SkyTint(hour: 12, exposure: 1)]
        #expect(abs(profile.tint(at: 8).exposure - 0.5) < 1e-5)
        #expect(abs(profile.tint(at: 16).exposure - 1.5) < 1e-5)
        // Past midnight: from 20 (2) to 4 (0), 8 hours.
        #expect(abs(profile.tint(at: 0).exposure - 1) < 1e-5)
        #expect(abs(profile.tint(at: 22).exposure - 1.5) < 1e-5)
        #expect(SkyProfile().tint(at: 7) == SkyTint(hour: 7))
    }

    @Test func profilesBlend() {
        let a = SkyPreset.earth.profile, b = SkyPreset.red.profile
        #expect(a.blended(to: b, weight: 0) == a)
        #expect(a.blended(to: b, weight: 1) == b)
        let half = a.blended(to: b, weight: 0.5)
        #expect(Self.close(half.atmosphere.rayleighScattering, (a.atmosphere.rayleighScattering + b.atmosphere.rayleighScattering) / 2))
        #expect(abs(half.atmosphere.mieScattering - (a.atmosphere.mieScattering + b.atmosphere.mieScattering) / 2) < 1e-4)
        #expect(abs(half.clouds.coverage - (a.clouds.coverage + b.clouds.coverage) / 2) < 1e-5)
        // Tints mix where either has a key.
        let noon = half.tint(at: 12)
        #expect(Self.close(noon.sky, (a.tint(at: 12).sky + b.tint(at: 12).sky) / 2))
        // A clear sky fading to a cloudy one keeps the cloudy shape and fades its coverage.
        let clear = SkyPreset.clear.profile, overcast = SkyPreset.overcast.profile
        let mid = clear.blended(to: overcast, weight: 0.25)
        #expect(mid.clouds.enabled && abs(mid.clouds.coverage - overcast.clouds.coverage * 0.25) < 1e-5)
        #expect(mid.clouds.bottom == overcast.clouds.bottom)
    }

    @Test func zoneVolumesBlendByPosition() {
        let world = World()
        let volume = world.spawn(Transform(position: Vec3(100, 0, 0)),
                                 SkyVolume(profile: "preset:pale", size: Vec3(20, 20, 20), blendDistance: 10))
        world.propagateTransforms()
        _ = volume
        let environment = SceneEnvironment(sky: .atmosphere)
        let outside = SkyResolver.blendedProfile(world: world, environment: environment, eye: Vec3(0, 0, 0), assets: nil)
        let inside = SkyResolver.blendedProfile(world: world, environment: environment, eye: Vec3(100, 0, 0), assets: nil)
        let edge = SkyResolver.blendedProfile(world: world, environment: environment, eye: Vec3(115, 0, 0), assets: nil)
        #expect(outside == SkyProfile())
        #expect(inside == SkyPreset.pale.profile)
        // 5 m into the 10 m blend: halfway.
        #expect(abs(edge.atmosphere.mieScattering - (SkyProfile().atmosphere.mieScattering + SkyPreset.pale.profile.atmosphere.mieScattering) / 2) < 1e-3)
        #expect(SkyResolver.profile("preset:nope", assets: nil) == nil)
    }

    // MARK: The air

    @Test func transmittanceReddensTowardTheHorizon() {
        let air = SkyAtmosphere()
        let zenith = AtmosphereModel.transmittance(air, altitude: 0, direction: Vec3(0, 1, 0))
        let low = AtmosphereModel.transmittance(air, altitude: 0, direction: normalize(Vec3(1, 0.05, 0)))
        // Hillaire's Earth: about 0.9 (red) to 0.7 (blue) straight up.
        #expect(zenith.x > 0.85 && zenith.z > 0.6 && zenith.z < zenith.x)
        #expect(low.x < zenith.x && low.z / low.x < zenith.z / zenith.x)
        #expect(AtmosphereModel.transmittance(air, altitude: 0, direction: Vec3(1, -0.2, 0)) == .zero)
        // Higher up there is less air above.
        #expect(AtmosphereModel.transmittance(air, altitude: 5, direction: normalize(Vec3(1, 0.05, 0))).z > low.z)
    }

    @Test func evaluatedSkyLightsDayAndNight() {
        let profile = SkyProfile()
        let noon = SkyResolver.evaluate(profile, clock: TimeOfDay(time: 12, latitude: 40), eyeHeight: 2, fallbackToSun: Vec3(0, 1, 0))
        let dusk = SkyResolver.evaluate(profile, clock: TimeOfDay(time: 19.9, latitude: 40), eyeHeight: 2, fallbackToSun: Vec3(0, 1, 0))
        let night = SkyResolver.evaluate(profile, clock: TimeOfDay(time: 0, latitude: 40, moonPhase: 0.5), eyeHeight: 2, fallbackToSun: Vec3(0, 1, 0))
        #expect(!noon.lightIsMoon && noon.lightIntensity > 2)
        #expect(noon.ambientSky.z > noon.ambientSky.x)  // a blue sky
        #expect(dusk.lightColor.z < dusk.lightColor.x)   // a reddened sun
        #expect(night.lightIsMoon && night.lightIntensity > 0 && night.lightIntensity < 0.2)
        #expect(night.night > 0.99 && noon.night == 0)
        #expect(night.exposure > noon.exposure)
        // No clock: the light keeps the scene's direction.
        let fixed = SkyResolver.evaluate(profile, clock: nil, eyeHeight: 2, fallbackToSun: Vec3(0, 2, 0))
        #expect(Self.close(fixed.lightDirection, Vec3(0, 1, 0)))
    }
}
