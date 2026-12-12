#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// One wielder's weapon handling, as a value stepped by time (no world access, so it is the same
// on a server, a predicting client and in tests): the trigger, cooldowns, bursts, charging,
// magazine and reloads, and the recoil and spread that every shot adds and time takes away.
//
// Determinism: a shot's random parts (the sideways kick, pellets landing in the cone) come from a
// hash of the runtime's seed, the shot's number and the pellet, not from a running generator, so
// the same seed and the same presses give the same shots, frame rate aside (`step` handles more
// than one shot a frame by carrying the leftover cooldown).
//
// Angles are degrees: x up (pitch), y right (yaw). `WeaponRuntime.direction(_:offset:)` turns
// an aim direction by them.

/// What one shot fires: the aim offset the recoil had built up before it, the kick it adds, and
/// where each pellet goes inside the spread cone (offsets on top of the recoil).
public struct WeaponShotPlan: Equatable, Sendable {
    /// The wielder's shot number (it seeds the spread).
    public var number: UInt64
    /// The shot's place in the current string (the recoil pattern's index).
    public var index: Int
    /// The aim offset from recoil when it fired (before its own kick).
    public var recoil: Vec2
    /// The kick it added afterward.
    public var kick: Vec2
    /// The cone (half angle, degrees) its pellets were spread in.
    public var cone: Float
    /// Each pellet's offset from the recoiled aim.
    public var pellets: [Vec2]
    /// Charge weapons: the charge it fired at (0…1; 1 for other modes).
    public var charge: Float
}

/// Something the runtime did in a step.
public enum WeaponRuntimeEvent: Equatable, Sendable {
    case shot(WeaponShotPlan)
    /// The trigger was pulled with nothing to fire.
    case empty
    case reloadStarted
    /// Rounds went into the magazine (`finished`: the reload is over).
    case reloaded(rounds: Int, finished: Bool)
    case chargeStarted
}

/// The handling state of one wielder's weapon (see the notes at the top of WeaponRuntime.swift).
public struct WeaponRuntime: Equatable, Sendable {
    /// The `.weapon` it is for, and the item instance it came from (0: none).
    public var key: String
    public var instance: UInt64
    /// Rounds in the magazine.
    public var loaded: Int
    public var triggerHeld = false
    /// Seconds until the next shot (or burst) may fire; can go below 0 within a frame.
    public var cooldown: Float = 0
    /// Rounds left in the burst being fired, and seconds to the next one.
    public var burstLeft = 0
    public var burstTimer: Float = 0
    public var charging = false
    /// 0…1 while charging.
    public var charge: Float = 0
    public var reloading = false
    public var reloadRemaining: Float = 0
    /// The aim offset recoil has built up (degrees).
    public var recoil = Vec2.zero
    /// Shots in the current string (the recoil pattern's index).
    public var recoilIndex = 0
    /// Seconds since the last shot.
    public var sinceShot: Float = 1_000
    /// The spread cone before the aiming and moving multipliers.
    public var spread: Float
    /// Shots fired so far.
    public var shots: UInt64 = 0
    public var seed: UInt64
    public var aiming = false
    public var moving = false
    /// The trigger went down since the last step (semi and burst fire on the press).
    public var pressed = false
    /// The press already reported `empty` (once per press).
    var reportedEmpty = false

    public init(key: String = "", definition: WeaponDefinition, instance: UInt64 = 0, loaded: Int? = nil, seed: UInt64 = 0) {
        self.key = key
        self.instance = instance
        self.loaded = loaded ?? (definition.ammo.startLoaded ? definition.ammo.magazine : 0)
        spread = definition.spread.base
        self.seed = seed ^ definition.seed
    }

    /// The cone shots go in now (degrees), with the aiming and moving multipliers.
    public func cone(_ d: WeaponDefinition) -> Float {
        var cone = spread
        if aiming { cone *= d.spread.aiming }
        if moving { cone *= d.spread.moving }
        return Swift.max(cone, 0)
    }

    /// Whether the magazine (or, without one, the reserve) has a shot's worth.
    func canShoot(_ d: WeaponDefinition, reserve: Int) -> Bool {
        if d.ammo.magazine == 0 { return reserve < 0 || reserve >= d.ammo.perShot }
        return loaded >= d.ammo.perShot
    }

    /// Presses or releases the trigger.
    public mutating func setTrigger(_ held: Bool) {
        if held && !triggerHeld {
            pressed = true
            reportedEmpty = false
        }
        triggerHeld = held
    }

    /// Starts a reload when the magazine isn't full and the reserve has rounds. Returns whether it started.
    @discardableResult
    public mutating func startReload(_ d: WeaponDefinition, reserve: Int) -> Bool {
        guard !reloading, d.ammo.magazine > 0, loaded < d.ammo.magazine, reserve != 0 else { return false }
        reloading = true
        reloadRemaining = d.ammo.reloadTime
        burstLeft = 0
        charging = false
        charge = 0
        return true
    }

    /// Advances `dt` seconds: timers, recovery, reloads (rounds come out of `reserve`; -1 is
    /// endless) and the shots the trigger fires. Returns what happened, in order.
    public mutating func step(_ d: WeaponDefinition, dt: Float, reserve: inout Int) -> [WeaponRuntimeEvent] {
        var events: [WeaponRuntimeEvent] = []
        let dt = Swift.max(dt, 0)
        cooldown -= dt
        if cooldown < -dt { cooldown = -dt }
        burstTimer -= dt
        sinceShot += dt
        recover(d, dt)

        // Reloading.
        if reloading {
            reloadRemaining -= dt
            while reloading && reloadRemaining <= 0 {
                let room = d.ammo.magazine - loaded
                let want = d.ammo.reloadStyle == .single ? Swift.min(1, room) : room
                let take = reserve < 0 ? want : Swift.min(want, reserve)
                loaded += take
                if reserve >= 0 { reserve -= take }
                let more = d.ammo.reloadStyle == .single && take > 0 && loaded < d.ammo.magazine && reserve != 0
                if more { reloadRemaining += d.ammo.reloadTime } else { reloading = false }
                events.append(.reloaded(rounds: take, finished: !more))
            }
            // A single-round reload stops when the trigger is pressed with a round in.
            if reloading, d.ammo.reloadStyle == .single, pressed, loaded >= d.ammo.perShot {
                reloading = false
                events.append(.reloaded(rounds: 0, finished: true))
            }
        }

        if !reloading {
            switch d.fireMode {
            case .semi:
                if pressed, cooldown <= 0 { fire(d, reserve: &reserve, &events, interval: d.shotInterval, carry: false) }
            case .auto:
                var guardCount = 0
                while triggerHeld, cooldown <= 0, guardCount < 64 {
                    guardCount += 1
                    if !fire(d, reserve: &reserve, &events, interval: d.shotInterval, carry: true) { break }
                }
            case .burst:
                if pressed, cooldown <= 0, burstLeft == 0 {
                    if canShoot(d, reserve: reserve) {
                        burstLeft = Swift.max(d.burst.count, 1)
                        burstTimer = 0
                        cooldown = d.shotInterval
                    } else {
                        fire(d, reserve: &reserve, &events, interval: 0, carry: false)   // reports empty
                    }
                }
                var guardCount = 0
                while burstLeft > 0, burstTimer <= 0, guardCount < 64 {
                    guardCount += 1
                    burstLeft -= 1
                    burstTimer += Swift.max(d.burst.interval, 1e-3)
                    if !fire(d, reserve: &reserve, &events, interval: nil, carry: true) {
                        burstLeft = 0
                        break
                    }
                }
            case .charge:
                if triggerHeld {
                    if !charging, cooldown <= 0 {
                        if canShoot(d, reserve: reserve) {
                            charging = true
                            charge = 0
                            events.append(.chargeStarted)
                        } else if pressed {
                            fire(d, reserve: &reserve, &events, interval: 0, carry: false)   // reports empty
                        }
                    } else if charging {
                        charge = Swift.min(charge + dt / Swift.max(d.charge.time, 1e-3), 1)
                    }
                } else if charging {
                    charging = false
                    if charge >= d.charge.minimum {
                        fire(d, reserve: &reserve, &events, interval: d.shotInterval, carry: false, charge: charge)
                    }
                    charge = 0
                }
            }
        }
        if d.fireMode != .burst || burstLeft == 0 { pressed = false }
        // A magazine emptied by this step's last shot, or a pull on an empty one, reloads by itself.
        let shotNow = events.contains { if case .shot = $0 { true } else { false } }
        if !reloading, d.ammo.autoReload, d.ammo.magazine > 0, loaded < d.ammo.perShot, burstLeft == 0, events.contains(.empty) || shotNow,
           startReload(d, reserve: reserve) {
            events.append(.reloadStarted)
        }
        return events
    }

    /// Settles recoil and spread back.
    private mutating func recover(_ d: WeaponDefinition, _ dt: Float) {
        if sinceShot >= d.recoil.resetTime { recoilIndex = 0 }
        if sinceShot >= d.recoil.recoveryDelay, d.recoil.recovery > 0 {
            let amount = (recoil * recoil).sum().squareRoot()
            if amount > 0 {
                let back = Swift.min(d.recoil.recovery * Swift.min(dt, sinceShot - d.recoil.recoveryDelay + dt), amount)
                recoil -= recoil / amount * back
                if (recoil * recoil).sum() < 1e-10 { recoil = .zero }
            }
        }
        // The bloom shrinks back once the recoil's delay passed without a shot (else a full-rate string never blooms).
        if spread > d.spread.base, sinceShot >= d.recoil.recoveryDelay { spread = Swift.max(d.spread.base, spread - d.spread.recovery * dt) }
        if spread < d.spread.base { spread = d.spread.base }
    }

    /// Fires one shot when there is ammo (else reports `empty` once per press). `interval`
    /// restarts the cooldown (nil: leave it, a burst's rounds); `carry` keeps the leftover.
    @discardableResult
    private mutating func fire(_ d: WeaponDefinition, reserve: inout Int, _ events: inout [WeaponRuntimeEvent], interval: Float?, carry: Bool,
                               charge: Float = 1) -> Bool {
        guard canShoot(d, reserve: reserve) else {
            if !reportedEmpty {
                reportedEmpty = true
                events.append(.empty)
            }
            return false
        }
        if d.ammo.magazine == 0 {
            if reserve >= 0 { reserve -= d.ammo.perShot }
        } else {
            loaded -= d.ammo.perShot
        }
        if let interval { cooldown = carry ? cooldown + interval : Swift.max(cooldown, 0) + interval }
        events.append(.shot(plan(d, charge: charge)))
        return true
    }

    /// Makes the next shot's plan and adds its recoil and spread.
    mutating func plan(_ d: WeaponDefinition, charge: Float = 1) -> WeaponShotPlan {
        let number = shots
        shots += 1
        if sinceShot >= d.recoil.resetTime { recoilIndex = 0 }
        let cone = self.cone(d)
        var pellets: [Vec2] = []
        let count = Swift.max(d.pellets, 1)
        let patternScale = d.spread.base > 0 ? cone / d.spread.base : 0
        for p in 0..<count {
            if p < d.spread.pattern.count {
                pellets.append(d.spread.pattern[p] * patternScale)
            } else {
                // A uniform point in the cone's disc.
                let u = Self.unit(seed, number, UInt64(p) * 2 + 1), v = Self.unit(seed, number, UInt64(p) * 2 + 2)
                let r = cone * u.squareRoot(), angle = 2 * Float.pi * v
                pellets.append(Vec2(r * sin(angle), r * cos(angle)))
            }
        }
        var kick = d.recoil.patternKick(recoilIndex) + Vec2(d.recoil.vertical, d.recoil.horizontal * (Self.unit(seed, number, 0) * 2 - 1))
        kick *= d.recoil.scale
        let shot = WeaponShotPlan(number: number, index: recoilIndex, recoil: recoil, kick: kick, cone: cone, pellets: pellets, charge: charge)
        recoil += kick
        recoilIndex += 1
        sinceShot = 0
        spread = Swift.min(spread + d.spread.perShot, Swift.max(d.spread.max, d.spread.base))
        return shot
    }

    /// Fires one shot now if the cooldown (within `tolerance` seconds) and ammo allow: a server
    /// checking a client's shot, or a script's single shot. Nil when it can't.
    public mutating func fireNow(_ d: WeaponDefinition, reserve: inout Int, tolerance: Float = 0, charge: Float = 1) -> WeaponShotPlan? {
        guard !reloading || (d.ammo.reloadStyle == .single && loaded >= d.ammo.perShot), cooldown <= tolerance, canShoot(d, reserve: reserve) else {
            return nil
        }
        reloading = false
        var events: [WeaponRuntimeEvent] = []
        let interval = d.fireMode == .burst ? Swift.max(d.burst.interval, 1e-3) : d.shotInterval
        fire(d, reserve: &reserve, &events, interval: interval, carry: false, charge: charge)
        if case .shot(let plan)? = events.first { return plan }
        return nil
    }

    // MARK: Directions and randomness

    /// `direction` turned up by `offset.x` and right by `offset.y` degrees (world up is +Y).
    public static func direction(_ direction: Vec3, offset: Vec2) -> Vec3 {
        let forward = length(direction) > 1e-6 ? normalize(direction) : Vec3(0, 0, -1)
        guard offset != .zero else { return forward }
        var right = cross(forward, Vec3(0, 1, 0))
        if length(right) < 1e-4 { right = cross(forward, Vec3(0, 0, -1)) }
        right = normalize(right)
        let up = cross(right, forward)
        let toRadians = Float.pi / 180
        return normalize(forward + up * tan(offset.x * toRadians) + right * tan(offset.y * toRadians))
    }

    /// The angle between two directions, degrees.
    public static func angle(_ a: Vec3, _ b: Vec3) -> Float {
        let c = Swift.min(Swift.max(dot(normalize(a), normalize(b)), -1), 1)
        return acos(c) * 180 / Float.pi
    }

    /// A number in 0..<1 from `seed`, a shot and a salt (SplitMix64).
    static func unit(_ seed: UInt64, _ shot: UInt64, _ salt: UInt64) -> Float {
        var z = seed &+ shot &* 0x9E37_79B9_7F4A_7C15 &+ salt &* 0xD1B5_4A32_D192_ED03 &+ 0x632B_E59B_D9B4_E019
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        z ^= z >> 31
        return Float(z >> 40) / Float(1 << 24)
    }
}
