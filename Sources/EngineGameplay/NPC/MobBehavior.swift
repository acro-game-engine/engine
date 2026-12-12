#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// MMO NPC behavior (ACRO_NEEDS 13): aggro, social aggro, leash and evade, fleeing, patrols,
// spawners (Spawner.swift) and boss encounter areas (EncounterArea.swift).
//
// A `MobBehavior` component makes a unit (it has `Health`; it gets `Threat` and `Target` when it
// has none) an MMO mob. The "mobs" system (`World.updateMobs`, after "targeting") runs it:
//
// - Home: where the mob first stood (or where a spawner put it; a patroller's home is where it
//   was pulled). Everything resets toward it.
// - Aggro: an idle, `aggressive` mob pulls the nearest unit whose reaction to it is hostile
//   (factions, Targeting/Factions.swift; neutral units never) within its aggro radius and, with
//   `lineOfSight`, in sight. The radius is `aggroRadius` at equal level, `aggroPerLevel` meters
//   less per level the unit is above the mob (more when below), clamped to
//   `aggroMin...aggroMax`. Levels are the `level` stat (`Attributes`), else `MobBehavior.level`;
//   without a level on both sides the radius is `aggroRadius`. Only players (and their pets) are
//   pulled unless `aggroOnNPCs`. A pull puts the unit on the mob's threat table.
// - Social aggro: when a mob is pulled (by aggro, a hit, anything that gives it a threat table),
//   every idle mob of its `group` and every friendly idle mob within `assistRadius` joins with
//   the same enemies. Allies don't call further (no chains), but a fleeing mob calls again.
// - Leash and evade: a fighting mob farther than `leashDistance` (60 m) from home, or that makes
//   no progress toward its victim for `leashTime` seconds (not in melee range, not getting closer,
//   not casting), or whose fight ends (its table empties: everyone died or dropped), evades: it
//   forgets its threat table, takes no damage, drops its target and cast and runs home (the tree's
//   `returnHome` leaf walks it on the navmesh; without one the system moves it straight). Home
//   (or after `evadeTimeout` seconds: snapped home) it resets: full health, pools refilled,
//   auras removed, cooldowns, charges and lockouts cleared.
// - Fleeing: once per fight, below `fleeHealth` (a fraction) it flees with `fleeChance`
//   (0…1) for `fleeTime` seconds, calling friendly mobs within `fleeHelpRadius` into the fight,
//   then returns to fighting.
// - Patrols: `patrolPath` names a `.path` (Path Builder spline) or a route game code registered
//   (`world.mobs.routes`); the tree's `patrolPath` leaf walks it, pausing `patrolWait` seconds at
//   its control points (it loops on a closed path and goes back and forth on an open one).
//
// `world.mobs.events` logs what happens (pulled, assisted, evade, reset, fled, died, spawned,
// encounter start / phase / wipe / won) for tests, tools and Visual Script ("On Mob Event").
// Loot isn't here (item 11): `world.mobs.onDeath` is the hook a loot system uses.

/// Makes a unit an MMO mob (see the notes at the top of MobBehavior.swift).
public struct MobBehavior: Component, Equatable, Sendable {
    public static let componentName = "MobBehavior"
    public static var fieldHints: [String: FieldHints] {
        ["aggressive": FieldHints(tooltip: "Pulls hostile players that come within its aggro radius (off: only fights back)"),
         "aggroRadius": FieldHints(range: 0...100, step: 0.5, tooltip: "Meters at which it notices a hostile player of its own level"),
         "aggroPerLevel": FieldHints(range: 0...10, step: 0.1, tooltip: "Meters less per level the player is above it (more per level below)"),
         "aggroMin": FieldHints(range: 0...100, step: 0.5, tooltip: "The smallest aggro radius, however high the player's level"),
         "aggroMax": FieldHints(range: 0...200, step: 0.5, tooltip: "The largest aggro radius, however low the player's level"),
         "lineOfSight": FieldHints(tooltip: "Only notices units it can see"),
         "aggroOnNPCs": FieldHints(tooltip: "Also pulls hostile NPCs (guards fighting wolves), not only players and their pets"),
         "level": FieldHints(range: 0...200, step: 1, tooltip: "Its level for aggro (0: its `level` stat, if it has one)"),
         "group": FieldHints(tooltip: "Social pack: mobs with the same group are pulled together"),
         "assistRadius": FieldHints(range: 0...100, step: 0.5, tooltip: "Friendly idle mobs this close join when it is pulled (0: only its group)"),
         "leashDistance": FieldHints(range: 0...1000, step: 1, tooltip: "Meters from home at which it gives up and evades (0: never)"),
         "leashTime": FieldHints(range: 0...120, step: 0.5, tooltip: "Seconds without getting at its victim before it evades (0: never)"),
         "evadeSpeed": FieldHints(range: 0...50, step: 0.1, tooltip: "Meters per second running home (0: 1.5 × its walking speed)"),
         "evadeTimeout": FieldHints(range: 0...120, step: 0.5, tooltip: "Seconds of running home before it is put back home (0: never)"),
         "fleeChance": FieldHints(range: 0...1, step: 0.05, tooltip: "Chance (0…1) it flees once per fight when its health drops below fleeHealth"),
         "fleeHealth": FieldHints(range: 0...1, step: 0.05, tooltip: "Health fraction below which it may flee"),
         "fleeTime": FieldHints(range: 0...60, step: 0.5, tooltip: "Seconds it runs before turning back"),
         "fleeHelpRadius": FieldHints(range: 0...100, step: 0.5, tooltip: "Friendly mobs this close join the fight when it flees"),
         "patrolPath": FieldHints(tooltip: "A .path (Path Builder spline) or registered route it walks while idle"),
         "patrolWait": FieldHints(range: 0...60, step: 0.5, tooltip: "Seconds it pauses at each of the path's control points"),
         "usePerception": FieldHints(tooltip: "With a Perception component: pulls only units it has seen or heard (its sight cone and memory), instead of a line-of-sight check all around")]
    }

    public var aggressive: Bool
    public var aggroRadius: Float
    public var aggroPerLevel: Float
    public var aggroMin: Float
    public var aggroMax: Float
    public var lineOfSight: Bool
    public var aggroOnNPCs: Bool
    public var level: Int
    public var group: String
    public var assistRadius: Float
    public var leashDistance: Float
    public var leashTime: Float
    public var evadeSpeed: Float
    public var evadeTimeout: Float
    public var fleeChance: Float
    public var fleeHealth: Float
    public var fleeTime: Float
    public var fleeHelpRadius: Float
    public var patrolPath: String
    public var patrolWait: Float
    /// Aggro through `Perception` (Roadmap 7B): with a `Perception` component the mob pulls only
    /// units its perception is aware of (`awareThreshold`; seen in its cone or heard), still
    /// within the aggro radius, instead of testing line of sight all around. Off by default.
    public var usePerception: Bool

    public init(aggressive: Bool = true, aggroRadius: Float = 10, aggroPerLevel: Float = 1, aggroMin: Float = 5, aggroMax: Float = 30,
                lineOfSight: Bool = true, aggroOnNPCs: Bool = false, level: Int = 0, group: String = "", assistRadius: Float = 0,
                leashDistance: Float = 60, leashTime: Float = 15, evadeSpeed: Float = 0, evadeTimeout: Float = 10,
                fleeChance: Float = 0, fleeHealth: Float = 0.2, fleeTime: Float = 5, fleeHelpRadius: Float = 15,
                patrolPath: String = "", patrolWait: Float = 2, usePerception: Bool = false) {
        self.aggressive = aggressive
        self.aggroRadius = aggroRadius
        self.aggroPerLevel = aggroPerLevel
        self.aggroMin = aggroMin
        self.aggroMax = aggroMax
        self.lineOfSight = lineOfSight
        self.aggroOnNPCs = aggroOnNPCs
        self.level = level
        self.group = group
        self.assistRadius = assistRadius
        self.leashDistance = leashDistance
        self.leashTime = leashTime
        self.evadeSpeed = evadeSpeed
        self.evadeTimeout = evadeTimeout
        self.fleeChance = fleeChance
        self.fleeHealth = fleeHealth
        self.fleeTime = fleeTime
        self.fleeHelpRadius = fleeHelpRadius
        self.patrolPath = patrolPath
        self.patrolWait = patrolWait
        self.usePerception = usePerception
    }

    private enum CodingKeys: String, CodingKey {
        case aggressive, aggroRadius, aggroPerLevel, aggroMin, aggroMax, lineOfSight, aggroOnNPCs, level, group, assistRadius
        case leashDistance, leashTime, evadeSpeed, evadeTimeout, fleeChance, fleeHealth, fleeTime, fleeHelpRadius, patrolPath, patrolWait, usePerception
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = MobBehavior()
        self.init(aggressive: try c.decodeIfPresent(Bool.self, forKey: .aggressive) ?? d.aggressive,
                  aggroRadius: try c.decodeIfPresent(Float.self, forKey: .aggroRadius) ?? d.aggroRadius,
                  aggroPerLevel: try c.decodeIfPresent(Float.self, forKey: .aggroPerLevel) ?? d.aggroPerLevel,
                  aggroMin: try c.decodeIfPresent(Float.self, forKey: .aggroMin) ?? d.aggroMin,
                  aggroMax: try c.decodeIfPresent(Float.self, forKey: .aggroMax) ?? d.aggroMax,
                  lineOfSight: try c.decodeIfPresent(Bool.self, forKey: .lineOfSight) ?? d.lineOfSight,
                  aggroOnNPCs: try c.decodeIfPresent(Bool.self, forKey: .aggroOnNPCs) ?? d.aggroOnNPCs,
                  level: try c.decodeIfPresent(Int.self, forKey: .level) ?? d.level,
                  group: try c.decodeIfPresent(String.self, forKey: .group) ?? d.group,
                  assistRadius: try c.decodeIfPresent(Float.self, forKey: .assistRadius) ?? d.assistRadius,
                  leashDistance: try c.decodeIfPresent(Float.self, forKey: .leashDistance) ?? d.leashDistance,
                  leashTime: try c.decodeIfPresent(Float.self, forKey: .leashTime) ?? d.leashTime,
                  evadeSpeed: try c.decodeIfPresent(Float.self, forKey: .evadeSpeed) ?? d.evadeSpeed,
                  evadeTimeout: try c.decodeIfPresent(Float.self, forKey: .evadeTimeout) ?? d.evadeTimeout,
                  fleeChance: try c.decodeIfPresent(Float.self, forKey: .fleeChance) ?? d.fleeChance,
                  fleeHealth: try c.decodeIfPresent(Float.self, forKey: .fleeHealth) ?? d.fleeHealth,
                  fleeTime: try c.decodeIfPresent(Float.self, forKey: .fleeTime) ?? d.fleeTime,
                  fleeHelpRadius: try c.decodeIfPresent(Float.self, forKey: .fleeHelpRadius) ?? d.fleeHelpRadius,
                  patrolPath: try c.decodeIfPresent(String.self, forKey: .patrolPath) ?? d.patrolPath,
                  patrolWait: try c.decodeIfPresent(Float.self, forKey: .patrolWait) ?? d.patrolWait,
                  usePerception: try c.decodeIfPresent(Bool.self, forKey: .usePerception) ?? d.usePerception)
    }

    /// The aggro radius against a unit `levelDifference` levels above the mob (negative: below).
    public func aggroRadius(levelDifference: Int?) -> Float {
        guard let diff = levelDifference else { return aggroRadius }
        let r = aggroRadius - aggroPerLevel * Float(diff)
        return Swift.min(Swift.max(r, aggroMin), Swift.max(aggroMax, aggroMin))
    }
}

/// What a mob is doing.
public enum MobMode: String, Codable, Sendable, CaseIterable {
    /// At home or patrolling, watching for players.
    case idle
    /// Has a threat table and fights.
    case fighting
    /// Running away at low health (it comes back).
    case fleeing
    /// Running home: immune, no threat; resets on arrival.
    case evading
    case dead
}

/// The live state of one mob (`world.mobs.units`).
public struct MobUnitState: Equatable, Sendable {
    public var home: Vec3
    public var mode: MobMode = .idle
    /// The spawner that made it, if any.
    public var spawner: Entity?
    /// Why it evades ("leash", "no progress", "fight over", "encounter reset").
    public var evadeReason = ""
    public var evadeTime: Float = 0
    public var fleeRemaining: Float = 0
    /// It already rolled to flee this fight.
    public var fleeRolled = false
    /// It already called its group and assist radius this fight.
    public var called = false
    /// The first unit on its table this fight (who tapped it), and the top of the table last frame.
    public var tapper: Entity?
    public var lastTop: Entity?
    var progressVictim: Entity?
    var bestDistance: Float = .infinity
    public var noProgress: Float = 0

    public init(home: Vec3) { self.home = home }
}

/// Something a mob, spawner or encounter did (`world.mobs.events`).
public enum MobEventKind: String, Codable, Sendable, CaseIterable {
    /// `entity` (a mob) was pulled by `other`.
    case pulled
    /// `entity` joined `other`'s fight (social aggro, a call for help).
    case assisted
    /// `entity` called for help (`value`: how many came).
    case calledForHelp
    /// `entity` started to flee from `other`.
    case fled
    /// `entity` began to evade (`text`: why).
    case evade
    /// `entity` reached home and reset.
    case reset
    /// `entity` died (`other`: who tapped it).
    case died
    /// A spawner (`other`) spawned `entity` (`text`: the prefab).
    case spawned
    /// A spawner (`other`) spawned the rare `entity`.
    case rareSpawned
    /// The encounter area `entity` started (`other`: the boss).
    case encounterStart
    /// The boss (`other`) of encounter `entity` fell below `value` percent health.
    case encounterPhase
    /// Encounter `entity` was wiped and reset.
    case encounterWipe
    /// Encounter `entity`'s boss died.
    case encounterWon
    /// Encounter `entity`'s boss (`other`) enraged, `value` seconds after the pull.
    case encounterEnrage
}

public struct MobEvent: Equatable, Sendable {
    public var sequence: Int
    public var kind: MobEventKind
    public var entity: Entity
    public var other: Entity?
    public var value: Float
    public var text: String

    public init(sequence: Int = 0, kind: MobEventKind, entity: Entity, other: Entity? = nil, value: Float = 0, text: String = "") {
        self.sequence = sequence
        self.kind = kind
        self.entity = entity
        self.other = other
        self.value = value
        self.text = text
    }
}

/// A route a mob patrols: points in world space, which of them it pauses at, closed (loops) or
/// open (back and forth).
public struct MobPatrolRoute: Equatable, Sendable {
    public var points: [Vec3]
    public var pauses: [Bool]
    public var closed: Bool

    public init(points: [Vec3], pauses: [Bool]? = nil, closed: Bool = false) {
        self.points = points
        self.pauses = pauses ?? Array(repeating: true, count: points.count)
        self.closed = closed
    }

    public func pauses(at i: Int) -> Bool { pauses.indices.contains(i) && pauses[i] }

    /// The point after `i` going `forward` (open routes turn around at their ends).
    public func next(after i: Int, forward: Bool) -> (index: Int, forward: Bool) {
        guard points.count > 1 else { return (0, forward) }
        if closed { return ((i + 1) % points.count, true) }
        if forward { return i + 1 < points.count ? (i + 1, true) : (i - 1, false) }
        return i > 0 ? (i - 1, false) : (1, true)
    }
}

/// The MMO NPC state of a world: mobs, spawners, encounters and their event log. `World.mobs`.
@MainActor
public final class MobState {
    /// Prefabs by name made in code (tests, game code), found before `spawnPrefab`.
    public var templates: [String: @MainActor (World) -> Entity?] = [:]
    /// Spawns a prefab by path for spawners; nil uses `abilities.spawnPrefab` (set by Engine's
    /// `addGameplay` to instantiate project prefabs).
    public var spawnPrefab: ((String, World) -> Entity?)?
    /// Patrol routes by name made in code, found before `routeLoader`.
    public var routes: [String: MobPatrolRoute] = [:]
    /// Reads a `.path` file as a route (Engine's `addGameplay` sets it).
    public var routeLoader: ((String) -> MobPatrolRoute?)?
    /// Reads a `.spawner` file (a `Spawner` whose `asset` is set; Engine's `addGameplay` sets it).
    public var spawnerLoader: ((String) -> SpawnerDefinition?)?
    /// Called after a spawner spawns a mob (Engine gives it the spawner's behavior tree).
    public var onSpawn: ((World, Entity, SpawnerDefinition) -> Void)?
    /// Called when a mob resets after evading (Engine restarts its behavior tree).
    public var onReset: ((World, Entity) -> Void)?
    /// Called when a mob dies, with who tapped it (the first unit on its threat table): the hook
    /// for dropping loot (ACRO_NEEDS 11).
    public var onDeath: ((World, Entity, Entity?) -> Void)?
    /// Whether a unit counts as a player (aggro, dynamic respawn, encounters). Nil: a unit whose
    /// owner (pets) has neither `Threat` nor `MobBehavior`.
    public var isPlayer: ((World, Entity) -> Bool)?
    /// Meters from home that count as home.
    public var homeRadius: Float = 1
    /// Whether this world runs mobs (servers, single player); client mirrors set it false.
    public var isAuthority = true
    /// The most events kept.
    public var capacity = 1024

    public internal(set) var units: [Entity: MobUnitState] = [:]
    public internal(set) var events: [MobEvent] = []
    public private(set) var nextSequence = 1
    /// Seconds of mob time so far.
    public internal(set) var time: Double = 0
    public var lastSequence: Int { nextSequence - 1 }
    var spawners: [Entity: SpawnerRuntime] = [:]
    var encounters: [Entity: EncounterRuntime] = [:]
    /// Units dealing more (or less) damage: an enraged boss's multiplier (`EncounterArea.enrage`).
    public var damageMultipliers: [Entity: Float] = [:]
    /// When a behavior tree leaf last moved each mob home or away (the system moves it otherwise).
    var drivenAt: [Entity: Double] = [:]
    var random: UInt64 = 0x2545_F491_4F6C_DD1D

    public init() {}

    /// Makes rolls (flee chance, rare spawns, spawn spots) repeatable.
    public func seed(_ seed: UInt64) { random = seed | 1 }

    /// A random number in 0..<1.
    public func roll() -> Float {
        random ^= random << 13
        random ^= random >> 7
        random ^= random << 17
        return Float(random >> 40) / Float(1 << 24)
    }

    /// Events after `sequence`.
    public func events(after sequence: Int) -> ArraySlice<MobEvent> {
        guard let i = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[i...]
    }

    @discardableResult
    func record(_ event: MobEvent) -> MobEvent {
        var e = event
        e.sequence = nextSequence
        nextSequence += 1
        events.append(e)
        if events.count > capacity { events.removeFirst(events.count - capacity) }
        return e
    }
}

@MainActor
enum MobAttachment {
    private struct Entry {
        weak var world: World?
        let state: MobState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> MobState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = MobState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's MMO NPC state: mobs, spawners, encounters, events.
    public var mobs: MobState { MobAttachment.state(for: self) }

    /// `unit`'s level: its `level` stat, else its `MobBehavior.level` (when above 0).
    public func unitLevel(_ unit: Entity) -> Int? {
        let u = damageable(unit) ?? unit
        if let a = get(Attributes.self, for: u), let level = a.values["level"] ?? a.base["level"] { return Int(level.rounded()) }
        if let mob = get(MobBehavior.self, for: u), mob.level > 0 { return mob.level }
        return nil
    }

    /// `mob`'s aggro radius against `unit` (its level difference applied, times the weather's `aggroRadius` modifier there).
    public func aggroRadius(of mob: Entity, against unit: Entity) -> Float {
        guard let behavior = get(MobBehavior.self, for: mob) else { return 0 }
        let diff: Int? = { guard let a = unitLevel(unit), let b = unitLevel(mob) else { return nil }; return a - b }()
        let radius = behavior.aggroRadius(levelDifference: diff)
        // Weather (ACRO_NEEDS 25): fog, storms and sandstorms shorten how far mobs notice players.
        guard existingStore(WeatherVolume.self) != nil else { return radius }
        return radius * max(weather.modifier("aggroRadius", at: abilityPosition(mob)), 0)
    }

    /// Whether `unit` counts as a player (see `MobState.isPlayer`).
    public func isPlayerUnit(_ unit: Entity) -> Bool {
        let u = damageable(unit) ?? unit
        if let test = mobs.isPlayer { return test(self, u) }
        let owner = petOwner(u) ?? u
        return !has(Threat.self, for: owner) && !has(MobBehavior.self, for: owner)
    }

    /// `mob`'s live state (nil before the "mobs" system first saw it).
    public func mobState(of mob: Entity) -> MobUnitState? { mobs.units[damageable(mob) ?? mob] }

    /// Where `mob` resets to.
    public func mobHome(of mob: Entity) -> Vec3? { mobState(of: mob)?.home }

    /// Whether `mob` is running home (immune, no threat).
    public func isEvading(_ mob: Entity) -> Bool { mobState(of: mob)?.mode == .evading }

    /// Moves `entity` so its world position is `position` (through its parent).
    public func setWorldPosition(_ entity: Entity, _ position: Vec3) {
        if let parent = parent(of: entity), has(Transform.self, for: parent) {
            let local = worldMatrix(of: parent).inverse * Vec4(position.x, position.y, position.z, 1)
            modify(Transform.self, for: entity) { $0.position = Vec3(local.x, local.y, local.z) }
        } else {
            modify(Transform.self, for: entity) { $0.position = position }
        }
    }

    /// Notes that a behavior tree leaf steered `mob` this frame (home or away), so the system
    /// doesn't move it too.
    public func noteMobDriven(_ mob: Entity) { mobs.drivenAt[mob] = mobs.time }

    /// The route `name` names: one registered in `mobs.routes`, else a `.path` file.
    public func patrolRoute(_ name: String) -> MobPatrolRoute? {
        guard !name.isEmpty else { return nil }
        return mobs.routes[name] ?? mobs.routeLoader?(name)
    }
}
