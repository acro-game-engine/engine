#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

// Post-FX profiles: the contents of a `.postfx` file (JSON, every key optional) are exactly a
// `PostProcessSettings` (the `PostProcess` component's fields), so a profile and a scene's
// post-processing are interchangeable.
//
// ```json
// {"tonemapper": "aces", "exposure": 0.3, "bloom": true, "bloomIntensity": 0.08,
//  "lift": [0.02, 0, 0.03], "gamma": [1, 1, 1], "gain": [1.05, 1, 0.95], "saturation": 1.1,
//  "contrast": 1.05, "vignette": 0.3, "vignetteSoftness": 0.5, "chromaticAberration": 0.1, "filmGrain": 0.05}
// ```
//
// Assignment: `Camera.postFX` names a profile for that camera; `PostFXVolume`s blend more
// profiles over it while the camera is inside (or near) them. `PostFXResolver` computes the
// settings the renderer uses each frame.

public typealias PostFXProfile = PostProcessSettings

extension PostProcessSettings {
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// Problems with a profile's values (out of range or contradicting each other). Values are
    /// still used, clamped where the renderer needs it.
    public func validationWarnings() -> [String] {
        var out: [String] = []
        if exposure < -10 || exposure > 10 { out.append("exposure \(exposure) is outside -10...10 EV") }
        if autoExposureMin > autoExposureMax { out.append("autoExposureMin is above autoExposureMax") }
        if adaptationSpeed <= 0 { out.append("adaptationSpeed should be above 0") }
        if bloomIntensity < 0 || bloomIntensity > 1 { out.append("bloomIntensity \(bloomIntensity) is outside 0...1") }
        if saturation < 0 || saturation > 2 { out.append("saturation \(saturation) is outside 0...2") }
        if contrast < 0.5 || contrast > 1.5 { out.append("contrast \(contrast) is outside 0.5...1.5") }
        if gamma.x <= 0 || gamma.y <= 0 || gamma.z <= 0 { out.append("gamma must be above 0") }
        if vignette < 0 || vignette > 1 { out.append("vignette \(vignette) is outside 0...1") }
        if vignetteSoftness <= 0 || vignetteSoftness > 1 { out.append("vignetteSoftness \(vignetteSoftness) is outside 0...1") }
        if chromaticAberration < 0 || chromaticAberration > 1 { out.append("chromaticAberration \(chromaticAberration) is outside 0...1") }
        if filmGrain < 0 || filmGrain > 1 { out.append("filmGrain \(filmGrain) is outside 0...1") }
        if focusDistance <= 0 { out.append("focusDistance should be above 0") }
        if focusRange < 0 { out.append("focusRange should be 0 or more") }
        if aperture < 0.5 || aperture > 64 { out.append("aperture f/\(aperture) is outside f/0.5...f/64") }
        if focalLength < 1 || focalLength > 2000 { out.append("focalLength \(focalLength) mm is outside 1...2000") }
        if lutIntensity < 0 || lutIntensity > 1 { out.append("lutIntensity \(lutIntensity) is outside 0...1") }
        if maxBlur < 0 || maxBlur > 10 { out.append("maxBlur \(maxBlur) is outside 0...10 (% of the height)") }
        if colorblindStrength < 0 || colorblindStrength > 1 { out.append("colorblindStrength \(colorblindStrength) is outside 0...1") }
        if ambientOcclusionIntensity < 0 || ambientOcclusionIntensity > 4 {
            out.append("ambientOcclusionIntensity \(ambientOcclusionIntensity) is outside 0...4")
        }
        if ambientOcclusionRadius <= 0 || ambientOcclusionRadius > 5 { out.append("ambientOcclusionRadius \(ambientOcclusionRadius) m is outside 0...5") }
        if screenSpaceGIIntensity < 0 || screenSpaceGIIntensity > 2 { out.append("screenSpaceGIIntensity \(screenSpaceGIIntensity) is outside 0...2") }
        if screenSpaceGIDistance <= 0 || screenSpaceGIDistance > 50 { out.append("screenSpaceGIDistance \(screenSpaceGIDistance) m is outside 0...50") }
        if screenSpaceReflectionsIntensity < 0 || screenSpaceReflectionsIntensity > 1 {
            out.append("screenSpaceReflectionsIntensity \(screenSpaceReflectionsIntensity) is outside 0...1")
        }
        if screenSpaceReflectionsMaxRoughness <= 0 || screenSpaceReflectionsMaxRoughness > 1 {
            out.append("screenSpaceReflectionsMaxRoughness \(screenSpaceReflectionsMaxRoughness) is outside 0...1")
        }
        if screenSpaceReflectionsDistance <= 0 || screenSpaceReflectionsDistance > 200 {
            out.append("screenSpaceReflectionsDistance \(screenSpaceReflectionsDistance) m is outside 0...200")
        }
        if rainOnLens < 0 || rainOnLens > 1 { out.append("rainOnLens \(rainOnLens) is outside 0...1") }
        return out
    }

    /// This profile moved toward `other` by `weight` (0 = this, 1 = other). Numbers and colors
    /// interpolate; the tonemapper and auto-exposure switch take `other`'s once `weight` reaches
    /// a half. Bloom stays on while either side has it, fading with the intensity; so does depth
    /// of field, fading with `maxBlur` (its focus target, like the switches, flips at a half).
    public func blended(to other: PostProcessSettings, weight: Float) -> PostProcessSettings {
        let t = min(max(weight, 0), 1)
        if t <= 0 { return self }
        if t >= 1 { return other }
        func mix(_ a: Float, _ b: Float) -> Float { a + (b - a) * t }
        func mix(_ a: Vec3, _ b: Vec3) -> Vec3 { a + (b - a) * t }
        var r = t >= 0.5 ? other : self
        r.exposure = mix(exposure, other.exposure)
        r.autoExposureMin = mix(autoExposureMin, other.autoExposureMin)
        r.autoExposureMax = mix(autoExposureMax, other.autoExposureMax)
        r.adaptationSpeed = mix(adaptationSpeed, other.adaptationSpeed)
        let a: Float = bloom ? bloomIntensity : 0
        let b: Float = other.bloom ? other.bloomIntensity : 0
        r.bloom = bloom || other.bloom
        r.bloomIntensity = mix(a, b)
        r.lift = mix(lift, other.lift)
        r.gamma = mix(gamma, other.gamma)
        r.gain = mix(gain, other.gain)
        r.saturation = mix(saturation, other.saturation)
        r.contrast = mix(contrast, other.contrast)
        r.vignette = mix(vignette, other.vignette)
        r.vignetteSoftness = mix(vignetteSoftness, other.vignetteSoftness)
        r.chromaticAberration = mix(chromaticAberration, other.chromaticAberration)
        r.filmGrain = mix(filmGrain, other.filmGrain)
        r.depthOfField = depthOfField || other.depthOfField
        r.focusDistance = depthOfField && other.depthOfField ? mix(focusDistance, other.focusDistance)
            : (depthOfField ? focusDistance : other.focusDistance)
        r.focusRange = depthOfField && other.depthOfField ? mix(focusRange, other.focusRange)
            : (depthOfField ? focusRange : other.focusRange)
        r.aperture = depthOfField && other.depthOfField ? mix(aperture, other.aperture) : (depthOfField ? aperture : other.aperture)
        r.focalLength = depthOfField && other.depthOfField ? mix(focalLength, other.focalLength)
            : (depthOfField ? focalLength : other.focalLength)
        r.maxBlur = mix(depthOfField ? maxBlur : 0, other.depthOfField ? other.maxBlur : 0)
        // Screen-space lighting stays on while either side has it, fading with its intensity (an
        // effect only one side has blends from intensity 0); radius, distances and roughness mix.
        func effect(_ on: Bool, _ otherOn: Bool, _ value: Float, _ otherValue: Float) -> Float {
            mix(on ? value : 0, otherOn ? otherValue : 0)
        }
        r.ambientOcclusion = ambientOcclusion || other.ambientOcclusion
        r.ambientOcclusionIntensity = effect(ambientOcclusion, other.ambientOcclusion, ambientOcclusionIntensity,
                                             other.ambientOcclusionIntensity)
        r.ambientOcclusionRadius = mix(ambientOcclusionRadius, other.ambientOcclusionRadius)
        r.screenSpaceGI = screenSpaceGI || other.screenSpaceGI
        r.screenSpaceGIIntensity = effect(screenSpaceGI, other.screenSpaceGI, screenSpaceGIIntensity, other.screenSpaceGIIntensity)
        r.screenSpaceGIDistance = mix(screenSpaceGIDistance, other.screenSpaceGIDistance)
        r.screenSpaceReflections = screenSpaceReflections || other.screenSpaceReflections
        r.screenSpaceReflectionsIntensity = effect(screenSpaceReflections, other.screenSpaceReflections,
                                                   screenSpaceReflectionsIntensity, other.screenSpaceReflectionsIntensity)
        r.screenSpaceReflectionsMaxRoughness = mix(screenSpaceReflectionsMaxRoughness, other.screenSpaceReflectionsMaxRoughness)
        r.screenSpaceReflectionsDistance = mix(screenSpaceReflectionsDistance, other.screenSpaceReflectionsDistance)
        r.rainOnLens = mix(rainOnLens, other.rainOnLens)
        // The color vision filter switches at a half like the tonemapper; the same one fades its strength.
        if colorblind == other.colorblind && colorblindSimulate == other.colorblindSimulate {
            r.colorblindStrength = mix(colorblindStrength, other.colorblindStrength)
        }
        // The same LUT fades its intensity; between two LUTs the first fades out, then the second in.
        let lutA: Float = lut.isEmpty ? 0 : lutIntensity, lutB: Float = other.lut.isEmpty ? 0 : other.lutIntensity
        if lut == other.lut {
            r.lutIntensity = mix(lutIntensity, other.lutIntensity)
        } else if lut.isEmpty || other.lut.isEmpty {
            r.lut = lut.isEmpty ? other.lut : lut
            r.lutIntensity = mix(lutA, lutB)
        } else {
            r.lut = t < 0.5 ? lut : other.lut
            r.lutIntensity = t < 0.5 ? lutA * (1 - 2 * t) : lutB * (2 * t - 1)
        }
        return r
    }
}

/// Ready-made looks for a new profile.
public enum PostFXPreset: String, CaseIterable, Sendable {
    case neutral, cinematic, warm, cold, noir, retro

    public var settings: PostProcessSettings {
        var s = PostProcessSettings(tonemapper: .neutral, bloom: true, bloomIntensity: 0.03)
        switch self {
        case .neutral:
            s.bloom = false
        case .cinematic:
            s.tonemapper = .aces
            s.exposure = -0.2
            s.bloomIntensity = 0.06
            s.lift = Vec3(0.0, 0.01, 0.025)
            s.gain = Vec3(1.06, 1.0, 0.92)
            s.contrast = 1.12
            s.saturation = 0.92
            s.vignette = 0.35
            s.filmGrain = 0.06
            s.chromaticAberration = 0.08
        case .warm:
            s.tonemapper = .aces
            s.bloomIntensity = 0.05
            s.lift = Vec3(0.02, 0.005, 0)
            s.gamma = Vec3(1.04, 1.0, 0.94)
            s.gain = Vec3(1.1, 1.02, 0.88)
            s.saturation = 1.1
            s.vignette = 0.15
        case .cold:
            s.tonemapper = .neutral
            s.bloomIntensity = 0.04
            s.lift = Vec3(0, 0.005, 0.03)
            s.gamma = Vec3(0.96, 1.0, 1.06)
            s.gain = Vec3(0.9, 0.98, 1.1)
            s.saturation = 0.85
            s.contrast = 1.05
            s.vignette = 0.2
        case .noir:
            s.tonemapper = .aces
            s.bloomIntensity = 0.04
            s.saturation = 0
            s.contrast = 1.3
            s.gain = Vec3(1.1, 1.1, 1.1)
            s.vignette = 0.55
            s.vignetteSoftness = 0.6
            s.filmGrain = 0.15
        case .retro:
            s.tonemapper = .reinhard
            s.exposure = 0.3
            s.bloomIntensity = 0.07
            s.lift = Vec3(0.04, 0.02, 0.05)
            s.gamma = Vec3(1.05, 0.95, 1.0)
            s.gain = Vec3(1.1, 1.0, 0.9)
            s.saturation = 1.35
            s.contrast = 1.15
            s.vignette = 0.45
            s.chromaticAberration = 0.25
            s.filmGrain = 0.2
        }
        return s
    }
}

/// Blends profiles over the camera's look by volume. Place on an entity (its `Transform`
/// positions, rotates and scales the shape); while the active camera is inside, `profile`
/// blends over the camera's look by `weight`, fading in over `blendDistance` outside the shape.
/// Overlapping volumes apply in `priority` order (higher last, so it wins).
public struct PostFXVolume: Component, Codable, Equatable, Sendable {
    public static let componentName = "PostFXVolume"

    public enum Shape: String, Codable, CaseIterable, Sendable { case box, sphere }

    /// A `.postfx` path relative to `Assets/` or an "asset:<id>" reference.
    public var profile: String
    public var shape: Shape
    /// Box: full extents in the entity's local space.
    public var size: Vec3
    /// Sphere: radius in the entity's local space.
    public var radius: Float
    /// Distance outside the shape over which the effect fades in (0 = hard edge).
    public var blendDistance: Float
    public var priority: Int
    /// Strength inside the shape (0...1).
    public var weight: Float
    /// Affects every camera everywhere, ignoring the shape.
    public var isGlobal: Bool

    public init(profile: String = "", shape: Shape = .box, size: Vec3 = Vec3(10, 10, 10), radius: Float = 5,
                blendDistance: Float = 2, priority: Int = 0, weight: Float = 1, isGlobal: Bool = false) {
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

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = PostFXVolume()
        profile = try c.decodeIfPresent(String.self, forKey: .profile) ?? d.profile
        shape = try c.decodeIfPresent(Shape.self, forKey: .shape) ?? d.shape
        size = try c.decodeIfPresent(Vec3.self, forKey: .size) ?? d.size
        radius = try c.decodeIfPresent(Float.self, forKey: .radius) ?? d.radius
        blendDistance = try c.decodeIfPresent(Float.self, forKey: .blendDistance) ?? d.blendDistance
        priority = try c.decodeIfPresent(Int.self, forKey: .priority) ?? d.priority
        weight = try c.decodeIfPresent(Float.self, forKey: .weight) ?? d.weight
        isGlobal = try c.decodeIfPresent(Bool.self, forKey: .isGlobal) ?? d.isGlobal
    }

    public static var fieldHints: [String: FieldHints] {
        [
            "size": FieldHints(tooltip: "Box extents"),
            "radius": FieldHints(range: 0...1000, step: 0.1),
            "blendDistance": FieldHints(range: 0...100, step: 0.1),
            "weight": FieldHints(range: 0...1, step: 0.01),
        ]
    }

    @MainActor public static func registerComponents() { ComponentRegistry.register(PostFXVolume.self) }

    /// How strongly the volume applies at `point` (world space) for a volume whose entity has
    /// world matrix `matrix`: `weight` inside, fading to 0 over `blendDistance` outside.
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

/// Finds the post-processing a frame uses.
public enum PostFXResolver {
    /// The profile `key` names (path or "asset:<id>"), or nil if it names none or isn't a `.postfx`.
    @MainActor
    public static func profile(_ key: String, assets: AssetDatabase?) -> PostProcessSettings? {
        let key = key.trimmingCharacters(in: .whitespaces)
        guard !key.isEmpty, let assets else { return nil }
        let id: AssetID?
        if let reference = AssetReference(key) {
            id = reference.asset
        } else {
            id = assets.id(forPath: key.hasPrefix("Assets/") ? String(key.dropFirst("Assets/".count)) : key)
        }
        guard let id, assets.record(id)?.importer == PostFXImporter().name else { return nil }
        return assets.prefab(AssetReference(id))?.roots.first?.postFX
    }

    /// The camera's profile (else the scene's `PostProcess` component) with the volumes the
    /// camera is in blended over it, then the strongest `ScreenFade`; nil when nothing asks for post-processing.
    @MainActor
    public static func resolve(world: World, camera: Camera, cameraWorld: Mat4, assets: AssetDatabase?) -> PostProcessSettings? {
        var settings = profile(camera.postFX, assets: assets) ?? PostProcessSettings.find(in: world)
        var volumes: [(priority: Int, index: UInt32, volume: PostFXVolume, world: Mat4)] = []
        world.query(PostFXVolume.self) { entity, volume in
            volumes.append((volume.priority, entity.index, volume,
                            world.get(GlobalTransform.self, for: entity)?.matrix ?? world.worldMatrix(of: entity)))
        }
        guard !volumes.isEmpty else {
            return autoFocused(ScreenFade.strongest(in: world)?.applied(to: settings) ?? settings, world: world, cameraWorld: cameraWorld)
        }
        let eye = Vec3(cameraWorld.c3.x, cameraWorld.c3.y, cameraWorld.c3.z)
        for item in volumes.sorted(by: { ($0.priority, $0.index) < ($1.priority, $1.index) }) {
            let weight = item.volume.influence(at: eye, volumeWorld: item.world)
            guard weight > 0, let profile = profile(item.volume.profile, assets: assets) else { continue }
            settings = (settings ?? PostProcessSettings()).blended(to: profile, weight: weight)
        }
        return autoFocused(ScreenFade.strongest(in: world)?.applied(to: settings) ?? settings, world: world, cameraWorld: cameraWorld)
    }

    /// `settings` with depth of field focused on its `focusTarget` (the first entity with that
    /// `Name`): its distance from the camera along the view axis (at least 0.1 m). Unchanged
    /// without depth of field, a target, or an entity of that name.
    @MainActor
    public static func autoFocused(_ settings: PostProcessSettings?, world: World, cameraWorld: Mat4) -> PostProcessSettings? {
        guard var settings, settings.depthOfField else { return settings }
        let name = settings.focusTarget.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { return settings }
        var target: Entity?
        world.query(Name.self) { entity, entityName in
            if entityName.value == name, target == nil || entity.index < target!.index { target = entity }
        }
        guard let target else { return settings }
        let m = world.get(GlobalTransform.self, for: target)?.matrix ?? world.worldMatrix(of: target)
        let eye = Vec3(cameraWorld.c3.x, cameraWorld.c3.y, cameraWorld.c3.z)
        let back = normalize(Vec3(cameraWorld.c2.x, cameraWorld.c2.y, cameraWorld.c2.z))
        let offset = Vec3(m.c3.x, m.c3.y, m.c3.z) - eye
        settings.focusDistance = max(-dot(offset, back), 0.1)
        return settings
    }
}

/// `.postfx` files: the profile is validated (problems become warnings) and stored as the
/// single node of an otherwise empty prefab (so it reaches built games through the asset pack).
public struct PostFXImporter: AssetImporter {
    public init() {}

    public var name: String { "postfx" }
    public var fileExtensions: [String] { ["postfx"] }
    public var version: Int { 2 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        var profile: PostProcessSettings
        do { profile = try AssetJSON.decoder().decode(PostProcessSettings.self, from: context.data()) } catch {
            throw AssetError.unreadable("not a post-fx profile: \(error)")
        }
        for warning in profile.validationWarnings() { context.warn(warning) }
        // The LUT as "asset:<id>", so cooking ships it with the profile.
        let lutKey = profile.lut.trimmingCharacters(in: .whitespaces)
        if !lutKey.isEmpty, AssetReference(lutKey) == nil {
            let path = lutKey.hasPrefix("Assets/") ? String(lutKey.dropFirst("Assets/".count)) : lutKey
            if let id = context.assetsByPath[path] {
                profile.lut = AssetReference(id).description
            } else {
                context.warn("lut \(lutKey): no such asset (a path under Assets/)")
                // Remembered as a missing dependency, so adding the file later reimports this profile.
                let up = String(repeating: "../", count: context.assetPath.split(separator: "/").count - 1)
                _ = try? context.readDependency(relativePath: up + path)
            }
        }
        let stem = context.assetPath.pathLastComponent.pathDeletingExtension
        var asset = ImportedAsset()
        var namer = SubAssetNamer()
        let prefab = namer.id(kind: "prefab", name: stem, index: 0)
        asset.add(prefab, name: stem, .prefab(PrefabAsset(roots: [PrefabNode(name: stem, postFX: profile)])))
        asset.main = prefab
        return asset
    }
}

extension AssetDatabase {
    /// Writes `profile` to a new `.postfx` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createPostFX(_ profile: PostProcessSettings, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try profile.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// The contents of the `.postfx` asset `id` (nil if it isn't one or can't be read).
    public func postFX(of id: AssetID) -> PostProcessSettings? {
        guard record(id)?.importer == PostFXImporter().name, let path = path(of: id),
              let data = try? Data(contentsOf: project.url(forAssetPath: path)) else { return nil }
        return try? AssetJSON.decoder().decode(PostProcessSettings.self, from: data)
    }

    /// Overwrites the `.postfx` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writePostFX(_ profile: PostProcessSettings, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try profile.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
