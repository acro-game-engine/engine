#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Water (Roadmap 5A): what a `.water` file holds (`WaterProfile`), its Gerstner waves
// (`WaterWaveSet`, evaluated the same way on the CPU and in water_common.glsl) and the built-in
// presets. `WaterBody` (WaterWorld.swift) places a surface in a scene; EngineRendering draws it
// (SceneRenderer+Water.swift) and EnginePhysics floats `Buoyancy` bodies on it.

/// One Gerstner wave (Tessendorf 2001, "Simulating Ocean Water"; Finch, GPU Gems ch. 1).
/// Its speed follows deep-water dispersion (ω² = g k) times `speed`.
public struct WaterWave: Codable, Equatable, Sendable {
    /// Degrees in the XZ plane the wave travels toward: 0 is +X, 90 is +Z.
    public var direction: Float
    /// Crest to crest, in meters.
    public var wavelength: Float
    /// Half the crest-to-trough height, in meters.
    public var amplitude: Float
    /// 0 sine waves, 1 the sharpest crests that don't loop (shared by the set's waves).
    public var steepness: Float
    /// Multiplies the dispersion speed.
    public var speed: Float
    /// Radians.
    public var phase: Float

    public init(direction: Float = 0, wavelength: Float = 10, amplitude: Float = 0.1, steepness: Float = 0.5, speed: Float = 1,
                phase: Float = 0) {
        self.direction = direction
        self.wavelength = wavelength
        self.amplitude = amplitude
        self.steepness = steepness
        self.speed = speed
        self.phase = phase
    }

    private enum CodingKeys: String, CodingKey { case direction, wavelength, amplitude, steepness, speed, phase }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WaterWave()
        self.init(direction: try c.water(.direction, d.direction), wavelength: try c.water(.wavelength, d.wavelength),
                  amplitude: try c.water(.amplitude, d.amplitude), steepness: try c.water(.steepness, d.steepness),
                  speed: try c.water(.speed, d.speed), phase: try c.water(.phase, d.phase))
    }
}

/// Foam on the shore (where the water is shallow, from the scene's depth) and on wave crests.
public struct WaterFoam: Codable, Equatable, Sendable {
    /// Water depth in meters below which the shore foam starts (0: none).
    public var shoreDepth: Float
    /// 0 no crest foam, 1 foam on every crest (where the surface bunches up).
    public var crests: Float
    /// Overall foam strength.
    public var amount: Float
    /// Linear RGB.
    public var color: Vec3
    /// Size of the foam pattern in meters.
    public var scale: Float

    public init(shoreDepth: Float = 0.6, crests: Float = 0.3, amount: Float = 1, color: Vec3 = Vec3(0.9, 0.92, 0.92), scale: Float = 3) {
        self.shoreDepth = shoreDepth
        self.crests = crests
        self.amount = amount
        self.color = color
        self.scale = scale
    }

    private enum CodingKeys: String, CodingKey { case shoreDepth, crests, amount, color, scale }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WaterFoam()
        self.init(shoreDepth: try c.water(.shoreDepth, d.shoreDepth), crests: try c.water(.crests, d.crests), amount: try c.water(.amount, d.amount),
                  color: try c.water(.color, d.color), scale: try c.water(.scale, d.scale))
    }
}

/// The contents of a `.water` file. Every key is optional.
///
/// Waves: `waves` when it lists any (at most `WaterWaveSet.maxWaves` are used), else eight waves
/// made from `wind` (a wind sea: peak wavelength and height from the wind speed, Pierson and
/// Moskowitz 1964, spread around `windDirection` by `seed`).
public struct WaterProfile: Codable, Equatable, Sendable {
    public var waves: [WaterWave]
    /// m/s at 10 m: sets the generated waves' size (0 flat, 3 a lake, 8 open sea, 15 a storm).
    public var wind: Float
    /// Degrees the generated waves travel toward (0 +X, 90 +Z).
    public var windDirection: Float
    /// Degrees either side of `windDirection` the generated waves spread over.
    public var spread: Float
    /// 0...1: how sharp the generated waves' crests are.
    public var choppiness: Float
    public var seed: Int
    /// Multiplies every wave's height (after generation).
    public var waveScale: Float
    /// Linear RGB the water scatters (its color where it is deep).
    public var color: Vec3
    /// Linear RGB tint of shallow water over its bed.
    public var shallowColor: Vec3
    /// Per meter: how fast each channel is absorbed (Beer-Lambert). Larger is murkier.
    public var absorption: Vec3
    /// Meters: how far you can see into the water (scales `absorption`; 0 keeps it as it is).
    public var clarity: Float
    /// 0.01...0.3: the surface's roughness (blurrier reflections and a wider sun glint).
    public var roughness: Float
    /// How far the bed seen through the water is bent (0 none, 1 strong).
    public var refraction: Float
    /// 0...1: how strongly the surface reflects (Fresnel is applied on top).
    public var reflectivity: Float
    /// Screen-space reflections (of what is on screen), falling back to reflection probes and the sky.
    public var screenSpaceReflections: Bool
    public var foam: WaterFoam
    /// Small ripples on top of the waves: strength (0 none, 1 default) and size in meters.
    public var ripples: Float
    public var rippleScale: Float
    /// m/s along a river (`WaterBody.shape` river); the ripples and foam move with it.
    public var flowSpeed: Float
    /// kg/m³ for buoyancy (1000 fresh water, 1025 the sea).
    public var density: Float
    /// How strongly the water slows floating bodies (multiplies their `Buoyancy` drag).
    public var drag: Float

    public init(waves: [WaterWave] = [], wind: Float = 4, windDirection: Float = 30, spread: Float = 50, choppiness: Float = 0.5, seed: Int = 1,
                waveScale: Float = 1, color: Vec3 = Vec3(0.02, 0.09, 0.12), shallowColor: Vec3 = Vec3(0.75, 0.9, 0.88),
                absorption: Vec3 = Vec3(0.45, 0.09, 0.06), clarity: Float = 0, roughness: Float = 0.06, refraction: Float = 0.5,
                reflectivity: Float = 1, screenSpaceReflections: Bool = true, foam: WaterFoam = WaterFoam(), ripples: Float = 1,
                rippleScale: Float = 1.5, flowSpeed: Float = 1.5, density: Float = 1000, drag: Float = 1) {
        self.waves = waves
        self.wind = wind
        self.windDirection = windDirection
        self.spread = spread
        self.choppiness = choppiness
        self.seed = seed
        self.waveScale = waveScale
        self.color = color
        self.shallowColor = shallowColor
        self.absorption = absorption
        self.clarity = clarity
        self.roughness = roughness
        self.refraction = refraction
        self.reflectivity = reflectivity
        self.screenSpaceReflections = screenSpaceReflections
        self.foam = foam
        self.ripples = ripples
        self.rippleScale = rippleScale
        self.flowSpeed = flowSpeed
        self.density = density
        self.drag = drag
    }

    private enum CodingKeys: String, CodingKey {
        case waves, wind, windDirection, spread, choppiness, seed, waveScale, color, shallowColor, absorption, clarity, roughness,
             refraction, reflectivity, screenSpaceReflections, foam, ripples, rippleScale, flowSpeed, density, drag
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WaterProfile()
        self.init(waves: try c.water(.waves, d.waves), wind: try c.water(.wind, d.wind), windDirection: try c.water(.windDirection, d.windDirection),
                  spread: try c.water(.spread, d.spread), choppiness: try c.water(.choppiness, d.choppiness), seed: try c.water(.seed, d.seed),
                  waveScale: try c.water(.waveScale, d.waveScale), color: try c.water(.color, d.color),
                  shallowColor: try c.water(.shallowColor, d.shallowColor), absorption: try c.water(.absorption, d.absorption),
                  clarity: try c.water(.clarity, d.clarity), roughness: try c.water(.roughness, d.roughness),
                  refraction: try c.water(.refraction, d.refraction), reflectivity: try c.water(.reflectivity, d.reflectivity),
                  screenSpaceReflections: try c.water(.screenSpaceReflections, d.screenSpaceReflections), foam: try c.water(.foam, d.foam),
                  ripples: try c.water(.ripples, d.ripples), rippleScale: try c.water(.rippleScale, d.rippleScale),
                  flowSpeed: try c.water(.flowSpeed, d.flowSpeed), density: try c.water(.density, d.density), drag: try c.water(.drag, d.drag))
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    public static func decode(_ data: Data) throws -> WaterProfile { try AssetJSON.decoder().decode(WaterProfile.self, from: data) }

    /// The absorption per meter the renderer uses (`clarity`, when set, rescales it so the
    /// least-absorbed channel keeps 10% after that many meters).
    public var effectiveAbsorption: Vec3 {
        guard clarity > 0 else { return absorption }
        let least = max(min(absorption.x, absorption.y, absorption.z), 1e-4)
        return absorption * (2.302585 / clarity / least)
    }

    /// The waves this profile makes (explicit ones, else generated from the wind), height-scaled.
    public var resolvedWaves: [WaterWave] {
        var list = waves.isEmpty ? Self.windWaves(wind: wind, direction: windDirection, spread: spread, choppiness: choppiness, seed: seed)
            : Array(waves.prefix(WaterWaveSet.maxWaves))
        for i in list.indices { list[i].amplitude *= max(waveScale, 0) }
        return list
    }

    /// Eight waves of a wind sea: the peak wavelength of a Pierson-Moskowitz spectrum
    /// (ω_p = 0.877 g / U, so λ_p = 2π g / ω_p²) and its significant height (H_s = 0.21 U² / g,
    /// shared so the sum's variance is (H_s / 4)²), then shorter waves down to a ninth of it,
    /// each a little steeper, at directions spread by `seed`.
    public static func windWaves(wind: Float, direction: Float, spread: Float, choppiness: Float, seed: Int) -> [WaterWave] {
        let u = max(wind, 0)
        guard u > 0.01 else { return [] }
        let g = WaterWaveSet.gravity
        let omegaPeak = 0.877 * g / u
        let peak = min(max(2 * Float.pi * g / (omegaPeak * omegaPeak), 0.5), 400)
        let significant = 0.21 * u * u / g
        let ratios: [Float] = [1, 0.74, 0.55, 0.41, 0.3, 0.22, 0.16, 0.11]
        var rng = UInt64(truncatingIfNeeded: seed) &* 0x9E37_79B9_7F4A_7C15 &+ 0x2545_F491_4F6C_DD1D
        func unit() -> Float {
            rng ^= rng >> 12
            rng ^= rng << 25
            rng ^= rng >> 27
            return Float((rng &* 0x2545_F491_4F6C_DD1D) >> 40) / Float(1 << 24)
        }
        var waves: [WaterWave] = []
        for (i, r) in ratios.enumerated() {
            let lambda = peak * r * (0.92 + 0.16 * unit())
            // Spectrum-like energy: most at the peak, falling off as λ^1.5 for shorter waves.
            let weight = powf(r, 1.5)
            let side: Float = i % 2 == 0 ? 1 : -1
            let angle = direction + side * spread * (0.15 + 0.85 * unit()) * (i == 0 ? 0.3 : 1)
            waves.append(WaterWave(direction: angle, wavelength: lambda, amplitude: weight, steepness: min(max(choppiness, 0), 1),
                                   speed: 1, phase: unit() * 2 * .pi))
        }
        // Scale amplitudes so sqrt(Σ a² / 2) = H_s / 4, and keep every wave below breaking (a k < 0.25).
        let variance = waves.reduce(Float(0)) { $0 + $1.amplitude * $1.amplitude / 2 }
        let scale = significant / 4 / max(variance.squareRoot(), 1e-6)
        for i in waves.indices {
            let k = 2 * Float.pi / waves[i].wavelength
            waves[i].amplitude = min(waves[i].amplitude * scale, 0.25 / k)
        }
        return waves
    }

    /// Problems with the profile's values (they are still used, clamped where needed).
    public func validationWarnings() -> [String] {
        var out: [String] = []
        if waves.count > WaterWaveSet.maxWaves { out.append("waves: \(waves.count) listed, only the first \(WaterWaveSet.maxWaves) are used") }
        for (i, w) in waves.enumerated() {
            if w.wavelength < 0.05 || w.wavelength > 1000 { out.append("waves[\(i)].wavelength \(w.wavelength) m is outside 0.05...1000") }
            if w.amplitude < 0 || w.amplitude > w.wavelength / 4 { out.append("waves[\(i)].amplitude \(w.amplitude) m is outside 0...wavelength / 4") }
            if w.steepness < 0 || w.steepness > 1 { out.append("waves[\(i)].steepness \(w.steepness) is outside 0...1") }
            if w.speed < 0 || w.speed > 10 { out.append("waves[\(i)].speed \(w.speed) is outside 0...10") }
        }
        if wind < 0 || wind > 40 { out.append("wind \(wind) m/s is outside 0...40") }
        if spread < 0 || spread > 180 { out.append("spread \(spread)° is outside 0...180") }
        if choppiness < 0 || choppiness > 1 { out.append("choppiness \(choppiness) is outside 0...1") }
        if waveScale < 0 || waveScale > 10 { out.append("waveScale \(waveScale) is outside 0...10") }
        for (name, v) in [("color", color), ("shallowColor", shallowColor), ("foam.color", foam.color)] where min(v.x, v.y, v.z) < 0 || max(v.x, v.y, v.z) > 4 {
            out.append("\(name) is outside 0...4")
        }
        if min(absorption.x, absorption.y, absorption.z) < 0 || max(absorption.x, absorption.y, absorption.z) > 50 { out.append("absorption is outside 0...50 per meter") }
        if clarity < 0 || clarity > 500 { out.append("clarity \(clarity) m is outside 0...500") }
        if roughness < 0.005 || roughness > 0.5 { out.append("roughness \(roughness) is outside 0.005...0.5") }
        if refraction < 0 || refraction > 2 { out.append("refraction \(refraction) is outside 0...2") }
        if reflectivity < 0 || reflectivity > 1 { out.append("reflectivity \(reflectivity) is outside 0...1") }
        if foam.shoreDepth < 0 || foam.shoreDepth > 20 { out.append("foam.shoreDepth \(foam.shoreDepth) m is outside 0...20") }
        if foam.crests < 0 || foam.crests > 1 { out.append("foam.crests \(foam.crests) is outside 0...1") }
        if foam.amount < 0 || foam.amount > 4 { out.append("foam.amount \(foam.amount) is outside 0...4") }
        if foam.scale <= 0 || foam.scale > 100 { out.append("foam.scale \(foam.scale) m is outside 0...100") }
        if ripples < 0 || ripples > 4 { out.append("ripples \(ripples) is outside 0...4") }
        if rippleScale <= 0 || rippleScale > 50 { out.append("rippleScale \(rippleScale) m is outside 0...50") }
        if flowSpeed < 0 || flowSpeed > 30 { out.append("flowSpeed \(flowSpeed) m/s is outside 0...30") }
        if density < 1 || density > 20_000 { out.append("density \(density) kg/m³ is outside 1...20000") }
        if drag < 0 || drag > 20 { out.append("drag \(drag) is outside 0...20") }
        let set = WaterWaveSet(resolvedWaves)
        if set.steepnessSum > 1.0001 { out.append("the waves' crests loop (their steepness adds up past 1); lower steepness or choppiness") }
        return out
    }
}

/// Ready-made profiles (`water.new {preset}`, `water.examples`, `WaterBody.profile` "preset:<name>").
public enum WaterPreset: String, CaseIterable, Sendable {
    /// Open sea in a fresh breeze: long swell, deep blue, foam on the crests.
    case ocean
    /// A calm lake: small waves, green-blue, clear.
    case lake
    /// A small pond: almost still, murky green.
    case pond
    /// A clear river: small choppy waves, fast flow, foam on the banks.
    case river
    /// Shallow tropical lagoon: turquoise, very clear.
    case tropical
    /// A stormy sea: big steep waves, dark, lots of foam.
    case storm
    /// A swamp: brown, opaque, still.
    case swamp

    public var summary: String {
        switch self {
        case .ocean: "open sea in a fresh breeze (8 m/s): long swell, deep blue, crest foam"
        case .lake: "a calm lake (3 m/s wind): small waves, green-blue, clear"
        case .pond: "a small still pond: tiny ripples, murky green"
        case .river: "a clear river: small choppy waves, flowing 1.5 m/s, foam on the banks"
        case .tropical: "a shallow tropical lagoon: turquoise and very clear"
        case .storm: "a stormy sea (15 m/s): big steep waves, dark water, lots of foam"
        case .swamp: "a brown, opaque, still swamp"
        }
    }

    public static func named(_ name: String) -> WaterPreset? {
        WaterPreset(rawValue: name) ?? allCases.first { $0.rawValue.lowercased() == name.lowercased() }
    }

    public var profile: WaterProfile {
        var p = WaterProfile()
        switch self {
        case .ocean:
            p.wind = 8
            p.choppiness = 0.6
            p.color = Vec3(0.01, 0.05, 0.1)
            p.shallowColor = Vec3(0.6, 0.85, 0.85)
            p.absorption = Vec3(0.35, 0.07, 0.045)
            p.foam = WaterFoam(shoreDepth: 1.2, crests: 0.45, amount: 1, scale: 4)
            p.density = 1025
        case .lake:
            p.wind = 3
            p.choppiness = 0.45
            p.color = Vec3(0.02, 0.07, 0.07)
            p.shallowColor = Vec3(0.7, 0.88, 0.8)
            p.absorption = Vec3(0.5, 0.12, 0.1)
            p.foam = WaterFoam(shoreDepth: 0.4, crests: 0.1, amount: 0.7, scale: 2.5)
        case .pond:
            p.wind = 1.2
            p.choppiness = 0.2
            p.color = Vec3(0.03, 0.06, 0.03)
            p.shallowColor = Vec3(0.6, 0.75, 0.5)
            p.absorption = Vec3(0.9, 0.45, 0.6)
            p.roughness = 0.04
            p.ripples = 0.6
            p.foam = WaterFoam(shoreDepth: 0.15, crests: 0, amount: 0.4, color: Vec3(0.75, 0.8, 0.7), scale: 1.5)
        case .river:
            p.wind = 1.5
            p.choppiness = 0.7
            p.color = Vec3(0.03, 0.08, 0.08)
            p.shallowColor = Vec3(0.8, 0.9, 0.85)
            p.absorption = Vec3(0.55, 0.14, 0.12)
            p.ripples = 1.4
            p.rippleScale = 1
            p.flowSpeed = 1.5
            p.foam = WaterFoam(shoreDepth: 0.35, crests: 0.2, amount: 1, scale: 1.5)
        case .tropical:
            p.wind = 3.5
            p.choppiness = 0.5
            p.color = Vec3(0.0, 0.12, 0.16)
            p.shallowColor = Vec3(0.55, 1, 0.92)
            p.absorption = Vec3(0.3, 0.04, 0.03)
            p.roughness = 0.05
            p.foam = WaterFoam(shoreDepth: 0.5, crests: 0.15, amount: 0.9, scale: 3)
            p.density = 1025
        case .storm:
            p.wind = 15
            p.choppiness = 0.85
            p.color = Vec3(0.01, 0.03, 0.04)
            p.shallowColor = Vec3(0.5, 0.65, 0.6)
            p.absorption = Vec3(0.5, 0.15, 0.1)
            p.roughness = 0.1
            p.ripples = 1.6
            p.foam = WaterFoam(shoreDepth: 2, crests: 0.8, amount: 1.4, scale: 5)
            p.density = 1025
        case .swamp:
            p.wind = 0.6
            p.choppiness = 0.1
            p.color = Vec3(0.04, 0.035, 0.015)
            p.shallowColor = Vec3(0.5, 0.45, 0.3)
            p.absorption = Vec3(2.5, 2.8, 3.5)
            p.roughness = 0.08
            p.refraction = 0.2
            p.ripples = 0.4
            p.screenSpaceReflections = true
            p.foam = WaterFoam(shoreDepth: 0.1, crests: 0, amount: 0.3, color: Vec3(0.45, 0.45, 0.35), scale: 1)
        }
        return p
    }
}

/// A profile's waves ready to evaluate: the GPU gets the same numbers (`gpuWaves`), so
/// `displacement` / `height` here match water.vert and water_common.glsl.
///
/// A rest point x0 on the plane moves to
///   P = (x0 + Σ Qᵢ Aᵢ Dᵢ cos θᵢ, Σ Aᵢ sin θᵢ),   θᵢ = kᵢ (Dᵢ · x0) − ωᵢ t + φᵢ,
/// with Qᵢ = steepness / (kᵢ Aᵢ N) (Finch 2004), so the horizontal pinch never folds when the
/// steepnesses stay at or below 1. The height under a world point x solves x0 + Dxz(x0) = x by
/// fixed-point iteration (it converges because the pinch is a contraction while Σ Qᵢ kᵢ Aᵢ < 1).
public struct WaterWaveSet: Equatable, Sendable {
    public static let maxWaves = 8
    public static let gravity: Float = 9.81

    public struct Wave: Equatable, Sendable {
        public var direction: Vec2
        public var k: Float
        public var omega: Float
        public var amplitude: Float
        /// Qᵢ Aᵢ: the horizontal pinch.
        public var pinch: Float
        public var phase: Float
    }

    public var waves: [Wave]

    public init(_ list: [WaterWave]) {
        let used = Array(list.prefix(Self.maxWaves))
        let n = Float(max(used.count, 1))
        waves = used.map { w in
            let k = 2 * Float.pi / max(w.wavelength, 0.05)
            let radians = w.direction * .pi / 180
            let a = max(w.amplitude, 0)
            let q = min(max(w.steepness, 0), 1) / max(k * a * n, 1e-6)
            return Wave(direction: Vec2(cosf(radians), sinf(radians)), k: k, omega: (Self.gravity * k).squareRoot() * max(w.speed, 0),
                        amplitude: a, pinch: q * a, phase: w.phase)
        }
    }

    public init(_ profile: WaterProfile) { self.init(profile.resolvedWaves) }

    /// Σ Qᵢ kᵢ Aᵢ: above 1 the surface folds over itself.
    public var steepnessSum: Float { waves.reduce(0) { $0 + $1.pinch * $1.k } }

    /// The largest height a crest can reach above the rest plane (Σ Aᵢ).
    public var maxAmplitude: Float { waves.reduce(0) { $0 + $1.amplitude } }

    /// Where the rest point `x0` (XZ) moves at `time`: horizontal offset and height.
    public func displacement(x0: Vec2, time: Float) -> Vec3 {
        var d = Vec3.zero
        for w in waves {
            let theta = w.k * (w.direction.x * x0.x + w.direction.y * x0.y) - w.omega * time + w.phase
            let c = cosf(theta), s = sinf(theta)
            d.x += w.pinch * w.direction.x * c
            d.z += w.pinch * w.direction.y * c
            d.y += w.amplitude * s
        }
        return d
    }

    /// The rest point that moves to world XZ `x` (fixed-point iteration).
    public func restPoint(under x: Vec2, time: Float, iterations: Int = 4) -> Vec2 {
        var x0 = x
        for _ in 0..<iterations {
            let d = displacement(x0: x0, time: time)
            x0 = x - Vec2(d.x, d.z)
        }
        return x0
    }

    /// The surface's height above the rest plane under world XZ `x`.
    public func height(at x: Vec2, time: Float) -> Float {
        guard !waves.isEmpty else { return 0 }
        return displacement(x0: restPoint(under: x, time: time), time: time).y
    }

    /// The surface normal at the point that rest point `x0` moved to (the cross product of the
    /// displaced surface's partial derivatives), and the Jacobian of the horizontal map (below
    /// ~0.5 the surface bunches up: crests, where foam forms).
    public func normal(x0: Vec2, time: Float) -> (normal: Vec3, jacobian: Float) {
        var dx = Vec3(1, 0, 0), dz = Vec3(0, 0, 1)
        for w in waves {
            let theta = w.k * (w.direction.x * x0.x + w.direction.y * x0.y) - w.omega * time + w.phase
            let c = cosf(theta), s = sinf(theta)
            let qk = w.pinch * w.k * s
            let ak = w.amplitude * w.k * c
            dx += Vec3(-qk * w.direction.x * w.direction.x, ak * w.direction.x, -qk * w.direction.x * w.direction.y)
            dz += Vec3(-qk * w.direction.x * w.direction.y, ak * w.direction.y, -qk * w.direction.y * w.direction.y)
        }
        let n = normalize(cross(dz, dx))
        return (n, dx.x * dz.z - dx.z * dz.x)
    }

    /// The waves packed for the GPU (`WaterWaveGPU` in water_common.glsl): (dir.x, dir.z, k, ω)
    /// and (amplitude, pinch, phase, 0).
    public var gpuWaves: [(Vec4, Vec4)] {
        waves.map { (Vec4($0.direction.x, $0.direction.y, $0.k, $0.omega), Vec4($0.amplitude, $0.pinch, $0.phase, 0)) }
    }
}

extension KeyedDecodingContainer {
    func water<T: Decodable>(_ key: Key, _ fallback: T) throws -> T { try decodeIfPresent(T.self, forKey: key) ?? fallback }
}
