// The asset side of sampled music instruments (Music/MusicSamples.swift and SoundFont.swift in
// EngineAudio): where songs find their sample files (the project's `Assets/` folder, mounted
// packs), the `.music` importer's sample checks (missing files warn, and every sample is a
// dependency, so editing one reimports the song), the `.sf2` importer, and turning a SoundFont
// preset into WAV files plus a `MusicSampler`.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineScene

/// Sample files read from a cooked pack, by their path under `Assets/`.
public struct PackMusicSampleSource: MusicSampleSource {
    public let pack: AssetPack
    private let idsByPath: [String: AssetID]

    public init(pack: AssetPack) {
        self.pack = pack
        idsByPath = Dictionary(pack.manifest.assets.map { ($0.path, $0.id) }, uniquingKeysWith: { first, _ in first })
    }

    public func data(forPath path: String) -> Data? {
        guard let id = idsByPath[MusicSampleLibrary.normalized(path)] else { return nil }
        return try? pack.data(of: id)
    }
}

/// Registers `.sf2` files: checks that the file reads and has presets. Like audio files they
/// make no sub-assets; `music.importSoundFont` (or `AssetDatabase.importSoundFontPreset`) turns
/// a preset into WAV files and a sampled instrument.
public struct SoundFontImporter: AssetImporter {
    public init() {}

    public var name: String { "soundfont" }
    public var fileExtensions: [String] { ["sf2"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let font: SoundFont
        do { font = try SoundFont(data: context.data()) } catch {
            throw AssetError.unreadable("not a SoundFont 2 file: \(error)")
        }
        if font.presets.isEmpty { context.warn("the SoundFont has no presets") }
        return ImportedAsset()
    }
}

extension MusicBuildImporter {
    /// Reads every sample the song names (so the song reimports when one changes, appears or
    /// goes away) and warns about the ones that are missing or aren't audio.
    static func checkSamples(of build: MusicBuild, _ context: inout ImportContext) {
        let depth = context.assetPath.split(separator: "/").count - 1
        let up = String(repeating: "../", count: max(depth, 0))
        for path in build.samplePaths {
            let normalized = MusicSampleLibrary.normalized(path)
            let data: Data
            do { data = try context.readDependency(relativePath: up + normalized) } catch {
                context.warn("sample \"\(normalized)\" not found: the track plays its synth preset (or the synth drum) instead")
                continue
            }
            let isJSON = data.first(where: { $0 > 0x20 }) == UInt8(ascii: "{")
            if !isJSON && AudioFile.format(of: data) == nil {
                context.warn("sample \"\(normalized)\" isn't a WAV, Ogg Vorbis, MP3 or .sfx file")
            }
        }
    }
}

extension AssetDatabase {
    /// Where this database's songs read samples: the project's `Assets/` folder, or the pack.
    public var musicSampleSource: any MusicSampleSource {
        if let pack { return PackMusicSampleSource(pack: pack) }
        return MusicFileSampleSource(assetsDirectory: project.assetsURL)
    }

    /// Lets songs played anywhere (`AudioFile.decoder(data:)`, `MusicBuild.render()`) find this database's samples.
    func registerMusicSampleSource() {
        let key = pack.map { "pack:" + $0.url.path } ?? "project:" + project.assetsURL.path
        MusicSampleLibrary.register(musicSampleSource, key: key)
    }

    /// The SoundFont in the `.sf2` asset `id` (nil if it isn't one or doesn't read).
    public func soundFont(of id: AssetID) -> SoundFont? {
        guard record(id)?.importer == SoundFontImporter().name, let data = try? fileData(of: id) else { return nil }
        return try? SoundFont(data: data)
    }

    /// What `importSoundFontPreset` made.
    public struct SoundFontImport: Sendable {
        public var sampler: MusicSampler
        public var preset: SoundFont.Preset
        /// WAV files written (paths under `Assets/`).
        public var files: [String]
        /// Generators the preset uses that the sampler doesn't play.
        public var unsupported: [String]
    }

    /// Writes the samples of a preset of the `.sf2` asset `id` as WAV files in `folder` (default
    /// "<sf2 folder>/<sf2 name> <preset name>") and returns a sampled instrument playing them.
    /// The preset is found by `name`, else `bank` and `program` (default the first preset).
    /// Files already there with the same name are replaced.
    public func importSoundFontPreset(_ id: AssetID, name: String? = nil, bank: Int? = nil, program: Int? = nil,
                                      folder: String? = nil) throws -> SoundFontImport {
        guard pack == nil else { throw AssetFileError.invalidPath("a pack is read-only") }
        guard let sfPath = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        guard let font = soundFont(of: id) else { throw AssetError.unreadable("\(sfPath) isn't a readable SoundFont 2 file") }
        guard let preset = font.preset(named: name, bank: bank, program: program) else {
            let wanted = name.map { "\"\($0)\"" } ?? "bank \(bank ?? 0) program \(program ?? 0)"
            throw AssetError.unreadable("\(sfPath) has no preset \(wanted) (it has \(font.presets.count): "
                                        + font.presets.prefix(12).map(\.name).joined(separator: ", ") + (font.presets.count > 12 ? "…" : "") + ")")
        }
        let sfFolder = sfPath.split(separator: "/").dropLast().joined(separator: "/")
        let sfName = (sfPath.split(separator: "/").last.map(String.init) ?? "SoundFont").pathDeletingExtension
        let defaultFolder = (sfFolder.isEmpty ? "" : sfFolder + "/") + SoundFontNames.clean("\(sfName) \(preset.name)")
        let target = try Self.validated(folder ?? defaultFolder)
        let made = font.sampler(for: preset, folder: target, soundFontPath: sfPath)
        guard !made.files.isEmpty else { throw AssetError.unreadable("preset \"\(preset.name)\" plays no samples") }
        let fm = FileManager.default
        for file in made.files {
            let url = project.url(forAssetPath: try Self.validated(file.path))
            try fm.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
            if (try? Data(contentsOf: url)) != file.wav { try file.wav.write(to: url, options: .engineAtomic) }
        }
        refresh()
        return SoundFontImport(sampler: made.sampler, preset: preset, files: made.files.map(\.path), unsupported: made.unsupported)
    }
}

/// File-name cleaning shared with the SoundFont converter.
enum SoundFontNames {
    static func clean(_ name: String) -> String {
        let cleaned = String(name.map { $0.isLetter || $0.isNumber || $0 == " " || $0 == "-" || $0 == "_" ? $0 : "_" })
            .trimmingCharacters(in: .whitespaces)
        return cleaned.isEmpty ? "SoundFont" : cleaned
    }
}
