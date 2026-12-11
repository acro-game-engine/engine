#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EnginePhysics
import EngineScene
import EngineViewport
import EngineKit
import EngineGameUI

// The state behind `Script`'s events (start, destroy, physics, custom events, timers), per
// play session of a world.
//
// - Lifetime: it lives in the world's visual script runtime (`host.services`), which hosts
//   create on play and remove on stop or a scene switch, so `start` runs again and timers end
//   with the session, while a game code hot reload (which keeps the visual script runtime)
//   keeps which entities started. Worlds without visual scripts get one per world.
// - Custom events go through the visual script runtime's `send` when there is one (graphs and
//   Swift scripts see the same events, in both directions) and straight to the scripts otherwise.
// - Code from a game module (each script type's event handler, closure timers, the values
//   waiting for `onDestroy`) is dropped by `GameModule.removeSystems(from:)` before the
//   module unloads; data (which entities started, event and destroy timers) stays.

/// Set by the default `update` / `fixedUpdate` / `lateUpdate`, so the script systems learn
/// after one call that a type doesn't implement one and stop calling it.
@MainActor
enum ScriptHookProbe {
    static var defaultRan = false
}

/// Whether a script type implements a per-frame hook: unknown until it first runs.
@MainActor
final class ScriptHookImplemented {
    var update: Bool?
    var fixedUpdate: Bool?
    var lateUpdate: Bool?
}

@MainActor
final class ScriptRuntime {
    static let serviceKey = "acro.swiftScripts"

    /// One script type's state, by component name.
    final class TypeState {
        /// Entities whose `start` ran (and whose `onDestroy` hasn't).
        var started = Set<Entity>()
        /// Values removed from the world, waiting for their `onDestroy`.
        var destroyed: [(Entity, Any)] = []
        /// Delivers a custom event to the type's scripts (the target, or every one when nil).
        var deliver: (@MainActor (ScriptEvent, Entity?) -> Void)?
        var game: GameContext?
        /// Contacts between enter and exit, for the stay hooks (with the frame they began on).
        var touching: [ContactKey: (contact: ScriptContact, entered: Bool)] = [:]
    }

    /// One side of an ongoing contact: this script's entity, the other one, which kind.
    struct ContactKey: Hashable {
        var me: Entity
        var other: Entity
        var trigger: Bool
        var dimension2D: Bool
    }

    final class Timer {
        enum Action {
            case closure(@MainActor (World, GameContext) -> Void)
            case send(String, VisualScriptValue)
            case despawn(Entity)
        }
        let id: Int
        let owner: String
        let entity: Entity
        var remaining: Double
        let interval: Double?
        let action: Action
        var cancelled = false
        /// A one-shot that fired.
        var done = false

        init(id: Int, owner: String, entity: Entity, remaining: Double, interval: Double?, action: Action) {
            self.id = id
            self.owner = owner
            self.entity = entity
            self.remaining = remaining
            self.interval = interval
            self.action = action
        }
    }

    struct ActiveKey: Hashable {
        var name: String
        var entity: Entity
    }

    weak var world: World?
    private weak var visualScripts: VisualScriptRuntime?
    private(set) var types: [String: TypeState] = [:]
    /// Type names in the order their handlers were registered (event delivery order).
    private var order: [String] = []
    private var timers: [Timer] = []
    private var nextTimerID = 1
    /// Scripts running a hook right now (their value is an `inout` copy): events sent to them
    /// wait in `queued` until the hook returns.
    private var active = Set<ActiveKey>()
    private var queued: [ActiveKey: [ScriptEvent]] = [:]

    init(world: World) {
        self.world = world
    }

    // MARK: Lookup

    private final class Fallback {
        weak var world: World?
        let runtime: ScriptRuntime
        init(_ world: World, _ runtime: ScriptRuntime) {
            self.world = world
            self.runtime = runtime
        }
    }

    private static var fallbacks: [ObjectIdentifier: Fallback] = [:]

    /// The runtime of `world`'s play session, if one was made.
    static func existing(for world: World) -> ScriptRuntime? {
        if let vs = VisualScriptRuntime.runtime(for: world), let runtime = vs.host.services[serviceKey] as? ScriptRuntime { return runtime }
        guard let fallback = fallbacks[ObjectIdentifier(world)], fallback.world === world else { return nil }
        return fallback.runtime
    }

    /// The runtime of `world`'s play session, made on first use.
    static func get(for world: World) -> ScriptRuntime {
        let id = ObjectIdentifier(world)
        let fallback = fallbacks[id].flatMap { $0.world === world ? $0.runtime : nil }
        guard let vs = VisualScriptRuntime.runtime(for: world) else {
            if let fallback { return fallback }
            fallbacks = fallbacks.filter { $0.value.world != nil }
            let runtime = ScriptRuntime(world: world)
            fallbacks[id] = Fallback(world, runtime)
            return runtime
        }
        if let runtime = vs.host.services[serviceKey] as? ScriptRuntime { return runtime }
        let runtime = fallback ?? ScriptRuntime(world: world)
        fallbacks[id] = nil
        runtime.visualScripts = vs
        vs.host.services[serviceKey] = runtime
        vs.onAnyEvent { [weak runtime] name, target, sender, value in
            runtime?.deliver(ScriptEvent(name: name, sender: sender, value: value), to: target)
        }
        vs.onDetach { [weak runtime, weak vs] in
            runtime?.reset()
            vs?.host.services[serviceKey] = nil
        }
        return runtime
    }

    /// The play session ended: forget everything.
    func reset() {
        for state in types.values { state.destroyed = []; state.deliver = nil; state.game = nil; state.touching = [:] }
        types = [:]
        order = []
        timers = []
        queued = [:]
        active = []
    }

    /// The physics worlds the session runs (the visual script host's, else the world's attached 3D one).
    var physics: PhysicsWorld? { visualScripts?.host.physics() ?? world?.attachedPhysics }
    var physics2D: PhysicsWorld2D? { visualScripts?.host.physics2D() }
    var assets: AssetDatabase? { visualScripts?.host.assets() }

    func state(_ name: String) -> TypeState {
        if let state = types[name] { return state }
        let state = TypeState()
        types[name] = state
        return state
    }

    /// Drops what script type `S` (from a module being removed) left: its handler, closure
    /// timers, values waiting for `onDestroy`, queued events and the removal observer.
    func remove<S: Script>(_ type: S.Type) {
        let name = S.componentName
        if let state = types[name] {
            state.deliver = nil
            state.destroyed = []
            state.game = nil
        }
        order.removeAll { $0 == name }
        for timer in timers where timer.owner == name {
            if case .closure = timer.action { timer.cancelled = true }
        }
        timers.removeAll(where: \.cancelled)
        queued = queued.filter { $0.key.name != name }
        world?.clearRemovalObserver(S.self)
    }

    // MARK: Events

    /// Sends a custom event: through the visual script runtime when there is one (it calls back
    /// `deliver`), straight to the scripts otherwise.
    func send(_ name: String, to target: Entity?, value: VisualScriptValue, from sender: Entity) {
        if let visualScripts {
            visualScripts.send(name, to: target, value: value, from: sender)
        } else {
            deliver(ScriptEvent(name: name, sender: sender, value: value), to: target)
        }
    }

    func deliver(_ event: ScriptEvent, to target: Entity?) {
        for name in order { types[name]?.deliver?(event, target) }
    }

    /// Sets up script type `S`'s event delivery (once per session and module load).
    func register<S: Script>(_ type: S.Type, state: TypeState, game: GameContext) {
        state.game = game
        guard state.deliver == nil else { return }
        let name = S.componentName
        if !order.contains(name) { order.append(name) }
        state.deliver = { [weak self, weak state] event, target in
            guard let self, let state, let world = self.world, let game = state.game else { return }
            if let target {
                guard state.started.contains(target), world.has(S.self, for: target) else { return }
                self.deliver(event, to: S.self, target, world: world, game: game)
            } else {
                var targets: [Entity] = []
                world.query(S.self) { entity, _ in if state.started.contains(entity) { targets.append(entity) } }
                for entity in targets { self.deliver(event, to: S.self, entity, world: world, game: game) }
            }
        }
    }

    private func deliver<S: Script>(_ event: ScriptEvent, to type: S.Type, _ entity: Entity, world: World, game: GameContext) {
        let key = ActiveKey(name: S.componentName, entity: entity)
        if active.contains(key) {
            queued[key, default: []].append(event)
            return
        }
        world.modify(S.self, for: entity) { script in
            run(&script, entity, world: world, game: game) { $0.onEvent(event, $1) }
        }
    }

    /// Runs one of `script`'s hooks, then the events sent to it meanwhile.
    func run<S: Script>(_ script: inout S, _ entity: Entity, world: World, game: GameContext,
                        _ body: (inout S, ScriptContext) -> Void) {
        let key = ActiveKey(name: S.componentName, entity: entity)
        let context = ScriptContext(entity: entity, world: world, game: game, scriptName: key.name)
        let outer = active.insert(key).inserted
        body(&script, context)
        guard outer else { return }
        while let events = queued.removeValue(forKey: key) {
            for event in events { script.onEvent(event, context) }
        }
        active.remove(key)
    }

    /// Runs a hook on `entity`'s `S` in the world (not inside a query of `S` for that entity).
    func run<S: Script>(_ type: S.Type, _ entity: Entity, world: World, game: GameContext, _ body: (inout S, ScriptContext) -> Void) {
        world.modify(S.self, for: entity) { script in run(&script, entity, world: world, game: game, body) }
    }

    // MARK: Frame (per script type, in the .update stage)

    /// Runs `onDestroy` for removed scripts, `start` for new ones, the physics hooks and the
    /// type's timers.
    func beginFrame<S: Script>(_ type: S.Type, world: World, game: GameContext) -> TypeState {
        let name = S.componentName
        let state = state(name)
        register(S.self, state: state, game: game)
        if world.removalObserverOwner(S.self) !== state {
            // New session, or the store was recreated (reload, snapshot): forget entities gone meanwhile.
            state.started = state.started.filter { world.has(S.self, for: $0) }
            world.setRemovalObserver(S.self, owner: state) { [weak state] entity, value in state?.destroyed.append((entity, value)) }
        }
        var passes = 0
        while !state.destroyed.isEmpty && passes < 8 {
            passes += 1
            let list = state.destroyed
            state.destroyed = []
            for (entity, value) in list where state.started.remove(entity) != nil {
                for timer in timers where timer.owner == name && timer.entity == entity { timer.cancelled = true }
                guard var script = value as? S else { continue }
                run(&script, entity, world: world, game: game) { $0.onDestroy($1) }
            }
        }
        if state.started.count != world.count(of: S.self) {
            var fresh: [Entity] = []
            world.query(S.self) { entity, _ in if !state.started.contains(entity) { fresh.append(entity) } }
            for entity in fresh where world.has(S.self, for: entity) {
                state.started.insert(entity)
                run(S.self, entity, world: world, game: game) { $0.start($1) }
            }
        }
        dispatchPhysics(S.self, state: state, world: world, game: game)
        fireTimers(owner: name, world: world, game: game, dt: Double(world.time.delta))
        return state
    }

    private func dispatchPhysics<S: Script>(_ type: S.Type, state: TypeState, world: World, game: GameContext) {
        guard !state.started.isEmpty else {
            state.touching = [:]
            return
        }
        for key in state.touching.keys { state.touching[key]?.entered = false }
        if let physics, !physics.events.isEmpty {
            for event in physics.events {
                dispatch(S.self, state: state, world: world, game: game, kind: event.kind.rawValue, dimension2D: false,
                         a: event.entityA, b: event.entityB, point: event.point, normal: event.normal, speed: event.speed)
            }
        }
        if let physics2D, !physics2D.events.isEmpty {
            for event in physics2D.events {
                dispatch(S.self, state: state, world: world, game: game, kind: event.kind.rawValue, dimension2D: true,
                         a: event.entityA, b: event.entityB, point: Vec3(event.point.x, event.point.y, 0),
                         normal: Vec3(event.normal.x, event.normal.y, 0), speed: 0)
            }
        }
        // Stay: every contact that began before this frame and hasn't ended (or lost an entity).
        guard !state.touching.isEmpty else { return }
        var ongoing: [(key: ContactKey, value: (contact: ScriptContact, entered: Bool))] = []
        for (key, value) in state.touching {
            if state.started.contains(key.me), world.has(S.self, for: key.me), key.other == .invalid || world.isAlive(key.other) {
                if !value.entered { ongoing.append((key, value)) }
            } else {
                state.touching[key] = nil
            }
        }
        for (key, value) in ongoing.sorted(by: { ($0.key.me.index, $0.key.other.index) < ($1.key.me.index, $1.key.other.index) }) {
            run(S.self, key.me, world: world, game: game) { script, context in
                switch (key.trigger, key.dimension2D) {
                case (false, false): script.onCollisionStay(value.contact, context)
                case (true, false): script.onTriggerStay(value.contact, context)
                case (false, true): script.onCollisionStay2D(value.contact, context)
                case (true, true): script.onTriggerStay2D(value.contact, context)
                }
            }
        }
    }

    private func dispatch<S: Script>(_ type: S.Type, state: TypeState, world: World, game: GameContext, kind: String, dimension2D: Bool,
                                     a: Entity?, b: Entity?, point: Vec3, normal: Vec3, speed: Float) {
        for (me, other, sign) in [(a, b, Float(1)), (b, a, Float(-1))] {
            guard let me, state.started.contains(me), world.has(S.self, for: me) else { continue }
            let contact = ScriptContact(other: other ?? .invalid, point: point, normal: normal * sign, speed: speed)
            let key = ContactKey(me: me, other: other ?? .invalid, trigger: kind.hasPrefix("trigger"), dimension2D: dimension2D)
            switch kind {
            case "collisionBegan", "triggerEntered": state.touching[key] = (contact, true)
            case "collisionEnded", "triggerExited": state.touching[key] = nil
            default: continue // triggerStayed (2D): the stay hooks come from `touching`
            }
            run(S.self, me, world: world, game: game) { script, context in
                switch (kind, dimension2D) {
                case ("collisionBegan", false): script.onCollisionEnter(contact, context)
                case ("collisionEnded", false): script.onCollisionExit(contact, context)
                case ("triggerEntered", false): script.onTriggerEnter(contact, context)
                case ("triggerExited", false): script.onTriggerExit(contact, context)
                case ("collisionBegan", true): script.onCollisionEnter2D(contact, context)
                case ("collisionEnded", true): script.onCollisionExit2D(contact, context)
                case ("triggerEntered", true): script.onTriggerEnter2D(contact, context)
                case ("triggerExited", true): script.onTriggerExit2D(contact, context)
                default: break
                }
            }
        }
    }

    // MARK: Timers

    func addTimer(owner: String, entity: Entity, after seconds: Double, repeating interval: Double?, _ action: Timer.Action) -> ScriptTimer {
        let id = nextTimerID
        nextTimerID += 1
        timers.append(Timer(id: id, owner: owner, entity: entity, remaining: max(seconds, 0), interval: interval.map { max($0, 0.001) },
                            action: action))
        return ScriptTimer(id: id)
    }

    func cancel(_ timer: ScriptTimer) {
        for entry in timers where entry.id == timer.id { entry.cancelled = true }
    }

    var timerCount: Int { timers.filter { !$0.cancelled && !$0.done }.count }

    private func fireTimers(owner: String, world: World, game: GameContext, dt: Double) {
        guard !timers.isEmpty else { return }
        var due: [Timer] = []
        for timer in timers where timer.owner == owner && !timer.cancelled {
            timer.remaining -= dt
            while timer.remaining <= 1e-9 {
                due.append(timer)
                guard let interval = timer.interval else { break }
                timer.remaining += interval
            }
        }
        for timer in due where timer.interval == nil { timer.done = true }
        timers.removeAll { $0.cancelled || $0.done }
        for timer in due {
            // A timer cancelled by an earlier one's callback doesn't fire.
            guard !timer.cancelled, world.isAlive(timer.entity) else { continue }
            switch timer.action {
            case .closure(let body): body(world, game)
            case .send(let name, let value): send(name, to: timer.entity, value: value, from: timer.entity)
            case .despawn(let target): world.despawn(target)
            }
        }
    }
}
