#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineBackends
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

/// A component with its own code: the simplest way to give entities behavior.
///
/// Declare the fields the inspector edits and the hooks you need. Scripts in the game target
/// register themselves (the generated script registry calls `game.discoveredScript`); call
/// `game.script(Bomb.self, icon:stage:)` in the entry point only for an icon, another stage, or
/// a type the scan skips (generic, nested, private). While the game plays, the hooks run for
/// every entity that has the component; changes to `self` are saved.
///
/// ```swift
/// public struct Bomb: Script, Equatable, Sendable {
///     public var fuse: Double = 3
///     public var spin: Float = 1
///
///     public init() {}
///
///     public mutating func start(_ context: ScriptContext) {
///         context.after(fuse, send: "explode")              // a custom event to this entity
///     }
///
///     public mutating func update(_ context: ScriptContext) {
///         context.transform.rotation = Quat(angle: spin * context.dt, axis: Vec3(0, 1, 0)) * context.transform.rotation
///     }
///
///     public mutating func onCollisionEnter(_ contact: ScriptContact, _ context: ScriptContext) {
///         if context.world.hasTag("player", contact.other) { context.send("explode", to: context.entity) }
///     }
///
///     public mutating func onEvent(_ event: ScriptEvent, _ context: ScriptContext) {
///         guard event.name == "explode" else { return }
///         context.spawn("Effects/Explosion.vfx", at: context.transform.position)
///         context.send("bombExploded", value: .entity(context.entity))   // every script and graph
///         context.destroy()
///     }
/// }
/// ```
///
/// Every hook is optional. Lifecycle: `start` (once, before the entity's first `update`: when
/// play begins or the script appears), `update` (every frame), `fixedUpdate` (every physics
/// step), `lateUpdate` (after the frame's other systems), `onDestroy` (the entity was despawned
/// or the component removed; runs the next frame, on the last value, with the entity already
/// gone). Physics: `onCollisionEnter` / `Stay` / `Exit` and `onTriggerEnter` / `Stay` /
/// `Exit`, with `2D` variants (stay runs once per frame per ongoing contact). Custom events: `onEvent`, for events sent by `ScriptContext.send`, visual scripts'
/// Send Event node or `world.sendScriptEvent`. These are the events visual scripts react to,
/// with the same timing. Hooks other than the per-frame ones see only entities whose `start`
/// ran. Ending play doesn't run `onDestroy` (as with visual scripts); a game code hot reload
/// keeps which entities started, so `start` doesn't run again.
///
/// The component name (scene files, Add Component) defaults to the type's name; set
/// `static let componentName` before renaming a type that saved scenes use.
///
/// A script is an ordinary component and systems underneath (`GameModule.component` plus
/// `GameModule.system`s named `script.<componentName>`, `….fixedUpdate` and `….lateUpdate`);
/// write those directly when a system has to work over several component types at once or
/// needs a specific order.
public protocol Script: Component {
    /// The component as Add Component creates it.
    init()

    /// Runs once per entity before its first `update`: when play begins, or when the entity
    /// (or this component) appears while playing.
    @MainActor mutating func start(_ context: ScriptContext)

    /// Runs every frame while the game plays, once per entity that has this script. Read and
    /// change the entity through `context` (its transform, other components, input, time).
    /// Changing this same component through `context.world` is overwritten when the hook
    /// returns: change `self` instead. (The same holds for every hook.)
    @MainActor mutating func update(_ context: ScriptContext)

    /// Runs every fixed physics step (`context.dt` is the step).
    @MainActor mutating func fixedUpdate(_ context: ScriptContext)

    /// Runs every frame after `update` and the frame's other systems (cameras that follow).
    @MainActor mutating func lateUpdate(_ context: ScriptContext)

    /// Runs once after the entity was despawned or this component removed (the next frame),
    /// on the component's last value. `context.entity` is no longer alive.
    @MainActor mutating func onDestroy(_ context: ScriptContext)

    /// This entity's 3D collider started touching another.
    @MainActor mutating func onCollisionEnter(_ contact: ScriptContact, _ context: ScriptContext)
    /// Still touching: every frame after the enter one until the exit (the contact as it entered).
    @MainActor mutating func onCollisionStay(_ contact: ScriptContact, _ context: ScriptContext)
    /// They stopped touching.
    @MainActor mutating func onCollisionExit(_ contact: ScriptContact, _ context: ScriptContext)
    /// Something entered this entity's 3D trigger (or this entity entered one).
    @MainActor mutating func onTriggerEnter(_ contact: ScriptContact, _ context: ScriptContext)
    /// Still inside: every frame after the enter one until the exit.
    @MainActor mutating func onTriggerStay(_ contact: ScriptContact, _ context: ScriptContext)
    /// It left.
    @MainActor mutating func onTriggerExit(_ contact: ScriptContact, _ context: ScriptContext)
    /// The 2D versions (`Collider2D`); `point` and `normal` have z = 0.
    @MainActor mutating func onCollisionEnter2D(_ contact: ScriptContact, _ context: ScriptContext)
    @MainActor mutating func onCollisionStay2D(_ contact: ScriptContact, _ context: ScriptContext)
    @MainActor mutating func onCollisionExit2D(_ contact: ScriptContact, _ context: ScriptContext)
    @MainActor mutating func onTriggerEnter2D(_ contact: ScriptContact, _ context: ScriptContext)
    @MainActor mutating func onTriggerStay2D(_ contact: ScriptContact, _ context: ScriptContext)
    @MainActor mutating func onTriggerExit2D(_ contact: ScriptContact, _ context: ScriptContext)

    /// A custom event sent to this entity or to everyone: by `ScriptContext.send`, a visual
    /// script's Send Event node, `world.sendScriptEvent`, or an `after(_:send:)` timer.
    @MainActor mutating func onEvent(_ event: ScriptEvent, _ context: ScriptContext)
}

extension Script {
    @MainActor public mutating func start(_ context: ScriptContext) {}
    @MainActor public mutating func update(_ context: ScriptContext) { ScriptHookProbe.defaultRan = true }
    @MainActor public mutating func fixedUpdate(_ context: ScriptContext) { ScriptHookProbe.defaultRan = true }
    @MainActor public mutating func lateUpdate(_ context: ScriptContext) { ScriptHookProbe.defaultRan = true }
    @MainActor public mutating func onDestroy(_ context: ScriptContext) {}
    @MainActor public mutating func onCollisionEnter(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onCollisionStay(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onCollisionExit(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerEnter(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerStay(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerExit(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onCollisionEnter2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onCollisionStay2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onCollisionExit2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerEnter2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerStay2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onTriggerExit2D(_ contact: ScriptContact, _ context: ScriptContext) {}
    @MainActor public mutating func onEvent(_ event: ScriptEvent, _ context: ScriptContext) {}
}

/// A collision or trigger contact, as a `Script`'s physics hooks see it.
public struct ScriptContact: Equatable, Sendable {
    /// The other entity (`.invalid` when its body has none).
    public var other: Entity
    /// Where they touch, in world space (collision enter only; zero otherwise).
    public var point: Vec3
    /// The contact normal, pointing from this entity toward the other (collision enter only).
    public var normal: Vec3
    /// How fast the two closed along the normal, m/s (3D collision enter only; zero otherwise).
    public var speed: Float

    public init(other: Entity, point: Vec3 = .zero, normal: Vec3 = .zero, speed: Float = 0) {
        self.other = other
        self.point = point
        self.normal = normal
        self.speed = speed
    }
}

/// A custom event, as `Script.onEvent` gets it.
public struct ScriptEvent: Equatable, Sendable {
    public var name: String
    /// The entity that sent it (`.invalid` from code outside scripts).
    public var sender: Entity
    public var value: VisualScriptValue

    public init(name: String, sender: Entity = .invalid, value: VisualScriptValue = .none) {
        self.name = name
        self.sender = sender
        self.value = value
    }
}

/// A running `ScriptContext.after` / `every` timer, for `ScriptContext.cancel`.
public struct ScriptTimer: Hashable, Sendable {
    public let id: Int
}

/// What a `Script`'s hooks get: its entity, the world, the frame's time and input, and helpers
/// for the everyday jobs (finding, spawning and destroying entities, events, timers, sounds,
/// raycasts).
@MainActor
public struct ScriptContext {
    /// The entity this script is on.
    public let entity: Entity
    /// The world the entity lives in.
    public let world: World
    /// The host's game services (input, log, scene switching).
    public let game: GameContext
    /// The script's component name, used to label log lines.
    public let scriptName: String

    public init(entity: Entity, world: World, game: GameContext, scriptName: String) {
        self.entity = entity
        self.world = world
        self.game = game
        self.scriptName = scriptName
    }

    /// Seconds since the last frame (the fixed step in `fixedUpdate`).
    public var dt: Float { world.time.delta }
    /// Seconds since play started.
    public var time: Float { Float(world.time.elapsed) }
    /// The game's input (keys, mouse, gamepads).
    public var input: Input { game.input }

    /// The entity's transform. Setting it adds one when the entity has none; reading it from an
    /// entity without one gives the identity transform.
    public var transform: Transform {
        get { world.get(Transform.self, for: entity) ?? Transform() }
        nonmutating set {
            if world.modify(Transform.self, for: entity, { $0 = newValue }) == nil { world.add(newValue, to: entity) }
        }
    }

    /// Another component of this entity, or nil when it has none.
    public func get<C: Component>(_ type: C.Type) -> C? { world.get(type, for: entity) }

    /// Edits another component of this entity in place; returns nil when it has none.
    @discardableResult
    public func modify<C: Component, R>(_ type: C.Type, _ body: (inout C) throws -> R) rethrows -> R? {
        try world.modify(type, for: entity, body)
    }

    /// Writes a line to the editor's console, labeled with the script's name.
    public func log(_ message: String) { game.log("[\(scriptName)] \(message)") }

    // MARK: Finding entities

    /// The first entity named `name` (its `Name` component), if any.
    public func find(named name: String) -> Entity? { world.firstEntity(named: name) }

    /// Every entity named `name`.
    public func findAll(named name: String) -> [Entity] {
        var found: [Entity] = []
        world.query(Name.self) { entity, n in if n.value == name { found.append(entity) } }
        return found
    }

    /// The first entity tagged `tag` (its Tag component lists it), if any.
    public func find(tagged tag: String) -> Entity? { world.firstEntity(taggedWith: tag) }

    /// Every entity tagged `tag`.
    public func findAll(tagged tag: String) -> [Entity] { world.entities(taggedWith: tag) }

    // MARK: Spawning and destroying

    /// The project's assets, when the host has them (the editor, exported games, GameRunner).
    public var assets: AssetDatabase? { ScriptRuntime.existing(for: world)?.assets }

    /// Spawns a copy of `prefab` (a .prefab, model, mesh build or .vfx: a path under Assets/ or
    /// "asset:<id>") at `position`, as a root entity. Logs and returns nil when it can't.
    @discardableResult
    public func spawn(_ prefab: String, at position: Vec3 = .zero, rotation: Quat = .identity) -> Entity? {
        guard let assets else {
            log("can't spawn '\(prefab)': no assets in this host")
            return nil
        }
        do {
            return try world.spawnPrefab(prefab, assets: assets, at: position, rotation: rotation)
        } catch {
            log("can't spawn '\(prefab)': \(error)")
            return nil
        }
    }

    /// Despawns `target` (default: this entity) and its children, now or after `seconds`.
    /// Safe inside hooks and queries: the world applies it when the running query ends.
    public func destroy(_ target: Entity? = nil, after seconds: Double = 0) {
        let target = target ?? entity
        if seconds > 0 {
            _ = ScriptRuntime.get(for: world).addTimer(owner: scriptName, entity: target, after: seconds, repeating: nil, .despawn(target))
        } else {
            world.despawn(target)
        }
    }

    // MARK: Events

    /// Sends the custom event `name` to `target`'s scripts and visual script (nil: every script
    /// and graph), with this entity as the sender. Swift scripts get it in `onEvent`, graphs in
    /// On Custom Event nodes. Delivered right away; to a script that is running a hook right
    /// now (sending to yourself), when that hook returns.
    public func send(_ name: String, to target: Entity? = nil, value: VisualScriptValue = .none) {
        ScriptRuntime.get(for: world).send(name, to: target, value: value, from: entity)
    }

    // MARK: Timers

    /// Calls `body` with this entity's script `S` (usually this one) once, `seconds` from now.
    /// Write the closure's parameter types: `context.after(2) { (bomb: inout Bomb, context) in bomb.armed = true }`.
    /// Ends with play, when the entity or script goes away, and when game code is reloaded
    /// (the closure is the old code): use `after(_:send:)` for timers that survive reloads.
    @discardableResult
    public func after<S: Script>(_ seconds: Double, _ body: @escaping @MainActor (inout S, ScriptContext) -> Void) -> ScriptTimer {
        timer(seconds, repeating: nil, body)
    }

    /// Calls `body` with this entity's script `S` every `seconds` (first `seconds` from now).
    @discardableResult
    public func every<S: Script>(_ seconds: Double, _ body: @escaping @MainActor (inout S, ScriptContext) -> Void) -> ScriptTimer {
        timer(seconds, repeating: seconds, body)
    }

    /// Sends the custom event `event` to this entity (its scripts and graph) once, `seconds`
    /// from now. Kept across game code reloads.
    @discardableResult
    public func after(_ seconds: Double, send event: String, value: VisualScriptValue = .none) -> ScriptTimer {
        ScriptRuntime.get(for: world).addTimer(owner: scriptName, entity: entity, after: seconds, repeating: nil, .send(event, value))
    }

    /// Sends `event` to this entity every `seconds`.
    @discardableResult
    public func every(_ seconds: Double, send event: String, value: VisualScriptValue = .none) -> ScriptTimer {
        ScriptRuntime.get(for: world).addTimer(owner: scriptName, entity: entity, after: seconds, repeating: seconds, .send(event, value))
    }

    /// Stops a timer.
    public func cancel(_ timer: ScriptTimer) {
        ScriptRuntime.existing(for: world)?.cancel(timer)
    }

    private func timer<S: Script>(_ seconds: Double, repeating: Double?, _ body: @escaping @MainActor (inout S, ScriptContext) -> Void) -> ScriptTimer {
        let runtime = ScriptRuntime.get(for: world)
        let entity = entity
        return runtime.addTimer(owner: S.componentName, entity: entity, after: seconds, repeating: repeating, .closure { [weak runtime] world, game in
            runtime?.run(S.self, entity, world: world, game: game, body)
        })
    }

    // MARK: Physics, sound

    /// The 3D physics world playing, if the scene has one.
    public var physics: PhysicsWorld? { ScriptRuntime.existing(for: world)?.physics ?? world.attachedPhysics }
    /// The 2D physics world playing, if the scene has one.
    public var physics2D: PhysicsWorld2D? { ScriptRuntime.existing(for: world)?.physics2D }

    /// The first 3D collider along the ray from `origin` in `direction` within `distance`,
    /// skipping this entity's own body; nil when nothing is hit or there is no 3D physics.
    public func raycast(from origin: Vec3, direction: Vec3, distance: Float = 100) -> RaycastHit? {
        guard let physics, length(direction) > 1e-6 else { return nil }
        let own = physics.body(for: entity).map { [$0] } ?? []
        return physics.raycast(Ray(origin: origin, direction: direction), maxDistance: distance, filter: QueryFilter(excluding: own))
    }

    /// Plays `sound` (an audio file or .sfx: a path under Assets/ or "asset:<id>") once at
    /// `position` (default: this entity's world position), as a temporary entity. Logs and
    /// returns nil when it can't.
    @discardableResult
    public func playSound(_ sound: String, at position: Vec3? = nil, volume: Float = 1, pitch: Float = 1) -> Entity? {
        guard let assets else {
            log("can't play '\(sound)': no assets in this host")
            return nil
        }
        let spot: Vec3
        if let position {
            spot = position
        } else if world.isAlive(entity) {
            let m = world.worldMatrix(of: entity)
            spot = Vec3(m.c3.x, m.c3.y, m.c3.z)
        } else {
            spot = .zero
        }
        do {
            return try world.playSound(sound, assets: assets, at: spot, volume: volume, pitch: pitch)
        } catch {
            log("can't play '\(sound)': \(error)")
            return nil
        }
    }
}

extension GameModule {
    /// Registers a `Script`: its component (created with `init()` by Add Component, with an
    /// optional editor icon, see `icon(_:for:)`) and its systems: `script.<componentName>` in
    /// `stage` calls `update` (and, in `.update`, runs the start, destroy, physics, event and
    /// timer hooks first; another `stage` adds `script.<componentName>.events` in `.update`
    /// for those), `script.<componentName>.fixedUpdate` and `script.<componentName>.lateUpdate`.
    /// The per-frame hooks a type doesn't implement stop being called after their first call.
    public func script<S: Script>(_ type: S.Type, icon: String? = nil, stage: SystemStage = .update) {
        component(type) { S() }
        if let icon { self.icon(icon, for: S.componentName) }
        let name = S.componentName
        let implemented = ScriptHookImplemented()

        func updateAll(_ world: World, _ game: GameContext, _ runtime: ScriptRuntime, _ state: ScriptRuntime.TypeState) {
            guard implemented.update != false else { return }
            let all = state.started.count == world.count(of: S.self)
            world.queryMutating(S.self) { entity, script in
                guard implemented.update != false, all || state.started.contains(entity) else { return }
                ScriptHookProbe.defaultRan = false
                runtime.run(&script, entity, world: world, game: game) { $0.update($1) }
                if implemented.update == nil { implemented.update = !ScriptHookProbe.defaultRan }
            }
        }

        system("script.\(name)", stage: stage) { world, game in
            let runtime = ScriptRuntime.get(for: world)
            if stage == .update {
                let state = runtime.beginFrame(S.self, world: world, game: game)
                updateAll(world, game, runtime, state)
            } else if let state = runtime.types[name] {
                updateAll(world, game, runtime, state)
            }
        }
        if stage != .update {
            system("script.\(name).events", stage: .update) { world, game in
                _ = ScriptRuntime.get(for: world).beginFrame(S.self, world: world, game: game)
            }
        }
        for (hookStage, suffix) in [(SystemStage.fixedUpdate, "fixedUpdate"), (.lateUpdate, "lateUpdate")] {
            system("script.\(name).\(suffix)", stage: hookStage) { world, game in
                let known = hookStage == .fixedUpdate ? implemented.fixedUpdate : implemented.lateUpdate
                guard known != false, let runtime = ScriptRuntime.existing(for: world), let state = runtime.types[name],
                      !state.started.isEmpty else { return }
                world.queryMutating(S.self) { entity, script in
                    guard state.started.contains(entity) else { return }
                    let known = hookStage == .fixedUpdate ? implemented.fixedUpdate : implemented.lateUpdate
                    guard known != false else { return }
                    ScriptHookProbe.defaultRan = false
                    runtime.run(&script, entity, world: world, game: game) { script, context in
                        if hookStage == .fixedUpdate { script.fixedUpdate(context) } else { script.lateUpdate(context) }
                    }
                    if known == nil {
                        if hookStage == .fixedUpdate {
                            implemented.fixedUpdate = !ScriptHookProbe.defaultRan
                        } else {
                            implemented.lateUpdate = !ScriptHookProbe.defaultRan
                        }
                    }
                }
            }
        }
        scriptCleanups.append { world in
            ScriptRuntime.existing(for: world)?.remove(S.self)
            world.clearRemovalObserver(S.self)
        }
    }
}
