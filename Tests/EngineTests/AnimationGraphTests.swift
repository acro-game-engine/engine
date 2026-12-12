import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineRendering

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("AnimationGraphTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "Graphs")
}

/// A clip moving target 0 along x from `from` to `to` over one second.
private func slide(_ from: Float, _ to: Float) -> AnimationClip {
    AnimationClip(name: "slide", channels: [AnimationChannel(target: 0, path: .translation,
                                                            sampler: AnimationSampler(times: [0, 1], values: [from, 0, 0, to, 0, 0]))])
}

private func locomotion() -> AnimationGraph {
    AnimationGraph(
        parameters: [AnimationGraphParameter(name: "speed"), AnimationGraphParameter(name: "jump", type: .trigger),
                     AnimationGraphParameter(name: "grounded", type: .bool, defaultValue: 1)],
        states: [AnimationGraphState(name: "Idle", clip: "idle"),
                 AnimationGraphState(name: "Move", blend: AnimationGraphBlend(parameter: "speed", clips: [
                    AnimationGraphBlendClip(clip: "walk", position: 1), AnimationGraphBlendClip(clip: "run", position: 3)])),
                 AnimationGraphState(name: "Jump", clip: "idle", loops: false)],
        transitions: [AnimationGraphTransition(from: "Idle", to: "Move", conditions: [AnimationGraphCondition(parameter: "speed", test: .greater, value: 0.5)], duration: 0),
                      AnimationGraphTransition(from: nil, to: "Jump", conditions: [AnimationGraphCondition(parameter: "jump", test: .triggered)], duration: 0),
                      AnimationGraphTransition(from: "Jump", to: "Idle", exitTime: 1, duration: 0)],
        layers: [AnimationGraphLayer(name: "Breathe", clip: "idle", weight: 0.5)],
        initialState: "Idle")
}

@Suite struct AnimationGraphTests {
    @Test func fileRoundTripsAndSparseFilesDecode() throws {
        let graph = locomotion()
        let decoded = try AssetJSON.decoder().decode(AnimationGraph.self, from: graph.fileData())
        #expect(decoded == graph)
        let empty = try AssetJSON.decoder().decode(AnimationGraph.self, from: Data("{}".utf8))
        #expect(empty == AnimationGraph())
        let sparse = try AssetJSON.decoder().decode(AnimationGraph.self, from: Data("""
            {"parameters": [{"name": "on", "type": "bool", "default": true}],
             "states": [{"name": "A", "clip": "a"}, {"name": "B"}],
             "transitions": [{"from": "*", "to": "B", "conditions": [{"parameter": "on", "test": "isTrue"}]}]}
            """.utf8))
        #expect(sparse.parameters[0].defaultValue == 1 && sparse.states[1].loops && sparse.states[1].speed == 1)
        #expect(sparse.transitions[0].isAnyState && sparse.transitions[0].duration == 0.25)
        #expect(AnimationGraphCheck.problems(sparse) == ["state 'B' has no clip"])
    }

    @Test func checkFindsProblems() {
        var graph = locomotion()
        #expect(AnimationGraphCheck.problems(graph).isEmpty)
        graph.transitions.append(AnimationGraphTransition(from: "Idle", to: "Nowhere"))
        graph.transitions.append(AnimationGraphTransition(from: "Move", to: "Idle", conditions: [AnimationGraphCondition(parameter: "jump", test: .greater)]))
        graph.states.append(AnimationGraphState(name: "Idle", clip: "x"))
        graph.initialState = "Missing"
        let problems = AnimationGraphCheck.problems(graph, clipExists: { $0 != "run" })
        #expect(problems.contains("two states are named 'Idle'"))
        #expect(problems.contains("the initial state 'Missing' doesn't exist"))
        #expect(problems.contains { $0.contains("goes to a state that doesn't exist") })
        #expect(problems.contains { $0.contains("never fires") })
        #expect(problems.contains { $0.contains("needs a float parameter, but 'jump' is a trigger") })
        #expect(problems.contains("clip 'run' doesn't exist"))
    }

    @Test func renamesFollowEverywhere() {
        var graph = locomotion()
        graph.renameState("Idle", to: "Rest")
        #expect(graph.initialState == "Rest" && graph.transitions[0].from == "Rest" && graph.transitions[2].to == "Rest")
        graph.renameParameter("speed", to: "velocity")
        #expect(graph.states[1].blend?.parameter == "velocity" && graph.transitions[0].conditions[0].parameter == "velocity")
        graph.removeState("Jump")
        #expect(graph.transitions.count == 1)
        #expect(graph.clipKeys == ["idle", "walk", "run"])
    }

    @MainActor @Test func stateMachineDrivesAnAnimator() {
        let graph = locomotion()
        let machine = graph.stateMachine
        #expect(machine.states.map(\.name) == ["Idle", "Move", "Jump"] && machine.initialState == "Idle")
        #expect(machine.transitions[1].from == nil && machine.transitions[1].conditions == [.triggered("jump")])
        #expect(graph.parameterDefaults["grounded"] == .bool(true) && graph.parameterDefaults["jump"] == .trigger(false))

        let library = AnimationLibrary()
        library.register(slide(0, 0), key: "idle")
        library.register(slide(0, 1), key: "walk")
        library.register(slide(0, 3), key: "run")
        let world = World()
        let target = world.spawn(Transform())
        var animator = Animator(targets: [target], restPose: [Transform()], stateMachine: machine, parameters: graph.parameterDefaults)
        _ = animator.update(dt: 0.1) { library.clip($0) }
        #expect(animator.currentState == "Idle")
        animator.setFloat("speed", 2)
        _ = animator.update(dt: 0.1) { library.clip($0) }
        #expect(animator.currentState == "Move")
        animator.setTrigger("jump")
        _ = animator.update(dt: 0.1) { library.clip($0) }
        #expect(animator.currentState == "Jump")
        #expect(animator.parameters["jump"] == .trigger(false), "the trigger is consumed")

        // Reloading a changed graph keeps the state and parameter values.
        var changed = graph
        changed.states[2].speed = 2
        animator.apply(changed)
        #expect(animator.currentState == "Jump" && animator.float("speed") == 2 && animator.stateMachine.states[2].speed == 2)
        changed.removeState("Jump")
        animator.apply(changed)
        _ = animator.update(dt: 0.01) { library.clip($0) }
        #expect(animator.currentState == "Idle" || animator.currentState == "Move", "a removed state restarts in the initial state")
    }

    @MainActor @Test func importsAndHotReloadsIntoSceneAnimators() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let gltf = project.url(forAssetPath: "rig.gltf")
        try animationClipImportGLTF().write(to: gltf)
        let database = AssetDatabase(project: project)
        database.refresh()
        let model = try #require(database.id(forPath: "rig.gltf"))
        #expect(database.normalizedAssetKey("rig.gltf#animation/Bend") == "asset:\(model)#animation/Bend")
        #expect(database.normalizedAssetKey("someCodeKey") == "someCodeKey")
        #expect(database.animationClipKeys == ["asset:\(model)#animation/Bend"])

        let bend = "asset:\(model)#animation/Bend"
        var graph = AnimationGraph(preview: "asset:\(model)", states: [AnimationGraphState(name: "Bend", clip: bend, loops: false)])
        let id = try database.createAnimationGraph(graph, at: "Anim/rig.animgraph")
        let record = try #require(database.record(id))
        #expect(record.importer == "animgraph" && record.objects.map(\.kind) == [.animationGraph] && record.objects[0].id == "animgraph/rig")
        #expect(database.animationGraph(AssetReference(id)) == graph)
        #expect(database.animationGraph(of: id) == graph)

        let world = World()
        let root = try #require(world.instantiate(database.prefab(AssetReference(model))!).first)
        var animator = Animator(targets: [], restPose: [], stateMachine: AnimationStateMachine(states: []))
        animator.graph = AssetReference(id)
        #expect(animator.isSceneDriven)
        world.add(animator, to: root)
        world.addSceneAnimationSystem(assets: { database })
        world.update(dt: 0.5)
        let playing = try #require(world.get(Animator.self, for: root))
        #expect(playing.currentState == "Bend" && playing.targets.count == 4)

        // Edit the file: a new state and parameter arrive in the playing animator.
        graph.parameters = [AnimationGraphParameter(name: "go", type: .bool)]
        graph.states.append(AnimationGraphState(name: "Hold", clip: bend))
        graph.transitions = [AnimationGraphTransition(from: "Bend", to: "Hold", conditions: [AnimationGraphCondition(parameter: "go", test: .isTrue)], duration: 0)]
        let warnings = try database.writeAnimationGraph(graph, to: id)
        #expect(warnings.isEmpty)
        world.update(dt: 0.1)
        var reloaded = try #require(world.get(Animator.self, for: root))
        #expect(reloaded.stateMachine.states.map(\.name) == ["Bend", "Hold"] && reloaded.bool("go") == false)
        #expect(reloaded.currentState == "Bend", "kept the state it was in")
        reloaded.setBool("go", true)
        world.add(reloaded, to: root)
        world.update(dt: 0.1)
        #expect(world.get(Animator.self, for: root)?.currentState == "Hold")

        // A broken file still imports, with warnings.
        let broken = try database.writeAnimationGraph(AnimationGraph(states: [AnimationGraphState(name: "A")]), to: id)
        #expect(broken == ["state 'A' has no clip"])
    }
}

@Suite struct AnimationGraphBlend2DTests {
    @Test func gradientBandWeights() {
        let cross = [Vec2(0, 0), Vec2(0, 1), Vec2(-1, 0), Vec2(1, 0), Vec2(0, -1)]
        func weights(_ v: Vec2) -> [Float] { AnimationMotion.blendWeights2D(points: cross, value: v) }
        #expect(weights(Vec2(0, 0)) == [1, 0, 0, 0, 0])
        #expect(weights(Vec2(1, 0)) == [0, 0, 0, 1, 0])
        let half = weights(Vec2(0, 0.5))
        #expect(abs(half[0] - 0.5) < 1e-5 && abs(half[1] - 0.5) < 1e-5 && half[2...].allSatisfy { $0 == 0 })
        // Between forward and right: forward, right and the center share; the sum is 1.
        let diagonal = weights(Vec2(0.5, 0.5))
        #expect(abs(diagonal.reduce(0, +) - 1) < 1e-5 && diagonal[1] > 0 && diagonal[3] > 0 && diagonal[2] == 0 && diagonal[4] == 0)
        #expect(abs(diagonal[1] - diagonal[3]) < 1e-5, "symmetric")
        // Far outside: the nearest point takes it all.
        #expect(weights(Vec2(5, 0)) == [0, 0, 0, 1, 0])
        #expect(AnimationMotion.blendWeights2D(points: [Vec2(3, 3)], value: .zero) == [1])
        #expect(AnimationMotion.blendWeights2D(points: [], value: .zero).isEmpty)
        let shared = AnimationMotion.blendWeights2D(points: [Vec2(0, 0), Vec2(0, 0), Vec2(1, 0)], value: Vec2(0, 0))
        #expect(shared == [0.5, 0.5, 0])
    }

    @Test func graphFilesBecome2DBlendSpacesThatPlay() throws {
        let graph = try AssetJSON.decoder().decode(AnimationGraph.self, from: Data("""
            {"parameters": [{"name": "x"}, {"name": "y"}],
             "states": [{"name": "Strafe", "blend": {"parameter": "x", "parameterY": "y", "clips": [
                {"clip": "AnimationGraphBlend2DTests.still", "position": 0, "y": 0},
                {"clip": "AnimationGraphBlend2DTests.right", "position": 1, "y": 0},
                {"clip": "AnimationGraphBlend2DTests.forward", "position": 0, "y": 1}]}}]}
            """.utf8))
        #expect(graph.states[0].blend?.is2D == true && AnimationGraphCheck.problems(graph).isEmpty)
        #expect(try AssetJSON.decoder().decode(AnimationGraph.self, from: graph.fileData()) == graph)
        guard case .blend2D(let x, let y, let entries) = graph.stateMachine.states[0].motion else {
            Issue.record("not a 2D blend space")
            return
        }
        #expect(x == "x" && y == "y" && entries.map(\.y) == [0, 0, 1])
        #expect(graph.stateMachine.states[0].motion.clips.count == 3)

        func hold(_ to: Vec3) -> AnimationClip {
            AnimationClip(name: "hold", channels: [AnimationChannel(target: 0, path: .translation,
                                                                    sampler: AnimationSampler(times: [0, 1], values: [to.x, to.y, to.z, to.x, to.y, to.z]))])
        }
        let clips = ["AnimationGraphBlend2DTests.still": hold(.zero), "AnimationGraphBlend2DTests.right": hold(Vec3(1, 0, 0)),
                     "AnimationGraphBlend2DTests.forward": hold(Vec3(0, 0, 1))]
        var animator = Animator(targets: [.invalid], restPose: [Transform()], stateMachine: graph.stateMachine, parameters: graph.parameterDefaults)
        animator.setFloat("x", 1)
        var pose = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(length(pose.transforms[0].position - Vec3(1, 0, 0)) < 1e-4)
        animator.setFloat("x", 0.5)
        animator.setFloat("y", 0.5)
        pose = animator.update(dt: 0.1) { clips[$0.key] }
        // Gradient bands: at the diagonal's middle all three clips weigh the same.
        #expect(length(pose.transforms[0].position - Vec3(1, 0, 1) / 3) < 1e-4, "\(pose.transforms[0].position)")

        var renamed = graph
        renamed.renameParameter("y", to: "forward")
        #expect(renamed.states[0].blend?.parameterY == "forward")
        var clash = graph
        clash.states[0].blend?.clips[2].position = 1
        clash.states[0].blend?.clips[2].y = 0
        clash.states[0].blend?.parameterY = "missing"
        let problems = AnimationGraphCheck.problems(clash)
        #expect(problems.contains("state 'Strafe''s blend space has two clips at the same point"))
        #expect(problems.contains { $0.contains("'missing', which doesn't exist") })
    }
}

@Suite struct AnimationGraphLayerMaskTests {
    /// Root › spine › arm, plus a leg under the root.
    @MainActor private func rig() -> (World, Entity, [Entity]) {
        let world = World()
        let root = world.spawn(Transform(), Name("Root"))
        let spine = world.spawn(Transform(position: Vec3(0, 1, 0)), Name("mixamorig:Spine"))
        let arm = world.spawn(Transform(position: Vec3(0.3, 0, 0)), Name("Arm"))
        let leg = world.spawn(Transform(position: Vec3(0.1, -1, 0)), Name("Leg"))
        world.setParent(spine, to: root)
        world.setParent(arm, to: spine)
        world.setParent(leg, to: root)
        return (world, root, world.animationRig(of: root).targets)
    }

    /// Every target moved to x = `x` (y and z 0) for the whole clip.
    private func everywhere(_ x: Float) -> AnimationClip {
        AnimationClip(name: "all", channels: (0..<4).map {
            AnimationChannel(target: $0, path: .translation, sampler: AnimationSampler(times: [0, 1], values: [x, 0, 0, x, 0, 0]))
        })
    }

    @Test @MainActor func masksLimitLayersToBoneSubtrees() {
        let (world, root, targets) = rig()
        #expect(targets.count == 4)
        let skeleton = world.animationSkeleton(targets: targets)
        #expect(Animator.maskTargets(["spine"], in: skeleton) == [1, 2], "normalized name, with its subtree")
        #expect(Animator.maskTargets(["Leg", "Nope"], in: skeleton) == [3])

        let rest = world.animationRig(of: root).restPose
        let clips = ["AnimationGraphLayerMaskTests.base": everywhere(0), "AnimationGraphLayerMaskTests.wave": everywhere(2)]
        var animator = Animator(targets: targets, restPose: rest, clip: AnimationClipHandle("AnimationGraphLayerMaskTests.base"))
        animator.layers = [AdditiveAnimationLayer(clip: AnimationClipHandle("AnimationGraphLayerMaskTests.wave"), weight: 0.5,
                                                  blend: .override, mask: ["Spine"])]
        // Unresolved masks touch nothing.
        #expect(animator.needsLayerMasks)
        var pose = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(pose.transforms.map(\.position.x) == [0, 0, 0, 0])
        animator = animator.withLayerMasks(in: world)
        #expect(!animator.needsLayerMasks && animator.layers[0].maskTargets == [1, 2])
        pose = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(pose.transforms.map(\.position.x) == [0, 1, 1, 0], "override at half weight on the spine's subtree only")

        // Additive, masked: the wave's offset from its reference (none: it holds still) adds nothing...
        animator.layers[0].blend = nil
        animator.layers[0].weight = 1
        pose = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(pose.transforms.map(\.position.x) == [0, 0, 0, 0])
        // ...an additive clip that moves does, on the mask only.
        let move = AnimationClip(name: "move", channels: (0..<4).map {
            AnimationChannel(target: $0, path: .translation, sampler: AnimationSampler(times: [0, 1], values: [0, 0, 0, 1, 0, 0]))
        })
        animator.layers[0] = AdditiveAnimationLayer(clip: AnimationClipHandle("move"), time: 0.5, mask: ["Leg"])
        animator = animator.withLayerMasks(in: world)
        pose = animator.update(dt: 0) { $0.key == "move" ? move : clips[$0.key] }
        #expect(pose.transforms.map(\.position.x) == [0, 0, 0, 0.5])
    }

    @Test func graphLayersCarryBlendAndMask() throws {
        let graph = try AssetJSON.decoder().decode(AnimationGraph.self, from: Data("""
            {"layers": [{"name": "Wave", "clip": "wave", "blend": "override", "mask": ["Spine"]}, {"name": "Breathe", "clip": "b"}]}
            """.utf8))
        #expect(graph.layers[0].isOverride && graph.layers[0].mask == ["Spine"] && graph.layers[1].blend == nil)
        let encoded = String(decoding: try graph.fileData(), as: UTF8.self)
        #expect(!encoded.contains("null"))
        #expect(try AssetJSON.decoder().decode(AnimationGraph.self, from: graph.fileData()) == graph)
        let layers = graph.additiveLayers
        #expect(layers[0].blend == .override && layers[0].mask == ["Spine"] && layers[0].maskTargets == nil)
        #expect(layers[1].blend == nil && layers[1].mask == nil)
    }
}

@Suite struct AnimationGraphSubMachineTests {
    /// Idle ⇄ Combat (a sub-machine: Ready → Slash → Ready, Slash exits to Idle when unarmed).
    private func graph() throws -> AnimationGraph {
        try AssetJSON.decoder().decode(AnimationGraph.self, from: Data("""
            {"parameters": [{"name": "armed", "type": "bool"}, {"name": "attack", "type": "trigger"}],
             "states": [{"name": "Idle", "clip": "idle"},
                        {"name": "Combat", "machine": {"initialState": "Ready",
                            "states": [{"name": "Slash", "clip": "slash", "loops": false}, {"name": "Ready", "clip": "ready"}],
                            "transitions": [{"from": "Ready", "to": "Slash", "conditions": [{"parameter": "attack", "test": "triggered"}], "duration": 0},
                                            {"from": "Slash", "to": "Ready", "exitTime": 1, "duration": 0},
                                            {"to": "Idle", "conditions": [{"parameter": "armed", "test": "isFalse"}], "duration": 0}]}}],
             "transitions": [{"from": "Idle", "to": "Combat", "conditions": [{"parameter": "armed", "test": "isTrue"}], "duration": 0}]}
            """.utf8))
    }

    @Test func flattensToPathNamedLeaves() throws {
        let graph = try graph()
        #expect(AnimationGraphCheck.problems(graph).isEmpty)
        #expect(try AssetJSON.decoder().decode(AnimationGraph.self, from: graph.fileData()) == graph)
        #expect(graph.clipKeys == ["idle", "slash", "ready"] && graph.machinePaths == [["Combat"]])
        let flat = graph.flattened()
        #expect(flat.states.map(\.name) == ["Idle", "Combat/Slash", "Combat/Ready"] && flat.initialState == "Idle")
        #expect(flat.transitions.map { "\($0.from ?? "*")>\($0.to)" } == [
            "Idle>Combat/Ready",                                 // into the machine: its initial state
            "Combat/Ready>Combat/Slash", "Combat/Slash>Combat/Ready",
            "Combat/Slash>Idle", "Combat/Ready>Idle",           // the machine's Any State: each state inside
        ])

        // Levels read and write back.
        var level = try #require(graph.level(at: ["Combat"]))
        #expect(level.states.map(\.name) == ["Slash", "Ready"] && level.parameters == graph.parameters)
        level.states.append(AnimationGraphState(name: "Block", clip: "block"))
        level.parameters.append(AnimationGraphParameter(name: "x"))
        let written = try #require(graph.replacingLevel(at: ["Combat"], with: level))
        #expect(written.state(atPath: ["Combat", "Block"])?.clip == "block" && written.parameter(named: "x") != nil)
        #expect(graph.level(at: ["Idle"]) == nil && graph.replacingLevel(at: ["Nope"], with: level) == nil)

        var renamed = graph
        renamed.renameParameter("armed", to: "hasWeapon")
        #expect(renamed.level(at: ["Combat"])?.transitions[2].conditions[0].parameter == "hasWeapon")
    }

    @Test func checksLookInsideMachines() throws {
        var graph = try graph()
        var level = try #require(graph.level(at: ["Combat"]))
        level.transitions.append(AnimationGraphTransition(from: "Ready", to: "Nowhere", exitTime: 1))
        level.initialState = "Gone"
        graph = try #require(graph.replacingLevel(at: ["Combat"], with: level))
        let problems = AnimationGraphCheck.problems(graph)
        #expect(problems.contains("the initial state 'Gone' in 'Combat' doesn't exist"))
        #expect(problems.contains("transition 4 in 'Combat' (Ready → Nowhere) goes to a state that doesn't exist"))
    }

    @Test func animatorPlaysThroughTheSubMachine() throws {
        let graph = try graph()
        func hold(_ x: Float) -> AnimationClip {
            AnimationClip(name: "c", channels: [AnimationChannel(target: 0, path: .translation, sampler: AnimationSampler(times: [0, 1], values: [x, 0, 0, x, 0, 0]))])
        }
        let clips = ["idle": hold(0), "ready": hold(1), "slash": hold(2)]
        var animator = Animator(targets: [.invalid], restPose: [Transform()], stateMachine: graph.stateMachine, parameters: graph.parameterDefaults)
        _ = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(animator.currentState == "Idle")
        animator.setBool("armed", true)
        _ = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(animator.currentState == "Combat/Ready")
        animator.setTrigger("attack")
        let pose = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(animator.currentState == "Combat/Slash")
        _ = pose
        _ = animator.update(dt: 1.1) { clips[$0.key] }
        #expect(animator.currentState == "Combat/Ready", "exit time back inside the machine")
        animator.setBool("armed", false)
        _ = animator.update(dt: 0.1) { clips[$0.key] }
        #expect(animator.currentState == "Idle", "the machine's Any State transition leaves it")
    }
}

// MARK: Facial expressions (Roadmap 8C)

/// A character with a `Face` and one mesh whose blend shapes use other names than the standard ones.
@MainActor
private func faceRig(_ world: World, face: Face = Face(autoBlink: false)) -> (root: Entity, mesh: Entity) {
    let root = world.spawn(Transform(), Name("Hero"), face)
    var shapes = BlendShapes()
    shapes.names = ["Smile_L", "Smile_R", "blendShape1.jawOpen", "eyeBlink_L", "eyeBlink_R", "viseme_O", "browInnerUp"]
    let mesh = world.spawn(Transform(), Name("Head"), shapes)
    world.setParent(mesh, to: root)
    return (root, mesh)
}

extension AnimationGraphTests {
    @MainActor @Test func face8CExpressionsCrossfadeAndMatchTheModelsShapeNames() throws {
        let world = World()
        let (root, mesh) = faceRig(world)
        let faces = FaceSystem()
        faces.update(world, dt: 0)
        #expect(world.get(BlendShapes.self, for: mesh)?.faceWeights == [:], "neutral shows nothing")

        world.modify(Face.self, for: root) { $0.expression = "smile"; $0.blendTime = 0.4 }
        faces.update(world, dt: 0.2)
        // Halfway through the eased fade: half of the preset's 0.9, on the model's own names.
        var weights = try #require(world.get(BlendShapes.self, for: mesh)?.faceWeights)
        #expect(abs((weights["Smile_L"] ?? 0) - 0.45) < 1e-4 && abs((weights["Smile_R"] ?? 0) - 0.45) < 1e-4)
        faces.update(world, dt: 0.2)
        weights = try #require(world.get(BlendShapes.self, for: mesh)?.faceWeights)
        #expect(abs((weights["Smile_L"] ?? 0) - 0.9) < 1e-4)

        // Changing mid-fade starts from what shows, so nothing jumps.
        world.modify(Face.self, for: root) { $0.expression = "surprised"; $0.intensity = 0.5 }
        faces.update(world, dt: 0.1)
        weights = try #require(world.get(BlendShapes.self, for: mesh)?.faceWeights)
        let smile = weights["Smile_L"] ?? 0, brows = weights["browInnerUp"] ?? 0
        #expect(smile < 0.9 && smile > 0.6 && brows > 0 && brows < 0.5)

        // A viseme the model has its own shape for uses it; others compose from standard shapes.
        world.modify(Face.self, for: root) { $0.expression = "neutral"; $0.blendTime = 0; $0.viseme = "O" }
        faces.update(world, dt: 0.1)
        weights = try #require(world.get(BlendShapes.self, for: mesh)?.faceWeights)
        #expect(weights == ["viseme_O": 1])
        world.modify(Face.self, for: root) { $0.viseme = "aa" }
        faces.update(world, dt: 0.1)
        #expect(world.get(BlendShapes.self, for: mesh)?.faceWeights == ["blendShape1.jawOpen": 0.7])
        #expect(faces.weights(of: root) == [FaceShape.jawOpen: 0.7])
    }

    @MainActor @Test func face8CAnimationStatesSetTheExpressionAndBlinksAreDeterministic() throws {
        let world = World()
        let (root, mesh) = faceRig(world, face: Face())
        var graph = AnimationGraph(states: [AnimationGraphState(name: "Idle", clip: "idle"), AnimationGraphState(name: "Cheer", clip: "idle")])
        graph.states[1].expression = "happy"
        let decoded = try AssetJSON.decoder().decode(AnimationGraph.self, from: AssetJSON.encode(graph))
        #expect(decoded.states[1].expression == "happy" && decoded.stateMachine.states[1].expression == "happy")
        var animator = Animator(targets: [], restPose: [], stateMachine: decoded.stateMachine)
        animator.play("Idle", fade: 0)
        world.add(animator, to: root)
        let faces = FaceSystem()
        faces.update(world, dt: 0.1)
        #expect(world.get(Face.self, for: root)?.expression == "neutral")
        world.modify(Animator.self, for: root) { $0.play("Cheer", fade: 0) }
        faces.update(world, dt: 0.1)
        #expect(world.get(Face.self, for: root)?.expression == "happy")

        // Blinks come at the same times every run (seeded by the entity).
        func blinkFrames() -> [Int] {
            let w = World()
            let (r, m) = faceRig(w, face: Face())
            _ = r
            let system = FaceSystem()
            var frames: [Int] = []
            for frame in 0..<600 {
                system.update(w, dt: 1.0 / 60)
                if (w.get(BlendShapes.self, for: m)?.faceWeights["eyeBlink_L"] ?? 0) > 0.5 { frames.append(frame) }
            }
            return frames
        }
        let first = blinkFrames()
        #expect(!first.isEmpty && first == blinkFrames())
        _ = mesh
    }
}
