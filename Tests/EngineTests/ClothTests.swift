import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EnginePhysics
@testable import EngineAssets
@testable import EngineMeshBuild

// Cloth (Roadmap 6A): the `.cloth` format and presets, the XPBD solver (stability at the fixed
// step, determinism, tethers, collisions, wind), the mesh binding (welding, pins, skinning,
// normals), the system (runtime meshes updated in place, job-system independence), the importer
// and the Character Builder hook.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("ClothTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "Cloth")
}

/// A flag's simulation in world space: the preset's sheet placed at `origin`.
private func flagSimulation(_ profile: ClothProfile = ClothProfile.preset("flag")!, origin: Vec3 = Vec3(0, 3, 0)) -> (ClothSimulation, ClothBinding) {
    let binding = ClothBinding(geometry: ClothGarment.mesh(profile)!, profile: profile)
    return (binding.simulation(ClothParameters(profile), model: Mat4.translation(origin)), binding)
}

private func allFinite(_ points: [Vec3]) -> Bool { points.allSatisfy { $0.x.isFinite && $0.y.isFinite && $0.z.isFinite } }

@Suite struct ClothTests {
    // MARK: File format

    @Test func cloth6AProfileDecodesDefaultsAndPresets() throws {
        let empty = try ClothProfile.decode(Data("{}".utf8))
        #expect(empty == ClothProfile())
        let one = try ClothProfile.decode(Data(#"{"shape": "skirt", "segments": 12, "floor": 0}"#.utf8))
        #expect(one.shape == .skirt && one.segments == SIMD2(12, 12) && one.floor == 0)
        for name in ClothProfile.presetNames {
            let preset = try #require(ClothProfile.preset(name))
            #expect(preset.validationWarnings().isEmpty, "\(name): \(preset.validationWarnings())")
            #expect(try ClothProfile.decode(preset.fileData()) == preset)
            #expect(!ClothProfile.presetSummary(name).isEmpty)
        }
        let bad = ClothProfile(segments: SIMD2(0, 200), pin: .paint, stretch: 2, substeps: 0, colliders: [ClothColliderShape(radius: 0)])
        let warnings = bad.validationWarnings().joined(separator: "\n")
        #expect(warnings.contains("segments") && warnings.contains("stretch") && warnings.contains("substeps"))
        #expect(warnings.contains("pin 'paint'") && warnings.contains("colliders[0]"))
    }

    // MARK: Solver

    @Test func cloth6ASolverIsStableAtTheFixedStepInAStorm() {
        var (simulation, binding) = flagSimulation()
        let pins = binding.pinned.enumerated().filter(\.element).map(\.offset)
        let held = pins.map { simulation.positions[$0] }
        let storm = ClothWind(velocity: Vec3(1, 0, 0.3) * 2.5 * ClothWind.speedPerStrength, gustiness: 1)
        let dt: Float = 1.0 / 60
        var worstStretch: Float = 0, meanStretch: Float = 0
        let steps = 300
        for step in 0..<steps {
            simulation.step(dt: dt, wind: storm, time: Double(step) * Double(dt))
            worstStretch = max(worstStretch, simulation.maxStretch)
            meanStretch += simulation.maxStretch / Float(steps)
        }
        #expect(allFinite(simulation.positions) && simulation.recoveries == 0)
        // The longest edge: the free corner whips in the gusts, but no edge runs away.
        #expect(meanStretch < 1.15, "edges stay near their length in a storm (mean of the longest \(meanStretch))")
        #expect(worstStretch < 1.5, "worst \(worstStretch)")
        #expect(pins.map { simulation.positions[$0] } == held, "pinned particles stay put")
        // The flag streams downwind: its free edge is well to +X of the pole.
        let tip = simulation.positions.map(\.x).max() ?? 0
        #expect(tip > 1.2)
        // Every speed stays sane.
        #expect(simulation.velocities.allSatisfy { length($0) < 61 })
    }

    @Test func cloth6ASolverIsDeterministic() {
        let wind = ClothWind(velocity: Vec3(6, 0, 2), gustiness: 0.6)
        let colliders: [ClothCollider] = [.sphere(center: Vec3(0.8, 2.5, 0.2), radius: 0.3), .capsule(a: Vec3(0.2, 2, -0.3), b: Vec3(1, 2, 0.3), radius: 0.1)]
        func run() -> [Vec3] {
            var profile = ClothProfile.preset("flag")!
            profile.selfCollision = true
            var (simulation, _) = flagSimulation(profile)
            for step in 0..<40 { simulation.step(dt: 1.0 / 60, colliders: colliders, wind: wind, time: Double(step) / 60) }
            return simulation.positions
        }
        let a = run(), b = run()
        #expect(a == b, "the same inputs give the same bits")
    }

    @Test func cloth6ATethersHoldALongBannerAndItSettles() {
        var profile = ClothProfile.preset("banner")!
        profile.stretch = 0.3  // stretchy edges: only the tethers keep the length
        profile.substeps = 2
        var (simulation, _) = flagSimulation(profile)
        for _ in 0..<360 { simulation.step(dt: 1.0 / 60) }
        let lowest = simulation.positions.map(\.y).min() ?? 0
        let drop = 3 - lowest
        #expect(drop <= profile.size.y * profile.tether + 0.02, "the hem hangs no lower than tether allows (\(drop) m)")
        #expect(simulation.kineticEnergy < 0.01, "it settles (\(simulation.kineticEnergy) J)")
        #expect(simulation.constraintCounts.tethers > 0 && simulation.constraintCounts.bend > 0)
    }

    @Test func cloth6ACollidesWithSpheresCapsulesAndAFloor() {
        // A free sheet falling onto a sphere and a capsule above a floor.
        var profile = ClothProfile(shape: .panel, size: Vec2(1.2, 1.2), segments: SIMD2(16, 16), pin: .none, thickness: 0.01)
        profile.floor = 0
        let sheet = ClothGarment.mesh(profile)!
        let binding = ClothBinding(geometry: sheet, profile: profile)
        // Lay the sheet flat: rotate its XY plane into XZ, centered above the sphere.
        let model = Mat4.translation(Vec3(-0.6, 1.2, -0.6)) * Mat4.rotation(angle: -.pi / 2, axis: Vec3(1, 0, 0))
        var simulation = binding.simulation(ClothParameters(profile), model: model)
        #expect(!binding.pinned.contains(true))
        let sphere = ClothCollider.sphere(center: Vec3(0, 0.6, 0), radius: 0.3)
        let capsule = ClothCollider.capsule(a: Vec3(-0.5, 0.3, 0.4), b: Vec3(0.5, 0.3, 0.4), radius: 0.08)
        let floor = ClothCollider.plane(point: .zero, normal: Vec3(0, 1, 0))
        for step in 0..<180 { simulation.step(dt: 1.0 / 60, colliders: [sphere, capsule, floor], time: Double(step) / 60) }
        for p in simulation.positions {
            #expect(length(p - Vec3(0, 0.6, 0)) >= 0.3 + 0.0099)
            #expect(p.y >= 0.0099)
        }
        // It drapes: the middle rests on the sphere's top, the corners hang lower.
        let top = simulation.positions.map(\.y).max() ?? 0
        #expect(abs(top - 0.91) < 0.03, "draped over the sphere (top \(top))")
    }

    @Test func cloth6APinsFollowTheirTargetsAndMaxDistanceHolds() {
        var profile = ClothProfile.preset("skirt")!
        profile.maxDistance = 0.05
        let (_, binding) = flagSimulation(profile)
        var simulation = binding.simulation(ClothParameters(profile))
        var targets = binding.targets(model: .identity, joints: nil)
        for step in 0..<60 {
            let previous = targets
            targets = binding.targets(model: Mat4.translation(Vec3(Float(step) * 0.02, 0, 0)), joints: nil)
            simulation.step(dt: 1.0 / 60, targets: targets, previousTargets: previous)
        }
        for i in 0..<binding.particleCount {
            if binding.pinned[i] { #expect(simulation.positions[i] == targets[i]) }
            #expect(length(simulation.positions[i] - targets[i]) <= 0.0501)
        }
    }

    // MARK: Binding and skinning

    @Test func cloth6ABindingWeldsSeamsSkinsTargetsAndWritesNormals() {
        let profile = ClothProfile.preset("skirt")!
        let segments = profile.clampedSegments
        let skirt = ClothGarment.mesh(profile, skinJoint: 1)!
        #expect(skirt.vertices.count == (segments.x + 1) * (segments.y + 1))
        let binding = ClothBinding(geometry: skirt, profile: profile)
        #expect(binding.particleCount == segments.x * (segments.y + 1), "the seam's two columns are one")
        #expect(binding.pinned.filter { $0 }.count >= segments.x, "the waist is pinned")
        #expect(binding.jointCount == 2)
        // Joint 1 moved up and turned: every target follows it.
        let joint = Mat4.translation(Vec3(0, 0.5, 0)) * Mat4.rotation(angle: 0.4, axis: Vec3(0, 1, 0))
        let targets = binding.targets(model: Mat4.translation(Vec3(2, 0, 0)), joints: [.identity, joint])
        for i in 0..<binding.particleCount {
            let p = joint * Vec4(binding.rest[i], 1)
            #expect(length(targets[i] - (Vec3(p.x, p.y, p.z) + Vec3(2, 0, 0))) < 1e-4)
        }
        // Writing back: positions in mesh space, unit normals pointing out of the cone, seams shared.
        var vertices = skirt.vertices
        binding.write(targets, inverseModel: Mat4.translation(Vec3(-2, 0, 0)), into: &vertices)
        for (v, vertex) in vertices.enumerated() {
            #expect(abs(length(vertex.normal) - 1) < 1e-3)
            let outward = Vec3(vertex.position.x, 0, vertex.position.z)
            let rest = Vec3(skirt.vertices[v].position.x, 0, skirt.vertices[v].position.z)
            if length(rest) > 0.05 { #expect(dot(vertex.normal, normalize(outward)) > 0.5) }
            #expect(abs(dot(Vec3(vertex.tangent.x, vertex.tangent.y, vertex.tangent.z), vertex.normal)) < 1e-3)
        }
        let first = vertices[0], seam = vertices[segments.x]
        #expect(first.position == seam.position && first.normal == seam.normal)
    }

    @MainActor @Test func cloth6ARuntimeMeshesUpdateVerticesInPlace() {
        let meshes = RuntimeMeshes()
        let sheet = ClothGarment.mesh(ClothProfile())!
        meshes.setMesh(sheet, key: "sheet")
        let revision = meshes.revision
        var moved = sheet.vertices
        moved[0].position.y += 1
        #expect(meshes.updateVertices(moved, key: "sheet"))
        #expect(meshes.revision == revision, "no new registration")
        #expect(meshes.vertexChanges(since: 0, meshesSince: revision).map(\.0) == ["sheet"])
        #expect(meshes.vertexChanges(since: meshes.vertexRevision, meshesSince: revision).isEmpty)
        #expect(!meshes.updateVertices(Array(moved.prefix(3)), key: "sheet"), "a different count needs setMesh")
        #expect(!meshes.updateVertices(moved, key: "missing"))
    }

    // MARK: System

    @MainActor private func flagWorld(jobs: JobSystem) -> (World, ClothSystem, Entity) {
        let world = World()
        let sheet = ClothGarment.mesh(ClothProfile.preset("flag")!)!
        world.runtimeMeshes.setMesh(sheet, key: "flag")
        var environment = SceneEnvironment()
        environment.wind = Wind(direction: Vec3(1, 0, 0.2), strength: 1, gustiness: 0.5)
        world.spawn(Transform(), environment)
        let pole = world.spawn(Transform(position: Vec3(0, 0.9, 0.3)), CharacterController(radius: 0.3, height: 1.8))
        _ = pole
        var flags: [Entity] = []
        for i in 0..<6 {
            flags.append(world.spawn(Transform(position: Vec3(Float(i) * 2, 3, 0)),
                                     MeshRenderer(mesh: MeshHandle("flag"), material: .default), Cloth(cloth: "preset:flag")))
        }
        world.propagateTransforms()
        return (world, ClothSystem(jobs: jobs), flags[0])
    }

    @MainActor @Test func cloth6ASystemStepsInParallelThePublishedMeshAndIsThreadIndependent() throws {
        func run(_ jobs: JobSystem) throws -> [MeshVertex] {
            let (world, system, flag) = flagWorld(jobs: jobs)
            for _ in 0..<45 { system.step(world, steps: 1, dt: 1.0 / 60) }
            let cloth = try #require(world.get(Cloth.self, for: flag))
            #expect(!cloth.simulatedMesh.isEmpty && system.simulatedCount == 6)
            return try #require(world.runtimeMeshes.mesh(cloth.simulatedMesh)).vertices
        }
        let one = JobSystem(threadCount: 1), four = JobSystem(threadCount: 4)
        defer { one.shutdown(); four.shutdown() }
        let a = try run(one), b = try run(four)
        #expect(a == b, "the job system's thread count doesn't change the cloth")
        // The vertices moved (wind), the mesh is updated in place, not registered again.
        let rest = ClothGarment.mesh(ClothProfile.preset("flag")!)!.vertices
        #expect(zip(a, rest).contains { length($0.position - $1.position) > 0.1 })
        let (world, system, flag) = flagWorld(jobs: one)
        system.step(world, steps: 1, dt: 1.0 / 60)
        let revision = world.runtimeMeshes.revision, vertexRevision = world.runtimeMeshes.vertexRevision
        system.step(world, steps: 2, dt: 1.0 / 60)
        #expect(world.runtimeMeshes.revision == revision && world.runtimeMeshes.vertexRevision > vertexRevision)
        #expect(system.simulation(of: flag)?.steps == 3)
        // Not simulating: the entity draws its own mesh again.
        world.modify(Cloth.self, for: flag) { $0.isSimulating = false }
        system.step(world, steps: 1, dt: 1.0 / 60)
        #expect(world.get(Cloth.self, for: flag)?.simulatedMesh == "")
        // Saved scenes don't carry the runtime mesh key.
        let json = try AssetJSON.encode(Cloth(cloth: "preset:cape"))
        #expect(!String(decoding: json, as: UTF8.self).contains("simulatedMesh"))
    }

    @MainActor @Test func cloth6AWorldSystemRunsAtTheFixedStep() throws {
        let (world, _, flag) = flagWorld(jobs: .shared)
        let system = world.addClothSimulation(assets: { nil })
        // The cloth steps exactly as many fixed steps as the world takes, whatever the frame rate.
        var fixedSteps = 0
        for dt in [1.0 / 30, 1.0 / 240, 1.0 / 60, 1.0 / 144, 1.0 / 20] {
            world.update(dt: dt)
            fixedSteps += world.time.fixedStepsThisFrame
            #expect(system.simulation(of: flag)?.steps == fixedSteps)
        }
        #expect(fixedSteps >= 6)
        #expect(world.systemNames(in: .renderPrep).contains(ClothSystem.systemName))
    }

    // MARK: Importer and the Character Builder hook

    @MainActor @Test func cloth6AImportsAPreviewAndFitsACapeToACharacter() throws {
        SkeletalAnimation.registerComponents()
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let flag = try database.createCloth(ClothProfile.preset("flag")!, at: "Cloth/flag.cloth")
        let record = try #require(database.record(flag))
        #expect(record.importer == "cloth" && record.importError == nil)
        #expect(record.objects.contains { $0.id == ClothResolver.meshSubAsset } && record.objects.contains { $0.id == ClothResolver.materialSubAsset })
        #expect(database.cloth(of: flag) == ClothProfile.preset("flag"))
        #expect(ClothResolver.profile("Assets/Cloth/flag.cloth", assets: database) == ClothProfile.preset("flag"))
        #expect(ClothResolver.profile("preset:banner", assets: nil) == ClothProfile.preset("banner"))
        let world = World()
        let flagPrefab = try #require(database.prefab(AssetReference(flag)))
        world.instantiate(flagPrefab)
        var clothEntities: [Entity] = []
        world.query(Cloth.self) { entity, _ in clothEntities.append(entity) }
        #expect(clothEntities.count == 1)
        // The preview's cloth simulates with the asset's mesh.
        world.propagateTransforms()
        let system = ClothSystem(profiles: { ClothResolver.profile($0, assets: database) },
                                 meshes: { AssetReference($0).flatMap { database.mesh($0) } })
        system.step(world, steps: 1, dt: 1.0 / 60)
        #expect(system.simulatedCount == 1)

        // A cape on a character: a skinned sheet behind the back, a Cloth with colliders on its bones.
        try database.createCloth(ClothProfile.preset("cape")!, at: "Cloth/cape.cloth")
        var character = CharacterBuild(template: .humanoid)
        character.style = .toy
        let id = try database.createCharacter(character, at: "hero.character")
        character.cloth = ["cape": "Cloth/cape.cloth", "bad": "Cloth/missing.cloth"]
        let warnings = try database.writeCharacter(character, to: id)
        #expect(warnings.contains { $0.contains("cloth[bad]") }, "\(warnings)")
        let hero = try #require(database.record(id))
        #expect(hero.importError == nil && hero.objects.contains { $0.id == "mesh/cloth cape" })
        #expect(database.character(of: id)?.cloth == character.cloth)
        let characterWorld = World()
        let heroPrefab = try #require(database.prefab(AssetReference(id)))
        let root = try #require(characterWorld.instantiate(heroPrefab).first)
        characterWorld.propagateTransforms()
        var capes: [(Entity, Cloth)] = []
        characterWorld.query(Cloth.self) { entity, cloth in capes.append((entity, cloth)) }
        let (cape, cloth) = try #require(capes.first)
        #expect(capes.count == 1 && characterWorld.get(Name.self, for: cape)?.value == "Cloth Cape")
        #expect(characterWorld.parent(of: cape) == root)
        #expect(!cloth.colliders.isEmpty)
        let boneNames = Set(cloth.colliders.compactMap { characterWorld.get(Name.self, for: $0.entity)?.value })
        #expect(boneNames.contains("chest") && boneNames.contains("upperLeg.L"), "colliders ride the bones (\(boneNames))")
        let skin = try #require(characterWorld.get(Skin.self, for: cape))
        #expect(skin.joints.count == character.rig.bones.count)
        // Simulated, the cape hangs behind the body and stays out of the torso.
        let characterSystem = ClothSystem(profiles: { ClothResolver.profile($0, assets: database) },
                                          meshes: { AssetReference($0).flatMap { database.mesh($0) } })
        for _ in 0..<120 { characterSystem.step(characterWorld, steps: 1, dt: 1.0 / 60) }
        let simulation = try #require(characterSystem.simulation(of: cape))
        #expect(allFinite(simulation.positions))
        let chest = character.rig.bones[character.rig.index(of: "chest")!].position
        #expect(simulation.positions.allSatisfy { $0.z < chest.z + 0.05 }, "behind the back")
        #expect((simulation.positions.map(\.y).min() ?? 0) < chest.y - 0.6, "hanging down")
    }
}


