import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineNet
@testable import EngineRendering
@testable import EngineScene
@testable import EngineGameplay
import NetZoneKit

/// Server-scale simulation (ACRO_NEEDS item 6): snapshots built on the job system give the same
/// bytes for any thread count, the shared unit grid, behavior tree LOD and sleep zones, poses only
/// where gameplay needs them, the server profiler and the zone benchmark (a small one here; the
/// full one is `GameRunner --zone-benchmark`).
@MainActor @Suite(.serialized) struct ServerScaleTests {
    init() {
        GameplayComponents.register()
        BehaviorTreeSystem.registerComponents()
    }

    // MARK: Replication on the job system

    @Test func snapshotsAreTheSameForAnyThreadCount() {
        var options = NetRelevanceBenchmark.Options()
        options.clients = 16
        options.npcs = 160
        options.mapSize = 300
        options.warmup = 1
        options.seconds = 2
        options.threads = 1
        let one = NetRelevanceBenchmark.run(options)
        options.threads = 4
        let four = NetRelevanceBenchmark.run(options)
        #expect(one.connected == 16 && four.connected == 16)
        #expect(four.threads == 4 && one.threads == 1)
        // What every client got is identical: bytes, views, spawns, the budget's drops.
        #expect(one.kbitMean == four.kbitMean && one.kbitMax == four.kbitMax, "\(one.kbitMean) vs \(four.kbitMean)")
        #expect(one.relevantMean == four.relevantMean && one.enteredMean == four.enteredMean && one.leftMean == four.leftMean)
        #expect(one.droppedByBudgetPerSecond == four.droppedByBudgetPerSecond)
        #expect(one.bytesPerSecondByComponent == four.bytesPerSecondByComponent)
        #expect(one.ownerOnlyLeaks == 0 && four.ownerOnlyLeaks == 0)
        #expect((four.phaseMs["encode"] ?? 0) > 0 && (four.phaseMs["capture"] ?? 0) > 0, "\(four.phaseMs)")
    }

    /// Roadmap 7A: the capture compares and encodes on the job system. Components that point at
    /// entities without ids are encoded again on the main actor, which gives the ids in entity
    /// order, so the state and the ids are the same for any thread count.
    @Test func scheduler7ACaptureIsTheSameForAnyThreadCount() {
        ComponentRegistry.register(ServerScaleTestsLink.self)
        func capture(threads: Int) -> (NetWorldState, [EntityID?]) {
            let world = World()
            var next: UInt64 = 0
            world.entityIDGenerator = {
                next += 1
                return EntityID(high: 9, low: next)
            }
            var targets: [Entity] = []
            for i in 0..<300 {
                let target = world.spawn(Transform(position: Vec3(Float(i), 0, 0)))  // no id yet
                targets.append(target)
                let link = ServerScaleTestsLink(target: i % 3 == 0 ? target : .invalid, weight: Float(i))
                world.spawn(Transform(position: Vec3(Float(i), 1, 0)), link,
                            Replicated(components: [Transform.componentName, ServerScaleTestsLink.componentName]))
            }
            let server = NetServer(world: world, transport: LoopbackNetwork().makeEndpoint(), security: .insecureDevelopment)
            let jobs = JobSystem(threadCount: threads)
            defer { jobs.shutdown() }
            server.jobs = jobs
            _ = server.captureState()
            // Unchanged values reuse their bytes; changed ones encode again.
            world.queryMutating(ServerScaleTestsLink.self) { entity, link in if entity.index % 4 == 1 { link.weight += 1 } }
            return (server.captureState(), targets.map { world.id(of: $0) })
        }
        let (state, ids) = capture(threads: 1)
        #expect(state.count == 300)
        #expect(ids.enumerated().allSatisfy { ($0.offset % 3 == 0) == ($0.element != nil) })
        for threads in [2, 4] {
            let (other, otherIDs) = capture(threads: threads)
            #expect(other == state && otherIDs == ids)
        }
    }

    @Test func entityIDsHashCheaplyAndWell() {
        var ids: [EntityID] = []
        for i in 0..<4096 { ids.append(EntityID(high: 0, low: UInt64(i))) }
        var dictionary: [EntityID: Int] = [:]
        for (i, id) in ids.enumerated() { dictionary[id] = i }
        #expect(dictionary.count == 4096)
        #expect(ids.enumerated().allSatisfy { dictionary[$0.element] == $0.offset })
        #expect(EntityID(high: 3, low: 4)._rawHashValue(seed: 9) == EntityID(high: 3, low: 4)._rawHashValue(seed: 9))
        // Sequential ids spread over the buckets: the low bits of their hashes differ.
        let buckets = Set(ids.prefix(256).map { $0._rawHashValue(seed: 0) & 255 })
        #expect(buckets.count > 140, "\(buckets.count) of 256 buckets used")
    }

    // MARK: The unit grid

    @Test func unitGridFindsNearbyUnitsAndBuildsOncePerStage() {
        let world = World()
        var units: [Entity] = []
        for i in 0..<50 {
            units.append(world.spawn(Transform(position: Vec3(Float(i) * 10, 0, 0)), Health(max: 10, team: i % 2 == 0 ? "a" : "b")))
        }
        world.spawn(Transform(position: Vec3(5, 0, 0)))   // not a unit
        let near = world.unitsNear(Vec3(100, 0, 0), radius: 25)
        let exact = near.filter { length(world.abilityPosition($0) - Vec3(100, 0, 0)) <= 25 }
        #expect(exact == Array(units[8...12]), "\(exact.map(\.index))")
        #expect(near == near.sorted { $0.index < $1.index })
        #expect(world.unitsNear(Vec3(10_000, 0, 0), radius: 25).isEmpty)
        #expect(world.unitsNear(.zero, radius: .infinity).count == 50)

        // Within a stage run every query shares one build; outside one, each query builds.
        var during = 0
        world.addSystem("query") { w in
            let before = w.unitGrid.rebuilds
            for _ in 0..<10 { _ = w.unitsNear(.zero, radius: 30) }
            during = w.unitGrid.rebuilds - before
        }
        world.update(dt: 1.0 / 30)
        #expect(during == 1)
        // A system called outside update builds once for the call (asStageRun).
        let before = world.unitGrid.rebuilds
        world.updateMobs(dt: 0.1)
        #expect(world.unitGrid.rebuilds - before <= 1)
    }

    @Test func aggroAndAreaAbilitiesUseTheGrid() throws {
        let world = World()
        world.addGameplay(input: nil)
        world.mobs.seed(3)
        let mob = world.spawn(Transform(), Name("Wolf"), Health(max: 100, team: "wolves"), MobBehavior(aggroRadius: 10))
        // Many units far away, a player just outside then inside the radius.
        for i in 0..<200 { world.spawn(Transform(position: Vec3(500 + Float(i), 0, 500)), Health(max: 10, team: "wolves")) }
        let player = world.spawn(Transform(position: Vec3(0, 0, 12)), Name("Hero"), Health(max: 1000, team: "players"))
        world.ensureID(of: player)
        world.update(dt: 0.1)
        #expect(world.threatTable(of: mob) == nil, "12 m is outside a 10 m aggro radius")
        world.setWorldPosition(player, Vec3(0, 0, 9))
        world.update(dt: 0.1)
        #expect(world.threat(of: player, on: mob) != nil, "pulled at 9 m")

        // A ground area hits what is in its circle (nearest the caster first).
        let nova = AbilityDefinition(range: 40, targeting: AbilityTargeting(type: .ground, radius: 6),
                                     effects: [AbilityEffect(type: .damage, amount: 1)])
        let near = world.spawn(Transform(position: Vec3(20, 0, 1)), Health(max: 10, team: "wolves"))
        let edge = world.spawn(Transform(position: Vec3(20, 0, 5.5)), Health(max: 10, team: "wolves"))
        world.spawn(Transform(position: Vec3(20, 0, 7)), Health(max: 10, team: "wolves"))
        #expect(world.abilityTargets(nova, caster: player, target: nil, aim: Vec3(20, 0, 0)) == [edge, near])
    }

    @Test func dynamicRespawnCountsPlayersFromTheGrid() {
        let world = World()
        for i in 0..<5 { world.spawn(Transform(position: Vec3(Float(i), 0, 10)), Health(max: 100, team: "players")) }
        world.spawn(Transform(position: Vec3(0, 0, 100)), Health(max: 100, team: "players"))
        world.spawn(Transform(position: Vec3(0, 0, 5)), Health(max: 100, team: "wolves"), MobBehavior())
        #expect(world.playersNear(.zero, radius: 30) == 5)
    }

    // MARK: Behavior tree LOD

    @Test func treesFarFromPlayersSleepAndNearOnesRunAtTheirRate() throws {
        let world = World()
        world.addGameplay(input: nil)
        world.addBehaviorTrees()
        world.behaviorLOD = BehaviorLODSettings(fullRadius: 30, sleepRadius: 80, reducedRate: 2)
        GameplaySystems.registerMobLeaves()
        world.mobs.routes["Loop"] = MobPatrolRoute(points: [Vec3(0, 0, 0), Vec3(20, 0, 0)])
        func walker(at x: Float) -> Entity {
            world.spawn(Transform(position: Vec3(x, 0, 0)), Health(max: 100, team: "wolves"),
                        MobBehavior(aggressive: false, patrolPath: "Loop", patrolWait: 0), BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree))
        }
        let near = walker(at: 0), middle = walker(at: 0), far = walker(at: 0)
        let hero = world.spawn(Transform(position: Vec3(10, 0, 10)), Health(max: 100, team: "players"))
        _ = hero
        // Put the three at 10, 50 and 300 m from the hero (their routes too).
        world.setWorldPosition(middle, Vec3(10, 0, 60))
        world.setWorldPosition(far, Vec3(10, 0, 310))
        world.update(dt: 1.0 / 30)
        #expect(world.behaviorLODStats.full == 1 && world.behaviorLODStats.reduced == 1 && world.behaviorLODStats.asleep == 1,
                "\(world.behaviorLODStats)")
        let farStart = world.abilityPosition(far)
        var ticks: [Entity: Int] = [:]
        for _ in 0..<60 {
            let before = [near, middle].map { world.get(BehaviorTreeState.self, for: $0)?.lastTick ?? -1 }
            world.update(dt: 1.0 / 30)
            for (e, last) in zip([near, middle], before) where (world.get(BehaviorTreeState.self, for: e)?.lastTick ?? -1) != last { ticks[e, default: 0] += 1 }
        }
        #expect(world.abilityPosition(far) == farStart, "asleep: it never moved")
        #expect(world.get(BehaviorTreeState.self, for: far) == nil, "asleep from the start: never ticked")
        #expect((ticks[near] ?? 0) >= 55, "full rate: every frame (\(ticks[near] ?? 0))")
        #expect((3...5).contains(ticks[middle] ?? 0), "2 Hz over 2 s: \(ticks[middle] ?? 0)")

        // A fight wakes a sleeper.
        world.addThreat(10, from: hero, on: far)
        world.update(dt: 1.0 / 30)
        #expect(world.get(BehaviorTreeState.self, for: far) != nil)
    }

    // MARK: Poses on a headless server

    @Test func animatorsAdvanceWithoutPosing() {
        var animator = Animator(targets: [], restPose: [], clip: AnimationClipHandle("walk"))
        let clip = AnimationClip(name: "walk", channels: [], duration: 1, events: [AnimationEvent(time: 0.5, name: "step")])
        let pose = animator.update(dt: 0.75, clip: { _ in clip }, pose: false)
        #expect(pose.transforms.isEmpty)
        #expect(animator.events.map(\.name) == ["step"], "events still fire")
    }

    // MARK: The profiler

    @Test func profilerReportsSystemsAndPhases() throws {
        let world = World()
        world.addSystem("busy") { _ in
            let end = monotonicNanoseconds() + 200_000
            while monotonicNanoseconds() < end {}
        }
        world.addSystem("idle") { _ in }
        let profiler = ServerProfiler(world: world, window: 10)
        for _ in 0..<12 {
            let started = monotonicNanoseconds()
            world.update(dt: 0.05)
            let simulated = Double(monotonicNanoseconds() - started) / 1e6
            var net = NetServerTimings(receiveMs: 0.1)
            net.encodeMs = 0.3
            net.snapshot = true
            profiler.record(tickMs: simulated + 0.5, simulationMs: simulated, net: net)
        }
        let report = profiler.report()
        #expect(report.ticks == 10)
        #expect(report.systems.first?.name == "busy", "\(report.systems)")
        #expect((report.systems.first?.meanMs ?? 0) >= 0.2)
        #expect(report.systems.contains { $0.name == "idle" })
        let phases = Dictionary(uniqueKeysWithValues: report.phases.map { ($0.name, $0) })
        #expect(phases["encode"]?.meanMs == 0.3 && phases["receive"]?.p95Ms == 0.1)
        #expect((phases["simulation"]?.meanMs ?? 0) >= 0.2)
        let summary = profiler.summary()
        #expect(summary.slowestSystemsMs["busy"] != nil && summary.tickMsMax >= summary.tickMsMean)
    }

    @Test func dedicatedServerServesItsProfile() throws {
        let world = World()
        world.addSystem("game.tick") { _ in }
        let network = LoopbackNetwork()
        var options = DedicatedServerOptions()
        options.healthPort = nil
        let server = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: "Bench", scene: nil,
                                     log: ServerLog(format: .text, write: { _ in }))
        for _ in 0..<5 { server.step() }
        let health = server.health()
        let profile = try #require(health.profile)
        // The five slowest (the gameplay services' systems run too); /profile lists every one.
        #expect(!profile.slowestSystemsMs.isEmpty && profile.slowestSystemsMs.count <= 5, "\(profile)")
        let response = server.response(method: "GET", path: "/profile")
        #expect(response.status == 200)
        let report = try JSONDecoder().decode(ServerProfileReport.self, from: Data(response.body.utf8))
        #expect(report.ticks == 5 && report.systems.contains { $0.name == "game.tick" })
        #expect(report.phases.map(\.name) == ["simulation", "receive", "capture", "relevance", "encode", "send", "other"])
    }

    // MARK: The zone benchmark

    @Test func smallZoneBenchmarkRuns() {
        var options = ZoneBenchmark.Options()
        options.players = 12
        options.fighters = 8
        options.camps = 4
        options.perCamp = 6
        options.mapSize = 200
        options.warmup = 3
        options.seconds = 3
        let result = ZoneBenchmark.run(options)
        print("ZoneBenchmark (small):\n" + result.summary)
        #expect(result.connected == 12)
        #expect(result.inCombatMax > 0, "the fighters pulled something")
        #expect(result.castsPerSecond > 0)
        #expect(result.profile.systems.contains { $0.name == GameplaySystems.mobsSystemName })
        #expect(result.profile.systems.contains { $0.name == BehaviorTreeSystem.name })
        #expect(result.tickMsMax > 0 && result.ticks == 60)
    }
}

/// A replicated component pointing at another entity (Roadmap 7A capture test).
private struct ServerScaleTestsLink: Component, Equatable {
    static let componentName = "ServerScaleTestsLink"
    var target: Entity = .invalid
    var weight: Float = 0
}
