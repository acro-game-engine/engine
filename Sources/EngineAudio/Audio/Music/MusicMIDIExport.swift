#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Songs as Standard MIDI Files (type 1): a conductor track (tempo, time signature, key
// signature, a marker at the start of every arrangement entry) and one MIDI track per music
// track with every note the song plays, pattern notes and explicit notes, across the whole
// arrangement (swing applied, the synth's octave shift included). Synth presets get a General
// MIDI program (MusicMIDIPrograms); drum kits play on channel 10 with General MIDI drum notes.
// Volume, pan and reverb send are written as controllers 7, 10 and 91. A few text events
// starting with "acro:" (the exact instrument, the key and mode, each section's progression)
// let `MusicMIDIImport` read the song back more faithfully; other programs ignore them.

/// How `MusicBuild.midiFile` writes the song.
public struct MusicMIDIExportOptions: Codable, Equatable, Sendable {
    /// Only this section (once) instead of the arrangement.
    public var section: String?
    /// Shift swung off-beat eighths as they play (default true). False writes them straight.
    public var swing: Bool?
    /// Write the "acro:" text events that help reading the file back into a `.music` (default true).
    public var roundTripText: Bool?
    /// Ticks per quarter note (default 480).
    public var ticksPerQuarter: Int?

    public init(section: String? = nil, swing: Bool? = nil, roundTripText: Bool? = nil, ticksPerQuarter: Int? = nil) {
        self.section = section
        self.swing = swing
        self.roundTripText = roundTripText
        self.ticksPerQuarter = ticksPerQuarter
    }
}

/// A note of the whole song, as it plays.
public struct MusicSongNote: Equatable, Sendable {
    /// Index into `MusicBuild.tracks`.
    public var track: Int
    /// The MIDI note that sounds (drums: the General MIDI drum note).
    public var midi: Int
    public var drum: MusicDrum?
    /// Beats from the start of the song (swing applied), and length in beats.
    public var start: Double
    public var length: Double
    public var velocity: Float
}

/// General MIDI programs (0-based, as written in files) for the synth presets, and back.
public enum MusicMIDIPrograms {
    /// The program a preset is written as. Unknown names (sampled instruments) use lead's.
    public static func program(for instrument: String) -> Int {
        switch MusicInstruments(rawValue: instrument) {
        case .lead: 81  // Lead 2 (sawtooth)
        case .softLead: 73  // Flute
        case .pad: 88  // Pad 1 (new age)
        case .bass: 38  // Synth Bass 1
        case .subBass: 39  // Synth Bass 2
        case .pluck: 24  // Nylon Guitar
        case .bell: 9  // Glockenspiel
        case .keys: 4  // Electric Piano 1
        case .strings: 48  // String Ensemble 1
        case .organ: 16  // Drawbar Organ
        case .chipSquare, .chipPulse: 80  // Lead 1 (square)
        case .chipTriangle: 79  // Ocarina
        case nil: 81
        }
    }

    /// The closest preset for a General MIDI program (0-based).
    public static func instrument(for program: Int) -> MusicInstruments {
        switch program {
        case 38: .bass
        case 39: .subBass
        case 79: .chipTriangle
        case 80: .chipSquare
        case 0...7: .keys  // pianos
        case 8...15: .bell  // chromatic percussion
        case 16...23: .organ
        case 24...31: .pluck  // guitars
        case 32...39: .bass
        case 45, 46: .pluck  // pizzicato, harp
        case 40...51: .strings  // strings, ensembles
        case 52...54: .pad  // choirs, orchestra hit
        case 55...63: .lead  // brass
        case 64...79: .softLead  // reeds, pipes
        case 80...87: .lead  // synth leads
        case 88...103: .pad  // synth pads and effects
        case 104...111: .pluck  // ethnic
        case 112...119: .bell  // percussive
        default: .lead
        }
    }

    /// The GM drum kit program for a kit (channel 10): standard, or the GS "TR-808" kit.
    public static func drumProgram(for kit: MusicDrumKit) -> Int { kit == .drums808 ? 25 : 0 }
}

extension MusicKey {
    /// The key signature a MIDI file gives this key: sharps (negative flats) and major / minor.
    /// Modes other than minor are written as their parent major scale's signature.
    public var midiKeySignature: (sharps: Int, minor: Bool) {
        let offset: Int
        var minor = false
        switch scale {
        case .major, .pentatonicMajor: offset = 0
        case .naturalMinor, .harmonicMinor, .melodicMinor, .pentatonicMinor, .blues: offset = 9; minor = true
        case .dorian: offset = 2
        case .phrygian: offset = 4
        case .lydian: offset = 5
        case .mixolydian: offset = 7
        case .locrian: offset = 11
        }
        let tonic = ((root - offset) % 12 + 12) % 12
        // Sharps for each major tonic pitch class (F#/Gb by spelling).
        var sharps = [0, -5, 2, -3, 4, -1, 6, 1, -4, 3, -2, 5][tonic]
        if sharps == 6 && prefersFlats { sharps = -6 }
        return (sharps, minor)
    }

    /// The key a MIDI key signature names (major or natural minor).
    public static func fromMIDI(sharps: Int, minor: Bool) -> MusicKey {
        let tonic = ((sharps * 7) % 12 + 12) % 12
        return minor ? MusicKey(root: (tonic + 9) % 12, scale: .naturalMinor) : MusicKey(root: tonic, scale: .major)
    }
}

extension MusicBuild {
    /// Every note the song plays, in the order of the arrangement: pattern notes and explicit
    /// notes, with swing (when `swing`) and each synth's octave shift applied, like the renderer.
    public func songNotes(swing applySwing: Bool = true) -> [MusicSongNote] {
        var out: [MusicSongNote] = []
        var occurrences: [String: Int] = [:]
        let timeline = self.timeline
        let swing = applySwing ? Double(min(max(self.swing ?? 0, 0), 1)) : 0
        let maxBeats = MusicBuild.maxDuration / secondsPerBeat
        let shifts = tracks.map { track -> Int in
            track.isDrums ? 0 : (track.synth ?? MusicSynthTweaks()).applied(to: MusicSynth.preset(named: track.instrument) ?? MusicInstruments.lead.synth).octave
        }
        for (index, entry) in timeline.enumerated() {
            let occurrence = occurrences[entry.section.name, default: 0]
            occurrences[entry.section.name] = occurrence + 1
            for (t, track) in tracks.enumerated() {
                for note in notes(of: track, in: entry.section, occurrence: occurrence, first: index == 0, last: index == timeline.count - 1) {
                    var beat = Double(entry.start + note.start)
                    if swing > 0 {
                        let frac = beat - beat.rounded(.down)
                        if abs(frac - 0.5) < 0.01 { beat += swing / 6 }
                    }
                    guard beat < maxBeats else { continue }
                    let midi = note.drum?.midi ?? (note.midi + 12 * shifts[t])
                    out.append(MusicSongNote(track: t, midi: min(max(midi, 0), 127), drum: note.drum, start: beat, length: Double(note.length),
                                             velocity: note.velocity))
                }
            }
        }
        return out
    }

    /// The song as a type 1 Standard MIDI File, and anything that couldn't be written exactly.
    public func midiFile(_ options: MusicMIDIExportOptions = MusicMIDIExportOptions()) -> (file: MIDIFile, warnings: [String]) {
        var warnings: [String] = []
        var song = self
        if let name = options.section {
            if let only = only(section: name) { song = only } else { warnings.append("no section named \"\(name)\"; writing the whole song") }
        }
        let tpq = min(max(options.ticksPerQuarter ?? 480, 24), 960)
        let ticksPerBeat = Double(tpq) * 4 / Double(song.beatUnit)
        func tick(_ beat: Double) -> Int { Int((beat * ticksPerBeat).rounded()) }
        let roundTrip = options.roundTripText ?? true

        // Conductor track.
        var conductor: [MIDIEvent] = []
        let microseconds = Int((song.secondsPerBeat * 1_000_000 * Double(song.beatUnit) / 4).rounded())
        conductor.append(.text(MIDIEvent.metaTrackName, "Song", at: 0))
        conductor.append(.tempo(microsecondsPerQuarter: microseconds, at: 0))
        conductor.append(.timeSignature(song.beatsPerBar, song.beatUnit, at: 0))
        let songKey = song.musicKey
        let signature = songKey.midiKeySignature
        conductor.append(.keySignature(sharps: signature.sharps, minor: signature.minor, at: 0))
        if roundTrip {
            conductor.append(.text(MIDIEvent.metaText, "acro:key=\(MusicPitch.className(songKey.root, flats: songKey.prefersFlats)) \(songKey.scale.rawValue)", at: 0))
            if let swing = song.swing, swing > 0, options.swing ?? true { conductor.append(.text(MIDIEvent.metaText, "acro:swing=\(swing)", at: 0)) }
        }
        var written = Set<String>()
        var lastKey = songKey
        for entry in song.timeline {
            let t = tick(Double(entry.start))
            conductor.append(.text(MIDIEvent.metaMarker, entry.section.name, at: t))
            let key = song.key(of: entry.section)
            if key != lastKey {
                let s = key.midiKeySignature
                conductor.append(.keySignature(sharps: s.sharps, minor: s.minor, at: t))
                lastKey = key
            }
            if roundTrip && written.insert(entry.section.name).inserted {
                var header = entry.section
                header.tracks = nil
                let encoder = JSONEncoder()
                encoder.outputFormatting = [.sortedKeys]
                if let json = try? encoder.encode(header) {
                    conductor.append(.text(MIDIEvent.metaText, "acro:section=" + String(decoding: json, as: UTF8.self), at: t))
                }
            }
        }
        var file = MIDIFile(format: 1, ticksPerQuarter: tpq, tracks: [conductor])

        // Channels: drum kits on 10 (index 9), synths on the others in order.
        var nextChannel = 0
        var channels: [Int] = []
        for track in song.tracks {
            if track.isDrums {
                channels.append(9)
            } else {
                if nextChannel == 9 { nextChannel += 1 }
                if nextChannel > 15 {
                    nextChannel = 0
                    warnings.append("more than 15 synth tracks: some share a MIDI channel (and its program)")
                }
                channels.append(nextChannel)
                nextChannel += 1
            }
        }
        var byTrack = [[MusicSongNote]](repeating: [], count: song.tracks.count)
        for note in song.songNotes(swing: options.swing ?? true) { byTrack[note.track].append(note) }
        for (t, track) in song.tracks.enumerated() {
            let channel = channels[t]
            var events: [MIDIEvent] = [.text(MIDIEvent.metaTrackName, track.name, at: 0), .text(MIDIEvent.metaInstrumentName, track.instrument, at: 0)]
            if roundTrip { events.append(.text(MIDIEvent.metaText, "acro:instrument=\(track.instrument)", at: 0)) }
            if let kit = MusicDrumKit(rawValue: track.instrument) {
                events.append(MIDIEvent(tick: 0, .programChange(channel: channel, program: MusicMIDIPrograms.drumProgram(for: kit))))
            } else {
                // A sampled instrument with a known GM program (an imported SoundFont preset) uses it.
                let sampledProgram = track.samples?.isEmpty == false ? track.samples?.program.map { min(max($0, 0), 127) } : nil
                if sampledProgram == nil, MusicInstruments(rawValue: track.instrument) == nil {
                    warnings.append("track \"\(track.name)\": \"\(track.instrument)\" has no General MIDI program; written as a synth lead")
                }
                events.append(MIDIEvent(tick: 0, .programChange(channel: channel, program: sampledProgram ?? MusicMIDIPrograms.program(for: track.instrument))))
            }
            let volume = min(max(track.volume ?? 0.8, 0), 1)
            events.append(MIDIEvent(tick: 0, .controlChange(channel: channel, controller: 7, value: Int((volume * 127).rounded()))))
            let pan = min(max(track.pan ?? 0, -1), 1)
            events.append(MIDIEvent(tick: 0, .controlChange(channel: channel, controller: 10, value: min(Int(((pan + 1) * 64).rounded()), 127))))
            if let reverb = track.reverb {
                events.append(MIDIEvent(tick: 0, .controlChange(channel: channel, controller: 91, value: Int((min(max(reverb, 0), 1) * 127).rounded()))))
            }
            // Notes: (start, end, pitch, velocity); a note that starts while the same pitch still
            // sounds ends the earlier one there, so every note-on has its own note-off.
            var notes = byTrack[t].map { n -> (start: Int, end: Int, midi: Int, velocity: Int) in
                let start = tick(n.start)
                let end = max(tick(n.start + (track.isDrums ? min(n.length, 0.25) : n.length)), start + 1)
                return (start, end, n.midi, min(max(Int((n.velocity * 127).rounded()), 1), 127))
            }
            notes.sort { ($0.start, $0.midi) < ($1.start, $1.midi) }
            var open: [Int: Int] = [:]  // pitch -> index of the last note
            for i in notes.indices {
                if let previous = open[notes[i].midi], notes[previous].end > notes[i].start {
                    notes[previous].end = max(notes[i].start, notes[previous].start)
                    if notes[previous].end == notes[previous].start { notes[previous].end = -1 }  // same tick: dropped
                }
                open[notes[i].midi] = i
            }
            var noteEvents: [MIDIEvent] = []
            for note in notes where note.end > note.start {
                noteEvents.append(MIDIEvent(tick: note.end, .noteOff(channel: channel, note: note.midi, velocity: 64)))
                noteEvents.append(MIDIEvent(tick: note.start, .noteOn(channel: channel, note: note.midi, velocity: note.velocity)))
            }
            // Note-offs before note-ons on the same tick.
            noteEvents.sort { a, b in
                if a.tick != b.tick { return a.tick < b.tick }
                if case .noteOff = a.kind, case .noteOn = b.kind { return true }
                return false
            }
            events += noteEvents
            file.tracks.append(events)
        }
        // Every track ends on the song's last bar line, after any closing rest.
        file.trackEnds = [Int](repeating: tick(Double(song.totalBeats)), count: file.tracks.count)
        return (file, warnings)
    }

    /// The song as `.mid` bytes (see `midiFile`).
    public func midiData(_ options: MusicMIDIExportOptions = MusicMIDIExportOptions()) -> Data { midiFile(options).file.data() }
}
