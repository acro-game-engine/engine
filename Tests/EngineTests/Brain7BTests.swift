import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineGameplay
@testable import EngineRendering

// Roadmap 7B in the behavior tree suite: NPC perception (sight cones, line of sight, hearing,
// memory that fades, the blackboard copy and the perceive / search nodes), and brains (response
// curves, utility scoring, GOAP plans, the runtime, determinism, validation and the importer).

@MainActor private func brainWorld() -> World {
    let world = World()
    world.assignsEntityIDs = true
    world.addBehaviorTrees()
    return world
}

@MainActor private func run(_ world: World, seconds: Double, dt: Double = 1.0 / 30) {
    for _ in 0..<Int((seconds / dt).rounded()) { world.update(dt: dt) }
}

extension BehaviorTreeTests {
    // MARK: Perception

    @MainActor @Test func perception7BSeesInItsConeOnlyWithLineOfSight() {
        let world = World()
        let guardian = world.spawn(Transform(), Perception(sightRange: 10, fov: 90, nearRange: 1, tickRate: 0))
        let ahead = world.spawn(Transform(position: Vec3(0, 0, -6)), PerceptionTarget())
        let behind = world.spawn(Transform(position: Vec3(0, 0, 4)), PerceptionTarget())
        let far = world.spawn(Transform(position: Vec3(0, 0, -14)), PerceptionTarget())
        let close = world.spawn(Transform(position: Vec3(0.5, 0, 0.5)), PerceptionTarget())
        world.updatePerception(dt: 0.1)
        var state = world.perceptionState(of: guardian)
        #expect(state?.sees(ahead) == true, "in the cone")
        #expect(state?.sees(behind) == false, "behind it, beyond nearRange")
        #expect(state?.sees(far) == false, "beyond sightRange")
        #expect(state?.sees(close) == true, "within nearRange all around")
        #expect((state?.awareness(of: close) ?? 0) > (state?.awareness(of: ahead) ?? 1), "closer is noticed faster")

        // A wall: the line-of-sight test blocks everything farther than 3 m.
        world.updatePerception(dt: 0.1) { _, from, to, _, _ in length(to - from) < 3 }
        state = world.perceptionState(of: guardian)
        #expect(state?.sees(ahead) == false && state?.sees(close) == true)
        #expect(world.perception.stats.lineOfSightTests >= 2)

        // Invisible and same-team targets are ignored.
        world.modify(PerceptionTarget.self, for: ahead) { $0.visibility = 0 }
        world.add(Health(max: 10, team: "guards"), to: guardian)
        world.add(PerceptionTarget(team: "guards"), to: close)
        world.updatePerception(dt: 0.1)
        state = world.perceptionState(of: guardian)
        #expect(state?.sees(ahead) == false && state?.sees(close) == false)
    }

    @MainActor @Test func perception7BHearsSoundsWithinReachAndWallsMuffleThem() {
        let world = World()
        let guardian = world.spawn(Transform(), Perception(hearing: 1, occlusion: 0.5, tickRate: 0))
        world.updatePerception(dt: 0.1)
        world.reportSound(at: Vec3(8, 0, 0), loudness: 10, tag: "bottle")
        world.reportSound(at: Vec3(30, 0, 0), loudness: 10, tag: "far")
        world.updatePerception(dt: 0.1)
        let heard = world.perceptionState(of: guardian)?.strongest(.hearing)
        #expect(heard?.tag == "bottle" && heard?.source == nil)
        #expect(heard.map { $0.awareness >= 0.5 } == true, "a sound makes it at least suspicious")
        #expect(world.perceptionState(of: guardian)?.stimuli.count == 1, "the far one is out of reach, and each sound is heard once")
        #expect(world.perception.stats.soundsHeard == 1)

        // Behind a wall, the 10 m sound only carries 5 m.
        let other = world.spawn(Transform(position: Vec3(100, 0, 0)), Perception(hearing: 1, occlusion: 0.5, tickRate: 0))
        world.reportSound(at: Vec3(107, 0, 0), loudness: 10, tag: "muffled")
        world.reportSound(at: Vec3(96, 0, 0), loudness: 10, tag: "near")
        world.updatePerception(dt: 0.1) { _, _, _, _, _ in false }
        #expect(world.perceptionState(of: other)?.stimuli.map(\.tag) == ["near"])

        // A deaf NPC hears nothing; the audio hook reports one-shot sfx emitters as they start.
        let deaf = world.spawn(Transform(position: Vec3(-50, 0, 0)), Perception(hearing: 0, tickRate: 0))
        let gun = world.spawn(Transform(position: Vec3(-45, 0, 0)), AudioEmitter(sound: "shot", loop: false), PerceptionTarget())
        let listener = world.spawn(Transform(position: Vec3(-40, 0, 0)), Perception(tickRate: 0))
        world.runPerception(dt: 0.1, physics: nil)
        #expect(world.perceptionState(of: deaf)?.stimuli.isEmpty == true)
        #expect(world.perceptionState(of: listener)?.strongest(.hearing)?.source == gun, "the emitter has a PerceptionTarget, so it is known")
        let count = world.perception.sounds.count
        world.runPerception(dt: 0.1, physics: nil)
        #expect(world.perception.sounds.count == count, "still playing: reported once")
    }

    @MainActor @Test func perception7BMemoryFadesOverTime() {
        let world = World()
        let guardian = world.spawn(Transform(), Perception(sightRange: 20, memory: 4, tickRate: 0))
        let thief = world.spawn(Transform(position: Vec3(0, 0, -5)), PerceptionTarget())
        for _ in 0..<20 { world.updatePerception(dt: 0.1) }
        #expect(world.perceptionState(of: guardian)?.awareness(of: thief) == 1, "two seconds in plain sight")
        // It steps out of sight: awareness falls by 1 / memory per second, the last known spot stays.
        world.setWorldPosition(thief, Vec3(0, 0, 8))
        for _ in 0..<10 { world.updatePerception(dt: 0.1) }
        let state = world.perceptionState(of: guardian)
        #expect(abs((state?.awareness(of: thief) ?? 0) - 0.75) < 0.01)
        #expect(state?.top?.position == Vec3(0, 0, -5) && state?.top?.seen == false)
        for _ in 0..<31 { world.updatePerception(dt: 0.1) }
        #expect(world.perceptionState(of: guardian)?.stimuli.isEmpty == true, "forgotten after memory seconds")
    }

    @MainActor @Test func perception7BTickRateStaggersUpdates() {
        let world = World()
        let npcs = (0..<20).map { i in world.spawn(Transform(position: Vec3(Float(i) * 3, 0, 0)), Perception(tickRate: 5)) }
        world.updatePerception(dt: 1.0 / 60)
        #expect(world.perception.stats.updated == 20, "everyone updates on the first frame")
        var counts: [Int] = []
        for _ in 0..<60 {
            world.updatePerception(dt: 1.0 / 60)
            counts.append(world.perception.stats.updated)
        }
        #expect(counts.max()! < 20, "later updates are spread over frames")
        for npc in npcs { #expect((4...7).contains(world.perceptionState(of: npc)?.updates ?? 0), "about 5 a second") }
    }

    @MainActor @Test func perception7BFillsTheBlackboardAndPerceiveAndSearchNodesUseIt() {
        let world = brainWorld()
        let key = "Brain7BTests.perceive"
        BehaviorTreeLibrary.register(BehaviorTree(root: "root", nodes: [
            BehaviorNode("root", .selector, children: ["spotted", "hunt"]),
            BehaviorNode("spotted", .perceive, ["level": .string("aware"), "sense": .string("sight")]),
            BehaviorNode("hunt", .search, ["key": .string("lastKnownPosition"), "radius": .int(3), "seconds": .int(2), "pause": .double(0.2)]),
        ]), as: key)
        let guardian = world.spawn(Transform(), Perception(sightRange: 12, memory: 5, tickRate: 0), BehaviorTreeRunner(tree: key))
        let thief = world.spawn(Transform(position: Vec3(0, 1, -4)), PerceptionTarget())
        run(world, seconds: 1)
        #expect(world.blackboardValue("perceivedTarget", for: guardian) == .entity(thief))
        #expect(world.blackboardValue("seesTarget", for: guardian) == .bool(true))
        #expect(world.blackboardValue("alerted", for: guardian) == .bool(true))
        #expect(world.get(BehaviorTreeState.self, for: guardian)?.status(of: "spotted") == .success)
        // Gone: it remembers where, and the search walks around that spot.
        world.despawn(thief)
        run(world, seconds: 0.5)
        #expect(world.blackboardValue("perceivedTarget", for: guardian) == nil, "despawned things are forgotten")
        let thief2 = world.spawn(Transform(position: Vec3(0, 0, -6)), PerceptionTarget())
        run(world, seconds: 0.3)
        world.setWorldPosition(thief2, Vec3(0, 0, 40))
        run(world, seconds: 0.5)
        #expect(world.blackboardValue("seesTarget", for: guardian) == .bool(false))
        #expect(world.get(BehaviorTreeState.self, for: guardian)?.status(of: "hunt") == .running)
        let start = world.worldMatrix(of: guardian).c3
        run(world, seconds: 1)
        let moved = world.worldMatrix(of: guardian).c3
        #expect(length(Vec3(moved.x - start.x, 0, moved.z - start.z)) > 0.2, "searching walks")
        BehaviorTreeLibrary.unregister(key)
    }

    @MainActor @Test func perception7BLetsMobAggroUseTheSightCone() {
        GameplayComponents.register()
        let world = World()
        world.addGameplay(input: nil)
        world.addBehaviorTrees()
        let wolf = world.spawn(Transform(), Name("Wolf"), Health(max: 100, team: "wolves"),
                               MobBehavior(aggroRadius: 10, usePerception: true), Perception(sightRange: 15, fov: 90, tickRate: 0))
        let hero = world.spawn(Transform(position: Vec3(0, 0, 5)), Name("Hero"), Health(max: 100, team: "players"), PerceptionTarget())
        for e in [wolf, hero] { world.ensureID(of: e) }
        run(world, seconds: 0.5)
        let behavior = world.get(MobBehavior.self, for: wolf)!
        #expect(world.aggroCandidate(for: wolf, behavior, players: [(hero, true)]) == nil, "behind it: not seen")
        world.setWorldPosition(hero, Vec3(0, 0, -5))
        run(world, seconds: 1)
        #expect(world.aggroCandidate(for: wolf, behavior, players: [(hero, true)]) == hero, "seen in its cone")
        // Without the flag, the old all-around check (no physics: always in sight).
        var plain = behavior
        plain.usePerception = false
        world.setWorldPosition(hero, Vec3(0, 0, 5))
        #expect(world.aggroCandidate(for: wolf, plain, players: [(hero, true)]) == hero)
    }

    // MARK: Brains: scoring and planning

    @Test func brain7BResponseCurvesAndScoring() {
        let linear = BrainConsideration(input: "x", min: 0, max: 10)
        #expect(linear.score(5) == 0.5 && linear.score(-3) == 0 && linear.score(30) == 1)
        #expect(BrainConsideration(input: "x", curve: .step, threshold: 0.3).score(0.29) == 0)
        #expect(BrainConsideration(input: "x", curve: .step, threshold: 0.3).score(0.3) == 1)
        #expect(BrainConsideration(input: "x", curve: .linear, invert: true).score(0.25) == 0.75)
        #expect(abs(BrainConsideration(input: "x", curve: .polynomial, exponent: 2).score(0.5) - 0.25) < 1e-9)
        let s = BrainConsideration(input: "x", curve: .logistic)
        #expect(abs(s.score(0.5) - 0.5) < 1e-9 && s.score(0.1) < 0.05 && s.score(0.9) > 0.95)
        let points = BrainConsideration(input: "x", curve: .points, points: [[0, 0], [0.5, 1], [1, 0.5]])
        #expect(points.score(0.25) == 0.5 && points.score(0.75) == 0.75)
        // Compensation: two 0.5s don't fall to 0.25.
        #expect(Brain.combine(weight: 1, scores: [0.5, 0.5]) > 0.25)
        #expect(Brain.combine(weight: 2, scores: []) == 2)
        #expect(Brain.combine(weight: 1, scores: [1, 0]) == 0, "any 0 vetoes")
    }

    @Test func brain7BGoapPlansTheCheapestSequence() throws {
        let actions = [
            BrainAction(id: "buyAxe", cost: 5, effects: ["hasAxe": .bool(true)]),
            BrainAction(id: "findAxe", cost: 2, preconditions: ["axeNearby": .bool(true)], effects: ["hasAxe": .bool(true)]),
            BrainAction(id: "chop", cost: 1, preconditions: ["hasAxe": .bool(true)], effects: ["wood": .int(1)]),
            BrainAction(id: "gather", cost: 8, effects: ["wood": .int(1)]),
        ]
        let goal: [String: JSONValue] = ["wood": .int(1)]
        let bought = try #require(BrainPlanner.plan(from: [:], goal: goal, actions: actions))
        #expect(bought.actions.map { actions[$0].id } == ["buyAxe", "chop"] && bought.cost == 6)
        let found = try #require(BrainPlanner.plan(from: ["axeNearby": .bool(true)], goal: goal, actions: actions))
        #expect(found.actions.map { actions[$0].id } == ["findAxe", "chop"] && found.cost == 3)
        #expect(BrainPlanner.plan(from: ["wood": .int(1)], goal: goal, actions: actions)?.actions == [], "already met")
        #expect(BrainPlanner.plan(from: [:], goal: ["fire": .bool(true)], actions: actions) == nil, "nothing makes fire")
        #expect(BrainPlanner.plan(from: [:], goal: goal, actions: actions, usable: { $0 == 1 || $0 == 2 }) == nil)
        #expect(BrainPlanner.plan(from: [:], goal: goal, actions: actions, maxLength: 1)?.actions.map { actions[$0].id } == ["gather"])
        // Facts: unset is false / 0, null is unset.
        #expect(BrainFacts.matches(nil, .bool(false)) && BrainFacts.matches(nil, .int(0)) && BrainFacts.matches(nil, .null))
        #expect(!BrainFacts.matches(.bool(true), .bool(false)) && BrainFacts.matches(.double(2), .int(2)))
    }

    @Test func brain7BValidatesEditsAndRoundTrips() throws {
        var brain = Brain.preset(.guardian)
        #expect(brain.validate().isEmpty, "\(brain.validate())")
        #expect(Brain.preset(.goapGuard).validate().isEmpty, "\(Brain.preset(.goapGuard).validate())")
        #expect(Brain.preset(.worker).validate().isEmpty)
        let again = try AssetJSON.decoder().decode(Brain.self, from: brain.fileData())
        #expect(again == brain)
        let empty = try AssetJSON.decoder().decode(Brain.self, from: Data("{}".utf8))
        #expect(empty.brainKind == .utility && empty.actions.isEmpty && empty.tickRate == 4)

        brain = try brain.applying(BrainEdit(removeActions: ["search"], addActions: [BrainAction(id: "patrol")],
                                             updateActions: ["attack": .object(["weight": .double(2)])], momentum: 0.3))
        #expect(brain.actions.map(\.id) == ["patrol", "investigate", "attack", "patrol2"])
        #expect(brain.action("attack")?.weight == 2 && brain.momentum == 0.3)
        #expect(throws: BrainEditError.noAction("nope")) { try brain.applying(BrainEdit(removeActions: ["nope"])) }

        let bad = Brain(kind: .goap, actions: [
            BrainAction(id: "a", considerations: [BrainConsideration(input: "@nope", curve: .step)], tree: "AI/Missing.behavior", cost: 0),
            BrainAction(id: "a"),
        ], goals: [BrainGoal(id: "g", conditions: ["done": .bool(true)])])
        let issues = bad.validate(tree: { _ in nil }).map(\.description)
        #expect(issues.contains("'a': the id is used more than once"))
        #expect(issues.contains("'a': cost must be more than 0"))
        #expect(issues.contains("'a': no behavior tree 'AI/Missing.behavior'"))
        #expect(issues.contains { $0.contains("unknown input '@nope'") })
        #expect(issues.contains("'g': no action's effects set 'done'; only the blackboard can meet it"))
    }

    @Test func brain7BEvaluatePreviewsDecisions() {
        let guardian = Brain.preset(.guardian)
        #expect(guardian.evaluate().action == "patrol")
        #expect(guardian.evaluate(builtins: ["@awareness": 0.6]).action == "investigate")
        #expect(guardian.evaluate(facts: ["lastKnownPosition": .array([.int(1), .int(0), .int(1)])], builtins: ["@awareness": 0.2]).action == "search")
        let fight = guardian.evaluate(facts: ["seesTarget": .bool(true)], builtins: ["@awareness": 0.9])
        #expect(fight.action == "attack" && fight.scores.count == 4)
        #expect(fight.scores.first { $0.id == "attack" }?.considerations.map(\.name) == ["sees target", "sure"])

        let goap = Brain.preset(.goapGuard)
        let calm = goap.evaluate()
        #expect(calm.goal == "patrolArea" && calm.plan == ["patrol"])
        let seen = goap.evaluate(facts: ["seesTarget": .bool(true)], builtins: ["@awareness": 1])
        #expect(seen.goal == "takeDown" && seen.plan == ["chase", "attack"] && seen.action == "chase")
        let lead = goap.evaluate(builtins: ["@awareness": 0.5])
        #expect(lead.goal == "checkLead" && lead.plan == ["goToLead", "search"])
    }

    // MARK: Brains: runtime

    @MainActor @Test func brain7BUtilityPicksTheBestActionWithMomentum() {
        let world = brainWorld()
        let key = "Brain7BTests.utility"
        BrainLibrary.register(Brain(actions: [
            BrainAction(id: "idle", weight: 0.3, nodes: [BehaviorNode("w", .wait, ["seconds": .int(100)])]),
            BrainAction(id: "eat", considerations: [BrainConsideration(input: "hunger", max: 100)],
                        nodes: [BehaviorNode("w", .wait, ["seconds": .int(1)])], effects: ["hunger": .int(0)]),
            BrainAction(id: "shout", considerations: [BrainConsideration(input: "angry", curve: .step)], set: ["shouted": .bool(true)]),
        ], blackboard: ["hunger": .int(20)], tickRate: 10, momentum: 0.5), as: key)
        let npc = world.spawn(Transform(), BrainRunner(brain: key))
        run(world, seconds: 0.2)
        var mind = world.brainState(of: npc)
        #expect(mind?.action == "idle")
        #expect(abs((mind?.score(of: "eat") ?? 0) - 0.2) < 1e-9 && abs((mind?.score(of: "idle") ?? 0) - 0.45) < 1e-9, "idle has momentum")
        #expect(mind?.scores.first { $0.id == "eat" }?.considerations.first?.value == 20)
        // Hungrier: 0.4 doesn't beat idle's 0.45, 0.6 does.
        world.setBlackboardValue(.number(40), forKey: "hunger", of: npc)
        run(world, seconds: 0.2)
        #expect(world.brainState(of: npc)?.action == "idle")
        world.setBlackboardValue(.number(60), forKey: "hunger", of: npc)
        run(world, seconds: 0.2)
        #expect(world.brainState(of: npc)?.action == "eat")
        // Eating succeeds after a second: its effect clears hunger, and idle wins again.
        run(world, seconds: 1.2)
        mind = world.brainState(of: npc)
        #expect(world.blackboardValue("hunger", for: npc)?.number == 0)
        #expect(mind?.action == "idle")
        #expect(mind?.history.map(\.action).suffix(3) == ["eat", "eat", "idle"])
        #expect(mind?.history.map(\.reason).suffix(3) == ["decided", "succeeded", "decided"])
        // An instant action: its `set` applies and it succeeds at once.
        world.setBlackboardValue(.bool(true), forKey: "angry", of: npc)
        run(world, seconds: 0.2)
        #expect(world.blackboardValue("shouted", for: npc) == .bool(true))
        BrainLibrary.unregister(key)
    }

    @MainActor @Test func brain7BGoapRunsItsPlanAndCallsBehaviorTreeSubtrees() {
        let world = brainWorld()
        let treeKey = "Brain7BTests.goapTree"
        BehaviorTreeLibrary.register(BehaviorTree(root: "main", nodes: [
            BehaviorNode("main", .sequence, children: ["walk"]),
            BehaviorNode("walk", .moveTo, ["position": .array([.int(4), .int(0), .int(0)]), "arriveDistance": .double(0.3)]),
            BehaviorNode("other", .wait, ["seconds": .int(50)]),
        ]), as: treeKey)
        let key = "Brain7BTests.goap"
        BrainLibrary.register(Brain(kind: .goap, actions: [
            BrainAction(id: "goToWoods", tree: treeKey, node: "walk", effects: ["inWoods": .bool(true)]),
            BrainAction(id: "chop", nodes: [BehaviorNode("c", .wait, ["seconds": .double(0.3)])], preconditions: ["inWoods": .bool(true)],
                        effects: ["wood": .bool(true)]),
            BrainAction(id: "burn", cost: 3, preconditions: ["wood": .bool(true)], effects: ["warm": .bool(true)]),
        ], goals: [
            BrainGoal(id: "warmUp", priority: 2, considerations: [BrainConsideration(input: "cold", curve: .step)], conditions: ["warm": .bool(true)]),
            BrainGoal(id: "stock", conditions: ["wood": .bool(true)]),
        ], tickRate: 10, replanInterval: 0), as: key)
        let npc = world.spawn(Transform(), BrainRunner(brain: key))
        run(world, seconds: 0.1)
        var mind = world.brainState(of: npc)
        #expect(mind?.goal == "stock" && mind?.plan == ["goToWoods", "chop"] && mind?.action == "goToWoods")
        #expect(mind?.score(of: "warmUp") == 0, "not cold")
        run(world, seconds: 3)
        mind = world.brainState(of: npc)
        #expect(flatDistanceTo(world, npc, Vec3(4, 0, 0)) < 0.5, "walked with the tree's subtree")
        #expect(world.blackboardValue("wood", for: npc) == .bool(true))
        #expect(mind?.goal == nil && mind?.scores.first { $0.id == "stock" }?.note == "met")
        // Cold: wood is there, so the plan is one step.
        world.setBlackboardValue(.bool(true), forKey: "cold", of: npc)
        run(world, seconds: 0.3)
        mind = world.brainState(of: npc)
        #expect(world.blackboardValue("warm", for: npc) == .bool(true))
        #expect(mind?.history.last.map { [$0.action, $0.reason] } == ["burn", "succeeded"])
        #expect((mind?.plansMade ?? 0) >= 2)
        BrainLibrary.unregister(key)
        BehaviorTreeLibrary.unregister(treeKey)
    }

    @MainActor @Test func brain7BGuardPatrolsInvestigatesAndChasesAndIsDeterministic() {
        func play(seed: Int) -> [BrainSwitch] {
            let world = brainWorld()
            let key = "Brain7BTests.guard"
            var brain = Brain.preset(.guardian)
            brain.randomness = 0.05
            BrainLibrary.register(brain, as: key)
            let guardian = world.spawn(Transform(), Perception(sightRange: 12, fov: 360, tickRate: 10), BrainRunner(brain: key, seed: seed))
            let thief = world.spawn(Transform(position: Vec3(0, 0, 30)), PerceptionTarget())
            run(world, seconds: 1)
            #expect(world.brainState(of: guardian)?.action == "patrol")
            // A noise: it investigates the spot.
            world.reportSound(at: Vec3(-3, 0, 8), loudness: 15)
            run(world, seconds: 0.5)
            #expect(world.brainState(of: guardian)?.action == "investigate")
            // The thief walks into view: it chases.
            let here = world.worldMatrix(of: guardian).c3
            world.setWorldPosition(thief, Vec3(here.x, 0, here.z) + Vec3(0, 0, -6))
            run(world, seconds: 1.5)
            #expect(world.brainState(of: guardian)?.action == "attack")
            BrainLibrary.unregister(key)
            return world.brainState(of: guardian)?.history ?? []
        }
        let a = play(seed: 42), b = play(seed: 42)
        #expect(!a.isEmpty && a == b, "the same seed decides the same way")
    }

    @MainActor @Test func brain7BImportsFromAssetsAndHotReloads() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("Brain7BTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Brain7B")
        defer { try? FileManager.default.removeItem(at: url) }
        let assets = AssetDatabase(project: project)
        let id = try assets.createBrain(Brain.preset(.empty), at: "AI/Idle.brain")
        #expect(assets.isBrain(id) && assets.brainReferences().count == 1)
        #expect(assets.brain("AI/Idle.brain")?.brain.actions.map(\.id) == ["idle"])
        #expect(assets.brain("Assets/AI/Idle.brain") != nil && assets.brain(AssetReference(id).description) != nil)
        let warnings = try assets.writeBrain(Brain(kind: .goap, actions: [BrainAction(id: "a")]), to: id)
        #expect(warnings.contains("a goap brain needs goals"), "\(warnings)")

        let world = World()
        world.addBehaviorTrees(assets: { assets })
        try assets.writeBrain(Brain.preset(.empty), to: id)
        let npc = world.spawn(Transform(), BrainRunner(brain: "AI/Idle.brain"))
        run(world, seconds: 0.1)
        #expect(world.brainState(of: npc)?.action == "idle")
        try assets.writeBrain(Brain(actions: [BrainAction(id: "rest", nodes: [BehaviorNode("w", .wait, ["seconds": .int(9)])])]), to: id)
        run(world, seconds: 0.1)
        #expect(world.brainState(of: npc)?.action == "rest", "edits apply while running")
    }

    /// Roadmap 7B's budget: hundreds of guards with perception and a utility brain. Prints the
    /// per-frame cost (debug builds are several times slower than release).
    @MainActor @Test func brain7BHundredsOfGuardsStayFast() {
        let world = brainWorld()
        let key = "Brain7BTests.bench"
        BrainLibrary.register(Brain.preset(.guardian), as: key)
        let side = 18  // 324 guards on a 4 m grid
        for x in 0..<side {
            for z in 0..<side {
                world.spawn(Transform(position: Vec3(Float(x) * 4, 0, Float(z) * 4)), Perception(sightRange: 15, tickRate: 10),
                            BrainRunner(brain: key, avoidance: false))
            }
        }
        let players = (0..<4).map { i in world.spawn(Transform(position: Vec3(Float(i) * 18 + 4, 0, 30)), PerceptionTarget()) }
        run(world, seconds: 0.5)  // warm up
        var perceptionTime = 0.0
        let frames = 60
        let start = Date()
        for frame in 0..<frames {
            for (i, p) in players.enumerated() { world.setWorldPosition(p, Vec3(Float(i) * 18 + 4, 0, 30 + Float(frame % 20) - 10)) }
            if frame % 15 == 0 { world.reportSound(at: Vec3(30, 0, 30), loudness: 20) }
            let t = Date()
            world.runPerception(dt: 0, physics: nil)  // measured alone (dt 0: no extra time passes)
            perceptionTime += Date().timeIntervalSince(t)
            world.update(dt: 1.0 / 60)
        }
        let total = Date().timeIntervalSince(start) / Double(frames) * 1000
        let perception = perceptionTime / Double(frames) * 1000
        print("Brain7B benchmark: \(side * side) guards, \(String(format: "%.2f", total)) ms/frame (perception alone \(String(format: "%.2f", perception)) ms)")
        #expect(total < 50, "324 guards in \(total) ms per frame")
        BrainLibrary.unregister(key)
    }
}

@MainActor private func flatDistanceTo(_ world: World, _ e: Entity, _ p: Vec3) -> Float {
    let c = world.worldMatrix(of: e).c3
    return length(Vec3(c.x - p.x, 0, c.z - p.z))
}
