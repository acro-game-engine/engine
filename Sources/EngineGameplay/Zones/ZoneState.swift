#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Multi-zone worlds (ACRO_NEEDS 16): what the gameplay side of a zone server needs, without any
// networking (the servers, links and handoff protocol are in EngineNet / Engine, docs/Server.md
// "Multi-zone worlds").
//
// - `ZoneMirror` marks an entity another zone server owns, copied here read-only over the
//   server-to-server link because it is within the border overlap. Gameplay leaves mirrors
//   alone: mobs don't aggro on them, abilities refuse them as targets (`CastFailure.otherZone`)
//   and area effects skip them. The link overwrites their replicated components every snapshot.
// - `ZoneTransferState` is a unit's in-flight state that isn't in its character record: auras
//   (with their remaining time and tick progress), cooldowns of any length, global cooldowns,
//   school lockouts, the cast or channel in progress, diminishing returns, combat timer and its
//   threat entries. Entity references are `EntityID`s, so it means the same in the next server's
//   world. `World.captureZoneTransfer(of:)` takes it on the source, `applyZoneTransfer(_:to:)`
//   restores it on the target, `forgetUnitState(_:)` clears what the source kept.

/// An entity owned by another zone server, mirrored here read-only (see the notes above).
public struct ZoneMirror: Component, Equatable, Sendable {
    public static let componentName = "ZoneMirror"
    public static var isSerialized: Bool { false }
    /// The zone that owns it.
    public var zone: String
    public init(zone: String = "") { self.zone = zone }
}

extension World {
    /// Whether `entity` is a read-only copy of another zone server's (`ZoneMirror`).
    public func isZoneMirror(_ entity: Entity) -> Bool { has(ZoneMirror.self, for: entity) }
}

/// A unit's in-flight gameplay state, for a zone handoff (Codable: it goes through the database).
public struct ZoneTransferState: Codable, Equatable, Sendable {
    public struct Cast: Codable, Equatable, Sendable {
        public var id: Int
        public var ability: String
        public var name: String
        public var rank: Int
        public var target: EntityID?
        public var aim: [Float]?
        public var elapsed: Float
        public var duration: Float
        public var channeled: Bool
        public var ticks: Int
        public var ticksDone: Int
        public var pushbacks: Int
        public var interruptible: Bool
        public var school: String
        public var castWhileMoving: Bool
    }

    public struct Aura: Codable, Equatable, Sendable {
        public var instance: AuraInstance
        /// The caster as an id (the instance's `caster` handle is cleared: it means nothing elsewhere).
        public var caster: EntityID?
    }

    public struct ThreatEntry: Codable, Equatable, Sendable {
        /// The NPC whose table holds the unit.
        public var npc: EntityID
        public var threat: Float
    }

    public var cooldowns: [String: Float] = [:]
    public var cooldownDurations: [String: Float] = [:]
    public var charges: [String: Int] = [:]
    public var gcd: [String: Float] = [:]
    public var gcdDurations: [String: Float] = [:]
    public var lockouts: [String: Float] = [:]
    public var cast: Cast?
    /// The unit it last cast a hostile ability at.
    public var abilityTarget: EntityID?
    public var auras: [Aura] = []
    /// Crowd-control category → applications and seconds until the window resets.
    public var diminishing: [String: DiminishingReturns] = [:]
    /// Seconds left of the combat timer (0: none).
    public var combatTimer: Float = 0
    public var threat: [ThreatEntry] = []
    /// The next cast / aura ids the source would have used for this unit, so ids stay unique on it.
    public var nextIDs: Int = 0

    public init() {}

    public var isEmpty: Bool {
        cooldowns.isEmpty && gcd.isEmpty && lockouts.isEmpty && cast == nil && auras.isEmpty && diminishing.isEmpty && combatTimer <= 0
            && threat.isEmpty
    }
}

extension World {
    /// `entity`'s in-flight state (see `ZoneTransferState`), to move it to another zone server.
    public func captureZoneTransfer(of entity: Entity) -> ZoneTransferState {
        var state = ZoneTransferState()
        func ref(_ e: Entity?) -> EntityID? { e.flatMap { isAlive($0) ? ensureID(of: $0) : nil } }
        let ability = abilities
        if let timers = ability.timers[entity] {
            state.cooldowns = timers.cooldowns.filter { $0.value > 0 }
            state.cooldownDurations = timers.cooldownDurations.filter { state.cooldowns[$0.key] != nil }
            state.charges = timers.charges
            state.gcd = timers.gcd.filter { $0.value > 0 }
            state.gcdDurations = timers.gcdDurations.filter { state.gcd[$0.key] != nil }
            state.lockouts = timers.lockouts.filter { $0.value > 0 }
            state.abilityTarget = ref(timers.target)
            if let c = timers.cast, !c.predicted {
                state.cast = .init(id: c.id, ability: c.ability, name: c.name, rank: c.rank, target: ref(c.target), aim: c.aim.map { [$0.x, $0.y, $0.z] },
                                   elapsed: c.elapsed, duration: c.duration, channeled: c.channeled, ticks: c.ticks, ticksDone: c.ticksDone,
                                   pushbacks: c.pushbacks, interruptible: c.interruptible, school: c.school, castWhileMoving: c.castWhileMoving)
            }
        }
        for aura in ability.auras[entity] ?? [] {
            var instance = aura
            instance.caster = nil
            state.auras.append(.init(instance: instance, caster: ref(aura.caster)))
        }
        for (category, value) in ability.diminishing[entity] ?? [:] { state.diminishing[category.rawValue] = value }
        let targeting = self.targeting
        state.combatTimer = targeting.combatTimers[entity] ?? 0
        for (npc, table) in targeting.tables.sorted(by: { $0.key.index < $1.key.index }) {
            guard let threat = table.threat(of: entity), let id = ref(npc) else { continue }
            state.threat.append(.init(npc: id, threat: threat))
        }
        state.nextIDs = max(ability.nextCastID, ability.nextAuraID)
        return state
    }

    /// Restores `state` on `entity` (the same character, now owned here). Casters, targets and
    /// threat tables are resolved by id; ones this world doesn't have (or only mirrors) are
    /// dropped: a cast at a unit that stayed behind is cancelled, threat on another server's
    /// mob is gone. Returns what couldn't be restored, for the log.
    @discardableResult
    public func applyZoneTransfer(_ state: ZoneTransferState, to entity: Entity) -> [String] {
        var dropped: [String] = []
        func resolve(_ id: EntityID?) -> Entity? { id.flatMap { self.entity(for: $0) } }
        let ability = abilities
        ability.nextCastID = max(ability.nextCastID, state.nextIDs)
        ability.nextAuraID = max(ability.nextAuraID, state.nextIDs)
        var timers = ability.timers[entity] ?? CasterTimers()
        for (key, value) in state.cooldowns { timers.cooldowns[key] = max(timers.cooldowns[key] ?? 0, value) }
        for (key, value) in state.cooldownDurations { timers.cooldownDurations[key] = value }
        for (key, value) in state.charges { timers.charges[key] = value }
        for (key, value) in state.gcd { timers.gcd[key] = value }
        for (key, value) in state.gcdDurations { timers.gcdDurations[key] = value }
        for (key, value) in state.lockouts { timers.lockouts[key] = value }
        timers.target = resolve(state.abilityTarget)
        if let c = state.cast {
            let target = resolve(c.target)
            if c.target != nil, target == nil || target.map(isZoneMirror) == true {
                dropped.append("cast \(c.ability): its target stayed on the other server")
            } else {
                timers.cast = ActiveCast(id: c.id, ability: c.ability, name: c.name, rank: c.rank, target: target,
                                         aim: c.aim.flatMap { $0.count == 3 ? Vec3($0[0], $0[1], $0[2]) : nil }, elapsed: c.elapsed,
                                         duration: c.duration, channeled: c.channeled, ticks: c.ticks, ticksDone: c.ticksDone, pushbacks: c.pushbacks,
                                         interruptible: c.interruptible, school: c.school, castWhileMoving: c.castWhileMoving)
            }
        }
        timers.lastPosition = nil
        ability.timers[entity] = timers
        var auras: [AuraInstance] = []
        for aura in state.auras {
            var instance = aura.instance
            instance.caster = resolve(aura.caster)
            auras.append(instance)
        }
        if !auras.isEmpty {
            ability.auras[entity] = auras
            // Stat modifiers come back with the auras (they were on the source's Attributes).
            for aura in auras {
                removeModifiers(source: aura.modifierSource, from: entity)
                addAuraModifiers(aura, to: entity)
            }
        }
        var diminishing: [CrowdControl: DiminishingReturns] = [:]
        for (key, value) in state.diminishing { if let category = CrowdControl(rawValue: key) { diminishing[category] = value } }
        if !diminishing.isEmpty { ability.diminishing[entity] = diminishing }
        if state.combatTimer > 0 { targeting.combatTimers[entity] = state.combatTimer }
        for entry in state.threat {
            guard let npc = resolve(entry.npc), !isZoneMirror(npc) else {
                dropped.append("threat on \(entry.npc): that unit is on the other server")
                continue
            }
            addThreat(entry.threat, from: entity, on: npc)
        }
        return dropped
    }

    /// Forgets `entity`'s in-flight state here (it moved to another zone server): its cooldowns,
    /// cast, auras, diminishing returns, combat timer and its place on threat tables (the mobs
    /// here lose it, as when a player leashes them). Logs nothing.
    public func forgetUnitState(_ entity: Entity) {
        let ability = abilities
        ability.timers[entity] = nil
        ability.auras[entity] = nil
        ability.diminishing[entity] = nil
        targeting.combatTimers[entity] = nil
        dropThreat(of: entity)
        targeting.inCombat.remove(entity)
    }
}
