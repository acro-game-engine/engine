import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineAudio
@testable import EngineAssets

// SFZ instruments: parsing (headers and inheritance, #define / #include, comments, note names,
// sample paths with spaces) and the conversion to a MusicSampler (ranges, tuning, loops from
// opcodes or the WAV's smpl chunk, offset / end cuts, envelopes, skipped release triggers and
// round robins, unsupported opcodes, drum mapping by General MIDI note). SFZ text and samples
// are made in code.

/// A mono 16-bit WAV of a sine at `hz` (`frames` long at 44.1 kHz), with an optional smpl chunk.
private func sfzTestsWAV(hz: Double = 440, frames: Int = 4410, loop: (Int, Int)? = nil, root: Int? = nil) -> Data {
    let samples = (0..<frames).map { Float(0.5 * sin(2 * Double.pi * hz * Double($0) / 44100)) }
    var data = WAVWriter.encode(samples, channelCount: 1, sampleRate: 44100)
    guard loop != nil || root != nil else { return data }
    func u32(_ v: Int) -> [UInt8] { [UInt8(v & 0xFF), UInt8((v >> 8) & 0xFF), UInt8((v >> 16) & 0xFF), UInt8((v >> 24) & 0xFF)] }
    var body = u32(0) + u32(0) + u32(22675) + u32(root ?? 60) + u32(0) + u32(0) + u32(0) + u32(loop == nil ? 0 : 1) + u32(0)
    if let loop { body += u32(0) + u32(0) + u32(loop.0) + u32(loop.1) + u32(0) + u32(0) }
    data.append(contentsOf: Array("smpl".utf8) + u32(body.count) + body)
    let riffSize = data.count - 8
    data.replaceSubrange(4..<8, with: u32(riffSize))
    return data
}

@Suite struct SfzTests {
    @Test func headersInheritAndTextIsPreprocessed() {
        let text = """
            // a comment
            #define $ROOT 60
            #define $DIR Piano Samples
            <control> default_path=$DIR\\ octave_offset=0
            <global> volume=-6 ampeg_release=0.8 /* block
            comment */
            <group> lovel=0 hivel=63 pan=-20
            <region> sample=low c4.wav lokey=c3 hikey=f#4 pitch_keycenter=$ROOT
            <region> sample=high.wav key=g4 volume=-3
            <group> lovel=64
            <region> sample=loud.wav lokey=48 hikey=72 transpose=1 tune=-50
            #include "more.sfz"
            <curve> v000=0
            """
        let sfz = SFZInstrument(text: text) { $0 == "more.sfz" ? "<region> sample=sub/included.wav key=36" : nil }
        #expect(sfz.regions.count == 4)
        #expect(sfz.defaultPath == "Piano Samples/")
        let first = sfz.regions[0]
        #expect(first["sample"] == "low c4.wav", "sample paths may have spaces")
        #expect(first["volume"] == "-6" && first["hivel"] == "63" && first["pan"] == "-20" && first["ampeg_release"] == "0.8")
        #expect(first["pitch_keycenter"] == "60")
        #expect(sfz.regions[1]["volume"] == "-3", "a region's own opcode wins")
        #expect(sfz.regions[2]["hivel"] == nil && sfz.regions[2]["lovel"] == "64", "a new <group> starts over")
        #expect(sfz.regions[2]["volume"] == "-6", "but keeps the <global>")
        #expect(sfz.regions[3]["sample"] == "sub/included.wav")
        #expect(sfz.samplePath(of: first) == "Piano Samples/low c4.wav")
        #expect(sfz.warnings.contains { $0.contains("<curve>") })
        #expect(SFZInstrument.key("c4") == 60 && SFZInstrument.key("F#3") == 54 && SFZInstrument.key("db5") == 73 && SFZInstrument.key("21") == 21)
        #expect(SFZInstrument(text: "#include \"gone.sfz\"").warnings.contains { $0.contains("gone.sfz") })
    }

    @Test func regionsBecomeZones() throws {
        let text = """
            <control> default_path=s/ note_offset=0
            <global> ampeg_attack=0.01 ampeg_decay=0.5 ampeg_sustain=50 ampeg_release=0.4 fil_type=lpf_2p cutoff=800
            <region> sample=a.wav lokey=57 hikey=62 pitch_keycenter=a3 lovel=1 hivel=90 tune=-12 transpose=-12 volume=-6 pan=50
                loop_mode=loop_continuous loop_start=100 loop_end=4000
            <region> sample=a.wav lokey=63 hikey=70 pitch_keycenter=66 loopmode=loop_sustain loopstart=200 loopend=3000
            <region> sample=looped.wav key=72
            <region> sample=a.wav key=74 offset=441 end=2204 loop_mode=no_loop
            <region> sample=a.wav key=60 trigger=release
            <region> sample=rr.wav key=40 seq_length=2 seq_position=1
            <region> sample=rr2.wav key=40 seq_length=2 seq_position=2
            <region> sample=r1.wav key=41 lorand=0 hirand=0.5
            <region> sample=r2.wav key=41 lorand=0.5 hirand=1
            <region> sample=missing.wav key=42
            <region> sample=song.flac key=43
            <region> sample=*sine key=44
            """
        let files: [String: Data] = ["s/a.wav": sfzTestsWAV(), "s/looped.wav": sfzTestsWAV(loop: (1000, 2999), root: 72),
                                     "s/rr.wav": sfzTestsWAV(), "s/rr2.wav": sfzTestsWAV(), "s/r1.wav": sfzTestsWAV(), "s/r2.wav": sfzTestsWAV(),
                                     "s/song.flac": Data("fLaC....".utf8)]
        let made = SFZInstrument(text: text).sampler(folder: "Music/Piano", sampleData: { files[$0] })
        let zones = try #require(made.sampler.zones)
        #expect(zones.count == 6, "\(zones.map(\.sample))")
        let a = zones[0]
        #expect(a.sample == "Music/Piano/a.wav" && a.root == "A3" && a.low == "A3" && a.high == "D4")
        #expect(a.velocityLow == 1 && a.velocityHigh == 90)
        #expect(a.tune == -1212, "tune and transpose add up (cents)")
        #expect(a.gain == -6 && a.pan == 0.5)
        #expect(a.loop == true && a.loopStart == 100 && a.loopEnd == 4001 && a.loopUntilRelease == nil)
        #expect(a.attack == 0.01 && a.sustain == 0.5 && a.decay == 0.5 && a.release == 0.4)
        let b = zones[1]
        #expect(b.sample == "Music/Piano/a.wav", "the same file is copied once")
        #expect(b.loopUntilRelease == true && b.loopStart == 200 && b.loopEnd == 3001, "loopmode / loopstart / loopend aliases")
        let c = zones[2]
        #expect(c.loop == true && c.loopStart == 1000 && c.loopEnd == 3000, "the WAV's own loop is used")
        let cut = zones[3]
        #expect(cut.sample.hasSuffix(".wav") && cut.sample != a.sample && cut.loop == nil)
        let cutFile = try #require(made.files.first { $0.path == cut.sample })
        #expect(try SoundBuffer(data: cutFile.data).frameCount == 2204 + 1 - 441, "offset / end cut the file")
        #expect(zones[4].sample.hasSuffix("rr.wav") && zones[5].sample.hasSuffix("r1.wav"), "the first round robin / random layer is the zone")
        #expect(zones[4].roundRobin == [MusicSampleZone(sample: "Music/Piano/rr2.wav")], "the others are its takes, with only what differs")
        #expect(zones[5].roundRobin?.map(\.sample) == ["Music/Piano/r2.wav"], "random layers play in turn")
        #expect(made.files.count == 7, "\(made.files.map(\.path))")
        #expect(made.unsupported.contains("fil_type") && made.unsupported.contains("cutoff") && made.unsupported.contains("sample=*sine"))
        let warnings = made.warnings.joined(separator: "\n")
        #expect(warnings.contains("release-trigger"))
        #expect(!warnings.contains("only the first"))
        #expect(warnings.contains("lorand") && warnings.contains("in turn"))
        #expect(warnings.contains("missing.wav") && warnings.contains("not found"))
        #expect(warnings.contains("FLAC"))
    }

    @Test func drumRegionsMapByGeneralMIDINote() throws {
        let text = """
            <group> pitch_keytrack=0 ampeg_release=0.3
            <region> sample=kick soft.wav key=36 hivel=99
            <region> sample=kick hard.wav key=36 lovel=100
            <region> sample=snare.wav key=38
            <region> sample=hat.wav lokey=42 hikey=44 pitch_keycenter=42
            <region> sample=open.wav key=46
            <region> sample=crash.wav key=49
            <region> sample=tom.wav lokey=41 hikey=50 pitch_keycenter=45 pitch_keytrack=100
            <region> sample=cowbell.wav key=56
            """
        var files: [String: Data] = [:]
        for name in ["kick soft", "kick hard", "snare", "hat", "open", "crash", "tom", "cowbell"] { files[name + ".wav"] = sfzTestsWAV() }
        let made = SFZInstrument(text: text).sampler(folder: "Kit", drums: true, sampleData: { files[$0] })
        let drums = try #require(made.sampler.drums)
        #expect(made.sampler.zones == nil)
        #expect(drums["kick"]?.sample == "Kit/kick hard.wav" && drums["kick"]?.velocityLow == 100, "the layer that plays at velocity 100")
        #expect(drums["kick"]?.layers?.map(\.sample) == ["Kit/kick soft.wav"] && drums["kick"]?.layers?.first?.velocityHigh == 99,
                "the other velocity range is a layer")
        #expect(drums["pedalHat"]?.sample == "Kit/hat.wav", "44 is the pedal hat")
        #expect(drums["snare"]?.sample == "Kit/snare.wav" && drums["closedHat"]?.sample == "Kit/hat.wav")
        #expect(drums["openHat"]?.sample == "Kit/open.wav" && drums["crash"]?.sample == "Kit/crash.wav")
        #expect(drums["kick"]?.tune == nil, "pitch_keytrack=0: played as recorded")
        #expect(drums["lowTom"]?.sample == "Kit/tom.wav" && drums["lowTom"]?.tune == -400, "a keytracked tom is pitched to the drum's note (41 from 45)")
        #expect(drums["highTom"]?.tune == 300)
        #expect(drums["kick"]?.release == 0.3)
        #expect(!made.files.contains { $0.path.contains("cowbell") }, "only the files a drum uses are copied")
    }

    @Test func drumRoundRobinsBecomeTakesInOrder() throws {
        let text = """
            <group> seq_length=3
            <region> sample=s3.wav key=38 seq_position=3 volume=-2
            <region> sample=s1.wav key=38 seq_position=1
            <region> sample=s2.wav key=38 seq_position=2
            """
        var files: [String: Data] = [:]
        for name in ["s1", "s2", "s3"] { files[name + ".wav"] = sfzTestsWAV() }
        let made = SFZInstrument(text: text).sampler(folder: "Kit", drums: true, sampleData: { files[$0] })
        let snare = try #require(made.sampler.drums?["snare"])
        #expect(snare.sample == "Kit/s1.wav", "seq_position 1 is the zone")
        #expect(snare.roundRobin?.map(\.sample) == ["Kit/s2.wav", "Kit/s3.wav"], "then the others by seq_position")
        #expect(snare.roundRobin?.last?.gain == -2 && snare.roundRobin?.first?.gain == nil, "a take keeps only what differs")
        #expect(made.files.count == 3)
        #expect(made.warnings.isEmpty, "\(made.warnings)")
    }

    @MainActor @Test func importCopiesSamplesIntoTheProject() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("SfzTests-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: root) }
        let project = try Project.create(at: root.appendingPathComponent("Game"), name: "Game")
        // The instrument lives outside the project, with its samples in a subfolder.
        let library = root.appendingPathComponent("Library")
        try FileManager.default.createDirectory(at: library.appendingPathComponent("wav"), withIntermediateDirectories: true)
        try sfzTestsWAV().write(to: library.appendingPathComponent("wav/SfzTests A4.wav"))
        try Data("<control> default_path=wav/\n<region> sample=SfzTests A4.wav pitch_keycenter=69 unknown_opcode=1\n".utf8)
            .write(to: library.appendingPathComponent("SfzTests.sfz"))
        let db = AssetDatabase(project: project)
        let made = try db.importSFZ(at: library.appendingPathComponent("SfzTests.sfz"), folder: "Instruments/SfzTests")
        #expect(made.files == ["Instruments/SfzTests/SfzTests A4.wav"])
        #expect(made.sampler.zones?.first?.root == "A4")
        #expect(made.unsupported == ["unknown_opcode"])
        #expect(FileManager.default.fileExists(atPath: project.url(forAssetPath: "Instruments/SfzTests/SfzTests A4.wav").path))
        #expect(db.id(forPath: "Instruments/SfzTests/SfzTests A4.wav") != nil, "the copy is an audio asset")
        // A song using it plays the copied sample at the right pitch.
        let build = MusicBuild(tempo: 120, sections: [MusicSection(name: "a", bars: 1, progression: "I",
                                                                   tracks: ["k": MusicSectionTrack(notes: [MusicNote(pitch: "E5", start: 0, length: 2)], replace: true)])],
                               tracks: [MusicTrack(name: "k", instrument: "keys", pattern: MusicPattern(kind: "none"), reverb: 0, delay: 0,
                                                   samples: made.sampler)],
                               master: MusicMaster(reverbMix: 0, delayMix: 0), sampleRate: 22050)
        let renderer = MusicRenderer(build: build, samples: db.musicSampleSource)
        #expect(renderer.sampleWarnings.isEmpty)
        let out = renderer.renderAll()
        // The 0.1 s sample lasts about 0.067 s played a fifth up.
        let hz = musicSampleTestsFrequency(out, rate: 22050, from: 0.005, to: 0.06)
        #expect(abs(hz - 659.26) / 659.26 < 0.01, "E5, got \(hz) Hz")
        // The .sfz importer accepts the file (it registers .sfz assets).
        try FileManager.default.copyItem(at: library.appendingPathComponent("SfzTests.sfz"), to: project.url(forAssetPath: "SfzTests.sfz"))
        db.refresh()
        let id = try #require(db.id(forPath: "SfzTests.sfz"))
        #expect(db.record(id)?.importer == "sfz")
    }
}
