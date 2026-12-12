#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The "mobs" system: aggro, social aggro, leash and evade, fleeing (MobBehavior.swift), then
// spawners (Spawner.swift) and encounter areas (EncounterArea.swift).

extension World {
    /// The "mobs" system (after "targeting"): spawners, then every `MobBehavior` (aggro, social
    /// aggro, leash, evade and reset, fleeing, deaths), then encounter areas.
    public func updateMobs(dt: Float? = nil) {
        asStageRun { updateMobsNow(dt: dt) }
    }

    private func updateMobsNow(dt: Float?) {
        let dt = Swift.max(dt ?? time.delta, 0)
        let state = mobs
        state.time += Double(dt)
        guard state.isAuthority else { return }
        updateSpawners(dt)
        var list: [(Entity, MobBehavior)] = []
        query(MobBehavior.self) { entity, behavior in list.append((entity, behavior)) }
        list.sort { $0.0.index < $1.0.index }
        for (mob, behavior) in list { updateMob(mob, behavior, players: nil, dt: dt) }
        for gone in state.units.keys where !isAlive(gone) || !has(MobBehavior.self, for: gone) { state.units[gone] = nil }
        if state.drivenAt.keys.contains(where: { !isAlive($0) }) { state.drivenAt = state.drivenAt.filter { isAlive($0.key) } }
        updateEncounters(dt)
        updatePvP(dt)
    }

    private func updateMob(_ mob: Entity, _ behavior: MobBehavior, players: [(Entity, Bool)]?, dt: Float) {
        guard let health = get(Health.self, for: mob) else { return }
        let state = mobs
        if !has(Threat.self, for: mob) { add(Threat(), to: mob) }
        if !has(Target.self, for: mob) { add(Target(), to: mob) }
        var unit = state.units[mob] ?? MobUnitState(home: abilityPosition(mob))
        defer { state.units[mob] = unit }
        let position = abilityPosition(mob)

        if health.dead {
            if unit.mode != .dead {
                let tapper = unit.tapper.flatMap { isAlive($0) ? $0 : nil }
                unit.mode = .dead
                state.record(MobEvent(kind: .died, entity: mob, other: tapper))
                state.onDeath?(self, mob, tapper)
            }
            return
        }
        if unit.mode == .dead { unit = MobUnitState(home: unit.home).with(spawner: unit.spawner) }

        let table = targeting.tables[mob]
        if let top = table?.top?.unit { unit.lastTop = top }
        if unit.tapper == nil, let first = table?.entries.first?.unit { unit.tapper = first }

        switch unit.mode {
        case .dead:
            return
        case .evading:
            clearThreat(of: mob)
            dropThreat(of: mob)
            modify(Health.self, for: mob) { $0.invulnerableRemaining = Swift.max($0.invulnerableRemaining, 0.5) }
            unit.evadeTime += dt
            let away = length(flat(unit.home - position))
            if away <= state.homeRadius || (behavior.evadeTimeout > 0 && unit.evadeTime >= behavior.evadeTimeout) {
                resetMob(mob, &unit)
            } else if (state.drivenAt[mob] ?? -1) < state.time - 0.25 {
                // No tree walks it home: straight there.
                let speed = behavior.evadeSpeed > 0 ? behavior.evadeSpeed : 6
                let step = Swift.min(speed * dt, away)
                setWorldPosition(mob, position + normalize(flat(unit.home - position)) * step)
            }
            return
        case .idle:
            if table != nil {
                engage(mob, behavior, &unit, by: table?.top?.unit)
            } else if behavior.aggressive, let found = aggroCandidate(for: mob, behavior, players: players) {
                addThreat(0, from: found, on: mob)
                engage(mob, behavior, &unit, by: found)
            } else {
                // A patroller's home moves with it, so it resets where it left its route.
                if !behavior.patrolPath.isEmpty { unit.home = position }
                return
            }
        case .fighting, .fleeing:
            break
        }

        // Fighting or fleeing.
        guard let current = targeting.tables[mob], !current.entries.isEmpty else {
            startEvade(mob, &unit, reason: "fight over")
            return
        }
        if !unit.called { callForHelp(mob, behavior, &unit, radius: behavior.assistRadius, group: true) }
        if behavior.leashDistance > 0, length(position - unit.home) > behavior.leashDistance {
            startEvade(mob, &unit, reason: "leash")
            return
        }
        // Progress toward the victim.
        if let victim = current.victim {
            if victim != unit.progressVictim {
                unit.progressVictim = victim
                unit.bestDistance = .infinity
                unit.noProgress = 0
            }
            let d = length(flat(abilityPosition(victim) - position))
            let melee = (get(Threat.self, for: mob)?.meleeRange ?? 5) + 0.5
            if d <= melee || castState(of: mob) != nil || d < unit.bestDistance - 0.5 || unit.mode == .fleeing {
                unit.bestDistance = Swift.min(unit.bestDistance, d)
                if d <= melee || castState(of: mob) != nil || unit.mode == .fleeing { unit.bestDistance = d }
                unit.noProgress = 0
            } else {
                unit.noProgress += dt
            }
            if behavior.leashTime > 0, unit.noProgress >= behavior.leashTime {
                startEvade(mob, &unit, reason: "no progress")
                return
            }
        }
        // Fleeing.
        if unit.mode == .fleeing {
            unit.fleeRemaining -= dt
            if unit.fleeRemaining <= 0 {
                unit.mode = .fighting
            } else if (state.drivenAt[mob] ?? -1) < state.time - 0.25, let victim = current.victim {
                let away = flat(position - abilityPosition(victim))
                let dir = length(away) > 1e-3 ? normalize(away) : Vec3(1, 0, 0)
                setWorldPosition(mob, position + dir * 4 * dt)
            }
        } else if !unit.fleeRolled, behavior.fleeChance > 0, health.fraction < behavior.fleeHealth {
            unit.fleeRolled = true
            if state.roll() < behavior.fleeChance {
                unit.mode = .fleeing
                unit.fleeRemaining = behavior.fleeTime
                _ = cancelCast(of: mob, reason: "fled")
                state.record(MobEvent(kind: .fled, entity: mob, other: current.victim))
                callForHelp(mob, behavior, &unit, radius: behavior.fleeHelpRadius, group: false)
            }
        }
    }

    private func flat(_ v: Vec3) -> Vec3 { Vec3(v.x, 0, v.z) }

    /// The nearest unit `mob` would pull now, if any. `players` (units and whether each is a
    /// player) replaces the unit grid's candidates: the living units within the largest radius
    /// its aggro can have (players only, unless `aggroOnNPCs`).
    public func aggroCandidate(for mob: Entity, _ behavior: MobBehavior, players: [(Entity, Bool)]? = nil) -> Entity? {
        let here = abilityPosition(mob)
        let list = players ?? {
            let reach = Swift.max(behavior.aggroRadius, behavior.aggroMin, behavior.aggroMax)
            return unitsNear(here, radius: reach, playersOnly: !behavior.aggroOnNPCs).compactMap { unit -> (Entity, Bool)? in
                guard unit != mob, let health = get(Health.self, for: unit), !health.dead else { return nil }
                return (unit, behavior.aggroOnNPCs ? isPlayerUnit(unit) : true)
            }
        }()
        var best: (Entity, Float)?
        // Roadmap 7B: with `usePerception`, only what its Perception is aware of (no all-around sight test).
        let perceived: (state: PerceptionState?, threshold: Float)? = behavior.usePerception
            ? get(Perception.self, for: mob).map { (get(PerceptionState.self, for: mob), $0.awareThreshold) } : nil
        for (unit, isPlayer) in list where unit != mob {
            guard isPlayer || behavior.aggroOnNPCs, reaction(mob, unit) == .hostile, !isEvading(unit), isVisible(mob, toPlayer: unit) else { continue }
            let d = length(abilityPosition(unit) - here)
            guard d <= aggroRadius(of: mob, against: unit), d < (best?.1 ?? .infinity) else { continue }
            if let perceived {
                guard let state = perceived.state, state.awareness(of: unit) >= perceived.threshold || state.awareness(of: damageable(unit) ?? unit) >= perceived.threshold else { continue }
            } else if behavior.lineOfSight, !hasLineOfSight(mob, unit) { continue }
            best = (unit, d)
        }
        return best?.0
    }

    private func engage(_ mob: Entity, _ behavior: MobBehavior, _ unit: inout MobUnitState, by puller: Entity?) {
        unit.mode = .fighting
        unit.evadeReason = ""
        unit.noProgress = 0
        unit.bestDistance = .infinity
        unit.progressVictim = nil
        if !behavior.patrolPath.isEmpty { unit.home = abilityPosition(mob) }
        mobs.record(MobEvent(kind: .pulled, entity: mob, other: puller))
    }

    /// Brings `mob`'s group (with `group`) and the friendly idle mobs within `radius` into its
    /// fight: they get its enemies on their threat tables. Returns how many came.
    @discardableResult
    public func callForHelp(_ mob: Entity, radius: Float, group: Bool = true) -> Int {
        guard let behavior = get(MobBehavior.self, for: mob) else { return 0 }
        var unit = mobs.units[mob] ?? MobUnitState(home: abilityPosition(mob))
        defer { mobs.units[mob] = unit }
        return callForHelp(mob, behavior, &unit, radius: radius, group: group)
    }

    @discardableResult
    private func callForHelp(_ mob: Entity, _ behavior: MobBehavior, _ unit: inout MobUnitState, radius: Float, group: Bool) -> Int {
        unit.called = true
        let enemies = targeting.tables[mob]?.sorted.map(\.unit) ?? []
        guard !enemies.isEmpty else { return 0 }
        let here = abilityPosition(mob)
        var allies: [(Entity, MobBehavior)] = []
        if group && !behavior.group.isEmpty {
            // Its pack can be anywhere: every mob.
            query(MobBehavior.self) { other, b in allies.append((other, b)) }
        } else if radius > 0 {
            for other in unitsNear(here, radius: radius) {
                if let b = get(MobBehavior.self, for: other) { allies.append((other, b)) }
            }
        }
        var came = 0
        for (ally, allyBehavior) in allies.sorted(by: { $0.0.index < $1.0.index }) where ally != mob {
            guard isLivingUnit(ally), mobs.units[ally]?.mode ?? .idle == .idle else { continue }
            let grouped = group && !behavior.group.isEmpty && allyBehavior.group == behavior.group
            let near = radius > 0 && reaction(mob, ally) == .friendly && length(abilityPosition(ally) - here) <= radius
            guard grouped || near else { continue }
            for enemy in enemies { addThreat(0, from: enemy, on: ally) }
            guard targeting.tables[ally] != nil else { continue }
            var allyState = mobs.units[ally] ?? MobUnitState(home: abilityPosition(ally))
            allyState.mode = .fighting
            allyState.called = true
            allyState.noProgress = 0
            allyState.bestDistance = .infinity
            if !allyBehavior.patrolPath.isEmpty { allyState.home = abilityPosition(ally) }
            mobs.units[ally] = allyState
            mobs.record(MobEvent(kind: .assisted, entity: ally, other: mob))
            came += 1
        }
        if came > 0 || !group { mobs.record(MobEvent(kind: .calledForHelp, entity: mob, value: Float(came))) }
        return came
    }

    /// Makes `mob` evade now (run home immune, then reset). `reason` is logged.
    public func startEvade(_ mob: Entity, reason: String = "") {
        guard has(MobBehavior.self, for: mob), isLivingUnit(mob) else { return }
        var unit = mobs.units[mob] ?? MobUnitState(home: abilityPosition(mob))
        startEvade(mob, &unit, reason: reason)
        mobs.units[mob] = unit
    }

    private func startEvade(_ mob: Entity, _ unit: inout MobUnitState, reason: String) {
        guard unit.mode != .evading else { return }
        unit.mode = .evading
        unit.evadeReason = reason
        unit.evadeTime = 0
        clearThreat(of: mob)
        dropThreat(of: mob)
        _ = cancelCast(of: mob, reason: "evade")
        if target(of: mob) != nil { setTarget(nil, for: mob) }
        setAbilityTarget(nil, for: mob)
        modify(Health.self, for: mob) { $0.invulnerableRemaining = Swift.max($0.invulnerableRemaining, 0.5) }
        mobs.record(MobEvent(kind: .evade, entity: mob, text: reason))
    }

    /// Puts `mob` back home now and resets it (full health and pools, no auras, threat or
    /// cooldowns), as if it had finished evading.
    public func resetMob(_ mob: Entity) {
        guard has(MobBehavior.self, for: mob), isAlive(mob) else { return }
        var unit = mobs.units[mob] ?? MobUnitState(home: abilityPosition(mob))
        resetMob(mob, &unit)
        mobs.units[mob] = unit
    }

    private func resetMob(_ mob: Entity, _ unit: inout MobUnitState) {
        setWorldPosition(mob, Vec3(unit.home.x, abilityPosition(mob).y, unit.home.z))
        clearThreat(of: mob)
        dropThreat(of: mob)
        clearAuras(on: mob, reason: "reset")
        modify(Health.self, for: mob) { h in
            h.current = h.max
            h.dead = false
            h.invulnerableRemaining = 0
        }
        if var timers = abilities.timers[mob] {
            timers.cooldowns = [:]
            timers.cooldownDurations = [:]
            timers.charges = [:]
            timers.gcd = [:]
            timers.gcdDurations = [:]
            timers.lockouts = [:]
            timers.target = nil
            abilities.timers[mob] = timers
        }
        if has(Attributes.self, for: mob) {
            modify(Attributes.self, for: mob) { a in
                for i in a.pools.indices {
                    if let toward = a.pools[i].regen.compactMap(\.toward).first { a.pools[i].current = Swift.min(toward, a.pools[i].max) }
                    else { a.pools[i].current = a.pools[i].max }
                }
            }
        }
        let spawner = unit.spawner
        unit = MobUnitState(home: unit.home).with(spawner: spawner)
        mobs.record(MobEvent(kind: .reset, entity: mob))
        mobs.onReset?(self, mob)
    }
}

extension MobUnitState {
    func with(spawner: Entity?) -> MobUnitState {
        var copy = self
        copy.spawner = spawner
        return copy
    }
}
