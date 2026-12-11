#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Auras: buffs and debuffs on units. Applying one adds its stat modifiers to the unit's
// `Attributes` with the aura as their source (so they show in stat breakdowns and replicate with
// the owner's sheet), ticks its periodic effects, stacks and refreshes by its rules, and for
// crowd control applies diminishing returns per category: full duration, half, a quarter, then
// immune, until the category's window resets (`AbilityState.diminishingWindow`, 18 s after the
// last one ends).

extension World {
    /// The auras on `unit` (or its nearest ancestor with `Health`), oldest first.
    public func auras(on unit: Entity) -> [AuraInstance] {
        abilities.auras[unit] ?? damageable(unit).flatMap { abilities.auras[$0] } ?? []
    }

    /// The crowd control on `unit` now.
    public func crowdControl(on unit: Entity) -> Set<CrowdControl> {
        Set(auras(on: unit).compactMap(\.crowdControl))
    }

    /// How fast `unit` may move, as a multiple of normal: 0 when stunned, rooted or feared,
    /// otherwise its speed stat's aura modifiers (a -50% slow gives 0.5). Movement code multiplies by it.
    public func movementMultiplier(of unit: Entity) -> Float {
        let control = crowdControl(on: unit)
        if control.contains(.stun) || control.contains(.root) || control.contains(.fear) { return 0 }
        let stat = abilities.speedStat
        var percent: Float = 0, multiply: Float = 1
        for aura in auras(on: unit) {
            for modifier in aura.definition.modifiers where modifier.stat == stat {
                let value = modifier.value * (modifier.perStack && modifier.kind != .multiply ? Float(aura.stacks) : 1)
                switch modifier.kind {
                case .percent: percent += value
                case .multiply: multiply *= modifier.perStack ? powf(modifier.value, Float(aura.stacks)) : modifier.value
                case .add, .override: break
                }
            }
        }
        return Swift.max((1 + percent / 100) * multiply, 0)
    }

    /// The diminishing returns of `category` on `unit`: the next duration multiplier and the window's time left.
    public func diminishingReturns(_ category: CrowdControl, on unit: Entity) -> DiminishingReturns {
        abilities.diminishing[damageable(unit) ?? unit]?[category] ?? DiminishingReturns(applications: 0, resetIn: 0)
    }

    /// Applies `aura` (known as `key`) from `caster` to `target`: stacks or refreshes a copy
    /// already there (per its `stacking` and `refresh`), else adds it with its modifiers. Crowd
    /// control on players is shortened by diminishing returns, and immune at the 4th within the
    /// window. Returns the aura on the unit, nil when it was immune or there is no unit.
    @discardableResult
    public func applyAura(_ aura: AuraDefinition, key: String, from caster: Entity?, to target: Entity, stacks: Int = 1, ability: String = "",
                          rank: Int = 1, school: String = "", castID: Int = 0) -> AuraInstance? {
        let state = abilities
        let unit = damageable(target) ?? target
        guard isAlive(unit), get(Health.self, for: unit)?.dead != true else { return nil }
        var list = state.auras[unit] ?? []
        let tickAmounts = aura.tick.map { effectAmount($0, caster: caster, rank: rank) }
        let school = aura.school.isEmpty ? school : aura.school
        func log(_ kind: CombatLogKind, _ instance: AuraInstance?, reason: String = "") {
            state.record(CombatLogEntry(kind: kind, source: caster, target: unit, ability: ability, name: state.ability(ability)?.name ?? "",
                                        aura: key, auraName: aura.displayName, auraID: instance?.id ?? 0, school: school, stacks: instance?.stacks ?? 0,
                                        duration: instance?.duration ?? 0, castID: castID, reason: reason))
        }
        // Diminishing returns.
        var multiplier: Float = 1
        if let category = aura.crowdControl, appliesDiminishing(to: unit) {
            multiplier = diminishingReturns(category, on: unit).nextMultiplier
            if multiplier <= 0 {
                log(.auraImmune, nil, reason: category.rawValue)
                return nil
            }
        }
        let duration = aura.duration * multiplier
        if let index = list.firstIndex(where: { $0.key == key && (aura.stacking == .shared || $0.caster == caster) }) {
            var instance = list[index]
            let oldSource = instance.modifierSource
            instance.stacks = Swift.min(instance.stacks + Swift.max(stacks, 1), Swift.max(aura.maxStacks, 1))
            switch aura.refresh {
            case .duration: instance.remaining = duration
            case .pandemic: instance.remaining = Swift.min(instance.remaining + duration, duration * 1.3)
            case .add: instance.remaining += duration
            case .none: break
            }
            if aura.refresh != .none { instance.duration = Swift.max(instance.remaining, duration) }
            instance.caster = caster
            instance.tickAmounts = tickAmounts
            instance.definition = aura
            list[index] = instance
            state.auras[unit] = list
            removeModifiers(source: oldSource, from: unit)
            addAuraModifiers(instance, to: unit)
            countDiminishing(aura, on: unit, duration: duration)
            log(.auraRefreshed, instance)
            return instance
        }
        let instance = AuraInstance(id: state.nextAuraID, key: key, name: aura.displayName, caster: caster, ability: ability, rank: rank,
                                    duration: duration, remaining: duration, stacks: Swift.min(Swift.max(stacks, 1), Swift.max(aura.maxStacks, 1)),
                                    sinceTick: 0, tickAmounts: tickAmounts, definition: aura, school: school)
        state.nextAuraID += 1
        list.append(instance)
        state.auras[unit] = list
        addAuraModifiers(instance, to: unit)
        countDiminishing(aura, on: unit, duration: duration)
        log(.auraApplied, instance)
        // Crowd control stops casts.
        if let control = aura.crowdControl, let cast = state.timers[unit]?.cast {
            if control == .stun || control == .fear || (control == .silence && cast.school != "physical") {
                interruptCast(of: unit, lockout: 0, reason: control.rawValue)
            }
        }
        return instance
    }

    /// Applies the aura `name` (a `.aura` path, or "<ability>#<id>") from `caster` to `target`.
    @discardableResult
    public func applyAura(_ name: String, from caster: Entity?, to target: Entity, stacks: Int = 1) -> AuraInstance? {
        let state = abilities
        if let hash = name.firstIndex(of: "#") {
            let abilityKey = String(name[..<hash]), id = String(name[name.index(after: hash)...])
            guard let found = state.aura(id, in: state.ability(abilityKey), abilityKey: abilityKey) else { return nil }
            return applyAura(found.definition, key: found.key, from: caster, to: target, stacks: stacks, ability: abilityKey,
                             school: state.ability(abilityKey)?.school ?? "")
        }
        guard let found = state.aura(name, in: nil, abilityKey: "") else { return nil }
        return applyAura(found.definition, key: found.key, from: caster, to: target, stacks: stacks)
    }

    func appliesDiminishing(to unit: Entity) -> Bool {
        abilities.diminishingReturnsOnAll || get(Caster.self, for: unit)?.player == true
    }

    private func countDiminishing(_ aura: AuraDefinition, on unit: Entity, duration: Float) {
        guard let category = aura.crowdControl, appliesDiminishing(to: unit) else { return }
        var dr = abilities.diminishing[unit]?[category] ?? DiminishingReturns(applications: 0, resetIn: 0)
        dr.applications += 1
        dr.resetIn = duration + abilities.diminishingWindow
        abilities.diminishing[unit, default: [:]][category] = dr
    }

    func addAuraModifiers(_ instance: AuraInstance, to unit: Entity) {
        guard !instance.definition.modifiers.isEmpty, has(Attributes.self, for: unit) else { return }
        let modifiers = instance.definition.modifiers.map { m -> StatModifier in
            var value = m.value
            if m.perStack, instance.stacks > 1 {
                value = m.kind == .multiply ? powf(m.value, Float(instance.stacks)) : (m.kind == .override ? m.value : m.value * Float(instance.stacks))
            }
            return StatModifier(stat: m.stat, kind: m.kind, value: value, source: instance.modifierSource, priority: m.priority, label: instance.name)
        }
        addModifiers(modifiers, to: unit)
    }

    /// Removes the aura `id` from `unit` and its modifiers, logged as `kind`.
    @discardableResult
    public func removeAura(id: Int, from unit: Entity, kind: CombatLogKind = .auraRemoved, reason: String = "", by remover: Entity? = nil) -> Bool {
        let state = abilities
        let unit = state.auras[unit] != nil ? unit : (damageable(unit) ?? unit)
        guard var list = state.auras[unit], let index = list.firstIndex(where: { $0.id == id }) else { return false }
        let instance = list.remove(at: index)
        state.auras[unit] = list.isEmpty ? nil : list
        if has(Attributes.self, for: unit) { removeModifiers(source: instance.modifierSource, from: unit) }
        if let category = instance.crowdControl, var dr = state.diminishing[unit]?[category] {
            dr.resetIn = Swift.min(dr.resetIn, state.diminishingWindow)
            state.diminishing[unit]?[category] = dr
        }
        state.record(CombatLogEntry(kind: kind, source: remover ?? instance.caster, target: unit, ability: instance.ability,
                                    aura: instance.key, auraName: instance.name, auraID: instance.id, school: instance.school, stacks: instance.stacks,
                                    reason: reason))
        return true
    }

    /// Removes every aura named `key` (from `caster` only, when given). Returns how many.
    @discardableResult
    public func removeAuras(_ key: String, from unit: Entity, caster: Entity? = nil) -> Int {
        let matching = auras(on: unit).filter { ($0.key == key || $0.definition.id == key) && (caster == nil || $0.caster == caster) }
        for aura in matching { removeAura(id: aura.id, from: unit, reason: "removed") }
        return matching.count
    }

    func clearAuras(on unit: Entity, reason: String) {
        for aura in abilities.auras[unit] ?? [] { removeAura(id: aura.id, from: unit, reason: reason) }
    }

    func tickAuras(_ dt: Float) {
        let state = abilities
        for (unit, list) in state.auras {
            guard isAlive(unit) else { continue }
            for original in list {
                guard var aura = state.auras[unit]?.first(where: { $0.id == original.id }) else { continue }
                if state.isAuthority, aura.definition.period > 0 {
                    aura.sinceTick += dt
                    while aura.sinceTick >= aura.definition.period - 1e-4 {
                        aura.sinceTick -= aura.definition.period
                        tick(aura, on: unit)
                        if state.auras[unit]?.contains(where: { $0.id == aura.id }) != true { break }
                    }
                }
                guard state.auras[unit]?.contains(where: { $0.id == aura.id }) == true else { continue }
                if aura.duration > 0 { aura.remaining -= dt }
                if let i = state.auras[unit]?.firstIndex(where: { $0.id == aura.id }) { state.auras[unit]?[i] = aura }
                if aura.duration > 0, aura.remaining <= 1e-4 {
                    if state.isAuthority {
                        removeAura(id: aura.id, from: unit, kind: .auraExpired, reason: "expired")
                    } else if aura.remaining < -2 {
                        // A mirror drops an aura the server never ended.
                        state.auras[unit]?.removeAll { $0.id == aura.id }
                    }
                }
            }
        }
    }

    private func tick(_ aura: AuraInstance, on unit: Entity) {
        for (i, effect) in aura.definition.tick.enumerated() {
            let amount = (i < aura.tickAmounts.count ? aura.tickAmounts[i] : effect.amount) * Float(aura.stacks)
            let recipient = effect.on == .caster ? (aura.caster ?? unit) : unit
            let name = abilities.ability(aura.ability)?.name ?? ""
            switch effect.type {
            case .damage:
                let school = effect.school.isEmpty ? aura.school : effect.school
                dealDamage(amount, school: school.isEmpty ? "physical" : school, from: aura.caster, to: recipient, kind: .periodicDamage,
                           ability: aura.ability, name: name, aura: aura, castID: 0)
            case .heal:
                heal(amount, from: aura.caster, to: recipient, kind: .periodicHeal, ability: aura.ability, name: name, aura: aura, castID: 0)
            case .resource:
                changeResource(amount, pool: effect.pool, from: aura.caster, to: recipient, kind: .resource, ability: aura.ability, name: name,
                               aura: aura, castID: 0)
            default:
                break
            }
        }
    }

    // MARK: Mirrors (clients)

    /// Shows an aura a server reported on a client mirror (no effects, no modifiers: those
    /// replicate with `Attributes`). Replaces one with the same id.
    public func mirrorAura(_ aura: AuraInstance, on unit: Entity) {
        var list = abilities.auras[unit] ?? []
        list.removeAll { $0.id == aura.id }
        list.append(aura)
        abilities.auras[unit] = list
    }

    /// Removes a mirrored aura by id.
    public func unmirrorAura(id: Int, from unit: Entity) {
        abilities.auras[unit]?.removeAll { $0.id == id }
        if abilities.auras[unit]?.isEmpty == true { abilities.auras[unit] = nil }
    }
}
