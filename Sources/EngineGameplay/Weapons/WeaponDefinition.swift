#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The `.weapon` file format (Roadmap 6B): how a gun, bow or launcher fires (semi, burst, auto,
// charge), how fast, how it kicks (a recoil pattern) and scatters (spread that blooms and
// recovers), what it shoots (hitscan rays or physics projectiles with continuous collision), its
// ammo and reloads, the damage it deals through `World.applyDamage`, and the hooks the play-mode
// weapon system (EngineKit, Gameplay/WeaponSystem.swift) turns into effects: muzzle, tracer and
// impact VFX, fire / reload / empty sounds, and an IK aim node on the wielder's Animator.
// Every key is optional; files list only what differs from the defaults.
//
// ```json
// {
//   "name": "Assault Rifle",
//   "fireMode": "auto",
//   "fireRate": 600,
//   "damage": {"amount": 22, "falloffStart": 30, "falloffEnd": 60, "falloffMin": 0.6},
//   "recoil": {"pattern": [[1.2, 0], [1.1, 0.2], [1.0, -0.3]], "horizontal": 0.25, "recovery": 9},
//   "spread": {"base": 0.4, "perShot": 0.25, "max": 3, "recovery": 6},
//   "ammo": {"magazine": 30, "item": "rifleRounds", "reloadTime": 2.1},
//   "effects": {"muzzle": "VFX/MuzzleFlash.vfx", "fire": "Sounds/Rifle.sfx", "impact": "VFX/Sparks.vfx"},
//   "aim": {"ik": "Aim", "bones": ["spine", "chest", "upperArm.R"]}
// }
// ```
//
// The runtime (cooldowns, bursts, charging, reloads, recoil and spread, deterministic from a
// seed) is in WeaponRuntime.swift, the world API (triggers, hits, projectiles) in WeaponWorld.swift.

/// How holding the trigger fires.
public enum WeaponFireMode: String, Codable, CaseIterable, Sendable {
    /// One shot per press (at most `fireRate`).
    case semi
    /// `burst.count` shots per press, `burst.interval` apart.
    case burst
    /// Fires at `fireRate` while held.
    case auto
    /// Charges while held and fires on release (`charge.time` to full); a release before
    /// `charge.minimum` fires nothing.
    case charge
}

/// What a shot is.
public enum WeaponDelivery: String, Codable, CaseIterable, Sendable {
    /// An instant ray (`range` long) against hurtboxes and world geometry.
    case hitscan
    /// A physics body flying at `projectile.speed` with gravity, swept with continuous collision.
    case projectile
}

/// How rounds go back in.
public enum WeaponReloadStyle: String, Codable, CaseIterable, Sendable {
    /// The whole magazine in `reloadTime`.
    case magazine
    /// One round every `reloadTime` (shotgun shells); firing stops the reload.
    case single
}

/// What one shot (each pellet) deals.
public struct WeaponDamage: Codable, Equatable, Sendable {
    public var amount: Float
    /// A damage type (`World.combat.damageType`): its VFX, sound, hit stop and the victim's resistance.
    public var type: String
    public var knockback: Float
    /// Damage is full up to `falloffStart` meters, then falls linearly to `falloffMin` times at
    /// `falloffEnd` (0: no falloff).
    public var falloffStart: Float
    public var falloffEnd: Float
    public var falloffMin: Float

    public init(amount: Float = 20, type: String = "physical", knockback: Float = 2, falloffStart: Float = 0, falloffEnd: Float = 0,
                falloffMin: Float = 0.5) {
        self.amount = amount
        self.type = type
        self.knockback = knockback
        self.falloffStart = falloffStart
        self.falloffEnd = falloffEnd
        self.falloffMin = falloffMin
    }

    /// The multiplier at `distance` meters.
    public func falloff(at distance: Float) -> Float {
        guard falloffEnd > falloffStart, distance > falloffStart else { return 1 }
        let t = Swift.min((distance - falloffStart) / (falloffEnd - falloffStart), 1)
        return 1 + (falloffMin - 1) * t
    }

    private enum CodingKeys: String, CodingKey { case amount, type, knockback, falloffStart, falloffEnd, falloffMin }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(amount: try c.value(.amount, d.amount), type: try c.value(.type, d.type), knockback: try c.value(.knockback, d.knockback),
                  falloffStart: try c.value(.falloffStart, d.falloffStart), falloffEnd: try c.value(.falloffEnd, d.falloffEnd),
                  falloffMin: try c.value(.falloffMin, d.falloffMin))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(amount, forKey: .amount)
        try c.encode(type, forKey: .type, unless: d.type, full)
        try c.encode(knockback, forKey: .knockback, unless: d.knockback, full)
        try c.encode(falloffStart, forKey: .falloffStart, unless: d.falloffStart, full)
        try c.encode(falloffEnd, forKey: .falloffEnd, unless: d.falloffEnd, full)
        try c.encode(falloffMin, forKey: .falloffMin, unless: d.falloffMin, full)
    }
}

/// How the aim kicks with each shot. Angles in degrees: x is up (pitch), y is right (yaw).
public struct WeaponRecoil: Codable, Equatable, Sendable {
    /// The kick of the 1st, 2nd, 3rd… shot of a string ([up, right] degrees); past the end the
    /// last `loop` entries repeat (0: the last one). Empty: only `vertical` and `horizontal`.
    public var pattern: [Vec2]
    /// Entries at the end of `pattern` that repeat once it runs out (0: the last one).
    public var loop: Int
    /// Up-kick added to every shot (degrees).
    public var vertical: Float
    /// Random sideways kick added to every shot, ± degrees (seeded: the same seed kicks the same).
    public var horizontal: Float
    /// Degrees per second the aim settles back once `recoveryDelay` passed without a shot.
    public var recovery: Float
    public var recoveryDelay: Float
    /// A string of shots ends (the pattern starts over) after this long without firing.
    public var resetTime: Float
    /// Multiplies the whole kick.
    public var scale: Float

    public init(pattern: [Vec2] = [], loop: Int = 0, vertical: Float = 0.6, horizontal: Float = 0.15, recovery: Float = 10,
                recoveryDelay: Float = 0.12, resetTime: Float = 0.35, scale: Float = 1) {
        self.pattern = pattern
        self.loop = loop
        self.vertical = vertical
        self.horizontal = horizontal
        self.recovery = recovery
        self.recoveryDelay = recoveryDelay
        self.resetTime = resetTime
        self.scale = scale
    }

    /// The pattern's kick for the shot numbered `index` (0-based) in a string.
    public func patternKick(_ index: Int) -> Vec2 {
        guard !pattern.isEmpty else { return .zero }
        if index < pattern.count { return pattern[index] }
        let loop = Swift.min(Swift.max(self.loop, 1), pattern.count)
        return pattern[pattern.count - loop + (index - pattern.count) % loop]
    }

    private enum CodingKeys: String, CodingKey { case pattern, loop, vertical, horizontal, recovery, recoveryDelay, resetTime, scale }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(pattern: try c.value(.pattern, d.pattern), loop: try c.value(.loop, d.loop), vertical: try c.value(.vertical, d.vertical),
                  horizontal: try c.value(.horizontal, d.horizontal), recovery: try c.value(.recovery, d.recovery),
                  recoveryDelay: try c.value(.recoveryDelay, d.recoveryDelay), resetTime: try c.value(.resetTime, d.resetTime),
                  scale: try c.value(.scale, d.scale))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(pattern, forKey: .pattern, unless: d.pattern, full)
        try c.encode(loop, forKey: .loop, unless: d.loop, full)
        try c.encode(vertical, forKey: .vertical, unless: d.vertical, full)
        try c.encode(horizontal, forKey: .horizontal, unless: d.horizontal, full)
        try c.encode(recovery, forKey: .recovery, unless: d.recovery, full)
        try c.encode(recoveryDelay, forKey: .recoveryDelay, unless: d.recoveryDelay, full)
        try c.encode(resetTime, forKey: .resetTime, unless: d.resetTime, full)
        try c.encode(scale, forKey: .scale, unless: d.scale, full)
    }
}

/// How shots scatter around the aim: a cone (half angle in degrees) that grows with each shot
/// and shrinks back. Each pellet lands at a seeded random point in it, or at `pattern`'s offsets.
public struct WeaponSpread: Codable, Equatable, Sendable {
    /// The cone at rest (degrees).
    public var base: Float
    /// Added by each shot.
    public var perShot: Float
    /// The widest it gets.
    public var max: Float
    /// Degrees per second it shrinks back toward `base`.
    public var recovery: Float
    /// Multipliers while aiming down sights and while moving.
    public var aiming: Float
    public var moving: Float
    /// Fixed pellet offsets ([up, right] degrees, scaled by the cone over `base`): a shotgun's
    /// pattern. Pellets past its end land at random.
    public var pattern: [Vec2]

    public init(base: Float = 0.5, perShot: Float = 0.3, max: Float = 4, recovery: Float = 6, aiming: Float = 0.5, moving: Float = 1.5,
                pattern: [Vec2] = []) {
        self.base = base
        self.perShot = perShot
        self.max = max
        self.recovery = recovery
        self.aiming = aiming
        self.moving = moving
        self.pattern = pattern
    }

    private enum CodingKeys: String, CodingKey { case base, perShot, max, recovery, aiming, moving, pattern }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(base: try c.value(.base, d.base), perShot: try c.value(.perShot, d.perShot), max: try c.value(.max, d.max),
                  recovery: try c.value(.recovery, d.recovery), aiming: try c.value(.aiming, d.aiming), moving: try c.value(.moving, d.moving),
                  pattern: try c.value(.pattern, d.pattern))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(base, forKey: .base)
        try c.encode(perShot, forKey: .perShot, unless: d.perShot, full)
        try c.encode(max, forKey: .max, unless: d.max, full)
        try c.encode(recovery, forKey: .recovery, unless: d.recovery, full)
        try c.encode(aiming, forKey: .aiming, unless: d.aiming, full)
        try c.encode(moving, forKey: .moving, unless: d.moving, full)
        try c.encode(pattern, forKey: .pattern, unless: d.pattern, full)
    }
}

/// A projectile weapon's round: a dynamic physics body (a sphere) with continuous collision, so
/// fast rounds can't pass through thin walls; without physics it flies on its own with the same
/// ballistics and stops at what the world's trace finds.
public struct WeaponProjectileSettings: Codable, Equatable, Sendable {
    /// Muzzle speed, m/s.
    public var speed: Float
    /// Times world gravity (0: flies straight).
    public var gravity: Float
    /// The sphere's radius (m).
    public var radius: Float
    public var mass: Float
    /// Seconds before it disappears without hitting anything.
    public var lifetime: Float
    /// A prefab (or `.vfx`) drawn on the round.
    public var prefab: String
    /// Damage everything within this many meters of the impact (0: only what it hit), less with distance.
    public var explosionRadius: Float
    /// Sweep it with continuous collision (`RigidBody.continuous`).
    public var continuous: Bool

    public init(speed: Float = 80, gravity: Float = 1, radius: Float = 0.03, mass: Float = 0.05, lifetime: Float = 5, prefab: String = "",
                explosionRadius: Float = 0, continuous: Bool = true) {
        self.speed = speed
        self.gravity = gravity
        self.radius = radius
        self.mass = mass
        self.lifetime = lifetime
        self.prefab = prefab
        self.explosionRadius = explosionRadius
        self.continuous = continuous
    }

    private enum CodingKeys: String, CodingKey { case speed, gravity, radius, mass, lifetime, prefab, explosionRadius, continuous }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(speed: try c.value(.speed, d.speed), gravity: try c.value(.gravity, d.gravity), radius: try c.value(.radius, d.radius),
                  mass: try c.value(.mass, d.mass), lifetime: try c.value(.lifetime, d.lifetime), prefab: try c.value(.prefab, d.prefab),
                  explosionRadius: try c.value(.explosionRadius, d.explosionRadius), continuous: try c.value(.continuous, d.continuous))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(speed, forKey: .speed)
        try c.encode(gravity, forKey: .gravity, unless: d.gravity, full)
        try c.encode(radius, forKey: .radius, unless: d.radius, full)
        try c.encode(mass, forKey: .mass, unless: d.mass, full)
        try c.encode(lifetime, forKey: .lifetime, unless: d.lifetime, full)
        try c.encode(prefab, forKey: .prefab, unless: d.prefab, full)
        try c.encode(explosionRadius, forKey: .explosionRadius, unless: d.explosionRadius, full)
        try c.encode(continuous, forKey: .continuous, unless: d.continuous, full)
    }
}

/// Ammo and reloading.
public struct WeaponAmmo: Codable, Equatable, Sendable {
    /// Rounds a magazine holds (0: no magazine: every shot comes straight from the reserve).
    public var magazine: Int
    /// Rounds each shot uses.
    public var perShot: Int
    /// An inventory item that is the reserve (rounds, arrows, shells): reloads take it from the
    /// wielder's bags. Empty: the `Weapon` component's `reserve` count (-1: endless).
    public var item: String
    public var reloadTime: Float
    public var reloadStyle: WeaponReloadStyle
    /// Reload by itself when the magazine runs dry and the trigger is pressed.
    public var autoReload: Bool
    /// A weapon is first drawn with a full magazine.
    public var startLoaded: Bool

    public init(magazine: Int = 12, perShot: Int = 1, item: String = "", reloadTime: Float = 1.6, reloadStyle: WeaponReloadStyle = .magazine,
                autoReload: Bool = true, startLoaded: Bool = true) {
        self.magazine = magazine
        self.perShot = perShot
        self.item = item
        self.reloadTime = reloadTime
        self.reloadStyle = reloadStyle
        self.autoReload = autoReload
        self.startLoaded = startLoaded
    }

    private enum CodingKeys: String, CodingKey { case magazine, perShot, item, reloadTime, reloadStyle, autoReload, startLoaded }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(magazine: try c.value(.magazine, d.magazine), perShot: try c.value(.perShot, d.perShot), item: try c.value(.item, d.item),
                  reloadTime: try c.value(.reloadTime, d.reloadTime), reloadStyle: try c.value(.reloadStyle, d.reloadStyle),
                  autoReload: try c.value(.autoReload, d.autoReload), startLoaded: try c.value(.startLoaded, d.startLoaded))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(magazine, forKey: .magazine)
        try c.encode(perShot, forKey: .perShot, unless: d.perShot, full)
        try c.encode(item, forKey: .item, unless: d.item, full)
        try c.encode(reloadTime, forKey: .reloadTime, unless: d.reloadTime, full)
        try c.encode(reloadStyle, forKey: .reloadStyle, unless: d.reloadStyle, full)
        try c.encode(autoReload, forKey: .autoReload, unless: d.autoReload, full)
        try c.encode(startLoaded, forKey: .startLoaded, unless: d.startLoaded, full)
    }
}

/// Burst fire.
public struct WeaponBurst: Codable, Equatable, Sendable {
    public var count: Int
    /// Seconds between the rounds of a burst (`fireRate` spaces the bursts).
    public var interval: Float

    public init(count: Int = 3, interval: Float = 0.07) {
        self.count = count
        self.interval = interval
    }

    private enum CodingKeys: String, CodingKey { case count, interval }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(count: try c.value(.count, d.count), interval: try c.value(.interval, d.interval))
    }
}

/// Charge fire (bows, rail guns).
public struct WeaponCharge: Codable, Equatable, Sendable {
    /// Seconds to full charge.
    public var time: Float
    /// The least charge (0…1) a release fires at.
    public var minimum: Float
    /// Damage at full charge, times `damage.amount` (linear from 1 at no charge).
    public var damage: Float
    /// Projectile speed at no charge, times `projectile.speed` (linear to 1 at full).
    public var minSpeed: Float

    public init(time: Float = 1, minimum: Float = 0.2, damage: Float = 2, minSpeed: Float = 0.4) {
        self.time = time
        self.minimum = minimum
        self.damage = damage
        self.minSpeed = minSpeed
    }

    private enum CodingKeys: String, CodingKey { case time, minimum, damage, minSpeed }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(time: try c.value(.time, d.time), minimum: try c.value(.minimum, d.minimum), damage: try c.value(.damage, d.damage),
                  minSpeed: try c.value(.minSpeed, d.minSpeed))
    }
}

/// Effects the weapon system plays: VFX are `.vfx` files or prefabs, sounds `.sfx` or audio files.
public struct WeaponEffects: Codable, Equatable, Sendable {
    /// At the muzzle when a shot fires (the shooter's own client plays it at once: predicted).
    public var muzzle: String
    /// From the muzzle along each hitscan pellet, toward what it hit.
    public var tracer: String
    /// Where a shot hits world geometry (hits on units get their damage type's effects).
    public var impact: String
    public var fire: String
    public var reload: String
    /// A trigger pull with nothing to fire.
    public var empty: String
    /// While charging.
    public var charge: String
    /// The entity (a bone or a part of the weapon's visual) shots and muzzle effects come from,
    /// by name under the wielder; not found: the aim's origin.
    public var muzzleBone: String
    /// Seconds a spawned VFX lives.
    public var lifetime: Float

    public init(muzzle: String = "", tracer: String = "", impact: String = "", fire: String = "", reload: String = "", empty: String = "",
                charge: String = "", muzzleBone: String = "Muzzle", lifetime: Float = 1) {
        self.muzzle = muzzle
        self.tracer = tracer
        self.impact = impact
        self.fire = fire
        self.reload = reload
        self.empty = empty
        self.charge = charge
        self.muzzleBone = muzzleBone
        self.lifetime = lifetime
    }

    /// Every asset it names, by key.
    public var assets: [(key: String, path: String)] {
        [("muzzle", muzzle), ("tracer", tracer), ("impact", impact), ("fire", fire), ("reload", reload), ("empty", empty), ("charge", charge)]
            .filter { !$0.1.isEmpty }
    }

    private enum CodingKeys: String, CodingKey { case muzzle, tracer, impact, fire, reload, empty, charge, muzzleBone, lifetime }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(muzzle: try c.value(.muzzle, d.muzzle), tracer: try c.value(.tracer, d.tracer), impact: try c.value(.impact, d.impact),
                  fire: try c.value(.fire, d.fire), reload: try c.value(.reload, d.reload), empty: try c.value(.empty, d.empty),
                  charge: try c.value(.charge, d.charge), muzzleBone: try c.value(.muzzleBone, d.muzzleBone),
                  lifetime: try c.value(.lifetime, d.lifetime))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(muzzle, forKey: .muzzle, unless: d.muzzle, full)
        try c.encode(tracer, forKey: .tracer, unless: d.tracer, full)
        try c.encode(impact, forKey: .impact, unless: d.impact, full)
        try c.encode(fire, forKey: .fire, unless: d.fire, full)
        try c.encode(reload, forKey: .reload, unless: d.reload, full)
        try c.encode(empty, forKey: .empty, unless: d.empty, full)
        try c.encode(charge, forKey: .charge, unless: d.charge, full)
        try c.encode(muzzleBone, forKey: .muzzleBone, unless: d.muzzleBone, full)
        try c.encode(lifetime, forKey: .lifetime, unless: d.lifetime, full)
    }
}

/// Aiming: an IK node on the wielder's `Animator` points the arms and chest at what it aims at.
public struct WeaponAim: Codable, Equatable, Sendable {
    /// The `aim` IK node's name (empty: no IK). The weapon system sets its target every frame.
    public var ik: String
    /// The chain for the node when the Animator has none of that name (spine up to the hand);
    /// empty: only an existing node is driven.
    public var bones: [String]
    /// The node's weight while the weapon is held.
    public var weight: Float
    /// Meters in front of the aim's origin the IK target goes when nothing is hit.
    public var distance: Float

    public init(ik: String = "Aim", bones: [String] = [], weight: Float = 1, distance: Float = 20) {
        self.ik = ik
        self.bones = bones
        self.weight = weight
        self.distance = distance
    }

    private enum CodingKeys: String, CodingKey { case ik, bones, weight, distance }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(ik: try c.value(.ik, d.ik), bones: try c.value(.bones, d.bones), weight: try c.value(.weight, d.weight),
                  distance: try c.value(.distance, d.distance))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(ik, forKey: .ik, unless: d.ik, full)
        try c.encode(bones, forKey: .bones, unless: d.bones, full)
        try c.encode(weight, forKey: .weight, unless: d.weight, full)
        try c.encode(distance, forKey: .distance, unless: d.distance, full)
    }
}

/// A `.weapon` file (see the notes at the top of WeaponDefinition.swift).
public struct WeaponDefinition: Codable, Equatable, Sendable {
    public var name: String
    public var description: String
    public var icon: String
    public var fireMode: WeaponFireMode
    /// Rounds per minute (semi: the fastest it can be pressed; burst: between bursts).
    public var fireRate: Float
    public var burst: WeaponBurst
    public var charge: WeaponCharge
    public var delivery: WeaponDelivery
    /// Rays (or projectiles) per shot: a shotgun's pellets.
    public var pellets: Int
    /// Hitscan reach (m); projectiles go until `projectile.lifetime`.
    public var range: Float
    public var damage: WeaponDamage
    public var recoil: WeaponRecoil
    public var spread: WeaponSpread
    public var projectile: WeaponProjectileSettings
    public var ammo: WeaponAmmo
    public var effects: WeaponEffects
    public var aim: WeaponAim
    /// Seed of its random kicks and spread (each wielder mixes in its own; 0: the wielder's alone).
    public var seed: UInt64

    public init(name: String = "", description: String = "", icon: String = "", fireMode: WeaponFireMode = .semi, fireRate: Float = 300,
                burst: WeaponBurst = WeaponBurst(), charge: WeaponCharge = WeaponCharge(), delivery: WeaponDelivery = .hitscan, pellets: Int = 1,
                range: Float = 150, damage: WeaponDamage = WeaponDamage(), recoil: WeaponRecoil = WeaponRecoil(), spread: WeaponSpread = WeaponSpread(),
                projectile: WeaponProjectileSettings = WeaponProjectileSettings(), ammo: WeaponAmmo = WeaponAmmo(),
                effects: WeaponEffects = WeaponEffects(), aim: WeaponAim = WeaponAim(), seed: UInt64 = 0) {
        self.name = name
        self.description = description
        self.icon = icon
        self.fireMode = fireMode
        self.fireRate = fireRate
        self.burst = burst
        self.charge = charge
        self.delivery = delivery
        self.pellets = pellets
        self.range = range
        self.damage = damage
        self.recoil = recoil
        self.spread = spread
        self.projectile = projectile
        self.ammo = ammo
        self.effects = effects
        self.aim = aim
        self.seed = seed
    }

    /// Seconds between shots (bursts: between bursts).
    public var shotInterval: Float { fireRate > 0 ? 60 / fireRate : 0 }
    /// The name shown to players ("Weapon" when it has none).
    public var displayName: String { name.isEmpty ? "Weapon" : name }

    private enum CodingKeys: String, CodingKey {
        case name, description, icon, fireMode, fireRate, burst, charge, delivery, pellets, range, damage, recoil, spread, projectile, ammo, effects, aim, seed
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(name: try c.value(.name, d.name), description: try c.value(.description, d.description), icon: try c.value(.icon, d.icon),
                  fireMode: try c.value(.fireMode, d.fireMode), fireRate: try c.value(.fireRate, d.fireRate), burst: try c.value(.burst, d.burst),
                  charge: try c.value(.charge, d.charge), delivery: try c.value(.delivery, d.delivery), pellets: try c.value(.pellets, d.pellets),
                  range: try c.value(.range, d.range), damage: try c.value(.damage, d.damage), recoil: try c.value(.recoil, d.recoil),
                  spread: try c.value(.spread, d.spread), projectile: try c.value(.projectile, d.projectile), ammo: try c.value(.ammo, d.ammo),
                  effects: try c.value(.effects, d.effects), aim: try c.value(.aim, d.aim), seed: try c.value(.seed, d.seed))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let full = encoder.writesAbilityDefaults, d = Self()
        try c.encode(name, forKey: .name, unless: d.name, full)
        try c.encode(description, forKey: .description, unless: d.description, full)
        try c.encode(icon, forKey: .icon, unless: d.icon, full)
        try c.encode(fireMode, forKey: .fireMode)
        try c.encode(fireRate, forKey: .fireRate)
        if full || fireMode == .burst || burst != d.burst { try c.encode(burst, forKey: .burst) }
        if full || fireMode == .charge || charge != d.charge { try c.encode(charge, forKey: .charge) }
        try c.encode(delivery, forKey: .delivery)
        try c.encode(pellets, forKey: .pellets, unless: d.pellets, full)
        try c.encode(range, forKey: .range, unless: d.range, full)
        try c.encode(damage, forKey: .damage)
        try c.encode(recoil, forKey: .recoil, unless: d.recoil, full)
        try c.encode(spread, forKey: .spread, unless: d.spread, full)
        if full || delivery == .projectile || projectile != d.projectile { try c.encode(projectile, forKey: .projectile) }
        try c.encode(ammo, forKey: .ammo)
        try c.encode(effects, forKey: .effects, unless: d.effects, full)
        try c.encode(aim, forKey: .aim, unless: d.aim, full)
        try c.encode(seed, forKey: .seed, unless: d.seed, full)
    }

    public static func decode(_ data: Data) throws -> WeaponDefinition { try AssetJSON.decoder().decode(WeaponDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }
    /// Every key written, defaults included (forms, `weapon.get`).
    public func fullJSON() throws -> JSONValue { try AbilityFormat.fullJSON(self) }

    // MARK: Problems

    /// Problems with the file: impossible numbers, settings for another fire mode or delivery,
    /// assets that aren't in the project (`exists` says whether a path is an asset; nil skips
    /// those checks) or are the wrong kind, an ammo item the item catalog lacks (`itemExists`).
    public func problems(exists: ((String) -> Bool)? = nil, itemExists: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        func check(_ ok: Bool, _ message: @autoclosure () -> String) { if !ok { out.append(message()) } }
        func finite(_ v: Float) -> Bool { v.isFinite }
        check(fireRate > 0 && finite(fireRate), "fireRate \(fireRate) must be above 0 (rounds per minute)")
        check(fireRate <= 6000, "fireRate \(fireRate) is above 6000 rounds per minute (one a frame at 100 fps)")
        check(pellets >= 1 && pellets <= 64, "pellets \(pellets) must be 1…64")
        check(range > 0 && finite(range), "range \(range) must be above 0")
        check(finite(damage.amount), "damage.amount isn't a number")
        check(!damage.type.isEmpty, "damage.type is empty (use physical)")
        if damage.falloffEnd > 0 {
            check(damage.falloffEnd > damage.falloffStart, "damage.falloffEnd \(damage.falloffEnd) must be beyond falloffStart \(damage.falloffStart)")
            check(damage.falloffMin >= 0 && damage.falloffMin <= 1, "damage.falloffMin \(damage.falloffMin) must be 0…1")
        }
        if fireMode == .burst {
            check(burst.count >= 2, "a burst of \(burst.count) round(s): use semi, or 2 or more")
            check(burst.interval > 0, "burst.interval must be above 0")
            check(Float(burst.count - 1) * burst.interval <= shotInterval + 1e-4 || shotInterval == 0,
                  "a burst takes \(Float(burst.count - 1) * burst.interval) s, longer than the \(shotInterval) s fireRate allows between bursts")
        }
        if fireMode == .charge {
            check(charge.time > 0, "charge.time must be above 0")
            check(charge.minimum >= 0 && charge.minimum <= 1, "charge.minimum \(charge.minimum) must be 0…1")
            check(charge.damage > 0, "charge.damage must be above 0")
            check(charge.minSpeed > 0 && charge.minSpeed <= 1, "charge.minSpeed \(charge.minSpeed) must be above 0 and at most 1")
        }
        check(spread.base >= 0 && spread.max >= spread.base, "spread.max \(spread.max) must be at least spread.base \(spread.base) (and base 0 or more)")
        check(spread.max <= 45, "spread.max \(spread.max) is above 45 degrees")
        check(spread.perShot >= 0 && spread.recovery >= 0, "spread.perShot and spread.recovery can't be negative")
        if !spread.pattern.isEmpty {
            check(spread.pattern.count <= pellets, "spread.pattern has \(spread.pattern.count) offsets for \(pellets) pellet(s)")
        }
        check(recoil.recovery >= 0 && recoil.recoveryDelay >= 0 && recoil.resetTime >= 0, "recoil times and recovery can't be negative")
        check(recoil.horizontal >= 0, "recoil.horizontal is ± degrees: 0 or more")
        check(recoil.loop >= 0 && recoil.loop <= max(recoil.pattern.count, 1), "recoil.loop \(recoil.loop) is beyond the pattern's \(recoil.pattern.count) entries")
        for (i, kick) in recoil.pattern.enumerated() where !(abs(kick.x) <= 30 && abs(kick.y) <= 30) {
            out.append("recoil.pattern.\(i) kicks more than 30 degrees")
        }
        if delivery == .projectile {
            check(projectile.speed > 0, "projectile.speed must be above 0")
            check(projectile.radius > 0 && projectile.radius <= 2, "projectile.radius \(projectile.radius) must be above 0 and at most 2 m")
            check(projectile.mass > 0, "projectile.mass must be above 0")
            check(projectile.lifetime > 0, "projectile.lifetime must be above 0")
            check(projectile.explosionRadius >= 0, "projectile.explosionRadius can't be negative")
        } else if !projectile.prefab.isEmpty {
            out.append("projectile.prefab is set but delivery is hitscan")
        }
        check(ammo.magazine >= 0, "ammo.magazine can't be negative")
        check(ammo.perShot >= 1, "ammo.perShot must be 1 or more")
        check(ammo.magazine == 0 || ammo.perShot <= ammo.magazine, "a shot uses \(ammo.perShot) rounds but the magazine holds \(ammo.magazine)")
        check(ammo.reloadTime >= 0, "ammo.reloadTime can't be negative")
        if ammo.magazine == 0, ammo.reloadStyle == .single { out.append("ammo.reloadStyle single needs a magazine") }
        check(aim.weight >= 0 && aim.weight <= 1, "aim.weight \(aim.weight) must be 0…1")
        if aim.ik.isEmpty, !aim.bones.isEmpty { out.append("aim.bones is set but aim.ik (the node's name) is empty") }
        check(effects.lifetime > 0, "effects.lifetime must be above 0")
        if let exists {
            for (key, path) in effects.assets where !exists(path) { out.append("effects.\(key): no asset '\(path)'") }
            if !projectile.prefab.isEmpty, !exists(projectile.prefab) { out.append("projectile.prefab: no asset '\(projectile.prefab)'") }
            if !icon.isEmpty, !exists(icon) { out.append("icon: no asset '\(icon)'") }
        }
        for (key, path) in effects.assets where ["fire", "reload", "empty", "charge"].contains(key) {
            let lower = path.lowercased()
            if lower.hasSuffix(".vfx") || lower.hasSuffix(".prefab") { out.append("effects.\(key) '\(path)' is a visual effect, not a sound") }
        }
        for (key, path) in effects.assets where ["muzzle", "tracer", "impact"].contains(key) {
            let lower = path.lowercased()
            if lower.hasSuffix(".sfx") || lower.hasSuffix(".wav") || lower.hasSuffix(".ogg") { out.append("effects.\(key) '\(path)' is a sound, not a visual effect") }
        }
        if !ammo.item.isEmpty, let itemExists, !itemExists(ammo.item) { out.append("ammo.item '\(ammo.item)' isn't in the item table") }
        return out
    }
}

/// Weapons to start from (`weapon.examples`, `weapon.new`): each fire mode and delivery.
public enum WeaponExamples {
    public static let pistol = WeaponDefinition(
        name: "Pistol", description: "Semi-automatic sidearm: accurate first shot, quick reload.", fireMode: .semi, fireRate: 400, range: 80,
        damage: WeaponDamage(amount: 25, falloffStart: 20, falloffEnd: 50, falloffMin: 0.6),
        recoil: WeaponRecoil(pattern: [Vec2(1.8, 0.1)], vertical: 0, horizontal: 0.3, recovery: 14),
        spread: WeaponSpread(base: 0.3, perShot: 0.6, max: 3, recovery: 8),
        ammo: WeaponAmmo(magazine: 12, item: "pistolRounds", reloadTime: 1.4),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let assaultRifle = WeaponDefinition(
        name: "Assault Rifle", description: "Full auto with a climbing, learnable recoil pattern.", fireMode: .auto, fireRate: 600, range: 150,
        damage: WeaponDamage(amount: 22, falloffStart: 30, falloffEnd: 70, falloffMin: 0.6),
        recoil: WeaponRecoil(pattern: [Vec2(1.0, 0), Vec2(1.1, 0.15), Vec2(1.2, 0.25), Vec2(1.0, -0.2), Vec2(0.9, -0.35), Vec2(0.8, 0.3),
                                       Vec2(0.6, 0.4), Vec2(0.6, -0.4)], loop: 2, vertical: 0, horizontal: 0.12, recovery: 9),
        spread: WeaponSpread(base: 0.4, perShot: 0.22, max: 3.5, recovery: 6),
        ammo: WeaponAmmo(magazine: 30, item: "rifleRounds", reloadTime: 2.1),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let burstRifle = WeaponDefinition(
        name: "Burst Rifle", description: "Three-round bursts; the bloom resets between bursts.", fireMode: .burst, fireRate: 200,
        burst: WeaponBurst(count: 3, interval: 0.065), range: 150, damage: WeaponDamage(amount: 24, falloffStart: 35, falloffEnd: 80, falloffMin: 0.65),
        recoil: WeaponRecoil(pattern: [Vec2(0.7, 0), Vec2(0.8, 0.1), Vec2(0.9, -0.1)], vertical: 0, horizontal: 0.1, recovery: 12),
        spread: WeaponSpread(base: 0.3, perShot: 0.15, max: 2, recovery: 7),
        ammo: WeaponAmmo(magazine: 24, item: "rifleRounds", reloadTime: 2.0),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let shotgun = WeaponDefinition(
        name: "Pump Shotgun", description: "Eight pellets in a fixed pattern; shells load one at a time.", fireMode: .semi, fireRate: 70, pellets: 8,
        range: 40, damage: WeaponDamage(amount: 12, knockback: 3, falloffStart: 6, falloffEnd: 20, falloffMin: 0.2),
        recoil: WeaponRecoil(pattern: [Vec2(5, 0.5)], vertical: 0, horizontal: 0.8, recovery: 12, recoveryDelay: 0.2),
        spread: WeaponSpread(base: 4, perShot: 0, max: 4, recovery: 0, aiming: 0.8, moving: 1,
                             pattern: [Vec2(0, 0), Vec2(2.8, 0), Vec2(-2.8, 0), Vec2(0, 2.8), Vec2(0, -2.8), Vec2(2, 2), Vec2(-2, -2), Vec2(2, -2)]),
        ammo: WeaponAmmo(magazine: 6, item: "shells", reloadTime: 0.5, reloadStyle: .single),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let sniperRifle = WeaponDefinition(
        name: "Sniper Rifle", description: "Bolt action: one precise, heavy round; scoped it is pinpoint.", fireMode: .semi, fireRate: 45, range: 400,
        damage: WeaponDamage(amount: 90, knockback: 5),
        recoil: WeaponRecoil(pattern: [Vec2(6, 0)], vertical: 0, horizontal: 0.5, recovery: 8, recoveryDelay: 0.3),
        spread: WeaponSpread(base: 2, perShot: 2, max: 6, recovery: 4, aiming: 0.01, moving: 2),
        ammo: WeaponAmmo(magazine: 5, item: "rifleRounds", reloadTime: 3),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let bow = WeaponDefinition(
        name: "Longbow", description: "Draw to charge: a full draw flies fast and hits twice as hard; arrows drop.", fireMode: .charge, fireRate: 90,
        charge: WeaponCharge(time: 0.9, minimum: 0.25, damage: 2, minSpeed: 0.35), delivery: .projectile,
        damage: WeaponDamage(amount: 35, type: "pierce", knockback: 1),
        recoil: WeaponRecoil(vertical: 0.5, horizontal: 0, recovery: 10), spread: WeaponSpread(base: 0.2, perShot: 0, max: 0.2, recovery: 0),
        projectile: WeaponProjectileSettings(speed: 70, gravity: 1, radius: 0.03, mass: 0.06, lifetime: 6),
        ammo: WeaponAmmo(magazine: 1, item: "arrows", reloadTime: 0.25, autoReload: true),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.L"]))

    public static let rocketLauncher = WeaponDefinition(
        name: "Rocket Launcher", description: "A slow rocket that explodes on impact.", fireMode: .semi, fireRate: 50, delivery: .projectile,
        damage: WeaponDamage(amount: 90, type: "fire", knockback: 8),
        recoil: WeaponRecoil(pattern: [Vec2(4, 0)], vertical: 0, horizontal: 0.4, recovery: 6),
        spread: WeaponSpread(base: 0.2, perShot: 0, max: 0.2, recovery: 0),
        projectile: WeaponProjectileSettings(speed: 35, gravity: 0, radius: 0.12, mass: 4, lifetime: 6, explosionRadius: 4),
        ammo: WeaponAmmo(magazine: 1, item: "rockets", reloadTime: 2.5),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    public static let railgun = WeaponDefinition(
        name: "Railgun", description: "Charge, then release: an instant beam whose damage grows with the charge.", fireMode: .charge, fireRate: 60,
        charge: WeaponCharge(time: 1.2, minimum: 0.5, damage: 2.5, minSpeed: 1), range: 300, damage: WeaponDamage(amount: 40, type: "energy", knockback: 4),
        recoil: WeaponRecoil(pattern: [Vec2(3, 0)], vertical: 0, horizontal: 0.2, recovery: 8),
        spread: WeaponSpread(base: 0, perShot: 0, max: 0, recovery: 0),
        ammo: WeaponAmmo(magazine: 4, item: "", reloadTime: 2.4),
        aim: WeaponAim(bones: ["spine", "chest", "upperArm.R"]))

    /// The examples by key.
    public static let all: [(key: String, definition: WeaponDefinition)] = [
        ("pistol", pistol), ("assaultRifle", assaultRifle), ("burstRifle", burstRifle), ("shotgun", shotgun), ("sniperRifle", sniperRifle),
        ("bow", bow), ("rocketLauncher", rocketLauncher), ("railgun", railgun),
    ]

    public static func named(_ key: String) -> WeaponDefinition? {
        all.first { $0.key.lowercased() == key.lowercased() || $0.definition.name.lowercased() == key.lowercased() }?.definition
    }
}
