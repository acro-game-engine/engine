#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The weather schedule: a Markov chain of a profile's types, run deterministically from a seed
// (the profile's `seed` mixed with the zone's name) and the weather clock (seconds since 1970,
// UTC), so every zone server and every client that computes a zone's weather gets the same
// answer without talking. The chain restarts every `WeatherSchedule.period` (a week) from a type
// picked by `weight`, so finding the weather at any time replays at most a week of segments.

/// A zone's weather at a moment: the type now, the one before it, when it started and ends, and
/// how long the change blends. The server replicates it (`WeatherMessage`, EngineNet).
public struct ZoneWeather: Codable, Equatable, Sendable {
    /// The zone (a `WeatherVolume.zone`).
    public var zone: String
    /// The type now and the type it is blending from.
    public var type: String
    public var previous: String
    /// Weather clock seconds: when `type` began (blending in over `transition`) and when it ends.
    public var start: Double
    public var end: Double
    public var transition: Float
    /// Set by a GM (`WeatherNode.force`), not by the schedule.
    public var forced: Bool

    public init(zone: String, type: String, previous: String, start: Double, end: Double, transition: Float, forced: Bool = false) {
        self.zone = zone
        self.type = type
        self.previous = previous
        self.start = start
        self.end = end
        self.transition = transition
        self.forced = forced
    }

    /// 0 ... 1: how far `previous` has blended into `type` at `time` (smoothstep).
    public func blend(at time: Double) -> Float {
        guard transition > 0, type != previous else { return 1 }
        let t = Float(min(max((time - start) / Double(transition), 0), 1))
        return t * t * (3 - 2 * t)
    }
}

/// Runs a profile's chain.
public enum WeatherSchedule {
    /// Seconds between restarts of the chain (a week).
    public static let period: Double = 7 * 86400

    /// The seed of `zone` under `profile`: stable across processes and platforms.
    public static func seed(profile: WeatherProfile, zone: String) -> UInt64 {
        WeatherHash.fnv1a(zone) ^ WeatherHash.mix(UInt64(bitPattern: Int64(profile.seed)))
    }

    /// The zone's weather at `time` (weather clock seconds).
    public static func state(_ profile: WeatherProfile, zone: String, at time: Double) -> ZoneWeather {
        guard !profile.types.isEmpty, time.isFinite else {
            return ZoneWeather(zone: zone, type: "clear", previous: "clear", start: -.infinity, end: .infinity, transition: 0)
        }
        let seed = seed(profile: profile, zone: zone)
        let index = (time / period).rounded(.down)
        let found = run(profile, seed: seed, periodIndex: index, until: time)
        let previous: Int
        if let p = found.previous {
            previous = p
        } else {
            // The first segment of a period follows the last one of the period before.
            previous = run(profile, seed: seed, periodIndex: index - 1, until: index * period - 1e-3).type
        }
        return ZoneWeather(zone: zone, type: profile.types[found.type].name, previous: profile.types[previous].name,
                           start: found.start, end: found.end, transition: profile.transitionTime)
    }

    /// The segments from `from` to `to` (for previews and tests): each type with its start and end.
    public static func timeline(_ profile: WeatherProfile, zone: String, from: Double, to: Double, limit: Int = 500) -> [ZoneWeather] {
        var result: [ZoneWeather] = []
        var t = from
        while t < to, result.count < limit {
            let s = state(profile, zone: zone, at: t)
            result.append(s)
            guard s.end.isFinite, s.end > t else { break }
            t = s.end + 1e-6
        }
        return result
    }

    private static func run(_ profile: WeatherProfile, seed: UInt64, periodIndex: Double, until time: Double)
        -> (type: Int, previous: Int?, start: Double, end: Double) {
        var rng = WeatherHash.Generator(seed: seed ^ WeatherHash.mix(UInt64(bitPattern: Int64(periodIndex))))
        let types = profile.types
        var type = pick(types.indices.map { max(types[$0].weight, 0) }, &rng)
        var previous: Int?
        var start = periodIndex * period
        let periodEnd = start + period
        while true {
            let range = types[type].duration
            let low = Double(max(range.x, 1)), high = Double(max(range.y, range.x, 1))
            let length = low + (high - low) * rng.unit()
            let end = min(start + length, periodEnd)
            if time < end || end >= periodEnd { return (type, previous, start, end) }
            previous = type
            type = nextType(after: type, types, &rng)
            start = end
        }
    }

    private static func nextType(after index: Int, _ types: [WeatherType], _ rng: inout WeatherHash.Generator) -> Int {
        let next = types[index].next
        if next.isEmpty { return pick(types.indices.map { max(types[$0].weight, 0) }, &rng) }
        // Sorted by name so dictionary order never matters.
        var weights = [Double](repeating: 0, count: types.count)
        for (name, weight) in next.sorted(by: { $0.key < $1.key }) {
            if let i = types.firstIndex(where: { $0.name == name }) { weights[i] += Double(max(weight, 0)) }
        }
        if weights.allSatisfy({ $0 <= 0 }) { return index }
        return pick(weights.map(Float.init), &rng)
    }

    private static func pick(_ weights: [Float], _ rng: inout WeatherHash.Generator) -> Int {
        let total = weights.reduce(0, { $0 + Double($1) })
        let r = rng.unit() * total
        guard total > 0 else { _ = r; return 0 }
        var acc = 0.0
        for (i, w) in weights.enumerated() {
            acc += Double(w)
            if r < acc { return i }
        }
        return weights.count - 1
    }
}

/// Stable hashing for the schedule and lightning (the same on every platform).
public enum WeatherHash {
    /// SplitMix64's finalizer.
    public static func mix(_ x: UInt64) -> UInt64 {
        var z = x &+ 0x9E37_79B9_7F4A_7C15
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    /// FNV-1a over the UTF-8 bytes.
    public static func fnv1a(_ s: String) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        for b in s.utf8 { h = (h ^ UInt64(b)) &* 0x0000_0100_0000_01B3 }
        return h
    }

    /// 0 ..< 1 from a hash.
    public static func unit(_ h: UInt64) -> Double { Double(h >> 11) * (1.0 / 9_007_199_254_740_992.0) }

    public struct Generator {
        var state: UInt64
        public init(seed: UInt64) { state = seed }
        public mutating func next() -> UInt64 {
            state = state &+ 0x9E37_79B9_7F4A_7C15
            return WeatherHash.mix(state)
        }
        public mutating func unit() -> Double { WeatherHash.unit(next()) }
    }
}

/// A lightning flash: when, where (relative to the viewer, so its thunder arrives at the same
/// time for everyone) and how its 2-4 return strokes flicker.
public struct LightningFlash: Equatable, Sendable {
    /// Weather clock seconds of the first stroke.
    public var time: Double
    /// Horizontal direction toward the bolt (x, z) and its distance in meters.
    public var direction: Vec2
    public var distance: Float
    /// Seconds after `time` of each return stroke.
    public var strokes: [Float]
    /// 0 ... 1: how bright (closer bolts are brighter).
    public var strength: Float
    /// Whether a visible bolt is drawn (else sheet lightning inside the clouds).
    public var bolt: Bool
    /// A seed for the bolt's shape.
    public var seed: UInt64

    /// Seconds the thunder takes to arrive (sound at 343 m/s).
    public var thunderDelay: Float { distance / 343 }

    /// The flash's light at `t` seconds after `time` (0 ... 1): each stroke is a sharp peak
    /// decaying over ~70 ms (Rakov and Uman: strokes 40-60 ms apart, a flash under half a second).
    public func intensity(at t: Float) -> Float {
        guard t >= 0, t < 1.2 else { return 0 }
        var value: Float = 0
        for (i, s) in strokes.enumerated() where t >= s {
            let k = (t - s) / 0.07
            value = max(value, expf(-k * k * 0.5 - k * 0.6) * (i == 0 ? 1 : 0.75))
        }
        return min(value, 1) * strength
    }

    /// The flashes whose light or thunder may matter at `time` for `zoneSeed` and `rate` flashes
    /// per minute: those that began in the last `window` seconds. Every machine finds the same ones.
    public static func flashes(zoneSeed: UInt64, rate: Float, around time: Double, window: Double = 1.5) -> [LightningFlash] {
        guard rate > 0, time.isFinite else { return [] }
        let p = Double(min(rate / 60, 1))
        var result: [LightningFlash] = []
        let first = Int64((time - window).rounded(.down)), last = Int64(time.rounded(.down))
        guard first <= last else { return [] }
        for slot in first...last {
            let h = WeatherHash.mix(zoneSeed ^ WeatherHash.mix(UInt64(bitPattern: slot) &* 0x2545_F491_4F6C_DD1D))
            guard WeatherHash.unit(h) < p else { continue }
            var rng = WeatherHash.Generator(seed: h)
            let start = Double(slot) + rng.unit() * 0.9
            guard start <= time, start > time - window else { continue }
            let angle = Float(rng.unit()) * 2 * .pi
            let distance = Float(400 + rng.unit() * rng.unit() * 6000)
            let count = 2 + Int(rng.unit() * 3)
            var strokes: [Float] = [0]
            var at: Float = 0
            for _ in 1..<count {
                at += Float(0.04 + rng.unit() * 0.05)
                strokes.append(at)
            }
            let strength = Float(min(max(1.15 - Double(distance) / 7000, 0.3), 1))
            result.append(LightningFlash(time: start, direction: Vec2(cosf(angle), sinf(angle)), distance: distance, strokes: strokes,
                                         strength: strength, bolt: rng.unit() < 0.6, seed: rng.next()))
        }
        return result
    }
}
