// The asset side of music builds (Music/MusicBuild.swift in EngineAudio): the importer and the
// database helpers that create and edit `.music` assets.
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

/// Imports `.music` files: checks that the JSON reads and warns about chords, notes,
/// instruments and patterns that won't play as written. Like audio files they produce no
/// sub-assets; the song is rendered as it plays (`AudioFile.decoder` streams it).
public struct MusicBuildImporter: AssetImporter {
    public init() {}

    public var name: String { "music" }
    public var fileExtensions: [String] { ["music"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let build: MusicBuild
        do { build = try MusicBuild.decode(context.data()) } catch {
            throw AssetError.unreadable("not a music build: \(error)")
        }
        for problem in build.problems() { context.warn(problem) }
        Self.checkSamples(of: build, &context)
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `build` to a new `.music` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createMusicBuild(_ build: MusicBuild, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try build.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// The contents of the `.music` asset `id` (nil if it isn't one or can't be read).
    public func musicBuild(of id: AssetID) -> MusicBuild? {
        guard record(id)?.importer == MusicBuildImporter().name, let path = path(of: id),
              let data = try? Data(contentsOf: project.url(forAssetPath: path)) else { return nil }
        return try? MusicBuild.decode(data)
    }

    /// Overwrites the `.music` asset `id` with `build` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeMusicBuild(_ build: MusicBuild, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try build.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
