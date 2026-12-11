// The asset side of SFZ instruments (Music/SFZ.swift in EngineAudio): the `.sfz` importer (it
// checks the file reads and has regions; its `#include`s are dependencies) and turning an SFZ
// instrument into sample files in the project plus a `MusicSampler`, like the `.sf2` import.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineScene

/// Registers `.sfz` files: checks that the file has regions. Like `.sf2` files they make no
/// sub-assets; `music.importSfz` (or `AssetDatabase.importSFZ`) copies the samples into the
/// project and makes a sampled instrument.
public struct SFZImporter: AssetImporter {
    public init() {}

    public var name: String { "sfz" }
    public var fileExtensions: [String] { ["sfz"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let text = String(decoding: try context.data(), as: UTF8.self)
        let ctx = context
        let instrument = SFZInstrument(text: text) { path in
            (try? ctx.readDependency(relativePath: path)).map { String(decoding: $0, as: UTF8.self) }
        }
        if instrument.regions.isEmpty { context.warn("the SFZ file has no <region>s") }
        for warning in instrument.warnings.prefix(8) { context.warn(warning) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// What `importSFZ` made.
    public struct SFZImport: Sendable {
        public var sampler: MusicSampler
        /// Sample files written (paths under `Assets/`).
        public var files: [String]
        /// Opcodes the instrument uses that the sampler doesn't play.
        public var unsupported: [String]
        /// Regions skipped, samples missing or not playable, parse problems.
        public var warnings: [String]
    }

    /// Reads the `.sfz` file at `url` (in the project or anywhere on disk), copies the samples it
    /// plays into `folder` (a path under `Assets/`; cut ones as WAV files, the rest as they are)
    /// and returns a sampled instrument playing them. With `drums`, regions are matched to drums
    /// by General MIDI drum note. Files already there with the same name are replaced.
    public func importSFZ(at url: URL, folder: String, drums: Bool = false) throws -> SFZImport {
        guard pack == nil else { throw AssetFileError.invalidPath("a pack is read-only") }
        guard let data = try? Data(contentsOf: url) else { throw AssetError.unreadable("\(url.path) can't be read") }
        let base = url.deletingLastPathComponent()
        func file(_ path: String) -> URL {
            path.hasPrefix("/") ? URL(fileURLWithPath: path) : path.split(separator: "/").reduce(base) { $0.appendingPathComponent(String($1)) }
        }
        let instrument = SFZInstrument(text: String(decoding: data, as: UTF8.self)) { path in
            (try? Data(contentsOf: file(path))).map { String(decoding: $0, as: UTF8.self) }
        }
        guard !instrument.regions.isEmpty else { throw AssetError.unreadable("\(url.lastPathComponent) has no <region>s") }
        let target = try Self.validated(folder)
        let assetsPath = url.standardizedFileURL.path.hasPrefix(project.assetsURL.standardizedFileURL.path + "/")
            ? String(url.standardizedFileURL.path.dropFirst(project.assetsURL.standardizedFileURL.path.count + 1)) : nil
        let made = instrument.sampler(folder: target, drums: drums, sfzPath: assetsPath ?? url.lastPathComponent) { path in
            try? Data(contentsOf: file(path))
        }
        guard !made.files.isEmpty else {
            throw AssetError.unreadable("\(url.lastPathComponent) plays no samples"
                                        + (made.warnings.isEmpty ? "" : ": " + made.warnings.prefix(4).joined(separator: "; ")))
        }
        let fm = FileManager.default
        for f in made.files {
            let dest = project.url(forAssetPath: try Self.validated(f.path))
            try fm.createDirectory(at: dest.deletingLastPathComponent(), withIntermediateDirectories: true)
            if (try? Data(contentsOf: dest)) != f.data { try f.data.write(to: dest, options: .engineAtomic) }
        }
        refresh()
        return SFZImport(sampler: made.sampler, files: made.files.map(\.path), unsupported: made.unsupported, warnings: made.warnings)
    }
}
