#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EnginePhysics
import EngineRendering
import EngineScene
import EngineGameplay

// The play-mode weapon system ("weapons", `.update`; Roadmap 6B). Each frame it:
//
// 1. Reads the player's input for wielders with `Weapon.playerInput`: the `fire` action holds
//    the trigger, `reload` reloads, `aimDownSights` aims (narrower spread). They aim along the
//    active camera (`Weapon.useCamera`) from `Weapon.aimHeight` above the wielder, else along its
//    forward. NPCs and scripts use `World.setTrigger` / `aimWeapon` / `fireWeapon` instead.
// 2. Runs `World.updateWeapons`: triggers, bursts, charging, reloads; hitscan shots resolve at
//    once against hurtboxes and a physics raycast (`WeaponState.trace`); projectiles are
//    dynamic sphere bodies with continuous collision (`RigidBody.continuous`), so a fast round
//    stops at a thin wall instead of passing through it.
// 3. Plays the hooks of new weapon events: muzzle VFX at the muzzle (a `Muzzle` entity under
//    the wielder, or `effects.muzzleBone`), tracers toward what each pellet hit, impact VFX on
//    geometry (hits on units get their damage type's effects from the combat system), and the
//    fire / reload / empty / charge sounds. A client mirror's own shots play here as soon as
//    they are predicted.
// 4. Points the wielder's `aim` IK node (`effects.aim.ik` on its `Animator`, made from
//    `aim.bones` when missing) at what it aims at, weighted by `aim.weight`.

/// The state of the "weapons" system. `World.gameplay?.weapons` while playing.
@MainActor
public final class WeaponSystem {
    public static let systemName = "weapons"

    public var enabled = true
    /// Plays VFX and sounds for weapon events; off: shots and damage only.
    public var effects = true
    /// Points wielders' aim IK nodes.
    public var drivesIK = true
    /// The physics layers rays and projectiles hit.
    public var mask: UInt32 = .max

    /// The default bindings: fire on the left mouse button and the right trigger, aim down
    /// sights on the right button and the left trigger, reload on R and the gamepad's east button.
    public static var defaultBindings: InputBindings {
        var bindings = InputBindings()
        bindings.buttons.append(.init("fire", [.mouseButton(.left), .gamepadAxis(.rightTrigger, .positive)]))
        bindings.buttons.append(.init("aimDownSights", [.mouseButton(.right), .gamepadAxis(.leftTrigger, .positive)]))
        bindings.buttons.append(.init("reload", [.key(.r), .gamepadButton(.east)]))
        return bindings
    }

    /// The actions wielders with `playerInput` use. Rebind them or replace the bindings.
    public let actions: InputActions
    /// Events whose effects played in the last update.
    public private(set) var recent: [WeaponEvent] = []

    let input: Input?
    let assets: () -> AssetDatabase?
    let physics: () -> PhysicsWorld?
    private var processed: Int
    private var spawned: [(entity: Entity, remaining: Float)] = []
    /// Projectile bodies' last positions, for the impact ray after a continuous sweep stopped them.
    private var lastPositions: [Entity: Vec3] = [:]

    init(input: Input?, assets: @escaping () -> AssetDatabase?, physics: @escaping () -> PhysicsWorld?, startingAfter sequence: Int) {
        self.input = input
        self.assets = assets
        self.physics = physics
        actions = InputActions(bindings: Self.defaultBindings)
        processed = sequence
    }

    /// Installs the physics hooks on `world.weapons`: the raycast, projectile bodies, their
    /// positions and impacts.
    func install(on world: World) {
        let state = world.weapons
        state.trace = { [unowned self] world, origin, direction, distance, shooter in
            guard let physics = physics() else { return nil }
            return Self.trace(physics, world, origin, direction, distance, shooter: shooter, mask: mask)
        }
        state.launchProjectile = { [unowned self] world, launch in
            guard physics() != nil else { return nil }
            return spawnProjectile(launch, in: world)
        }
        state.projectilePosition = { world, entity in
            guard world.isAlive(entity) else { return nil }
            let m = world.worldMatrix(of: entity)
            return Vec3(m.c3.x, m.c3.y, m.c3.z)
        }
        state.projectileImpact = { [unowned self] world, entity in projectileImpact(entity, in: world) }
        if let physics = physics() { state.gravity = physics.gravity }
    }

    /// The nearest physics body along a ray that isn't the shooter's (or a part of it), nor a trigger.
    static func trace(_ physics: PhysicsWorld, _ world: World, _ origin: Vec3, _ direction: Vec3, _ distance: Float, shooter: Entity,
                      mask: UInt32) -> WeaponTraceHit? {
        let own = world.damageable(shooter) ?? shooter
        // Units with hurtboxes are hit through those (head shots), not through their bodies.
        var armored = Set<Entity>()
        world.query(Hurtbox.self) { e, h in if h.enabled, let victim = world.damageable(e) { armored.insert(victim) } }
        for hit in physics.raycastAll(Ray(origin: origin, direction: direction), maxDistance: distance, filter: QueryFilter(mask: mask)) {
            if let entity = hit.entity, world.isAlive(entity) {
                if entity == shooter || entity == own || world.isDescendant(entity, of: own) { continue }
                if world.get(WeaponProjectileTag.self, for: entity) != nil { continue }
                if let victim = world.damageable(entity), armored.contains(victim) { continue }
            }
            return WeaponTraceHit(point: hit.point, normal: hit.normal, distance: hit.distance, entity: hit.entity)
        }
        return nil
    }

    private func spawnProjectile(_ launch: WeaponProjectileLaunch, in world: World) -> Entity {
        let s = launch.settings
        // Mass from the sphere's volume: density = mass / (4/3 π r³).
        let volume = 4 / 3 * Float.pi * s.radius * s.radius * s.radius
        let entity = world.spawn(Transform(position: launch.origin, rotation: .lookRotation(forward: launch.velocity)), Name("Projectile"),
                                 RigidBody(.dynamic, linearVelocity: launch.velocity, linearDamping: 0, angularDamping: 0, gravityScale: s.gravity,
                                           allowSleep: false, continuous: s.continuous),
                                 Collider(.sphere(radius: s.radius), density: max(s.mass / max(volume, 1e-9), 1e-3), mask: mask),
                                 WeaponProjectileTag(shooter: launch.shooter))
        if !s.prefab.isEmpty, let visual = world.weapons.spawnVisual?(s.prefab, world) { world.setParent(visual, to: entity) }
        lastPositions[entity] = launch.origin
        return entity
    }

    /// What the physics stopped `entity` on: a contact that began this frame, else the first
    /// thing along the way it flew (a continuous sweep stops it just short of the surface).
    private func projectileImpact(_ entity: Entity, in world: World) -> WeaponTraceHit? {
        guard let physics = physics(), world.isAlive(entity) else { return nil }
        let shooter = world.get(WeaponProjectileTag.self, for: entity)?.shooter ?? entity
        let m = world.worldMatrix(of: entity)
        let now = Vec3(m.c3.x, m.c3.y, m.c3.z)
        let before = lastPositions[entity] ?? now
        lastPositions[entity] = now
        let radius: Float
        if case .sphere(let r)? = world.get(Collider.self, for: entity)?.shape { radius = r } else { radius = 0.05 }
        for event in physics.events where event.kind == .collisionBegan && (event.entityA == entity || event.entityB == entity) {
            let other = event.entityA == entity ? event.entityB : event.entityA
            if let other, other == shooter || world.isDescendant(other, of: world.damageable(shooter) ?? shooter) { continue }
            let normal = event.entityA == entity ? -event.normal : event.normal
            return WeaponTraceHit(point: event.point, normal: normal, distance: length(event.point - before), entity: other)
        }
        // The sweep: along the motion (or the velocity, when it stopped) a little past the radius.
        let velocity = physics.body(for: entity).map { physics.linearVelocity(of: $0) } ?? .zero
        var motion = now - before
        if length(motion) < 1e-5 { motion = velocity }
        guard length(motion) > 1e-6 else { return nil }
        let direction = normalize(motion)
        let reach = length(now - before) + radius * 2 + physics.linearSlop * 4
        guard let hit = Self.trace(physics, world, before, direction, reach, shooter: shooter, mask: mask), hit.entity != entity else { return nil }
        // Only when the round really stopped there (it is within reach of the surface).
        let toSurface = dot(hit.point - now, direction)
        guard toSurface <= radius * 2 + physics.linearSlop * 4 else { return nil }
        return hit
    }

    // MARK: Update

    func update(_ world: World) {
        let dt = world.time.delta
        recent.removeAll(keepingCapacity: true)
        expire(world, world.time.unscaledDelta)
        if let input { actions.update(input) }
        if enabled { readInput(world) }
        if enabled { world.updateWeapons(dt: dt) }
        lastPositions = lastPositions.filter { world.isAlive($0.key) }
        let events = Array(world.weapons.events(after: processed))
        processed = world.weapons.lastSequence
        for event in events {
            recent.append(event)
            if effects { play(event, in: world) }
        }
        if drivesIK { driveAimIK(world) }
    }

    /// The active camera's view: where it is and the way it looks.
    static func cameraView(in world: World) -> (origin: Vec3, direction: Vec3)? {
        guard let camera = RenderPrep.findCamera(in: world) else { return nil }
        let m = camera.world
        let direction = -Vec3(m.c2.x, m.c2.y, m.c2.z)
        guard length(direction) > 1e-6 else { return nil }
        return (Vec3(m.c3.x, m.c3.y, m.c3.z), normalize(direction))
    }

    private func readInput(_ world: World) {
        var wielders: [(Entity, Weapon)] = []
        let state = world.weapons
        world.query(Weapon.self) { e, w in
            // A client mirror drives only its own player; a server takes aims from requests.
            if w.playerInput, state.isAuthority || e == state.localWielder { wielders.append((e, w)) }
        }
        guard !wielders.isEmpty else { return }
        let view = Self.cameraView(in: world)
        for (entity, weapon) in wielders {
            let m = world.worldMatrix(of: entity)
            let eye = Vec3(m.c3.x, m.c3.y + weapon.aimHeight, m.c3.z)
            if weapon.useCamera, let view {
                // From the eye toward what the camera's center looks at (a third-person camera
                // behind the shoulder still hits the crosshair).
                let far = view.origin + view.direction * 200
                let target = physics().flatMap { Self.trace($0, world, view.origin, view.direction, 200, shooter: entity, mask: mask)?.point } ?? far
                let toTarget = target - eye
                world.aimWeapon(entity, origin: eye, direction: length(toTarget) > 0.5 ? toTarget : view.direction)
            } else {
                let f = m * Vec4(world.weapons.forward.x, world.weapons.forward.y, world.weapons.forward.z, 0)
                world.aimWeapon(entity, origin: eye, direction: Vec3(f.x, f.y, f.z))
            }
            guard input != nil else { continue }
            world.setTrigger(actions.isPressed("fire"), for: entity)
            world.setWeaponStance(entity, aiming: actions.isPressed("aimDownSights"))
            if actions.wasPressed("reload") { world.reloadWeapon(entity) }
        }
    }

    // MARK: Effects

    /// Where `shooter`'s shots leave the weapon: its muzzle entity, else the aim's origin.
    public static func muzzle(of shooter: Entity, _ definition: WeaponDefinition?, in world: World) -> Vec3? {
        let name = definition?.effects.muzzleBone ?? "Muzzle"
        guard !name.isEmpty, world.isAlive(shooter), let muzzle = CombatSystem.descendant(named: name, of: shooter, in: world) else { return nil }
        let m = world.worldMatrix(of: muzzle)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    private func play(_ event: WeaponEvent, in world: World) {
        let definition = world.weapons.definition(event.weapon)
        guard let effects = definition?.effects else { return }
        let lifetime = effects.lifetime
        switch event.kind {
        case .fired:
            let muzzle = Self.muzzle(of: event.shooter, definition, in: world) ?? event.origin
            spawnVFX(effects.muzzle, at: muzzle, facing: event.direction, lifetime: lifetime, in: world)
            playSound(effects.fire, at: muzzle, in: world)
            if !effects.tracer.isEmpty, definition?.delivery == .hitscan {
                for direction in event.directions { spawnVFX(effects.tracer, at: muzzle, facing: direction, lifetime: lifetime, in: world) }
            }
        case .impact:
            spawnVFX(effects.impact, at: event.point, facing: event.normal, lifetime: lifetime, in: world)
        case .reloadStarted:
            playSound(effects.reload, at: position(of: event.shooter, in: world), in: world)
        case .empty:
            playSound(effects.empty, at: position(of: event.shooter, in: world), in: world)
        case .chargeStarted:
            playSound(effects.charge, at: position(of: event.shooter, in: world), in: world)
        case .hit, .projectileLaunched, .reloaded, .equipped:
            break
        }
    }

    private func position(of entity: Entity, in world: World) -> Vec3 {
        guard world.isAlive(entity) else { return .zero }
        let m = world.worldMatrix(of: entity)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    private func spawnVFX(_ path: String, at point: Vec3, facing direction: Vec3, lifetime: Float, in world: World) {
        guard !path.isEmpty, let database = assets(), let id = database.assetID(forScriptValue: path) else { return }
        let reference = database.asset(id)?.main.map { AssetReference(id, subAsset: $0) } ?? database.references(of: .prefab).first { $0.asset == id }
        guard let reference, let prefab = database.prefab(reference) else { return }
        let rotation: Quat = length(direction) > 1e-6 ? .lookRotation(forward: direction) : .identity
        let root = world.spawn(Transform(position: point, rotation: rotation), Name("Weapon Effect"))
        world.instantiate(prefab, under: root)
        spawned.append((root, lifetime))
    }

    private func playSound(_ path: String, at point: Vec3, in world: World) {
        guard !path.isEmpty, let database = assets(), let id = database.assetID(forScriptValue: path) else { return }
        AudioSystem.registerComponents()
        let emitter = AudioEmitter(clip: AssetReference(id).description, volume: 1, pitch: 1, loop: false, isPlaying: true)
        spawned.append((world.spawn(Transform(position: point), Name("Weapon Sound"), emitter), 4))
    }

    private func expire(_ world: World, _ dt: Float) {
        guard !spawned.isEmpty else { return }
        var kept: [(entity: Entity, remaining: Float)] = []
        for var item in spawned where world.isAlive(item.entity) {
            item.remaining -= dt
            let ended = world.get(AudioEmitter.self, for: item.entity).map { !$0.isPlaying } == true
            if item.remaining <= 0 || ended { world.despawn(item.entity) } else { kept.append(item) }
        }
        spawned = kept
    }

    // MARK: Aim IK

    /// Points each armed wielder's aim IK node at its aim (`aim.distance` ahead, or what the
    /// aim ray hits), adding the node from `aim.bones` when the Animator has none of that name.
    private func driveAimIK(_ world: World) {
        for (entity, runtime) in world.weapons.runtimes.sorted(by: { $0.key.index < $1.key.index }) {
            guard world.isAlive(entity), let d = world.weapons.definition(runtime.key), !d.aim.ik.isEmpty,
                  let animatorEntity = VisualScriptEngineSupport.find(Animator.self, from: entity, in: world) else { continue }
            let aim = world.weaponAim(of: entity)
            let direction = WeaponRuntime.direction(aim.direction, offset: runtime.recoil)
            let target = aim.origin + direction * d.aim.distance
            world.modify(Animator.self, for: animatorEntity) { animator in
                if animator.ikNode(d.aim.ik) == nil {
                    guard !d.aim.bones.isEmpty else { return }
                    var nodes = animator.ik ?? []
                    nodes.append(AnimationIKNode(name: d.aim.ik, type: .aim, bones: d.aim.bones, weight: d.aim.weight))
                    animator.ik = nodes
                }
                animator.setIKTarget(d.aim.ik, target)
                animator.setIKWeight(d.aim.ik, d.aim.weight)
            }
        }
    }

    /// Lets go of every wielder's aim IK (the weapon was put away or the system removed).
    func reset(_ world: World) {
        for (entity, runtime) in world.weapons.runtimes {
            guard world.isAlive(entity), let d = world.weapons.definition(runtime.key), !d.aim.ik.isEmpty,
                  let animatorEntity = VisualScriptEngineSupport.find(Animator.self, from: entity, in: world) else { continue }
            world.modify(Animator.self, for: animatorEntity) { $0.setIKWeight(d.aim.ik, 0) }
        }
        for item in spawned where world.isAlive(item.entity) { world.despawn(item.entity) }
        spawned = []
    }
}

/// Marks a projectile body (weapon rays and other rounds pass through it) and who fired it.
public struct WeaponProjectileTag: Component, Equatable, Sendable {
    public static let componentName = "WeaponProjectileTag"
    /// Rounds only live while playing.
    public static var isSerialized: Bool { false }
    public var shooter: Entity
    public init(shooter: Entity) { self.shooter = shooter }
    public init(from decoder: any Decoder) throws { shooter = Entity(index: 0, generation: 0) }
    public func encode(to encoder: any Encoder) throws {}
}
