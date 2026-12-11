#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The `.ability` file format (ACRO_NEEDS 8): an ability's cost, cooldown, charges, global
// cooldown, cast time or channel, range, targeting, requirements, effects, ranks, and the auras
// (buffs and debuffs) it applies. Auras can also live in `.aura` files of their own. Every key is
// optional; values left out take the defaults below, and files are written without them.
// The runtime is in AbilityRuntime.swift, auras in Auras.swift, effects in AbilityEffects.swift.

// MARK: Coding helpers

extension KeyedDecodingContainer {
    /// The value of `key`, or `fallback` when it is missing or null.
    func value<T: Decodable>(_ key: Key, _ fallback: T) throws -> T { try decodeIfPresent(T.self, forKey: key) ?? fallback }

    /// An optional enum: missing, null or "" is nil.
    func optionalEnum<T: Decodable & RawRepresentable>(_ type: T.Type, _ key: Key) throws -> T? where T.RawValue == String {
        guard let raw = try decodeIfPresent(String.self, forKey: key), !raw.isEmpty else { return nil }
        guard let value = T(rawValue: raw) else {
            throw DecodingError.dataCorruptedError(forKey: key, in: self, debugDescription: "Cannot initialize \(T.self) from invalid String value \(raw)")
        }
        return value
    }
}

extension KeyedEncodingContainer {
    /// Writes `value` unless it equals `fallback` (files list only what differs from the defaults),
    /// or always with `full` (forms that show every field).
    mutating func encode<T: Encodable & Equatable>(_ value: T, forKey key: Key, unless fallback: T, _ full: Bool) throws {
        if full || value != fallback { try encode(value, forKey: key) }
    }
}

extension CodingUserInfoKey {
    /// Set (to true) in an encoder's `userInfo` to write every key of ability data, defaults included.
    public static let abilityWritesDefaults = CodingUserInfoKey(rawValue: "acro.ability.writesDefaults")!
}

extension Encoder {
    var writesAbilityDefaults: Bool { userInfo[.abilityWritesDefaults] as? Bool == true }
}

extension AbilityFormat {
    /// `value` as JSON with every key written, defaults included (for forms).
    public static func fullJSON<T: Encodable>(_ value: T) throws -> JSONValue {
        let encoder = JSONEncoder()
        encoder.userInfo[.abilityWritesDefaults] = true
        return try JSONDecoder().decode(JSONValue.self, from: encoder.encode(value))
    }
}

// MARK: Targeting

/// Who or where an ability is aimed at.
public enum AbilityTargetType: String, Codable, CaseIterable, Sendable {
    /// The caster itself (no target needed).
    case caster = "self"
    /// A hostile unit.
    case unit
    /// A friendly unit (the caster when none is given).
    case friendlyUnit
    /// A point on the ground; area effects hit units within `radius` of it.
    case ground
    /// A cone in front of the caster, `range` long and `angle` degrees wide.
    case cone
    /// A line from the caster, `range` long and `width` wide.
    case line
}

/// Which units an area ability affects.
public enum AbilityAffects: String, Codable, CaseIterable, Sendable {
    case enemies, allies, all
}

public struct AbilityTargeting: Codable, Equatable, Sendable {
    public var type: AbilityTargetType
    /// Ground: the area's radius (m). Unit: splash around the target (0: just the target).
    public var radius: Float
    /// Cone: its full width in degrees.
    public var angle: Float
    /// Line: its width (m).
    public var width: Float
    /// The most units an area hits, nearest first (0: no limit).
    public var maxTargets: Int
    /// Which units an area hits (default: enemies, allies for friendly-unit abilities).
    public var affects: AbilityAffects?

    public init(type: AbilityTargetType = .unit, radius: Float = 0, angle: Float = 90, width: Float = 2, maxTargets: Int = 0,
                affects: AbilityAffects? = nil) {
        self.type = type
        self.radius = radius
        self.angle = angle
        self.width = width
        self.maxTargets = maxTargets
        self.affects = affects
    }

    /// Who the area hits: `affects`, else allies for friendly abilities and enemies otherwise.
    public var resolvedAffects: AbilityAffects { affects ?? (type == .friendlyUnit ? .allies : .enemies) }

    private enum CodingKeys: String, CodingKey { case type, radius, angle, width, maxTargets, affects }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(type: try c.value(.type, d.type), radius: try c.value(.radius, d.radius), angle: try c.value(.angle, d.angle),
                  width: try c.value(.width, d.width), maxTargets: try c.value(.maxTargets, d.maxTargets),
                  affects: try c.optionalEnum(AbilityAffects.self, .affects))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(type, forKey: .type)
        try c.encode(radius, forKey: .radius, unless: d.radius, full)
        try c.encode(angle, forKey: .angle, unless: d.angle, full)
        try c.encode(width, forKey: .width, unless: d.width, full)
        try c.encode(maxTargets, forKey: .maxTargets, unless: d.maxTargets, full)
        if full { try c.encode(affects?.rawValue ?? "", forKey: .affects) } else { try c.encodeIfPresent(affects, forKey: .affects) }
    }
}

// MARK: Cost and requirements

/// What casting takes from a resource pool (`Attributes.pools`: mana, rage, energy, combo points…).
public struct AbilityCost: Codable, Equatable, Sendable {
    public var pool: String
    public var amount: Float
    /// `amount` is a percentage of the pool's maximum.
    public var percentOfMax: Bool

    public init(pool: String = "mana", amount: Float = 0, percentOfMax: Bool = false) {
        self.pool = pool
        self.amount = amount
        self.percentOfMax = percentOfMax
    }

    private enum CodingKeys: String, CodingKey { case pool, amount, percentOfMax }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(pool: try c.value(.pool, d.pool), amount: try c.value(.amount, d.amount), percentOfMax: try c.value(.percentOfMax, d.percentOfMax))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        try c.encode(pool, forKey: .pool)
        try c.encode(amount, forKey: .amount)
        try c.encode(percentOfMax, forKey: .percentOfMax, unless: false, full)
    }
}

/// Which unit a condition reads.
public enum AbilityConditionSubject: String, Codable, CaseIterable, Sendable {
    case caster, target
}

/// A condition for casting. Every field that is set must hold: a pool or stat between `min` and
/// `max`, being behind the target, an aura present (or `missing`), a stance, form or flag on the
/// caster (`Caster.stance` / `.form` / `.flags`), the target's health below a percentage.
public struct AbilityRequirement: Codable, Equatable, Sendable {
    /// A resource pool's current amount (`comboPoints`, `rage`…).
    public var pool: String
    /// Or a stat's value (`level`…).
    public var stat: String
    public var min: Float?
    public var max: Float?
    /// The caster must be behind the target (outside its 180° front).
    public var behindTarget: Bool
    /// An aura (an id in this file, or a `.aura` path) that must be on `on`, or not with `missing`.
    public var aura: String
    public var missing: Bool
    /// Whose pool, stat or aura (default: the caster's).
    public var on: AbilityConditionSubject
    public var stance: String
    public var form: String
    public var flag: String
    /// The target's health must be below this percentage (execute abilities).
    public var targetHealthBelow: Float?
    /// The caster must be in combat (`in`) or out of combat (`out`; Charge); nil: either.
    public var combat: AbilityCombatRequirement?
    /// What the failure says ("Requires 3 combo points"); empty: generated.
    public var message: String

    public init(pool: String = "", stat: String = "", min: Float? = nil, max: Float? = nil, behindTarget: Bool = false, aura: String = "",
                missing: Bool = false, on: AbilityConditionSubject = .caster, stance: String = "", form: String = "", flag: String = "",
                targetHealthBelow: Float? = nil, combat: AbilityCombatRequirement? = nil, message: String = "") {
        self.pool = pool
        self.stat = stat
        self.min = min
        self.max = max
        self.behindTarget = behindTarget
        self.aura = aura
        self.missing = missing
        self.on = on
        self.stance = stance
        self.form = form
        self.flag = flag
        self.targetHealthBelow = targetHealthBelow
        self.combat = combat
        self.message = message
    }

    private enum CodingKeys: String, CodingKey { case pool, stat, min, max, behindTarget, aura, missing, on, stance, form, flag, targetHealthBelow, combat, message }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(pool: try c.value(.pool, d.pool), stat: try c.value(.stat, d.stat), min: try c.decodeIfPresent(Float.self, forKey: .min),
                  max: try c.decodeIfPresent(Float.self, forKey: .max), behindTarget: try c.value(.behindTarget, d.behindTarget),
                  aura: try c.value(.aura, d.aura), missing: try c.value(.missing, d.missing), on: try c.value(.on, d.on),
                  stance: try c.value(.stance, d.stance), form: try c.value(.form, d.form), flag: try c.value(.flag, d.flag),
                  targetHealthBelow: try c.decodeIfPresent(Float.self, forKey: .targetHealthBelow),
                  combat: try c.optionalEnum(AbilityCombatRequirement.self, .combat), message: try c.value(.message, d.message))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(pool, forKey: .pool, unless: d.pool, full)
        try c.encode(stat, forKey: .stat, unless: d.stat, full)
        try c.encodeIfPresent(min, forKey: .min)
        try c.encodeIfPresent(max, forKey: .max)
        try c.encode(behindTarget, forKey: .behindTarget, unless: d.behindTarget, full)
        try c.encode(aura, forKey: .aura, unless: d.aura, full)
        try c.encode(missing, forKey: .missing, unless: d.missing, full)
        try c.encode(on, forKey: .on, unless: d.on, full)
        try c.encode(stance, forKey: .stance, unless: d.stance, full)
        try c.encode(form, forKey: .form, unless: d.form, full)
        try c.encode(flag, forKey: .flag, unless: d.flag, full)
        try c.encodeIfPresent(targetHealthBelow, forKey: .targetHealthBelow)
        try c.encodeIfPresent(combat, forKey: .combat)
        try c.encode(message, forKey: .message, unless: d.message, full)
    }

    /// A short description for tools and the editor.
    public var summary: String {
        var parts: [String] = []
        let subject = on == .target ? "target's " : ""
        let range = [min.map { ">= \(AbilityFormat.number($0))" }, max.map { "<= \(AbilityFormat.number($0))" }].compactMap { $0 }.joined(separator: " and ")
        if !pool.isEmpty { parts.append("\(subject)\(pool) \(range)") }
        if !stat.isEmpty { parts.append("\(subject)\(stat) \(range)") }
        if behindTarget { parts.append("behind the target") }
        if !aura.isEmpty { parts.append("\(missing ? "no " : "")aura \(aura) on the \(on.rawValue)") }
        if !stance.isEmpty { parts.append("stance \(stance)") }
        if !form.isEmpty { parts.append("form \(form)") }
        if !flag.isEmpty { parts.append("flag \(flag)") }
        if let p = targetHealthBelow { parts.append("target below \(AbilityFormat.number(p))% health") }
        if let combat { parts.append(combat == .in ? "in combat" : "out of combat") }
        return parts.isEmpty ? "(nothing)" : parts.joined(separator: ", ")
    }
}

/// Whether casting needs the caster in or out of combat.
public enum AbilityCombatRequirement: String, Codable, CaseIterable, Sendable {
    case `in`, out
}

// MARK: Effects

public enum AbilityEffectType: String, Codable, CaseIterable, Sendable {
    /// `amount` (and `formula`) of damage of `school`, through `Health` resistances.
    case damage
    case heal
    /// Applies the aura `aura` (`stacks` stacks).
    case applyAura
    /// Adds `amount` to the pool `pool` (negative takes it away).
    case resource
    /// Pushes the unit `distance` m away from the caster.
    case knockback
    /// Moves the caster: to the aimed ground point, `distance` m forward, or behind the target (`to`).
    case teleport
    /// Stops the target's cast and locks out its school for `lockout` s.
    case interrupt
    /// Removes `count` auras of `dispelType` (debuffs from friends, buffs from enemies).
    case dispel
    /// Forces the target to attack the caster for `duration` s (a combat log event until threat exists).
    case taunt
    /// Spawns `prefab` owned by the caster for `duration` s (0: until it dies), a pet when `pet` is set.
    case summon
    /// Runs another ability's effects on the same target at once (no cost, cast time or cooldown).
    case triggerAbility
    /// Changes the caster's threat on the target's threat table: `percent` of it first (-100
    /// drops it all: Feign Death; -50 halves it: Fade), then adds `amount` (Sunder Armor's bonus).
    case threat
}

/// Who an effect lands on.
public enum AbilityEffectTarget: String, Codable, CaseIterable, Sendable {
    /// The ability's targets: the unit, or every unit in the area.
    case target
    /// The caster.
    case caster
}

/// Where a teleport goes.
public enum TeleportDestination: String, Codable, CaseIterable, Sendable {
    /// The aimed point (ground abilities), else `distance` forward.
    case aim
    /// `distance` m the way the caster faces.
    case forward
    /// Just behind the target, facing it.
    case behindTarget
    /// Next to the target.
    case target
}

/// How a summoned unit behaves (`Pet`).
public struct PetSettings: Codable, Equatable, Sendable {
    public var mode: PetMode
    public var followDistance: Float
    public var attackRange: Float
    public var speed: Float
    /// An ability it casts at its target whenever it can; empty: a plain attack of `attackDamage` every `attackInterval` s.
    public var attackAbility: String
    public var attackDamage: Float
    public var attackInterval: Float
    public var attackSchool: String

    public init(mode: PetMode = .assist, followDistance: Float = 2, attackRange: Float = 2, speed: Float = 6, attackAbility: String = "",
                attackDamage: Float = 5, attackInterval: Float = 2, attackSchool: String = "physical") {
        self.mode = mode
        self.followDistance = followDistance
        self.attackRange = attackRange
        self.speed = speed
        self.attackAbility = attackAbility
        self.attackDamage = attackDamage
        self.attackInterval = attackInterval
        self.attackSchool = attackSchool
    }

    private enum CodingKeys: String, CodingKey { case mode, followDistance, attackRange, speed, attackAbility, attackDamage, attackInterval, attackSchool }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(mode: try c.value(.mode, d.mode), followDistance: try c.value(.followDistance, d.followDistance),
                  attackRange: try c.value(.attackRange, d.attackRange), speed: try c.value(.speed, d.speed),
                  attackAbility: try c.value(.attackAbility, d.attackAbility), attackDamage: try c.value(.attackDamage, d.attackDamage),
                  attackInterval: try c.value(.attackInterval, d.attackInterval), attackSchool: try c.value(.attackSchool, d.attackSchool))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(mode, forKey: .mode, unless: d.mode, full)
        try c.encode(followDistance, forKey: .followDistance, unless: d.followDistance, full)
        try c.encode(attackRange, forKey: .attackRange, unless: d.attackRange, full)
        try c.encode(speed, forKey: .speed, unless: d.speed, full)
        try c.encode(attackAbility, forKey: .attackAbility, unless: d.attackAbility, full)
        try c.encode(attackDamage, forKey: .attackDamage, unless: d.attackDamage, full)
        try c.encode(attackInterval, forKey: .attackInterval, unless: d.attackInterval, full)
        try c.encode(attackSchool, forKey: .attackSchool, unless: d.attackSchool, full)
    }
}

/// One thing an ability (or an aura tick) does. Fields a type doesn't use are ignored (with a warning).
public struct AbilityEffect: Codable, Equatable, Sendable {
    public var type: AbilityEffectType
    /// Damage, heal or resource amount; knockback/teleport use `distance`.
    public var amount: Float
    /// A formula over the caster's stats replacing `amount` (`amount + spellPower * 0.8`; reads
    /// `amount`, `rank` and `stacks` too). See docs/Gameplay.md "Formulas".
    public var formula: String
    /// Damage school / damage type (empty: the ability's `school`).
    public var school: String
    public var on: AbilityEffectTarget
    /// Percent chance to happen (100: always).
    public var chance: Float
    /// applyAura: an aura id in this file's `auras`, or a `.aura` path.
    public var aura: String
    public var stacks: Int
    /// resource: the pool.
    public var pool: String
    /// knockback / teleport: meters.
    public var distance: Float
    public var to: TeleportDestination
    /// interrupt: seconds the target's school is locked out.
    public var lockout: Float
    /// dispel: the dispel type (magic, curse, poison, disease…; empty: any dispellable aura) and how many.
    public var dispelType: String
    public var count: Int
    /// taunt / summon: seconds (0: summon until it dies).
    public var duration: Float
    /// summon: the prefab (path or asset:<id>; empty: a plain unit).
    public var prefab: String
    public var pet: PetSettings?
    /// triggerAbility: the ability (an `.ability` path) and its rank (0: the caster's).
    public var ability: String
    public var rank: Int
    /// threat: the percentage the caster's threat changes by before `amount` is added (-100: all of it).
    public var percent: Float

    public init(type: AbilityEffectType = .damage, amount: Float = 0, formula: String = "", school: String = "", on: AbilityEffectTarget = .target,
                chance: Float = 100, aura: String = "", stacks: Int = 1, pool: String = "", distance: Float = 0, to: TeleportDestination = .aim,
                lockout: Float = 4, dispelType: String = "", count: Int = 1, duration: Float = 0, prefab: String = "", pet: PetSettings? = nil,
                ability: String = "", rank: Int = 0, percent: Float = 0) {
        self.type = type
        self.amount = amount
        self.formula = formula
        self.school = school
        self.on = on
        self.chance = chance
        self.aura = aura
        self.stacks = stacks
        self.pool = pool
        self.distance = distance
        self.to = to
        self.lockout = lockout
        self.dispelType = dispelType
        self.count = count
        self.duration = duration
        self.prefab = prefab
        self.pet = pet
        self.ability = ability
        self.rank = rank
        self.percent = percent
    }

    public static func damage(_ amount: Float, school: String = "", formula: String = "") -> AbilityEffect {
        AbilityEffect(type: .damage, amount: amount, formula: formula, school: school)
    }
    public static func heal(_ amount: Float, formula: String = "") -> AbilityEffect { AbilityEffect(type: .heal, amount: amount, formula: formula) }
    public static func applyAura(_ aura: String, stacks: Int = 1, on: AbilityEffectTarget = .target) -> AbilityEffect {
        AbilityEffect(type: .applyAura, on: on, aura: aura, stacks: stacks)
    }

    private enum CodingKeys: String, CodingKey {
        case type, amount, formula, school, on, chance, aura, stacks, pool, distance, to, lockout, dispelType, count, duration, prefab, pet, ability, rank, percent
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(type: try c.value(.type, d.type), amount: try c.value(.amount, d.amount), formula: try c.value(.formula, d.formula),
                  school: try c.value(.school, d.school), on: try c.value(.on, d.on), chance: try c.value(.chance, d.chance),
                  aura: try c.value(.aura, d.aura), stacks: try c.value(.stacks, d.stacks), pool: try c.value(.pool, d.pool),
                  distance: try c.value(.distance, d.distance), to: try c.value(.to, d.to), lockout: try c.value(.lockout, d.lockout),
                  dispelType: try c.value(.dispelType, d.dispelType), count: try c.value(.count, d.count), duration: try c.value(.duration, d.duration),
                  prefab: try c.value(.prefab, d.prefab), pet: try c.decodeIfPresent(PetSettings.self, forKey: .pet),
                  ability: try c.value(.ability, d.ability), rank: try c.value(.rank, d.rank), percent: try c.value(.percent, d.percent))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(type, forKey: .type)
        try c.encode(amount, forKey: .amount, unless: d.amount, full)
        try c.encode(formula, forKey: .formula, unless: d.formula, full)
        try c.encode(school, forKey: .school, unless: d.school, full)
        try c.encode(on, forKey: .on, unless: d.on, full)
        try c.encode(chance, forKey: .chance, unless: d.chance, full)
        try c.encode(aura, forKey: .aura, unless: d.aura, full)
        try c.encode(stacks, forKey: .stacks, unless: d.stacks, full)
        try c.encode(pool, forKey: .pool, unless: d.pool, full)
        try c.encode(distance, forKey: .distance, unless: d.distance, full)
        try c.encode(to, forKey: .to, unless: d.to, full)
        try c.encode(lockout, forKey: .lockout, unless: d.lockout, full)
        try c.encode(dispelType, forKey: .dispelType, unless: d.dispelType, full)
        try c.encode(count, forKey: .count, unless: d.count, full)
        try c.encode(duration, forKey: .duration, unless: d.duration, full)
        try c.encode(prefab, forKey: .prefab, unless: d.prefab, full)
        try c.encodeIfPresent(pet, forKey: .pet)
        try c.encode(ability, forKey: .ability, unless: d.ability, full)
        try c.encode(rank, forKey: .rank, unless: d.rank, full)
        try c.encode(percent, forKey: .percent, unless: d.percent, full)
    }

    /// A short description: "damage 30 frost", "applyAura chilled".
    public var summary: String {
        var text = type.rawValue
        switch type {
        case .damage, .heal:
            text += " " + (formula.isEmpty ? AbilityFormat.number(amount) : formula)
            if type == .damage, !school.isEmpty { text += " " + school }
        case .resource: text += " \(formula.isEmpty ? AbilityFormat.number(amount) : formula) \(pool)"
        case .applyAura: text += " \(aura)" + (stacks != 1 ? " ×\(stacks)" : "")
        case .knockback: text += " \(AbilityFormat.number(distance)) m"
        case .teleport: text += " \(to.rawValue)" + (distance > 0 ? " \(AbilityFormat.number(distance)) m" : "")
        case .interrupt: text += " (lockout \(AbilityFormat.number(lockout)) s)"
        case .dispel: text += " \(count) \(dispelType.isEmpty ? "any" : dispelType)"
        case .taunt: text += " \(AbilityFormat.number(duration)) s"
        case .summon: text += " \(prefab.isEmpty ? "unit" : prefab)" + (duration > 0 ? " for \(AbilityFormat.number(duration)) s" : "")
        case .triggerAbility: text += " \(ability)"
        case .threat:
            if percent != 0 { text += " \(percent > 0 ? "+" : "")\(AbilityFormat.number(percent))%" }
            if amount != 0 || !formula.isEmpty { text += " " + (formula.isEmpty ? (amount > 0 ? "+" : "") + AbilityFormat.number(amount) : formula) }
        }
        if on == .caster { text += " on caster" }
        if chance < 100 { text += " (\(AbilityFormat.number(chance))%)" }
        return text
    }
}

// MARK: Auras

/// How a reapplied aura's duration changes.
public enum AuraRefresh: String, Codable, CaseIterable, Sendable {
    /// Back to the full duration.
    case duration
    /// The full duration plus what is left, up to 130% of it (the "pandemic" rule).
    case pandemic
    /// The full duration added to what is left.
    case add
    /// Unchanged (stacks can still be added).
    case none
}

/// Whether casters share one copy of an aura on a unit.
public enum AuraStacking: String, Codable, CaseIterable, Sendable {
    /// One copy per caster (two warlocks' Corruption both tick).
    case perCaster
    /// One copy whoever cast it (Chilled from any mage).
    case shared
}

/// Crowd-control categories. Each has its own diminishing returns.
public enum CrowdControl: String, Codable, CaseIterable, Sendable {
    /// No moving, casting or attacking.
    case stun
    /// No moving.
    case root
    /// No casting non-physical abilities.
    case silence
    /// No acting; breaks on damage by default.
    case fear
    /// Slower movement (through the aura's modifiers on a speed stat).
    case slow
}

/// A stat modifier an aura applies to the unit it is on, with the aura as the source.
public struct AuraModifier: Codable, Equatable, Sendable {
    public var stat: String
    public var kind: StatModifierKind
    public var value: Float
    /// Multiply `value` by the aura's stacks (add and percent modifiers).
    public var perStack: Bool
    public var priority: Int

    public init(stat: String = "", kind: StatModifierKind = .add, value: Float = 0, perStack: Bool = true, priority: Int = 0) {
        self.stat = stat
        self.kind = kind
        self.value = value
        self.perStack = perStack
        self.priority = priority
    }

    private enum CodingKeys: String, CodingKey { case stat, kind, value, perStack, priority }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(stat: try c.value(.stat, d.stat), kind: try c.value(.kind, d.kind), value: try c.value(.value, d.value),
                  perStack: try c.value(.perStack, d.perStack), priority: try c.value(.priority, d.priority))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        try c.encode(stat, forKey: .stat)
        try c.encode(kind, forKey: .kind)
        try c.encode(value, forKey: .value)
        try c.encode(perStack, forKey: .perStack, unless: true, full)
        try c.encode(priority, forKey: .priority, unless: 0, full)
    }
}

/// A buff or debuff: in an ability file's `auras`, or a `.aura` file.
public struct AuraDefinition: Codable, Equatable, Sendable {
    /// How effects in the same file name it (`applyAura {aura: "chilled"}`).
    public var id: String
    public var name: String
    public var description: String
    public var icon: String
    /// Seconds (0: until removed or dispelled).
    public var duration: Float
    /// Seconds between `tick` effects (damage or heal over time); 0: no ticks.
    public var period: Float
    /// Effects each period (damage, heal, resource), scaled by stacks; amounts are taken when the aura lands.
    public var tick: [AbilityEffect]
    /// A debuff (dispelled from friends) rather than a buff (dispelled from enemies, "purge").
    public var harmful: Bool
    /// magic, curse, poison, disease… (empty: can't be dispelled).
    public var dispelType: String
    public var maxStacks: Int
    public var refresh: AuraRefresh
    public var stacking: AuraStacking
    /// Stat modifiers while it is on, with the aura as their source.
    public var modifiers: [AuraModifier]
    public var crowdControl: CrowdControl?
    /// Removed when the unit takes damage (fear does this by default).
    public var breakOnDamage: Bool?
    /// The school of its tick damage (empty: the ability's).
    public var school: String

    public init(id: String = "", name: String = "", description: String = "", icon: String = "", duration: Float = 10, period: Float = 0,
                tick: [AbilityEffect] = [], harmful: Bool = true, dispelType: String = "", maxStacks: Int = 1, refresh: AuraRefresh = .duration,
                stacking: AuraStacking = .perCaster, modifiers: [AuraModifier] = [], crowdControl: CrowdControl? = nil, breakOnDamage: Bool? = nil,
                school: String = "") {
        self.id = id
        self.name = name
        self.description = description
        self.icon = icon
        self.duration = duration
        self.period = period
        self.tick = tick
        self.harmful = harmful
        self.dispelType = dispelType
        self.maxStacks = maxStacks
        self.refresh = refresh
        self.stacking = stacking
        self.modifiers = modifiers
        self.crowdControl = crowdControl
        self.breakOnDamage = breakOnDamage
        self.school = school
    }

    /// The name shown: `name`, else the id.
    public var displayName: String { name.isEmpty ? id : name }
    public var breaksOnDamage: Bool { breakOnDamage ?? (crowdControl == .fear) }

    private enum CodingKeys: String, CodingKey {
        case id, name, description, icon, duration, period, tick, harmful, dispelType, maxStacks, refresh, stacking, modifiers, crowdControl, breakOnDamage, school
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(id: try c.value(.id, d.id), name: try c.value(.name, d.name), description: try c.value(.description, d.description),
                  icon: try c.value(.icon, d.icon), duration: try c.value(.duration, d.duration), period: try c.value(.period, d.period),
                  tick: try c.value(.tick, d.tick), harmful: try c.value(.harmful, d.harmful), dispelType: try c.value(.dispelType, d.dispelType),
                  maxStacks: try c.value(.maxStacks, d.maxStacks), refresh: try c.value(.refresh, d.refresh), stacking: try c.value(.stacking, d.stacking),
                  modifiers: try c.value(.modifiers, d.modifiers), crowdControl: try c.optionalEnum(CrowdControl.self, .crowdControl),
                  breakOnDamage: try c.decodeIfPresent(Bool.self, forKey: .breakOnDamage), school: try c.value(.school, d.school))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(id, forKey: .id, unless: d.id, full)
        try c.encode(name, forKey: .name, unless: d.name, full)
        try c.encode(description, forKey: .description, unless: d.description, full)
        try c.encode(icon, forKey: .icon, unless: d.icon, full)
        try c.encode(duration, forKey: .duration)
        try c.encode(period, forKey: .period, unless: d.period, full)
        try c.encode(tick, forKey: .tick, unless: d.tick, full)
        try c.encode(harmful, forKey: .harmful)
        try c.encode(dispelType, forKey: .dispelType, unless: d.dispelType, full)
        try c.encode(maxStacks, forKey: .maxStacks, unless: d.maxStacks, full)
        try c.encode(refresh, forKey: .refresh, unless: d.refresh, full)
        try c.encode(stacking, forKey: .stacking, unless: d.stacking, full)
        try c.encode(modifiers, forKey: .modifiers, unless: d.modifiers, full)
        if full { try c.encode(crowdControl?.rawValue ?? "", forKey: .crowdControl) } else { try c.encodeIfPresent(crowdControl, forKey: .crowdControl) }
        try c.encodeIfPresent(breakOnDamage, forKey: .breakOnDamage)
        try c.encode(school, forKey: .school, unless: d.school, full)
    }

    public static func decode(_ data: Data) throws -> AuraDefinition { try AssetJSON.decoder().decode(AuraDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }
}

// MARK: Ranks, projectile

/// Where a rank differs from rank 1. Rank n uses ranks 2…n's overrides in order.
public struct AbilityRank: Codable, Equatable, Sendable {
    /// The caster level it needs (`level` stat; 0: none).
    public var level: Int
    public var cost: [AbilityCost]?
    public var castTime: Float?
    public var cooldown: Float?
    public var range: Float?
    /// Effect amounts by index in `effects` (null keeps the previous rank's).
    public var amounts: [Float?]?

    public init(level: Int = 0, cost: [AbilityCost]? = nil, castTime: Float? = nil, cooldown: Float? = nil, range: Float? = nil, amounts: [Float?]? = nil) {
        self.level = level
        self.cost = cost
        self.castTime = castTime
        self.cooldown = cooldown
        self.range = range
        self.amounts = amounts
    }

    private enum CodingKeys: String, CodingKey { case level, cost, castTime, cooldown, range, amounts }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(level: try c.value(.level, 0), cost: try c.decodeIfPresent([AbilityCost].self, forKey: .cost),
                  castTime: try c.decodeIfPresent(Float.self, forKey: .castTime), cooldown: try c.decodeIfPresent(Float.self, forKey: .cooldown),
                  range: try c.decodeIfPresent(Float.self, forKey: .range), amounts: try c.decodeIfPresent([Float?].self, forKey: .amounts))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        try c.encode(level, forKey: .level, unless: 0, full)
        try c.encodeIfPresent(cost, forKey: .cost)
        try c.encodeIfPresent(castTime, forKey: .castTime)
        try c.encodeIfPresent(cooldown, forKey: .cooldown)
        try c.encodeIfPresent(range, forKey: .range)
        try c.encodeIfPresent(amounts, forKey: .amounts)
    }
}

/// A missile that carries the effects to the target (Frost Bolt, Fireball).
public struct AbilityProjectile: Codable, Equatable, Sendable {
    /// Meters per second (0: the effects land at once).
    public var speed: Float
    /// What it looks like (a prefab path; empty: nothing drawn).
    public var prefab: String

    public init(speed: Float = 20, prefab: String = "") {
        self.speed = speed
        self.prefab = prefab
    }

    private enum CodingKeys: String, CodingKey { case speed, prefab }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(speed: try c.value(.speed, d.speed), prefab: try c.value(.prefab, d.prefab))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        try c.encode(speed, forKey: .speed)
        try c.encode(prefab, forKey: .prefab, unless: "", full)
    }
}

// MARK: The ability

/// An `.ability` file.
public struct AbilityDefinition: Codable, Equatable, Sendable {
    public var name: String
    public var description: String
    public var icon: String
    /// Its damage school (frost, fire, physical…): the default for damage effects, what an
    /// interrupt locks out and what silence blocks (everything but physical).
    public var school: String
    public var cost: [AbilityCost]
    /// Seconds before it can be cast again (with `charges` > 1: the time to regain one charge).
    public var cooldown: Float
    public var charges: Int
    /// The global cooldown category it starts and waits for ("global"; empty or "none": off the GCD).
    public var gcdCategory: String
    /// The GCD's length (nil: the caster's `Caster.globalCooldown`).
    public var gcd: Float?
    /// Seconds of casting before it goes off (0: instant).
    public var castTime: Float
    /// Seconds of channeling (instead of a cast time): the effects land `ticks` times over it.
    public var channel: Float
    public var ticks: Int
    /// Max distance to the target or aimed point (m); 0: no limit.
    public var range: Float
    public var minRange: Float
    public var targeting: AbilityTargeting
    public var requirements: [AbilityRequirement]
    /// An interrupt can stop it.
    public var interruptible: Bool
    /// Seconds a hit pushes the cast back (channels lose that much); 0: no pushback. At most 2 pushbacks per cast.
    public var pushback: Float
    /// Moving doesn't cancel the cast.
    public var castWhileMoving: Bool
    public var projectile: AbilityProjectile?
    public var effects: [AbilityEffect]
    /// Auras its effects (and other files) can apply by id.
    public var auras: [AuraDefinition]
    /// Ranks 2, 3…: what changes (rank 1 is the file's own values).
    public var ranks: [AbilityRank]
    /// The target (or aimed point) must be in line of sight, at the start and the end of the cast.
    public var lineOfSight: Bool
    /// Multiplies the threat its damage and healing cause (a tank's Sunder: 2; a quiet heal: 0.5).
    public var threat: Float

    public init(name: String = "", description: String = "", icon: String = "", school: String = "physical", cost: [AbilityCost] = [],
                cooldown: Float = 0, charges: Int = 1, gcdCategory: String = "global", gcd: Float? = nil, castTime: Float = 0, channel: Float = 0,
                ticks: Int = 1, range: Float = 30, minRange: Float = 0, targeting: AbilityTargeting = AbilityTargeting(),
                requirements: [AbilityRequirement] = [], interruptible: Bool = true, pushback: Float = 0.5, castWhileMoving: Bool = false,
                projectile: AbilityProjectile? = nil, effects: [AbilityEffect] = [], auras: [AuraDefinition] = [], ranks: [AbilityRank] = [],
                lineOfSight: Bool = true, threat: Float = 1) {
        self.name = name
        self.description = description
        self.icon = icon
        self.school = school
        self.cost = cost
        self.cooldown = cooldown
        self.charges = charges
        self.gcdCategory = gcdCategory
        self.gcd = gcd
        self.castTime = castTime
        self.channel = channel
        self.ticks = ticks
        self.range = range
        self.minRange = minRange
        self.targeting = targeting
        self.requirements = requirements
        self.interruptible = interruptible
        self.pushback = pushback
        self.castWhileMoving = castWhileMoving
        self.projectile = projectile
        self.effects = effects
        self.auras = auras
        self.ranks = ranks
        self.lineOfSight = lineOfSight
        self.threat = threat
    }

    /// Whether it triggers and waits for a global cooldown.
    public var usesGCD: Bool { !gcdCategory.isEmpty && gcdCategory != "none" }
    public var isChanneled: Bool { channel > 0 }
    /// Silence stops it (anything but physical).
    public var isSpell: Bool { school != "physical" }
    public var maxRank: Int { ranks.count + 1 }

    /// The aura with id `id` in this file.
    public func aura(_ id: String) -> AuraDefinition? { auras.first { $0.id == id } }

    /// This ability at `rank` (1…maxRank, clamped): rank overrides applied in order.
    public func atRank(_ rank: Int) -> AbilityDefinition {
        let rank = Swift.max(1, Swift.min(rank, maxRank))
        guard rank > 1 else { return self }
        var out = self
        for r in ranks.prefix(rank - 1) {
            if let cost = r.cost { out.cost = cost }
            if let v = r.castTime { out.castTime = v }
            if let v = r.cooldown { out.cooldown = v }
            if let v = r.range { out.range = v }
            for (i, amount) in (r.amounts ?? []).enumerated() where i < out.effects.count {
                if let amount { out.effects[i].amount = amount }
            }
        }
        out.ranks = []
        return out
    }

    /// The caster level rank `rank` needs.
    public func level(forRank rank: Int) -> Int { rank <= 1 ? 0 : ranks[Swift.min(rank, maxRank) - 2].level }

    private enum CodingKeys: String, CodingKey {
        case name, description, icon, school, cost, cooldown, charges, gcdCategory, gcd, castTime, channel, ticks, range, minRange, targeting,
             requirements, interruptible, pushback, castWhileMoving, projectile, effects, auras, ranks, lineOfSight, threat
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        // `cost` may be one object or a list.
        let cost: [AbilityCost]
        if let list = try? c.decodeIfPresent([AbilityCost].self, forKey: .cost) {
            cost = list
        } else {
            cost = try c.decodeIfPresent(AbilityCost.self, forKey: .cost).map { [$0] } ?? []
        }
        self.init(name: try c.value(.name, d.name), description: try c.value(.description, d.description), icon: try c.value(.icon, d.icon),
                  school: try c.value(.school, d.school), cost: cost, cooldown: try c.value(.cooldown, d.cooldown),
                  charges: try c.value(.charges, d.charges), gcdCategory: try c.value(.gcdCategory, d.gcdCategory),
                  gcd: try c.decodeIfPresent(Float.self, forKey: .gcd), castTime: try c.value(.castTime, d.castTime),
                  channel: try c.value(.channel, d.channel), ticks: try c.value(.ticks, d.ticks), range: try c.value(.range, d.range),
                  minRange: try c.value(.minRange, d.minRange), targeting: try c.value(.targeting, d.targeting),
                  requirements: try c.value(.requirements, d.requirements), interruptible: try c.value(.interruptible, d.interruptible),
                  pushback: try c.value(.pushback, d.pushback), castWhileMoving: try c.value(.castWhileMoving, d.castWhileMoving),
                  projectile: try c.decodeIfPresent(AbilityProjectile.self, forKey: .projectile), effects: try c.value(.effects, d.effects),
                  auras: try c.value(.auras, d.auras), ranks: try c.value(.ranks, d.ranks),
                  lineOfSight: try c.value(.lineOfSight, d.lineOfSight), threat: try c.value(.threat, d.threat))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults
        let d = Self()
        try c.encode(name, forKey: .name, unless: d.name, full)
        try c.encode(description, forKey: .description, unless: d.description, full)
        try c.encode(icon, forKey: .icon, unless: d.icon, full)
        try c.encode(school, forKey: .school)
        try c.encode(cost, forKey: .cost, unless: d.cost, full)
        try c.encode(cooldown, forKey: .cooldown, unless: d.cooldown, full)
        try c.encode(charges, forKey: .charges, unless: d.charges, full)
        try c.encode(gcdCategory, forKey: .gcdCategory, unless: d.gcdCategory, full)
        try c.encodeIfPresent(gcd, forKey: .gcd)
        try c.encode(castTime, forKey: .castTime)
        try c.encode(channel, forKey: .channel, unless: d.channel, full)
        try c.encode(ticks, forKey: .ticks, unless: d.ticks, full)
        try c.encode(range, forKey: .range)
        try c.encode(minRange, forKey: .minRange, unless: d.minRange, full)
        try c.encode(targeting, forKey: .targeting)
        try c.encode(requirements, forKey: .requirements, unless: d.requirements, full)
        try c.encode(interruptible, forKey: .interruptible, unless: d.interruptible, full)
        try c.encode(pushback, forKey: .pushback, unless: d.pushback, full)
        try c.encode(castWhileMoving, forKey: .castWhileMoving, unless: d.castWhileMoving, full)
        try c.encodeIfPresent(projectile, forKey: .projectile)
        try c.encode(effects, forKey: .effects)
        try c.encode(auras, forKey: .auras, unless: d.auras, full)
        try c.encode(ranks, forKey: .ranks, unless: d.ranks, full)
        try c.encode(lineOfSight, forKey: .lineOfSight, unless: d.lineOfSight, full)
        try c.encode(threat, forKey: .threat, unless: d.threat, full)
    }

    public static func decode(_ data: Data) throws -> AbilityDefinition { try AssetJSON.decoder().decode(AbilityDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// Describes a decoding error with its key path ("effects.0.type: …").
    public static func describe(_ error: Error) -> String {
        if let error = error as? DecodingError {
            switch error {
            case .typeMismatch(_, let c), .valueNotFound(_, let c), .dataCorrupted(let c):
                let path = c.codingPath.map(\.stringValue).joined(separator: ".")
                return path.isEmpty ? c.debugDescription : "\(path): \(c.debugDescription)"
            case .keyNotFound(let key, _): return "missing \(key.stringValue)"
            @unknown default: return "\(error)"
            }
        }
        return "\(error)"
    }
}

// MARK: Problems

extension AbilityDefinition {
    /// Problems with the file: impossible numbers, effects missing what they need, formulas that
    /// don't parse, auras and abilities that can't be found (`exists` says whether a path is an
    /// asset; nil skips those checks), stats or pools that aren't known (`stats`/`pools`, when given).
    public func problems(exists: ((String) -> Bool)? = nil, path: String = "") -> [String] {
        var out: [String] = []
        func check(_ ok: Bool, _ message: @autoclosure () -> String) { if !ok { out.append(message()) } }
        check(cooldown >= 0 && castTime >= 0 && channel >= 0 && range >= 0 && minRange >= 0 && pushback >= 0, "negative times or distances are treated as 0")
        check(charges >= 1, "charges must be at least 1")
        check(!(castTime > 0 && channel > 0), "both castTime and channel are set: the channel starts after the cast")
        check(channel == 0 || ticks >= 1, "a channel needs at least 1 tick")
        check(ticks == 1 || channel > 0, "ticks without a channel are ignored")
        check(minRange <= range || range == 0, "minRange (\(AbilityFormat.number(minRange))) is beyond range (\(AbilityFormat.number(range)))")
        if let gcd { check(gcd >= 0 && gcd <= 10, "gcd \(AbilityFormat.number(gcd)) s is outside 0…10") }
        check(charges == 1 || cooldown > 0, "charges without a cooldown never run out")
        check(threat >= 0, "a negative threat multiplier is treated as 0 (lower threat with a threat effect's negative percent)")
        switch targeting.type {
        case .ground: check(targeting.radius > 0 || effects.allSatisfy { $0.on == .caster || $0.type == .teleport }, "a ground ability with no radius hits nothing")
        case .cone: check(targeting.angle > 0 && targeting.angle <= 360, "a cone's angle must be in 1…360 degrees")
                    check(range > 0, "a cone needs a range (its length)")
        case .line: check(targeting.width > 0, "a line needs a width"); check(range > 0, "a line needs a range (its length)")
        case .caster, .unit, .friendlyUnit: break
        }
        if let projectile {
            check(projectile.speed >= 0, "the projectile's speed is negative")
            check(targeting.type != .caster && targeting.type != .cone && targeting.type != .line, "a projectile needs a unit or ground target")
            if let exists, !projectile.prefab.isEmpty { check(exists(projectile.prefab), "the projectile prefab '\(projectile.prefab)' isn't in the project") }
        }
        for (i, cost) in self.cost.enumerated() {
            check(!cost.pool.isEmpty, "cost \(i + 1) names no pool")
            check(cost.amount >= 0, "cost \(i + 1) is negative (use a resource effect to give resources)")
        }
        for (i, requirement) in requirements.enumerated() {
            let r = "requirement \(i + 1)"
            check(requirement.summary != "(nothing)", "\(r) checks nothing")
            check(!(requirement.pool.isEmpty && requirement.stat.isEmpty) || (requirement.min == nil && requirement.max == nil), "\(r) has min/max but no pool or stat")
            check(requirement.pool.isEmpty || requirement.stat.isEmpty, "\(r) names both a pool and a stat")
            if requirement.behindTarget || requirement.targetHealthBelow != nil || requirement.on == .target {
                check(targeting.type == .unit || targeting.type == .friendlyUnit, "\(r) reads the target, but the ability has no unit target")
            }
            if !requirement.aura.isEmpty { out += auraProblems(requirement.aura, r, exists) }
        }
        check(!effects.isEmpty, "no effects: casting it does nothing")
        for (i, effect) in effects.enumerated() { out += effectProblems(effect, "effect \(i + 1)", exists: exists, path: path) }
        var ids = Set<String>()
        for (i, aura) in auras.enumerated() {
            let label = "aura \(aura.id.isEmpty ? String(i + 1) : "'\(aura.id)'")"
            check(!aura.id.isEmpty, "\(label) has no id (effects can't apply it)")
            check(ids.insert(aura.id).inserted || aura.id.isEmpty, "two auras have the id '\(aura.id)'")
            out += aura.problems(label: label, exists: exists).map { $0 }
            for (j, effect) in aura.tick.enumerated() { out += effectProblems(effect, "\(label) tick \(j + 1)", exists: exists, path: path) }
        }
        for (i, rank) in ranks.enumerated() {
            let label = "rank \(i + 2)"
            check((rank.amounts?.count ?? 0) <= effects.count, "\(label) has \(rank.amounts?.count ?? 0) amounts for \(effects.count) effects")
            check(i == 0 || rank.level >= ranks[i - 1].level, "\(label) needs a lower level than the rank before it")
        }
        return out
    }

    private func auraProblems(_ name: String, _ label: String, _ exists: ((String) -> Bool)?) -> [String] {
        if aura(name) != nil { return [] }
        if AbilityFormat.isAuraPath(name) {
            if let exists, !exists(name) { return ["\(label): the aura file '\(name)' isn't in the project"] }
            return []
        }
        return ["\(label): no aura '\(name)' in this file (ids: \(auras.map(\.id).filter { !$0.isEmpty }.joined(separator: ", ").ifEmpty("none")); or give a .aura path)"]
    }

    private func effectProblems(_ effect: AbilityEffect, _ label: String, exists: ((String) -> Bool)?, path: String) -> [String] {
        var out: [String] = []
        func check(_ ok: Bool, _ message: @autoclosure () -> String) { if !ok { out.append("\(label) (\(effect.type.rawValue)): \(message())") } }
        if !effect.formula.isEmpty {
            do { _ = try StatFormula(effect.formula) } catch { out.append("\(label): the formula doesn't parse: \(error)") }
        }
        check(effect.chance > 0 && effect.chance <= 100, "chance must be in 1…100")
        switch effect.type {
        case .damage, .heal:
            check(effect.amount > 0 || !effect.formula.isEmpty, "no amount or formula")
        case .resource:
            check(!effect.pool.isEmpty, "no pool")
            check(effect.amount != 0 || !effect.formula.isEmpty, "no amount or formula")
        case .applyAura:
            if effect.aura.isEmpty { check(false, "no aura") } else { out += auraProblems(effect.aura, label, exists) }
            check(effect.stacks >= 1, "stacks must be at least 1")
        case .knockback:
            check(effect.distance > 0, "no distance")
            check(effect.on == .target, "knocking the caster back from itself does nothing")
        case .teleport:
            switch effect.to {
            case .aim: check(targeting.type == .ground || effect.distance > 0, "aims at the ground, but the ability isn't ground-targeted and has no distance")
            case .forward: check(effect.distance > 0, "no distance")
            case .behindTarget, .target: check(targeting.type == .unit || targeting.type == .friendlyUnit, "needs a unit target")
            }
        case .interrupt: check(effect.lockout >= 0, "negative lockout")
        case .dispel: check(effect.count >= 1, "count must be at least 1")
        case .taunt: check(effect.duration > 0, "no duration")
        case .summon:
            if let exists, !effect.prefab.isEmpty { check(exists(effect.prefab), "the prefab '\(effect.prefab)' isn't in the project") }
            check(effect.duration >= 0, "negative duration")
        case .threat:
            check(effect.amount != 0 || effect.percent != 0 || !effect.formula.isEmpty, "changes nothing: give an amount or a percent")
            check(effect.percent >= -100, "percent below -100")
        case .triggerAbility:
            check(!effect.ability.isEmpty, "no ability")
            check(effect.ability != path || path.isEmpty, "triggers itself (it would loop; stopped after 8 levels)")
            if let exists, !effect.ability.isEmpty { check(exists(effect.ability), "the ability '\(effect.ability)' isn't in the project") }
        }
        let d = AbilityEffect()
        let unused: [(Bool, String)] = [
            (effect.type != .applyAura && effect.aura != d.aura, "aura"),
            (![.resource].contains(effect.type) && effect.pool != d.pool, "pool"),
            (![.knockback, .teleport].contains(effect.type) && effect.distance != d.distance, "distance"),
            (effect.type != .summon && (effect.prefab != d.prefab || effect.pet != nil), "prefab/pet"),
            (effect.type != .triggerAbility && effect.ability != d.ability, "ability"),
            (effect.type != .dispel && effect.dispelType != d.dispelType, "dispelType"),
            (effect.type != .threat && effect.percent != d.percent, "percent"),
        ]
        for (isUnused, key) in unused where isUnused { out.append("\(label) (\(effect.type.rawValue)): `\(key)` is ignored") }
        return out
    }
}

extension AuraDefinition {
    /// Problems with the aura on its own.
    public func problems(label: String = "the aura", exists: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        func check(_ ok: Bool, _ message: @autoclosure () -> String) { if !ok { out.append("\(label): \(message())") } }
        check(duration >= 0 && period >= 0, "negative duration or period")
        check(maxStacks >= 1, "maxStacks must be at least 1")
        check(tick.isEmpty || period > 0, "tick effects but no period: they never run")
        check(period == 0 || !tick.isEmpty, "a period but no tick effects")
        check(duration == 0 || period <= duration, "the period is longer than the duration: it never ticks")
        for effect in tick where ![.damage, .heal, .resource].contains(effect.type) {
            check(false, "tick effects can be damage, heal or resource (not \(effect.type.rawValue))")
        }
        for (i, modifier) in modifiers.enumerated() { check(!modifier.stat.isEmpty, "modifier \(i + 1) names no stat") }
        check(crowdControl != .slow || !modifiers.isEmpty, "a slow with no modifiers doesn't slow (add a percent modifier on a speed stat)")
        if let exists, !icon.isEmpty { check(exists(icon), "the icon '\(icon)' isn't in the project") }
        return out
    }
}

/// Number formatting and path rules shared by the ability code and tools.
public enum AbilityFormat {
    public static func number(_ value: Float) -> String {
        value == value.rounded() && abs(value) < 1e7 ? String(Int(value)) : String(format: "%g", Double(value))
    }

    /// Whether `name` names a `.aura` file rather than an aura id in the ability's file.
    public static func isAuraPath(_ name: String) -> Bool { name.hasSuffix(".aura") || name.hasPrefix("asset:") }
}

extension String {
    fileprivate func ifEmpty(_ other: String) -> String { isEmpty ? other : self }
}
