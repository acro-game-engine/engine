import Foundation
import Testing
@testable import EngineCore
@testable import EngineAudio
@testable import EngineAssets

// SoundFont 2 reading: presets, zones with global and preset-level generators, stereo pairs,
// unsupported generators, and turning a preset into WAV files and a music sampler. The .sf2 is
// written in code (SoundFontWriter), so no third-party file is needed.

/// A small SoundFont: a mono low sample and a stereo high pair in "SFTests Piano", and a drum preset.
func soundFontTestsFile() -> Data {
    let low = SoundFontWriter.Sample(name: "Low A3", frames: musicSampleTestsSine(hz: 220, seconds: 0.2, rate: 22050), sampleRate: 22050,
                                     rootKey: 57, loopStart: 100, loopEnd: 2100)
    let high = musicSampleTestsSine(hz: 523.25, seconds: 0.1, rate: 22050)
    let left = SoundFontWriter.Sample(name: "High L", frames: high, sampleRate: 22050, rootKey: 72, loopStart: 10, loopEnd: 2000, type: 4, link: 2)
    let right = SoundFontWriter.Sample(name: "High R", frames: high.map { $0 * 0.5 }, sampleRate: 22050, rootKey: 72, loopStart: 10, loopEnd: 2000,
                                       type: 2, link: 1)
    let piano = SoundFontWriter.Preset(name: "SFTests Piano", program: 1, zones: [
        // Global zone: attack 0.1 s, release 1 s.
        SoundFontWriter.Zone(sample: -1, generators: [(34, -3986), (38, 0)]),
        SoundFontWriter.Zone(sample: 0, generators: [(43, SoundFontWriter.Zone.range(0, 59)), (54, 1), (51, 1), (52, 10), (48, 100), (17, -250),
                                                     (37, 200), (36, 0)]),
        SoundFontWriter.Zone(sample: 1, generators: [(43, SoundFontWriter.Zone.range(60, 127)), (44, SoundFontWriter.Zone.range(0, 100)),
                                                     (17, -500), (54, 3), (8, 5000)]),
        SoundFontWriter.Zone(sample: 2, generators: [(43, SoundFontWriter.Zone.range(60, 127)), (44, SoundFontWriter.Zone.range(0, 100)),
                                                     (17, 500), (54, 3)]),
    ], presetGenerators: [(43, SoundFontWriter.Zone.range(0, 100)), (48, 50)])
    let kit = SoundFontWriter.Preset(name: "SFTests Kit", bank: 128, program: 0, zones: [SoundFontWriter.Zone(sample: 0)])
    return SoundFontWriter(samples: [low, left, right], presets: [piano, kit]).data()
}

@Suite struct SoundFontTests {
    @Test func readsPresetsAndResolvesZones() throws {
        let font = try SoundFont(data: soundFontTestsFile())
        #expect(font.presets.map(\.name) == ["SFTests Piano", "SFTests Kit"])
        #expect(font.samples.map(\.name) == ["Low A3", "High L", "High R"])
        #expect(font.preset(named: "sftests piano")?.program == 1)
        #expect(font.preset(named: "Kit")?.bank == 128)
        #expect(font.preset(bank: 128, program: 0)?.name == "SFTests Kit")
        #expect(font.preset(program: 1)?.name == "SFTests Piano")
        #expect(font.presetList.map(\.zoneCount) == [2, 1])
        let piano = try #require(font.preset(named: "SFTests Piano"))
        let zones = font.zones(of: piano)
        #expect(zones.count == 2, "the stereo pair becomes one zone")
        let low = zones[0]
        #expect(low.keyLow == 0 && low.keyHigh == 59 && low.rootKey == 57)
        #expect(low.tuneCents == 110)
        #expect(low.attenuation == 150, "instrument 100 cB plus preset 50 cB")
        #expect(low.pan == -0.5 && low.sampleMode == 1)
        #expect(abs(low.attack - 0.1) < 0.001 && abs(low.release - 1) < 0.001 && abs(low.decay - 1) < 0.001)
        #expect(abs(low.sustain - 0.1) < 0.001)
        #expect(low.unsupported.isEmpty)
        let high = zones[1]
        #expect(high.rightSample == 2 && high.pan == 0)
        #expect(high.keyLow == 60 && high.keyHigh == 100, "the preset's key range narrows the instrument's")
        #expect(high.velocityHigh == 100 && high.sampleMode == 3)
        #expect(high.unsupported == ["initialFilterFc"])
        #expect(throws: (any Error).self) { try SoundFont(data: Data("RIFF....WAVE".utf8)) }
        #expect(throws: (any Error).self) { try SoundFont(data: Data()) }
    }

    @Test func presetsBecomeSamplersThatPlay() throws {
        let font = try SoundFont(data: soundFontTestsFile())
        let piano = try #require(font.preset(named: "SFTests Piano"))
        let made = font.sampler(for: piano, folder: "Samples/Piano", soundFontPath: "Fonts/test.sf2")
        #expect(made.files.map(\.path) == ["Samples/Piano/Low A3.wav", "Samples/Piano/High L.wav"])
        #expect(made.unsupported == ["initialFilterFc"])
        let stereo = try SoundBuffer(data: made.files[1].wav)
        #expect(stereo.channelCount == 2 && stereo.sampleRate == 22050)
        let zones = try #require(made.sampler.zones)
        #expect(zones[0] == MusicSampleZone(sample: "Samples/Piano/Low A3.wav", root: "A3", high: "B3", loop: true, loopStart: 100, loopEnd: 2100,
                                            tune: 110, gain: -6, pan: -0.5, attack: 0.1, decay: 0.35, sustain: 0.1, release: 1))
        #expect(zones[1].low == "C4" && zones[1].high == "E7" && zones[1].velocityHigh == 100 && zones[1].loopUntilRelease == true)
        #expect(made.sampler.soundFont == "Fonts/test.sf2" && made.sampler.preset == "SFTests Piano")
        // The files play.
        let source = MusicSampleTestsSource(files: Dictionary(uniqueKeysWithValues: made.files.map { ($0.path, $0.wav) }))
        for note in ["A3", "C5"] {
            let renderer = MusicRenderer(build: musicSampleTestsSong(note: note, samples: made.sampler, sampleRate: 22050), samples: source)
            #expect(renderer.sampleWarnings.isEmpty)
            #expect(renderer.renderAll().map(abs).max() ?? 0 > 0.01, "\(note) sounds")
        }
    }

    @MainActor @Test func importingAPresetWritesWAVAssets() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("SoundFontTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Fonts")
        defer { try? FileManager.default.removeItem(at: url) }
        let db = AssetDatabase(project: project)
        let sfURL = project.url(forAssetPath: "Fonts/SoundFontTests.sf2")
        try FileManager.default.createDirectory(at: sfURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try soundFontTestsFile().write(to: sfURL)
        db.refresh()
        let id = try #require(db.id(forPath: "Fonts/SoundFontTests.sf2"))
        #expect(db.record(id)?.importer == SoundFontImporter().name)
        #expect(db.soundFont(of: id)?.presets.count == 2)
        let made = try db.importSoundFontPreset(id, bank: 0, program: 1)
        #expect(made.files == ["Fonts/SoundFontTests SFTests Piano/Low A3.wav", "Fonts/SoundFontTests SFTests Piano/High L.wav"])
        for file in made.files { #expect(db.record(db.id(forPath: file)!)?.importer == AudioImporter().name) }
        // Again: the same files, unchanged.
        #expect(try db.importSoundFontPreset(id, name: "SFTests Piano").files == made.files)
        #expect(throws: (any Error).self) { try db.importSoundFontPreset(id, name: "Tuba") }
        // A broken .sf2 fails its import.
        try Data("not a soundfont".utf8).write(to: project.url(forAssetPath: "Fonts/Broken.sf2"))
        db.refresh()
        #expect(db.record(try #require(db.id(forPath: "Fonts/Broken.sf2")))?.importError != nil)
    }
}
