import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAudio
@testable import EngineAssets

// Music builds: theory (scales, note names, Roman numeral chord spelling with sevenths,
// borrowed and secondary chords, inversions), pattern generators, melodies that fit the key,
// the generator, deterministic rendering without clipping, and the .music importer and decoder.

@Suite struct MusicBuildTests {
    // MARK: Theory

    @Test func noteNamesAndMIDI() {
        #expect(MusicPitch.midi("C4") == 60)
        #expect(MusicPitch.midi("A4") == 69)
        #expect(MusicPitch.midi("F#3") == 54)
        #expect(MusicPitch.midi("Bb2") == 46)
        #expect(MusicPitch.midi("Cb4") == 59)
        #expect(MusicPitch.midi("B#3") == 60)
        #expect(MusicPitch.midi("C-1") == 0)
        #expect(MusicPitch.midi("H4") == nil)
        #expect(MusicPitch.midi("C") == nil)
        #expect(MusicPitch.name(61) == "C#4")
        #expect(MusicPitch.name(61, flats: true) == "Db4")
        #expect(abs(MusicPitch.frequency(69) - 440) < 0.001)
    }

    @Test func scaleDegrees() {
        let c = MusicKey(root: 0, scale: .major)
        #expect((1...8).map { c.midi(degree: $0, octave: 4) } == [60, 62, 64, 65, 67, 69, 71, 72])
        #expect(c.midi(degree: -1, octave: 4) == 59)  // the note below the root
        let a = MusicKey(root: 9, scale: .naturalMinor)
        #expect((1...7).map { a.midi(degree: $0, octave: 3) } == [57, 59, 60, 62, 64, 65, 67])
        #expect(MusicKey(root: 9, scale: .harmonicMinor).midi(degree: 7, octave: 3) == 68)  // G#
        #expect(MusicKey(root: 2, scale: .dorian).pitchClasses == [2, 4, 5, 7, 9, 11, 0])
        #expect(MusicKey(root: 7, scale: .mixolydian).pitchClasses == [7, 9, 11, 0, 2, 4, 5])
        #expect(MusicKey(root: 0, scale: .pentatonicMinor).pitchClasses == [0, 3, 5, 7, 10])
        #expect(MusicKey(root: 0, scale: .blues).pitchClasses == [0, 3, 5, 6, 7, 10])
        #expect(c.snapped(61) == 60)
        #expect(c.step(64, by: 2) == 67)
        #expect(c.step(60, by: -1) == 59)
        #expect(MusicScale.named("minor") == .naturalMinor)
        #expect(MusicScale.named("Aeolian") == .naturalMinor)
        #expect(MusicScale.named("klingon") == nil)
    }

    private func spell(_ symbol: String, _ key: MusicKey = MusicKey(root: 0, scale: .major)) throws -> [String] {
        try MusicChord.parse(symbol, in: key).noteNames(flats: true)
    }

    @Test func romanNumeralTriadsInMajorAndMinor() throws {
        #expect(try spell("I") == ["C", "E", "G"])
        #expect(try spell("ii") == ["D", "F", "A"])
        #expect(try spell("iii") == ["E", "G", "B"])
        #expect(try spell("IV") == ["F", "A", "C"])
        #expect(try spell("V") == ["G", "B", "D"])
        #expect(try spell("vi") == ["A", "C", "E"])
        #expect(try spell("vii°") == ["B", "D", "F"])
        #expect(try spell("viidim") == ["B", "D", "F"])
        #expect(try spell("III+") == ["E", "Ab", "C"])  // augmented (G#, spelled with flats)
        let aMinor = MusicKey(root: 9, scale: .naturalMinor)
        #expect(try spell("i", aMinor) == ["A", "C", "E"])
        #expect(try spell("III", aMinor) == ["C", "E", "G"])
        #expect(try spell("VI", aMinor) == ["F", "A", "C"])
        #expect(try spell("VII", aMinor) == ["G", "B", "D"])
        #expect(try spell("V", aMinor) == ["E", "Ab", "B"])  // major V in minor (G#)
        // Suspensions and added tones.
        #expect(try spell("Isus4") == ["C", "F", "G"])
        #expect(try spell("Vsus2") == ["G", "A", "D"])
        #expect(try spell("Iadd9") == ["C", "E", "G", "D"])
    }

    @Test func romanNumeralSevenths() throws {
        #expect(try spell("V7") == ["G", "B", "D", "F"])  // dominant
        #expect(try spell("ii7") == ["D", "F", "A", "C"])  // minor seventh
        #expect(try spell("Imaj7") == ["C", "E", "G", "B"])
        #expect(try spell("IM7") == ["C", "E", "G", "B"])
        #expect(try spell("IVmaj7") == ["F", "A", "C", "E"])
        #expect(try spell("viiø7") == ["B", "D", "F", "A"])  // half-diminished
        #expect(try spell("vii°7") == ["B", "D", "F", "Ab"])  // fully diminished
        #expect(try spell("V9") == ["G", "B", "D", "F", "A"])
        let cMinor = MusicKey(root: 0, scale: .harmonicMinor)
        #expect(try spell("vii°7", cMinor) == ["B", "D", "F", "Ab"])
        #expect(try spell("imaj7", cMinor) == ["C", "Eb", "G", "B"])
    }

    @Test func borrowedAndSecondaryChords() throws {
        #expect(try spell("bVII") == ["Bb", "D", "F"])
        #expect(try spell("bVI") == ["Ab", "C", "Eb"])
        #expect(try spell("bIII") == ["Eb", "G", "Bb"])
        #expect(try spell("iv") == ["F", "Ab", "C"])  // borrowed minor iv
        #expect(try spell("bII") == ["Db", "F", "Ab"])  // Neapolitan
        // An accidental counts from the major scale in a minor key too: bVII in C minor is Bb.
        #expect(try spell("bVII", MusicKey(root: 0, scale: .naturalMinor)) == ["Bb", "D", "F"])
        // Secondary dominants.
        #expect(try spell("V/V") == ["D", "Gb", "A"])  // D major (F#)
        #expect(try spell("V7/V") == ["D", "Gb", "A", "C"])
        #expect(try spell("V7/ii") == ["A", "Db", "E", "G"])  // A7 (C#)
        #expect(try spell("V/vi") == ["E", "Ab", "B"])  // E major (G#)
        #expect(try spell("vii°/V") == ["Gb", "A", "C"])  // F# diminished
        #expect(try spell("V7/IV") == ["C", "E", "G", "Bb"])
    }

    @Test func inversionsAndLengths() throws {
        let c = MusicKey(root: 0, scale: .major)
        let first = try MusicChord.parse("I6", in: c)
        #expect(first.bass == 4 && first.pitchClasses == [0, 4, 7])
        #expect(try MusicChord.parse("I64", in: c).bass == 7)
        #expect(try MusicChord.parse("V65", in: c).bass == 11)
        #expect(try MusicChord.parse("V43", in: c).bass == 2)
        #expect(try MusicChord.parse("V42", in: c).bass == 5)
        #expect(try MusicChord.parse("IV/5", in: c).bass == 0)
        #expect(try MusicChord.parse("I/3", in: c).bass == 4)
        #expect(try MusicChord.parse("V7/7", in: c).bass == 5)
        #expect(try MusicChord.parse("ii7:2", in: c).beats == 2)
        #expect(try MusicChord.parse("V", in: c).closeVoicing(from: 55) == [55, 59, 62])
        #expect(try MusicChord.parse("V6", in: c).closeVoicing(from: 55) == [59, 62, 67])
        // Errors are readable.
        #expect(throws: MusicTheoryError.self) { try MusicChord.parse("X", in: c) }
        #expect(throws: MusicTheoryError.self) { try MusicChord.parse("Vi", in: c) }
        #expect(throws: MusicTheoryError.self) { try MusicChord.parse("V7zz", in: c) }
        #expect(MusicChord.tokens(of: "| I % | IV:2 V:2 |") == ["I", "I", "IV:2", "V:2"])
        let parsed = MusicChord.progression("I nope V", in: c)
        #expect(parsed.chords.count == 2 && parsed.problems.count == 1)
    }

    @Test func voiceLeadingMovesLittle() throws {
        let c = MusicKey(root: 0, scale: .major)
        var previous: [Int]?
        for symbol in ["I", "vi", "IV", "V", "I"] {
            let voicing = try MusicChord.parse(symbol, in: c).voiceLed(from: previous, around: 57)
            if let previous { #expect(abs(voicing.reduce(0, +) / voicing.count - previous.reduce(0, +) / previous.count) <= 4, "\(symbol)") }
            #expect(voicing.allSatisfy { (50...80).contains($0) })
            previous = voicing
        }
    }

    // MARK: Patterns and melodies

    private func song(bars: Int = 4, progression: String = "I vi IV V", tracks: [MusicTrack]) -> MusicBuild {
        MusicBuild(key: "C", scale: .major, tempo: 120, sections: [MusicSection(name: "verse", bars: bars, progression: progression)],
                   tracks: tracks)
    }

    @Test func patternsPlayTheChords() throws {
        let bass = MusicTrack(name: "MusicBuildTestsBass", instrument: "bass", pattern: MusicPattern(kind: "bass", style: "root"))
        let chords = MusicTrack(name: "MusicBuildTestsChords", instrument: "pad", pattern: MusicPattern(kind: "chords", style: "block"))
        let arp = MusicTrack(name: "MusicBuildTestsArp", instrument: "pluck", pattern: MusicPattern(kind: "arpeggio", style: "up", rate: 0.5))
        let build = song(tracks: [bass, chords, arp])
        let section = build.sections[0]
        let spans = build.chords(of: section)
        #expect(spans.map(\.start) == [0, 4, 8, 12])
        for track in build.tracks {
            let notes = build.notes(of: track, in: section)
            #expect(!notes.isEmpty, "\(track.name)")
            for note in notes {
                let chord = try #require(build.chord(of: section, at: note.start))
                #expect(chord.contains(note.midi), "\(track.name): \(MusicPitch.name(note.midi)) at \(note.start) isn't in \(chord.symbol)")
                // On the grid.
                #expect(abs(note.start * 4 - (note.start * 4).rounded()) < 0.001)
            }
        }
        // Root bass: one note per beat, the chord's root, low.
        let bassNotes = build.notes(of: bass, in: section)
        #expect(bassNotes.count == 16)
        #expect(bassNotes.allSatisfy { (28...55).contains($0.midi) })
        #expect(bassNotes[4].midi % 12 == 9)  // vi: A
        // Arpeggio at eighths: 8 per bar.
        #expect(build.notes(of: arp, in: section).count == 32)
    }

    @Test func melodyFitsTheKeyAndChords() throws {
        for seed in 1...12 {
            for (key, scale, progression) in [("C", MusicScale.major, "I vi IV V"), ("A", .naturalMinor, "i VI III VII"),
                                              ("D", .dorian, "i IV i IV"), ("E", .harmonicMinor, "i iv V i")] {
                let build = MusicBuild(key: key, scale: scale, tempo: 120,
                                       sections: [MusicSection(name: "chorus", bars: 8, progression: progression)], tracks: [])
                let section = build.sections[0]
                let melody = MusicMelody.generate(build: build, section: section, octave: 5, density: 0.6, seed: seed)
                #expect(melody.count >= 8, "seed \(seed): \(melody.count) notes")
                let musicKey = build.musicKey
                var previous: MusicMelodyNote?
                for note in melody {
                    #expect(musicKey.contains(note.midi), "\(key) \(scale) seed \(seed): \(MusicPitch.name(note.midi)) is outside the scale")
                    if MusicMelody.isStrong(note.start, bpb: 4) {
                        let chord = try #require(build.chord(of: section, at: note.start))
                        #expect(chord.contains(note.midi), "seed \(seed): \(MusicPitch.name(note.midi)) on a strong beat isn't in \(chord.symbol)")
                    }
                    #expect(note.start >= 0 && note.start + note.length <= 32.001)
                    #expect(abs(note.start * 4 - (note.start * 4).rounded()) < 0.001, "on the 16th grid")
                    if let previous { #expect(note.start >= previous.start + previous.length - 0.001, "no overlaps") }
                    previous = note
                }
                // Mostly stepwise: most intervals are small.
                let leaps = zip(melody, melody.dropFirst()).filter { abs($0.midi - $1.midi) > 7 }.count
                #expect(leaps * 4 <= melody.count, "seed \(seed): \(leaps) big leaps in \(melody.count) notes")
                // Ends on a long note.
                #expect((melody.last?.length ?? 0) >= 1)
                #expect(melody == MusicMelody.generate(build: build, section: section, octave: 5, density: 0.6, seed: seed))
            }
        }
    }

    @Test func drumGroovesAndFills() {
        let drums = MusicTrack(name: "MusicBuildTestsDrums", instrument: "drums", pattern: MusicPattern(kind: "drums", style: "rock"))
        let build = song(bars: 4, tracks: [drums])
        let section = build.sections[0]
        let notes = build.notes(of: drums, in: section, occurrence: 0, first: false, last: false)
        #expect(notes.allSatisfy { $0.drum != nil })
        #expect(notes.contains { $0.drum == .kick && $0.start == 0 })
        #expect(notes.contains { $0.drum == .snare && $0.start == 1 })
        #expect(notes.contains { $0.drum == .crash && $0.start == 0 })  // not the first section
        #expect(notes.contains { [.highTom, .midTom, .lowTom].contains($0.drum) && $0.start >= 15 })  // fill
        let first = build.notes(of: drums, in: section, first: true, last: true)
        #expect(!first.contains { $0.drum == .crash || $0.drum == .lowTom })
        for groove in MusicDrumGroove.allCases {
            for beats in [3, 4, 6] {
                let bar = groove.bar(beats: beats, variation: 1)
                #expect(!bar.hits.isEmpty)
                #expect(bar.hits.allSatisfy { $0.1 >= 0 && $0.1 < bar.steps }, "\(groove) \(beats)")
            }
        }
    }

    @Test func explicitNotesResolveAndSnap() {
        var lead = MusicTrack(name: "MusicBuildTestsLead", instrument: "lead", pattern: MusicPattern(kind: "none"), octave: 5)
        var build = song(tracks: [lead])
        build.sections[0].tracks = [lead.name: MusicSectionTrack(notes: [
            MusicNote(pitch: "E5", start: 0, length: 2), MusicNote(degree: 5, start: 2), MusicNote(pitch: "C#5", start: 3),
        ])]
        var notes = build.notes(of: lead, in: build.sections[0])
        #expect(notes.map(\.midi) == [76, 79, 73])
        #expect(notes.map(\.explicitIndex) == [0, 1, 2])
        lead.snapToScale = true
        build.tracks = [lead]
        notes = build.notes(of: lead, in: build.sections[0])
        #expect(notes.map(\.midi) == [76, 79, 72])
        // Drum notes by name.
        let drums = MusicTrack(name: "MusicBuildTestsKit", instrument: "drums", pattern: MusicPattern(kind: "none"))
        build.tracks = [drums]
        build.sections[0].tracks = [drums.name: MusicSectionTrack(notes: [MusicNote(pitch: "kick", start: 0), MusicNote(pitch: "hat", start: 0.5)])]
        #expect(build.notes(of: drums, in: build.sections[0]).map(\.drum) == [.kick, .closedHat])
    }

    @Test func problemsAreWarnings() throws {
        let json = """
            {"key": "Q", "tempo": 500, "sections": [{"name": "verse", "progression": "I Xyz V"}],
             "arrangement": ["verse", "chorus"],
             "tracks": [{"name": "A", "instrument": "kazoo", "pattern": {"kind": "bass", "style": "funky"}},
                        {"name": "B", "instrument": "lead", "pattern": {"kind": "none"}}]}
            """
        var build = try MusicBuild.decode(Data(json.utf8))
        build.sections[0].tracks = ["B": MusicSectionTrack(notes: [MusicNote(pitch: "C9", start: 0), MusicNote(pitch: "Q4", start: 1),
                                                                  MusicNote(pitch: "C4", start: 99)])]
        let problems = build.problems().joined(separator: "\n")
        for fragment in ["key \"Q\"", "tempo 500", "Xyz", "no section named \"chorus\"", "unknown instrument \"kazoo\"", "style \"funky\"",
                         "outside the playable range", "\"Q4\"", "outside the section"] {
            #expect(problems.contains(fragment), "\(fragment)")
        }
        // It still renders (with the bad parts skipped).
        build.sections[0].bars = 1
        build.tempo = 240
        build.sampleRate = 8000
        #expect(!build.render().isEmpty)
    }

    // MARK: Generator and rendering

    @Test func generatorIsDeterministicAndMusical() throws {
        for (mood, genre) in [(MusicMood.happy, MusicGenre.chiptune), (.calm, .ambient), (.epic, .orchestral), (.tense, .battle),
                              (.sad, .lofi), (.mysterious, .dungeon)] {
            let a = MusicGenerator.song(MusicGenerateOptions(mood: mood, genre: genre, seed: 7))
            #expect(a == MusicGenerator.song(MusicGenerateOptions(mood: mood, genre: genre, seed: 7)))
            #expect(a != MusicGenerator.song(MusicGenerateOptions(mood: mood, genre: genre, seed: 8)))
            #expect(a.problems().isEmpty, "\(mood) \(genre): \(a.problems())")
            #expect(a.duration > 40 && a.duration < 300, "\(mood) \(genre): \(a.duration) s")
            #expect(Set(a.playOrder.map(\.name)).count >= 3)
            // Melodies stay in the key (or in a borrowed chord's notes); strong beats are chord tones.
            let lead = try #require(a.track(named: "Lead"))
            for section in a.sections {
                for note in a.explicitNotes(of: lead, in: section) {
                    let chord = try #require(a.chord(of: section, at: note.start))
                    #expect(a.key(of: section).contains(note.midi) || chord.contains(note.midi),
                            "\(genre) \(section.name): \(MusicPitch.name(note.midi)) over \(chord.symbol)")
                    if MusicMelody.isStrong(note.start, bpb: a.beatsPerBar), let chord = a.chord(of: section, at: note.start) {
                        #expect(chord.contains(note.midi))
                    }
                }
            }
            // The JSON round-trips.
            #expect(try MusicBuild.decode(a.fileData()) == a)
        }
        let overridden = MusicGenerator.song(MusicGenerateOptions(mood: .sad, genre: .pop, seed: 3, key: "F#", scale: .dorian, tempo: 97))
        #expect(overridden.key == "F#" && overridden.scale == .dorian && overridden.tempo == 97)
    }

    @Test func helpers() throws {
        let key = MusicKey(root: 0, scale: .major)
        let afterV = MusicGenerator.suggestChords(after: "I IV V", in: key)
        #expect(afterV.first?.chord == "I")
        #expect(afterV.contains { $0.chord == "vi" })
        #expect(afterV.allSatisfy { !$0.notes.isEmpty && !$0.reason.isEmpty })
        #expect(MusicGenerator.suggestChords(after: "i", in: MusicKey(root: 9, scale: .naturalMinor)).first?.chord == "VI")
        var build = MusicGenerator.song(MusicGenerateOptions(mood: .happy, genre: .pop, seed: 2))
        let filled = MusicGenerator.fillMelody(build, section: "verse", track: "Lead", seed: 99)
        #expect(filled.section(named: "verse")?.tracks?["Lead"]?.notes != build.section(named: "verse")?.tracks?["Lead"]?.notes)
        let track = try #require(build.track(named: "Chords"))
        #expect(MusicGenerator.randomized(track, seed: 5) == MusicGenerator.randomized(track, seed: 5))
        let mutated = MusicGenerator.mutated(track, amount: 0.3, seed: 5)
        #expect(mutated.synth != nil && mutated.name == track.name)
        build = MusicGenerator.mutatedNotes(build, track: "Lead", amount: 0.5, seed: 4)
        #expect(build.problems().isEmpty)
    }

    @Test func rendersDeterministicallyWithoutClipping() throws {
        var build = MusicGenerator.song(MusicGenerateOptions(mood: .happy, genre: .chiptune, seed: 11))
        // Two short sections keep the debug-build test quick.
        build.arrangement = ["verse", "chorus"]
        for i in build.sections.indices { build.sections[i].bars = 2 }
        build.sampleRate = 22050
        let samples = build.render()
        #expect(samples.count == Int(build.duration * 22050) * 2)
        #expect(samples == build.render())
        let peak = samples.map { abs($0) }.max() ?? 0
        #expect(peak <= 0.9, "the limiter keeps peaks under -1 dBFS (\(peak))")
        #expect(peak > 0.2, "it's audible (\(peak))")
        let rms = (samples.reduce(Float(0)) { $0 + $1 * $1 } / Float(samples.count)).squareRoot()
        #expect(rms > 0.03 && rms < 0.5, "rms \(rms)")
        #expect(samples.allSatisfy { $0.isFinite })
        // The decoder renders the same samples in small reads, and loops.
        let decoder = MusicDecoder(build: build)
        var streamed: [Float] = []
        var chunk = [Float](repeating: 0, count: 1000 * 2)
        while true {
            let n = try chunk.withUnsafeMutableBufferPointer { try decoder.read(into: $0.baseAddress!, frames: 1000) }
            if n == 0 { break }
            streamed += chunk[0..<(n * 2)]
        }
        #expect(streamed == samples)
        try decoder.rewind()
        let again = try chunk.withUnsafeMutableBufferPointer { try decoder.read(into: $0.baseAddress!, frames: 1000) }
        #expect(again == 1000)
    }

    @Test func audioFileLoadsMusicLikeAnyAudio() throws {
        var build = MusicBuild(tempo: 240, sections: [MusicSection(name: "a", bars: 1, progression: "I")], sampleRate: 8000)
        build.tracks = [MusicTrack(name: "MusicBuildTestsPad", instrument: "pad", pattern: MusicPattern(kind: "chords"))]
        let data = try build.fileData()
        let decoder = try AudioFile.decoder(data: data)
        #expect(decoder is MusicDecoder)
        #expect(decoder.channelCount == 2 && decoder.frameCount == 8000)
        // A .sfx is still a sound effect.
        #expect(try AudioFile.decoder(data: SoundBuild().fileData()) is SFXDecoder)
        let buffer = try SoundBuffer(data: data)
        #expect(buffer.channelCount == 2 && abs(buffer.duration - 1) < 0.01)
        let wav = build.wavData()
        #expect(try AudioFile.decoder(data: wav).frameCount == 8000)
    }

    @Test func exampleSongsReadWithoutWarnings() throws {
        let folder = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("docs/examples/music")
        for name in ["Chiptune Loop", "Calm Ambient"] {
            let build = try MusicBuild.decode(Data(contentsOf: folder.appendingPathComponent(name + ".music")))
            #expect(build.problems().isEmpty, "\(name): \(build.problems())")
            #expect(build.duration > 60)
        }
    }

    @MainActor @Test func importerRegistersMusicFiles() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MusicBuildTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Music")
        defer { try? FileManager.default.removeItem(at: url) }
        let db = AssetDatabase(project: project)
        db.refresh()
        var build = MusicBuild(tempo: 200, sections: [MusicSection(name: "a", bars: 1, progression: "I Q")], sampleRate: 8000)
        build.tracks = [MusicTrack(name: "MusicBuildTestsBass", instrument: "bass", pattern: MusicPattern(kind: "bass"))]
        let id = try db.createMusicBuild(build, at: "Music/Song.music")
        #expect(db.record(id)?.importer == MusicBuildImporter().name)
        #expect(db.musicBuild(of: id) == build)
        build.tempo = 220
        let warnings = try db.writeMusicBuild(build, to: id)
        #expect(warnings.contains { $0.contains("\"Q\"") })
        let sound = try db.loadSound(id)
        #expect(sound.channelCount == 2 && sound.frameCount > 0)
    }
}
