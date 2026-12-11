import Foundation
import Testing
@testable import EngineAudio

// MIDI files for music builds: the SMF reader and writer (running status, sysex, meta, note-on
// velocity 0), songs written as MIDI (checked with an independent parser below), MIDI read into
// songs (channels, drums, sustain, overlaps, markers, merged repeats, key, chords, swing), and
// a full round trip of a generated song.

/// A tiny SMF reader written separately from `MIDIFile.parse`, to check what the writer produces.
private struct MusicMIDITestsParser {
    struct Note { var track: Int; var channel: Int; var note: Int; var velocity: Int; var on: Int; var off: Int }
    var format = 0, division = 0, trackCount = 0
    var notes: [Note] = []
    var tempos: [Int] = []
    var timeSignatures: [[UInt8]] = []
    var keySignatures: [[UInt8]] = []
    var markers: [String] = []
    var names: [String] = []
    var programs: [Int: [Int]] = [:]  // track -> programs
    var controllers: [Int: [Int: Int]] = [:]  // track -> cc -> value
    var endOfTracks = 0

    init(_ data: Data) throws {
        let b = [UInt8](data)
        func u32(_ i: Int) -> Int { Int(b[i]) << 24 | Int(b[i + 1]) << 16 | Int(b[i + 2]) << 8 | Int(b[i + 3]) }
        func u16(_ i: Int) -> Int { Int(b[i]) << 8 | Int(b[i + 1]) }
        guard String(decoding: b[0..<4], as: UTF8.self) == "MThd", u32(4) == 6 else { throw MIDIError("header") }
        format = u16(8)
        trackCount = u16(10)
        division = u16(12)
        var p = 14
        var t = 0
        while p < b.count {
            guard String(decoding: b[p..<p + 4], as: UTF8.self) == "MTrk" else { throw MIDIError("chunk at \(p)") }
            let end = p + 8 + u32(p + 4)
            var i = p + 8
            var tick = 0, status = 0
            var open: [Int: (Int, Int)] = [:]
            func vlq() -> Int {
                var v = 0
                while true {
                    let x = Int(b[i]); i += 1
                    v = v << 7 | (x & 0x7F)
                    if x & 0x80 == 0 { return v }
                }
            }
            while i < end {
                tick += vlq()
                if b[i] & 0x80 != 0 { status = Int(b[i]); i += 1 }
                if status == 0xFF {
                    let type = Int(b[i]); i += 1
                    let n = vlq()
                    let d = Array(b[i..<i + n]); i += n
                    switch type {
                    case 0x2F: endOfTracks += 1
                    case 0x51: tempos.append(Int(d[0]) << 16 | Int(d[1]) << 8 | Int(d[2]))
                    case 0x58: timeSignatures.append(d)
                    case 0x59: keySignatures.append(d)
                    case 0x06: markers.append(String(decoding: d, as: UTF8.self))
                    case 0x03: names.append(String(decoding: d, as: UTF8.self))
                    default: break
                    }
                    status = 0
                    continue
                }
                let kind = status & 0xF0, channel = status & 0x0F
                let a = Int(b[i]); i += 1
                let v = kind == 0xC0 || kind == 0xD0 ? 0 : Int(b[i])
                if kind != 0xC0 && kind != 0xD0 { i += 1 }
                switch kind {
                case 0x90 where v > 0: open[channel << 8 | a] = (tick, v)
                case 0x80, 0x90:
                    if let (on, vel) = open.removeValue(forKey: channel << 8 | a) {
                        notes.append(Note(track: t, channel: channel, note: a, velocity: vel, on: on, off: tick))
                    }
                case 0xC0: programs[t, default: []].append(a)
                case 0xB0: controllers[t, default: [:]][a] = v
                default: break
                }
            }
            p = end
            t += 1
        }
    }
}

private func vlq(_ v: Int) -> [UInt8] {
    var v = v
    var out = [UInt8(v & 0x7F)]
    v >>= 7
    while v > 0 { out.insert(UInt8(v & 0x7F | 0x80), at: 0); v >>= 7 }
    return out
}

/// An SMF from raw track bodies (each must end with its own end-of-track).
private func smf(format: Int, division: Int, _ tracks: [[UInt8]]) -> Data {
    var out = Array("MThd".utf8) + [0, 0, 0, 6, 0, UInt8(format), 0, UInt8(tracks.count), UInt8(division >> 8), UInt8(division & 0xFF)]
    for t in tracks {
        out += Array("MTrk".utf8) + [UInt8(t.count >> 24 & 0xFF), UInt8(t.count >> 16 & 0xFF), UInt8(t.count >> 8 & 0xFF), UInt8(t.count & 0xFF)] + t
    }
    return Data(out)
}

@Suite struct MusicMIDITests {
    // MARK: File format

    @Test func readsRunningStatusSysexMetaAndVelocityZero() throws {
        // Type 0, 96 ticks per quarter: a tempo, a sysex, an unknown meta, notes with running
        // status where velocity 0 ends a note, a program change and a pitch bend.
        var t: [UInt8] = []
        t += [0x00, 0xFF, 0x51, 0x03, 0x07, 0xA1, 0x20]  // 500000 us = 120 BPM
        t += [0x00, 0xF0, 0x05, 0x7E, 0x7F, 0x09, 0x01, 0xF7]  // GM on
        t += [0x00, 0xFF, 0x7F, 0x02, 0x00, 0x41]  // sequencer specific
        t += [0x00, 0xC0, 0x05]
        t += [0x00, 0x90, 60, 100]
        t += [0x00, 64, 90]  // running status
        t += vlq(96) + [60, 0]  // note-on velocity 0 = off
        t += [0x00, 64, 0]
        t += [0x00, 0xE0, 0x00, 0x50]
        t += [0x00, 0xFF, 0x2F, 0x00]
        let file = try MIDIFile.parse(smf(format: 0, division: 96, [t]))
        #expect(file.format == 0 && file.ticksPerQuarter == 96 && file.tracks.count == 1)
        #expect(file.warnings.isEmpty)
        let events = file.tracks[0]
        #expect(events.first?.tempoMicroseconds == 500_000)
        #expect(events.contains { if case .sysex(0xF0, let d) = $0.kind { return d.count == 5 } else { return false } })
        #expect(events.contains { if case .noteOn(0, 64, 90) = $0.kind { return true } else { return false } })
        let offs = events.filter { if case .noteOff = $0.kind { return true } else { return false } }
        #expect(offs.count == 2 && offs.allSatisfy { $0.tick == 96 })
        #expect(events.contains { if case .pitchBend(0, let v) = $0.kind { return v == (0x50 << 7) - 8192 } else { return false } })

        // Written back and read again: the same events.
        let again = try MIDIFile.parse(file.data())
        #expect(again.tracks == file.tracks)
    }

    @Test func truncatedAndForeignInput() throws {
        #expect(throws: MIDIError.self) { try MIDIFile.parse(Data("RIFF....WAVE".utf8)) }
        // An unknown chunk is skipped; a missing end-of-track and a cut-off message are warnings.
        var bytes = [UInt8](smf(format: 1, division: 480, [[0x00, 0x90, 60, 100, 0x10, 0x80, 60]]))
        bytes.insert(contentsOf: Array("XFIH".utf8) + [0, 0, 0, 2, 1, 2], at: 14)
        let file = try MIDIFile.parse(Data(bytes))
        #expect(file.tracks.count == 1)
        #expect(file.tracks[0].count == 1)
        #expect(!file.warnings.isEmpty)
    }

    // MARK: Export

    /// A short song with every kind of track: pattern bass and chords, explicit lead notes, drums with a fill.
    static func song() -> MusicBuild {
        MusicBuild(key: "D", scale: .dorian, tempo: 132, timeSignature: [4, 4], swing: nil,
                   sections: [MusicSection(name: "verse", bars: 2, progression: "i IV"),
                              MusicSection(name: "chorus", bars: 2, progression: "VII i", tracks: [
                                  "MusicMIDITestsLead": MusicSectionTrack(notes: [MusicNote(pitch: "A4", start: 0, length: 2, velocity: 0.9),
                                                                                  MusicNote(pitch: "C5", start: 2, length: 1),
                                                                                  MusicNote(degree: 5, start: 4, length: 4, velocity: 0.5)]),
                              ])],
                   arrangement: ["verse", "chorus", "verse"],
                   tracks: [MusicTrack(name: "Bass", instrument: "bass", pattern: MusicPattern(kind: "bass", style: "rootFifth"), pan: -0.5),
                            MusicTrack(name: "Pad", instrument: "pad", pattern: MusicPattern(kind: "chords", style: "block", rate: 4), volume: 0.6, reverb: 0.7),
                            MusicTrack(name: "MusicMIDITestsLead", instrument: "chipPulse"),
                            MusicTrack(name: "Drums", instrument: "drums808", pattern: MusicPattern(kind: "drums", style: "rock"))])
    }

    @Test func exportWritesEveryNoteWithTempoKeyMarkersAndPrograms() throws {
        let build = Self.song()
        let (file, warnings) = build.midiFile()
        #expect(warnings.isEmpty)
        let parsed = try MusicMIDITestsParser(file.data())
        #expect(parsed.format == 1 && parsed.division == 480)
        #expect(parsed.trackCount == 5 && parsed.endOfTracks == 5)
        #expect(parsed.tempos == [Int((60.0 / 132 * 1_000_000).rounded())])
        #expect(parsed.timeSignatures.first.map { Array($0.prefix(2)) } == [4, 2])
        // D dorian is written as its parent C major (no sharps or flats).
        #expect(parsed.keySignatures.first == [0, 0])
        #expect(parsed.markers == ["verse", "chorus", "verse"])
        #expect(parsed.names == ["Song", "Bass", "Pad", "MusicMIDITestsLead", "Drums"])
        #expect(parsed.programs[1] == [38] && parsed.programs[2] == [88] && parsed.programs[3] == [80] && parsed.programs[4] == [25])
        #expect(parsed.controllers[1]?[10] == 32 && parsed.controllers[2]?[7] == 76 && parsed.controllers[2]?[91] == 89)

        // Every note the song plays, at the right ticks; drums on channel 10 with GM numbers.
        let expected = build.songNotes()
        #expect(parsed.notes.count == expected.count)
        #expect(expected.contains { $0.track == 2 && $0.midi == 69 && abs($0.start - 8) < 1e-6 })  // A4 at the chorus start (beat 8)
        let lead = parsed.notes.filter { $0.track == 3 }.sorted { $0.on < $1.on }
        #expect(lead.map(\.note) == [69, 72, 81])  // A4, C5, then degree 5 of D dorian in the track's octave 5 (A5)
        #expect(lead.first?.on == 8 * 480 && lead.first?.off == 10 * 480 && lead.first?.velocity == 114)
        let drums = parsed.notes.filter { $0.track == 4 }
        #expect(!drums.isEmpty && drums.allSatisfy { $0.channel == 9 })
        #expect(Set(drums.map(\.note)).isSubset(of: Set(MusicDrum.allCases.map(\.midi))))
        #expect(parsed.notes.filter { $0.track != 4 }.allSatisfy { $0.channel != 9 })
        // The bass plays across all six bars.
        let bass = parsed.notes.filter { $0.track == 1 }
        #expect((bass.map(\.on).max() ?? 0) >= 20 * 480)

        // One section once.
        let chorus = try MusicMIDITestsParser(build.midiData(MusicMIDIExportOptions(section: "chorus")))
        #expect(chorus.markers == ["chorus"])
        #expect(chorus.notes.count < parsed.notes.count)
    }

    @Test func sampledTrackExportsItsSoundFontProgram() throws {
        var build = Self.song()
        build.tracks[1].samples = MusicSampler(zones: ["Samples/strings.wav"], program: 48)
        let parsed = try MusicMIDITestsParser(build.midiData())
        #expect(parsed.programs[2] == [48])
        build.tracks[1].samples?.program = nil
        #expect(try MusicMIDITestsParser(build.midiData()).programs[2] == [88])
    }

    @Test func exportSwingAndSixEight() throws {
        var build = MusicBuild(tempo: 90, timeSignature: [6, 8], swing: 0.6,
                               sections: [MusicSection(name: "a", bars: 1, progression: "I", tracks: [
                                   "Keys": MusicSectionTrack(notes: [MusicNote(pitch: "C4", start: 0.5, length: 0.5), MusicNote(pitch: "E4", start: 1)]),
                               ])],
                               tracks: [MusicTrack(name: "Keys", instrument: "keys")])
        var parsed = try MusicMIDITestsParser(build.midiData())
        // 6/8: a beat is an eighth (240 ticks), the tempo counts eighths.
        #expect(parsed.timeSignatures.first.map { Array($0.prefix(2)) } == [6, 3])
        #expect(parsed.tempos == [Int((60.0 / 90 * 1_000_000 * 2).rounded())])
        #expect(parsed.notes.map(\.on).sorted() == [Int((0.5 + 0.1) * 240), 240])
        parsed = try MusicMIDITestsParser(build.midiData(MusicMIDIExportOptions(swing: false)))
        #expect(parsed.notes.map(\.on).sorted() == [120, 240])
        // Notes of the same pitch that overlap: the first ends where the second starts.
        build.sections[0].tracks?["Keys"]?.notes = [MusicNote(pitch: "C4", start: 0, length: 3), MusicNote(pitch: "C4", start: 1, length: 1)]
        build.swing = nil
        parsed = try MusicMIDITestsParser(build.midiData())
        #expect(parsed.notes.map { [$0.on, $0.off] }.sorted { $0[0] < $1[0] } == [[0, 240], [240, 480]])
    }

    // MARK: Import

    @Test func importsChannelsDrumsSustainOverlapsAndMarkers() throws {
        // Type 0 at 120 ticks per quarter, 100 BPM, 3/4, E minor; a marker every two bars.
        var t: [UInt8] = []
        t += [0x00, 0xFF, 0x51, 0x03, 0x09, 0x27, 0xC0]  // 600000 us = 100 BPM
        t += [0x00, 0xFF, 0x58, 0x04, 3, 2, 24, 8]
        t += [0x00, 0xFF, 0x59, 0x02, 0x01, 0x01]  // 1 sharp, minor
        t += [0x00, 0xFF, 0x06, 0x05] + Array("Intro".utf8)
        t += [0x00, 0xC0, 0x00]  // piano on channel 1
        t += [0x00, 0xC1, 33]  // fingered bass on channel 2
        t += [0x00, 0xB1, 10, 0]  // bass hard left
        // Bar 1: E4 held with the sustain pedal (released at beat 3), E2 bass, kick + hat on channel 10.
        t += [0x00, 0xB0, 64, 127]
        t += [0x00, 0x90, 64, 100]
        t += [0x00, 0x91, 40, 80]
        t += [0x00, 0x99, 36, 110]
        t += [0x00, 42, 70]  // running status: hat
        t += [0x3C, 0x99, 36, 0]  // half a beat later: kick off (velocity 0)
        t += [0x00, 42, 0]
        t += [0x3C, 0x80, 64, 0]  // E4 released at beat 1, but the pedal holds it
        t += vlq(240) + [0xB0, 64, 0]  // pedal up at beat 3
        t += [0x00, 0x81, 40, 0]
        // Overlapping G4s on channel 1 at bar 2: on, on again, off, off.
        t += [0x00, 0x90, 67, 90]
        t += [0x3C, 0x90, 67, 91]
        t += [0x3C, 0x80, 67, 0]
        t += [0x3C, 0x80, 67, 0]
        t += [0x00, 0xE0, 0, 0x40]  // a pitch bend
        // Bar 3: a marker and one note.
        t += vlq(180) + [0xFF, 0x06, 0x05] + Array("Verse".utf8)  // tick 720
        t += [0x00, 0x90, 71, 64]
        t += vlq(120) + [0x80, 71, 0]
        t += [0x00, 0xFF, 0x51, 0x03, 0x07, 0xA1, 0x20]  // a tempo change: warned
        t += [0x00, 0xFF, 0x2F, 0x00]
        let data = smf(format: 0, division: 120, [t])
        let (build, warnings) = try MusicBuild.fromMIDI(data)
        #expect(build.tempo == 100)
        #expect(build.timeSignature == [3, 4])
        #expect(build.key == "E" && build.scale == .naturalMinor)
        #expect(warnings.contains { $0.contains("tempo change") })
        #expect(warnings.contains { $0.contains("pitch bend") })
        #expect(build.tracks.map(\.instrument) == ["keys", "bass", "drums"])
        #expect(build.tracks[1].pan == -1)
        #expect(build.tracks.allSatisfy { $0.pattern.kind == "none" })
        #expect(build.sections.map(\.name) == ["Intro", "Verse"])
        #expect(build.sections.map(\.bars) == [2, 1])
        let intro = try #require(build.sections.first?.tracks)
        let piano = try #require(intro[build.tracks[0].name]?.notes)
        // The pedal held E4 to beat 3; the G4s don't overlap.
        let e4 = try #require(piano.first { $0.pitch == "E4" })
        #expect(e4.start == 0 && e4.length == 3)
        let g4s = piano.filter { $0.pitch == "G4" }
        #expect(g4s.count == 2 && g4s[0].start == 3 && g4s[0].length == 0.5 && g4s[1].start == 3.5)
        let drums = try #require(intro[build.tracks[2].name]?.notes)
        #expect(Set(drums.compactMap(\.pitch)) == ["kick", "closedHat"])
        #expect(build.problems().isEmpty, "\(build.problems())")
    }

    @Test func importSplitsLongSongsAndMergesRepeats() throws {
        // 16 bars of a one-bar C major arpeggio, then 4 different bars: three sections of 8 bars at most.
        var events: [MIDIEvent] = [.tempo(microsecondsPerQuarter: 500_000, at: 0)]
        for bar in 0..<20 {
            let notes = bar < 16 ? [60, 64, 67, 72] : [62, 65, 69, 74]
            for (i, n) in notes.enumerated() {
                let tick = bar * 4 * 96 + i * 96
                events.append(MIDIEvent(tick: tick, .noteOn(channel: 0, note: n, velocity: 80)))
                events.append(MIDIEvent(tick: tick + 90, .noteOff(channel: 0, note: n, velocity: 0)))
            }
        }
        let file = MIDIFile(format: 0, ticksPerQuarter: 96, tracks: [events])
        let (build, warnings) = MusicMIDIImport.song(from: file)
        #expect(warnings.contains { $0.contains("found from the notes") })
        #expect(build.key == "C" && build.scale == .major)
        #expect(build.sections.map(\.bars) == [8, 4])
        #expect(build.playOrder.map(\.name) == ["part1", "part1", "part2"])
        // Notes snapped to sixteenths: 90 ticks of 96 become a full beat.
        #expect(build.sections[0].tracks?.values.first?.notes?.first?.length == 1)
        #expect(build.sections[0].progression == "I")
        #expect(build.sections[1].progression == "ii")
        // Without merging, three sections; without quantizing, the played lengths.
        let (plain, _) = MusicMIDIImport.song(from: file, options: MusicMIDIImportOptions(quantize: 0, barsPerSection: 4, mergeRepeats: false))
        #expect(plain.sections.count == 5)
        #expect(abs((plain.sections[0].tracks?.values.first?.notes?.first?.length ?? 0) - 0.9375) < 1e-4)
    }

    @Test func detectsChordsKeyAndSwing() {
        let key = MusicKey(root: 0, scale: .major)
        func bar(_ pitches: [Int], _ bar: Int) -> [MusicMIDIImport.BeatNote] {
            pitches.map { MusicMIDIImport.BeatNote(start: Double(bar * 4), length: 4, midi: $0, velocity: 90) }
        }
        let notes = bar([48, 64, 67], 0) + bar([53, 69, 72], 1) + bar([43, 62, 71, 65], 2) + bar([45, 60, 64], 3)
        #expect(MusicMIDIImport.detectProgression(notes, bars: 4, beatsPerBar: 4, key: key).progression == "I IV V vi")
        #expect(MusicMIDIImport.detectProgression(notes + notes.map { var n = $0; n.start += 16; return n }, bars: 8, beatsPerBar: 4, key: key).progression
                == "I IV V vi")
        // Chords two bars long: one chord per two bars.
        let slow = notes.map { var n = $0; n.start *= 2; n.length *= 2; return n }
        let detected = MusicMIDIImport.detectProgression(slow, bars: 8, beatsPerBar: 4, key: key)
        #expect(detected.progression == "I IV V vi" && detected.chordBeats == 8)
        // A minor scale weighted toward A, C and E.
        let minor = [57, 60, 64, 57, 59, 62, 65, 67, 69, 72, 76, 57].enumerated().map {
            MusicMIDIImport.BeatNote(start: Double($0.offset), length: [57, 60, 64, 69, 72, 76].contains($0.element) ? 2 : 0.5, midi: $0.element, velocity: 80)
        }
        #expect(MusicMIDIImport.detectKey(minor) == MusicKey(root: 9, scale: .naturalMinor))
        // Off-beat eighths 0.1 beat late: swing 0.6.
        let swung = (0..<16).flatMap { [Double($0), Double($0) + 0.6] }
        #expect(MusicMIDIImport.detectSwing(swung) == 0.6)
        #expect(MusicMIDIImport.detectSwing((0..<16).flatMap { [Double($0), Double($0) + 0.5] }) == nil)
    }

    // MARK: Round trip

    @Test func generatedSongRoundTrips() throws {
        let song = MusicGenerator.song(MusicGenerateOptions(mood: .happy, genre: .pop, seed: 7))
        let data = song.midiData()
        let (back, warnings) = try MusicBuild.fromMIDI(data)
        #expect(!warnings.contains { $0.contains("tempo change") })
        #expect(back.tempo == song.tempo || abs(back.tempo - song.tempo) < 0.01)
        #expect(back.key == song.key && back.scale == song.scale)
        #expect(back.timeSignature == song.timeSignature)
        #expect(back.swing == song.swing)
        #expect(back.tracks.map(\.name) == song.tracks.map(\.name))
        #expect(back.tracks.map(\.instrument) == song.tracks.map(\.instrument))
        // Section names come from the markers; each arrangement entry is kept.
        #expect(back.playOrder.count == song.playOrder.count)
        #expect(zip(back.playOrder, song.playOrder).allSatisfy { $0.name.hasPrefix($1.name) && $0.bars == $1.bars })
        #expect(zip(back.playOrder, song.playOrder).allSatisfy { $0.progression == $1.progression })
        // Every note survives (the generator writes on a sixteenth grid).
        let before = song.songNotes(), after = back.songNotes()
        #expect(after.count == before.count, "\(after.count) vs \(before.count)")
        for t in song.tracks.indices {
            let a = before.filter { $0.track == t }.map { "\($0.midi)@\(($0.start * 4).rounded())" }.sorted()
            let b = after.filter { $0.track == t }.map { "\($0.midi)@\(($0.start * 4).rounded())" }.sorted()
            #expect(a == b, "track \(song.tracks[t].name)")
        }
        #expect(back.duration == song.duration)
        #expect(back.problems().isEmpty, "\(back.problems())")

        // Without the round-trip text: the key signature (major or minor) and guessed chords.
        let (plain, _) = try MusicBuild.fromMIDI(song.midiData(MusicMIDIExportOptions(roundTripText: false)))
        #expect(MusicPitch.pitchClass(plain.key) == song.musicKey.root || plain.scale != song.scale)
        #expect(plain.sections.allSatisfy { !MusicChord.progression($0.progression, in: plain.key(of: $0)).chords.isEmpty })
        #expect(plain.songNotes().count == before.count)
    }
}
