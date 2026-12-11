#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Targeting (ACRO_NEEDS 9): a unit's selected target and focus target (`Target`), target of
// target, tab-targeting through the attackable units in front of the camera, and line-of-sight
// checks (a physics raycast that Engine plugs in: `TargetingState.lineOfSight`). Threat tables
// and combat state are in Threat.swift, factions in Factions.swift. `World.targeting` holds the
// state of all three.
//
// Servers own `Target`: a client asks with a typed request (EngineNet TargetNet.swift) and the
// server validates it. `Target` replicates to everyone, so every client sees what each player
// and NPC is targeting (target-of-target frames, an NPC turning to its new victim).

/// What a unit has selected: its target and its focus target. Players set it (clicks, tab);
/// an NPC with a `Threat` component targets its threat victim.
public struct Target: Component, Equatable, Sendable {
    public static let componentName = "Target"
    public static var fieldHints: [String: FieldHints] {
        ["current": FieldHints(tooltip: "The selected unit (abilities aim at it; pets attack it in combat)"),
         "focus": FieldHints(tooltip: "The focus target: a second unit kept in view")]
    }

    public var current: EntityRef
    public var focus: EntityRef

    public init(current: EntityRef = .none, focus: EntityRef = .none) {
        self.current = current
        self.focus = focus
    }

    private enum CodingKeys: String, CodingKey { case current, focus }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(current: try c.decodeIfPresent(EntityRef.self, forKey: .current) ?? .none,
                  focus: try c.decodeIfPresent(EntityRef.self, forKey: .focus) ?? .none)
    }
}

/// Why a unit can't be targeted.
public enum TargetFailure: String, Codable, CaseIterable, Sendable, Error {
    case noUnit, gone, tooFar

    public var message: String {
        switch self {
        case .noUnit: return "That isn't a unit (no Health)"
        case .gone: return "That doesn't exist"
        case .tooFar: return "Too far away to target"
        }
    }
}

/// A unit tab-targeting could pick, with how it scored (lower is better).
public struct TabCandidate: Equatable, Sendable {
    public var unit: Entity
    public var distance: Float
    /// Degrees off the camera's forward direction (flat).
    public var angle: Float
    public var score: Float
}

/// The targeting, threat and combat state of a world. `World.targeting`.
@MainActor
public final class TargetingState {
    // MARK: Factions

    /// The faction table in use; nil uses `factionLoader` (the project's, set by Engine's
    /// `addGameplay`), else the team rule.
    public var factions: FactionTable?
    public var factionLoader: (() -> FactionTable?)?

    /// The faction table reactions come from, if any.
    public func factionTable() -> FactionTable? { factions ?? factionLoader?() }

    // MARK: Line of sight

    /// Whether nothing blocks the segment between two points: (world, from, to, viewer, target).
    /// Engine's `addGameplay` sets a physics raycast that ignores units (anything with `Health`);
    /// nil: everything is in sight.
    public var lineOfSight: ((World, Vec3, Vec3, Entity, Entity?) -> Bool)?
    /// Meters above a unit's origin its eyes (and its center for others' sight) are.
    public var eyeHeight: Float = 1.5

    // MARK: Target selection

    /// Farthest a unit can target another (servers refuse requests beyond it).
    public var maxTargetDistance: Float = 100
    /// Tab-targeting: how far, and the cone in front of the camera (full angle, degrees).
    public var tabRange: Float = 40
    public var tabAngle: Float = 120
    /// Seconds without a tab press after which cycling starts again from the best candidate.
    public var tabResetTime: Double = 5
    /// How much being off-center costs a candidate: its score is distance × (1 + weight × angle / half cone).
    public var tabAngleWeight: Float = 1
    struct TabHistory {
        var visited: [Entity]
        var at: Double
    }
    var tabHistory: [Entity: TabHistory] = [:]

    // MARK: Threat and combat (Threat.swift)

    /// Each NPC's threat table (NPCs with a `Threat` component that have been engaged).
    public internal(set) var tables: [Entity: ThreatTable] = [:]
    /// Threat per point of effective healing, split across the healer's engaged enemies (0.5).
    public var healingThreat: Float = 0.5
    /// Pull-over: another unit becomes the victim with more than 110% of its threat in melee
    /// range of the NPC (`Threat.meleeRange`), 130% from farther away.
    public var meleeOvertake: Float = 1.1
    public var rangedOvertake: Float = 1.3
    /// Seconds after the last hostile action between units without threat tables (players
    /// fighting players) that they stay in combat.
    public var combatTimeout: Float = 5
    /// The stat that multiplies a unit's threat (a tank stance's aura: `{stat: threat, kind:
    /// multiply, value: 1.5}`); a stat table needn't define it.
    public var threatStat = "threat"
    /// Whether the combat state writes `Attributes.inCombat` (in- / out-of-combat regen).
    public var drivesAttributes = true
    /// Whether this world decides threat and combat (servers, single player). Client mirrors set
    /// it false and show what the server sends (EngineNet TargetNet.swift).
    public var isAuthority = true
    /// Units in combat as of the last update (on a mirror: as the server said).
    public internal(set) var inCombat: Set<Entity> = []
    /// Seconds of timer-based combat left per unit.
    public internal(set) var combatTimers: [Entity: Float] = [:]
    /// Seconds of targeting time so far.
    public internal(set) var time: Double = 0
    /// Bumps whenever a threat table changes (servers send tables when it moves).
    public internal(set) var revision = 0
    var lastHit = 0
    var handledHits: Set<Int> = []
    var drivenTargets: [Entity: Entity] = [:]
    /// Behavior tree targets NPCs had before threat took them over (Engine restores them when
    /// the fight ends).
    public var savedTreeTargets: [Entity: EntityRef] = [:]

    public init() {}

    /// Sets (or clears) an NPC's threat table as a server reported it (client mirrors).
    public func mirrorTable(_ table: ThreatTable?, for npc: Entity) {
        tables[npc] = table
        revision += 1
    }

    /// Sets whether a unit is in combat as a server reported it (client mirrors).
    public func mirrorCombat(_ unit: Entity, _ inCombat: Bool) {
        if inCombat { self.inCombat.insert(unit) } else { self.inCombat.remove(unit) }
    }
}

@MainActor
enum TargetingAttachment {
    private struct Entry {
        weak var world: World?
        let state: TargetingState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> TargetingState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = TargetingState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's targeting, threat and combat state.
    public var targeting: TargetingState { TargetingAttachment.state(for: self) }

    // MARK: Target

    /// `unit`'s selected target, if it still exists.
    public func target(of unit: Entity) -> Entity? {
        guard isAlive(unit), let ref = get(Target.self, for: unit)?.current, !ref.isNone else { return nil }
        return resolve(ref)
    }

    /// `unit`'s focus target, if it still exists.
    public func focusTarget(of unit: Entity) -> Entity? {
        guard isAlive(unit), let ref = get(Target.self, for: unit)?.focus, !ref.isNone else { return nil }
        return resolve(ref)
    }

    /// What `unit`'s target is targeting (a boss's target, for healers and tanks).
    public func targetOfTarget(of unit: Entity) -> Entity? {
        guard let target = target(of: unit), target != unit else { return nil }
        return self.target(of: target)
    }

    /// Why `viewer` can't target `unit`, nil if it can: it must be a unit (it or an ancestor has
    /// `Health`; dead units can be targeted, for loot and resurrection) within `maxTargetDistance`.
    public func targetFailure(_ unit: Entity, by viewer: Entity) -> TargetFailure? {
        guard isAlive(unit) else { return .gone }
        guard let u = damageable(unit) else { return .noUnit }
        // A unit out of the viewer's phase (Phase, ACRO_NEEDS 12) doesn't exist for it.
        if !isVisible(u, toPlayer: viewer) { return .gone }
        if u != viewer, length(abilityPosition(u) - abilityPosition(viewer)) > targeting.maxTargetDistance { return .tooFar }
        return nil
    }

    /// Selects `unit` (nil clears) as `viewer`'s target, or its focus target with `focus`; a hit
    /// on a body part selects the unit it belongs to. Adds a `Target` component when it has none.
    /// Returns why not when it can't be targeted (nothing changes then).
    @discardableResult
    public func setTarget(_ unit: Entity?, for viewer: Entity, focus: Bool = false) -> TargetFailure? {
        guard isAlive(viewer) else { return .gone }
        var ref = EntityRef.none
        if let unit {
            if let failure = targetFailure(unit, by: viewer) { return failure }
            let u = damageable(unit) ?? unit
            ref = EntityRef(ensureID(of: u))
        }
        var target = get(Target.self, for: viewer) ?? Target()
        if focus { target.focus = ref } else { target.current = ref }
        if get(Target.self, for: viewer) != target { add(target, to: viewer) }
        return nil
    }

    // MARK: Line of sight

    /// A unit's eyes (its origin plus `targeting.eyeHeight`).
    public func eyePosition(of unit: Entity) -> Vec3 {
        abilityPosition(damageable(unit) ?? unit) + Vec3(0, targeting.eyeHeight, 0)
    }

    /// Whether `viewer` can see `unit`: nothing but units between their eyes (always true without
    /// a line-of-sight test, or for a unit and itself).
    public func hasLineOfSight(_ viewer: Entity, _ unit: Entity) -> Bool {
        let a = damageable(viewer) ?? viewer, b = damageable(unit) ?? unit
        guard a != b, let test = targeting.lineOfSight else { return true }
        return test(self, eyePosition(of: a), eyePosition(of: b), a, b)
    }

    /// Whether `viewer` can see `point` (a ground target: checked a little above the ground).
    public func hasLineOfSight(_ viewer: Entity, to point: Vec3) -> Bool {
        guard let test = targeting.lineOfSight else { return true }
        let a = damageable(viewer) ?? viewer
        return test(self, eyePosition(of: a), point + Vec3(0, 0.25, 0), a, nil)
    }

    // MARK: Tab targeting

    /// The units tab-targeting can pick for `viewer`, best first: living, attackable
    /// (`isHostile`: hostile or neutral), within `range` (default `targeting.tabRange`) of the
    /// viewer, inside the cone of `angle` degrees (default `targeting.tabAngle`) around the
    /// camera's flattened `forward` from `eye`, and in line of sight. The score is the distance
    /// times (1 + `tabAngleWeight` × angle / half the cone): nearer and more centered is better.
    public func tabTargetCandidates(for viewer: Entity, eye: Vec3, forward: Vec3, range: Float? = nil, angle: Float? = nil) -> [TabCandidate] {
        let state = targeting
        let range = range ?? state.tabRange, half = Swift.max((angle ?? state.tabAngle) / 2, 1) * .pi / 180
        var flat = Vec3(forward.x, 0, forward.z)
        flat = length(flat) > 1e-5 ? normalize(flat) : abilityFacing(viewer)
        let me = damageable(viewer) ?? viewer
        let at = abilityPosition(me)
        var found: [TabCandidate] = []
        for entity in unitsNear(at, radius: range) {
            guard let health = get(Health.self, for: entity), !health.dead, entity != me, isHostile(me, entity),
                  isVisible(entity, toPlayer: me) else { continue }
            let p = abilityPosition(entity)
            let distance = length(p - at)
            guard distance <= range else { continue }
            var toward = Vec3(p.x - eye.x, 0, p.z - eye.z)
            var off: Float = 0
            if length(toward) > 1e-4 {
                toward = normalize(toward)
                off = acosf(Swift.min(Swift.max(dot(toward, flat), -1), 1))
            }
            guard off <= half else { continue }
            found.append(TabCandidate(unit: entity, distance: distance, angle: off * 180 / .pi,
                                      score: distance * (1 + state.tabAngleWeight * off / half)))
        }
        found = found.filter { hasLineOfSight(me, $0.unit) }
        found.sort { $0.score != $1.score ? $0.score < $1.score : $0.unit.index < $1.unit.index }
        return found
    }

    /// Tab: selects the next unit for `viewer` (see `tabTargetCandidates`). Presses within
    /// `tabResetTime` of each other walk the candidates best first without picking one twice;
    /// once every candidate had its turn the cycle starts over. Returns the new target (nil: none
    /// in front; the target doesn't change).
    @discardableResult
    public func tabTarget(for viewer: Entity, eye: Vec3, forward: Vec3, range: Float? = nil, angle: Float? = nil) -> Entity? {
        let state = targeting
        let candidates = tabTargetCandidates(for: viewer, eye: eye, forward: forward, range: range, angle: angle).map(\.unit)
        guard !candidates.isEmpty else { return nil }
        var history = state.tabHistory[viewer] ?? TargetingState.TabHistory(visited: [], at: -.infinity)
        if state.time - history.at > state.tabResetTime { history.visited = [] }
        let current = target(of: viewer)
        if let current, !history.visited.contains(current) { history.visited.append(current) }
        var next = candidates.first { !history.visited.contains($0) }
        if next == nil {
            // Everyone had a turn: a new cycle from the best, skipping the one selected now.
            history.visited = []
            next = candidates.first { $0 != current } ?? candidates.first
        }
        guard let next else { return nil }
        history.visited.append(next)
        history.at = state.time
        state.tabHistory[viewer] = history
        setTarget(next, for: viewer)
        return next
    }
}
