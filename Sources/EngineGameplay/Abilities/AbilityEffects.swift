#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// What abilities do when they go off: launch their projectile or apply their effects to their
// targets (the unit, or every unit in the ground circle, cone or line). Every effect writes a
// combat log line.

extension World {
    /// The ability goes off: a projectile flies first when it has one, else the effects land now.
    func execute(_ key: String, definition: AbilityDefinition, rank: Int, caster: Entity, target: Entity?, aim: Vec3?, castID: Int, depth: Int) {
        let state = abilities
        if let projectile = definition.projectile, projectile.speed > 0, definition.targeting.type != .caster,
           target != caster || definition.targeting.type == .ground {
            let start = abilityPosition(caster) + Vec3(0, 1, 0)
            var visual: Entity?
            if !projectile.prefab.isEmpty, let spawned = state.spawnPrefab?(projectile.prefab, self) {
                modify(Transform.self, for: spawned) { $0.position = start }
                visual = spawned
            }
            let id = state.nextCastID
            state.nextCastID += 1
            state.projectiles.append(AbilityState.Projectile(id: id, castID: castID, key: key, definition: definition, rank: rank, caster: caster,
                                                             target: target, aim: aim, position: start, visual: visual))
            state.record(CombatLogEntry(kind: .projectileLaunched, source: caster, target: target, ability: key, name: definition.name,
                                        school: definition.school, castID: castID))
            return
        }
        applyEffects(key, definition: definition, rank: rank, caster: caster, target: target, aim: aim, castID: castID, depth: depth)
    }

    /// The units an ability lands on, nearest first.
    public func abilityTargets(_ definition: AbilityDefinition, caster: Entity, target: Entity?, aim: Vec3?) -> [Entity] {
        let targeting = definition.targeting
        let origin = abilityPosition(caster)
        // The units within `reach` of `center` (the unit grid) that pass `test`, nearest first.
        func units(near center: Vec3, reach: Float, where test: (Entity, Vec3) -> Bool) -> [Entity] {
            var found: [(Entity, Float)] = []
            for entity in unitsNear(center, radius: reach) {
                guard let health = get(Health.self, for: entity), !health.dead else { continue }
                let p = abilityPosition(entity)
                guard test(entity, p) else { continue }
                switch targeting.resolvedAffects {
                case .enemies: guard isHostile(caster, entity) else { continue }
                case .allies: guard isFriendly(caster, entity) else { continue }
                case .all: break
                }
                found.append((entity, length(p - origin)))
            }
            found.sort { $0.1 != $1.1 ? $0.1 < $1.1 : $0.0.index < $1.0.index }
            let list = found.map(\.0)
            return targeting.maxTargets > 0 ? Array(list.prefix(targeting.maxTargets)) : list
        }
        func direction() -> Vec3 {
            let toward = aim ?? target.map { abilityPosition($0) }
            if let toward {
                let d = Vec3(toward.x - origin.x, 0, toward.z - origin.z)
                if length(d) > 1e-4 { return normalize(d) }
            }
            return abilityFacing(caster)
        }
        switch targeting.type {
        case .caster:
            return [caster]
        case .unit, .friendlyUnit:
            guard let target else { return [] }
            let unit = damageable(target) ?? target
            guard targeting.radius > 0 else { return [unit] }
            let center = abilityPosition(unit)
            return [unit] + units(near: center, reach: targeting.radius) { e, p in e != unit && length(p - center) <= targeting.radius }
        case .ground:
            guard let aim else { return [] }
            return units(near: aim, reach: targeting.radius) { _, p in length(Vec3(p.x - aim.x, 0, p.z - aim.z)) <= targeting.radius }
        case .cone:
            let dir = direction(), half = targeting.angle / 2 * .pi / 180
            return units(near: origin, reach: definition.range) { e, p in
                guard e != caster else { return false }
                let d = Vec3(p.x - origin.x, 0, p.z - origin.z)
                let distance = length(d)
                guard distance <= definition.range else { return false }
                guard distance > 1e-4 else { return true }
                return acosf(Swift.min(Swift.max(dot(d / distance, dir), -1), 1)) <= half
            }
        case .line:
            let dir = direction()
            return units(near: origin, reach: definition.range + targeting.width / 2) { e, p in
                guard e != caster else { return false }
                let d = Vec3(p.x - origin.x, 0, p.z - origin.z)
                let along = dot(d, dir)
                guard along >= 0, along <= definition.range else { return false }
                return length(d - dir * along) <= targeting.width / 2
            }
        }
    }

    /// Applies `definition`'s effects to its targets.
    func applyEffects(_ key: String, definition: AbilityDefinition, rank: Int, caster: Entity, target: Entity?, aim: Vec3?, castID: Int, depth: Int) {
        let targets = abilityTargets(definition, caster: caster, target: target, aim: aim)
        for effect in definition.effects {
            if effect.chance < 100, abilities.roll() >= effect.chance { continue }
            let recipients = effect.on == .caster ? [caster] : targets
            if recipients.isEmpty, effect.type == .teleport || effect.type == .summon {
                applyEffect(effect, key: key, definition: definition, rank: rank, caster: caster, to: caster, primary: target, aim: aim, castID: castID, depth: depth)
                continue
            }
            for recipient in recipients {
                applyEffect(effect, key: key, definition: definition, rank: rank, caster: caster, to: recipient, primary: target, aim: aim,
                            castID: castID, depth: depth)
            }
        }
    }

    /// An effect's amount: its formula over the caster's stats and pools' current amounts (with
    /// `amount`, `rank`, `stacks`), else `amount`.
    func effectAmount(_ effect: AbilityEffect, caster: Entity?, rank: Int, stacks: Int = 1) -> Float {
        guard !effect.formula.isEmpty, let formula = abilities.formula(effect.formula) else { return effect.amount }
        let attributes = caster.flatMap { get(Attributes.self, for: $0) }
        return formula.evaluate(base: effect.amount) { name in
            switch name {
            case "amount": return effect.amount
            case "rank": return Float(rank)
            case "stacks": return Float(stacks)
            default: return attributes?.values[name] ?? attributes?.pool(name)?.current ?? 0
            }
        }
    }

    func applyEffect(_ effect: AbilityEffect, key: String, definition: AbilityDefinition, rank: Int, caster: Entity, to recipient: Entity,
                     primary: Entity?, aim: Vec3?, castID: Int, depth: Int) {
        let state = abilities
        let name = definition.name
        func log(_ kind: CombatLogKind, amount: Float = 0, overflow: Float = 0, school: String = "", duration: Float = 0, reason: String = "",
                 killed: Bool = false, target: Entity? = nil) {
            state.record(CombatLogEntry(kind: kind, source: caster, target: target ?? recipient, ability: key, name: name, amount: amount,
                                        overflow: overflow, school: school, duration: duration, castID: castID, reason: reason, killed: killed))
        }
        // Anything an ability does to an enemy is a hostile action: it enters combat with it
        // (and onto its threat table, with no threat yet).
        if recipient != caster, state.isAuthority, let unit = damageable(recipient), isHostile(caster, unit) {
            noteHostileAction(by: caster, against: unit)
        }
        switch effect.type {
        case .damage:
            let school = effect.school.isEmpty ? definition.school : effect.school
            dealDamage(effectAmount(effect, caster: caster, rank: rank), school: school, from: caster, to: recipient, kind: .damage, ability: key,
                       name: name, aura: nil, castID: castID)
        case .heal:
            heal(effectAmount(effect, caster: caster, rank: rank), from: caster, to: recipient, kind: .heal, ability: key, name: name, aura: nil, castID: castID)
        case .applyAura:
            guard let (auraKey, aura) = state.aura(effect.aura, in: definition, abilityKey: key) else {
                log(.miss, reason: "no aura '\(effect.aura)'")
                return
            }
            applyAura(aura, key: auraKey, from: caster, to: recipient, stacks: effect.stacks, ability: key, rank: rank, school: definition.school, castID: castID)
        case .resource:
            changeResource(effectAmount(effect, caster: caster, rank: rank), pool: effect.pool, from: caster, to: recipient, kind: .resource,
                           ability: key, name: name, aura: nil, castID: castID)
        case .knockback:
            guard recipient != caster else { return }
            let unit = damageable(recipient) ?? recipient
            var away = abilityPosition(unit) - abilityPosition(caster)
            away.y = 0
            away = length(away) > 1e-4 ? normalize(away) : abilityFacing(caster)
            moveUnit(unit, by: away * effect.distance)
            log(.knockback, amount: effect.distance, target: unit)
        case .teleport:
            let from = abilityPosition(caster)
            var destination: Vec3
            switch effect.to {
            case .aim:
                if let aim, definition.targeting.type == .ground { destination = aim } else { destination = from + abilityFacing(caster) * effect.distance }
            case .forward:
                destination = from + abilityFacing(caster) * effect.distance
            case .behindTarget, .target:
                guard let primary, isAlive(primary) else { return log(.miss, reason: "no target") }
                let at = abilityPosition(primary), facing = abilityFacing(primary)
                destination = effect.to == .behindTarget ? at - facing * Swift.max(effect.distance, 1) : at + normalize(from - at + Vec3(0.001, 0, 0)) * Swift.max(effect.distance, 1)
                destination.y = at.y
            }
            moveUnit(caster, by: destination - from)
            abilities.timers[caster]?.lastPosition = abilityPosition(caster)
            log(.teleport, amount: length(destination - from), target: caster)
        case .interrupt:
            if !interruptCast(of: recipient, by: caster, lockout: effect.lockout, ability: key) {
                log(.miss, reason: "nothing to interrupt")
            }
        case .dispel:
            let friendly = isFriendly(caster, recipient)
            let unit = damageable(recipient) ?? recipient
            var removed = 0
            for aura in state.auras[unit] ?? [] where removed < effect.count {
                // Friends lose debuffs, enemies lose buffs; only dispellable auras of the type.
                guard aura.harmful == friendly, !aura.definition.dispelType.isEmpty,
                      effect.dispelType.isEmpty || effect.dispelType == aura.definition.dispelType else { continue }
                removeAura(id: aura.id, from: unit, kind: .auraDispelled, reason: "dispelled", by: caster)
                removed += 1
            }
            log(removed > 0 ? .dispel : .miss, amount: Float(removed), reason: removed > 0 ? "" : "nothing to dispel")
        case .taunt:
            let unit = damageable(recipient) ?? recipient
            state.taunts[unit] = (caster, effect.duration)
            log(.taunt, duration: effect.duration, target: unit)
            taunt(unit, by: caster, duration: effect.duration)
        case .threat:
            let unit = damageable(recipient) ?? recipient
            let amount = effect.formula.isEmpty ? effect.amount : effectAmount(effect, caster: caster, rank: rank)
            if !changeThreat(of: caster, on: unit, percent: effect.percent, add: amount * threatMultiplier(of: caster), reason: name) {
                log(.miss, reason: "no threat table")
            }
        case .summon:
            let unit = summon(effect, by: caster, aim: aim)
            log(.summon, duration: effect.duration, reason: effect.prefab, target: unit)
        case .triggerAbility:
            guard depth < 8, let base = state.ability(effect.ability) else {
                log(.miss, reason: depth >= 8 ? "triggered abilities nest more than 8 deep" : "no ability '\(effect.ability)'")
                return
            }
            let triggeredRank = effect.rank > 0 ? effect.rank : rank
            let triggered = base.atRank(triggeredRank)
            state.record(CombatLogEntry(kind: .triggered, source: caster, target: recipient, ability: effect.ability, name: triggered.name,
                                        school: triggered.school, castID: castID, reason: key))
            let target: Entity? = triggered.targeting.type == .caster ? caster : recipient
            execute(effect.ability, definition: triggered, rank: triggeredRank, caster: caster, target: target, aim: aim, castID: castID, depth: depth + 1)
        }
    }

    /// Damage of `school` through `Health` resistances, logged (and the killing blow).
    func dealDamage(_ amount: Float, school: String, from caster: Entity?, to recipient: Entity, kind: CombatLogKind, ability: String, name: String,
                    aura: AuraInstance?, castID: Int) {
        let state = abilities
        let unit = damageable(recipient) ?? recipient
        let before = get(Health.self, for: unit)?.current ?? 0
        let hit = applyDamage(amount, to: unit, type: school, from: caster.flatMap { isAlive($0) ? $0 : nil })
        guard let hit else {
            state.record(CombatLogEntry(kind: .miss, source: caster, target: unit, ability: ability, name: name, aura: aura?.key ?? "",
                                        auraName: aura?.name ?? "", auraID: aura?.id ?? 0, school: school, castID: castID, reason: missReason(unit)))
            return
        }
        state.record(CombatLogEntry(kind: kind, source: caster, target: unit, ability: ability, name: name, aura: aura?.key ?? "",
                                    auraName: aura?.name ?? "", auraID: aura?.id ?? 0, amount: hit.damage, overflow: Swift.max(hit.damage - before, 0), school: school,
                                    stacks: aura?.stacks ?? 0, castID: castID, killed: hit.killed))
        if let caster, state.isAuthority {
            noteDamage(hit, by: caster, abilityThreat: ability.isEmpty ? 1 : Swift.max(state.ability(ability)?.threat ?? 1, 0))
        }
        if hit.killed {
            state.record(CombatLogEntry(kind: .death, source: caster, target: unit, ability: ability, name: name, school: school, castID: castID))
            clearAuras(on: unit, reason: "death")
            abilities.timers[unit]?.cast = nil
        }
    }

    private func missReason(_ unit: Entity) -> String {
        guard let health = get(Health.self, for: unit) else { return "no health" }
        if health.dead { return "dead" }
        if health.invulnerableRemaining > 0 { return "immune" }
        return "friendly"
    }

    func heal(_ amount: Float, from caster: Entity?, to recipient: Entity, kind: CombatLogKind, ability: String, name: String, aura: AuraInstance?, castID: Int) {
        let unit = damageable(recipient) ?? recipient
        guard let health = get(Health.self, for: unit), !health.dead else {
            abilities.record(CombatLogEntry(kind: .miss, source: caster, target: unit, ability: ability, name: name, aura: aura?.key ?? "",
                                            auraName: aura?.name ?? "", auraID: aura?.id ?? 0, castID: castID, reason: "dead"))
            return
        }
        let after = heal(Swift.max(amount, 0), unit) ?? health.current
        let healed = after - health.current
        if let caster, abilities.isAuthority {
            noteHealing(healed, by: caster, on: unit, abilityThreat: ability.isEmpty ? 1 : Swift.max(abilities.ability(ability)?.threat ?? 1, 0))
        }
        abilities.record(CombatLogEntry(kind: kind, source: caster, target: unit, ability: ability, name: name, aura: aura?.key ?? "",
                                        auraName: aura?.name ?? "", auraID: aura?.id ?? 0, amount: healed, overflow: Swift.max(amount - healed, 0), stacks: aura?.stacks ?? 0,
                                        castID: castID))
    }

    func changeResource(_ amount: Float, pool: String, from caster: Entity?, to recipient: Entity, kind: CombatLogKind, ability: String, name: String,
                        aura: AuraInstance?, castID: Int) {
        let unit = get(Attributes.self, for: recipient) != nil ? recipient : (damageable(recipient) ?? recipient)
        var changed: Float = 0
        if amount >= 0 {
            changed = gain(amount, of: pool, to: unit)
        } else {
            modifyAttributes(unit) { a in
                guard let i = a.pools.firstIndex(where: { $0.name == pool }) else { return }
                let taken = Swift.min(-amount, a.pools[i].current)
                a.pools[i].current -= taken
                changed = -taken
            }
        }
        abilities.record(CombatLogEntry(kind: kind, source: caster, target: unit, ability: ability, name: name, aura: aura?.key ?? "",
                                        auraName: aura?.name ?? "", auraID: aura?.id ?? 0, amount: changed, castID: castID, reason: pool))
    }

    /// Moves a unit's root by `offset` in world space (its parent's space when it has one without rotation or scale).
    func moveUnit(_ unit: Entity, by offset: Vec3) {
        modify(Transform.self, for: unit) { $0.position += offset }
    }

    /// The unit a taunt (or a fixate) forces `unit` to attack, while it lasts.
    public func tauntedBy(_ unit: Entity) -> Entity? {
        if let fixate = targeting.tables[unit]?.fixate, isAlive(fixate.unit) { return fixate.unit }
        guard let taunt = abilities.taunts[unit], isAlive(taunt.by) else { return nil }
        return taunt.by
    }
}
