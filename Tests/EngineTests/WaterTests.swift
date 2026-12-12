import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineGraphics
@testable import EngineBackends
@testable import EnginePhysics
@testable import EngineRendering
@testable import EngineScene

/// Water (Roadmap 5A): profiles, the Gerstner waves on the CPU, `world.water`, buoyancy and the
/// renderer's water passes.
@MainActor @Suite struct WaterTests {
    // MARK: Profiles

    @Test func waterProfilesDecodeWithDefaultsAndWarn() throws {
        let empty = try WaterProfile.decode(Data("{}".utf8))
        #expect(empty == WaterProfile())
        let partial = try WaterProfile.decode(Data(#"{"wind": 9, "foam": {"crests": 0.8}}"#.utf8))
        #expect(partial.wind == 9 && partial.foam.crests == 0.8 && partial.foam.shoreDepth == WaterFoam().shoreDepth)
        for preset in WaterPreset.allCases {
            #expect(preset.profile.validationWarnings().isEmpty, "\(preset): \(preset.profile.validationWarnings())")
            #expect(try WaterProfile.decode(preset.profile.fileData()) == preset.profile)
        }
        var bad = WaterProfile()
        bad.roughness = 2
        bad.foam.crests = 3
        bad.waves = [WaterWave(wavelength: 2, amplitude: 1, steepness: 1)]
        let warnings = bad.validationWarnings()
        #expect(warnings.contains { $0.hasPrefix("roughness") })
        #expect(warnings.contains { $0.hasPrefix("foam.crests") })
        #expect(warnings.contains { $0.hasPrefix("waves[0].amplitude") })
        #expect(WaterPreset.named("OCEAN") == .ocean && WaterPreset.named("nope") == nil)
    }

    @Test func windWavesFollowThePiersonMoskowitzSea() {
        for wind: Float in [2, 5, 8, 15] {
            let waves = WaterProfile.windWaves(wind: wind, direction: 30, spread: 50, choppiness: 0.6, seed: 4)
            #expect(waves.count == 8)
            // Significant height H_s = 4 σ, σ² = Σ a² / 2: the spectrum's 0.21 U² / g (less where waves were capped).
            let sigma = waves.reduce(Float(0)) { $0 + $1.amplitude * $1.amplitude / 2 }.squareRoot()
            let expected = 0.21 * wind * wind / 9.81
            #expect(4 * sigma <= expected * 1.01 && 4 * sigma > expected * 0.5, "wind \(wind): H_s \(4 * sigma) vs \(expected)")
            // The longest wave is near the peak wavelength 2π g / ω_p², ω_p = 0.877 g / U.
            let peak = 2 * Float.pi * 9.81 / powf(0.877 * 9.81 / wind, 2)
            #expect(abs(waves[0].wavelength - peak) / peak < 0.1)
            #expect(WaterWaveSet(waves).steepnessSum <= 0.6001)
        }
        // The same seed makes the same sea; another seed another.
        #expect(WaterProfile.windWaves(wind: 6, direction: 0, spread: 40, choppiness: 0.5, seed: 1)
                == WaterProfile.windWaves(wind: 6, direction: 0, spread: 40, choppiness: 0.5, seed: 1))
        #expect(WaterProfile.windWaves(wind: 6, direction: 0, spread: 40, choppiness: 0.5, seed: 1)
                != WaterProfile.windWaves(wind: 6, direction: 0, spread: 40, choppiness: 0.5, seed: 2))
        #expect(WaterProfile(wind: 0).resolvedWaves.isEmpty)
    }

    // MARK: Waves

    /// The height query inverts the waves' horizontal pinch: a rest point moved by the waves (as
    /// water.vert moves a vertex) is found again under its displaced position, at its height.
    @Test func heightQueryMatchesTheDisplacedSurface() {
        for preset in [WaterPreset.ocean, .storm, .lake, .river] {
            let set = WaterWaveSet(preset.profile)
            #expect(set.steepnessSum < 1)
            var worst: Float = 0
            for i in 0..<200 {
                let x0 = Vec2(Float(i % 20) * 7.3 - 70, Float(i / 20) * 11.1 - 50)
                let t = Float(i) * 0.37
                let p = set.displacement(x0: x0, time: t)
                let world = x0 + Vec2(p.x, p.z)
                worst = max(worst, abs(set.height(at: world, time: t) - p.y))
            }
            #expect(worst < 0.01 * max(set.maxAmplitude, 0.1), "\(preset): off by \(worst) m")
        }
    }

    @Test func waveNormalMatchesFiniteDifferences() {
        let set = WaterWaveSet(WaterPreset.ocean.profile)
        let t: Float = 12.5
        for x0 in [Vec2(3, 4), Vec2(-20, 7), Vec2(41, -13)] {
            let e: Float = 0.01
            func p(_ q: Vec2) -> Vec3 {
                let d = set.displacement(x0: q, time: t)
                return Vec3(q.x + d.x, d.y, q.y + d.z)
            }
            let dx = (p(x0 + Vec2(e, 0)) - p(x0 - Vec2(e, 0))) / (2 * e)
            let dz = (p(x0 + Vec2(0, e)) - p(x0 - Vec2(0, e))) / (2 * e)
            let expected = normalize(cross(dz, dx))
            let (n, jacobian) = set.normal(x0: x0, time: t)
            #expect(length(n - expected) < 0.02, "\(n) vs \(expected)")
            #expect(n.y > 0 && jacobian > 0)
        }
    }

    // MARK: World

    @Test func waterNodeFindsBodiesByShapeAndPriority() {
        let world = World()
        let lake = world.spawn(Transform(position: Vec3(0, 2, 0)), WaterBody(profile: "preset:pond", shape: .box, size: Vec2(10, 20)))
        let river = world.spawn(Transform(), WaterBody(profile: "preset:river", shape: .river, width: 4,
                                                      points: [Vec3(-20, 5, 0), Vec3(0, 3, 0), Vec3(20, 1, 0)], flowSpeed: 2, priority: 1))
        world.propagateTransforms()
        world.water.clock = { 0 }
        // Inside the box, away from the river.
        let a = world.water.sample(at: Vec3(3, 0, 8))
        #expect(a?.entity == lake && a?.flow == .zero && abs((a?.height ?? 0) - 2) < 0.2)
        #expect(world.water.sample(at: Vec3(6, 0, 0))?.entity == river, "the river has priority over the lake")
        #expect(world.water.sample(at: Vec3(30, 0, 30)) == nil)
        // On the river: the centerline's height and the flow downstream.
        let r = world.water.sample(at: Vec3(-10, 0, 1))
        #expect(r?.entity == river)
        #expect(abs((r?.height ?? 0) - 4) < 0.2)
        #expect((r?.flow.x ?? 0) > 1.9 && abs(r?.flow.z ?? 1) < 1e-4)
        #expect(world.water.sample(at: Vec3(-10, 0, 2.5)) == nil, "outside the river's width (and the lake)")
        // An ocean covers everything else; editing a body is picked up.
        world.spawn(Transform(position: Vec3(0, -1, 0)), WaterBody(profile: "preset:ocean", shape: .ocean, priority: -1))
        #expect(world.water.sample(at: Vec3(500, 0, 500)) != nil)
        world.modify(WaterBody.self, for: lake) { $0.size = Vec2(2, 2) }
        #expect(world.water.sample(at: Vec3(3, 0, 8))?.entity != lake)
        #expect(world.water.depth(at: Vec3(500, -3, 500)).map { $0 > 0 } == true)
    }

    // MARK: Buoyancy

    static func floatingWorld(density: Float, profile: String = "preset:pond", shape: WaterBody.Shape = .box,
                              points: [Vec3] = []) -> (World, Entity, PhysicsWorld) {
        let world = World()
        world.spawn(Transform(), WaterBody(profile: profile, shape: shape, size: Vec2(200, 200), width: 20, points: points, flowSpeed: 2))
        let physics = PhysicsWorld()
        world.addPhysics(physics)
        let crate = world.spawn(Transform(position: Vec3(0, 1, 0)), Collider(.box(halfExtents: Vec3(0.5, 0.5, 0.5)), density: density),
                                RigidBody(), Buoyancy())
        world.water.clock = { 0 }
        world.propagateTransforms()
        return (world, crate, physics)
    }

    @Test func buoyancyFloatsLightBodiesAtTheirDensityAndSinksHeavyOnes() throws {
        // A 1 m cube at 500 kg/m³ in still fresh water settles half under: its center at the surface.
        let (world, crate, physics) = Self.floatingWorld(density: 500)
        for _ in 0..<600 { world.update(dt: 1.0 / 60) }
        let y = try #require(world.get(Transform.self, for: crate)).position.y
        #expect(abs(y) < 0.08, "a half-dense cube floats half under, center at \(y)")
        let state = try #require(physics.buoyancy(of: crate))
        #expect(abs(state.submerged - 0.5) < 0.1)
        #expect(abs(physics.linearVelocity(of: try #require(physics.body(for: crate))).y) < 0.05, "drag settled it")
        // At 2000 kg/m³ it sinks.
        let (heavy, rock, _) = Self.floatingWorld(density: 2000)
        for _ in 0..<240 { heavy.update(dt: 1.0 / 60) }
        #expect(try #require(heavy.get(Transform.self, for: rock)).position.y < -3)
        // At 250 kg/m³ it rides higher than at 500.
        let (light, cork, _) = Self.floatingWorld(density: 250)
        for _ in 0..<600 { light.update(dt: 1.0 / 60) }
        #expect(try #require(light.get(Transform.self, for: cork)).position.y > 0.15)
    }

    @Test func buoyantBodiesRideTheWavesAndDriftWithARiver() throws {
        // On the ocean the crate follows the CPU height of the waves under it.
        let (sea, crate, _) = Self.floatingWorld(density: 400, profile: "preset:ocean", shape: .ocean)
        var t: Float = 0
        sea.water.clock = { t }
        var heights: [Float] = []
        for i in 0..<900 {
            t = Float(i) / 60
            sea.update(dt: 1.0 / 60)
            if i > 300, i % 30 == 0 { heights.append(try #require(sea.get(Transform.self, for: crate)).position.y) }
        }
        let range = (heights.max() ?? 0) - (heights.min() ?? 0)
        #expect(range > 0.2, "the crate bobs with the swell (range \(range) m)")
        let last = try #require(sea.get(Transform.self, for: crate)).position
        let surface = try #require(sea.water.height(at: last))
        #expect(abs(last.y - surface) < 0.6, "it stays on the surface (\(last.y) vs \(surface))")
        // A river carries it downstream (+x) at about its flow speed.
        let (river, log, _) = Self.floatingWorld(density: 500, profile: "preset:river", shape: .river,
                                                  points: [Vec3(-100, 0, 0), Vec3(100, 0, 0)])
        for _ in 0..<300 { river.update(dt: 1.0 / 60) }
        let p = try #require(river.get(Transform.self, for: log)).position
        #expect(p.x > 4 && p.x < 12, "drifted \(p.x) m in 5 s at 2 m/s")
        #expect(abs(p.z) < 0.5)
    }

    // MARK: Meshes

    @Test func waterMeshesCoverTheirShapes() {
        let (box, boxIndices) = WaterMeshBuilder.box(size: Vec2(10, 4), cell: 1)
        #expect(box.count == 11 * 5 && boxIndices.count == 10 * 4 * 6)
        #expect(box.map(\.position.x).min() == -5 && box.map(\.position.z).max() == 2)
        let (ocean, oceanIndices) = WaterMeshBuilder.ocean()
        #expect(ocean.map { length($0.position) }.max()! >= 20_000)
        #expect(oceanIndices.allSatisfy { Int($0) < ocean.count })
        let (river, riverIndices) = WaterMeshBuilder.river(points: [Vec3(0, 1, 0), Vec3(10, 0, 0)], width: 4, speed: 3)
        #expect(!river.isEmpty && riverIndices.allSatisfy { Int($0) < river.count })
        // Flow downstream, fastest mid-stream.
        #expect(river.allSatisfy { $0.extra.x > 0 && abs($0.extra.y) < 1e-5 })
        #expect(river.map(\.extra.x).max()! <= 3.0001 && river.map(\.extra.x).min()! < 2)
        #expect(river.map(\.position.z).max()! <= 2.0001)
    }

    // MARK: GPU

    /// A camera above a pond box (half the view) next to a grey floor.
    static func gpuWorld(water: Bool) -> (World, Entity) {
        let world = World()
        world.spawn(Transform(rotation: .lookRotation(forward: normalize(Vec3(-0.3, -1, -0.2)))), DirectionalLight(intensity: 1))
        world.spawn(SceneEnvironment(ambientIntensity: 0.3, fogDensity: 0))
        let camera = world.spawn(Transform.looking(from: Vec3(0, 6, 6), at: Vec3(0, 0, 0)),
                    Camera(fovY: 60 * .pi / 180, near: 0.1, far: 200, clearColor: Vec4(0.5, 0.6, 0.7, 1)))
        var floor = MeshRenderer(mesh: .cube)
        floor.tint = Vec3(0.25, 0.25, 0.25)
        world.spawn(Transform(position: Vec3(0, -3.5, 0), scale: Vec3(40, 1, 40)), floor)
        if water {
            world.spawn(Transform(position: Vec3(-10, 0, 0)), WaterBody(profile: "preset:lake", shape: .box, size: Vec2(20, 40)))
        }
        world.water.clock = { 3 }
        world.propagateTransforms()
        return (world, camera)
    }

    /// The editor's path (`renderView`): the water is drawn in the scene pass over the left half.
    @Test func viewsDrawTheWaterInThePass() throws {
        try TestDevices.forEachBackend { device, frames in
            var images: [Bool: [UInt8]] = [:]
            for water in [false, true] {
                let (world, camera) = Self.gpuWorld(water: water)
                let renderer = try SceneRenderer(device: device, quality: .high)
                let target = try RenderTarget(device: device, width: 96, height: 64, multisampled: false)
                let view = try #require(SceneView(camera: camera, in: world, aspect: target.aspectRatio))
                var pixels: [UInt8]?
                for _ in 0..<2 {
                    try frames.run { frame in
                        renderer.beginViews(world: world, frame: frame, shadowFocus: view)
                        renderer.renderView(view, into: target, frame: frame)
                        device.readBack(target.gpu) { pixels = $0.pixels }
                    }
                }
                device.waitIdle()
                #expect(renderer.waterDrewForward == water, "\(device.backend)")
                images[water] = try #require(pixels)
            }
            let dry = try #require(images[false]), wet = try #require(images[true])
            func changed(_ columns: Range<Int>) -> Int {
                var n = 0
                for y in 32..<64 {
                    for x in columns {
                        let i = (y * 96 + x) * 4
                        if abs(Int(dry[i]) - Int(wet[i])) + abs(Int(dry[i + 2]) - Int(wet[i + 2])) > 20 { n += 1 }
                    }
                }
                return n
            }
            #expect(changed(4..<40) > 32 * 30, "\(device.backend): the water covers the left of the floor")
            #expect(changed(60..<96) == 0, "\(device.backend): the right half is dry")
        }
    }

    /// The game path (`prepare` with a post-processor): the water's depth and info passes run
    /// before the screen pass (the info target marks the body on the left half) and the
    /// composite pass is chained into the scene effects.
    @Test func gameCameraRendersTheWaterPasses() throws {
        try TestDevices.forEachBackend { device, frames in
            let (world, _) = Self.gpuWorld(water: true)
            let host = try PostFXGPUTestsHost(device: device)
            let renderer = try SceneRenderer(device: device, quality: .high)
            let scene = try device.makeRenderTarget(RenderTargetDescriptor(width: 96, height: 64, multisampled: false))
            var info: [UInt8]?
            for _ in 0..<2 {
                try frames.run { frame in
                    renderer.prepare(world: world, engine: host)
                    renderer.renderShadows(frame: frame)
                    frame.renderPass(into: scene, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                    if let target = renderer.waterState.infoTarget { device.readBack(target) { info = $0.pixels } }
                }
            }
            device.waitIdle()
            #expect(renderer.waterBodies.count == 1)
            #expect(!renderer.waterDrewForward, "the post pass draws the main view")
            #expect(host.postProcessor?.sceneEffect != nil)
            let pixels = try #require(info)
            func body(_ x: Int, _ y: Int) -> Int { Int((Float(pixels[(y * 96 + x) * 4 + 3]) / 255 * 4).rounded()) - 1 }
            #expect(body(10, 50) == 0, "\(device.backend): the left is water")
            #expect(body(85, 50) == -1, "\(device.backend): the right isn't")
            // The composite runs over a scene image of the render size.
            try frames.run { frame in
                renderer.prepare(world: world, engine: host)
                renderer.renderShadows(frame: frame)
                frame.renderPass(into: scene, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                _ = host.postProcessor?.sceneEffect?(scene.texture)
            }
            device.waitIdle()
            #expect(renderer.waterComposited, "\(device.backend)")
        }
    }
}
