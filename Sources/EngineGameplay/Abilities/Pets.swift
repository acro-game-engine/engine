#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Pets and summons: units a summon effect spawns, owned by the caster. A pet follows its owner
// and attacks the owner's target (`World.abilityTarget(of:)`: the unit the owner last cast a
// hostile ability at, or `setAbilityTarget`). Without a behavior tree it walks straight there
// (no pathfinding); with a `BehaviorTreeRunner` the tree drives it (Engine sets the runner's
// target). It disappears when its time runs out, its owner dies, or its owner is gone.

extension World {
    /// Spawns a summon effect's unit near `caster`: the prefab (`AbilityState.spawnPrefab`), else a
    /// plain unit with `Health`, on the caster's team, with a `Pet` when the effect has pet settings
    /// (or a duration).
    func summon(_ effect: AbilityEffect, by caster: Entity, aim: Vec3?) -> Entity {
        let state = abilities
        let origin = abilityPosition(caster)
        let side = cross(abilityFacing(caster), Vec3(0, 1, 0))
        let place = aim.flatMap { length($0 - origin) < 40 ? $0 : nil } ?? origin + side * 1.5
        var unit = effect.prefab.isEmpty ? nil : state.spawnPrefab?(effect.prefab, self)
        if unit == nil {
            unit = spawn(Transform(position: place), Name("\(abilityDisplayName(caster))'s Summon"), Health(max: 50))
        }
        let pet = unit!
        if has(Transform.self, for: pet) {
            modify(Transform.self, for: pet) { $0.position = place }
        } else {
            add(Transform(position: place), to: pet)
        }
        let team = get(Health.self, for: damageable(caster) ?? caster)?.team ?? ""
        if var health = get(Health.self, for: pet) {
            if health.team.isEmpty { health.team = team }
            add(health, to: pet)
        } else {
            add(Health(max: 50, team: team), to: pet)
        }
        if effect.pet != nil || effect.duration > 0 {
            ensureID(of: caster)
            add(Pet(owner: EntityRef(id(of: caster)), settings: effect.pet ?? PetSettings(mode: .passive), remaining: effect.duration), to: pet)
        }
        return pet
    }

    /// `owner`'s pets.
    public func pets(of owner: Entity) -> [Entity] {
        guard let id = id(of: owner) else { return [] }
        var found: [Entity] = []
        query(Pet.self) { entity, pet in if pet.owner.id == id { found.append(entity) } }
        return found
    }

    /// What `pet` attacks now: its owner's target in assist mode (if hostile and alive), a
    /// taunter, or nil (it follows).
    public func petTarget(_ pet: Entity) -> Entity? {
        guard let settings = get(Pet.self, for: pet)?.settings, settings.mode != .passive else { return nil }
        if let taunter = tauntedBy(pet), isLivingUnit(taunter) { return taunter }
        if settings.mode == .stay {
            let at = abilityPosition(pet)
            var best: (Entity, Float)?
            for e in unitsNear(at, radius: settings.attackRange) {
                guard let health = get(Health.self, for: e), !health.dead, isHostile(pet, e) else { continue }
                let d = length(abilityPosition(e) - at)
                if d <= settings.attackRange, d < (best?.1 ?? .infinity) { best = (e, d) }
            }
            return best?.0
        }
        guard let owner = petOwner(pet), let target = abilityTarget(of: owner), isLivingUnit(target), isHostile(pet, target) else { return nil }
        return target
    }

    func tickPets(_ dt: Float) {
        let state = abilities
        var pets: [(Entity, Pet)] = []
        query(Pet.self) { entity, pet in pets.append((entity, pet)) }
        for (entity, var pet) in pets {
            let owner = petOwner(entity)
            let alive = isLivingUnit(entity)
            if pet.remaining > 0 {
                pet.remaining -= dt
                if pet.remaining <= 0 { pet.remaining = -1 }
                add(pet, to: entity)
            }
            let ownerDead = owner.map { !isLivingUnit($0) } ?? (pet.owner.id != nil)
            if pet.remaining < 0 || ownerDead || !alive {
                state.record(CombatLogEntry(kind: .unsummon, source: owner, target: entity,
                                            reason: pet.remaining < 0 ? "expired" : (ownerDead ? "owner gone" : "died")))
                state.petTimers[entity] = nil
                if alive || pet.remaining < 0 || ownerDead { despawn(entity) }
                continue
            }
            let target = petTarget(entity)
            if state.petDrivenExternally?(entity, self) == true { continue }
            let control = crowdControl(on: entity)
            if control.contains(.stun) || control.contains(.fear) { continue }
            let at = abilityPosition(entity)
            let settings = pet.settings
            var goal: Vec3?
            var stopAt: Float = 0
            if let target {
                goal = abilityPosition(target)
                stopAt = settings.attackRange * 0.9
                if length(goal! - at) <= settings.attackRange { attack(target, with: entity, settings: settings, dt: dt) }
            } else if let owner, settings.mode != .stay {
                goal = abilityPosition(owner)
                stopAt = settings.followDistance
            }
            guard var goal, !control.contains(.root) else { continue }
            goal.y = at.y
            let offset = goal - at
            let distance = length(offset)
            guard distance > stopAt + 0.05 else { continue }
            let speed = settings.speed * movementMultiplier(of: entity)
            let step = Swift.min(speed * dt, distance - stopAt)
            guard step > 0 else { continue }
            let direction = offset / distance
            modify(Transform.self, for: entity) { t in
                t.position += direction * step
                let yaw = atan2f(direction.x, direction.z) - atan2f(state.forward.x, state.forward.z)
                t.rotation = Quat(angle: yaw, axis: Vec3(0, 1, 0))
            }
        }
    }

    private func attack(_ target: Entity, with pet: Entity, settings: PetSettings, dt: Float) {
        let state = abilities
        if !settings.attackAbility.isEmpty {
            if castState(of: pet) == nil, castFailure(settings.attackAbility, by: pet, target: target) == nil {
                cast(settings.attackAbility, by: pet, target: target)
            }
            return
        }
        let timer = (state.petTimers[pet] ?? 0) - dt
        guard timer <= 0 else {
            state.petTimers[pet] = timer
            return
        }
        state.petTimers[pet] = Swift.max(settings.attackInterval, 0.1)
        dealDamage(settings.attackDamage, school: settings.attackSchool, from: pet, to: target, kind: .damage, ability: "", name: "Attack",
                   aura: nil, castID: 0)
    }
}
