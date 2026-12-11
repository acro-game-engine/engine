#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Components and runtime records of abilities: `Caster` (a unit's spellbook and casting
// settings), `Pet` (a summoned, owned unit), the cast in progress (`ActiveCast`), a caster's
// cooldowns (`CasterTimers`), auras on a unit (`AuraInstance`) and the combat log
// (`CombatLogEntry`). The runtime state lives in `World.abilities` (AbilityRuntime.swift), not
// in components, so it costs nothing to replicate; servers send it as events (EngineNet's
// AbilityNet.swift).

/// One ability a caster knows, at a rank.
public struct KnownAbility: Codable, Equatable, Hashable, Sendable {
    /// The `.ability` file (path relative to `Assets/`, or "asset:<id>").
    public var ability: String
    public var rank: Int

    public init(_ ability: String, rank: Int = 1) {
        self.ability = ability
        self.rank = rank
    }

    private enum CodingKeys: String, CodingKey { case ability, rank }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(try c.value(.ability, ""), rank: try c.value(.rank, 1))
    }
}

/// A unit that casts abilities: what it knows, its global cooldown, its stance, form and flags
/// (for ability requirements) and whether it is a player (crowd control on players has
/// diminishing returns). Units without one can still cast (any ability, rank 1) and take auras.
public struct Caster: Component, Equatable, Sendable {
    public static let componentName = "Caster"
    public static var fieldHints: [String: FieldHints] {
        ["abilities": FieldHints(tooltip: "The spellbook: .ability files and their ranks (empty: it may cast any ability)"),
         "globalCooldown": FieldHints(range: 0...5, step: 0.05, tooltip: "Seconds of global cooldown its abilities start (an ability's gcd overrides it)"),
         "stance": FieldHints(tooltip: "Its stance, for abilities that require one"),
         "form": FieldHints(tooltip: "Its form (cat, bear…), for abilities that require one"),
         "flags": FieldHints(tooltip: "Conditions abilities can require (stealthed, mounted…)"),
         "player": FieldHints(tooltip: "A player character: crowd control on it has diminishing returns")]
    }

    public var abilities: [KnownAbility]
    public var globalCooldown: Float
    public var stance: String
    public var form: String
    public var flags: [String]
    public var player: Bool

    public init(abilities: [KnownAbility] = [], globalCooldown: Float = 1.5, stance: String = "", form: String = "", flags: [String] = [],
                player: Bool = false) {
        self.abilities = abilities
        self.globalCooldown = globalCooldown
        self.stance = stance
        self.form = form
        self.flags = flags
        self.player = player
    }

    private enum CodingKeys: String, CodingKey { case abilities, globalCooldown, stance, form, flags, player }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(abilities: try c.value(.abilities, d.abilities), globalCooldown: try c.value(.globalCooldown, d.globalCooldown),
                  stance: try c.value(.stance, d.stance), form: try c.value(.form, d.form), flags: try c.value(.flags, d.flags),
                  player: try c.value(.player, d.player))
    }

    /// The rank it knows `ability` at (nil: not known; 1 when the spellbook is empty).
    public func rank(of ability: String) -> Int? {
        if abilities.isEmpty { return 1 }
        return abilities.first { $0.ability == ability }?.rank
    }
}

/// What a pet does.
public enum PetMode: String, Codable, CaseIterable, Sendable {
    /// Follows its owner and attacks the owner's target.
    case assist
    /// Only follows.
    case passive
    /// Stays where it is and attacks what comes into range of it.
    case stay
}

/// A summoned unit owned by another: it follows its owner and attacks the owner's target
/// (`World.abilityTarget(of:)`). A pet with a `BehaviorTreeRunner` is driven by its tree
/// instead: the runner's target is set to what the pet should attack (or its owner).
public struct Pet: Component, Equatable, Sendable {
    public static let componentName = "Pet"
    public static var fieldHints: [String: FieldHints] {
        ["owner": FieldHints(tooltip: "The unit it belongs to"),
         "remaining": FieldHints(range: 0...3600, step: 1, tooltip: "Seconds until it disappears (0: until it dies)")]
    }

    public var owner: EntityRef
    public var settings: PetSettings
    /// Seconds left (0: no limit).
    public var remaining: Float

    public init(owner: EntityRef = .none, settings: PetSettings = PetSettings(), remaining: Float = 0) {
        self.owner = owner
        self.settings = settings
        self.remaining = remaining
    }

    private enum CodingKeys: String, CodingKey { case owner, settings, remaining }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(owner: try c.value(.owner, .none), settings: try c.value(.settings, PetSettings()), remaining: try c.value(.remaining, 0))
    }
}

/// A cast or channel in progress (a cast bar).
public struct ActiveCast: Codable, Equatable, Sendable {
    public var id: Int
    /// The ability's key (its path).
    public var ability: String
    public var name: String
    public var rank: Int
    public var target: Entity?
    public var aim: Vec3?
    /// Seconds cast so far (pushback takes some back).
    public var elapsed: Float
    public var duration: Float
    public var channeled: Bool
    public var ticks: Int
    public var ticksDone: Int
    public var pushbacks: Int
    public var interruptible: Bool
    public var school: String
    public var castWhileMoving: Bool
    /// Started by client-side prediction and not confirmed by the server yet.
    public var predicted: Bool

    public init(id: Int, ability: String, name: String, rank: Int = 1, target: Entity? = nil, aim: Vec3? = nil, elapsed: Float = 0, duration: Float,
                channeled: Bool = false, ticks: Int = 0, ticksDone: Int = 0, pushbacks: Int = 0, interruptible: Bool = true, school: String = "",
                castWhileMoving: Bool = false, predicted: Bool = false) {
        self.id = id
        self.ability = ability
        self.name = name
        self.rank = rank
        self.target = target
        self.aim = aim
        self.elapsed = elapsed
        self.duration = duration
        self.channeled = channeled
        self.ticks = ticks
        self.ticksDone = ticksDone
        self.pushbacks = pushbacks
        self.interruptible = interruptible
        self.school = school
        self.castWhileMoving = castWhileMoving
        self.predicted = predicted
    }

    /// How full the cast bar is, 0…1 (a channel's bar empties: show 1 - progress).
    public var progress: Float { duration > 0 ? Swift.min(Swift.max(elapsed / duration, 0), 1) : 1 }
    public var remaining: Float { Swift.max(duration - elapsed, 0) }
}

/// A caster's cooldowns, charges, global cooldowns and school lockouts, in seconds left.
public struct CasterTimers: Codable, Equatable, Sendable {
    /// Ability → seconds until it is ready.
    public var cooldowns: [String: Float] = [:]
    /// Ability → the cooldown's full length (for sweeps on buttons).
    public var cooldownDurations: [String: Float] = [:]
    /// Ability → charges left (only abilities with more than one charge).
    public var charges: [String: Int] = [:]
    /// GCD category → seconds left, and its full length.
    public var gcd: [String: Float] = [:]
    public var gcdDurations: [String: Float] = [:]
    /// School → seconds it is locked out (interrupted).
    public var lockouts: [String: Float] = [:]
    public var cast: ActiveCast?
    /// The unit it last cast a hostile ability at (pets attack it).
    public var target: Entity?
    var lastPosition: Vec3?

    public init() {}
}

/// An aura on a unit.
public struct AuraInstance: Codable, Equatable, Sendable {
    public var id: Int
    /// The aura's key: "<ability path>#<aura id>" for an aura in an ability file, or a `.aura` path.
    public var key: String
    public var name: String
    public var caster: Entity?
    /// The ability that applied it.
    public var ability: String
    public var rank: Int
    /// Its full duration after diminishing returns (0: until removed).
    public var duration: Float
    public var remaining: Float
    public var stacks: Int
    /// Seconds since the last tick.
    public var sinceTick: Float
    /// Tick amounts per tick effect, taken when it landed (before stacks).
    public var tickAmounts: [Float]
    public var definition: AuraDefinition
    public var school: String

    public init(id: Int, key: String, name: String, caster: Entity? = nil, ability: String = "", rank: Int = 1, duration: Float, remaining: Float,
                stacks: Int = 1, sinceTick: Float = 0, tickAmounts: [Float] = [], definition: AuraDefinition, school: String = "") {
        self.id = id
        self.key = key
        self.name = name
        self.caster = caster
        self.ability = ability
        self.rank = rank
        self.duration = duration
        self.remaining = remaining
        self.stacks = stacks
        self.sinceTick = sinceTick
        self.tickAmounts = tickAmounts
        self.definition = definition
        self.school = school
    }

    public var harmful: Bool { definition.harmful }
    public var crowdControl: CrowdControl? { definition.crowdControl }
    /// The source of its stat modifiers on the unit.
    public var modifierSource: String { "aura:\(key)@\(id)" }
}

/// Diminishing returns of one crowd-control category on one unit.
public struct DiminishingReturns: Codable, Equatable, Sendable {
    /// Applications in the current window.
    public var applications: Int
    /// Seconds until the window resets.
    public var resetIn: Float

    /// The duration multiplier of the next application: 1, 0.5, 0.25, then 0 (immune).
    public var nextMultiplier: Float { DiminishingReturns.multipliers[Swift.min(applications, DiminishingReturns.multipliers.count - 1)] }
    public static let multipliers: [Float] = [1, 0.5, 0.25, 0]
}

/// What happened, for the combat log.
public enum CombatLogKind: String, Codable, CaseIterable, Sendable {
    case castStart, castSuccess, castFailed, castInterrupted, castCancelled, channelTick, projectileLaunched
    case damage, heal, periodicDamage, periodicHeal, resource, miss
    case auraApplied, auraRefreshed, auraRemoved, auraExpired, auraDispelled, auraImmune
    case knockback, teleport, interrupt, dispel, taunt, summon, unsummon, triggered, cooldown, death
    // Targeting, threat and combat state (ACRO_NEEDS 9). New kinds go at the end: the wire sends the index.
    case threat, enterCombat, leaveCombat
}

/// One combat log line. Every effect writes one (`World.abilities.log`).
public struct CombatLogEntry: Codable, Equatable, Sendable {
    public var sequence: Int
    /// `World.abilities.time` when it happened.
    public var time: Double
    public var kind: CombatLogKind
    public var source: Entity?
    public var target: Entity?
    /// The ability's key and display name.
    public var ability: String
    public var name: String
    /// The aura's key, display name and id on the unit (aura events, periodic effects).
    public var aura: String
    public var auraName: String
    public var auraID: Int
    /// Damage dealt, healing done, resource gained, distance moved, seconds (cooldown, taunt, lockout).
    public var amount: Float
    /// Overkill or overhealing.
    public var overflow: Float
    public var school: String
    public var stacks: Int
    public var duration: Float
    public var castID: Int
    /// Why a cast failed or ended, an aura was removed, an effect missed; the pool for resource
    /// events; the category for crowd control.
    public var reason: String
    public var killed: Bool

    public init(sequence: Int = 0, time: Double = 0, kind: CombatLogKind, source: Entity? = nil, target: Entity? = nil, ability: String = "",
                name: String = "", aura: String = "", auraName: String = "", auraID: Int = 0, amount: Float = 0, overflow: Float = 0, school: String = "",
                stacks: Int = 0, duration: Float = 0, castID: Int = 0, reason: String = "", killed: Bool = false) {
        self.sequence = sequence
        self.time = time
        self.kind = kind
        self.source = source
        self.target = target
        self.ability = ability
        self.name = name
        self.aura = aura
        self.auraName = auraName
        self.auraID = auraID
        self.amount = amount
        self.overflow = overflow
        self.school = school
        self.stacks = stacks
        self.duration = duration
        self.castID = castID
        self.reason = reason
        self.killed = killed
    }
}

/// Why a cast can't start (or stopped).
public enum CastFailure: String, Codable, CaseIterable, Sendable, Error {
    case unknownAbility, notKnown, rankTooHigh, dead, alreadyCasting, onCooldown, onGlobalCooldown, noCharges, notEnoughResource
    case noTarget, invalidTarget, targetDead, outOfRange, tooClose, requirementNotMet, lockedOut, stunned, silenced, incapacitated
    case lineOfSight
    /// The target is a read-only copy of a unit another zone server owns (`ZoneMirror`, ACRO_NEEDS 16).
    case otherZone

    public var message: String {
        switch self {
        case .unknownAbility: return "That ability doesn't exist"
        case .notKnown: return "You don't know that ability"
        case .rankTooHigh: return "Your level is too low for that rank"
        case .dead: return "You are dead"
        case .alreadyCasting: return "Already casting"
        case .onCooldown: return "Not ready yet"
        case .onGlobalCooldown: return "Not ready yet (global cooldown)"
        case .noCharges: return "No charges left"
        case .notEnoughResource: return "Not enough resources"
        case .noTarget: return "No target"
        case .invalidTarget: return "Invalid target"
        case .targetDead: return "The target is dead"
        case .outOfRange: return "Out of range"
        case .tooClose: return "Too close"
        case .requirementNotMet: return "Requirement not met"
        case .lockedOut: return "That school is locked out"
        case .stunned: return "Can't do that while stunned"
        case .silenced: return "Can't do that while silenced"
        case .incapacitated: return "Can't do that right now"
        case .lineOfSight: return "Target not in line of sight"
        case .otherZone: return "That target is across the zone border; move closer"
        }
    }
}

/// What `World.cast` did.
public struct CastResult: Equatable, Sendable {
    public var failure: CastFailure?
    /// More detail on a failure ("needs 25 mana", the requirement's message).
    public var message: String
    /// The cast's id (0 on failure).
    public var castID: Int
    /// Its cast time or channel (0: it went off at once).
    public var castTime: Float
    public var gcd: Float
    public var gcdCategory: String

    public var succeeded: Bool { failure == nil }

    public static func failed(_ failure: CastFailure, _ message: String = "") -> CastResult {
        CastResult(failure: failure, message: message.isEmpty ? failure.message : message, castID: 0, castTime: 0, gcd: 0, gcdCategory: "")
    }
}
