#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The ability runtime (ACRO_NEEDS 8): casting with cast bars, channels, pushback, interrupts
// with school lockouts and movement cancelling casts; cooldowns, charges and global cooldowns;
// projectiles; the combat log. `World.abilities` holds it; `World.updateAbilities(dt:)` (the
// "abilities" system `addGameplay` adds) advances it. Effects are in AbilityEffects.swift,
// auras and diminishing returns in Auras.swift, pets in Pets.swift.
//
// A server (or a single-player game) is the authority: it runs casts to the end and applies
// effects. A client keeps a mirror (`isAuthority = false`): it predicts its own cast start and
// GCD, counts timers down and shows what the server's events say (EngineNet AbilityNet.swift).

/// The ability state of a world. `World.abilities`.
@MainActor
public final class AbilityState {
    /// Reads an `.ability` file by key (path or "asset:<id>"); set by `World.useAbilities(from:)`.
    public var abilityLoader: ((String) -> AbilityDefinition?)?
    /// Reads a `.aura` file by path.
    public var auraLoader: ((String) -> AuraDefinition?)?
    /// Spawns a prefab (summons, projectile visuals); nil, or nil for a path: a plain unit / nothing.
    public var spawnPrefab: ((String, World) -> Entity?)?
    /// Whether a pet is driven by something else (a behavior tree): set by `addGameplay`.
    public var petDrivenExternally: ((Entity, World) -> Bool)?
    /// Whether this world runs casts to the end and applies effects (servers, single player).
    /// Client mirrors set it false: they show casts and auras the server reports.
    public var isAuthority = true
    /// The way units face in their own space (+Z: Character Builder characters). Behind-target
    /// checks, cones, lines and knockbacks use it.
    public var forward = Vec3(0, 0, 1)
    /// The diminishing-returns window: a category resets this long after its last crowd control ends.
    public var diminishingWindow: Float = 18
    /// Diminishing returns on every unit, not just players (`Caster.player`).
    public var diminishingReturnsOnAll = false
    /// Pushbacks per cast.
    public var maxPushbacks = 2
    /// Extra meters a target may move away before a finished cast fails as out of range.
    public var rangeLeeway: Float = 2
    /// Meters a caster may move in one frame without cancelling its cast.
    public var movementTolerance: Float = 0.02
    /// The stat slows modify (`World.movementMultiplier(of:)`).
    public var speedStat = "moveSpeed"
    /// The most combat log lines kept.
    public var capacity = 1024
    /// On a mirror: called when a predicted (locally started) cast is cancelled locally (the
    /// player moved), so the client can tell the server.
    public var onPredictedCancel: ((ActiveCast, String) -> Void)?

    /// Seconds of ability time so far.
    public private(set) var time: Double = 0
    public private(set) var log: [CombatLogEntry] = []
    public private(set) var nextSequence = 1
    /// The latest log line's sequence (0: none).
    public var lastSequence: Int { nextSequence - 1 }

    var registered: [String: AbilityDefinition] = [:]
    var registeredAuras: [String: AuraDefinition] = [:]
    /// Each caster's cooldowns, GCDs, lockouts and cast (mirrors set them from server events).
    public var timers: [Entity: CasterTimers] = [:]
    /// The auras on each unit (use `World.applyAura` / `removeAura`; mirrors use `mirrorAura`).
    public internal(set) var auras: [Entity: [AuraInstance]] = [:]
    public internal(set) var diminishing: [Entity: [CrowdControl: DiminishingReturns]] = [:]
    var projectiles: [Projectile] = []
    var taunts: [Entity: (by: Entity, remaining: Float)] = [:]
    var petTimers: [Entity: Float] = [:]
    var nextCastID = 1
    var nextAuraID = 1
    var lastHit = 0
    var formulas: [String: StatFormula?] = [:]
    var random: UInt64 = 0x9E37_79B9_7F4A_7C15

    struct Projectile {
        var id: Int
        var castID: Int
        var key: String
        var definition: AbilityDefinition
        var rank: Int
        var caster: Entity
        var target: Entity?
        var aim: Vec3?
        var position: Vec3
        var visual: Entity?
    }

    public init() {}

    /// Makes `definition` castable as `key` without a file (code, tests); it wins over files.
    public func register(_ definition: AbilityDefinition, as key: String) { registered[key] = definition }
    public func register(_ aura: AuraDefinition, as key: String) { registeredAuras[key] = aura }
    public func unregisterAll() {
        registered.removeAll()
        registeredAuras.removeAll()
    }

    /// The ability `key` (registered, else read with `abilityLoader`).
    public func ability(_ key: String) -> AbilityDefinition? { registered[key] ?? abilityLoader?(key) }

    /// The aura `name` as an ability of key `abilityKey` names it: an id in that file, else a `.aura` path. Returns its key.
    public func aura(_ name: String, in definition: AbilityDefinition?, abilityKey: String) -> (key: String, definition: AuraDefinition)? {
        if let found = definition?.aura(name) { return ("\(abilityKey)#\(name)", found) }
        if let found = registeredAuras[name] ?? auraLoader?(name) {
            var aura = found
            if aura.id.isEmpty { aura.id = name }
            return (name, aura)
        }
        return nil
    }

    /// Log lines after the one numbered `sequence`.
    public func entries(after sequence: Int) -> ArraySlice<CombatLogEntry> {
        guard let first = log.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return log[first...]
    }

    /// Forgets the log (sequence numbers keep counting).
    public func clearLog() { log.removeAll() }

    /// Adds a line reported from elsewhere (a client mirror's copy of the server's log), with this log's next sequence number.
    @discardableResult
    public func appendLog(_ entry: CombatLogEntry) -> CombatLogEntry { record(entry) }

    @discardableResult
    func record(_ entry: CombatLogEntry) -> CombatLogEntry {
        var entry = entry
        entry.sequence = nextSequence
        entry.time = time
        nextSequence += 1
        log.append(entry)
        if log.count > capacity { log.removeFirst(log.count - capacity) }
        return entry
    }

    func formula(_ text: String) -> StatFormula? {
        if let cached = formulas[text] { return cached }
        let parsed = try? StatFormula(text)
        if formulas.count > 512 { formulas.removeAll() }
        formulas[text] = .some(parsed)
        return parsed
    }

    /// A number in 0..<100 from a seeded generator (effect chances; the same seed gives the same rolls).
    func roll() -> Float {
        random = random &* 6364136223846793005 &+ 1442695040888963407
        return Float((random >> 33) % 10_000) / 100
    }

    /// Restarts the chance rolls from `seed`.
    public func seed(_ seed: UInt64) { random = seed | 1 }

    func advance(_ dt: Float) { time += Double(dt) }
}

@MainActor
enum AbilityAttachment {
    private struct Entry {
        weak var world: World?
        let state: AbilityState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> AbilityState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = AbilityState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

// MARK: Queries

extension World {
    /// The world's abilities: definitions, casters' timers, auras, projectiles, the combat log.
    public var abilities: AbilityState { AbilityAttachment.state(for: self) }

    /// `entity`'s cast or channel in progress (its cast bar).
    public func castState(of entity: Entity) -> ActiveCast? { abilities.timers[entity]?.cast }

    /// Seconds until `ability` is ready for `entity` (0: ready; with charges, until the next charge when none are left).
    public func cooldownRemaining(_ ability: String, of entity: Entity) -> Float {
        guard let timers = abilities.timers[entity] else { return 0 }
        if let charges = timers.charges[ability], charges > 0 { return 0 }
        return timers.cooldowns[ability] ?? 0
    }

    /// Charges left and the most it has (1/1 for abilities without charges when ready).
    public func charges(of ability: String, for entity: Entity) -> (current: Int, max: Int) {
        let max = abilities.ability(ability)?.charges ?? 1
        if max <= 1 { return (cooldownRemaining(ability, of: entity) > 0 ? 0 : 1, 1) }
        return (abilities.timers[entity]?.charges[ability] ?? max, max)
    }

    /// Seconds left on `entity`'s global cooldown `category`.
    public func globalCooldownRemaining(of entity: Entity, category: String = "global") -> Float {
        abilities.timers[entity]?.gcd[category] ?? 0
    }

    /// Seconds left on `entity`'s lockout of `school`.
    public func lockoutRemaining(of entity: Entity, school: String) -> Float { abilities.timers[entity]?.lockouts[school] ?? 0 }

    /// The unit `entity` attacks (its pets assist against it): while it is in combat, its
    /// selected target (`Target.current`) when that is a living enemy; else the last unit it cast
    /// a hostile ability at, or what `setAbilityTarget` set.
    public func abilityTarget(of entity: Entity) -> Entity? {
        if let selected = target(of: entity), isLivingUnit(selected), isHostile(entity, selected), isInCombat(entity) { return selected }
        guard let target = abilities.timers[entity]?.target, isAlive(target) else { return nil }
        return target
    }

    /// Sets the unit `entity` last attacked (its pets assist against it when it has no selected target).
    public func setAbilityTarget(_ target: Entity?, for entity: Entity) {
        abilities.timers[entity, default: CasterTimers()].target = target
    }

    /// The world position of `entity`.
    func abilityPosition(_ entity: Entity) -> Vec3 {
        let m = worldMatrix(of: entity)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    /// The way `entity` faces in the world (flattened; `abilities.forward` in its space).
    public func abilityFacing(_ entity: Entity) -> Vec3 {
        let f = worldMatrix(of: entity) * Vec4(abilities.forward.x, abilities.forward.y, abilities.forward.z, 0)
        let flat = Vec3(f.x, 0, f.z)
        return length(flat) > 1e-5 ? normalize(flat) : abilities.forward
    }

    /// Whether `entity` is a living unit (it has a `Health` that isn't dead).
    func isLivingUnit(_ entity: Entity) -> Bool {
        guard isAlive(entity), let unit = damageable(entity), let health = get(Health.self, for: unit) else { return false }
        return !health.dead
    }

    /// Whether `a` can attack `b`: their reaction (`World.reaction`, Targeting/Factions.swift) is
    /// hostile or neutral. Without a faction table: different teams (`Health.team`; an empty team
    /// is everyone's enemy). Never a unit and itself, a pet and its owner, or pets of one owner.
    public func isHostile(_ a: Entity, _ b: Entity) -> Bool { reaction(a, b) != .friendly }

    /// The owner of `entity` when it is a `Pet` whose owner is alive.
    public func petOwner(_ entity: Entity) -> Entity? {
        guard let pet = get(Pet.self, for: entity), let id = pet.owner.id, let owner = self.entity(for: id), isAlive(owner) else { return nil }
        return owner
    }

    /// Display name for logs: the `Name`, else the entity.
    public func abilityDisplayName(_ entity: Entity?) -> String {
        guard let entity else { return "nobody" }
        return get(Name.self, for: entity)?.value ?? entity.description
    }
}

// MARK: Casting

extension World {
    /// Starts casting `ability` (a key: an `.ability` path, or one `abilities.register`ed) from
    /// `caster` at `target` (unit abilities) or `aim` (ground; also the direction of cones and
    /// lines). Instants go off at once; cast-time abilities show a cast bar and go off when it
    /// fills; channels tick. Checks the cast first (`castFailure`): nothing changes on failure.
    @discardableResult
    public func cast(_ ability: String, by caster: Entity, target: Entity? = nil, aim: Vec3? = nil, rank: Int? = nil) -> CastResult {
        let state = abilities
        guard let base = state.ability(ability) else { return .failed(.unknownAbility, "no ability '\(ability)'") }
        let rank = rank ?? get(Caster.self, for: caster)?.rank(of: ability) ?? 1
        let definition = base.atRank(rank)
        let target = resolvedTarget(definition, caster: caster, target: target)
        if let (failure, message) = castFailure(ability, definition: definition, base: base, rank: rank, caster: caster, target: target, aim: aim) {
            return .failed(failure, message)
        }
        return startCast(ability, definition: definition, rank: rank, caster: caster, target: target, aim: aim, predicted: !state.isAuthority)
    }

    /// Why `caster` can't cast `ability` at `target` / `aim` now, nil if it can.
    public func castFailure(_ ability: String, by caster: Entity, target: Entity? = nil, aim: Vec3? = nil, rank: Int? = nil) -> (CastFailure, String)? {
        guard let base = abilities.ability(ability) else { return (.unknownAbility, "no ability '\(ability)'") }
        let rank = rank ?? get(Caster.self, for: caster)?.rank(of: ability) ?? 1
        let definition = base.atRank(rank)
        return castFailure(ability, definition: definition, base: base, rank: rank, caster: caster,
                           target: resolvedTarget(definition, caster: caster, target: target), aim: aim)
    }

    func resolvedTarget(_ definition: AbilityDefinition, caster: Entity, target: Entity?) -> Entity? {
        switch definition.targeting.type {
        case .caster: return caster
        case .friendlyUnit: return target ?? caster
        case .unit: return target
        case .ground, .cone, .line: return target
        }
    }

    func castFailure(_ key: String, definition: AbilityDefinition, base: AbilityDefinition, rank: Int, caster: Entity, target: Entity?,
                     aim: Vec3?) -> (CastFailure, String)? {
        let state = abilities
        guard isAlive(caster) else { return (.dead, "the caster doesn't exist") }
        if let unit = damageable(caster), get(Health.self, for: unit)?.dead == true { return (.dead, "") }
        let casterInfo = get(Caster.self, for: caster)
        if let casterInfo, !casterInfo.abilities.isEmpty {
            guard let known = casterInfo.rank(of: key) else { return (.notKnown, "") }
            if rank > known { return (.notKnown, "knows rank \(known), not \(rank)") }
        }
        if rank > 1, let level = stat("level", of: caster), Int(level) < base.level(forRank: rank) {
            return (.rankTooHigh, "rank \(rank) needs level \(base.level(forRank: rank))")
        }
        let control = crowdControl(on: caster)
        if control.contains(.stun) { return (.stunned, "") }
        if control.contains(.fear) { return (.incapacitated, "") }
        if control.contains(.silence), definition.isSpell { return (.silenced, "") }
        let timers = state.timers[caster] ?? CasterTimers()
        if timers.cast != nil { return (.alreadyCasting, "") }
        if (timers.lockouts[definition.school] ?? 0) > 0 {
            return (.lockedOut, "\(definition.school) is locked out for \(AbilityFormat.number(((timers.lockouts[definition.school] ?? 0) * 10).rounded() / 10)) s")
        }
        if definition.usesGCD, (timers.gcd[definition.gcdCategory] ?? 0) > 0 { return (.onGlobalCooldown, "") }
        if definition.charges > 1 {
            if (timers.charges[key] ?? definition.charges) <= 0 { return (.noCharges, "") }
        } else if (timers.cooldowns[key] ?? 0) > 0 {
            return (.onCooldown, "ready in \(AbilityFormat.number(((timers.cooldowns[key] ?? 0) * 10).rounded() / 10)) s")
        }
        if let short = unaffordable(definition, caster) { return (.notEnoughResource, short) }
        // Target and range.
        let from = abilityPosition(caster)
        switch definition.targeting.type {
        case .unit, .friendlyUnit:
            guard let target else { return (.noTarget, "") }
            guard isAlive(target), isVisible(target, toPlayer: caster) else { return (.invalidTarget, "the target doesn't exist") }
            if target != caster, isZoneMirror(target) { return (.otherZone, "the target is on another zone server") }
            guard isLivingUnit(target) else { return (damageable(target) == nil ? .invalidTarget : .targetDead, "") }
            if definition.targeting.type == .unit, !isHostile(caster, target) { return (.invalidTarget, "not an enemy") }
            if definition.targeting.type == .friendlyUnit, !isFriendly(caster, target) { return (.invalidTarget, "not a friend") }
            if target != caster {
                let d = length(abilityPosition(target) - from)
                if definition.range > 0, d > definition.range { return (.outOfRange, "\(AbilityFormat.number(d.rounded())) m away, range \(AbilityFormat.number(definition.range))") }
                if d < definition.minRange { return (.tooClose, "") }
                if definition.lineOfSight, !hasLineOfSight(caster, target) { return (.lineOfSight, "") }
            }
        case .ground:
            guard let aim else { return (.noTarget, "no aimed point") }
            let d = length(aim - from)
            if definition.range > 0, d > definition.range { return (.outOfRange, "") }
            if d < definition.minRange { return (.tooClose, "") }
            if definition.lineOfSight, !hasLineOfSight(caster, to: aim) { return (.lineOfSight, "") }
        case .caster, .cone, .line:
            break
        }
        for requirement in definition.requirements {
            if let message = unmet(requirement, definition: definition, key: key, caster: caster, target: target) {
                return (.requirementNotMet, requirement.message.isEmpty ? message : requirement.message)
            }
        }
        return nil
    }

    /// What `caster` can't pay, nil if it can pay all costs.
    func unaffordable(_ definition: AbilityDefinition, _ caster: Entity) -> String? {
        for cost in definition.cost where cost.amount > 0 {
            let amount = costAmount(cost, caster)
            guard let pool = get(Attributes.self, for: caster)?.pool(cost.pool) else { return "no \(cost.pool)" }
            if pool.current < amount { return "needs \(AbilityFormat.number(amount)) \(cost.pool)" }
        }
        return nil
    }

    func costAmount(_ cost: AbilityCost, _ caster: Entity) -> Float {
        guard cost.percentOfMax else { return cost.amount }
        return (get(Attributes.self, for: caster)?.pool(cost.pool)?.max ?? 0) * cost.amount / 100
    }

    func unmet(_ r: AbilityRequirement, definition: AbilityDefinition, key: String, caster: Entity, target: Entity?) -> String? {
        let subject = r.on == .target ? target : caster
        func inRange(_ value: Float) -> Bool { (r.min.map { value >= $0 } ?? true) && (r.max.map { value <= $0 } ?? true) }
        if !r.pool.isEmpty {
            guard let subject, let pool = get(Attributes.self, for: subject)?.pool(r.pool), inRange(pool.current) else { return "needs \(r.summary)" }
        }
        if !r.stat.isEmpty {
            guard let subject, let value = stat(r.stat, of: subject), inRange(value) else { return "needs \(r.summary)" }
        }
        if r.behindTarget {
            guard let target, target != caster else { return "needs a target" }
            let toCaster = abilityPosition(caster) - abilityPosition(target)
            let flat = Vec3(toCaster.x, 0, toCaster.z)
            if length(flat) > 1e-4, dot(normalize(flat), abilityFacing(target)) > 0 { return "must be behind the target" }
        }
        if !r.aura.isEmpty {
            guard let subject else { return "needs a target" }
            let auraKey = abilities.aura(r.aura, in: definition, abilityKey: key)?.key ?? r.aura
            let has = (abilities.auras[damageable(subject) ?? subject] ?? []).contains { $0.key == auraKey || $0.definition.id == r.aura }
            if has == r.missing { return r.missing ? "\(r.aura) is on the \(r.on.rawValue)" : "needs \(r.aura) on the \(r.on.rawValue)" }
        }
        let info = get(Caster.self, for: caster)
        if !r.stance.isEmpty, info?.stance != r.stance { return "needs stance \(r.stance)" }
        if !r.form.isEmpty, info?.form != r.form { return "needs form \(r.form)" }
        if !r.flag.isEmpty, info?.flags.contains(r.flag) != true { return "needs \(r.flag)" }
        if let below = r.targetHealthBelow {
            guard let target, let unit = damageable(target), let health = get(Health.self, for: unit), health.fraction * 100 < below else {
                return "the target must be below \(AbilityFormat.number(below))% health"
            }
        }
        if let combat = r.combat {
            let inCombat = isInCombat(caster)
            if combat == .in, !inCombat { return "must be in combat" }
            if combat == .out, inCombat { return "can't do that in combat" }
        }
        return nil
    }

    func startCast(_ key: String, definition: AbilityDefinition, rank: Int, caster: Entity, target: Entity?, aim: Vec3?, predicted: Bool) -> CastResult {
        let state = abilities
        let id = state.nextCastID
        state.nextCastID += 1
        var timers = state.timers[caster] ?? CasterTimers()
        var gcd: Float = 0
        if definition.usesGCD {
            gcd = Swift.max(definition.gcd ?? get(Caster.self, for: caster)?.globalCooldown ?? 1.5, 0)
            if gcd > 0 {
                timers.gcd[definition.gcdCategory] = gcd
                timers.gcdDurations[definition.gcdCategory] = gcd
            }
        }
        if let target, definition.targeting.type == .unit { timers.target = target }
        let castTime = Swift.max(definition.castTime, 0)
        let channel = Swift.max(definition.channel, 0)
        let result = CastResult(failure: nil, message: "", castID: id, castTime: castTime > 0 ? castTime : channel, gcd: gcd,
                                gcdCategory: definition.usesGCD ? definition.gcdCategory : "")
        func bar(_ duration: Float, channeled: Bool) -> ActiveCast {
            ActiveCast(id: id, ability: key, name: definition.name.isEmpty ? key : definition.name, rank: rank, target: target, aim: aim, elapsed: 0,
                       duration: duration, channeled: channeled, ticks: channeled ? Swift.max(definition.ticks, 1) : 0, ticksDone: 0, pushbacks: 0,
                       interruptible: definition.interruptible, school: definition.school, castWhileMoving: definition.castWhileMoving, predicted: predicted)
        }
        timers.lastPosition = abilityPosition(caster)
        let entry = CombatLogEntry(kind: .castStart, source: caster, target: target, ability: key, name: definition.name, school: definition.school,
                                   duration: castTime > 0 ? castTime : channel, castID: id)
        if castTime > 0 {
            timers.cast = bar(castTime, channeled: false)
            state.timers[caster] = timers
            if state.isAuthority { state.record(entry) }
            return result
        }
        state.timers[caster] = timers
        guard state.isAuthority else {
            if channel > 0 { state.timers[caster]?.cast = bar(channel, channeled: true) }
            return result
        }
        // Instants and channels pay and start their cooldown now.
        state.record(entry)
        payAndStartCooldown(key, definition, caster: caster, castID: id)
        if channel > 0 {
            state.timers[caster]?.cast = bar(channel, channeled: true)
        } else {
            state.record(CombatLogEntry(kind: .castSuccess, source: caster, target: target, ability: key, name: definition.name,
                                        school: definition.school, castID: id))
            execute(key, definition: definition, rank: rank, caster: caster, target: target, aim: aim, castID: id, depth: 0)
        }
        return result
    }

    func payAndStartCooldown(_ key: String, _ definition: AbilityDefinition, caster: Entity, castID: Int) {
        for cost in definition.cost where cost.amount > 0 {
            let amount = costAmount(cost, caster)
            if !spend(amount, of: cost.pool, from: caster) {
                // Can't happen after the check, unless something drained it during the cast.
                modifyAttributes(caster) { a in
                    if let i = a.pools.firstIndex(where: { $0.name == cost.pool }) { a.pools[i].current = 0 }
                }
            }
        }
        startCooldown(key, definition, for: caster)
    }

    func startCooldown(_ key: String, _ definition: AbilityDefinition, for caster: Entity) {
        let state = abilities
        guard definition.cooldown > 0 else { return }
        var timers = state.timers[caster] ?? CasterTimers()
        if definition.charges > 1 {
            let left = (timers.charges[key] ?? definition.charges) - 1
            timers.charges[key] = Swift.max(left, 0)
            if (timers.cooldowns[key] ?? 0) <= 0 { timers.cooldowns[key] = definition.cooldown }
        } else {
            timers.cooldowns[key] = definition.cooldown
        }
        timers.cooldownDurations[key] = definition.cooldown
        state.timers[caster] = timers
        state.record(CombatLogEntry(kind: .cooldown, source: caster, ability: key, name: definition.name,
                                    amount: timers.cooldowns[key] ?? 0, stacks: timers.charges[key] ?? 0, duration: definition.cooldown))
    }

    /// Stops `caster`'s cast or channel (the player cancelled it, or it moved). Returns whether one was cast.
    @discardableResult
    public func cancelCast(of caster: Entity, reason: String = "cancelled") -> Bool {
        guard let cast = abilities.timers[caster]?.cast else { return false }
        abilities.timers[caster]?.cast = nil
        if abilities.isAuthority {
            abilities.record(CombatLogEntry(kind: .castCancelled, source: caster, target: cast.target, ability: cast.ability, name: cast.name,
                                            school: cast.school, castID: cast.id, reason: reason))
        } else if cast.predicted {
            abilities.onPredictedCancel?(cast, reason)
        }
        return true
    }

    /// Interrupts `target`'s cast or channel when it can be interrupted, locking out its school
    /// for `lockout` seconds. Returns whether it interrupted something.
    @discardableResult
    public func interruptCast(of target: Entity, by source: Entity? = nil, lockout: Float = 4, ability: String = "", reason: String = "interrupted") -> Bool {
        let state = abilities
        let unit = state.timers[target]?.cast != nil ? target : (damageable(target) ?? target)
        guard let cast = state.timers[unit]?.cast, cast.interruptible || reason != "interrupted" else { return false }
        state.timers[unit]?.cast = nil
        if lockout > 0 {
            let current = state.timers[unit]?.lockouts[cast.school] ?? 0
            state.timers[unit]?.lockouts[cast.school] = Swift.max(current, lockout)
        }
        state.record(CombatLogEntry(kind: .castInterrupted, source: unit, target: cast.target, ability: cast.ability, name: cast.name,
                                    school: cast.school, duration: lockout, castID: cast.id, reason: reason))
        if let source {
            state.record(CombatLogEntry(kind: .interrupt, source: source, target: unit, ability: ability, name: state.ability(ability)?.name ?? "",
                                        amount: lockout, school: cast.school, castID: cast.id, reason: cast.name))
        }
        return true
    }
}

// MARK: Update

extension World {
    /// Advances abilities by `dt` (default: this frame's): pushback and auras that break from
    /// hits, timers, casts and channels (moving cancels them), projectiles, auras and pets.
    public func updateAbilities(dt: Float? = nil) {
        let dt = Swift.max(dt ?? time.delta, 0)
        let state = abilities
        state.advance(dt)
        if state.isAuthority { reactToHits() }
        tickTimers(dt)
        tickCasts(dt)
        if state.isAuthority {
            tickProjectiles(dt)
            tickPets(dt)
        }
        tickAuras(dt)
        // Forget units that are gone.
        if state.timers.keys.contains(where: { !isAlive($0) }) { state.timers = state.timers.filter { isAlive($0.key) } }
        if state.diminishing.keys.contains(where: { !isAlive($0) }) { state.diminishing = state.diminishing.filter { isAlive($0.key) } }
        if state.auras.keys.contains(where: { !isAlive($0) }) { state.auras = state.auras.filter { isAlive($0.key) } }
    }

    /// Hits since the last update: pushback on casts, auras that break on damage.
    func reactToHits() {
        let state = abilities
        let hits = Array(combat.events(after: state.lastHit))
        state.lastHit = combat.lastSequence
        for hit in hits where hit.damage > 0 {
            let victim = hit.victim
            if var cast = state.timers[victim]?.cast, let definition = state.ability(cast.ability), definition.pushback > 0,
               cast.pushbacks < state.maxPushbacks {
                if cast.channeled {
                    cast.elapsed = Swift.min(cast.elapsed + definition.pushback, cast.duration)
                } else {
                    cast.elapsed = Swift.max(cast.elapsed - definition.pushback, 0)
                }
                cast.pushbacks += 1
                state.timers[victim]?.cast = cast
            }
            for aura in state.auras[victim] ?? [] where aura.definition.breaksOnDamage {
                removeAura(id: aura.id, from: victim, kind: .auraRemoved, reason: "damage")
            }
        }
    }

    func tickTimers(_ dt: Float) {
        let state = abilities
        for (entity, var timers) in state.timers {
            func count(_ table: inout [String: Float]) {
                for (key, value) in table {
                    let left = value - dt
                    table[key] = left > 0 ? left : nil
                }
            }
            count(&timers.gcd)
            count(&timers.lockouts)
            for (key, value) in timers.cooldowns {
                var left = value - dt
                if left <= 0, let max = state.ability(key)?.charges, max > 1 {
                    // A charge comes back; the next starts recharging.
                    let charges = Swift.min((timers.charges[key] ?? max) + 1, max)
                    timers.charges[key] = charges
                    if charges < max, let cooldown = state.ability(key)?.cooldown, cooldown > 0 { left += cooldown } else { left = 0 }
                    if charges >= max { timers.charges[key] = nil }
                }
                timers.cooldowns[key] = left > 0 ? left : nil
            }
            state.timers[entity] = timers
        }
        for (entity, var table) in state.diminishing {
            for (category, var dr) in table {
                dr.resetIn -= dt
                table[category] = dr.resetIn > 0 ? dr : nil
            }
            state.diminishing[entity] = table.isEmpty ? nil : table
        }
        for (unit, taunt) in state.taunts {
            state.taunts[unit] = taunt.remaining - dt > 0 ? (taunt.by, taunt.remaining - dt) : nil
        }
    }

    func tickCasts(_ dt: Float) {
        let state = abilities
        for (caster, timers) in state.timers {
            guard var cast = timers.cast else { continue }
            guard isAlive(caster), isLivingUnit(caster) || damageable(caster) == nil else {
                state.timers[caster]?.cast = nil
                continue
            }
            // Moving cancels casts that need standing still.
            let position = abilityPosition(caster)
            // (A mirror predicts it only for its own casts: other units' replicated positions jitter.)
            if let last = timers.lastPosition, !cast.castWhileMoving, state.isAuthority || cast.predicted,
               length(position - last) > state.movementTolerance {
                cancelCast(of: caster, reason: "moved")
                state.timers[caster]?.lastPosition = position
                continue
            }
            state.timers[caster]?.lastPosition = position
            cast.elapsed += dt
            guard state.isAuthority else {
                // A mirror waits for the server's word, dropping a bar the server never ended.
                state.timers[caster]?.cast = cast.elapsed > cast.duration + 2 ? nil : cast
                continue
            }
            guard let base = state.ability(cast.ability) else {
                state.timers[caster]?.cast = nil
                continue
            }
            let definition = base.atRank(cast.rank)
            if cast.channeled {
                // Ticks land evenly: the first after duration / ticks.
                let due = Swift.min(Int(cast.elapsed / cast.duration * Float(cast.ticks) + 1e-4), cast.ticks)
                state.timers[caster]?.cast = cast
                while cast.ticksDone < due {
                    cast.ticksDone += 1
                    state.timers[caster]?.cast?.ticksDone = cast.ticksDone
                    state.record(CombatLogEntry(kind: .channelTick, source: caster, target: cast.target, ability: cast.ability, name: cast.name,
                                                school: cast.school, stacks: cast.ticksDone, castID: cast.id))
                    if let target = cast.target, cast.target != caster, !isLivingUnit(target) { break }
                    applyEffects(cast.ability, definition: definition, rank: cast.rank, caster: caster, target: cast.target, aim: cast.aim,
                                 castID: cast.id, depth: 0)
                    if state.timers[caster]?.cast?.id != cast.id { break }   // interrupted by its own effects' consequences
                }
                if cast.elapsed >= cast.duration, state.timers[caster]?.cast?.id == cast.id {
                    state.timers[caster]?.cast = nil
                    state.record(CombatLogEntry(kind: .castSuccess, source: caster, target: cast.target, ability: cast.ability, name: cast.name,
                                                school: cast.school, castID: cast.id))
                }
                continue
            }
            state.timers[caster]?.cast = cast
            guard cast.elapsed >= cast.duration else { continue }
            state.timers[caster]?.cast = nil
            // The cast finished: check again what can have changed, then pay and go off.
            var failure: String?
            if let short = unaffordable(definition, caster) { failure = short }
            if definition.targeting.type == .unit || definition.targeting.type == .friendlyUnit, let target = cast.target, target != caster {
                if !isLivingUnit(target) {
                    failure = "the target died"
                } else if definition.range > 0, length(abilityPosition(target) - position) > definition.range + state.rangeLeeway {
                    failure = "out of range"
                } else if definition.lineOfSight, !hasLineOfSight(caster, target) {
                    failure = "not in line of sight"
                }
            }
            if let failure {
                state.record(CombatLogEntry(kind: .castFailed, source: caster, target: cast.target, ability: cast.ability, name: cast.name,
                                            school: cast.school, castID: cast.id, reason: failure))
                continue
            }
            payAndStartCooldown(cast.ability, definition, caster: caster, castID: cast.id)
            state.record(CombatLogEntry(kind: .castSuccess, source: caster, target: cast.target, ability: cast.ability, name: cast.name,
                                        school: cast.school, castID: cast.id))
            execute(cast.ability, definition: definition, rank: cast.rank, caster: caster, target: cast.target, aim: cast.aim, castID: cast.id, depth: 0)
        }
    }

    func tickProjectiles(_ dt: Float) {
        let state = abilities
        var flying: [AbilityState.Projectile] = []
        let current = state.projectiles
        state.projectiles = []
        for var missile in current {
            let goal: Vec3
            if let target = missile.target, isAlive(target) {
                goal = abilityPosition(target) + Vec3(0, 1, 0)
                missile.aim = goal
            } else {
                goal = missile.aim ?? missile.position
            }
            let step = Swift.max(missile.definition.projectile?.speed ?? 0, 0) * dt
            let toGoal = goal - missile.position
            let distance = length(toGoal)
            if distance <= step || step <= 0 {
                if let visual = missile.visual, isAlive(visual) { despawn(visual) }
                guard isAlive(missile.caster) else { continue }
                applyEffects(missile.key, definition: missile.definition, rank: missile.rank, caster: missile.caster, target: missile.target,
                             aim: missile.aim, castID: missile.castID, depth: 0)
                continue
            }
            missile.position += toGoal / distance * step
            if let visual = missile.visual, isAlive(visual) {
                modify(Transform.self, for: visual) { $0.position = missile.position }
            }
            flying.append(missile)
        }
        state.projectiles = flying + state.projectiles
    }

    /// Projectiles in flight: their ability, caster, target and position.
    public var abilityProjectiles: [(ability: String, caster: Entity, target: Entity?, position: Vec3)] {
        abilities.projectiles.map { ($0.key, $0.caster, $0.target, $0.position) }
    }
}
