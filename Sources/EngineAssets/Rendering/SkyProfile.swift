#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Sky profiles (ACRO_NEEDS item 23, Roadmap 4A): the contents of a `.sky` file (JSON, every key
// optional) describe a physically based atmosphere, a volumetric cloud layer and tints by time of
// day. `SceneEnvironment.sky = .atmosphere` draws it; `SceneEnvironment.skyProfile` names the
// scene's profile and `SkyVolume`s blend zone profiles over it while the camera is inside them
// (the `PostFXVolume` pattern). `SkyResolver` turns profile + `TimeOfDay` into the frame's sun,
// moon, light colors, ambient, fog and exposure.
//
// ```json
// {"atmosphere": {"mieScattering": 12, "groundAlbedo": [0.4, 0.4, 0.45]},
//  "clouds": {"coverage": 0.6, "type": 0.8, "windSpeed": 20},
//  "tints": [{"hour": 6, "sky": [1, 0.9, 0.8], "exposure": 0.3}, {"hour": 12}, {"hour": 19, "sun": [1, 0.7, 0.5]}]}
// ```
//
// Units: altitudes and radii in kilometers, scattering and absorption coefficients per
// megameter (1/Mm = 0.001/km; Hillaire 2020's Earth values), cloud heights and wind in meters,
// the sun's illuminance in the engine's light units (a `DirectionalLight` intensity of 3 is a
// bright day).

fileprivate extension KeyedDecodingContainer {
    func v<T: Decodable>(_ key: Key, _ fallback: T) throws -> T { try decodeIfPresent(T.self, forKey: key) ?? fallback }
}

/// The air of a `SkyProfile` (Hillaire 2020, "A Scalable and Production Ready Sky and Atmosphere
/// Rendering Technique"; Bruneton and Neyret 2008): Rayleigh and Mie scattering with exponential
/// density profiles, an ozone layer, a ground, and the sun and moon that light it.
public struct SkyAtmosphere: Codable, Equatable, Sendable {
    /// Kilometers (Earth: 6360).
    public var planetRadius: Float
    /// Kilometers of air above the ground (Earth: 100).
    public var atmosphereHeight: Float
    /// Rayleigh scattering per megameter at the ground, per channel (Earth: 5.802, 13.558, 33.1: the blue sky).
    public var rayleighScattering: Vec3
    /// Kilometers over which the Rayleigh density falls by e (Earth: 8).
    public var rayleighScaleHeight: Float
    /// Mie (haze, dust) scattering per megameter at the ground (Earth: 3.996). Higher: paler, hazier sky.
    public var mieScattering: Float
    /// Mie absorption per megameter (Earth: 0.444). Higher: darker, smoggy haze.
    public var mieAbsorption: Float
    /// Tints the haze's scattering (1, 1, 1: white haze; reddish: dust).
    public var mieColor: Vec3
    /// Kilometers over which the Mie density falls by e (Earth: 1.2).
    public var mieScaleHeight: Float
    /// Henyey-Greenstein g of the haze: the glow around the sun (Earth: 0.8).
    public var mieAnisotropy: Float
    /// Ozone absorption per megameter at its peak (Earth: 0.65, 1.881, 0.085: deepens the blue at dusk).
    public var ozoneAbsorption: Vec3
    /// Ground reflectance seen from above (light bounced into the sky).
    public var groundAlbedo: Vec3
    /// Strength of the multiple-scattering term (1: physical; 0: single scattering only).
    public var multipleScattering: Float
    /// The sun's illuminance at the top of the atmosphere, in light units (3: a bright day).
    public var sunIlluminance: Float
    /// The sun's color outside the atmosphere (the air reddens it toward the horizon).
    public var sunColor: Vec3
    /// The sun's angular diameter in degrees (Earth: 0.545; bigger looks stylized).
    public var sunDiameter: Float
    /// The sun disk's brightness relative to its illuminance spread over the disk (lower keeps bloom calm).
    public var sunDiskIntensity: Float
    /// The full moon's illuminance (the moonlight at night), in light units.
    public var moonIlluminance: Float
    public var moonColor: Vec3
    /// The moon's angular diameter in degrees (Earth: 0.52).
    public var moonDiameter: Float
    /// Brightness of the stars (0: none).
    public var starBrightness: Float
    /// Light of the night sky itself (airglow and starlight), added so nights are never black.
    public var nightSkyColor: Vec3
    /// Multiplies distances for aerial perspective (the haze between the eye and the world): above 1
    /// exaggerates it for game-sized worlds.
    public var aerialPerspectiveScale: Float

    public init(planetRadius: Float = 6360, atmosphereHeight: Float = 100, rayleighScattering: Vec3 = Vec3(5.802, 13.558, 33.1),
                rayleighScaleHeight: Float = 8, mieScattering: Float = 3.996, mieAbsorption: Float = 0.444, mieColor: Vec3 = Vec3(1, 1, 1),
                mieScaleHeight: Float = 1.2, mieAnisotropy: Float = 0.8, ozoneAbsorption: Vec3 = Vec3(0.65, 1.881, 0.085),
                groundAlbedo: Vec3 = Vec3(0.3, 0.3, 0.3), multipleScattering: Float = 1, sunIlluminance: Float = 3,
                sunColor: Vec3 = Vec3(1, 1, 1), sunDiameter: Float = 0.9, sunDiskIntensity: Float = 1, moonIlluminance: Float = 0.08,
                moonColor: Vec3 = Vec3(0.75, 0.82, 1), moonDiameter: Float = 1.6, starBrightness: Float = 1,
                nightSkyColor: Vec3 = Vec3(0.0006, 0.0009, 0.0018), aerialPerspectiveScale: Float = 4) {
        self.planetRadius = planetRadius
        self.atmosphereHeight = atmosphereHeight
        self.rayleighScattering = rayleighScattering
        self.rayleighScaleHeight = rayleighScaleHeight
        self.mieScattering = mieScattering
        self.mieAbsorption = mieAbsorption
        self.mieColor = mieColor
        self.mieScaleHeight = mieScaleHeight
        self.mieAnisotropy = mieAnisotropy
        self.ozoneAbsorption = ozoneAbsorption
        self.groundAlbedo = groundAlbedo
        self.multipleScattering = multipleScattering
        self.sunIlluminance = sunIlluminance
        self.sunColor = sunColor
        self.sunDiameter = sunDiameter
        self.sunDiskIntensity = sunDiskIntensity
        self.moonIlluminance = moonIlluminance
        self.moonColor = moonColor
        self.moonDiameter = moonDiameter
        self.starBrightness = starBrightness
        self.nightSkyColor = nightSkyColor
        self.aerialPerspectiveScale = aerialPerspectiveScale
    }

    private enum CodingKeys: String, CodingKey {
        case planetRadius, atmosphereHeight, rayleighScattering, rayleighScaleHeight, mieScattering, mieAbsorption, mieColor
        case mieScaleHeight, mieAnisotropy, ozoneAbsorption, groundAlbedo, multipleScattering, sunIlluminance, sunColor
        case sunDiameter, sunDiskIntensity, moonIlluminance, moonColor, moonDiameter, starBrightness, nightSkyColor, aerialPerspectiveScale
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SkyAtmosphere()
        self.init(planetRadius: try c.v(.planetRadius, d.planetRadius), atmosphereHeight: try c.v(.atmosphereHeight, d.atmosphereHeight),
                  rayleighScattering: try c.v(.rayleighScattering, d.rayleighScattering),
                  rayleighScaleHeight: try c.v(.rayleighScaleHeight, d.rayleighScaleHeight),
                  mieScattering: try c.v(.mieScattering, d.mieScattering), mieAbsorption: try c.v(.mieAbsorption, d.mieAbsorption),
                  mieColor: try c.v(.mieColor, d.mieColor), mieScaleHeight: try c.v(.mieScaleHeight, d.mieScaleHeight),
                  mieAnisotropy: try c.v(.mieAnisotropy, d.mieAnisotropy), ozoneAbsorption: try c.v(.ozoneAbsorption, d.ozoneAbsorption),
                  groundAlbedo: try c.v(.groundAlbedo, d.groundAlbedo), multipleScattering: try c.v(.multipleScattering, d.multipleScattering),
                  sunIlluminance: try c.v(.sunIlluminance, d.sunIlluminance), sunColor: try c.v(.sunColor, d.sunColor),
                  sunDiameter: try c.v(.sunDiameter, d.sunDiameter), sunDiskIntensity: try c.v(.sunDiskIntensity, d.sunDiskIntensity),
                  moonIlluminance: try c.v(.moonIlluminance, d.moonIlluminance), moonColor: try c.v(.moonColor, d.moonColor),
                  moonDiameter: try c.v(.moonDiameter, d.moonDiameter), starBrightness: try c.v(.starBrightness, d.starBrightness),
                  nightSkyColor: try c.v(.nightSkyColor, d.nightSkyColor),
                  aerialPerspectiveScale: try c.v(.aerialPerspectiveScale, d.aerialPerspectiveScale))
    }

    func blended(to o: SkyAtmosphere, _ t: Float) -> SkyAtmosphere {
        func m(_ a: Float, _ b: Float) -> Float { a + (b - a) * t }
        func m(_ a: Vec3, _ b: Vec3) -> Vec3 { a + (b - a) * t }
        return SkyAtmosphere(
            planetRadius: m(planetRadius, o.planetRadius), atmosphereHeight: m(atmosphereHeight, o.atmosphereHeight),
            rayleighScattering: m(rayleighScattering, o.rayleighScattering), rayleighScaleHeight: m(rayleighScaleHeight, o.rayleighScaleHeight),
            mieScattering: m(mieScattering, o.mieScattering), mieAbsorption: m(mieAbsorption, o.mieAbsorption), mieColor: m(mieColor, o.mieColor),
            mieScaleHeight: m(mieScaleHeight, o.mieScaleHeight), mieAnisotropy: m(mieAnisotropy, o.mieAnisotropy),
            ozoneAbsorption: m(ozoneAbsorption, o.ozoneAbsorption), groundAlbedo: m(groundAlbedo, o.groundAlbedo),
            multipleScattering: m(multipleScattering, o.multipleScattering), sunIlluminance: m(sunIlluminance, o.sunIlluminance),
            sunColor: m(sunColor, o.sunColor), sunDiameter: m(sunDiameter, o.sunDiameter), sunDiskIntensity: m(sunDiskIntensity, o.sunDiskIntensity),
            moonIlluminance: m(moonIlluminance, o.moonIlluminance), moonColor: m(moonColor, o.moonColor), moonDiameter: m(moonDiameter, o.moonDiameter),
            starBrightness: m(starBrightness, o.starBrightness), nightSkyColor: m(nightSkyColor, o.nightSkyColor),
            aerialPerspectiveScale: m(aerialPerspectiveScale, o.aerialPerspectiveScale))
    }
}

/// The volumetric cloud layer of a `SkyProfile` (after Schneider 2015, "The Real-time Volumetric
/// Cloudscapes of Horizon Zero Dawn", and Hillaire 2016, "Physically Based Sky, Atmosphere and
/// Cloud Rendering in Frostbite"): a shell between `bottom` and `top` filled with Perlin-Worley
/// noise where a weather map's coverage says so, shaped by the cloud `type`, lit by the sun
/// with Beer's law, a powder term and two-lobe phase, moved by the wind, casting shadows.
public struct SkyClouds: Codable, Equatable, Sendable {
    public var enabled: Bool
    /// 0 clear ... 1 overcast.
    public var coverage: Float
    /// 0 flat stratus ... 0.5 stratocumulus ... 1 towering cumulus.
    public var type: Float
    /// Optical density (extinction scale): higher is darker, more solid clouds.
    public var density: Float
    /// Meters above the ground of the layer's base and top.
    public var bottom: Float
    public var top: Float
    /// Wind direction on the ground plane (x, z) and speed in meters per second (moves the clouds).
    public var windDirection: Vec2
    public var windSpeed: Float
    /// Kilometers one tile of the weather map covers (larger: bigger cloud formations).
    public var weatherScale: Float
    /// How much the detail noise erodes the edges (0 soft blobs ... 1 wispy).
    public var detail: Float
    /// Albedo tint of the clouds.
    public var color: Vec3
    /// How dark cloud shadows on the ground get (0 none ... 1 full).
    public var shadowStrength: Float
    /// Brightness of the silver lining toward the sun.
    public var silverLining: Float
    /// A seed for the weather map's pattern.
    public var seed: Int

    public init(enabled: Bool = true, coverage: Float = 0.35, type: Float = 0.55, density: Float = 1, bottom: Float = 1500, top: Float = 4000,
                windDirection: Vec2 = Vec2(1, 0.3), windSpeed: Float = 15, weatherScale: Float = 24, detail: Float = 0.4,
                color: Vec3 = Vec3(1, 1, 1), shadowStrength: Float = 0.85, silverLining: Float = 1, seed: Int = 1) {
        self.enabled = enabled
        self.coverage = coverage
        self.type = type
        self.density = density
        self.bottom = bottom
        self.top = top
        self.windDirection = windDirection
        self.windSpeed = windSpeed
        self.weatherScale = weatherScale
        self.detail = detail
        self.color = color
        self.shadowStrength = shadowStrength
        self.silverLining = silverLining
        self.seed = seed
    }

    private enum CodingKeys: String, CodingKey {
        case enabled, coverage, type, density, bottom, top, windDirection, windSpeed, weatherScale, detail, color, shadowStrength, silverLining, seed
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SkyClouds()
        self.init(enabled: try c.v(.enabled, d.enabled), coverage: try c.v(.coverage, d.coverage), type: try c.v(.type, d.type),
                  density: try c.v(.density, d.density), bottom: try c.v(.bottom, d.bottom), top: try c.v(.top, d.top),
                  windDirection: try c.v(.windDirection, d.windDirection), windSpeed: try c.v(.windSpeed, d.windSpeed),
                  weatherScale: try c.v(.weatherScale, d.weatherScale), detail: try c.v(.detail, d.detail), color: try c.v(.color, d.color),
                  shadowStrength: try c.v(.shadowStrength, d.shadowStrength), silverLining: try c.v(.silverLining, d.silverLining),
                  seed: try c.v(.seed, d.seed))
    }

    /// Coverage as it blends: a disabled layer counts as clear sky.
    var effectiveCoverage: Float { enabled ? coverage : 0 }

    func blended(to o: SkyClouds, _ t: Float) -> SkyClouds {
        func m(_ a: Float, _ b: Float) -> Float { a + (b - a) * t }
        func m(_ a: Vec3, _ b: Vec3) -> Vec3 { a + (b - a) * t }
        // A layer fading in or out keeps the other side's shape and only changes its coverage.
        let shape = !enabled ? o : (!o.enabled ? self : nil)
        var r = shape ?? SkyClouds(
            enabled: true, coverage: 0, type: m(type, o.type), density: m(density, o.density), bottom: m(bottom, o.bottom), top: m(top, o.top),
            windDirection: windDirection + (o.windDirection - windDirection) * t, windSpeed: m(windSpeed, o.windSpeed),
            weatherScale: m(weatherScale, o.weatherScale), detail: m(detail, o.detail), color: m(color, o.color),
            shadowStrength: m(shadowStrength, o.shadowStrength), silverLining: m(silverLining, o.silverLining), seed: t < 0.5 ? seed : o.seed)
        r.enabled = enabled || o.enabled
        r.coverage = m(effectiveCoverage, o.effectiveCoverage)
        return r
    }
}

/// A look at one hour of the day: multipliers on the sky, the sun's light, the ambient light,
/// fog and clouds, plus an exposure offset and color grading. `SkyProfile.tint(at:)`
/// interpolates between the keys around the hour (wrapping at midnight); missing keys are neutral.
public struct SkyTint: Codable, Equatable, Sendable {
    /// 0..<24.
    public var hour: Float
    public var sky: Vec3
    public var sun: Vec3
    public var ambient: Vec3
    public var fog: Vec3
    public var clouds: Vec3
    /// EV stops added to the camera's exposure.
    public var exposure: Float
    /// Multiplies the post-processing saturation and contrast; `gain` multiplies its gain.
    public var saturation: Float
    public var contrast: Float
    public var gain: Vec3

    public init(hour: Float = 12, sky: Vec3 = Vec3(1, 1, 1), sun: Vec3 = Vec3(1, 1, 1), ambient: Vec3 = Vec3(1, 1, 1), fog: Vec3 = Vec3(1, 1, 1),
                clouds: Vec3 = Vec3(1, 1, 1), exposure: Float = 0, saturation: Float = 1, contrast: Float = 1, gain: Vec3 = Vec3(1, 1, 1)) {
        self.hour = hour
        self.sky = sky
        self.sun = sun
        self.ambient = ambient
        self.fog = fog
        self.clouds = clouds
        self.exposure = exposure
        self.saturation = saturation
        self.contrast = contrast
        self.gain = gain
    }

    private enum CodingKeys: String, CodingKey { case hour, sky, sun, ambient, fog, clouds, exposure, saturation, contrast, gain }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SkyTint()
        self.init(hour: try c.v(.hour, d.hour), sky: try c.v(.sky, d.sky), sun: try c.v(.sun, d.sun), ambient: try c.v(.ambient, d.ambient),
                  fog: try c.v(.fog, d.fog), clouds: try c.v(.clouds, d.clouds), exposure: try c.v(.exposure, d.exposure),
                  saturation: try c.v(.saturation, d.saturation), contrast: try c.v(.contrast, d.contrast), gain: try c.v(.gain, d.gain))
    }

    /// The neutral tint.
    public static let neutral = SkyTint()

    func mixed(_ o: SkyTint, _ t: Float, hour h: Float) -> SkyTint {
        func m(_ a: Float, _ b: Float) -> Float { a + (b - a) * t }
        func m(_ a: Vec3, _ b: Vec3) -> Vec3 { a + (b - a) * t }
        return SkyTint(hour: h, sky: m(sky, o.sky), sun: m(sun, o.sun), ambient: m(ambient, o.ambient), fog: m(fog, o.fog),
                       clouds: m(clouds, o.clouds), exposure: m(exposure, o.exposure), saturation: m(saturation, o.saturation),
                       contrast: m(contrast, o.contrast), gain: m(gain, o.gain))
    }
}

/// The contents of a `.sky` file. Every key is optional.
public struct SkyProfile: Codable, Equatable, Sendable {
    public var atmosphere: SkyAtmosphere
    public var clouds: SkyClouds
    /// Looks by hour (see `SkyTint`); empty: neutral all day.
    public var tints: [SkyTint]
    /// EV stops added to the exposure at full night (the eye adapting to moonlight).
    public var nightExposure: Float

    public init(atmosphere: SkyAtmosphere = SkyAtmosphere(), clouds: SkyClouds = SkyClouds(), tints: [SkyTint] = [], nightExposure: Float = 2.5) {
        self.atmosphere = atmosphere
        self.clouds = clouds
        self.tints = tints
        self.nightExposure = nightExposure
    }

    private enum CodingKeys: String, CodingKey { case atmosphere, clouds, tints, nightExposure }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SkyProfile()
        self.init(atmosphere: try c.v(.atmosphere, d.atmosphere), clouds: try c.v(.clouds, d.clouds), tints: try c.v(.tints, d.tints),
                  nightExposure: try c.v(.nightExposure, d.nightExposure))
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    public static func decode(_ data: Data) throws -> SkyProfile { try AssetJSON.decoder().decode(SkyProfile.self, from: data) }

    /// The tint at `hour`: linear between the keys around it (sorted by hour, wrapping past
    /// midnight), the only key's all day, neutral without keys.
    public func tint(at hour: Float) -> SkyTint {
        let keys = tints.sorted { $0.hour < $1.hour }
        guard let first = keys.first, let last = keys.last else { return SkyTint(hour: hour) }
        if keys.count == 1 { return first.mixed(first, 0, hour: hour) }
        let h = hour - 24 * (hour / 24).rounded(.down)
        // The key at or before h (wrapping to the last), and the next one.
        var before = last, after = first
        for (i, key) in keys.enumerated() where key.hour <= h {
            before = key
            after = i + 1 < keys.count ? keys[i + 1] : first
        }
        var span = after.hour - before.hour
        if span <= 0 { span += 24 }
        var into = h - before.hour
        if into < 0 { into += 24 }
        return before.mixed(after, min(max(into / span, 0), 1), hour: hour)
    }

    /// Problems with the profile's values (they are still used, clamped where the renderer needs it).
    public func validationWarnings() -> [String] {
        var out: [String] = []
        let a = atmosphere, c = clouds
        if a.planetRadius < 1 || a.planetRadius > 100_000 { out.append("atmosphere.planetRadius \(a.planetRadius) km is outside 1...100000") }
        if a.atmosphereHeight < 1 || a.atmosphereHeight > 1000 { out.append("atmosphere.atmosphereHeight \(a.atmosphereHeight) km is outside 1...1000") }
        if a.rayleighScaleHeight <= 0 || a.mieScaleHeight <= 0 { out.append("atmosphere scale heights must be above 0") }
        for (name, v) in [("rayleighScattering", a.rayleighScattering), ("ozoneAbsorption", a.ozoneAbsorption)] where min(v.x, v.y, v.z) < 0 || max(v.x, v.y, v.z) > 1000 {
            out.append("atmosphere.\(name) is outside 0...1000 per Mm")
        }
        if a.mieScattering < 0 || a.mieScattering > 1000 { out.append("atmosphere.mieScattering \(a.mieScattering) is outside 0...1000 per Mm") }
        if a.mieAbsorption < 0 || a.mieAbsorption > 1000 { out.append("atmosphere.mieAbsorption \(a.mieAbsorption) is outside 0...1000 per Mm") }
        if abs(a.mieAnisotropy) > 0.99 { out.append("atmosphere.mieAnisotropy \(a.mieAnisotropy) is outside -0.99...0.99") }
        if a.sunIlluminance < 0 || a.sunIlluminance > 100 { out.append("atmosphere.sunIlluminance \(a.sunIlluminance) is outside 0...100") }
        if a.sunDiameter <= 0 || a.sunDiameter > 20 { out.append("atmosphere.sunDiameter \(a.sunDiameter)° is outside 0...20") }
        if a.moonDiameter <= 0 || a.moonDiameter > 20 { out.append("atmosphere.moonDiameter \(a.moonDiameter)° is outside 0...20") }
        if a.aerialPerspectiveScale < 0 || a.aerialPerspectiveScale > 1000 { out.append("atmosphere.aerialPerspectiveScale is outside 0...1000") }
        if c.coverage < 0 || c.coverage > 1 { out.append("clouds.coverage \(c.coverage) is outside 0...1") }
        if c.type < 0 || c.type > 1 { out.append("clouds.type \(c.type) is outside 0...1") }
        if c.density < 0 || c.density > 10 { out.append("clouds.density \(c.density) is outside 0...10") }
        if c.top <= c.bottom { out.append("clouds.top \(c.top) m must be above clouds.bottom \(c.bottom) m") }
        if c.bottom < 0 || c.top > 20000 { out.append("clouds layer \(c.bottom)...\(c.top) m is outside 0...20000 m") }
        if c.weatherScale <= 0 { out.append("clouds.weatherScale must be above 0 km") }
        if c.windSpeed < 0 || c.windSpeed > 200 { out.append("clouds.windSpeed \(c.windSpeed) m/s is outside 0...200") }
        if c.shadowStrength < 0 || c.shadowStrength > 1 { out.append("clouds.shadowStrength \(c.shadowStrength) is outside 0...1") }
        var hours = Set<Float>()
        for t in tints {
            if t.hour < 0 || t.hour >= 24 { out.append("tint hour \(t.hour) is outside 0..<24") }
            if !hours.insert(t.hour).inserted { out.append("two tints at hour \(t.hour)") }
            if t.exposure < -10 || t.exposure > 10 { out.append("tint at \(t.hour): exposure \(t.exposure) is outside -10...10 EV") }
        }
        if nightExposure < -10 || nightExposure > 10 { out.append("nightExposure \(nightExposure) is outside -10...10 EV") }
        return out
    }

    /// This profile moved toward `other` by `weight` (0 = this, 1 = other): every number and
    /// color interpolates; a cloud layer present on one side fades by its coverage; tints are
    /// evaluated at every hour either side has a key and mixed there.
    public func blended(to other: SkyProfile, weight: Float) -> SkyProfile {
        let t = min(max(weight, 0), 1)
        if t <= 0 { return self }
        if t >= 1 { return other }
        var r = SkyProfile()
        r.atmosphere = atmosphere.blended(to: other.atmosphere, t)
        r.clouds = clouds.blended(to: other.clouds, t)
        r.nightExposure = nightExposure + (other.nightExposure - nightExposure) * t
        let hours = Array(Set(tints.map(\.hour) + other.tints.map(\.hour))).sorted()
        r.tints = hours.map { tint(at: $0).mixed(other.tint(at: $0), t, hour: $0) }
        return r
    }
}

/// Ready-made profiles (`sky.new {preset}`, `sky.examples`).
public enum SkyPreset: String, CaseIterable, Sendable {
    /// Earth's air with fair-weather cumulus.
    case earth
    /// No clouds.
    case clear
    /// A grey, heavy layer.
    case overcast
    /// Big towering clouds, darker and windy.
    case stormy
    /// Pale, washed-out, hazy and cold (World of Doug's Pale Reaches).
    case pale
    /// Red, dusty and ashen (World of Doug's Blackglass Waste).
    case red
    /// Warm golden-hour grading all day, saturated.
    case golden

    public var summary: String {
        switch self {
        case .earth: "Earth's air, fair-weather cumulus, warm dawn and dusk grading"
        case .clear: "Earth's air without clouds"
        case .overcast: "a low grey stratus deck, soft light, no sun shadows to speak of"
        case .stormy: "towering dark cumulus, strong wind, dim cold light"
        case .pale: "the Pale Reaches: thin, hazy, washed-out sky, cold light, low saturation"
        case .red: "the Blackglass Waste: red dusty air, ash haze, orange sun, red grading"
        case .golden: "stylized golden hour: warm sun, saturated, soft haze"
        }
    }

    public var profile: SkyProfile {
        var p = SkyProfile()
        p.tints = [SkyTint(hour: 5.5, sky: Vec3(1, 0.92, 0.9), sun: Vec3(1, 0.85, 0.75), exposure: 0.4, saturation: 1.05),
                   SkyTint(hour: 9),
                   SkyTint(hour: 16),
                   SkyTint(hour: 19, sky: Vec3(1.05, 0.9, 0.85), sun: Vec3(1, 0.82, 0.7), exposure: 0.3, saturation: 1.1)]
        switch self {
        case .earth:
            break
        case .clear:
            p.clouds.enabled = false
        case .overcast:
            p.clouds.coverage = 0.9
            p.clouds.type = 0.15
            p.clouds.density = 1.6
            p.clouds.bottom = 900
            p.clouds.top = 2600
            p.clouds.color = Vec3(0.92, 0.94, 0.97)
            p.atmosphere.mieScattering = 9
            p.tints = [SkyTint(hour: 12, sun: Vec3(0.9, 0.95, 1), exposure: 0.4, saturation: 0.85)]
        case .stormy:
            p.clouds.coverage = 0.72
            p.clouds.type = 1
            p.clouds.density = 2.2
            p.clouds.bottom = 800
            p.clouds.top = 6000
            p.clouds.windSpeed = 40
            p.clouds.color = Vec3(0.8, 0.83, 0.88)
            p.atmosphere.mieScattering = 12
            p.atmosphere.mieAbsorption = 2
            p.tints = [SkyTint(hour: 12, sky: Vec3(0.8, 0.85, 0.9), sun: Vec3(0.8, 0.85, 0.95), exposure: 0.6, saturation: 0.8, contrast: 1.08)]
        case .pale:
            p.atmosphere.rayleighScattering = Vec3(9, 13, 20)
            p.atmosphere.mieScattering = 28
            p.atmosphere.mieAbsorption = 0.6
            p.atmosphere.mieAnisotropy = 0.65
            p.atmosphere.groundAlbedo = Vec3(0.7, 0.72, 0.75)
            p.atmosphere.sunColor = Vec3(0.95, 0.97, 1)
            p.atmosphere.aerialPerspectiveScale = 8
            p.clouds.coverage = 0.5
            p.clouds.type = 0.25
            p.clouds.color = Vec3(0.95, 0.97, 1)
            p.tints = [SkyTint(hour: 12, sky: Vec3(1.05, 1.05, 1.08), sun: Vec3(0.95, 0.98, 1.05), ambient: Vec3(1.1, 1.12, 1.18),
                               fog: Vec3(1.1, 1.1, 1.12), exposure: 0.2, saturation: 0.55, contrast: 0.92, gain: Vec3(0.98, 1, 1.04))]
        case .red:
            p.atmosphere.rayleighScattering = Vec3(19.9, 8, 3.5)
            p.atmosphere.mieScattering = 18
            p.atmosphere.mieAbsorption = 6
            p.atmosphere.mieColor = Vec3(1, 0.55, 0.35)
            p.atmosphere.ozoneAbsorption = Vec3(0.2, 0.6, 1.4)
            p.atmosphere.groundAlbedo = Vec3(0.25, 0.1, 0.07)
            p.atmosphere.sunColor = Vec3(1, 0.78, 0.6)
            p.atmosphere.aerialPerspectiveScale = 6
            p.clouds.coverage = 0.4
            p.clouds.type = 0.35
            p.clouds.color = Vec3(0.75, 0.55, 0.5)
            p.clouds.density = 1.3
            p.tints = [SkyTint(hour: 12, sky: Vec3(1.05, 0.92, 0.85), sun: Vec3(1.1, 0.85, 0.7), ambient: Vec3(1.1, 0.9, 0.8),
                               fog: Vec3(1.15, 0.85, 0.7), clouds: Vec3(1.05, 0.85, 0.75), exposure: 0, saturation: 0.95, contrast: 1.06,
                               gain: Vec3(1.08, 0.94, 0.88))]
        case .golden:
            p.atmosphere.mieScattering = 7
            p.atmosphere.sunColor = Vec3(1, 0.9, 0.75)
            p.clouds.coverage = 0.3
            p.tints = [SkyTint(hour: 12, sun: Vec3(1.05, 0.92, 0.78), ambient: Vec3(1.05, 0.95, 0.9), exposure: 0.15, saturation: 1.2,
                               gain: Vec3(1.06, 1, 0.9))]
        }
        return p
    }
}

/// Blends a `.sky` profile over the scene's sky while the camera is inside (or near) it: per-zone
/// sky tints. Shape, blend distance, priority and weight work like `PostFXVolume`'s.
public struct SkyVolume: Component, Codable, Equatable, Sendable {
    public static let componentName = "SkyVolume"

    /// A `.sky` path relative to `Assets/`, "asset:<id>", or "preset:<name>" (`SkyPreset`).
    public var profile: String
    public var shape: PostFXVolume.Shape
    public var size: Vec3
    public var radius: Float
    public var blendDistance: Float
    public var priority: Int
    public var weight: Float
    public var isGlobal: Bool

    public init(profile: String = "", shape: PostFXVolume.Shape = .box, size: Vec3 = Vec3(100, 100, 100), radius: Float = 50,
                blendDistance: Float = 20, priority: Int = 0, weight: Float = 1, isGlobal: Bool = false) {
        self.profile = profile
        self.shape = shape
        self.size = size
        self.radius = radius
        self.blendDistance = blendDistance
        self.priority = priority
        self.weight = weight
        self.isGlobal = isGlobal
    }

    private enum CodingKeys: String, CodingKey { case profile, shape, size, radius, blendDistance, priority, weight, isGlobal }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SkyVolume()
        self.init(profile: try c.v(.profile, d.profile), shape: try c.v(.shape, d.shape), size: try c.v(.size, d.size),
                  radius: try c.v(.radius, d.radius), blendDistance: try c.v(.blendDistance, d.blendDistance),
                  priority: try c.v(.priority, d.priority), weight: try c.v(.weight, d.weight), isGlobal: try c.v(.isGlobal, d.isGlobal))
    }

    public static var fieldHints: [String: FieldHints] {
        ["profile": FieldHints(tooltip: "A .sky file (path under Assets/) or preset:<earth|clear|overcast|stormy|pale|red|golden>"),
         "size": FieldHints(tooltip: "Box extents"),
         "radius": FieldHints(range: 0...100_000, step: 1),
         "blendDistance": FieldHints(range: 0...10_000, step: 1, tooltip: "Distance outside the shape over which the profile fades in"),
         "weight": FieldHints(range: 0...1, step: 0.01)]
    }

    /// How strongly the volume applies at `point` (as `PostFXVolume.influence`).
    public func influence(at point: Vec3, volumeWorld matrix: Mat4) -> Float {
        PostFXVolume(shape: shape, size: size, radius: radius, blendDistance: blendDistance, weight: weight, isGlobal: isGlobal)
            .influence(at: point, volumeWorld: matrix)
    }
}

// MARK: - CPU atmosphere

/// The atmosphere's math on the CPU, for the light the renderer gives meshes (the sun's and
/// moon's color through the air, the ambient and fog colors) and for tests. The shaders compute
/// the same (atmosphere.glsl): extinction per kilometer from exponential Rayleigh and Mie
/// densities and a tent-shaped ozone layer (25 km, 30 km wide), integrated along rays.
public enum AtmosphereModel {
    /// Rayleigh and Mie densities (0...1) and the ozone tent at `altitude` km.
    static func densities(_ a: SkyAtmosphere, altitude h: Float) -> (rayleigh: Float, mie: Float, ozone: Float) {
        (expf(-max(h, 0) / max(a.rayleighScaleHeight, 1e-3)), expf(-max(h, 0) / max(a.mieScaleHeight, 1e-3)), max(0, 1 - abs(h - 25) / 15))
    }

    /// Extinction per kilometer at `altitude` km.
    public static func extinction(_ a: SkyAtmosphere, altitude h: Float) -> Vec3 {
        let d = densities(a, altitude: h)
        let rayleigh = a.rayleighScattering * 1e-3 * d.rayleigh
        let mie = Vec3(repeating: (a.mieScattering + a.mieAbsorption) * 1e-3 * d.mie)
        return rayleigh + mie + a.ozoneAbsorption * 1e-3 * d.ozone
    }

    /// Distance in km from a point `r` km from the planet's center along a ray with zenith cosine
    /// `mu` to the top of the atmosphere, or nil when the ray hits the ground first.
    static func distanceToTop(_ a: SkyAtmosphere, r: Float, mu: Float) -> Float? {
        let top = a.planetRadius + a.atmosphereHeight
        let ground = a.planetRadius
        // Ground hit: the ray points down and the discriminant against the ground is positive.
        let dg = r * r * (mu * mu - 1) + ground * ground
        if mu < 0, dg >= 0, -r * mu - dg.squareRoot() > 0 { return nil }
        let d = r * r * (mu * mu - 1) + top * top
        return max(-r * mu + max(d, 0).squareRoot(), 0)
    }

    /// Transmittance from `altitude` km toward unit `direction` (y up) to space: 0 when the ray
    /// hits the ground (the sun below the horizon). `steps` midpoint samples.
    public static func transmittance(_ a: SkyAtmosphere, altitude: Float, direction: Vec3, steps: Int = 40) -> Vec3 {
        let r = a.planetRadius + max(altitude, 0.001)
        let l = (direction.x * direction.x + direction.y * direction.y + direction.z * direction.z).squareRoot()
        let mu = l > 0 ? direction.y / l : 1
        guard let length = distanceToTop(a, r: r, mu: mu) else {
            return .zero
        }
        let dt = length / Float(steps)
        var optical = Vec3.zero
        for i in 0..<steps {
            let t = (Float(i) + 0.5) * dt
            let h = (r * r + t * t + 2 * r * mu * t).squareRoot() - a.planetRadius
            optical += extinction(a, altitude: h) * dt
        }
        return Vec3(expf(-optical.x), expf(-optical.y), expf(-optical.z))
    }

    static func rayleighPhase(_ c: Float) -> Float { 3 / (16 * .pi) * (1 + c * c) }

    /// Cornette-Shanks (as Hillaire 2020).
    static func miePhase(_ c: Float, g: Float) -> Float {
        let k = 3 / (8 * .pi) * (1 - g * g) / (2 + g * g)
        return k * (1 + c * c) / powf(max(1 + g * g - 2 * g * c, 1e-4), 1.5)
    }

    /// Single-scattered radiance reaching an eye at `altitude` km from unit `view` direction, lit
    /// by a light of `illuminance` (rgb) from unit `toLight`, with the multiple-scattering term
    /// approximated as an isotropic boost (`multipleScattering` × 0.6 × single). Coarse (16 view
    /// samples, 8 per light ray): enough for ambient and fog colors.
    public static func skyRadiance(_ a: SkyAtmosphere, altitude: Float, view: Vec3, toLight: Vec3, illuminance: Vec3,
                                   steps: Int = 16) -> Vec3 {
        let r = a.planetRadius + max(altitude, 0.001)
        let mu = view.y
        let length = distanceToTop(a, r: r, mu: mu) ?? {
            // Up to the ground.
            let g = a.planetRadius
            let d = r * r * (mu * mu - 1) + g * g
            return max(-r * mu - max(d, 0).squareRoot(), 0)
        }()
        let dt = length / Float(steps)
        let c = dot(view, toLight)
        let pr = rayleighPhase(c), pm = miePhase(c, g: a.mieAnisotropy)
        var viewT = Vec3(1, 1, 1)
        var radiance = Vec3.zero
        for i in 0..<steps {
            let t = (Float(i) + 0.5) * dt
            let p = Vec3(0, r, 0) + view * t
            let h = (p.x * p.x + p.y * p.y + p.z * p.z).squareRoot()
            let up = p / h
            let d = densities(a, altitude: h - a.planetRadius)
            let scatterR = a.rayleighScattering * 1e-3 * d.rayleigh
            let scatterM = a.mieColor * (a.mieScattering * 1e-3 * d.mie)
            let ext = extinction(a, altitude: h - a.planetRadius)
            // The light reaching this sample (a local frame where `up` is the zenith).
            let lightCos = dot(up, toLight)
            let lightT = transmittance(a, altitude: h - a.planetRadius, direction: Vec3((1 - lightCos * lightCos).squareRoot(), lightCos, 0), steps: 8)
            let single = (scatterR * pr + scatterM * pm) * lightT
            let multiple = (scatterR + scatterM) * (a.multipleScattering * 0.05) * max(lightCos + 0.1, 0)
            let segment = Vec3(expf(-ext.x * dt), expf(-ext.y * dt), expf(-ext.z * dt))
            radiance += viewT * (single + multiple) * illuminance * dt
            viewT *= segment
        }
        return radiance
    }
}

// MARK: - Resolving the frame's sky

/// The sky of one frame: the blended profile, the clock and what follows from them.
public struct SkyState: Equatable, Sendable {
    public var profile: SkyProfile
    /// The world's clock (nil: none in the scene; the sun then comes from the directional light).
    public var clock: TimeOfDay?
    /// Toward the sun and the moon.
    public var sunDirection: Vec3
    public var moonDirection: Vec3
    /// The tint at this hour.
    public var tint: SkyTint
    /// The light meshes get from the sky: toward it, its color (max channel 1) and intensity.
    /// `lightIsMoon` while the moon lights the scene.
    public var lightDirection: Vec3
    public var lightColor: Vec3
    public var lightIntensity: Float
    public var lightIsMoon: Bool
    /// The sun's and the moon's radiance-scale light (illuminance × color × tint) above the air.
    public var sunIlluminance: Vec3
    public var moonIlluminance: Vec3
    /// Hemisphere ambient radiance (the zenith sky and the lit ground) and the fog color, from the atmosphere.
    public var ambientSky: Vec3
    public var ambientGround: Vec3
    public var fogColor: Vec3
    /// EV stops to add to the camera's exposure (night adaptation plus the tint's).
    public var exposure: Float
    /// 0 day ... 1 full night (sun more than 8° below the horizon).
    public var night: Float
    /// The moon's lit fraction (0 new ... 1 full).
    public var moonIllumination: Float
}

/// Finds the frame's sky profile and evaluates it at the world's time.
public enum SkyResolver {
    /// A profile named by `key`: "preset:<name>", a `.sky` path under Assets/ or "asset:<id>".
    /// Nil if it names none (or isn't readable). Cached per asset and file version.
    @MainActor
    public static func profile(_ key: String, assets: AssetDatabase?) -> SkyProfile? {
        let key = key.trimmingCharacters(in: .whitespaces)
        guard !key.isEmpty else { return nil }
        if key.hasPrefix("preset:") { return SkyPreset(rawValue: String(key.dropFirst("preset:".count)).lowercased())?.profile }
        guard let assets else { return nil }
        let id: AssetID?
        if let reference = AssetReference(key) {
            id = reference.asset
        } else {
            id = assets.id(forPath: key.hasPrefix("Assets/") ? String(key.dropFirst("Assets/".count)) : key)
        }
        guard let id, let record = assets.record(id), record.importer == SkyImporter().name else { return nil }
        if let cached = cache[id], cached.hash == record.sourceHash { return cached.profile }
        guard let data = try? assets.fileData(of: id), let profile = try? SkyProfile.decode(data) else { return nil }
        cache[id] = (record.sourceHash, profile)
        return profile
    }

    @MainActor private static var cache: [AssetID: (hash: String, profile: SkyProfile)] = [:]

    /// The scene's profile (`environment.skyProfile`, else Earth's) with the `SkyVolume`s around
    /// `eye` blended over it by priority.
    @MainActor
    public static func blendedProfile(world: World, environment: SceneEnvironment, eye: Vec3, assets: AssetDatabase?) -> SkyProfile {
        var result = profile(environment.skyProfile, assets: assets) ?? SkyProfile()
        guard world.existingStore(SkyVolume.self) != nil else { return result }
        var volumes: [(priority: Int, index: UInt32, volume: SkyVolume, world: Mat4)] = []
        world.query(SkyVolume.self) { entity, volume in
            volumes.append((volume.priority, entity.index, volume,
                            world.get(GlobalTransform.self, for: entity)?.matrix ?? world.worldMatrix(of: entity)))
        }
        for item in volumes.sorted(by: { ($0.priority, $0.index) < ($1.priority, $1.index) }) {
            let weight = item.volume.influence(at: eye, volumeWorld: item.world)
            guard weight > 0, let other = profile(item.volume.profile, assets: assets) else { continue }
            result = result.blended(to: other, weight: weight)
        }
        return result
    }

    /// Evaluates `profile` at `clock` for an eye `eyeHeight` meters up. Without a clock the sun
    /// is `fallbackToSun` (the scene's directional light) and it is always day for the moon.
    public static func evaluate(_ profile: SkyProfile, clock: TimeOfDay?, eyeHeight: Float, fallbackToSun: Vec3) -> SkyState {
        let a = profile.atmosphere
        let sun = clock?.sunDirection ?? normalize(fallbackToSun)
        let moon = clock?.moonDirection ?? normalize(Vec3(-sun.x, max(-sun.y, 0.3), -sun.z))
        let tint = profile.tint(at: clock?.time ?? 12)
        let altitude = max(eyeHeight, 1) * 0.001
        let sunElevation = asinf(min(max(sun.y, -1), 1)) * 180 / .pi
        let phase = clock?.moonPhase ?? 0.5
        let lit = (1 - cosf(phase * 2 * .pi)) * 0.5
        let sunTop = a.sunColor * a.sunIlluminance * tint.sun
        let moonTop = a.moonColor * a.moonIlluminance * max(lit, 0.05) * tint.sun
        // The light through the air, faded out a little below the horizon so the switch to the
        // moon happens in the dark.
        let sunFade = smooth(-2, 1, sunElevation)
        let moonFade = (1 - smooth(-6, -2, sunElevation)) * smooth(-1, 3, asinf(min(max(moon.y, -1), 1)) * 180 / .pi)
        let sunLight = sunTop * AtmosphereModel.transmittance(a, altitude: altitude, direction: Vec3((1 - sun.y * sun.y).squareRoot(), sun.y, 0)) * sunFade
        let moonLight = moonTop * AtmosphereModel.transmittance(a, altitude: altitude, direction: Vec3((1 - moon.y * moon.y).squareRoot(), moon.y, 0)) * moonFade
        let useMoon = sunElevation < -2 && clock != nil
        let light = useMoon ? moonLight : sunLight
        let intensity = max(light.x, light.y, light.z)
        let color = intensity > 1e-6 ? light / intensity : Vec3(1, 1, 1)
        // Ambient and fog from the sky (the sun's and moon's scattering plus the night sky's own light).
        let night = 1 - smooth(-8, 2, sunElevation)
        func sky(_ view: Vec3) -> Vec3 {
            var l = AtmosphereModel.skyRadiance(a, altitude: altitude, view: view, toLight: sun, illuminance: sunTop)
            if moon.y > -0.2 { l += AtmosphereModel.skyRadiance(a, altitude: altitude, view: view, toLight: moon, illuminance: moonTop) }
            // In the engine's light units (pi times physical, see AtmosphereRenderer).
            return l * .pi + a.nightSkyColor
        }
        let zenith = sky(Vec3(0, 1, 0)) * tint.sky
        let toward = Vec3(sun.x, 0, sun.z)
        let flat = length(toward) > 1e-4 ? normalize(toward) : Vec3(1, 0, 0)
        let horizon = (sky(normalize(flat + Vec3(0, 0.08, 0))) + sky(normalize(-flat + Vec3(0, 0.08, 0)))) * 0.5 * tint.sky
        let groundIrradiance = sunLight * max(sun.y, 0) + (useMoon ? moonLight * max(moon.y, 0) : .zero) + zenith * .pi
        let ground = a.groundAlbedo * groundIrradiance / .pi
        return SkyState(
            profile: profile, clock: clock, sunDirection: sun, moonDirection: moon, tint: tint,
            lightDirection: useMoon ? moon : sun, lightColor: color, lightIntensity: intensity, lightIsMoon: useMoon,
            sunIlluminance: sunTop, moonIlluminance: moonTop,
            ambientSky: zenith * tint.ambient, ambientGround: ground * tint.ambient, fogColor: horizon * tint.fog,
            exposure: tint.exposure + profile.nightExposure * night, night: night, moonIllumination: lit)
    }

    static func smooth(_ e0: Float, _ e1: Float, _ x: Float) -> Float {
        let t = min(max((x - e0) / (e1 - e0), 0), 1)
        return t * t * (3 - 2 * t)
    }

    /// `settings` with the sky's exposure offset and the tint's grading applied (a copy).
    public static func graded(_ settings: PostProcessSettings, by state: SkyState) -> PostProcessSettings {
        var s = settings
        s.exposure += state.exposure
        s.saturation *= state.tint.saturation
        s.contrast *= state.tint.contrast
        s.gain = s.gain * state.tint.gain
        return s
    }
}

// MARK: - Importer

/// `.sky` files: the profile is decoded and validated (problems become warnings). No objects: the
/// renderer reads the file (`SkyResolver.profile`), also from a cooked pack.
public struct SkyImporter: AssetImporter {
    public init() {}

    public var name: String { "sky" }
    public var fileExtensions: [String] { ["sky"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let profile: SkyProfile
        do { profile = try SkyProfile.decode(context.data()) } catch {
            throw AssetError.unreadable("not a sky profile: \(error)")
        }
        for warning in profile.validationWarnings() { context.warn(warning) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isSkyProfile(_ id: AssetID) -> Bool { record(id)?.importer == SkyImporter().name }

    /// The contents of the `.sky` asset `id` (nil if it isn't one or can't be read).
    public func skyProfile(of id: AssetID) -> SkyProfile? {
        guard isSkyProfile(id), let data = try? fileData(of: id) else { return nil }
        return try? SkyProfile.decode(data)
    }

    /// Writes `profile` to a new `.sky` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createSky(_ profile: SkyProfile, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try profile.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.sky` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeSky(_ profile: SkyProfile, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try profile.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
