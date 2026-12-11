import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineText
@testable import EnginePhysics
@testable import EngineAudio
@testable import EngineAssets
@testable import EngineNet
@testable import EngineUI
@testable import EngineRendering

/// A script that relies on the default component name.
struct ScriptEventsTestsDefaultNamed: Script, Equatable, Sendable {
    init() {}
}

// `Script`'s events and `ScriptContext`'s helpers: lifecycle, physics, custom events (with
// visual scripts both ways), timers, and finding / spawning / destroying entities.
@MainActor @Suite struct ScriptEventsTests {
    /// Records its hooks; `onDestroy` goes to `destroyed` (the component is gone by then).
    struct Lifecycle: Script, Equatable, Sendable {
        static let componentName = "ScriptEventsTests.Lifecycle"
        @MainActor static var destroyed: [Int] = []
        var calls: [String] = []
        var updates = 0
        var fixed = 0
        var late = 0

        init() {}

        mutating func start(_ context: ScriptContext) { calls.append("start") }
        mutating func update(_ context: ScriptContext) {
            if updates == 0 { calls.append("update") }
            updates += 1
        }
        mutating func fixedUpdate(_ context: ScriptContext) { fixed += 1 }
        mutating func lateUpdate(_ context: ScriptContext) { late += 1 }
        mutating func onDestroy(_ context: ScriptContext) {
            #expect(!context.world.isAlive(context.entity) || !context.world.has(Lifecycle.self, for: context.entity))
            Self.destroyed.append(updates)
        }
    }

    /// Records physics contacts.
    struct Toucher: Script, Equatable, Sendable {
        static let componentName = "ScriptEventsTests.Toucher"
        var log: [String] = []
        var others: [Entity] = []
        var normal = Vec3.zero
        /// Stay calls, by hook ("collision", "trigger", "collision2D", "trigger2D").
        var stays: [String: Int] = [:]
        /// A stay hook ran after its exit.
        var stayedAfterExit = false

        init() {}

        mutating func onCollisionStay(_ contact: ScriptContact, _ context: ScriptContext) { stay("collision") }
        mutating func onTriggerStay(_ contact: ScriptContact, _ context: ScriptContext) { stay("trigger") }
        mutating func onCollisionStay2D(_ contact: ScriptContact, _ context: ScriptContext) { stay("collision2D") }
        mutating func onTriggerStay2D(_ contact: ScriptContact, _ context: ScriptContext) { stay("trigger2D") }
        private mutating func stay(_ kind: String) {
            stays[kind, default: 0] += 1
            if log.contains(kind.prefix(1) == "c" ? "collisionExit" + kind.dropFirst(9) : "triggerExit" + kind.dropFirst(7)) { stayedAfterExit = true }
        }

        mutating func onCollisionEnter(_ contact: ScriptContact, _ context: ScriptContext) {
            log.append("collisionEnter"); others.append(contact.other); normal = contact.normal
        }
        mutating func onCollisionExit(_ contact: ScriptContact, _ context: ScriptContext) { log.append("collisionExit") }
        mutating func onTriggerEnter(_ contact: ScriptContact, _ context: ScriptContext) { log.append("triggerEnter"); others.append(contact.other) }
        mutating func onTriggerExit(_ contact: ScriptContact, _ context: ScriptContext) { log.append("triggerExit") }
        mutating func onCollisionEnter2D(_ contact: ScriptContact, _ context: ScriptContext) {
            log.append("collisionEnter2D"); others.append(contact.other); normal = contact.normal
        }
        mutating func onTriggerEnter2D(_ contact: ScriptContact, _ context: ScriptContext) { log.append("triggerEnter2D"); others.append(contact.other) }
        mutating func onTriggerExit2D(_ contact: ScriptContact, _ context: ScriptContext) { log.append("triggerExit2D") }
    }

    /// Sends and receives custom events.
    struct Talker: Script, Equatable, Sendable {
        static let componentName = "ScriptEventsTests.Talker"
        var received: [String] = []
        var senders: [Entity] = []
        var values: [Int] = []
        var sendOnSecondUpdate: String = ""
        var sendToSelf = false
        var counter = 0
        var frames = 0

        init() {}

        mutating func update(_ context: ScriptContext) {
            frames += 1
            if frames == 2, !sendOnSecondUpdate.isEmpty { context.send(sendOnSecondUpdate, value: .int(3)) }   // graphs start in frame 1, after Swift scripts
            if frames == 1, sendToSelf { context.send("bump", to: context.entity) }
        }

        mutating func onEvent(_ event: ScriptEvent, _ context: ScriptContext) {
            received.append(event.name)
            senders.append(event.sender)
            values.append(event.value.asInt)
            if event.name == "bump" { counter += 10 }
        }
    }

    /// Timers.
    struct Ticker: Script, Equatable, Sendable {
        static let componentName = "ScriptEventsTests.Ticker"
        var once = 0
        var repeats = 0
        var events = 0
        var cancelledFired = false
        var timersMade = false

        init() {}

        mutating func start(_ context: ScriptContext) {
            context.after(0.1) { (me: inout Ticker, _) in me.once += 1 }
            context.every(0.05) { (me: inout Ticker, _) in me.repeats += 1 }
            context.after(0.2, send: "ring")
            let doomed = context.after(0.05) { (me: inout Ticker, _) in me.cancelledFired = true }
            context.cancel(doomed)
            timersMade = true
        }

        mutating func onEvent(_ event: ScriptEvent, _ context: ScriptContext) {
            if event.name == "ring" { events += 1 }
        }
    }

    /// Uses the find / spawn / destroy helpers once, in its first update.
    struct Helper: Script, Equatable, Sendable {
        static let componentName = "ScriptEventsTests.Helper"
        var prefab = ""
        var found: [Entity] = []
        var spawned: Entity?
        var hit: Entity?
        var done = false

        init() {}

        mutating func update(_ context: ScriptContext) {
            guard !done else { return }
            done = true
            if let named = context.find(named: "Target") { found.append(named) }
            found += context.findAll(tagged: "enemy")
            if let first = context.find(tagged: "enemy") { context.destroy(first) }   // mid-query: deferred
            if !prefab.isEmpty { spawned = context.spawn(prefab, at: Vec3(1, 2, 3)) }
            hit = context.raycast(from: Vec3(0, 10, 0), direction: Vec3(0, -1, 0))?.entity
            context.destroy(after: 0.05)
        }
    }

    /// A world playing a module's scripts with visual scripts installed, as hosts do.
    @MainActor final class Harness {
        let world = World()
        let module = GameModule()
        let host = VisualScriptHost()
        var lines: [String] = []
        lazy var context = GameContext(input: Input()) { [unowned self] in self.lines.append($0) }
        var runtime: VisualScriptRuntime?

        init(_ register: (GameModule) -> Void, visualScripts: Bool = true, physics: PhysicsWorld? = nil, physics2D: PhysicsWorld2D? = nil) {
            if let physics { world.addPhysics(physics) }
            if let physics2D { world.addPhysics2D(physics2D) }
            register(module)
            #expect(module.addSystems(to: world, context: context).isEmpty)
            host.log = { [unowned self] in self.lines.append($0) }
            host.physics = { physics }
            host.physics2D = { physics2D }
            if visualScripts { runtime = world.addVisualScripts(host: host) }
        }

        func step(_ frames: Int = 1) {
            for _ in 0..<frames { world.update(dt: 1.0 / 60) }
        }
    }

    private func node(_ id: String, _ type: String, config: [String: JSONValue] = [:], inputs: [String: JSONValue] = [:]) -> VisualScriptNode {
        VisualScriptNode(id: id, type: type, config: config, inputs: inputs)
    }

    // MARK: Lifecycle

    @Test func startRunsOnceBeforeUpdateAndDestroyAfterRemoval() {
        Lifecycle.destroyed = []
        let rig = Harness { $0.script(Lifecycle.self) }
        #expect(rig.module.systems.map(\.name) == ["script.ScriptEventsTests.Lifecycle", "script.ScriptEventsTests.Lifecycle.fixedUpdate",
                                                   "script.ScriptEventsTests.Lifecycle.lateUpdate"])
        let a = rig.world.spawn(Transform(), Lifecycle())
        let b = rig.world.spawn(Transform(), Lifecycle())
        rig.step(3)
        let value = rig.world.get(Lifecycle.self, for: a)
        #expect(value?.calls == ["start", "update"])
        #expect(value?.updates == 3)
        #expect(value?.late == 3)
        // fixedUpdate comes first in a frame: not in the frame the script started.
        #expect((1...3).contains(value?.fixed ?? 0))

        // Spawned mid-play: starts on its first frame.
        let c = rig.world.spawn(Lifecycle())
        rig.step()
        #expect(rig.world.get(Lifecycle.self, for: c)?.calls == ["start", "update"])

        // Removing the component and despawning both run onDestroy once, on the last value.
        rig.world.remove(Lifecycle.self, from: a)
        rig.world.despawn(b)
        #expect(Lifecycle.destroyed.isEmpty)
        rig.step()
        #expect(Lifecycle.destroyed == [4, 4])
        rig.step(2)
        #expect(Lifecycle.destroyed == [4, 4])

        // Added again: a new start.
        rig.world.add(Lifecycle(), to: a)
        rig.step()
        #expect(rig.world.get(Lifecycle.self, for: a)?.calls == ["start", "update"])
    }

    @Test func hotReloadKeepsStartedAndAStopStartsOver() {
        let rig = Harness { $0.script(Lifecycle.self) }
        let a = rig.world.spawn(Lifecycle())
        rig.step()
        // A reload: the module's systems go and a new module's come, with the visual script runtime kept.
        rig.module.removeSystems(from: rig.world)
        let reloaded = GameModule()
        reloaded.script(Lifecycle.self)
        _ = reloaded.addSystems(to: rig.world, context: rig.context)
        rig.step()
        #expect(rig.world.get(Lifecycle.self, for: a)?.calls == ["start", "update"])
        #expect(rig.world.get(Lifecycle.self, for: a)?.updates == 2)

        // Stop and play again: a new session, start runs again; stopping runs no onDestroy.
        Lifecycle.destroyed = []
        rig.world.removeVisualScripts()
        reloaded.removeSystems(from: rig.world)
        _ = reloaded.addSystems(to: rig.world, context: rig.context)
        _ = rig.world.addVisualScripts(host: rig.host)
        rig.step()
        #expect(rig.world.get(Lifecycle.self, for: a)?.calls == ["start", "update", "start"])
        #expect(Lifecycle.destroyed.isEmpty)
    }

    @Test func defaultComponentNameIsTheTypeName() {
        #expect(ScriptEventsTestsDefaultNamed.componentName == "ScriptEventsTestsDefaultNamed")
        let rig = Harness { $0.script(ScriptEventsTestsDefaultNamed.self) }
        #expect(rig.module.componentNames == ["ScriptEventsTestsDefaultNamed"])
        _ = rig.world.spawn(ScriptEventsTestsDefaultNamed())
        rig.step(2)  // no hooks implemented: nothing to do, nothing breaks
    }

    // MARK: Physics

    @Test func collisionAndTriggerHooks3D() {
        let physics = PhysicsWorld()
        let rig = Harness({ $0.script(Toucher.self) }, physics: physics)
        let ground = rig.world.spawn(Transform(), Collider(.box(halfExtents: Vec3(5, 0.5, 5))), RigidBody(.static), Toucher())
        let zone = rig.world.spawn(Transform(position: Vec3(0, 2, 0)), Collider(.box(halfExtents: Vec3(2, 0.2, 2)), isTrigger: true),
                                   RigidBody(.static), Toucher())
        let ball = rig.world.spawn(Transform(position: Vec3(0, 3, 0)), Collider(.sphere(radius: 0.4)), RigidBody(.dynamic), Toucher())
        rig.step(120)
        let me = rig.world.get(Toucher.self, for: ball)
        #expect(me?.log.first == "triggerEnter")
        #expect(me?.log.contains("triggerExit") == true)
        #expect(me?.log.contains("collisionEnter") == true)
        #expect(me?.others.contains(zone) == true && me?.others.contains(ground) == true)
        // The normal points from this entity toward the other: the ball's down to the ground, the ground's up.
        #expect((me?.normal.y ?? 0) < -0.5)
        #expect((rig.world.get(Toucher.self, for: ground)?.normal.y ?? 0) > 0.5)
        #expect(rig.world.get(Toucher.self, for: ground)?.others == [ball])
        #expect(rig.world.get(Toucher.self, for: zone)?.log.first == "triggerEnter")
        // Stay: the trigger for the frames the ball spent inside it, the ground every frame it rests.
        #expect((me?.stays["trigger"] ?? 0) >= 1)
        #expect((me?.stays["collision"] ?? 0) > 30)
        #expect((rig.world.get(Toucher.self, for: ground)?.stays["collision"] ?? 0) > 30)
        #expect(me?.stayedAfterExit == false)
    }

    @Test func collisionAndTriggerHooks2D() {
        let physics = PhysicsWorld2D()
        let rig = Harness({ $0.script(Toucher.self) }, physics2D: physics)
        let floor = rig.world.spawn(Transform(position: Vec3(0, -0.5, 0)), Collider2D(.box(halfExtents: Vec2(40, 0.5))))
        let zone = rig.world.spawn(Transform(position: Vec3(0, 1.5, 0)), Collider2D(.box(halfExtents: Vec2(2, 0.2)), isTrigger: true))
        let box = rig.world.spawn(Transform(position: Vec3(0, 3, 0)), Collider2D(.box(halfExtents: Vec2(0.5, 0.5))), RigidBody2D(), Toucher())
        rig.step(120)
        let me = rig.world.get(Toucher.self, for: box)
        #expect(me?.log.prefix(2) == ["triggerEnter2D", "triggerExit2D"])
        #expect(me?.log.contains("collisionEnter2D") == true)
        #expect(me?.others.first == zone && me?.others.last == floor)
        #expect((me?.normal.y ?? 0) < -0.5)
        #expect((me?.stays["trigger2D"] ?? 0) >= 1)
        #expect((me?.stays["collision2D"] ?? 0) > 30)
        #expect(me?.stayedAfterExit == false)
    }

    // MARK: Custom events

    @Test func customEventsBetweenSwiftAndVisualScripts() {
        let rig = Harness { $0.script(Talker.self) }
        // The graph counts "ping" and answers with "pong" (to everyone, value 7).
        rig.runtime?.graphs["g"] = VisualScriptGraph(
            variables: [VisualScriptVariable(name: "pings", type: .int), VisualScriptVariable(name: "got", type: .int)],
            nodes: [node("ping", "event.custom", config: ["name": .string("ping")]),
                    node("get", "var.get", config: ["variable": .string("pings")]), node("inc", "math.add", inputs: ["b": .int(1)]),
                    node("set", "var.set", config: ["variable": .string("pings")]),
                    node("value", "var.set", config: ["variable": .string("got")]),
                    node("pong", "event.send", config: ["name": .string("pong")], inputs: ["value": .int(7)])],
            links: [VisualScriptLink(from: "ping.out", to: "set.in"), VisualScriptLink(from: "get.value", to: "inc.a"),
                    VisualScriptLink(from: "inc.result", to: "set.value"), VisualScriptLink(from: "set.out", to: "value.in"),
                    VisualScriptLink(from: "ping.value", to: "value.value"), VisualScriptLink(from: "value.out", to: "pong.in")])
        let graph = rig.world.spawn(VisualScript(graph: "g"))
        var sender = Talker()
        sender.sendOnSecondUpdate = "ping"
        let swift = rig.world.spawn(sender)
        let listener = rig.world.spawn(Talker())
        rig.step(2)

        #expect(rig.runtime?.variable("pings", of: graph) == .int(1))
        #expect(rig.runtime?.variable("got", of: graph) == .int(3))
        // Both Swift scripts got the broadcast ping (the sender too) and the graph's pong.
        for entity in [swift, listener] {
            let talker = rig.world.get(Talker.self, for: entity)
            #expect(talker?.received == ["ping", "pong"])
            #expect(talker?.senders == [swift, graph])
            #expect(talker?.values == [3, 7])
        }

        // world.sendScriptEvent reaches Swift scripts too, targeted.
        #expect(rig.world.sendScriptEvent("hello", to: listener, value: .string("hi")))
        #expect(rig.world.get(Talker.self, for: listener)?.received.last == "hello")
        #expect(rig.world.get(Talker.self, for: swift)?.received.last == "pong")
    }

    @Test func eventsToYourselfArriveAfterTheHookAndKeepTheirChanges() {
        let rig = Harness({ $0.script(Talker.self) }, visualScripts: false)
        var talker = Talker()
        talker.sendToSelf = true
        let entity = rig.world.spawn(talker)
        let other = rig.world.spawn(Talker())
        rig.step()
        #expect(rig.world.get(Talker.self, for: entity)?.counter == 10)
        #expect(rig.world.get(Talker.self, for: entity)?.frames == 1)
        #expect(rig.world.get(Talker.self, for: other)?.received.isEmpty == true)
        // Without visual scripts, Swift scripts still talk to each other.
        #expect(rig.world.sendScriptEvent("all"))
        #expect(rig.world.get(Talker.self, for: other)?.received == ["all"])
    }

    // MARK: Timers

    @Test func timersFireCancelAndEndWithPlay() {
        let rig = Harness { $0.script(Ticker.self) }
        let entity = rig.world.spawn(Ticker())
        rig.step(4)   // 0.067 s
        #expect(rig.world.get(Ticker.self, for: entity)?.repeats == 1)
        #expect(rig.world.get(Ticker.self, for: entity)?.once == 0)
        rig.step(3)   // 0.117 s
        #expect(rig.world.get(Ticker.self, for: entity)?.once == 1)
        #expect(rig.world.get(Ticker.self, for: entity)?.repeats == 2)
        rig.step(6)   // 0.217 s
        let ticker = rig.world.get(Ticker.self, for: entity)
        #expect(ticker?.once == 1)
        #expect(ticker?.repeats == 4)
        #expect(ticker?.events == 1)
        #expect(ticker?.cancelledFired == false)
        #expect(ScriptRuntime.existing(for: rig.world)?.timerCount == 1)  // the repeating one

        // Unloading game code drops closure timers (its code), keeping event timers (data).
        let runtime = ScriptRuntime.existing(for: rig.world)
        _ = runtime?.addTimer(owner: Ticker.componentName, entity: entity, after: 0.05, repeating: nil, .send("ring", .none))
        rig.module.removeSystems(from: rig.world)
        #expect(runtime?.timerCount == 1)
        _ = rig.module.addSystems(to: rig.world, context: rig.context)
        rig.step(4)
        #expect(rig.world.get(Ticker.self, for: entity)?.events == 2)
        #expect(rig.world.get(Ticker.self, for: entity)?.repeats == 4)

        // Stopping play ends every timer.
        _ = runtime?.addTimer(owner: Ticker.componentName, entity: entity, after: 1, repeating: nil, .send("ring", .none))
        rig.world.removeVisualScripts()
        #expect(runtime?.timerCount == 0)
    }

    // MARK: Helpers

    @Test func findSpawnRaycastAndDestroyHelpers() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("ScriptEventsTests-\(UUID().uuidString)", isDirectory: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        let database = AssetDatabase(project: try Project.create(at: folder))
        let source = World()
        source.assignsEntityIDs = true
        let root = source.spawn(Transform(), Name("Crate"))
        source.setParent(source.spawn(Transform(position: Vec3(0, 1, 0)), Name("Lid")), to: root)
        _ = try database.createPrefab(try source.prefabData(from: root, rootTransform: Transform()).data, at: "Crate.prefab")

        let physics = PhysicsWorld()
        let rig = Harness({ $0.script(Helper.self) }, physics: physics)
        rig.host.assets = { database }
        let target = rig.world.spawn(Transform(), Name("Target"))
        let enemyA = rig.world.spawn(Transform(), Tags("enemy"))
        let enemyB = rig.world.spawn(Transform(), Tags("enemy", "boss"))
        let floor = rig.world.spawn(Transform(), Collider(.box(halfExtents: Vec3(5, 0.5, 5))), RigidBody(.static))
        var helper = Helper()
        helper.prefab = "Crate.prefab"
        let me = rig.world.spawn(Transform(), helper)
        rig.step()

        let result = try #require(rig.world.get(Helper.self, for: me))
        #expect(result.found == [target, enemyA, enemyB])
        #expect(!rig.world.isAlive(enemyA))
        #expect(rig.world.isAlive(enemyB))
        let spawned = try #require(result.spawned)
        #expect(rig.world.get(Name.self, for: spawned)?.value == "Crate")
        #expect(rig.world.get(Transform.self, for: spawned)?.position == Vec3(1, 2, 3))
        #expect(rig.world.children(of: spawned).count == 1)
        #expect(result.hit == floor)

        // destroy(after:) despawns it a few frames later.
        #expect(rig.world.isAlive(me))
        rig.step(4)
        #expect(!rig.world.isAlive(me))

        // A bad prefab is logged, not fatal.
        let other = rig.world.spawn(Helper())
        rig.world.modify(Helper.self, for: other) { $0.prefab = "Missing.prefab" }
        rig.step()
        #expect(rig.world.get(Helper.self, for: other)?.spawned == nil)
        #expect(rig.lines.contains { $0.contains("can't spawn 'Missing.prefab'") })
    }
}
