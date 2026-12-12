#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Weapons in a world (Roadmap 6B): the `Weapon` component on a wielder, the world's weapon state
// (`World.weapons`: definitions, each wielder's `WeaponRuntime`, projectiles in flight, the event
// log) and the API: triggers, aim, reloads, single shots, and what a shot hits.
//
// - Which weapon: `Weapon.weapon` (a `.weapon` path), else the equipped item's: the first of
//   `Weapon.slot` (or mainHand, ranged, offHand) holding an item whose definition names a
//   `weapon` (item tables' `weapon` column). Each item instance keeps its own magazine when
//   weapons are swapped (in memory, not saved).
// - Ammo: rounds come from the wielder's bags when the weapon names an `ammo.item` (taken with
//   `World.takeItems` as reloads use them), else from `Weapon.reserve` (-1: endless).
// - Hitscan: a ray from the aim's origin, against world geometry (`WeaponState.trace`, a
//   physics raycast the play-mode weapon system installs) and every enabled `Hurtbox` of a
//   living `Health` (the shooter's and its team's are passed through). The nearest wins: a
//   hurtbox is damaged through `World.applyDamage` with its region multiplier (head shots),
//   falloff over distance and the charge; geometry with a `Health` above it is damaged too,
//   other geometry logs an impact.
// - Projectiles: `WeaponState.launchProjectile` (installed by the play-mode weapon system) makes
//   a dynamic physics body with continuous collision; each update the segment it flew is tested
//   against hurtboxes and `WeaponState.projectileImpact` reports what the physics stopped it on
//   (the continuous sweep or a contact). Without physics, the round flies here with the same
//   ballistics and stops at what `trace` finds along each step.
// - A client mirror (`isAuthority = false`, EngineNet WeaponNet.swift) runs the runtime for its
//   own player (ammo, recoil, muzzle effects at once: predicted) but resolves no hits and
//   launches nothing; `onPredictedShot` hands each shot to the network client.

/// A wielder: the weapon it uses (or its equipped item's), its spare rounds and how it aims.
public struct Weapon: Component, Equatable, Sendable {
    public static let componentName = "Weapon"
    public static var fieldHints: [String: FieldHints] {
        ["weapon": FieldHints(tooltip: "A .weapon file; empty: the weapon of the item equipped in `slot`"),
         "slot": FieldHints(tooltip: "The equipment slot to take the weapon from (empty: mainHand, then ranged, then offHand)"),
         "reserve": FieldHints(tooltip: "Spare rounds when the weapon has no ammo item (-1: endless)"),
         "aimHeight": FieldHints(range: 0...3, step: 0.05, tooltip: "Meters above the entity shots start from when nothing aims it"),
         "playerInput": FieldHints(tooltip: "The play-mode weapon system fires, reloads and aims it from the input actions (fire, reload, aimDownSights)"),
         "useCamera": FieldHints(tooltip: "Aim along the active camera (else the entity's forward)"),
         "seed": FieldHints(tooltip: "Mixed into the weapon's seed for its random kicks and spread")]
    }

    public var weapon: String
    public var slot: String
    public var reserve: Int
    public var aimHeight: Float
    public var playerInput: Bool
    public var useCamera: Bool
    public var seed: UInt64

    public init(weapon: String = "", slot: String = "", reserve: Int = -1, aimHeight: Float = 1.5, playerInput: Bool = false, useCamera: Bool = true,
                seed: UInt64 = 0) {
        self.weapon = weapon
        self.slot = slot
        self.reserve = reserve
        self.aimHeight = aimHeight
        self.playerInput = playerInput
        self.useCamera = useCamera
        self.seed = seed
    }

    private enum CodingKeys: String, CodingKey { case weapon, slot, reserve, aimHeight, playerInput, useCamera, seed }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(weapon: try c.value(.weapon, d.weapon), slot: try c.value(.slot, d.slot), reserve: try c.value(.reserve, d.reserve),
                  aimHeight: try c.value(.aimHeight, d.aimHeight), playerInput: try c.value(.playerInput, d.playerInput),
                  useCamera: try c.value(.useCamera, d.useCamera), seed: try c.value(.seed, d.seed))
    }
}

/// What a ray or a projectile's sweep struck in the world (not a hurtbox).
public struct WeaponTraceHit: Equatable, Sendable {
    public var point: Vec3
    public var normal: Vec3
    /// Meters from the ray's origin (or the projectile's last position).
    public var distance: Float
    /// The body's entity (nil: geometry without one).
    public var entity: Entity?

    public init(point: Vec3, normal: Vec3, distance: Float, entity: Entity?) {
        self.point = point
        self.normal = normal
        self.distance = distance
        self.entity = entity
    }
}

/// A hurtbox as weapons test it: where it is (now, or where a client saw it: lag compensation).
public struct WeaponHurtbox: Equatable, Sendable {
    public var entity: Entity
    /// The entity whose `Health` it damages.
    public var victim: Entity
    public var bone: String
    public var region: String
    public var multiplier: Float
    public var volume: HitVolume

    public init(entity: Entity, victim: Entity, bone: String, region: String, multiplier: Float, volume: HitVolume) {
        self.entity = entity
        self.victim = victim
        self.bone = bone
        self.region = region
        self.multiplier = multiplier
        self.volume = volume
    }
}

/// A round to launch (what `WeaponState.launchProjectile` builds a body for).
public struct WeaponProjectileLaunch: Equatable, Sendable {
    public var shooter: Entity
    public var weapon: String
    public var origin: Vec3
    public var velocity: Vec3
    public var settings: WeaponProjectileSettings
}

/// One thing weapons did (`WeaponState.events`): the play-mode weapon system plays effects for
/// them, Visual Script events fire from them, a server sends them to clients.
public struct WeaponEvent: Equatable, Sendable {
    public enum Kind: String, Codable, CaseIterable, Sendable {
        /// A shot left the muzzle (`directions` holds each pellet's).
        case fired
        /// A pellet or projectile hit a unit (`victim`, `damage`, `region`).
        case hit
        /// It hit world geometry (`point`, `normal`, `entity` the body if it has one).
        case impact
        /// A projectile was launched (`entity` is the round).
        case projectileLaunched
        /// The trigger was pulled with nothing to fire.
        case empty
        case reloadStarted
        /// Rounds went in (`rounds`; `finished` when the reload ended).
        case reloaded
        case chargeStarted
        /// The wielder's weapon changed (`weapon` is the new one; "" none).
        case equipped
    }

    public var sequence: Int
    public var kind: Kind
    public var time: Double
    public var shooter: Entity
    /// The `.weapon` key.
    public var weapon: String
    /// The shot's number (fired, hit, impact, projectileLaunched).
    public var shot: UInt64
    public var pellet: Int
    public var origin: Vec3
    public var direction: Vec3
    public var directions: [Vec3]
    public var point: Vec3
    public var normal: Vec3
    public var victim: Entity?
    /// The projectile (projectileLaunched), the body hit (impact).
    public var entity: Entity?
    public var damage: Float
    public var distance: Float
    public var region: String
    public var killed: Bool
    public var charge: Float
    public var rounds: Int
    public var finished: Bool
    /// Started by a client mirror before the server heard of it.
    public var predicted: Bool

    public init(kind: Kind, shooter: Entity, weapon: String, shot: UInt64 = 0, pellet: Int = 0, origin: Vec3 = .zero, direction: Vec3 = .zero,
                directions: [Vec3] = [], point: Vec3 = .zero, normal: Vec3 = .zero, victim: Entity? = nil, entity: Entity? = nil, damage: Float = 0,
                distance: Float = 0, region: String = "", killed: Bool = false, charge: Float = 1, rounds: Int = 0, finished: Bool = false,
                predicted: Bool = false) {
        sequence = 0
        time = 0
        self.kind = kind
        self.shooter = shooter
        self.weapon = weapon
        self.shot = shot
        self.pellet = pellet
        self.origin = origin
        self.direction = direction
        self.directions = directions
        self.point = point
        self.normal = normal
        self.victim = victim
        self.entity = entity
        self.damage = damage
        self.distance = distance
        self.region = region
        self.killed = killed
        self.charge = charge
        self.rounds = rounds
        self.finished = finished
        self.predicted = predicted
    }
}

/// What a single shot did (`World.fireWeapon`).
public struct WeaponFireResult: Equatable, Sendable {
    public enum Failure: String, Codable, Sendable {
        case noWeapon, cooldown, reloading, empty, badAim
    }
    public var failure: Failure?
    public var shot: WeaponShotPlan?
    /// Each pellet's direction.
    public var directions: [Vec3]
    /// Hits on units (`hit`) and on geometry (`impact`).
    public var hits: [WeaponEvent]
    public var succeeded: Bool { failure == nil }

    public init(failure: Failure? = nil, shot: WeaponShotPlan? = nil, directions: [Vec3] = [], hits: [WeaponEvent] = []) {
        self.failure = failure
        self.shot = shot
        self.directions = directions
        self.hits = hits
    }
}

/// A wielder's weapon as players and tools see it (`World.weaponStatus`).
public struct WeaponStatus: Equatable, Sendable {
    public var weapon: String
    public var name: String
    public var fireMode: WeaponFireMode
    public var loaded: Int
    public var magazine: Int
    /// Spare rounds (-1: endless).
    public var reserve: Int
    public var reloading: Bool
    /// 0…1 through the reload.
    public var reloadProgress: Float
    public var charging: Bool
    public var charge: Float
    /// The cone shots go in now (degrees, with aiming and moving).
    public var spread: Float
    public var recoil: Vec2
    public var cooldown: Float
    public var shots: UInt64
    /// The equipped item instance it came from (0: the component's weapon).
    public var instance: UInt64
}

/// The weapons of a world. `World.weapons`.
@MainActor
public final class WeaponState {
    /// Reads a `.weapon` file by key (path or "asset:<id>"); set by `World.useWeapons(from:)`.
    public var weaponLoader: ((String) -> WeaponDefinition?)?
    /// World geometry along a ray: origin, unit direction, max distance, the shooter (to skip).
    /// Installed by the play-mode weapon system as a physics raycast; nil: nothing but hurtboxes.
    public var trace: ((World, Vec3, Vec3, Float, Entity) -> WeaponTraceHit?)?
    /// Makes a projectile's body (a dynamic, continuous sphere). Nil: projectiles fly here.
    public var launchProjectile: ((World, WeaponProjectileLaunch) -> Entity?)?
    /// Where a launched body is now (nil: gone).
    public var projectilePosition: ((World, Entity) -> Vec3?)?
    /// What the physics stopped a launched body on during this frame's steps.
    public var projectileImpact: ((World, Entity) -> WeaponTraceHit?)?
    /// Spawns a visual (a prefab or `.vfx` path) for a projectile without physics.
    public var spawnVisual: ((String, World) -> Entity?)?
    /// Whether this world resolves hits, launches projectiles and takes ammo items (servers,
    /// single player). Client mirrors set it false and send their shots (`onPredictedShot`).
    public var isAuthority = true
    /// On a mirror: the local player's wielder, the only one the play-mode system drives from
    /// input (other players' avatars have `playerInput` too). Set by `NetWeaponClient.player`.
    public var localWielder: Entity?
    /// On a mirror: each shot its own wielder fires: the wielder, the shot, the aim origin and each pellet's direction.
    public var onPredictedShot: ((Entity, WeaponShotPlan, Vec3, [Vec3]) -> Void)?
    /// Gravity for projectiles without physics (m/s²).
    public var gravity = Vec3(0, -9.81, 0)
    /// The way wielders face in their own space (+Z: Character Builder characters).
    public var forward = Vec3(0, 0, 1)
    /// The most events kept.
    public var capacity = 512

    public private(set) var events: [WeaponEvent] = []
    public private(set) var nextSequence = 1
    public var lastSequence: Int { nextSequence - 1 }
    /// Seconds of weapon time so far.
    public private(set) var time: Double = 0

    var registered: [String: WeaponDefinition] = [:]
    /// Each wielder's handling.
    public internal(set) var runtimes: [Entity: WeaponRuntime] = [:]
    /// Each wielder's aim: origin and direction (set with `World.aimWeapon`).
    public internal(set) var aims: [Entity: (origin: Vec3, direction: Vec3)] = [:]
    /// Rounds left in each item instance's magazine while another weapon is out.
    public internal(set) var magazines: [UInt64: Int] = [:]
    var projectiles: [LiveProjectile] = []
    var nextProjectile = 1

    struct LiveProjectile {
        var id: Int
        var shooter: Entity
        var key: String
        var definition: WeaponDefinition
        var shot: UInt64
        var charge: Float
        var entity: Entity?
        /// Its body is moved by physics (else it flies here).
        var physical: Bool
        var position: Vec3
        var velocity: Vec3
        var origin: Vec3
        var age: Float
        var team: String
    }

    public init() {}

    /// Makes `definition` usable as `key` without a file (code, tests); it wins over files.
    public func register(_ definition: WeaponDefinition, as key: String) { registered[key] = definition }
    public func unregisterAll() { registered.removeAll() }

    /// The weapon `key` (registered, else read with `weaponLoader`).
    public func definition(_ key: String) -> WeaponDefinition? {
        guard !key.isEmpty else { return nil }
        return registered[key] ?? weaponLoader?(key)
    }

    /// Events after the one numbered `sequence`.
    public func events(after sequence: Int) -> ArraySlice<WeaponEvent> {
        guard let first = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[first...]
    }

    /// Projectiles in flight: their round entity (nil without a visual) and position.
    public var projectilesInFlight: [(entity: Entity?, position: Vec3, shooter: Entity)] {
        projectiles.map { ($0.entity, $0.position, $0.shooter) }
    }

    /// Adds an event from elsewhere (a client mirror's copy of the server's), with the next sequence number.
    @discardableResult
    public func appendEvent(_ event: WeaponEvent) -> WeaponEvent { record(event) }

    @discardableResult
    func record(_ event: WeaponEvent) -> WeaponEvent {
        var event = event
        event.sequence = nextSequence
        event.time = time
        nextSequence += 1
        events.append(event)
        if events.count > capacity { events.removeFirst(events.count - capacity) }
        return event
    }

    func advance(_ dt: Float) { time += Double(dt) }
}

@MainActor
enum WeaponAttachment {
    private struct Entry {
        weak var world: World?
        let state: WeaponState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> WeaponState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = WeaponState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's weapons: definitions, wielders' handling, projectiles, the event log.
    public var weapons: WeaponState { WeaponAttachment.state(for: self) }

    // MARK: Which weapon

    /// The equipment slots a wielder's weapon is looked for in, in order.
    public static let weaponSlots = ["mainHand", "ranged", "offHand"]

    /// `entity`'s weapon: its `Weapon.weapon`, else the first equipped item (in `Weapon.slot`, or
    /// mainHand, ranged, offHand) whose definition names one. Nil: unarmed.
    public func equippedWeapon(of entity: Entity) -> (key: String, definition: WeaponDefinition, instance: UInt64)? {
        let wielder = get(Weapon.self, for: entity)
        if let key = wielder?.weapon, !key.isEmpty {
            return weapons.definition(key).map { (key, $0, 0) }
        }
        guard let inventory = get(Inventory.self, for: entity) else { return nil }
        let slots = wielder.map { $0.slot.isEmpty ? Self.weaponSlots : [$0.slot] } ?? Self.weaponSlots
        for slot in slots {
            guard let item = inventory.equipment[slot], let key = itemDefinition(item.item, for: entity)?.weapon, !key.isEmpty,
                  let definition = weapons.definition(key) else { continue }
            return (key, definition, item.id)
        }
        return nil
    }

    /// `entity`'s handling of its weapon, made (or switched) to the weapon it holds now. Nil: unarmed.
    @discardableResult
    func weaponRuntime(of entity: Entity) -> (runtime: WeaponRuntime, definition: WeaponDefinition)? {
        let state = weapons
        guard let held = equippedWeapon(of: entity) else {
            if let old = state.runtimes.removeValue(forKey: entity) {
                if old.instance != 0 { state.magazines[old.instance] = old.loaded }
                state.record(WeaponEvent(kind: .equipped, shooter: entity, weapon: ""))
            }
            return nil
        }
        if let current = state.runtimes[entity], current.key == held.key, current.instance == held.instance {
            return (current, held.definition)
        }
        if let old = state.runtimes[entity], old.instance != 0 { state.magazines[old.instance] = old.loaded }
        // The entity's id (the same on a server and its clients) else its index: a client mirror's shots spread like the server's.
        let identity = id(of: entity).map { $0.high ^ $0.low } ?? UInt64(entity.index) &* 0x9E37_79B9
        let seed = (get(Weapon.self, for: entity)?.seed ?? 0) ^ identity ^ held.instance
        let loaded = held.instance != 0 ? state.magazines.removeValue(forKey: held.instance) : nil
        let runtime = WeaponRuntime(key: held.key, definition: held.definition, instance: held.instance, loaded: loaded, seed: seed)
        state.runtimes[entity] = runtime
        state.record(WeaponEvent(kind: .equipped, shooter: entity, weapon: held.key))
        return (runtime, held.definition)
    }

    /// Spare rounds `entity` has for `definition`: the ammo item in its bags, else `Weapon.reserve` (-1: endless).
    public func weaponReserve(of entity: Entity, for definition: WeaponDefinition) -> Int {
        if !definition.ammo.item.isEmpty { return get(Inventory.self, for: entity)?.count(of: definition.ammo.item) ?? 0 }
        return get(Weapon.self, for: entity)?.reserve ?? -1
    }

    /// Takes the rounds a step used from the reserve (`before` → `after`).
    private func spendReserve(of entity: Entity, _ definition: WeaponDefinition, from before: Int, to after: Int) {
        guard before >= 0, after < before else { return }
        if !definition.ammo.item.isEmpty {
            if weapons.isAuthority { takeItems(definition.ammo.item, count: before - after, from: entity) }
        } else {
            modify(Weapon.self, for: entity) { $0.reserve = after }
        }
    }

    // MARK: Controls

    /// Presses (`held`) or releases `entity`'s trigger. Returns false when it has no weapon.
    @discardableResult
    public func setTrigger(_ held: Bool, for entity: Entity) -> Bool {
        guard weaponRuntime(of: entity) != nil else { return false }
        weapons.runtimes[entity]?.setTrigger(held)
        return true
    }

    /// Points `entity`'s weapon: shots start at `origin` (an eye or a camera) along `direction`.
    public func aimWeapon(_ entity: Entity, origin: Vec3, direction: Vec3) {
        guard length(direction) > 1e-6, direction.x.isFinite, direction.y.isFinite, direction.z.isFinite else { return }
        weapons.aims[entity] = (origin, normalize(direction))
    }

    /// Aiming down sights (spread times `spread.aiming`) and moving (times `spread.moving`).
    public func setWeaponStance(_ entity: Entity, aiming: Bool? = nil, moving: Bool? = nil) {
        guard weaponRuntime(of: entity) != nil else { return }
        if let aiming { weapons.runtimes[entity]?.aiming = aiming }
        if let moving { weapons.runtimes[entity]?.moving = moving }
    }

    /// Where `entity` aims: the last `aimWeapon`, else `Weapon.aimHeight` above it along its forward.
    public func weaponAim(of entity: Entity) -> (origin: Vec3, direction: Vec3) {
        if let aim = weapons.aims[entity] { return aim }
        let m = worldMatrix(of: entity)
        let height = get(Weapon.self, for: entity)?.aimHeight ?? 1.5
        let f = m * Vec4(weapons.forward.x, weapons.forward.y, weapons.forward.z, 0)
        let forward = Vec3(f.x, f.y, f.z)
        return (Vec3(m.c3.x, m.c3.y + height, m.c3.z), length(forward) > 1e-6 ? normalize(forward) : Vec3(0, 0, 1))
    }

    /// Starts reloading `entity`'s weapon. Returns whether it started.
    @discardableResult
    public func reloadWeapon(_ entity: Entity) -> Bool {
        guard let (_, definition) = weaponRuntime(of: entity) else { return false }
        let reserve = weaponReserve(of: entity, for: definition)
        guard weapons.runtimes[entity]?.startReload(definition, reserve: reserve) == true else { return false }
        weapons.record(WeaponEvent(kind: .reloadStarted, shooter: entity, weapon: weapons.runtimes[entity]?.key ?? ""))
        return true
    }

    /// `entity`'s weapon now (nil: unarmed).
    public func weaponStatus(of entity: Entity) -> WeaponStatus? {
        guard let (runtime, d) = weaponRuntime(of: entity) else { return nil }
        let progress = runtime.reloading && d.ammo.reloadTime > 0 ? 1 - Swift.max(runtime.reloadRemaining, 0) / d.ammo.reloadTime : 0
        return WeaponStatus(weapon: runtime.key, name: d.displayName, fireMode: d.fireMode, loaded: runtime.loaded, magazine: d.ammo.magazine,
                            reserve: weaponReserve(of: entity, for: d), reloading: runtime.reloading, reloadProgress: progress,
                            charging: runtime.charging, charge: runtime.charge, spread: runtime.cone(d), recoil: runtime.recoil,
                            cooldown: Swift.max(runtime.cooldown, 0), shots: runtime.shots, instance: runtime.instance)
    }

    /// Sets the rounds in `entity`'s magazine (tools, tests, a mirror following its server).
    public func setLoadedRounds(_ rounds: Int, for entity: Entity) {
        guard weaponRuntime(of: entity) != nil else { return }
        weapons.runtimes[entity]?.loaded = Swift.max(rounds, 0)
    }

    /// Sets `entity`'s magazine and shot count to another world's (a client mirror following
    /// its server after a refused shot, so its spread stays in step).
    public func correctWeapon(of entity: Entity, loaded: Int, shots: UInt64) {
        guard weaponRuntime(of: entity) != nil else { return }
        weapons.runtimes[entity]?.loaded = Swift.max(loaded, 0)
        weapons.runtimes[entity]?.shots = shots
    }

    // MARK: Update

    /// Advances every wielder's weapon by `dt` (default `time.delta`): triggers, bursts, charging
    /// and reloads fire shots, which resolve at once (hitscan) or launch projectiles; projectiles
    /// in flight move and hit. The play-mode weapon system calls it each frame.
    public func updateWeapons(dt: Float? = nil) {
        let dt = dt ?? time.delta
        let state = weapons
        state.advance(dt)
        var wielders: [Entity] = []
        query(Weapon.self) { e, _ in wielders.append(e) }
        for e in state.runtimes.keys where !has(Weapon.self, for: e) { wielders.append(e) }
        for e in wielders.sorted(by: { $0.index < $1.index }) {
            guard isAlive(e) else {
                state.runtimes[e] = nil
                state.aims[e] = nil
                continue
            }
            if get(Health.self, for: e)?.dead == true {
                state.runtimes[e]?.setTrigger(false)
            }
            guard let (runtime, definition) = weaponRuntime(of: e) else { continue }
            var copy = runtime
            let before = weaponReserve(of: e, for: definition)
            var reserve = before
            let produced = copy.step(definition, dt: dt, reserve: &reserve)
            state.runtimes[e] = copy
            spendReserve(of: e, definition, from: before, to: reserve)
            for event in produced { handle(event, of: e, copy.key, definition) }
        }
        updateProjectiles(dt)
        if state.runtimes.keys.contains(where: { !isAlive($0) }) {
            state.runtimes = state.runtimes.filter { isAlive($0.key) }
            state.aims = state.aims.filter { isAlive($0.key) }
        }
    }

    private func handle(_ event: WeaponRuntimeEvent, of e: Entity, _ key: String, _ d: WeaponDefinition) {
        let state = weapons
        switch event {
        case .shot(let plan):
            let aim = weaponAim(of: e)
            let base = WeaponRuntime.direction(aim.direction, offset: plan.recoil)
            let directions = plan.pellets.map { WeaponRuntime.direction(base, offset: $0) }
            shoot(e, key, d, plan: plan, origin: aim.origin, directions: directions, hurtboxes: nil)
        case .empty:
            state.record(WeaponEvent(kind: .empty, shooter: e, weapon: key, predicted: !state.isAuthority))
        case .reloadStarted:
            state.record(WeaponEvent(kind: .reloadStarted, shooter: e, weapon: key, predicted: !state.isAuthority))
        case .reloaded(let rounds, let finished):
            state.record(WeaponEvent(kind: .reloaded, shooter: e, weapon: key, rounds: rounds, finished: finished, predicted: !state.isAuthority))
        case .chargeStarted:
            state.record(WeaponEvent(kind: .chargeStarted, shooter: e, weapon: key, predicted: !state.isAuthority))
        }
    }

    /// Logs a shot and, with authority, resolves it: rays now, projectiles launched.
    @discardableResult
    private func shoot(_ e: Entity, _ key: String, _ d: WeaponDefinition, plan: WeaponShotPlan, origin: Vec3, directions: [Vec3],
                       hurtboxes: [WeaponHurtbox]?) -> [WeaponEvent] {
        let state = weapons
        state.record(WeaponEvent(kind: .fired, shooter: e, weapon: key, shot: plan.number, origin: origin, direction: directions.first ?? .zero,
                                 directions: directions, charge: plan.charge, predicted: !state.isAuthority))
        guard state.isAuthority else {
            state.onPredictedShot?(e, plan, origin, directions)
            return []
        }
        var hits: [WeaponEvent] = []
        for (pellet, direction) in directions.enumerated() {
            switch d.delivery {
            case .hitscan:
                if let hit = resolveRay(e, key, d, shot: plan.number, pellet: pellet, origin: origin, direction: direction, charge: plan.charge,
                                        hurtboxes: hurtboxes) {
                    hits.append(hit)
                }
            case .projectile:
                launch(e, key, d, shot: plan.number, origin: origin, direction: direction, charge: plan.charge)
            }
        }
        return hits
    }

    /// Fires one shot from `entity` now, along `direction` (recoil already in it: the shooter's
    /// view) plus the weapon's spread, if its cooldown (within `tolerance` s) and ammo allow.
    /// `hurtboxes` replaces the live ones (a server rewinding to what a client saw). A server
    /// runs a client's shots through this; scripts and AI can too.
    @discardableResult
    public func fireWeapon(_ entity: Entity, origin: Vec3? = nil, direction: Vec3? = nil, charge: Float = 1, tolerance: Float = 0,
                           hurtboxes: [WeaponHurtbox]? = nil) -> WeaponFireResult {
        guard let (runtime, d) = weaponRuntime(of: entity) else { return WeaponFireResult(failure: .noWeapon) }
        let aim = weaponAim(of: entity)
        let origin = origin ?? aim.origin
        let direction = direction ?? WeaponRuntime.direction(aim.direction, offset: runtime.recoil)
        guard origin.x.isFinite, origin.y.isFinite, origin.z.isFinite, length(direction) > 1e-6, direction.x.isFinite, direction.y.isFinite,
              direction.z.isFinite else { return WeaponFireResult(failure: .badAim) }
        var copy = runtime
        let before = weaponReserve(of: entity, for: d)
        var reserve = before
        let charge = d.fireMode == .charge ? Swift.min(Swift.max(charge, 0), 1) : 1
        guard let plan = copy.fireNow(d, reserve: &reserve, tolerance: tolerance, charge: charge) else {
            if runtime.reloading { return WeaponFireResult(failure: .reloading) }
            return WeaponFireResult(failure: runtime.cooldown > tolerance ? .cooldown : .empty)
        }
        weapons.runtimes[entity] = copy
        spendReserve(of: entity, d, from: before, to: reserve)
        let base = normalize(direction)
        let directions = plan.pellets.map { WeaponRuntime.direction(base, offset: $0) }
        let hits = shoot(entity, runtime.key, d, plan: plan, origin: origin, directions: directions, hurtboxes: hurtboxes)
        return WeaponFireResult(shot: plan, directions: directions, hits: hits)
    }

    // MARK: Hits

    /// Every enabled hurtbox of a living `Health`, where it is now.
    public func weaponHurtboxes() -> [WeaponHurtbox] {
        var found: [(Entity, Hurtbox)] = []
        query(Hurtbox.self) { e, h in if h.enabled { found.append((e, h)) } }
        var result: [WeaponHurtbox] = []
        for (e, hurtbox) in found {
            guard let victim = damageable(e), let health = get(Health.self, for: victim), !health.dead else { continue }
            result.append(WeaponHurtbox(entity: e, victim: victim, bone: get(Name.self, for: e)?.value ?? "", region: hurtbox.region,
                                        multiplier: hurtbox.multiplier, volume: hurtbox.shape.volume(worldMatrix(of: e))))
        }
        return result
    }

    /// The team `shooter` is on ("" for none).
    func weaponTeam(of shooter: Entity) -> String {
        damageable(shooter).flatMap { get(Health.self, for: $0)?.team } ?? ""
    }

    /// The nearest hurtbox along a ray within `maxDistance` that `shooter` can hit (not its own,
    /// not its team's), with `radius` added to every volume (a projectile's size).
    func nearestHurtbox(_ hurtboxes: [WeaponHurtbox], origin: Vec3, direction: Vec3, maxDistance: Float, shooter: Entity, team: String,
                        radius: Float = 0) -> (hurtbox: WeaponHurtbox, distance: Float)? {
        let own = damageable(shooter) ?? shooter
        var best: (hurtbox: WeaponHurtbox, distance: Float)?
        for hurtbox in hurtboxes where hurtbox.victim != own && hurtbox.victim != shooter {
            if !team.isEmpty, get(Health.self, for: hurtbox.victim)?.team == team { continue }
            guard let t = WeaponHitTest.ray(origin, direction, hurtbox.volume, inflate: radius), t <= maxDistance else { continue }
            // Ties (overlapping volumes): the higher multiplier, so a head inside a body capsule counts.
            if let b = best, t > b.distance + 1e-3 || (abs(t - b.distance) <= 1e-3 && hurtbox.multiplier <= b.hurtbox.multiplier) { continue }
            best = (hurtbox, t)
        }
        return best
    }

    /// One pellet's ray: geometry from `trace`, then hurtboxes nearer than it.
    private func resolveRay(_ shooter: Entity, _ key: String, _ d: WeaponDefinition, shot: UInt64, pellet: Int, origin: Vec3, direction: Vec3,
                            charge: Float, hurtboxes: [WeaponHurtbox]?) -> WeaponEvent? {
        let state = weapons
        let geometry = state.trace?(self, origin, direction, d.range, shooter)
        let reach = geometry?.distance ?? d.range
        let team = weaponTeam(of: shooter)
        let amount = d.damage.amount * chargeMultiplier(d, charge)
        if let (hurtbox, t) = nearestHurtbox(hurtboxes ?? weaponHurtboxes(), origin: origin, direction: direction, maxDistance: reach,
                                             shooter: shooter, team: team) {
            let point = origin + direction * t
            let event = applyDamage(amount * d.damage.falloff(at: t), to: hurtbox.victim, type: d.damage.type, from: shooter, point: point,
                                    normal: -direction, bone: hurtbox.bone, region: hurtbox.region, multiplier: hurtbox.multiplier,
                                    hitbox: d.displayName, knockback: d.damage.knockback)
            return state.record(WeaponEvent(kind: .hit, shooter: shooter, weapon: key, shot: shot, pellet: pellet, origin: origin, direction: direction,
                                            point: point, normal: -direction, victim: hurtbox.victim, damage: event?.damage ?? 0, distance: t,
                                            region: hurtbox.region, killed: event?.killed ?? false, charge: charge))
        }
        guard let geometry else { return nil }
        return impact(shooter, key, d, shot: shot, pellet: pellet, origin: origin, direction: direction, hit: geometry, distance: geometry.distance,
                      charge: charge, team: team)
    }

    /// A hit on world geometry: damages it when it (or something above it) has a `Health`.
    private func impact(_ shooter: Entity, _ key: String, _ d: WeaponDefinition, shot: UInt64, pellet: Int, origin: Vec3, direction: Vec3,
                        hit: WeaponTraceHit, distance: Float, charge: Float, team: String) -> WeaponEvent {
        let state = weapons
        var victim: Entity?
        var dealt: Float = 0
        var killed = false
        if let body = hit.entity, isAlive(body), let target = damageable(body), target != damageable(shooter) ?? shooter,
           team.isEmpty || get(Health.self, for: target)?.team != team {
            let event = applyDamage(d.damage.amount * chargeMultiplier(d, charge) * d.damage.falloff(at: distance), to: target, type: d.damage.type,
                                    from: shooter, point: hit.point, normal: hit.normal, hitbox: d.displayName, knockback: d.damage.knockback)
            victim = target
            dealt = event?.damage ?? 0
            killed = event?.killed ?? false
        }
        return state.record(WeaponEvent(kind: victim == nil ? .impact : .hit, shooter: shooter, weapon: key, shot: shot, pellet: pellet, origin: origin,
                                        direction: direction, point: hit.point, normal: hit.normal, victim: victim, entity: hit.entity, damage: dealt,
                                        distance: distance, killed: killed, charge: charge))
    }

    func chargeMultiplier(_ d: WeaponDefinition, _ charge: Float) -> Float {
        d.fireMode == .charge ? 1 + (d.charge.damage - 1) * Swift.min(Swift.max(charge, 0), 1) : 1
    }

    // MARK: Projectiles

    private func launch(_ shooter: Entity, _ key: String, _ d: WeaponDefinition, shot: UInt64, origin: Vec3, direction: Vec3, charge: Float) {
        let state = weapons
        let speedScale = d.fireMode == .charge ? d.charge.minSpeed + (1 - d.charge.minSpeed) * Swift.min(Swift.max(charge, 0), 1) : 1
        let velocity = normalize(direction) * d.projectile.speed * speedScale
        let launch = WeaponProjectileLaunch(shooter: shooter, weapon: key, origin: origin, velocity: velocity, settings: d.projectile)
        var entity = state.launchProjectile?(self, launch)
        let physical = entity != nil
        if entity == nil {
            let made = spawn(Transform(position: origin, rotation: WeaponHitTest.facing(velocity)), Name("Projectile"))
            if !d.projectile.prefab.isEmpty, let visual = state.spawnVisual?(d.projectile.prefab, self) { setParent(visual, to: made) }
            entity = made
        }
        let id = state.nextProjectile
        state.nextProjectile += 1
        state.projectiles.append(WeaponState.LiveProjectile(id: id, shooter: shooter, key: key, definition: d, shot: shot, charge: charge, entity: entity,
                                                            physical: physical, position: origin, velocity: velocity, origin: origin, age: 0,
                                                            team: weaponTeam(of: shooter)))
        state.record(WeaponEvent(kind: .projectileLaunched, shooter: shooter, weapon: key, shot: shot, origin: origin, direction: normalize(velocity),
                                 entity: entity, charge: charge))
    }

    private func updateProjectiles(_ dt: Float) {
        let state = weapons
        guard !state.projectiles.isEmpty else { return }
        var kept: [WeaponState.LiveProjectile] = []
        var hurtboxCache: [WeaponHurtbox]?
        for var p in state.projectiles {
            p.age += dt
            let from = p.position
            var to: Vec3
            var stop: WeaponTraceHit?
            if p.physical {
                guard let entity = p.entity, isAlive(entity), let at = state.projectilePosition?(self, entity) else { continue }
                to = at
                p.velocity = dt > 0 ? (to - from) / dt : p.velocity
                if let hit = state.projectileImpact?(self, entity) {
                    stop = WeaponTraceHit(point: hit.point, normal: hit.normal, distance: length(hit.point - from), entity: hit.entity)
                }
            } else {
                p.velocity += state.gravity * p.definition.projectile.gravity * dt
                to = from + p.velocity * dt
                let step = to - from
                let distance = length(step)
                if distance > 1e-6, let hit = state.trace?(self, from, step / distance, distance + p.definition.projectile.radius, p.shooter) {
                    stop = hit
                    to = hit.point
                }
                if let entity = p.entity, isAlive(entity) {
                    modify(Transform.self, for: entity) {
                        $0.position = to
                        if length(p.velocity) > 1e-4 { $0.rotation = WeaponHitTest.facing(p.velocity) }
                    }
                }
            }
            p.position = to
            // Hurtboxes along the segment it flew (up to where the world stopped it).
            let segment = (stop?.point ?? to) - from
            let travelled = length(segment)
            if travelled > 1e-6 {
                if hurtboxCache == nil { hurtboxCache = weaponHurtboxes() }
                let direction = segment / travelled
                if let (hurtbox, t) = nearestHurtbox(hurtboxCache!, origin: from, direction: direction, maxDistance: travelled, shooter: p.shooter,
                                                     team: p.team, radius: p.definition.projectile.radius) {
                    let point = from + direction * t
                    projectileHit(p, at: point, normal: -direction, hurtbox: hurtbox, body: nil)
                    hurtboxCache = nil
                    continue
                }
            }
            if let stop {
                projectileHit(p, at: stop.point, normal: stop.normal, hurtbox: nil, body: stop.entity)
                hurtboxCache = nil
                continue
            }
            if p.age >= p.definition.projectile.lifetime {
                if let entity = p.entity, isAlive(entity) { despawn(entity) }
                continue
            }
            kept.append(p)
        }
        state.projectiles = kept
    }

    /// A projectile struck a hurtbox or geometry: damage (and an explosion's), an event, and the round goes.
    private func projectileHit(_ p: WeaponState.LiveProjectile, at point: Vec3, normal: Vec3, hurtbox: WeaponHurtbox?, body: Entity?) {
        let state = weapons
        let d = p.definition
        let distance = length(point - p.origin)
        let direction = length(p.velocity) > 1e-6 ? normalize(p.velocity) : -normal
        let amount = d.damage.amount * chargeMultiplier(d, p.charge) * d.damage.falloff(at: distance)
        var hitVictims = Set<Entity>()
        if let hurtbox {
            let event = applyDamage(amount, to: hurtbox.victim, type: d.damage.type, from: p.shooter, point: point, normal: normal, bone: hurtbox.bone,
                                    region: hurtbox.region, multiplier: hurtbox.multiplier, hitbox: d.displayName, knockback: d.damage.knockback)
            hitVictims.insert(hurtbox.victim)
            state.record(WeaponEvent(kind: .hit, shooter: p.shooter, weapon: p.key, shot: p.shot, origin: p.origin, direction: direction, point: point,
                                     normal: normal, victim: hurtbox.victim, entity: p.entity, damage: event?.damage ?? 0, distance: distance,
                                     region: hurtbox.region, killed: event?.killed ?? false, charge: p.charge))
        } else {
            let hit = WeaponTraceHit(point: point, normal: normal, distance: distance, entity: body)
            let event = impact(p.shooter, p.key, d, shot: p.shot, pellet: 0, origin: p.origin, direction: direction, hit: hit, distance: distance,
                               charge: p.charge, team: p.team)
            if let victim = event.victim { hitVictims.insert(victim) }
        }
        if d.projectile.explosionRadius > 0 {
            let radius = d.projectile.explosionRadius
            var units: [Entity] = []
            query(Health.self) { e, h in if !h.dead { units.append(e) } }
            for unit in units.sorted(by: { $0.index < $1.index }) where !hitVictims.contains(unit) {
                let m = worldMatrix(of: unit)
                let center = Vec3(m.c3.x, m.c3.y + 1, m.c3.z)
                let base = Vec3(m.c3.x, m.c3.y, m.c3.z)
                let reach = Swift.min(length(center - point), length(base - point))
                guard reach < radius else { continue }
                if !p.team.isEmpty, get(Health.self, for: unit)?.team == p.team { continue }
                let away = length(center - point) > 1e-4 ? normalize(center - point) : Vec3(0, 1, 0)
                let event = applyDamage(d.damage.amount * chargeMultiplier(d, p.charge) * (1 - reach / radius), to: unit, type: d.damage.type,
                                        from: p.shooter, point: point, normal: -away, region: "explosion", hitbox: d.displayName,
                                        knockback: d.damage.knockback)
                if let event {
                    state.record(WeaponEvent(kind: .hit, shooter: p.shooter, weapon: p.key, shot: p.shot, origin: p.origin, direction: away, point: point,
                                             normal: -away, victim: unit, damage: event.damage, distance: reach, region: "explosion",
                                             killed: event.killed, charge: p.charge))
                }
            }
        }
        if let entity = p.entity, isAlive(entity) { despawn(entity) }
    }
}

// MARK: Ray tests

/// Rays against hit volumes (capsules, spheres, oriented boxes).
public enum WeaponHitTest {
    /// The rotation that turns local -Z toward `forward` (the camera convention, like
    /// `Quat.lookRotation` in EngineAssets); identity for a zero vector.
    public static func facing(_ forward: Vec3) -> Quat {
        guard length(forward) > 1e-6 else { return .identity }
        let back = normalize(-forward)
        var right = cross(Vec3(0, 1, 0), back)
        if length(right) < 1e-4 { right = cross(Vec3(0, 0, 1), back) }
        right = normalize(right)
        let up = cross(back, right)
        return Quat(rotationMatrix: Mat4(Vec4(right, 0), Vec4(up, 0), Vec4(back, 0), Vec4(0, 0, 0, 1))).normalized
    }

    /// The distance along the ray (origin, unit direction) to where it enters `volume` grown by
    /// `inflate` meters, nil when it misses or the volume is behind; 0 when it starts inside.
    public static func ray(_ origin: Vec3, _ direction: Vec3, _ volume: HitVolume, inflate: Float = 0) -> Float? {
        switch volume.kind {
        case .capsule: return capsule(origin, direction, volume.a, volume.b, volume.radius + inflate)
        case .box: return box(origin, direction, center: volume.a, axes: volume.axes, half: volume.halfExtents + Vec3(repeating: inflate))
        }
    }

    static func sphere(_ o: Vec3, _ d: Vec3, _ c: Vec3, _ r: Float) -> Float? {
        let m = o - c
        let b = dot(m, d), cc = dot(m, m) - r * r
        if cc <= 0 { return 0 }
        if b > 0 { return nil }
        let disc = b * b - cc
        guard disc >= 0 else { return nil }
        return Swift.max(-b - disc.squareRoot(), 0)
    }

    static func capsule(_ o: Vec3, _ d: Vec3, _ a: Vec3, _ b: Vec3, _ r: Float) -> Float? {
        let axis = b - a
        let axisLength = length(axis)
        guard axisLength > 1e-6 else { return sphere(o, d, a, r) }
        let n = axis / axisLength
        // Inside already?
        let along = Swift.min(Swift.max(dot(o - a, n), 0), axisLength)
        if length(o - (a + n * along)) <= r { return 0 }
        var best: Float?
        // The cylinder's side.
        let m = o - a
        let dPerp = d - n * dot(d, n), mPerp = m - n * dot(m, n)
        let qa = dot(dPerp, dPerp), qb = 2 * dot(dPerp, mPerp), qc = dot(mPerp, mPerp) - r * r
        if qa > 1e-9 {
            let disc = qb * qb - 4 * qa * qc
            if disc >= 0 {
                let t = (-qb - disc.squareRoot()) / (2 * qa)
                if t >= 0 {
                    let s = dot(m + d * t, n)
                    if s >= 0 && s <= axisLength { best = t }
                }
            }
        }
        for cap in [a, b] {
            if let t = sphere(o, d, cap, r), best == nil || t < best! { best = t }
        }
        return best
    }

    static func box(_ o: Vec3, _ d: Vec3, center: Vec3, axes: [Vec3], half: Vec3) -> Float? {
        var tMin: Float = 0, tMax = Float.greatestFiniteMagnitude
        let p = center - o
        for i in 0..<3 {
            let axis = i < axes.count ? axes[i] : Vec3(i == 0 ? 1 : 0, i == 1 ? 1 : 0, i == 2 ? 1 : 0)
            let e = dot(axis, p), f = dot(axis, d), h = half[i]
            if abs(f) > 1e-9 {
                var t1 = (e + h) / f, t2 = (e - h) / f
                if t1 > t2 { swap(&t1, &t2) }
                tMin = Swift.max(tMin, t1)
                tMax = Swift.min(tMax, t2)
                if tMin > tMax { return nil }
            } else if -e - h > 0 || -e + h < 0 {
                return nil
            }
        }
        return tMin
    }
}
