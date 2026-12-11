#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// `.weather` files (ACRO_NEEDS item 25): the importer validates a `WeatherProfile` (problems
// become warnings); `World.useWeatherAssets` lets `world.weather` read them by path or
// "asset:<id>" (as well as "preset:<name>"), cached per file version. See
// EngineScene/Gameplay/Weather for the schedule, zones and conditions.

public struct WeatherImporter: AssetImporter {
    public init() {}

    public var name: String { "weather" }
    public var fileExtensions: [String] { ["weather"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let profile: WeatherProfile
        do { profile = try WeatherProfile.decode(context.data()) } catch {
            throw AssetError.unreadable("not a weather profile: \(error)")
        }
        for warning in profile.validationWarnings() { context.warn(warning) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isWeatherProfile(_ id: AssetID) -> Bool { record(id)?.importer == WeatherImporter().name }

    /// The contents of the `.weather` asset `id` (nil if it isn't one or can't be read).
    public func weatherProfile(of id: AssetID) -> WeatherProfile? {
        guard isWeatherProfile(id), let data = try? fileData(of: id) else { return nil }
        return try? WeatherProfile.decode(data)
    }

    /// Writes `profile` to a new `.weather` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createWeather(_ profile: WeatherProfile, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try profile.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Overwrites the `.weather` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeWeather(_ profile: WeatherProfile, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try profile.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}

/// Finds weather profiles by key.
public enum WeatherResolver {
    /// "preset:<name>", a `.weather` path under Assets/ or "asset:<id>". Cached per file version.
    @MainActor
    public static func profile(_ key: String, assets: AssetDatabase?) -> WeatherProfile? {
        let key = key.trimmingCharacters(in: .whitespaces)
        guard !key.isEmpty else { return nil }
        if key.hasPrefix("preset:") { return WeatherPreset.named(String(key.dropFirst("preset:".count)))?.profile }
        guard let assets else { return nil }
        let id: AssetID?
        if let reference = AssetReference(key) {
            id = reference.asset
        } else {
            id = assets.id(forPath: key.hasPrefix("Assets/") ? String(key.dropFirst("Assets/".count)) : key)
        }
        guard let id, let record = assets.record(id), record.importer == WeatherImporter().name else { return nil }
        if let cached = cache[id], cached.hash == record.sourceHash { return cached.profile }
        guard let data = try? assets.fileData(of: id), let profile = try? WeatherProfile.decode(data) else { return nil }
        cache[id] = (record.sourceHash, profile)
        return profile
    }

    @MainActor private static var cache: [AssetID: (hash: String, profile: WeatherProfile)] = [:]
}

extension World {
    /// Lets `weather` read `.weather` files from `assets` (presets always work).
    @MainActor public func useWeatherAssets(_ assets: @escaping @MainActor () -> AssetDatabase?) {
        weather.profiles = { key in WeatherResolver.profile(key, assets: assets()) }
    }

    /// The "weather" system measuring `weather.current` at the first active camera (or the
    /// first `AudioListener`).
    @MainActor public func addCameraWeatherSystem() {
        addWeatherSystem { world in
            var best: (UInt32, Mat4)?
            if world.existingStore(Camera.self) != nil {
                world.query(Camera.self) { e, camera in
                    guard camera.isActive else { return }
                    if best == nil || e.index < best!.0 { best = (e.index, world.get(GlobalTransform.self, for: e)?.matrix ?? world.worldMatrix(of: e)) }
                }
            }
            if best == nil, world.existingStore(AudioListener.self) != nil {
                world.query(AudioListener.self) { e, _ in
                    if best == nil { best = (e.index, world.get(GlobalTransform.self, for: e)?.matrix ?? world.worldMatrix(of: e)) }
                }
            }
            return best.map { Vec3($0.1.c3.x, $0.1.c3.y, $0.1.c3.z) }
        }
    }
}
