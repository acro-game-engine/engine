#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The weather of a world: `WeatherVolume`s mark zones (and indoor spaces), `world.weather`
// (a `WeatherNode`) knows each zone's current weather (from the schedule, a GM override or the
// server) and blends it into `WeatherConditions` at any point: by the volumes' blend distances
// near borders and over each change's transition time. The "weather" system keeps
// `world.weather.current` (at the camera or listener) and the surfaces' wetness and snow up to date.
// The renderer (EngineRendering, SceneRenderer+Weather.swift), the audio (EngineAssets,
// WeatherAudio.swift), mobs' aggro radius and visual scripts read it.

/// A weather zone (or an indoor space) by area, like `SkyVolume`: inside it (or within
/// `blendDistance`), its `profile`'s weather for the zone `zone` applies. `isGlobal` covers the
/// whole scene: the scene's default weather.
public struct WeatherVolume: Component, Codable, Equatable, Sendable {
    public static let componentName = "WeatherVolume"
    public enum Shape: String, Codable, CaseIterable, Sendable { case box, sphere }

    public static var fieldHints: [String: FieldHints] {
        ["profile": FieldHints(tooltip: "A .weather file (path under Assets/), asset:<id> or preset:<temperate|greyhollow|frostquill|paleReaches|saltpanFlats|blackglassWaste|rain|storm|snow|sandstorm|ashfall|fog|clear>"),
         "zone": FieldHints(tooltip: "The zone's name: with the profile's seed it picks the schedule, so servers agree (empty: the profile key)"),
         "indoor": FieldHints(tooltip: "An indoor space: no precipitation, wet or snowy surfaces, dust or loud weather sounds inside"),
         "size": FieldHints(tooltip: "Box extents"),
         "radius": FieldHints(range: 0...100_000, step: 1),
         "blendDistance": FieldHints(range: 0...10_000, step: 1, tooltip: "Distance outside the shape over which its weather fades in (borders blend)"),
         "weight": FieldHints(range: 0...1, step: 0.01)]
    }

    public var profile: String
    public var zone: String
    public var indoor: Bool
    public var shape: Shape
    public var size: Vec3
    public var radius: Float
    public var blendDistance: Float
    public var priority: Int
    public var weight: Float
    public var isGlobal: Bool

    public init(profile: String = "preset:temperate", zone: String = "", indoor: Bool = false, shape: Shape = .box,
                size: Vec3 = Vec3(200, 200, 200), radius: Float = 100, blendDistance: Float = 50, priority: Int = 0, weight: Float = 1,
                isGlobal: Bool = false) {
        self.profile = profile
        self.zone = zone
        self.indoor = indoor
        self.shape = shape
        self.size = size
        self.radius = radius
        self.blendDistance = blendDistance
        self.priority = priority
        self.weight = weight
        self.isGlobal = isGlobal
    }

    private enum CodingKeys: String, CodingKey { case profile, zone, indoor, shape, size, radius, blendDistance, priority, weight, isGlobal }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WeatherVolume()
        func v<T: Decodable>(_ k: CodingKeys, _ f: T) throws -> T { try c.decodeIfPresent(T.self, forKey: k) ?? f }
        self.init(profile: try v(.profile, d.profile), zone: try v(.zone, d.zone), indoor: try v(.indoor, d.indoor), shape: try v(.shape, d.shape),
                  size: try v(.size, d.size), radius: try v(.radius, d.radius), blendDistance: try v(.blendDistance, d.blendDistance),
                  priority: try v(.priority, d.priority), weight: try v(.weight, d.weight), isGlobal: try v(.isGlobal, d.isGlobal))
    }

    /// The zone's name (`zone`, else the profile key).
    public var zoneName: String { zone.isEmpty ? profile : zone }

    /// How strongly it applies at `point` (1 inside, fading to 0 over `blendDistance` outside).
    public func influence(at point: Vec3, volumeWorld matrix: Mat4) -> Float {
        let w = min(max(weight, 0), 1)
        if isGlobal { return w }
        let local = matrix.inverse * Vec4(point.x, point.y, point.z, 1)
        let p = Vec3(local.x, local.y, local.z)
        let outside: Float
        switch shape {
        case .box:
            let q = Vec3(abs(p.x), abs(p.y), abs(p.z)) - size * 0.5
            let o = Vec3(max(q.x, 0), max(q.y, 0), max(q.z, 0))
            outside = (o.x * o.x + o.y * o.y + o.z * o.z).squareRoot()
        case .sphere:
            outside = max((p.x * p.x + p.y * p.y + p.z * p.z).squareRoot() - radius, 0)
        }
        if outside <= 0 { return w }
        guard blendDistance > 0 else { return 0 }
        return w * max(1 - outside / blendDistance, 0)
    }
}

/// The weather at a point, every value blended (types over their transition, zones over their
/// borders). `presence` is how much weather applies at all (0 where no volume reaches: the
/// renderer leaves the scene as it is).
public struct WeatherConditions: Equatable, Sendable {
    public var presence: Float = 0
    /// 1 under the open sky, 0 inside an indoor `WeatherVolume`.
    public var outdoors: Float = 1
    /// The type with the largest share, and its zone.
    public var dominant: String = "clear"
    public var zone: String = ""
    // Precipitation intensities by kind (they blend: rain fading out while snow fades in).
    public var rain: Float = 0
    public var snow: Float = 0
    public var sand: Float = 0
    public var ash: Float = 0
    public var cloudCoverage: Float = 0.3
    public var cloudType: Float = 0.55
    public var cloudDensity: Float = 1
    public var cloudDarkness: Float = 0
    public var rainShafts: Float = 0
    public var sunlight: Float = 1
    public var ambient: Float = 1
    public var fogDensity: Float = 0
    public var fogColor = Vec3(0.75, 0.78, 0.82)
    public var windStrength: Float = 0.4
    public var gustiness: Float = 0.4
    public var windDirection = Vec2(1, 0.3)
    public var wetness: Float = 0
    public var puddles: Float = 0
    public var snowCover: Float = 0
    public var lightning: Float = 0
    public var lightningBrightness: Float = 1
    public var dust: Float = 0
    public var dustColor = Vec3(0.6, 0.5, 0.36)
    /// Ambient loops by sound key and volume.
    public var sounds: [String: Float] = [:]
    /// Gameplay multipliers (1 where a type doesn't list one).
    public var modifiers: [String: Float] = [:]

    public init() {}

    /// A type's values at full strength.
    public init(_ t: WeatherType, windDirection: Vec2, zone: String) {
        presence = 1
        dominant = t.name
        self.zone = zone
        switch t.precipitation {
        case .rain: rain = t.intensity
        case .snow: snow = t.intensity
        case .sand: sand = t.intensity
        case .ash: ash = t.intensity
        case .none: break
        }
        cloudCoverage = t.cloudCoverage
        cloudType = t.cloudType
        cloudDensity = t.cloudDensity
        cloudDarkness = t.cloudDarkness
        rainShafts = t.rainShafts
        sunlight = t.sunlight
        ambient = t.ambient
        fogDensity = t.fogDensity
        fogColor = t.fogColor
        windStrength = t.windStrength
        gustiness = t.gustiness
        let l = (windDirection.x * windDirection.x + windDirection.y * windDirection.y).squareRoot()
        self.windDirection = l > 1e-6 ? windDirection / l : Vec2(1, 0)
        wetness = t.wetness
        puddles = t.puddles
        snowCover = t.snowCover
        lightning = t.lightning
        lightningBrightness = t.lightningBrightness
        dust = t.dust
        dustColor = t.dustColor
        if !t.sound.isEmpty, t.soundVolume > 0 { sounds[t.sound] = t.soundVolume }
        modifiers = t.modifiers
    }

    /// `self` blended toward `o` by `t` (0 self ... 1 o). Presence blends too, so blending
    /// toward "no weather" fades everything out.
    public func blended(to o: WeatherConditions, _ t: Float) -> WeatherConditions {
        let t = min(max(t, 0), 1)
        if t <= 0 { return self }
        if t >= 1 && presence <= 0 { return o }
        func m(_ a: Float, _ b: Float) -> Float { a + (b - a) * t }
        func m(_ a: Vec3, _ b: Vec3) -> Vec3 { a + (b - a) * t }
        var r = WeatherConditions()
        // Values of a side with no weather don't pull the other's look toward defaults.
        let a = presence > 0 ? self : o.withPresence(0), b = o.presence > 0 ? o : withPresence(0)
        r.presence = m(a.presence, b.presence)
        r.outdoors = m(a.outdoors, b.outdoors)
        r.dominant = t < 0.5 ? a.dominant : b.dominant
        r.zone = t < 0.5 ? a.zone : b.zone
        r.rain = m(a.rain, b.rain); r.snow = m(a.snow, b.snow); r.sand = m(a.sand, b.sand); r.ash = m(a.ash, b.ash)
        r.cloudCoverage = m(a.cloudCoverage, b.cloudCoverage); r.cloudType = m(a.cloudType, b.cloudType)
        r.cloudDensity = m(a.cloudDensity, b.cloudDensity); r.cloudDarkness = m(a.cloudDarkness, b.cloudDarkness)
        r.rainShafts = m(a.rainShafts, b.rainShafts); r.sunlight = m(a.sunlight, b.sunlight); r.ambient = m(a.ambient, b.ambient)
        r.fogDensity = m(a.fogDensity, b.fogDensity); r.fogColor = m(a.fogColor, b.fogColor)
        r.windStrength = m(a.windStrength, b.windStrength); r.gustiness = m(a.gustiness, b.gustiness)
        let wd = a.windDirection + (b.windDirection - a.windDirection) * t
        let wl = (wd.x * wd.x + wd.y * wd.y).squareRoot()
        r.windDirection = wl > 1e-4 ? wd / wl : b.windDirection
        r.wetness = m(a.wetness, b.wetness); r.puddles = m(a.puddles, b.puddles); r.snowCover = m(a.snowCover, b.snowCover)
        r.lightning = m(a.lightning, b.lightning); r.lightningBrightness = m(a.lightningBrightness, b.lightningBrightness)
        r.dust = m(a.dust, b.dust); r.dustColor = m(a.dustColor, b.dustColor)
        for key in Set(a.sounds.keys).union(b.sounds.keys) { r.sounds[key] = m(a.sounds[key] ?? 0, b.sounds[key] ?? 0) }
        for key in Set(a.modifiers.keys).union(b.modifiers.keys) { r.modifiers[key] = m(a.modifiers[key] ?? 1, b.modifiers[key] ?? 1) }
        return r
    }

    /// The same look with no precipitation, wetness, snow, dust, lightning or sound (presence kept for zero).
    func withPresence(_ p: Float) -> WeatherConditions {
        var c = self
        c.presence = p
        c.rain = 0; c.snow = 0; c.sand = 0; c.ash = 0
        c.rainShafts = 0; c.cloudDarkness = 0; c.sunlight = 1; c.ambient = 1; c.fogDensity = 0
        c.wetness = 0; c.puddles = 0; c.snowCover = 0; c.lightning = 0; c.dust = 0
        c.sounds = c.sounds.mapValues { _ in 0 }
        c.modifiers = c.modifiers.mapValues { _ in 1 }
        return c
    }

    /// The total precipitation (any kind).
    public var precipitation: Float { rain + snow + sand + ash }

    /// The multiplier `name` (1 when no weather sets it).
    public func modifier(_ name: String) -> Float { modifiers[name] ?? 1 }
}

/// A world's weather (`world.weather`).
@MainActor
public final class WeatherNode {
    public weak var world: World?
    /// Finds a profile by key ("preset:<name>", a path or "asset:<id>"). The default knows the
    /// presets; EngineAssets replaces it to read `.weather` files (`World.useWeatherAssets`).
    public var profiles: (String) -> WeatherProfile? = { key in
        key.hasPrefix("preset:") ? WeatherPreset.named(String(key.dropFirst(7)))?.profile : nil
    } {
        didSet { readsFiles = true }
    }
    /// Whether `profiles` was replaced (e.g. to read `.weather` files); the renderer connects its
    /// asset database when it wasn't.
    public private(set) var readsFiles = false
    /// The weather clock: seconds since 1970 UTC by default (zone servers agree when their clocks do).
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// Added to `clock` (a client following the server's clock).
    public var clockOffset: Double = 0
    /// Zones' weather the server sent (they win over the local schedule).
    public var replicated: [String: ZoneWeather] = [:]
    /// GM overrides, by zone (until their `end`).
    public private(set) var overrides: [String: ZoneWeather] = [:]
    /// The conditions at the camera (or the `AudioListener`), updated by the "weather" system.
    public private(set) var current = WeatherConditions()
    /// Where `current` was measured.
    public private(set) var currentPosition = Vec3.zero
    /// Accumulated surface wetness and snow at the camera (they lag the weather: rain wets surfaces
    /// over `wettingTime`, they dry over `dryingTime`; snow settles and melts likewise).
    public private(set) var surfaceWetness: Float = 0
    public private(set) var surfaceSnow: Float = 0
    /// Set to settle surfaces at once (the first update, a teleport, a screenshot).
    public var settleSurfaces = true
    /// Called when a zone's type changes (zone, new state).
    public var onChange: ((ZoneWeather) -> Void)?
    private var lastTypes: [String: String] = [:]
    private var cache: [String: ZoneWeather] = [:]
    /// Set by `applyMirror`: another process runs this weather (the editor's out-of-process
    /// play), so the surfaces are shown as they are rather than as the schedule's targets.
    public private(set) var isMirrored = false

    init(world: World) { self.world = world }

    /// What a mirror of this world needs to show the same weather (the schedule follows from the
    /// volumes and the clock): the clock offset, the server's and the GM's zone states and the surfaces.
    public struct MirrorState: Codable, Equatable, Sendable {
        public var clockOffset: Double
        public var replicated: [String: ZoneWeather]
        public var overrides: [String: ZoneWeather]
        public var surfaceWetness: Float
        public var surfaceSnow: Float
    }

    public var mirrorState: MirrorState {
        MirrorState(clockOffset: clockOffset, replicated: replicated, overrides: overrides, surfaceWetness: surfaceWetness, surfaceSnow: surfaceSnow)
    }

    /// Takes the state another process's weather sent (`mirrorState`).
    public func applyMirror(_ state: MirrorState) {
        clockOffset = state.clockOffset
        replicated = state.replicated
        overrides = state.overrides
        surfaceWetness = state.surfaceWetness
        surfaceSnow = state.surfaceSnow
        settleSurfaces = false
        cache = [:]
        isMirrored = true
    }

    /// The weather clock now.
    public var now: Double { clock() + clockOffset }

    /// The profile a volume names.
    public func profile(_ key: String) -> WeatherProfile? { profiles(key) }

    /// The weather of `zone` under `profileKey` at `time` (default now): the server's, a GM's, else the schedule's.
    public func state(zone: String, profileKey: String, at time: Double? = nil) -> ZoneWeather {
        let t = time ?? now
        if let o = overrides[zone], t < o.end { return o }
        if let r = replicated[zone], t >= r.start || r.forced, t < r.end || r.forced { return r }
        if let c = cache[zone], t >= c.start, t < c.end, time == nil { return c }
        guard let profile = profile(profileKey) else {
            return ZoneWeather(zone: zone, type: "clear", previous: "clear", start: -.infinity, end: .infinity, transition: 0)
        }
        let s = WeatherSchedule.state(profile, zone: zone, at: t)
        if time == nil { cache[zone] = s }
        return s
    }

    /// Forces `type` on `zone` for `duration` seconds (a GM; the server replicates it), blending
    /// in over `transition` (default: the profile's). nil `type` clears the override.
    public func force(zone: String, profileKey: String, type: String?, duration: Double = 1800, transition: Float? = nil) {
        guard let type else {
            overrides[zone] = nil
            cache[zone] = nil
            return
        }
        let t = now
        let before = state(zone: zone, profileKey: profileKey, at: t)
        let blend = transition ?? profile(profileKey)?.transitionTime ?? 30
        overrides[zone] = ZoneWeather(zone: zone, type: type, previous: before.blend(at: t) < 0.5 ? before.previous : before.type,
                                      start: t, end: t + max(duration, 1), transition: blend, forced: true)
    }

    /// The conditions of one zone at `time` (its transition blended).
    public func conditions(zone: String, profileKey: String, at time: Double? = nil) -> WeatherConditions {
        let t = time ?? now
        guard let profile = profile(profileKey) else { return WeatherConditions() }
        let s = state(zone: zone, profileKey: profileKey, at: t)
        func of(_ name: String) -> WeatherConditions {
            let type = profile.type(named: name) ?? WeatherType.builtin(name) ?? WeatherType(name: name)
            return WeatherConditions(type, windDirection: profile.windDirection, zone: zone)
        }
        let to = of(s.type)
        let blend = s.blend(at: t)
        return blend >= 1 ? to : of(s.previous).blended(to: to, blend)
    }

    /// The volumes of the world, sorted by priority (then entity index).
    public func volumes() -> [(entity: Entity, volume: WeatherVolume, matrix: Mat4)] {
        guard let world, world.existingStore(WeatherVolume.self) != nil else { return [] }
        var list: [(Entity, WeatherVolume, Mat4)] = []
        world.query(WeatherVolume.self) { e, v in
            list.append((e, v, world.get(GlobalTransform.self, for: e)?.matrix ?? world.worldMatrix(of: e)))
        }
        return list.sorted { ($0.1.priority, $0.0.index) < ($1.1.priority, $1.0.index) }
    }

    /// The zones (name and profile key) the world's outdoor volumes name.
    public func zones() -> [(zone: String, profile: String)] {
        var seen = Set<String>()
        return volumes().compactMap { item in
            guard !item.volume.indoor, seen.insert(item.volume.zoneName).inserted else { return nil }
            return (item.volume.zoneName, item.volume.profile)
        }
    }

    /// The weather at `point`: the volumes around it blended by priority and influence.
    public func conditions(at point: Vec3, time: Double? = nil) -> WeatherConditions {
        var result = WeatherConditions()
        var indoor: Float = 0
        for item in volumes() {
            let w = item.volume.influence(at: point, volumeWorld: item.matrix)
            guard w > 0 else { continue }
            if item.volume.indoor {
                indoor = max(indoor, w)
                continue
            }
            result = result.blended(to: conditions(zone: item.volume.zoneName, profileKey: item.volume.profile, at: time), w)
        }
        result.outdoors = 1 - indoor
        return result
    }

    /// The gameplay multiplier `name` at `point` (1 without weather there).
    public func modifier(_ name: String, at point: Vec3? = nil) -> Float {
        guard let point else { return current.modifier(name) }
        guard world?.existingStore(WeatherVolume.self) != nil else { return 1 }
        return conditions(at: point).modifier(name)
    }

    /// The lightning flashes near `time` for the zone the conditions are dominated by.
    public func flashes(conditions c: WeatherConditions, profileKey: String? = nil, around time: Double? = nil) -> [LightningFlash] {
        guard c.lightning > 0, c.outdoors > 0 else { return [] }
        let key = profileKey ?? volumes().first { $0.volume.zoneName == c.zone }?.volume.profile ?? ""
        let seed = profile(key).map { WeatherSchedule.seed(profile: $0, zone: c.zone) } ?? WeatherHash.fnv1a(c.zone)
        return LightningFlash.flashes(zoneSeed: seed ^ 0x5EED_F1A5, rate: c.lightning, around: time ?? now)
    }

    /// Updates `current` at `position` and the surfaces by `delta` seconds (the "weather" system does this each frame).
    public func update(at position: Vec3, delta: Float) {
        current = conditions(at: position)
        currentPosition = position
        // Wetness and snow approach their targets exponentially (Lagarde 2013: surfaces wet in a
        // minute or two and take longer to dry).
        let profileKey = volumes().first { $0.volume.zoneName == current.zone }?.volume.profile ?? ""
        let p = profile(profileKey) ?? WeatherProfile()
        let wetTarget = current.wetness * current.presence, snowTarget = current.snowCover * current.presence
        if settleSurfaces {
            surfaceWetness = wetTarget
            surfaceSnow = snowTarget
            settleSurfaces = false
        } else {
            func approach(_ v: Float, _ target: Float, up: Float, down: Float) -> Float {
                let tau = max(target > v ? up : down, 0.01)
                return v + (target - v) * (1 - expf(-max(delta, 0) / tau))
            }
            surfaceWetness = approach(surfaceWetness, wetTarget, up: p.wettingTime, down: p.dryingTime)
            surfaceSnow = approach(surfaceSnow, snowTarget, up: p.snowingTime, down: p.meltingTime)
        }
        for (zone, key) in zones() {
            let s = state(zone: zone, profileKey: key)
            if lastTypes[zone] != s.type {
                if lastTypes[zone] != nil { onChange?(s) }
                lastTypes[zone] = s.type
            }
        }
    }

    /// Sets the surfaces by hand (tests, editors).
    public func setSurfaces(wetness: Float, snow: Float) {
        surfaceWetness = min(max(wetness, 0), 1)
        surfaceSnow = min(max(snow, 0), 1)
        settleSurfaces = false
    }
}

enum WeatherAttachment {
    private struct Entry {
        weak var world: World?
        let node: WeatherNode
    }
    @MainActor private static var entries: [ObjectIdentifier: Entry] = [:]

    @MainActor static func node(for world: World) -> WeatherNode {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.node }
        entries = entries.filter { $0.value.world != nil }
        let node = WeatherNode(world: world)
        entries[key] = Entry(world: world, node: node)
        return node
    }
}

extension World {
    /// This world's weather: zones' schedules, GM overrides, the server's states and the
    /// conditions at any point (ACRO_NEEDS 25).
    @MainActor public var weather: WeatherNode { WeatherAttachment.node(for: self) }

    /// Adds the "weather" system: each frame, `weather.current` where `listener` says (EngineAssets'
    /// `addCameraWeatherSystem` passes the first camera; nil: the origin) and the surfaces' wetness
    /// and snow. No-op without `WeatherVolume`s.
    @MainActor public func addWeatherSystem(listener: (@MainActor (World) -> Vec3?)? = nil) {
        guard !systemNames(in: .update).contains("weather") else { return }
        addSystem("weather", stage: .update) { world in
            guard world.existingStore(WeatherVolume.self) != nil else { return }
            let position = listener?(world)
            world.weather.update(at: position ?? .zero, delta: world.time.delta)
        }
    }
}
