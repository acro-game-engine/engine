#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Weather (ACRO_NEEDS item 25, Roadmap 9A): the contents of a `.weather` file (JSON, every key
// optional). A profile lists the weather types a zone can have (clear, cloudy, rain, a storm,
// snow, a sandstorm, ash fall, fog ...) and how one follows another: each type lasts between
// `duration[0]` and `duration[1]` seconds and is followed by one of `next` (weights), a Markov
// chain (Richardson 1981's weather generator). `WeatherSchedule` runs the chain from a seed and
// the time, so every server and client computes the same weather for a zone without talking.
//
// ```json
// {"types": [{"base": "clear", "duration": [600, 1800], "next": {"cloudy": 2, "fog": 1}},
//            {"base": "cloudy", "next": {"clear": 1, "lightRain": 2}},
//            {"base": "lightRain", "next": {"cloudy": 1, "heavyRain": 1}},
//            {"base": "heavyRain", "next": {"storm": 1, "lightRain": 2}},
//            {"base": "storm", "lightning": 6, "next": {"heavyRain": 1}},
//            {"base": "fog", "next": {"clear": 1}}],
//  "transitionTime": 60, "windDirection": [1, 0.3], "seed": 7}
// ```
//
// A type names a built-in one with `base` (`WeatherType.builtin`) and changes what it lists; the
// rest of its keys come from that type. Units: seconds, meters, the wind in `Wind` strength units
// (0 calm, 1 windy, 2+ a storm; particles drift `windStrength × 8` m/s).

fileprivate extension KeyedDecodingContainer {
    func v<T: Decodable>(_ key: Key, _ fallback: T) throws -> T { try decodeIfPresent(T.self, forKey: key) ?? fallback }
}

/// What falls from the sky.
public enum PrecipitationKind: String, Codable, CaseIterable, Sendable {
    case none, rain, snow, sand, ash
}

/// One kind of weather: what falls, how the sky, fog and wind look, how surfaces get wet or
/// snowed on, lightning, the ambient sound, a screen-space dust effect, gameplay modifiers, and
/// how long it lasts and what may follow it.
public struct WeatherType: Codable, Equatable, Sendable {
    /// Its name in the profile (what `next` and the schedule refer to).
    public var name: String
    /// The built-in type it started from (nil: none; only for the file's readers).
    public var base: String?

    // Precipitation.
    public var precipitation: PrecipitationKind
    /// 0 none ... 1 the heaviest (drops, flakes or grains per cubic meter scale with it).
    public var intensity: Float

    // Sky.
    /// The cloud layer's coverage (0 clear ... 1 overcast) and type (0 stratus ... 1 cumulus).
    public var cloudCoverage: Float
    public var cloudType: Float
    /// Multiplies the clouds' optical density.
    public var cloudDensity: Float
    /// 0 ... 1: how dark the clouds' undersides get (a storm's bases).
    public var cloudDarkness: Float
    /// 0 ... 1: grey curtains of rain below the thickest clouds.
    public var rainShafts: Float
    /// Multiplies the direct sun or moon light (a thick overcast lets less through).
    public var sunlight: Float
    /// Multiplies the sky's ambient light.
    public var ambient: Float

    // Fog.
    /// Exponential fog added near the ground (per meter: 0.002 haze, 0.02 fog, 0.06 a whiteout).
    public var fogDensity: Float
    /// The fog's color (linear rgb), multiplied by the sky's light.
    public var fogColor: Vec3

    // Wind.
    /// `Wind` strength: 0 calm, 0.5 a breeze, 1 windy, 2+ a storm (foliage, clouds, particles).
    public var windStrength: Float
    /// 0 ... 1: how much gusts come and go.
    public var gustiness: Float

    // Surfaces.
    /// How wet surfaces under the open sky get (0 dry ... 1 soaked): darker, glossier.
    public var wetness: Float
    /// 0 ... 1: standing water in flat, low spots (mirror-like, with rain ripples).
    public var puddles: Float
    /// How much snow covers upward-facing surfaces under the open sky (0 ... 1); with ash falling, settled ash.
    public var snowCover: Float

    // Lightning.
    /// Flashes per minute (0: none).
    public var lightning: Float
    /// How bright a flash lights the scene.
    public var lightningBrightness: Float

    // Screen.
    /// 0 ... 1: blowing dust, sand or ash in the air between the camera and the scene.
    public var dust: Float
    /// The dust's color (linear rgb).
    public var dustColor: Vec3

    // Sound.
    /// The ambient loop: "builtin:rain", "builtin:heavyRain", "builtin:wind", "builtin:sand",
    /// "builtin:ash" or an audio asset ("asset:<id>" / a path under Assets/); "" none.
    public var sound: String
    public var soundVolume: Float

    // Schedule.
    /// Seconds it lasts: a random length between the two (the schedule's seed picks it).
    public var duration: Vec2
    /// What may follow it, by weight (`{"rain": 2, "cloudy": 1}`); empty: any type, by `weight`.
    public var next: [String: Float]
    /// How likely the chain starts in it (and how likely it follows a type with no `next`).
    public var weight: Float

    // Gameplay.
    /// Multipliers games read (`WeatherNode.modifier`), e.g. `{"visibility": 0.4, "aggroRadius": 0.6}`.
    /// `aggroRadius` scales mobs' aggro radius (`MobBehavior`) where the weather is.
    public var modifiers: [String: Float]

    public init(name: String, base: String? = nil, precipitation: PrecipitationKind = .none, intensity: Float = 0,
                cloudCoverage: Float = 0.3, cloudType: Float = 0.55, cloudDensity: Float = 1, cloudDarkness: Float = 0, rainShafts: Float = 0,
                sunlight: Float = 1, ambient: Float = 1, fogDensity: Float = 0, fogColor: Vec3 = Vec3(0.75, 0.78, 0.82),
                windStrength: Float = 0.4, gustiness: Float = 0.4, wetness: Float = 0, puddles: Float = 0, snowCover: Float = 0,
                lightning: Float = 0, lightningBrightness: Float = 1, dust: Float = 0, dustColor: Vec3 = Vec3(0.6, 0.5, 0.36),
                sound: String = "", soundVolume: Float = 1, duration: Vec2 = Vec2(600, 1800), next: [String: Float] = [:],
                weight: Float = 1, modifiers: [String: Float] = [:]) {
        self.name = name
        self.base = base
        self.precipitation = precipitation
        self.intensity = intensity
        self.cloudCoverage = cloudCoverage
        self.cloudType = cloudType
        self.cloudDensity = cloudDensity
        self.cloudDarkness = cloudDarkness
        self.rainShafts = rainShafts
        self.sunlight = sunlight
        self.ambient = ambient
        self.fogDensity = fogDensity
        self.fogColor = fogColor
        self.windStrength = windStrength
        self.gustiness = gustiness
        self.wetness = wetness
        self.puddles = puddles
        self.snowCover = snowCover
        self.lightning = lightning
        self.lightningBrightness = lightningBrightness
        self.dust = dust
        self.dustColor = dustColor
        self.sound = sound
        self.soundVolume = soundVolume
        self.duration = duration
        self.next = next
        self.weight = weight
        self.modifiers = modifiers
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case name, base, precipitation, intensity, cloudCoverage, cloudType, cloudDensity, cloudDarkness, rainShafts, sunlight, ambient
        case fogDensity, fogColor, windStrength, gustiness, wetness, puddles, snowCover, lightning, lightningBrightness, dust, dustColor
        case sound, soundVolume, duration, next, weight, modifiers
    }

    /// Missing keys come from `base` (a built-in type), else from a calm clear sky.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let base = try c.decodeIfPresent(String.self, forKey: .base)
        let name = try c.decodeIfPresent(String.self, forKey: .name) ?? base ?? "clear"
        var d = WeatherType(name: name)
        if let base {
            guard let builtin = WeatherType.builtin(base) else {
                throw DecodingError.dataCorruptedError(forKey: .base, in: c, debugDescription:
                    "unknown weather type '\(base)' (built-in: \(WeatherType.builtinNames.joined(separator: ", ")))")
            }
            d = builtin
        }
        self.init(name: name, base: base, precipitation: try c.v(.precipitation, d.precipitation), intensity: try c.v(.intensity, d.intensity),
                  cloudCoverage: try c.v(.cloudCoverage, d.cloudCoverage), cloudType: try c.v(.cloudType, d.cloudType),
                  cloudDensity: try c.v(.cloudDensity, d.cloudDensity), cloudDarkness: try c.v(.cloudDarkness, d.cloudDarkness),
                  rainShafts: try c.v(.rainShafts, d.rainShafts), sunlight: try c.v(.sunlight, d.sunlight), ambient: try c.v(.ambient, d.ambient),
                  fogDensity: try c.v(.fogDensity, d.fogDensity), fogColor: try c.v(.fogColor, d.fogColor),
                  windStrength: try c.v(.windStrength, d.windStrength), gustiness: try c.v(.gustiness, d.gustiness),
                  wetness: try c.v(.wetness, d.wetness), puddles: try c.v(.puddles, d.puddles), snowCover: try c.v(.snowCover, d.snowCover),
                  lightning: try c.v(.lightning, d.lightning), lightningBrightness: try c.v(.lightningBrightness, d.lightningBrightness),
                  dust: try c.v(.dust, d.dust), dustColor: try c.v(.dustColor, d.dustColor), sound: try c.v(.sound, d.sound),
                  soundVolume: try c.v(.soundVolume, d.soundVolume), duration: try c.v(.duration, d.duration), next: try c.v(.next, d.next),
                  weight: try c.v(.weight, d.weight), modifiers: try c.v(.modifiers, d.modifiers))
    }

    /// Problems worth a warning (empty: none).
    public func validationWarnings(known: Set<String>) -> [String] {
        var w: [String] = []
        func range(_ value: Float, _ name: String, _ r: ClosedRange<Float>) {
            if !value.isFinite || !r.contains(value) { w.append("\(self.name).\(name) \(value) is outside \(r.lowerBound)...\(r.upperBound)") }
        }
        range(intensity, "intensity", 0...1)
        range(cloudCoverage, "cloudCoverage", 0...1)
        range(cloudType, "cloudType", 0...1)
        range(cloudDensity, "cloudDensity", 0...10)
        range(cloudDarkness, "cloudDarkness", 0...1)
        range(rainShafts, "rainShafts", 0...1)
        range(sunlight, "sunlight", 0...2)
        range(ambient, "ambient", 0...4)
        range(fogDensity, "fogDensity", 0...0.5)
        range(windStrength, "windStrength", 0...10)
        range(gustiness, "gustiness", 0...1)
        range(wetness, "wetness", 0...1)
        range(puddles, "puddles", 0...1)
        range(snowCover, "snowCover", 0...1)
        range(lightning, "lightning", 0...120)
        range(dust, "dust", 0...1)
        range(soundVolume, "soundVolume", 0...4)
        range(weight, "weight", 0...1000)
        if !(duration.x > 0 && duration.y >= duration.x) { w.append("\(name).duration \(duration.x)...\(duration.y) should be positive and ascending") }
        if duration.x < 10 { w.append("\(name).duration below 10 s changes the weather faster than it can blend") }
        for (target, weight) in next.sorted(by: { $0.key < $1.key }) {
            if !known.contains(target) { w.append("\(name).next names '\(target)', which isn't a type of this profile") }
            if !(weight >= 0) { w.append("\(name).next['\(target)'] weight \(weight) is negative") }
        }
        if precipitation == .none && intensity > 0 { w.append("\(name) has an intensity but no precipitation") }
        if precipitation != .none && intensity == 0 { w.append("\(name) has \(precipitation.rawValue) with intensity 0 (nothing falls)") }
        if precipitation == .snow && wetness > 0.5 { w.append("\(name): snow with wetness above 0.5 looks like rain on the ground") }
        return w
    }
}

extension WeatherType {
    /// The built-in types, by name: clear, cloudy, overcast, lightRain, heavyRain, storm, snow,
    /// blizzard, sandstorm, ashfall, fog.
    public static let builtinNames = ["clear", "cloudy", "overcast", "lightRain", "heavyRain", "storm", "snow", "blizzard", "sandstorm",
                                      "ashfall", "fog"]

    /// A built-in type (nil for an unknown name; case-insensitive).
    public static func builtin(_ name: String) -> WeatherType? {
        guard let key = builtinNames.first(where: { $0.lowercased() == name.lowercased() }) else { return nil }
        switch key {
        case "clear":
            return WeatherType(name: key, cloudCoverage: 0.25, windStrength: 0.35, gustiness: 0.3, duration: Vec2(900, 2700))
        case "cloudy":
            return WeatherType(name: key, cloudCoverage: 0.62, cloudType: 0.6, sunlight: 0.85, windStrength: 0.6, gustiness: 0.5,
                               duration: Vec2(600, 1800))
        case "overcast":
            return WeatherType(name: key, cloudCoverage: 0.92, cloudType: 0.25, cloudDensity: 1.3, cloudDarkness: 0.25, sunlight: 0.45,
                               ambient: 0.85, fogDensity: 0.002, windStrength: 0.6, duration: Vec2(600, 1800))
        case "lightRain":
            return WeatherType(name: key, precipitation: .rain, intensity: 0.35, cloudCoverage: 0.85, cloudType: 0.35, cloudDensity: 1.3,
                               cloudDarkness: 0.35, rainShafts: 0.3, sunlight: 0.45, ambient: 0.8, fogDensity: 0.004,
                               fogColor: Vec3(0.62, 0.66, 0.7), windStrength: 0.6, gustiness: 0.5, wetness: 0.75, puddles: 0.3,
                               sound: "builtin:rain", soundVolume: 0.6, duration: Vec2(480, 1500), modifiers: ["visibility": 0.85])
        case "heavyRain":
            return WeatherType(name: key, precipitation: .rain, intensity: 0.8, cloudCoverage: 0.97, cloudType: 0.4, cloudDensity: 1.7,
                               cloudDarkness: 0.6, rainShafts: 0.7, sunlight: 0.25, ambient: 0.6, fogDensity: 0.01,
                               fogColor: Vec3(0.5, 0.54, 0.58), windStrength: 1.1, gustiness: 0.6, wetness: 1, puddles: 0.75,
                               sound: "builtin:heavyRain", soundVolume: 0.9, duration: Vec2(300, 1200),
                               modifiers: ["visibility": 0.6, "aggroRadius": 0.85])
        case "storm":
            return WeatherType(name: key, precipitation: .rain, intensity: 1, cloudCoverage: 1, cloudType: 0.85, cloudDensity: 2.2,
                               cloudDarkness: 0.85, rainShafts: 1, sunlight: 0.12, ambient: 0.45, fogDensity: 0.014,
                               fogColor: Vec3(0.38, 0.41, 0.46), windStrength: 2, gustiness: 0.8, wetness: 1, puddles: 1, lightning: 5,
                               lightningBrightness: 1, sound: "builtin:heavyRain", soundVolume: 1, duration: Vec2(240, 900),
                               modifiers: ["visibility": 0.5, "aggroRadius": 0.8])
        case "snow":
            return WeatherType(name: key, precipitation: .snow, intensity: 0.55, cloudCoverage: 0.9, cloudType: 0.25, cloudDensity: 1.2,
                               cloudDarkness: 0.15, sunlight: 0.5, ambient: 0.95, fogDensity: 0.006, fogColor: Vec3(0.82, 0.85, 0.9),
                               windStrength: 0.4, gustiness: 0.4, wetness: 0.15, snowCover: 0.9, sound: "builtin:wind",
                               soundVolume: 0.25, duration: Vec2(600, 2400), modifiers: ["visibility": 0.75])
        case "blizzard":
            return WeatherType(name: key, precipitation: .snow, intensity: 1, cloudCoverage: 1, cloudType: 0.3, cloudDensity: 1.8,
                               cloudDarkness: 0.35, sunlight: 0.25, ambient: 0.9, fogDensity: 0.03, fogColor: Vec3(0.85, 0.88, 0.93),
                               windStrength: 2.4, gustiness: 0.8, wetness: 0.1, snowCover: 1, dust: 0.35, dustColor: Vec3(0.9, 0.93, 0.97),
                               sound: "builtin:wind", soundVolume: 1, duration: Vec2(300, 1200),
                               modifiers: ["visibility": 0.35, "aggroRadius": 0.6])
        case "sandstorm":
            return WeatherType(name: key, precipitation: .sand, intensity: 0.9, cloudCoverage: 0.35, cloudType: 0.4, sunlight: 0.45,
                               ambient: 0.85, fogDensity: 0.018, fogColor: Vec3(0.72, 0.55, 0.36), windStrength: 2.6, gustiness: 0.75,
                               dust: 0.85, dustColor: Vec3(0.74, 0.56, 0.36), sound: "builtin:sand", soundVolume: 1,
                               duration: Vec2(300, 1200), modifiers: ["visibility": 0.3, "aggroRadius": 0.55])
        case "ashfall":
            return WeatherType(name: key, precipitation: .ash, intensity: 0.7, cloudCoverage: 0.85, cloudType: 0.3, cloudDensity: 1.4,
                               cloudDarkness: 0.5, sunlight: 0.4, ambient: 0.75, fogDensity: 0.01, fogColor: Vec3(0.42, 0.36, 0.33),
                               windStrength: 0.5, gustiness: 0.5, snowCover: 0.55, dust: 0.45, dustColor: Vec3(0.3, 0.27, 0.26),
                               sound: "builtin:ash", soundVolume: 0.5, duration: Vec2(600, 2400), modifiers: ["visibility": 0.6])
        case "fog":
            return WeatherType(name: key, cloudCoverage: 0.75, cloudType: 0.1, cloudDensity: 0.9, sunlight: 0.55, ambient: 0.95,
                               fogDensity: 0.035, fogColor: Vec3(0.8, 0.82, 0.85), windStrength: 0.1, gustiness: 0.2, wetness: 0.25,
                               duration: Vec2(300, 1200), modifiers: ["visibility": 0.35, "aggroRadius": 0.6])
        default:
            return nil
        }
    }
}

/// A `.weather` file: the weather types of a zone and how they follow each other.
public struct WeatherProfile: Codable, Equatable, Sendable {
    public var types: [WeatherType]
    /// Seconds one type blends into the next.
    public var transitionTime: Float
    /// Where the wind blows toward on the ground plane (x, z).
    public var windDirection: Vec2
    /// Mixed with the zone's name: the schedule's seed.
    public var seed: Int
    /// Seconds surfaces take to get wet under rain (to 63%) and to dry again.
    public var wettingTime: Float
    public var dryingTime: Float
    /// Seconds snow takes to settle (to 63%) and to melt again.
    public var snowingTime: Float
    public var meltingTime: Float

    public init(types: [WeatherType] = [WeatherType.builtin("clear")!], transitionTime: Float = 60, windDirection: Vec2 = Vec2(1, 0.3),
                seed: Int = 1, wettingTime: Float = 90, dryingTime: Float = 600, snowingTime: Float = 300, meltingTime: Float = 1200) {
        self.types = types
        self.transitionTime = transitionTime
        self.windDirection = windDirection
        self.seed = seed
        self.wettingTime = wettingTime
        self.dryingTime = dryingTime
        self.snowingTime = snowingTime
        self.meltingTime = meltingTime
    }

    private enum CodingKeys: String, CodingKey { case types, transitionTime, windDirection, seed, wettingTime, dryingTime, snowingTime, meltingTime }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WeatherProfile()
        self.init(types: try c.v(.types, d.types), transitionTime: try c.v(.transitionTime, d.transitionTime),
                  windDirection: try c.v(.windDirection, d.windDirection), seed: try c.v(.seed, d.seed),
                  wettingTime: try c.v(.wettingTime, d.wettingTime), dryingTime: try c.v(.dryingTime, d.dryingTime),
                  snowingTime: try c.v(.snowingTime, d.snowingTime), meltingTime: try c.v(.meltingTime, d.meltingTime))
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }
    public static func decode(_ data: Data) throws -> WeatherProfile { try AssetJSON.decoder().decode(WeatherProfile.self, from: data) }

    /// The type named `name` (case-sensitive first, then case-insensitive).
    public func type(named name: String) -> WeatherType? {
        types.first { $0.name == name } ?? types.first { $0.name.lowercased() == name.lowercased() }
    }

    /// Problems worth a warning (empty: none).
    public func validationWarnings() -> [String] {
        var w: [String] = []
        if types.isEmpty { w.append("types is empty: the zone is always clear") }
        let names = types.map(\.name)
        if Set(names).count != names.count { w.append("type names repeat: \(names.joined(separator: ", "))") }
        let known = Set(names)
        for type in types { w += type.validationWarnings(known: known) }
        if !(transitionTime >= 0 && transitionTime <= 3600) { w.append("transitionTime \(transitionTime) is outside 0...3600 s") }
        for (name, value) in [("wettingTime", wettingTime), ("dryingTime", dryingTime), ("snowingTime", snowingTime), ("meltingTime", meltingTime)]
            where !(value > 0) { w.append("\(name) \(value) should be positive") }
        if types.allSatisfy({ $0.weight <= 0 }) && !types.isEmpty { w.append("every type has weight 0: the chain starts in the first type") }
        // Types nothing leads to (beyond the start).
        let reachable = Set(types.flatMap { $0.next.isEmpty ? names : Array($0.next.keys) })
        for type in types where !reachable.contains(type.name) && type.weight <= 0 {
            w.append("\(type.name) never happens: no type leads to it and its weight is 0")
        }
        return w
    }
}

/// Built-in weather profiles: a temperate default and the Acro zones' climates.
public enum WeatherPreset: String, CaseIterable, Sendable {
    /// Mostly fair, some cloud, showers now and then, an occasional storm or fog.
    case temperate
    /// Greyhollow: rain most of the time, from drizzle to storms with lightning.
    case greyhollow
    /// Frostquill: snow, sometimes a blizzard, clear frosty spells.
    case frostquill
    /// The Pale Reaches: pale fog and light snow.
    case paleReaches
    /// Saltpan Flats: hot and clear, with sandstorms.
    case saltpanFlats
    /// The Blackglass Waste: ash falling from a dark sky.
    case blackglassWaste
    /// Always clear (no schedule changes).
    case clear
    /// One type each, never changing: for scenes, previews and tests.
    case rain, storm, snow, sandstorm, ashfall, fog

    public var summary: String {
        switch self {
        case .temperate: "fair, cloudy, showers, an occasional storm or fog"
        case .greyhollow: "Greyhollow: rain most of the time, drizzle to storms with lightning"
        case .frostquill: "Frostquill: snow and blizzards with clear frosty spells"
        case .paleReaches: "the Pale Reaches: pale fog and light snow"
        case .saltpanFlats: "Saltpan Flats: hot and clear with sandstorms"
        case .blackglassWaste: "the Blackglass Waste: ash falling from a dark sky"
        case .clear: "always clear"
        case .rain: "always heavy rain"
        case .storm: "always a thunderstorm"
        case .snow: "always snowing"
        case .sandstorm: "always a sandstorm"
        case .ashfall: "always ash fall"
        case .fog: "always fog"
        }
    }

    public var profile: WeatherProfile {
        func t(_ base: String, _ next: [String: Float] = [:], weight: Float = 1, _ change: (inout WeatherType) -> Void = { _ in }) -> WeatherType {
            var type = WeatherType.builtin(base)!
            type.base = base
            type.next = next
            type.weight = weight
            change(&type)
            return type
        }
        func only(_ base: String) -> WeatherProfile {
            WeatherProfile(types: [t(base, [base: 1]) { $0.duration = Vec2(3600, 3600) }], transitionTime: 30)
        }
        switch self {
        case .temperate:
            return WeatherProfile(types: [
                t("clear", ["cloudy": 3, "fog": 0.5], weight: 3),
                t("cloudy", ["clear": 2, "lightRain": 2, "overcast": 1], weight: 2),
                t("overcast", ["cloudy": 1, "lightRain": 2]),
                t("lightRain", ["cloudy": 2, "heavyRain": 1]),
                t("heavyRain", ["lightRain": 2, "storm": 1], weight: 0.5),
                t("storm", ["heavyRain": 1], weight: 0.2),
                t("fog", ["clear": 1, "cloudy": 1], weight: 0.5),
            ], seed: 1)
        case .greyhollow:
            return WeatherProfile(types: [
                t("overcast", ["lightRain": 3, "fog": 1], weight: 2),
                t("lightRain", ["heavyRain": 2, "overcast": 1], weight: 3),
                t("heavyRain", ["storm": 1, "lightRain": 2], weight: 2),
                t("storm", ["heavyRain": 1], weight: 1),
                t("fog", ["overcast": 1, "lightRain": 1], weight: 1),
            ], windDirection: Vec2(0.4, 1), seed: 11)
        case .frostquill:
            return WeatherProfile(types: [
                t("clear", ["snow": 2, "cloudy": 1]) { $0.snowCover = 0.85; $0.wetness = 0; $0.fogColor = Vec3(0.85, 0.88, 0.95) },
                t("cloudy", ["snow": 3, "clear": 1]) { $0.snowCover = 0.85 },
                t("snow", ["blizzard": 1, "cloudy": 2], weight: 3),
                t("blizzard", ["snow": 1], weight: 1),
            ], windDirection: Vec2(-1, 0.2), seed: 23, snowingTime: 240, meltingTime: 14400)
        case .paleReaches:
            return WeatherProfile(types: [
                t("fog", ["snow": 1, "overcast": 1], weight: 3) { $0.fogColor = Vec3(0.86, 0.88, 0.9); $0.snowCover = 0.5 },
                t("overcast", ["fog": 2, "snow": 1], weight: 1) { $0.snowCover = 0.5 },
                t("snow", ["fog": 2], weight: 2) { $0.intensity = 0.35; $0.snowCover = 0.7 },
            ], windDirection: Vec2(0.2, -1), seed: 31, meltingTime: 7200)
        case .saltpanFlats:
            return WeatherProfile(types: [
                t("clear", ["sandstorm": 1, "cloudy": 0.5], weight: 4) { $0.cloudCoverage = 0.1; $0.fogColor = Vec3(0.85, 0.75, 0.6) },
                t("cloudy", ["clear": 1, "sandstorm": 1]) { $0.cloudCoverage = 0.45 },
                t("sandstorm", ["clear": 1], weight: 1.5),
            ], windDirection: Vec2(1, -0.2), seed: 41)
        case .blackglassWaste:
            return WeatherProfile(types: [
                t("ashfall", ["overcast": 1], weight: 3),
                t("overcast", ["ashfall": 2]) { $0.fogColor = Vec3(0.45, 0.38, 0.34); $0.cloudDarkness = 0.45 },
            ], windDirection: Vec2(-0.5, -1), seed: 53)
        case .clear: return only("clear")
        case .rain: return only("heavyRain")
        case .storm: return only("storm")
        case .snow: return only("snow")
        case .sandstorm: return only("sandstorm")
        case .ashfall: return only("ashfall")
        case .fog: return only("fog")
        }
    }

    /// "preset:<name>" keys are case-insensitive.
    public static func named(_ name: String) -> WeatherPreset? {
        allCases.first { $0.rawValue.lowercased() == name.lowercased() }
    }
}
