#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The world's clock (ACRO_NEEDS item 23, Roadmap 4A): `TimeOfDay` holds the hour, how long a day
// lasts and how fast the clock runs; the sun's and moon's directions follow from it (and from the
// latitude and day of the year, like a real sky). The renderer reads it every frame
// (`SkyResolver` in EngineAssets): the first `DirectionalLight` follows the sun by day and the moon
// by night, and with `SkyMode.atmosphere` the sky, its light colors, ambient, fog and exposure.
//
// The "timeOfDay" system (`World.addTimeOfDaySystem`, part of `addBuiltinAnimationSystems` and of
// a networked server's `NetTimeOfDayServer`) advances it. Online, the server owns the clock and
// sends `TimeOfDaySync` (EngineNet, TimeOfDayNet.swift); clients keep advancing their own and ease
// toward the server's (`TimeOfDay.corrected(toward:)`), so everyone sees the same sky.

/// The world's time of day. Put one on any entity (the scene's environment entity is a good
/// place); the first one (by entity index) is used.
public struct TimeOfDay: Component, Codable, Equatable, Sendable {
    public static let componentName = "TimeOfDay"
    public static var fieldHints: [String: FieldHints] {
        ["time": FieldHints(range: 0...24, step: 0.05, tooltip: "The hour now (0-24): 6 dawn, 12 noon, 18 dusk"),
         "dayLength": FieldHints(range: 1...86400, step: 1, tooltip: "Real seconds per game day at speed 1 (1440: 24 minutes)"),
         "speed": FieldHints(range: -100...100, step: 0.1, tooltip: "Multiplies how fast the clock runs (0 stops it)"),
         "startTime": FieldHints(range: -1...24, step: 0.25, tooltip: "The hour the clock is set to when play starts (-1: keep `time`)"),
         "latitude": FieldHints(range: -90...90, step: 0.5, tooltip: "Degrees north: how high the sun climbs (0 equator, 45 temperate)"),
         "dayOfYear": FieldHints(range: 1...365, step: 1, tooltip: "Day of the year: 172 midsummer (long days), 355 midwinter"),
         "northAngle": FieldHints(range: -360...360, step: 1, tooltip: "Turns the compass about +Y, degrees (0: north is -Z, east +X)"),
         "moonPhase": FieldHints(range: 0...1, step: 0.01, tooltip: "0 new moon, 0.25 first quarter, 0.5 full, 0.75 last quarter"),
         "moonCycleDays": FieldHints(range: 0...365, step: 0.5, tooltip: "Days from new moon to new moon (0: the phase stays put)"),
         "drivesLight": FieldHints(tooltip: "Point the first DirectionalLight at the sun (moon at night) and set its color and intensity"),
         "day": FieldHints(step: 1, tooltip: "Whole days passed (advances at midnight)")]
    }

    /// The hour now, 0..<24.
    public var time: Float
    /// Real seconds one game day takes at `speed` 1.
    public var dayLength: Float
    /// Multiplies the clock's rate; 0 stops it, negative runs it backward.
    public var speed: Float
    /// The hour the "timeOfDay" system sets the clock to when the world starts running (-1 keeps `time`).
    public var startTime: Float
    /// Degrees north (negative: south) of the place the sky is seen from.
    public var latitude: Float
    /// 1...365: the sun's declination (the season).
    public var dayOfYear: Int
    /// Degrees the compass is turned about +Y (counter-clockwise seen from above): 0 puts north at -Z and east at +X.
    public var northAngle: Float
    /// The moon's phase, 0 new, 0.5 full (0...1).
    public var moonPhase: Float
    /// Days per lunar cycle while the clock runs (0: the phase only changes when set).
    public var moonCycleDays: Float
    /// Whether the renderer points the first `DirectionalLight` at the sun or moon and sets its
    /// color and intensity (off: the light stays as placed; the sky still follows the clock).
    public var drivesLight: Bool
    /// Whole days passed.
    public var day: Int

    public init(time: Float = 10, dayLength: Float = 1440, speed: Float = 1, startTime: Float = -1, latitude: Float = 35,
                dayOfYear: Int = 172, northAngle: Float = 0, moonPhase: Float = 0.5, moonCycleDays: Float = 29.5,
                drivesLight: Bool = true, day: Int = 0) {
        self.time = time
        self.dayLength = dayLength
        self.speed = speed
        self.startTime = startTime
        self.latitude = latitude
        self.dayOfYear = dayOfYear
        self.northAngle = northAngle
        self.moonPhase = moonPhase
        self.moonCycleDays = moonCycleDays
        self.drivesLight = drivesLight
        self.day = day
    }

    private enum CodingKeys: String, CodingKey {
        case time, dayLength, speed, startTime, latitude, dayOfYear, northAngle, moonPhase, moonCycleDays, drivesLight, day
    }

    /// Missing keys take their defaults.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = TimeOfDay()
        self.init(time: try c.decodeIfPresent(Float.self, forKey: .time) ?? d.time,
                  dayLength: try c.decodeIfPresent(Float.self, forKey: .dayLength) ?? d.dayLength,
                  speed: try c.decodeIfPresent(Float.self, forKey: .speed) ?? d.speed,
                  startTime: try c.decodeIfPresent(Float.self, forKey: .startTime) ?? d.startTime,
                  latitude: try c.decodeIfPresent(Float.self, forKey: .latitude) ?? d.latitude,
                  dayOfYear: try c.decodeIfPresent(Int.self, forKey: .dayOfYear) ?? d.dayOfYear,
                  northAngle: try c.decodeIfPresent(Float.self, forKey: .northAngle) ?? d.northAngle,
                  moonPhase: try c.decodeIfPresent(Float.self, forKey: .moonPhase) ?? d.moonPhase,
                  moonCycleDays: try c.decodeIfPresent(Float.self, forKey: .moonCycleDays) ?? d.moonCycleDays,
                  drivesLight: try c.decodeIfPresent(Bool.self, forKey: .drivesLight) ?? d.drivesLight,
                  day: try c.decodeIfPresent(Int.self, forKey: .day) ?? d.day)
    }

    // MARK: Clock

    /// Game hours per real second.
    public var hoursPerSecond: Float { dayLength > 0 ? 24 * speed / dayLength : 0 }

    /// The clock advanced by `seconds` of real time: wraps at 24 h (counting `day`) and turns the
    /// moon's phase by the elapsed fraction of its cycle.
    public func advanced(by seconds: Float) -> TimeOfDay {
        var t = self
        let hours = seconds * hoursPerSecond
        guard hours != 0, hours.isFinite else { return t }
        var total = Double(time) + Double(hours)
        let days = (total / 24).rounded(.down)
        total -= days * 24
        t.time = Float(total)
        if t.time >= 24 { t.time = 0 }
        t.day += Int(days)
        if moonCycleDays > 0 {
            let phase = Double(moonPhase) + Double(hours) / 24 / Double(moonCycleDays)
            t.moonPhase = Float(phase - phase.rounded(.down))
        }
        return t
    }

    /// The shortest signed hour difference from `a` to `b` around the clock (-12..<12).
    public static func hourDifference(from a: Float, to b: Float) -> Float {
        var d = (b - a).truncatingRemainder(dividingBy: 24)
        if d >= 12 { d -= 24 }
        if d < -12 { d += 24 }
        return d
    }

    // MARK: Sun and moon

    /// The sun's declination in radians on `dayOfYear` (Cooper 1969: 23.44° sin(2π (284 + n) / 365)).
    public var solarDeclination: Float {
        23.44 * .pi / 180 * sinf(2 * .pi * Float(284 + min(max(dayOfYear, 1), 366)) / 365)
    }

    /// Unit direction toward the sun in world space (+Y up; north -Z, east +X before `northAngle`):
    /// the hour angle 15° per hour from solar noon at 12, the declination from the day of the year.
    public var sunDirection: Vec3 {
        Self.celestialDirection(hourAngle: (time - 12) * .pi / 12, declination: solarDeclination,
                                latitude: latitude * .pi / 180, northAngle: northAngle * .pi / 180)
    }

    /// Unit direction toward the moon: `moonPhase` of a turn behind the sun (full moon opposite
    /// it), on a declination mirrored with the phase (a full moon rides low in summer).
    public var moonDirection: Vec3 {
        let phase = moonPhase * 2 * .pi
        return Self.celestialDirection(hourAngle: (time - 12) * .pi / 12 - phase, declination: solarDeclination * cosf(phase),
                                       latitude: latitude * .pi / 180, northAngle: northAngle * .pi / 180)
    }

    /// The sun's elevation above the horizon in degrees.
    public var sunElevation: Float { asinf(min(max(sunDirection.y, -1), 1)) * 180 / .pi }

    /// A body at `hourAngle` (radians west of the meridian) and `declination` seen from
    /// `latitude`: the local east / north / up components (the standard equatorial to horizontal
    /// conversion), placed in world space with north at -Z turned by `northAngle` about +Y.
    public static func celestialDirection(hourAngle h: Float, declination d: Float, latitude phi: Float, northAngle: Float = 0) -> Vec3 {
        let east = -cosf(d) * sinf(h)
        let north = cosf(phi) * sinf(d) - sinf(phi) * cosf(d) * cosf(h)
        let up = sinf(phi) * sinf(d) + cosf(phi) * cosf(d) * cosf(h)
        // North is -Z and east +X; turn about +Y by northAngle.
        let x = east, z = -north
        let c = cosf(northAngle), s = sinf(northAngle)
        let v = Vec3(c * x + s * z, up, -s * x + c * z)
        let l = (v.x * v.x + v.y * v.y + v.z * v.z).squareRoot()
        return l > 0 ? v / l : Vec3(0, 1, 0)
    }

    /// The rotation that turns the star field with the sky: about the celestial pole (which
    /// stands `latitude` above the north horizon) by the hour angle, so the stars wheel once a day.
    public var starRotation: Mat4 {
        let phi = latitude * .pi / 180
        let n = northAngle * .pi / 180
        // The pole in world space: north (-Z) raised by the latitude, turned with the compass.
        let local = Vec3(0, sinf(phi), -cosf(phi))
        let c = cosf(n), s = sinf(n)
        let pole = Vec3(c * local.x + s * local.z, local.y, -s * local.x + c * local.z)
        let angle = (time - 12) * .pi / 12 + Float(day % 365) * 2 * .pi / 365
        return Mat4.rotation(angle: angle, axis: pole)
    }

    // MARK: Network sync

    /// The clock moved toward the server's (`TimeOfDaySync`): a client keeps advancing its own
    /// clock every frame and, when a sync arrives, takes the server's rate and settings and
    /// eases its hour toward the server's by `rate` of the difference per call (call it each frame
    /// with the newest sync, `elapsed` seconds after it was sent). Differences beyond
    /// `snapHours` (a join, a time jump by a GM) snap instead.
    public func corrected(toward sync: TimeOfDaySync, elapsed: Float, rate: Float = 0.1, snapHours: Float = 0.5) -> TimeOfDay {
        var t = self
        t.dayLength = sync.dayLength
        t.speed = sync.speed
        t.latitude = sync.latitude
        t.dayOfYear = sync.dayOfYear
        t.northAngle = sync.northAngle
        t.moonCycleDays = sync.moonCycleDays
        let target = sync.state.advanced(by: elapsed)
        let error = Self.hourDifference(from: time, to: target.time)
        if abs(error) > snapHours {
            t.time = target.time
            t.day = target.day
            t.moonPhase = target.moonPhase
            return t
        }
        var hour = time + error * min(max(rate, 0), 1)
        if hour >= 24 { hour -= 24 }
        if hour < 0 { hour += 24 }
        t.time = hour
        t.day = target.day
        t.moonPhase = target.moonPhase
        return t
    }
}

/// The server's clock as it sends it to clients (EngineNet's `NetTimeOfDayServer` wraps it in
/// a typed message): the state at the moment of sending.
public struct TimeOfDaySync: Codable, Equatable, Sendable {
    public var time: Float
    public var day: Int
    public var dayLength: Float
    public var speed: Float
    public var latitude: Float
    public var dayOfYear: Int
    public var northAngle: Float
    public var moonPhase: Float
    public var moonCycleDays: Float

    public init(_ t: TimeOfDay) {
        time = t.time
        day = t.day
        dayLength = t.dayLength
        speed = t.speed
        latitude = t.latitude
        dayOfYear = t.dayOfYear
        northAngle = t.northAngle
        moonPhase = t.moonPhase
        moonCycleDays = t.moonCycleDays
    }

    /// The clock this sync describes.
    public var state: TimeOfDay {
        TimeOfDay(time: time, dayLength: dayLength, speed: speed, latitude: latitude, dayOfYear: dayOfYear,
                  northAngle: northAngle, moonPhase: moonPhase, moonCycleDays: moonCycleDays, day: day)
    }
}

extension World {
    /// The first `TimeOfDay` (by entity index) and its entity, if any.
    public func timeOfDay() -> (entity: Entity, clock: TimeOfDay)? {
        var found: (Entity, TimeOfDay)?
        query(TimeOfDay.self) { entity, clock in
            if found == nil || entity.index < found!.0.index { found = (entity, clock) }
        }
        return found
    }

    /// Advances every `TimeOfDay` by `seconds` (`TimeOfDay.advanced(by:)`).
    public func advanceTimeOfDay(by seconds: Float) {
        guard seconds != 0, existingStore(TimeOfDay.self) != nil else { return }
        queryMutating(TimeOfDay.self) { _, clock in clock = clock.advanced(by: seconds) }
    }

    /// Registers the "timeOfDay" system (`.update`): on its first run it sets each clock with a
    /// `startTime` of 0 or more to that hour, then advances every `TimeOfDay` by the frame's dt.
    /// Idempotent. `addBuiltinAnimationSystems` and `NetTimeOfDayServer` call it.
    public func addTimeOfDaySystem() {
        guard !systemNames(in: .update).contains("timeOfDay") else { return }
        final class Started { var value = false }
        let started = Started()
        addSystem("timeOfDay", stage: .update, access: SystemAccess.components(writes: [TimeOfDay.self])) { world in
            guard world.existingStore(TimeOfDay.self) != nil else { return }
            if !started.value {
                started.value = true
                world.queryMutating(TimeOfDay.self) { _, clock in
                    if clock.startTime >= 0 { clock.time = min(clock.startTime, 23.999) }
                }
            }
            world.advanceTimeOfDay(by: world.time.delta)
        }
    }
}
