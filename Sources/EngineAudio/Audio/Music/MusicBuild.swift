#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// A song: the contents of a `.music` file (JSON, every key optional). Theory first: a key,
// tempo and time signature; sections (intro, verse, chorus…) with a chord progression in Roman
// numerals and a length in bars; an arrangement that orders them; and tracks whose pattern
// generators (bass, chords, arpeggio, melody, drums) play from the chords. Any track can also
// hold explicit notes per section (the piano roll). Rendered by a pure-Swift synth and drum
// kit (MusicSynth.swift, MusicDrums.swift, MusicRenderer.swift): the same file gives the same
// samples on every platform. `MusicBuildImporter` registers the file and `AudioFile.decoder`
// renders it as it plays, so a `.music` file plays anywhere an audio file does (the music bus,
// `AssetDatabase.play`, `AudioEmitter.clip`). `MusicGenerator` writes whole songs from a mood
// and genre.
//
// ```json
// {"key": "A", "scale": "naturalMinor", "tempo": 120,
//  "sections": [{"name": "verse", "bars": 8, "progression": "i VI III VII"},
//               {"name": "chorus", "bars": 8, "progression": "VI VII i i"}],
//  "arrangement": ["verse", "chorus", "verse", "chorus"],
//  "tracks": [{"name": "Bass", "instrument": "bass", "pattern": {"kind": "bass", "style": "rootFifth"}},
//             {"name": "Chords", "instrument": "pad", "pattern": {"kind": "chords", "style": "block"}},
//             {"name": "Drums", "instrument": "drums", "pattern": {"kind": "drums", "style": "rock"}}]}
// ```

/// How a track turns chords into notes.
public struct MusicPattern: Codable, Equatable, Sendable {
    /// none | bass | chords | arpeggio | melody | drums.
    public var kind: String
    /// Depends on `kind`. bass: root, rootFifth, walking, octave, pulse, sustained. chords: block,
    /// strum, stabs, offbeat, pad. arpeggio: up, down, upDown, random. drums: rock, fourOnFloor,
    /// halfTime, shuffle, breakbeat, march, waltz, sparse, chip. melody: any (the seed drives it).
    public var style: String?
    /// Beats between notes (1 a quarter note in 4/4, 0.5 an eighth). nil: the style's default.
    public var rate: Float?
    /// The octave the pattern plays in (nil: the track's).
    public var octave: Int?
    /// Loudness 0...1 (default 0.8).
    public var velocity: Float?
    /// Drums: a fill at the end of each section and a crash at the start of the next (default true).
    public var fill: Bool?
    /// Melody: how busy, 0...1 (default 0.5).
    public var density: Float?
    /// Melody and random arpeggios: the seed (default the song's).
    public var seed: Int?

    public init(kind: String = "none", style: String? = nil, rate: Float? = nil, octave: Int? = nil, velocity: Float? = nil,
                fill: Bool? = nil, density: Float? = nil, seed: Int? = nil) {
        self.kind = kind
        self.style = style
        self.rate = rate
        self.octave = octave
        self.velocity = velocity
        self.fill = fill
        self.density = density
        self.seed = seed
    }

    private enum CodingKeys: String, CodingKey { case kind, style, rate, octave, velocity, fill, density, seed }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(kind: try c.decodeIfPresent(String.self, forKey: .kind) ?? "none", style: try c.decodeIfPresent(String.self, forKey: .style),
                  rate: try c.decodeIfPresent(Float.self, forKey: .rate), octave: try c.decodeIfPresent(Int.self, forKey: .octave),
                  velocity: try c.decodeIfPresent(Float.self, forKey: .velocity), fill: try c.decodeIfPresent(Bool.self, forKey: .fill),
                  density: try c.decodeIfPresent(Float.self, forKey: .density), seed: try c.decodeIfPresent(Int.self, forKey: .seed))
    }

    public static let kinds = ["none", "bass", "chords", "arpeggio", "melody", "drums"]
    public static let styles: [String: [String]] = [
        "bass": ["root", "rootFifth", "walking", "octave", "pulse", "sustained"],
        "chords": ["block", "strum", "stabs", "offbeat", "pad"],
        "arpeggio": ["up", "down", "upDown", "random"],
        "drums": MusicDrumGroove.allCases.map(\.rawValue),
        "melody": ["lyrical", "busy", "sparse"],
        "none": [],
    ]
}

/// One explicit note: a pitch (name, MIDI number, scale degree or drum name), a start and a length in beats.
public struct MusicNote: Codable, Equatable, Sendable {
    /// "C4", "F#3", or on a drum track a drum name ("kick", "snare", "closedHat"…).
    public var pitch: String?
    /// Or a scale degree (1 = the key's root, 8 an octave up), in `octave` (default the track's).
    public var degree: Int?
    public var octave: Int?
    /// Beats from the start of the section.
    public var start: Float
    /// Beats (default 1).
    public var length: Float?
    /// 0...1 (default 0.8).
    public var velocity: Float?

    public init(pitch: String? = nil, degree: Int? = nil, octave: Int? = nil, start: Float, length: Float? = nil, velocity: Float? = nil) {
        self.pitch = pitch
        self.degree = degree
        self.octave = octave
        self.start = start
        self.length = length
        self.velocity = velocity
    }

    private enum CodingKeys: String, CodingKey { case pitch, degree, octave, start, length, velocity }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        // A MIDI number is accepted for `pitch` too.
        var pitch = try? c.decodeIfPresent(String.self, forKey: .pitch)
        if pitch == nil, let number = try? c.decodeIfPresent(Int.self, forKey: .pitch) { pitch = MusicPitch.name(number) }
        self.init(pitch: pitch, degree: try c.decodeIfPresent(Int.self, forKey: .degree), octave: try c.decodeIfPresent(Int.self, forKey: .octave),
                  start: try c.decodeIfPresent(Float.self, forKey: .start) ?? 0, length: try c.decodeIfPresent(Float.self, forKey: .length),
                  velocity: try c.decodeIfPresent(Float.self, forKey: .velocity))
    }
}

/// What a section changes on one track.
public struct MusicSectionTrack: Codable, Equatable, Sendable {
    /// Replaces the track's pattern in this section.
    public var pattern: MusicPattern?
    /// Notes played in this section (in addition to the pattern unless `replace`).
    public var notes: [MusicNote]?
    /// The notes replace the pattern (default false: both play).
    public var replace: Bool?
    /// Silences the track in this section.
    public var mute: Bool?

    public init(pattern: MusicPattern? = nil, notes: [MusicNote]? = nil, replace: Bool? = nil, mute: Bool? = nil) {
        self.pattern = pattern
        self.notes = notes
        self.replace = replace
        self.mute = mute
    }
}

/// A named part of the song with its chords.
public struct MusicSection: Codable, Equatable, Sendable {
    /// intro, verse, preChorus, chorus, bridge, outro, or any name.
    public var name: String
    public var bars: Int
    /// Roman numerals ("I V vi IV", "ii7 V7 Imaj7:2"); repeats to fill the bars.
    public var progression: String
    /// Beats per chord written without a length (default one bar).
    public var chordBeats: Float?
    /// Per-section key change (a root name such as "D") and scale.
    public var key: String?
    public var scale: MusicScale?
    /// Per-track changes, by track name.
    public var tracks: [String: MusicSectionTrack]?

    public init(name: String, bars: Int = 4, progression: String = "I", chordBeats: Float? = nil, key: String? = nil,
                scale: MusicScale? = nil, tracks: [String: MusicSectionTrack]? = nil) {
        self.name = name
        self.bars = bars
        self.progression = progression
        self.chordBeats = chordBeats
        self.key = key
        self.scale = scale
        self.tracks = tracks
    }

    private enum CodingKeys: String, CodingKey { case name, bars, progression, chordBeats, key, scale, tracks }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "section", bars: try c.decodeIfPresent(Int.self, forKey: .bars) ?? 4,
                  progression: try c.decodeIfPresent(String.self, forKey: .progression) ?? "I",
                  chordBeats: try c.decodeIfPresent(Float.self, forKey: .chordBeats), key: try c.decodeIfPresent(String.self, forKey: .key),
                  scale: try c.decodeIfPresent(MusicScale.self, forKey: .scale),
                  tracks: try c.decodeIfPresent([String: MusicSectionTrack].self, forKey: .tracks))
    }

    /// The section's per-track settings for `track` (empty when it has none).
    public func settings(for track: String) -> MusicSectionTrack { tracks?[track] ?? MusicSectionTrack() }
}

/// An instrument line: a synth (or drum kit) preset with tweaks, its default pattern, and mix settings.
public struct MusicTrack: Codable, Equatable, Sendable {
    public var name: String
    /// A synth preset (lead, softLead, pad, bass, subBass, pluck, bell, keys, strings, organ,
    /// chipSquare, chipPulse, chipTriangle) or a drum kit (drums, drums808, chipDrums).
    public var instrument: String
    /// Changes to the preset's sound.
    public var synth: MusicSynthTweaks?
    /// The pattern in every section (sections can replace it).
    public var pattern: MusicPattern
    /// 0...1 (default 0.8).
    public var volume: Float?
    /// -1 (left) ... 1 (right).
    public var pan: Float?
    /// How much goes to the reverb, 0...1 (default the preset's).
    public var reverb: Float?
    /// How much goes to the echo, 0...1 (default 0).
    public var delay: Float?
    /// The octave patterns and degree notes play in (default by pattern: bass 2, chords 4, melody 5).
    public var octave: Int?
    /// Moves explicit notes onto the key's scale.
    public var snapToScale: Bool?
    public var mute: Bool?
    /// Recorded sounds to play instead of the synth (MusicSamples.swift); `instrument` is the fallback.
    public var samples: MusicSampler?

    public init(name: String, instrument: String = "lead", synth: MusicSynthTweaks? = nil, pattern: MusicPattern = MusicPattern(),
                volume: Float? = nil, pan: Float? = nil, reverb: Float? = nil, delay: Float? = nil, octave: Int? = nil,
                snapToScale: Bool? = nil, mute: Bool? = nil, samples: MusicSampler? = nil) {
        self.name = name
        self.instrument = instrument
        self.synth = synth
        self.pattern = pattern
        self.volume = volume
        self.pan = pan
        self.reverb = reverb
        self.delay = delay
        self.octave = octave
        self.snapToScale = snapToScale
        self.mute = mute
        self.samples = samples
    }

    private enum CodingKeys: String, CodingKey { case name, instrument, synth, pattern, volume, pan, reverb, delay, octave, snapToScale, mute, samples }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "Track",
                  instrument: try c.decodeIfPresent(String.self, forKey: .instrument) ?? "lead",
                  synth: try c.decodeIfPresent(MusicSynthTweaks.self, forKey: .synth),
                  pattern: try c.decodeIfPresent(MusicPattern.self, forKey: .pattern) ?? MusicPattern(),
                  volume: try c.decodeIfPresent(Float.self, forKey: .volume), pan: try c.decodeIfPresent(Float.self, forKey: .pan),
                  reverb: try c.decodeIfPresent(Float.self, forKey: .reverb), delay: try c.decodeIfPresent(Float.self, forKey: .delay),
                  octave: try c.decodeIfPresent(Int.self, forKey: .octave), snapToScale: try c.decodeIfPresent(Bool.self, forKey: .snapToScale),
                  mute: try c.decodeIfPresent(Bool.self, forKey: .mute), samples: try c.decodeIfPresent(MusicSampler.self, forKey: .samples))
    }

    /// Whether the instrument is a drum kit.
    public var isDrums: Bool { MusicDrumKit(rawValue: instrument) != nil }

    /// The octave degree notes and patterns use when none is set.
    public var defaultOctave: Int {
        if let octave { return octave }
        switch pattern.kind {
        case "bass": return 2
        case "melody": return 5
        case "arpeggio": return 4
        default:
            switch instrument {
            case "bass", "subBass": return 2
            case "lead", "softLead", "chipSquare", "chipPulse", "bell": return 5
            default: return 4
            }
        }
    }
}

/// The master bus: overall volume, the shared reverb and echo, and a limiter that keeps peaks under 0 dBFS.
public struct MusicMaster: Codable, Equatable, Sendable {
    /// 0...1 (default 0.8).
    public var volume: Float?
    /// Reverb room size 0...1 (default 0.6) and how much of it is heard, 0...1 (default 0.25).
    public var reverbSize: Float?
    public var reverbMix: Float?
    /// Echo time in beats (default 0.75, a dotted eighth), feedback 0...0.9 (default 0.35), level 0...1 (default 0.3).
    public var delayBeats: Float?
    public var delayFeedback: Float?
    public var delayMix: Float?

    public init(volume: Float? = nil, reverbSize: Float? = nil, reverbMix: Float? = nil, delayBeats: Float? = nil,
                delayFeedback: Float? = nil, delayMix: Float? = nil) {
        self.volume = volume
        self.reverbSize = reverbSize
        self.reverbMix = reverbMix
        self.delayBeats = delayBeats
        self.delayFeedback = delayFeedback
        self.delayMix = delayMix
    }
}

public struct MusicBuild: Codable, Equatable, Sendable {
    /// The key's root note name ("C", "F#", "Bb").
    public var key: String
    public var scale: MusicScale
    /// Beats per minute.
    public var tempo: Float
    /// [beats per bar, beat unit]: [4, 4], [3, 4], [6, 8]. Tempo counts the beat unit.
    public var timeSignature: [Int]
    /// Delays every off-beat eighth note: 0 straight ... 1 full triplet shuffle.
    public var swing: Float?
    public var sections: [MusicSection]
    /// Section names in play order (empty: every section once, in order).
    public var arrangement: [String]
    public var tracks: [MusicTrack]
    public var master: MusicMaster?
    /// Drives the melody and random patterns: the same file and seed give identical samples.
    public var seed: Int
    public var sampleRate: Int
    /// What the song was generated from (informational: mood, genre).
    public var mood: String?
    public var genre: String?

    public init(key: String = "C", scale: MusicScale = .major, tempo: Float = 110, timeSignature: [Int] = [4, 4], swing: Float? = nil,
                sections: [MusicSection] = [MusicSection(name: "verse", bars: 4, progression: "I V vi IV")], arrangement: [String] = [],
                tracks: [MusicTrack] = MusicBuild.defaultTracks, master: MusicMaster? = nil, seed: Int = 1, sampleRate: Int = 44100,
                mood: String? = nil, genre: String? = nil) {
        self.key = key
        self.scale = scale
        self.tempo = tempo
        self.timeSignature = timeSignature
        self.swing = swing
        self.sections = sections
        self.arrangement = arrangement
        self.tracks = tracks
        self.master = master
        self.seed = seed
        self.sampleRate = sampleRate
        self.mood = mood
        self.genre = genre
    }

    public static let defaultTracks = [
        MusicTrack(name: "Bass", instrument: "bass", pattern: MusicPattern(kind: "bass", style: "rootFifth")),
        MusicTrack(name: "Chords", instrument: "keys", pattern: MusicPattern(kind: "chords", style: "block", rate: 2)),
        MusicTrack(name: "Lead", instrument: "softLead", pattern: MusicPattern(kind: "melody", style: "lyrical")),
        MusicTrack(name: "Drums", instrument: "drums", pattern: MusicPattern(kind: "drums", style: "rock")),
    ]

    private enum CodingKeys: String, CodingKey {
        case key, scale, tempo, timeSignature, swing, sections, arrangement, tracks, master, seed, sampleRate, mood, genre
    }

    /// The keys that mark JSON as a music build (`AudioFile.decoder(data:)` tells it from a `.sfx`).
    public static let identifyingKeys: Set<String> = ["sections", "arrangement", "tracks", "progression", "timeSignature", "tempo"]

    /// Every key is optional.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = MusicBuild()
        self.init(key: try c.decodeIfPresent(String.self, forKey: .key) ?? d.key,
                  scale: try c.decodeIfPresent(MusicScale.self, forKey: .scale) ?? d.scale,
                  tempo: try c.decodeIfPresent(Float.self, forKey: .tempo) ?? d.tempo,
                  timeSignature: try c.decodeIfPresent([Int].self, forKey: .timeSignature) ?? d.timeSignature,
                  swing: try c.decodeIfPresent(Float.self, forKey: .swing),
                  sections: try c.decodeIfPresent([MusicSection].self, forKey: .sections) ?? d.sections,
                  arrangement: try c.decodeIfPresent([String].self, forKey: .arrangement) ?? [],
                  tracks: try c.decodeIfPresent([MusicTrack].self, forKey: .tracks) ?? d.tracks,
                  master: try c.decodeIfPresent(MusicMaster.self, forKey: .master),
                  seed: try c.decodeIfPresent(Int.self, forKey: .seed) ?? d.seed,
                  sampleRate: try c.decodeIfPresent(Int.self, forKey: .sampleRate) ?? d.sampleRate,
                  mood: try c.decodeIfPresent(String.self, forKey: .mood), genre: try c.decodeIfPresent(String.self, forKey: .genre))
    }

    /// The file's text.
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// Reads a `.music` file's text.
    public static func decode(_ data: Data) throws -> MusicBuild { try AssetJSON.decoder().decode(MusicBuild.self, from: data) }

    // MARK: Derived values

    public var beatsPerBar: Int { min(max(timeSignature.first ?? 4, 1), 16) }
    public var beatUnit: Int { timeSignature.count > 1 ? max(timeSignature[1], 1) : 4 }
    /// Clamped to 30...300.
    public var clampedTempo: Float { min(max(tempo, 30), 300) }
    public var secondsPerBeat: Double { 60 / Double(clampedTempo) }
    public var clampedSampleRate: Int { min(max(sampleRate, 8000), 96000) }

    /// The song's key (C major when the name is unreadable).
    public var musicKey: MusicKey { MusicKey(root: MusicPitch.pitchClass(key) ?? 0, scale: scale) }

    /// A section's key.
    public func key(of section: MusicSection) -> MusicKey {
        MusicKey(root: section.key.flatMap(MusicPitch.pitchClass) ?? musicKey.root, scale: section.scale ?? scale)
    }

    /// The sections in play order (unknown names skipped).
    public var playOrder: [MusicSection] {
        if arrangement.isEmpty { return sections }
        return arrangement.compactMap { name in sections.first { $0.name == name } }
    }

    public func section(named name: String) -> MusicSection? { sections.first { $0.name == name } }

    public func beats(of section: MusicSection) -> Float { Float(max(section.bars, 0) * beatsPerBar) }

    /// The whole song in beats.
    public var totalBeats: Float { playOrder.reduce(0) { $0 + beats(of: $1) } }

    /// Length in seconds.
    public var duration: Double { Double(totalBeats) * secondsPerBeat }

    /// Where each arrangement entry starts, in beats: (index in `playOrder`, section, start).
    public var timeline: [(section: MusicSection, start: Float)] {
        var start: Float = 0
        return playOrder.map { section in
            defer { start += beats(of: section) }
            return (section, start)
        }
    }

    /// The chords of a section, laid out to fill it: each with its start and length in beats.
    public func chords(of section: MusicSection) -> [(chord: MusicChord, start: Float, beats: Float)] {
        let key = key(of: section)
        let parsed = MusicChord.progression(section.progression, in: key).chords
        let total = beats(of: section)
        guard !parsed.isEmpty, total > 0 else { return [] }
        let defaultBeats = max(section.chordBeats ?? Float(beatsPerBar), 0.25)
        var out: [(MusicChord, Float, Float)] = []
        var t: Float = 0
        var i = 0
        while t < total - 1e-4 && out.count < 4096 {
            let chord = parsed[i % parsed.count]
            let length = min(chord.beats ?? defaultBeats, total - t)
            out.append((chord, t, length))
            t += length
            i += 1
        }
        return out
    }

    /// The chord sounding at `beat` in `section`.
    public func chord(of section: MusicSection, at beat: Float) -> MusicChord? {
        chords(of: section).last { $0.start <= beat + 1e-4 }?.chord
    }

    public func track(named name: String) -> MusicTrack? { tracks.first { $0.name == name } }

    // MARK: Problems

    /// Things that won't play as written, as warnings (rendering skips or clamps them).
    public func problems() -> [String] {
        var problems: [String] = []
        if MusicPitch.pitchClass(key) == nil { problems.append("key \"\(key)\" isn't a note name (C, F#, Bb…); using C") }
        if tempo < 30 || tempo > 300 { problems.append("tempo \(tempo) is outside 30...300 BPM") }
        if timeSignature.count != 2 || beatsPerBar != timeSignature.first || ![2, 4, 8, 16].contains(beatUnit) {
            problems.append("timeSignature \(timeSignature) should be [beats per bar (1-16), 2|4|8|16]")
        }
        if let swing, swing < 0 || swing > 1 { problems.append("swing \(swing) is outside 0...1") }
        if sampleRate < 8000 || sampleRate > 96000 { problems.append("sampleRate \(sampleRate) is outside 8000...96000") }
        if sections.isEmpty { problems.append("there are no sections: the song is silent") }
        var names = Set<String>()
        for section in sections {
            if !names.insert(section.name).inserted { problems.append("two sections are named \"\(section.name)\"; the arrangement plays the first") }
            if section.bars <= 0 { problems.append("section \"\(section.name)\": bars must be at least 1") }
            if let key = section.key, MusicPitch.pitchClass(key) == nil { problems.append("section \"\(section.name)\": key \"\(key)\" isn't a note name") }
            let parsed = MusicChord.progression(section.progression, in: self.key(of: section))
            for problem in parsed.problems { problems.append("section \"\(section.name)\": \(problem)") }
            if parsed.chords.isEmpty && parsed.problems.isEmpty { problems.append("section \"\(section.name)\" has no chords") }
            for (trackName, settings) in section.tracks ?? [:] {
                guard let track = track(named: trackName) else {
                    problems.append("section \"\(section.name)\": no track named \"\(trackName)\"")
                    continue
                }
                if let pattern = settings.pattern { problems += Self.problems(of: pattern, track: track, where: "section \"\(section.name)\" track \"\(trackName)\"") }
                for (i, note) in (settings.notes ?? []).enumerated() {
                    if let problem = noteProblem(note, track: track, sectionBeats: beats(of: section)) {
                        problems.append("section \"\(section.name)\" track \"\(trackName)\" note \(i): \(problem)")
                    }
                }
            }
        }
        for name in arrangement where !names.contains(name) { problems.append("arrangement: no section named \"\(name)\"") }
        if totalBeats <= 0 { problems.append("the arrangement is empty: the song is silent") }
        if duration > Self.maxDuration { problems.append("the song is \(Int(duration)) s long; only the first \(Int(Self.maxDuration)) s play") }
        var trackNames = Set<String>()
        for track in tracks {
            if !trackNames.insert(track.name).inserted { problems.append("two tracks are named \"\(track.name)\"") }
            if MusicSynth.preset(named: track.instrument) == nil && !track.isDrums {
                problems.append("track \"\(track.name)\": unknown instrument \"\(track.instrument)\" (one of \(MusicInstruments.names.joined(separator: ", "))); using lead")
            }
            problems += Self.problems(of: track.pattern, track: track, where: "track \"\(track.name)\"")
            if let v = track.volume, v < 0 || v > 1 { problems.append("track \"\(track.name)\": volume \(v) is outside 0...1") }
            if let p = track.pan, p < -1 || p > 1 { problems.append("track \"\(track.name)\": pan \(p) is outside -1...1") }
        }
        problems += samplerProblems()
        return problems
    }

    /// Longest song rendered, seconds.
    public static let maxDuration: Double = 600

    static func problems(of pattern: MusicPattern, track: MusicTrack, where place: String) -> [String] {
        var problems: [String] = []
        guard MusicPattern.kinds.contains(pattern.kind) else {
            return ["\(place): unknown pattern kind \"\(pattern.kind)\" (one of \(MusicPattern.kinds.joined(separator: ", ")))"]
        }
        if let style = pattern.style, pattern.kind != "melody", let styles = MusicPattern.styles[pattern.kind], !styles.isEmpty, !styles.contains(style) {
            problems.append("\(place): unknown \(pattern.kind) style \"\(style)\" (one of \(styles.joined(separator: ", ")))")
        }
        if pattern.kind == "drums" && !track.isDrums { problems.append("\(place): a drums pattern needs a drum kit instrument (drums, drums808, chipDrums)") }
        if pattern.kind != "drums" && pattern.kind != "none" && track.isDrums { problems.append("\(place): a drum kit plays only drums patterns and notes") }
        if let rate = pattern.rate, rate < 0.0625 { problems.append("\(place): rate \(rate) is below 1/16 beat") }
        return problems
    }

    /// The MIDI note (or drum) an explicit note plays on `track` in `key`, or why it can't.
    func noteProblem(_ note: MusicNote, track: MusicTrack, sectionBeats: Float) -> String? {
        if note.start < 0 || note.start >= sectionBeats { return "starts at beat \(note.start), outside the section (0..<\(sectionBeats))" }
        if let length = note.length, length <= 0 { return "length must be positive" }
        if track.isDrums {
            guard let pitch = note.pitch, MusicDrum.named(pitch) != nil || MusicPitch.midi(pitch) != nil else {
                return "a drum note needs a drum name as its pitch (\(MusicDrum.allCases.map(\.rawValue).joined(separator: ", ")))"
            }
            return nil
        }
        if let pitch = note.pitch {
            guard let midi = MusicPitch.midi(pitch) else { return "pitch \"\(pitch)\" isn't a note name like C4 or F#3" }
            if midi < 21 || midi > 108 { return "pitch \(pitch) is outside the playable range A0...C8" }
        } else if let degree = note.degree {
            if degree == 0 { return "degree 0 doesn't exist (1 is the root)" }
        } else {
            return "the note has no pitch or degree"
        }
        return nil
    }
}
