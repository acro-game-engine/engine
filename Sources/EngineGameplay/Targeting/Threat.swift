#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Threat tables and combat state (ACRO_NEEDS 9).
//
// An NPC with a `Threat` component keeps a threat table once it is engaged: every unit that
// attacked it, debuffed it, healed someone it fights, or that it attacked. Threat comes from:
//
// - damage: 1 per point dealt, times the attacker's threat multiplier (the `threat` stat or the
//   modifiers on it: a tank stance's `multiply 1.5`) and the ability's `threat` multiplier;
// - healing: `healingThreat` (0.5) per point of effective healing (not overhealing), times the
//   healer's multipliers, split evenly across every NPC fighting the healer or the healed unit;
// - taunts: the taunter's threat rises to the top of the table and the NPC is fixated on it for
//   the taunt's duration;
// - threat effects: `percent` of the current threat, then `amount` (-100%: dropped from the table);
// - any other hostile action (a debuff, an interrupt): onto the table with no threat.
//
// The NPC's victim (who it attacks) is a fixated unit while the fixate lasts; else it keeps its
// victim until another unit has more than 110% of the victim's threat while in melee range of the
// NPC (`Threat.meleeRange`), or 130% from farther away. An NPC that `followsThreat` targets its
// victim (`Target.current`, which replicates), and Engine points its behavior tree at it.
//
// Combat: a unit is in combat while it has a threat table, is on one, has a pet that is, or for
// `combatTimeout` (5 s) after a hostile action against a unit without a threat table (players
// fighting players). A table loses units that die, despawn or turn friendly, and goes away when it
// is empty or its NPC dies, so killing the last enemy leaves combat at once. The "targeting"
// system (`World.updateTargeting`) keeps it all current, logs threat changes and units entering
// and leaving combat in the combat log, and sets `Attributes.inCombat`.

/// Makes a unit (an NPC) keep a threat table and fight whoever tops it.
public struct Threat: Component, Equatable, Sendable {
    public static let componentName = "Threat"
    public static var fieldHints: [String: FieldHints] {
        ["meleeRange": FieldHints(range: 0...50, step: 0.25, tooltip: "Meters within which another unit needs 110% of the victim's threat to pull it (130% beyond)"),
         "followsThreat": FieldHints(tooltip: "Target (and chase with its behavior tree) the unit at the top of its threat table")]
    }

    public var meleeRange: Float
    public var followsThreat: Bool

    public init(meleeRange: Float = 5, followsThreat: Bool = true) {
        self.meleeRange = meleeRange
        self.followsThreat = followsThreat
    }

    private enum CodingKeys: String, CodingKey { case meleeRange, followsThreat }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(meleeRange: try c.decodeIfPresent(Float.self, forKey: .meleeRange) ?? 5,
                  followsThreat: try c.decodeIfPresent(Bool.self, forKey: .followsThreat) ?? true)
    }
}

/// One unit's threat on an NPC.
public struct ThreatEntry: Equatable, Sendable {
    public var unit: Entity
    public var threat: Float

    public init(unit: Entity, threat: Float) {
        self.unit = unit
        self.threat = threat
    }
}

/// A fixate: the NPC attacks `unit` whatever the threat, for `remaining` seconds.
public struct ThreatFixate: Equatable, Sendable {
    public var unit: Entity
    public var remaining: Float

    public init(unit: Entity, remaining: Float) {
        self.unit = unit
        self.remaining = remaining
    }
}

/// An NPC's threat table.
public struct ThreatTable: Equatable, Sendable {
    /// In the order units joined.
    public var entries: [ThreatEntry]
    /// Who it attacks now.
    public var victim: Entity?
    public var fixate: ThreatFixate?

    public init(entries: [ThreatEntry] = [], victim: Entity? = nil, fixate: ThreatFixate? = nil) {
        self.entries = entries
        self.victim = victim
        self.fixate = fixate
    }

    public func threat(of unit: Entity) -> Float? { entries.first { $0.unit == unit }?.threat }
    /// Highest threat first (ties: who joined first).
    public var sorted: [ThreatEntry] {
        entries.enumerated().sorted { $0.element.threat != $1.element.threat ? $0.element.threat > $1.element.threat : $0.offset < $1.offset }.map(\.element)
    }
    public var top: ThreatEntry? { sorted.first }

    mutating func ensure(_ unit: Entity) -> Int {
        if let i = entries.firstIndex(where: { $0.unit == unit }) { return i }
        entries.append(ThreatEntry(unit: unit, threat: 0))
        return entries.count - 1
    }
}

extension World {
    // MARK: Queries

    /// `npc`'s threat table, highest first (empty when it has none).
    public func threatList(of npc: Entity) -> [ThreatEntry] { targeting.tables[damageable(npc) ?? npc]?.sorted ?? [] }

    /// `npc`'s threat table, if it has one now.
    public func threatTable(of npc: Entity) -> ThreatTable? { targeting.tables[damageable(npc) ?? npc] }

    /// Who `npc` attacks because of its threat table (fixate, then the pull-over rule).
    public func threatVictim(of npc: Entity) -> Entity? { targeting.tables[damageable(npc) ?? npc]?.victim }

    /// `unit`'s threat on `npc` (nil: not on its table).
    public func threat(of unit: Entity, on npc: Entity) -> Float? {
        targeting.tables[damageable(npc) ?? npc]?.threat(of: damageable(unit) ?? unit)
    }

    /// The NPCs whose threat tables `unit` is on.
    public func threatTables(containing unit: Entity) -> [Entity] {
        let u = damageable(unit) ?? unit
        return targeting.tables.filter { $0.value.threat(of: u) != nil }.keys.sorted { $0.index < $1.index }
    }

    /// Whether `unit` is in combat (see the notes at the top of Threat.swift). Live on an
    /// authority, as last updated plus anything since; on a mirror, as the server said.
    public func isInCombat(_ unit: Entity) -> Bool {
        let u = damageable(unit) ?? unit
        let state = targeting
        guard state.isAuthority else { return state.inCombat.contains(u) }
        return computeInCombat(u)
    }

    func computeInCombat(_ u: Entity) -> Bool {
        let state = targeting
        if (state.combatTimers[u] ?? 0) > 0 { return true }
        if let table = state.tables[u], !table.entries.isEmpty { return true }
        for (_, table) in state.tables where table.threat(of: u) != nil { return true }
        // A pet's fight is its owner's.
        for pet in pets(of: u) where pet != u {
            if (state.combatTimers[pet] ?? 0) > 0 || state.tables.values.contains(where: { $0.threat(of: pet) != nil }) { return true }
        }
        return false
    }

    /// The multiplier on `unit`'s threat: its `threat` stat (`targeting.threatStat`) when its
    /// stat sheet has one, else 1 with the modifiers on that stat applied (add, percent, multiply,
    /// override); 1 without `Attributes`. Never negative.
    public func threatMultiplier(of unit: Entity) -> Float {
        let name = targeting.threatStat
        guard let a = get(Attributes.self, for: unit) ?? damageable(unit).flatMap({ get(Attributes.self, for: $0) }) else { return 1 }
        // A stat the sheet (or the entity's base values) defines: its value. Otherwise values may
        // hold it computed from 0, so apply the modifiers to 1 instead.
        if let value = a.values[name], a.base[name] != nil || attributeState.sheet(for: a)?.contains(name) == true { return Swift.max(value, 0) }
        let mods = a.modifiers.filter { $0.stat == name }
        guard !mods.isEmpty else { return 1 }
        return Swift.max(StatSheet.apply(mods, to: 1, min: 0, max: nil).value, 0)
    }

    // MARK: Changing threat

    /// Whether `npc` keeps a threat table: it has a `Threat` component and is alive.
    func keepsThreat(_ npc: Entity) -> Bool { has(Threat.self, for: npc) && isLivingUnit(npc) }

    /// Adds `amount` threat (after multipliers) for `unit` on `npc`'s table, putting it there.
    /// Returns false when `npc` keeps no threat table.
    @discardableResult
    public func addThreat(_ amount: Float, from unit: Entity, on npc: Entity) -> Bool {
        let u = damageable(unit) ?? unit, n = damageable(npc) ?? npc
        guard u != n, keepsThreat(n), isLivingUnit(u), amount.isFinite else { return false }
        let state = targeting
        var table = state.tables[n] ?? ThreatTable()
        let i = table.ensure(u)
        table.entries[i].threat = Swift.max(table.entries[i].threat + amount, 0)
        if table.victim == nil { table.victim = u }
        state.tables[n] = table
        state.revision += 1
        return true
    }

    /// Changes `unit`'s threat on `npc`: by `percent` of it, then adds `add`. -100 percent (and
    /// nothing added) drops it from the table (Feign Death); it can leave combat. Logged.
    @discardableResult
    public func changeThreat(of unit: Entity, on npc: Entity, percent: Float = 0, add: Float = 0, reason: String = "") -> Bool {
        let u = damageable(unit) ?? unit, n = damageable(npc) ?? npc
        let state = targeting
        guard keepsThreat(n) else { return false }
        if percent <= -100, add <= 0 {
            dropThreat(of: u, on: n)
            abilities.record(CombatLogEntry(kind: .threat, source: u, target: n, amount: 0, reason: reason.isEmpty ? "drops" : "drops (\(reason))"))
            return true
        }
        var table = state.tables[n] ?? ThreatTable()
        let i = table.ensure(u)
        let before = table.entries[i].threat
        table.entries[i].threat = Swift.max(before * (1 + percent / 100) + add, 0)
        if table.victim == nil { table.victim = u }
        state.tables[n] = table
        state.revision += 1
        abilities.record(CombatLogEntry(kind: .threat, source: u, target: n, amount: table.entries[i].threat,
                                        reason: reason.isEmpty ? "changes" : "changes (\(reason))"))
        return true
    }

    /// Takes `unit` off `npc`'s threat table (every table with nil): Feign Death, vanish.
    public func dropThreat(of unit: Entity, on npc: Entity? = nil) {
        let u = damageable(unit) ?? unit
        let state = targeting
        for n in npc.map({ [damageable($0) ?? $0] }) ?? Array(state.tables.keys) {
            guard var table = state.tables[n], table.threat(of: u) != nil else { continue }
            table.entries.removeAll { $0.unit == u }
            if table.victim == u { table.victim = nil }
            if table.fixate?.unit == u { table.fixate = nil }
            state.tables[n] = table
            state.revision += 1
        }
    }

    /// Forgets `npc`'s whole threat table (it evades, or resets).
    public func clearThreat(of npc: Entity) {
        let n = damageable(npc) ?? npc
        if targeting.tables.removeValue(forKey: n) != nil { targeting.revision += 1 }
    }

    /// Makes `npc` attack `unit` whatever the threat for `duration` seconds (on its table).
    @discardableResult
    public func fixate(_ npc: Entity, on unit: Entity, duration: Float) -> Bool {
        let u = damageable(unit) ?? unit, n = damageable(npc) ?? npc
        guard addThreat(0, from: u, on: n), var table = targeting.tables[n] else { return false }
        table.fixate = ThreatFixate(unit: u, remaining: Swift.max(duration, 0))
        table.victim = u
        targeting.tables[n] = table
        targeting.revision += 1
        return true
    }

    /// A taunt: `taunter`'s threat on `npc` rises to the top of its table and `npc` is fixated on
    /// it for `duration`. Afterwards others need the pull-over margin over the taunter.
    @discardableResult
    public func taunt(_ npc: Entity, by taunter: Entity, duration: Float) -> Bool {
        let u = damageable(taunter) ?? taunter, n = damageable(npc) ?? npc
        guard addThreat(0, from: u, on: n), var table = targeting.tables[n] else { return false }
        let top = table.top?.threat ?? 0
        let i = table.ensure(u)
        table.entries[i].threat = Swift.max(table.entries[i].threat, top)
        targeting.tables[n] = table
        abilities.record(CombatLogEntry(kind: .threat, source: u, target: n, amount: table.entries[i].threat, reason: "taunted"))
        return fixate(n, on: u, duration: duration)
    }

    // MARK: Hooks (abilities, hits)

    /// `attacker` did something hostile to `victim`: whichever of them keeps a threat table puts
    /// the other on it; between units without `Threat` both start the combat timer. (A killing
    /// blow on an NPC starts no timer: its table goes, and the fight with it ends.)
    func noteHostileAction(by attacker: Entity, against victim: Entity) {
        let a = damageable(attacker) ?? attacker, v = damageable(victim) ?? victim
        guard a != v, isLivingUnit(a), isAlive(v) else { return }
        let victimHasThreat = has(Threat.self, for: v), attackerHasThreat = has(Threat.self, for: a)
        if victimHasThreat { addThreat(0, from: a, on: v) }
        if attackerHasThreat, isLivingUnit(v) { addThreat(0, from: v, on: a) }
        if !victimHasThreat && !attackerHasThreat {
            let state = targeting
            state.combatTimers[a] = state.combatTimeout
            if isLivingUnit(v) { state.combatTimers[v] = state.combatTimeout }
        }
    }

    /// A hit `attacker` dealt: threat on the victim (times multipliers) and combat.
    func noteDamage(_ hit: HitEvent, by attacker: Entity, abilityThreat: Float = 1) {
        targeting.handledHits.insert(hit.sequence)
        let a = damageable(attacker) ?? attacker
        guard hit.damage > 0, isHostile(a, hit.victim) else { return }
        noteHostileAction(by: a, against: hit.victim)
        addThreat(hit.damage * abilityThreat * threatMultiplier(of: a), from: a, on: hit.victim)
    }

    /// `healer` healed `unit` by `amount` (effective): threat split across their enemies.
    func noteHealing(_ amount: Float, by healer: Entity, on unit: Entity, abilityThreat: Float = 1) {
        let h = damageable(healer) ?? healer, u = damageable(unit) ?? unit
        let state = targeting
        guard isLivingUnit(h) else { return }
        let enemies = state.tables.keys.filter { npc in
            guard let table = state.tables[npc], isLivingUnit(npc), isHostile(npc, h) else { return false }
            return table.threat(of: u) != nil || table.threat(of: h) != nil
        }.sorted { $0.index < $1.index }
        if enemies.isEmpty {
            // Healing someone fighting without tables (a duel) joins the fight.
            if (state.combatTimers[u] ?? 0) > 0 { state.combatTimers[h] = state.combatTimeout }
            return
        }
        let each = Swift.max(amount, 0) * state.healingThreat * abilityThreat * threatMultiplier(of: h) / Float(enemies.count)
        for npc in enemies { addThreat(each, from: h, on: npc) }
    }

    // MARK: Update

    /// The "targeting" system (after "abilities"): threat from hits that didn't come from
    /// abilities (hitboxes, `applyDamage` from game code), combat timers, fixates, threat tables
    /// losing the dead and the gone, each NPC's victim (fixate, then pull-over) and target,
    /// units entering and leaving combat (logged; `Attributes.inCombat`).
    public func updateTargeting(dt: Float? = nil) {
        let dt = Swift.max(dt ?? time.delta, 0)
        let state = targeting
        state.time += Double(dt)
        guard state.isAuthority else { return }
        // Hits from outside abilities.
        let hits = Array(combat.events(after: state.lastHit))
        state.lastHit = combat.lastSequence
        for hit in hits where !state.handledHits.contains(hit.sequence) {
            guard let attacker = hit.attacker, isAlive(attacker) else { continue }
            noteDamage(hit, by: attacker)
        }
        state.handledHits.removeAll()
        // Combat timers.
        for (unit, left) in state.combatTimers {
            state.combatTimers[unit] = left - dt > 0 && isLivingUnit(unit) ? left - dt : nil
        }
        // Threat tables.
        for (npc, var table) in state.tables {
            guard isAlive(npc), keepsThreat(npc) else {
                state.tables[npc] = nil
                state.revision += 1
                continue
            }
            let before = table
            table.entries.removeAll { !isLivingUnit($0.unit) || !isHostile(npc, $0.unit) }
            if var fixate = table.fixate {
                fixate.remaining -= dt
                table.fixate = fixate.remaining > 0 && table.threat(of: fixate.unit) != nil ? fixate : nil
            }
            table.victim = chooseVictim(of: npc, table)
            if table.entries.isEmpty {
                state.tables[npc] = nil
                state.revision += 1
                continue
            }
            if table != before {
                // Fixate countdown alone doesn't count as a change worth sending.
                var a = table, b = before
                a.fixate = nil
                b.fixate = nil
                if a != b { state.revision += 1 }
            }
            state.tables[npc] = table
        }
        // NPCs target their victims.
        for (npc, table) in state.tables {
            guard let settings = get(Threat.self, for: npc), settings.followsThreat, let victim = table.victim else { continue }
            if target(of: npc) != victim { setTarget(victim, for: npc) }
            if abilities.timers[npc]?.target != victim { setAbilityTarget(victim, for: npc) }
            state.drivenTargets[npc] = victim
        }
        for (npc, victim) in state.drivenTargets where state.tables[npc] == nil {
            state.drivenTargets[npc] = nil
            guard isAlive(npc) else { continue }
            if target(of: npc) == victim { setTarget(nil, for: npc) }
            if abilities.timers[npc]?.target == victim { setAbilityTarget(nil, for: npc) }
        }
        // Who is in combat now.
        var now = Set<Entity>()
        for unit in state.combatTimers.keys { now.insert(unit) }
        for (npc, table) in state.tables {
            now.insert(npc)
            for entry in table.entries { now.insert(entry.unit) }
        }
        for unit in now { if let owner = petOwner(unit) { now.insert(owner) } }
        let entered = now.subtracting(state.inCombat).sorted { $0.index < $1.index }
        let left = state.inCombat.subtracting(now).filter { isAlive($0) }.sorted { $0.index < $1.index }
        state.inCombat = now
        for unit in entered {
            let with = state.tables[unit]?.victim ?? state.tables.first { $0.value.threat(of: unit) != nil }?.key
            abilities.record(CombatLogEntry(kind: .enterCombat, source: with, target: unit))
        }
        for unit in left { abilities.record(CombatLogEntry(kind: .leaveCombat, target: unit)) }
        if state.drivesAttributes {
            for unit in entered + left where has(Attributes.self, for: unit) {
                let value = now.contains(unit)
                if get(Attributes.self, for: unit)?.inCombat != value { modify(Attributes.self, for: unit) { $0.inCombat = value } }
            }
        }
        if state.tabHistory.keys.contains(where: { !isAlive($0) }) { state.tabHistory = state.tabHistory.filter { isAlive($0.key) } }
    }

    /// The fixated unit; else the current victim unless another passes the pull-over margin
    /// (`meleeOvertake` within `Threat.meleeRange`, else `rangedOvertake`); else the top.
    func chooseVictim(of npc: Entity, _ table: ThreatTable) -> Entity? {
        if let fixate = table.fixate, table.threat(of: fixate.unit) != nil { return fixate.unit }
        guard let top = table.top else { return nil }
        guard let victim = table.victim, let held = table.threat(of: victim) else { return top.unit }
        guard top.unit != victim else { return victim }
        let state = targeting
        let melee = get(Threat.self, for: npc)?.meleeRange ?? 5
        let close = length(abilityPosition(top.unit) - abilityPosition(npc)) <= melee
        return top.threat > held * (close ? state.meleeOvertake : state.rangedOvertake) ? top.unit : victim
    }
}
