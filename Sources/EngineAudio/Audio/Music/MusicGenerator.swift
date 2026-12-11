#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Writes whole songs from a mood and a genre, and the helpers the Music Builder offers on top:
// suggest the next chord, fill a section's melody, randomize or mutate one track. Everything is
// deterministic per seed and produces ordinary `MusicBuild` JSON to edit further.

/// The feel of a generated song.
public enum MusicMood: String, Codable, CaseIterable, Sendable {
    case happy, sad, tense, epic, calm, mysterious
}

/// The style of a generated song.
public enum MusicGenre: String, Codable, CaseIterable, Sendable {
    case chiptune, rock, pop, electronic, ambient, orchestral, lofi, dungeon, battle
}

/// What to generate.
public struct MusicGenerateOptions: Codable, Equatable, Sendable {
    public var mood: MusicMood?
    public var genre: MusicGenre?
    public var seed: Int?
    /// Overrides: the key's root ("D"), scale, tempo (BPM).
    public var key: String?
    public var scale: MusicScale?
    public var tempo: Float?

    public init(mood: MusicMood? = nil, genre: MusicGenre? = nil, seed: Int? = nil, key: String? = nil, scale: MusicScale? = nil, tempo: Float? = nil) {
        self.mood = mood
        self.genre = genre
        self.seed = seed
        self.key = key
        self.scale = scale
        self.tempo = tempo
    }
}

/// A chord the Music Builder suggests next, and why.
public struct MusicChordSuggestion: Codable, Equatable, Sendable {
    public var chord: String
    /// The chord's notes ("G B D").
    public var notes: String
    public var reason: String
}

public enum MusicGenerator {
    // MARK: Whole songs

    /// A complete song for `options` (mood default happy, genre default pop, seed default 1).
    public static func song(_ options: MusicGenerateOptions) -> MusicBuild {
        let mood = options.mood ?? .happy
        let genre = options.genre ?? .pop
        let seed = options.seed ?? 1
        var rng = SFXRandom(seed: UInt64(bitPattern: Int64(seed)) &+ 0xC0FFEE)
        var build = MusicBuild(sections: [], arrangement: [], tracks: [])
        build.seed = seed
        build.mood = mood.rawValue
        build.genre = genre.rawValue

        // Key and scale.
        let scales: [MusicScale]
        switch mood {
        case .happy: scales = genre == .chiptune ? [.major, .major, .mixolydian] : [.major, .major, .lydian, .mixolydian]
        case .sad: scales = [.naturalMinor, .naturalMinor, .dorian]
        case .tense: scales = [.harmonicMinor, .phrygian, .naturalMinor]
        case .epic: scales = [.naturalMinor, .naturalMinor, .harmonicMinor]
        case .calm: scales = [.major, .lydian, .pentatonicMajor]
        case .mysterious: scales = [.dorian, .phrygian, .harmonicMinor]
        }
        build.scale = options.scale ?? rng.pick(scales)!
        let roots = build.scale.isMinor ? ["A", "D", "E", "C", "G", "F#", "B"] : ["C", "G", "D", "F", "A", "Bb", "Eb"]
        build.key = options.key ?? rng.pick(roots)!

        // Tempo.
        let range: ClosedRange<Float>
        switch genre {
        case .chiptune: range = 128...160
        case .rock: range = 110...140
        case .pop: range = 98...124
        case .electronic: range = 118...128
        case .ambient: range = 60...76
        case .orchestral: range = 76...104
        case .lofi: range = 70...88
        case .dungeon: range = 68...92
        case .battle: range = 140...168
        }
        var tempo = rng.float(in: range)
        switch mood {
        case .happy: tempo += 6
        case .sad, .calm: tempo -= 8
        case .tense, .epic: tempo += 4
        case .mysterious: tempo -= 4
        }
        build.tempo = options.tempo ?? (tempo / 2).rounded() * 2
        if genre == .lofi { build.swing = 0.35 }
        if genre == .rock && rng.chance(0.25) { build.swing = 0 }

        // Sections and progressions.
        let pools = progressionPools(mood: mood, scale: build.scale, genre: genre)
        func pick(_ list: [String], avoiding used: Set<String>) -> String {
            let fresh = list.filter { !used.contains($0) }
            return rng.pick(fresh.isEmpty ? list : fresh)!
        }
        var used = Set<String>()
        let verse = pick(pools.verse, avoiding: used); used.insert(verse)
        let chorus = pick(pools.chorus, avoiding: used); used.insert(chorus)
        let bridge = pick(pools.bridge, avoiding: used); used.insert(bridge)
        let slow = genre == .ambient || (mood == .calm && genre != .chiptune)
        let chordBeats: Float? = slow ? 8 : nil
        let shortForm = genre == .chiptune || genre == .battle || genre == .dungeon
        // Slow songs (not the ambient ones, whose chords last two bars) use 4-bar verses and choruses.
        let phraseBars = !slow && build.tempo < 80 ? 4 : 8
        var sections = [
            MusicSection(name: "intro", bars: slow ? 4 : 4, progression: rng.chance(0.5) ? verse : chorus, chordBeats: chordBeats),
            MusicSection(name: "verse", bars: phraseBars, progression: verse, chordBeats: chordBeats),
        ]
        if !shortForm && !slow && rng.chance(0.5) {
            sections.append(MusicSection(name: "preChorus", bars: 4, progression: pick(pools.bridge, avoiding: used), chordBeats: chordBeats))
        }
        sections.append(MusicSection(name: "chorus", bars: phraseBars, progression: chorus, chordBeats: chordBeats))
        sections.append(MusicSection(name: "bridge", bars: slow ? 8 : (shortForm ? 4 : 8), progression: bridge, chordBeats: chordBeats))
        if !shortForm { sections.append(MusicSection(name: "outro", bars: 4, progression: pools.outro, chordBeats: chordBeats)) }
        build.sections = sections
        let pre = sections.contains { $0.name == "preChorus" }
        let refrain = pre ? ["preChorus", "chorus"] : ["chorus"]
        if shortForm {
            build.arrangement = ["intro", "verse"] + refrain + ["verse"] + refrain + ["bridge", "chorus"]
        } else if slow {
            build.arrangement = ["intro", "verse", "chorus", "bridge", "verse", "chorus", "outro"]
        } else {
            build.arrangement = ["intro", "verse"] + refrain + ["verse"] + refrain + ["bridge", "chorus", "outro"]
        }

        // Tracks.
        build.tracks = tracks(genre: genre, mood: mood, rng: &rng)
        build.master = master(genre: genre)

        // Per-section arrangement: build up and break down.
        for i in build.sections.indices {
            var s = build.sections[i]
            var tracks: [String: MusicSectionTrack] = [:]
            switch s.name {
            case "intro":
                tracks["Lead"] = MusicSectionTrack(mute: true)
                tracks["Drums"] = genre == .ambient ? MusicSectionTrack(mute: true)
                    : MusicSectionTrack(pattern: MusicPattern(kind: "drums", style: "sparse", fill: true))
                if build.tracks.contains(where: { $0.name == "Arp" }) { tracks["Arp"] = MusicSectionTrack(mute: true) }
            case "verse":
                tracks["Arp"] = genre == .chiptune || genre == .electronic ? nil : MusicSectionTrack(mute: true)
            case "bridge":
                if let drums = build.track(named: "Drums"), drums.pattern.style != "sparse" {
                    tracks["Drums"] = MusicSectionTrack(pattern: MusicPattern(kind: "drums", style: genre == .battle ? "march" : "halfTime", fill: true))
                }
            case "outro":
                tracks["Lead"] = MusicSectionTrack(mute: true)
                tracks["Drums"] = MusicSectionTrack(pattern: MusicPattern(kind: "drums", style: "sparse", fill: false))
                if let chords = build.track(named: "Chords") {
                    var pattern = chords.pattern
                    pattern.style = "pad"
                    tracks["Chords"] = MusicSectionTrack(pattern: pattern)
                }
            default: break
            }
            tracks = tracks.filter { name, _ in build.track(named: name) != nil }
            s.tracks = tracks.isEmpty ? nil : tracks
            build.sections[i] = s
        }
        // Melodies as explicit notes (edit them in the piano roll).
        if let lead = build.track(named: "Lead") {
            let style = lead.pattern.style ?? "lyrical"
            for section in build.sections where !["intro", "outro"].contains(section.name) {
                let density: Float = section.name == "chorus" ? 0.65 : (section.name == "bridge" ? 0.35 : 0.5)
                build = fillMelody(build, section: section.name, track: "Lead", style: style, density: density,
                                   seed: seed &+ (build.sections.firstIndex(of: section) ?? 0) &* 101)
            }
        }
        return build
    }

    static func progressionPools(mood: MusicMood, scale: MusicScale, genre: MusicGenre) -> (verse: [String], chorus: [String], bridge: [String], outro: String) {
        let minor = scale.isMinor
        // Modes get progressions that show off their color note (Roman numerals count in the mode).
        if scale == .mixolydian {
            return (["I bVII IV I", "I v IV I", "I bVII I IV"], ["IV bVII I I", "I v bVII IV", "I bVII IV IV"], ["IV v I I", "ii v I bVII"], "bVII IV I I")
        }
        if scale == .lydian {
            return (["I II I II", "I II vii I", "Imaj7 II"], ["I II iii II", "IV/5 II I I", "vi II I II"], ["vi II I I", "iii II I I"], "II I")
        }
        if !minor {
            switch mood {
            case .calm:
                return (["Imaj7 IVmaj7", "I iii IV I", "I IV I V", "Imaj7 vi7 IVmaj7 V"],
                        ["IV I V vi", "IVmaj7 V iii vi", "I V vi IV"],
                        ["vi IV I V", "ii7 V7 Imaj7 vi7"], "IV I")
            default:
                if genre == .lofi {
                    return (["ii7 V7 Imaj7 vi7", "Imaj7 vi7 ii7 V7", "IVmaj7 iii7 ii7 Imaj7"],
                            ["IVmaj7 V7 iii7 vi7", "ii7 V7 Imaj7 Imaj7"],
                            ["vi7 ii7 V7 Imaj7"], "IVmaj7 Imaj7")
                }
                return (["I V vi IV", "I vi IV V", "I IV vi V", "vi IV I V"],
                        ["IV V I vi", "I V vi IV", "IV I V V", "vi IV I V"],
                        ["ii V I vi", "IV V iii vi", "bVI bVII I I", "IV iv I V"], "IV V I I")
            }
        }
        switch mood {
        case .tense:
            return (["i bII i V", "i iv V i", "i i bVI V"], ["i VI iv V", "iv V i bII"], ["bVI bII V V", "iv iv V V"], "iv V i i")
        case .mysterious:
            return (["i bII i bII", "i IV i IV", "i v VI bII"], ["VI bII i V", "i bVII VI V"], ["iv i bII i", "bVI V i i"], "bII i")
        case .epic:
            return (["i VI III VII", "i VII VI V", "i iv VI V"], ["VI VII i i", "VI VII III VI", "i VI III VII"], ["iv VI VII V", "VI iv VII V"], "VI VII i i")
        default:
            return (["i VI III VII", "i iv VI V", "i VII VI VII", "i iv v i"], ["VI VII i i", "iv V i VI", "VI III VII i"],
                    ["iv VI VII V", "VI iv i V"], "iv V i i")
        }
    }

    static func tracks(genre: MusicGenre, mood: MusicMood, rng: inout SFXRandom) -> [MusicTrack] {
        func t(_ name: String, _ instrument: String, _ kind: String, _ style: String?, rate: Float? = nil, volume: Float? = nil,
               pan: Float? = nil, reverb: Float? = nil, delay: Float? = nil, octave: Int? = nil) -> MusicTrack {
            MusicTrack(name: name, instrument: instrument, pattern: MusicPattern(kind: kind, style: style, rate: rate), volume: volume, pan: pan,
                       reverb: reverb, delay: delay, octave: octave)
        }
        let melodyStyle = mood == .calm || mood == .sad ? "sparse" : (genre == .battle || genre == .chiptune ? "busy" : "lyrical")
        switch genre {
        case .chiptune:
            return [t("Bass", "chipTriangle", "bass", rng.pick(["octave", "rootFifth"])!, volume: 0.8),
                    t("Chords", "chipPulse", "arpeggio", rng.pick(["up", "upDown"])!, rate: 0.25, volume: 0.45, pan: -0.25),
                    t("Lead", "chipSquare", "melody", melodyStyle, volume: 0.7, pan: 0.15, delay: 0.15),
                    t("Drums", "chipDrums", "drums", "chip", volume: 0.65)]
        case .rock:
            return [t("Bass", "bass", "bass", rng.pick(["pulse", "rootFifth"])!, volume: 0.8),
                    t("Chords", rng.pick(["organ", "pluck"])!, "chords", "strum", rate: 1, volume: 0.55, pan: -0.3),
                    t("Lead", "lead", "melody", melodyStyle, volume: 0.6, pan: 0.15, delay: 0.12),
                    t("Drums", "drums", "drums", rng.pick(["rock", "rock", "breakbeat"])!, volume: 0.85)]
        case .pop:
            return [t("Bass", rng.pick(["bass", "subBass"])!, "bass", rng.pick(["rootFifth", "octave", "pulse"])!, volume: 0.75),
                    t("Chords", rng.pick(["keys", "pluck"])!, "chords", rng.pick(["block", "stabs"])!, rate: rng.pick([1, 2]), volume: 0.6, pan: -0.2),
                    t("Arp", "bell", "arpeggio", "upDown", rate: 0.5, volume: 0.35, pan: 0.35, delay: 0.25),
                    t("Lead", rng.pick(["lead", "softLead"])!, "melody", melodyStyle, volume: 0.65, pan: 0.1, delay: 0.1),
                    t("Drums", "drums", "drums", rng.pick(["rock", "fourOnFloor"])!, volume: 0.8)]
        case .electronic:
            return [t("Bass", "bass", "bass", "octave", volume: 0.75),
                    t("Chords", "pad", "chords", "pad", volume: 0.6),
                    t("Arp", "pluck", "arpeggio", rng.pick(["up", "upDown", "random"])!, rate: 0.25, volume: 0.45, pan: -0.3, delay: 0.3),
                    t("Lead", "lead", "melody", melodyStyle, volume: 0.55, pan: 0.15, delay: 0.2),
                    t("Drums", "drums808", "drums", "fourOnFloor", volume: 0.65)]
        case .ambient:
            return [t("Bass", "subBass", "bass", "sustained", volume: 0.6),
                    t("Chords", "pad", "chords", "pad", volume: 0.7, reverb: 0.6),
                    t("Arp", "bell", "arpeggio", rng.pick(["up", "random"])!, rate: 1, volume: 0.35, pan: 0.3, reverb: 0.6, delay: 0.35),
                    t("Lead", "softLead", "melody", "sparse", volume: 0.5, pan: -0.1, reverb: 0.5, delay: 0.25),
                    t("Drums", "drums", "drums", "sparse", volume: 0.4)]
        case .orchestral:
            return [t("Bass", "strings", "bass", "sustained", volume: 0.7, octave: 2),
                    t("Chords", "strings", "chords", rng.pick(["block", "pad"])!, volume: 0.65, pan: -0.15),
                    t("Arp", "pluck", "arpeggio", "upDown", rate: 0.5, volume: 0.35, pan: 0.3),
                    t("Lead", rng.pick(["strings", "softLead", "bell"])!, "melody", "lyrical", volume: 0.6, pan: 0.1, reverb: 0.45),
                    t("Drums", "drums", "drums", mood == .epic ? "march" : "halfTime", volume: 0.6)]
        case .lofi:
            return [t("Bass", "subBass", "bass", "root", rate: 2, volume: 0.7),
                    t("Chords", "keys", "chords", "block", rate: 2, volume: 0.65, pan: -0.15),
                    t("Lead", rng.pick(["bell", "softLead"])!, "melody", "sparse", volume: 0.5, pan: 0.2, reverb: 0.4, delay: 0.2),
                    t("Drums", "drums", "drums", "breakbeat", volume: 0.65)]
        case .dungeon:
            return [t("Bass", "subBass", "bass", "sustained", volume: 0.7),
                    t("Chords", rng.pick(["organ", "pad"])!, "chords", "pad", volume: 0.55),
                    t("Arp", "pluck", "arpeggio", "random", rate: 1, volume: 0.3, pan: 0.3, reverb: 0.5),
                    t("Lead", rng.pick(["bell", "softLead"])!, "melody", "sparse", volume: 0.5, pan: -0.15, reverb: 0.5),
                    t("Drums", "drums", "drums", "sparse", volume: 0.5)]
        case .battle:
            return [t("Bass", "bass", "bass", "octave", volume: 0.75),
                    t("Chords", "strings", "chords", "stabs", rate: 0.5, volume: 0.55, pan: -0.2),
                    t("Arp", "pluck", "arpeggio", "upDown", rate: 0.25, volume: 0.35, pan: 0.3),
                    t("Lead", "lead", "melody", "busy", volume: 0.6, pan: 0.1, delay: 0.1),
                    t("Drums", "drums", "drums", rng.pick(["breakbeat", "rock", "march"])!, volume: 0.85)]
        }
    }

    static func master(genre: MusicGenre) -> MusicMaster {
        switch genre {
        case .ambient: MusicMaster(reverbSize: 0.9, reverbMix: 0.4, delayMix: 0.35)
        case .orchestral, .dungeon: MusicMaster(reverbSize: 0.8, reverbMix: 0.35)
        case .chiptune: MusicMaster(reverbSize: 0.3, reverbMix: 0.1, delayMix: 0.2)
        case .lofi: MusicMaster(reverbSize: 0.5, reverbMix: 0.25, delayMix: 0.2)
        default: MusicMaster()
        }
    }

    // MARK: Helpers

    /// Writes a melody into `section`'s explicit notes for `track` (replacing its notes and its
    /// pattern there). Deterministic per seed.
    public static func fillMelody(_ build: MusicBuild, section name: String, track trackName: String, style: String? = nil,
                                  density: Float = 0.5, seed: Int) -> MusicBuild {
        guard let index = build.sections.firstIndex(where: { $0.name == name }), let track = build.track(named: trackName) else { return build }
        var build = build
        let section = build.sections[index]
        let key = build.key(of: section)
        let octave = track.pattern.octave ?? track.defaultOctave
        let melody = MusicMelody.generate(build: build, section: section, octave: octave,
                                          style: style ?? track.pattern.style ?? "lyrical", density: density, seed: seed)
        let notes = melody.map { n in
            MusicNote(pitch: MusicPitch.name(n.midi, flats: key.prefersFlats), start: (n.start * 1000).rounded() / 1000,
                      length: (n.length * 1000).rounded() / 1000, velocity: (n.velocity * 100).rounded() / 100)
        }
        var tracks = section.tracks ?? [:]
        var settings = tracks[trackName] ?? MusicSectionTrack()
        settings.notes = notes
        settings.replace = true
        tracks[trackName] = settings
        build.sections[index].tracks = tracks
        return build
    }

    /// Chords that could follow `progression` in `key` (best first): common functional moves,
    /// plus a borrowed chord for color.
    public static func suggestChords(after progression: String, in key: MusicKey, count: Int = 5) -> [MusicChordSuggestion] {
        let tokens = MusicChord.tokens(of: progression)
        let last = tokens.last.flatMap { try? MusicChord.parse($0, in: key) }
        let minor = key.scale.isMinor
        // Scale degree (0-based semitones above the key) of the last chord's root.
        let lastDegree = last.map { (($0.root - key.root) % 12 + 12) % 12 }
        var options: [(String, String)] = []
        if !minor {
            switch lastDegree {
            case nil: options = [("I", "start on the tonic"), ("vi", "start on the relative minor"), ("IV", "start away from home")]
            case 0?: options = [("IV", "move to the subdominant"), ("V", "move to the dominant"), ("vi", "the relative minor, a softer step"), ("ii", "pre-dominant, leads to V"), ("iii", "a gentle step up")]
            case 2?: options = [("V", "ii to V: the classic pre-dominant move"), ("V7", "ii to V7, stronger pull home"), ("vii°", "another dominant-function chord")]
            case 4?: options = [("vi", "iii to vi: falling fifths"), ("IV", "iii to IV, a step up"), ("ii", "keeps falling toward V")]
            case 5?: options = [("V", "IV to V: builds tension"), ("I", "IV to I: the plagal 'amen' cadence"), ("ii", "IV to ii, a softer pre-dominant"), ("iv", "borrowed minor iv: bittersweet")]
            case 7?: options = [("I", "V to I: the authentic cadence, home"), ("vi", "V to vi: the deceptive cadence"), ("IV", "V to IV: rock-style retreat")]
            case 9?: options = [("IV", "vi to IV: the pop progression"), ("ii", "vi to ii: falling fifths"), ("V", "vi to V, back toward home")]
            case 10?: options = [("I", "bVII to I: the 'mixolydian' rock cadence"), ("IV", "bVII to IV: a plagal chain")]
            case 8?: options = [("bVII", "bVI to bVII: the epic rise"), ("V", "bVI to V: dark approach home")]
            default: options = [("I", "back to the tonic"), ("V", "toward the dominant")]
            }
            options.append(("bVII", "borrowed from the parallel minor: a bright-but-bold color"))
        } else {
            switch lastDegree {
            case nil: options = [("i", "start on the tonic"), ("VI", "start on the submediant"), ("iv", "start away from home")]
            case 0?: options = [("VI", "i to VI: the epic minor move"), ("iv", "the minor subdominant"), ("VII", "a step down, natural minor color"), ("III", "the relative major"), ("V", "the harmonic-minor dominant")]
            case 3?: options = [("VII", "III to VII: falling fourths"), ("VI", "III to VI"), ("iv", "toward the pre-dominant")]
            case 5?: options = [("V", "iv to V: strong pull home"), ("i", "iv to i: minor plagal"), ("VII", "iv to VII")]
            case 7?: options = [("i", "V to i: the authentic minor cadence"), ("VI", "V to VI: the deceptive cadence")]
            case 8?: options = [("VII", "VI to VII: the epic rise"), ("V", "VI to V: dark approach home"), ("III", "VI to III, falling fifths"), ("iv", "VI to iv")]
            case 10?: options = [("i", "VII to i: the aeolian cadence"), ("III", "VII to III: falling fifths"), ("VI", "VII to VI: rock descent")]
            case 1?: options = [("i", "bII to i: the phrygian resolution"), ("V", "bII to V: the Neapolitan approach")]
            default: options = [("i", "back to the tonic"), ("V", "toward the dominant")]
            }
            options.append(("V7/iv", "a secondary dominant pulling to iv"))
        }
        return options.prefix(max(count, 1)).compactMap { symbol, reason in
            guard let chord = try? MusicChord.parse(symbol, in: key) else { return nil }
            return MusicChordSuggestion(chord: symbol, notes: chord.noteNames(flats: key.prefersFlats).joined(separator: " "), reason: reason)
        }
    }

    /// `track` with a new instrument and pattern style for its role, chosen by `seed`.
    public static func randomized(_ track: MusicTrack, seed: Int) -> MusicTrack {
        var rng = SFXRandom(seed: UInt64(bitPattern: Int64(seed)) &+ 0xBEEF)
        var t = track
        let kind = track.pattern.kind
        if let instrument = rng.pick(MusicInstruments.choices(for: kind)) { t.instrument = instrument }
        if kind == "drums" { t.instrument = rng.pick(MusicDrumKit.allCases.map(\.rawValue))! }
        if let styles = MusicPattern.styles[kind], let style = rng.pick(styles) { t.pattern.style = style }
        switch kind {
        case "arpeggio": t.pattern.rate = rng.pick([0.25, 0.5, 0.5, 1])
        case "chords": t.pattern.rate = rng.pick([Float?.none, 1, 2]) ?? nil
        case "melody": t.pattern.density = (rng.float(in: 0.3...0.8) * 100).rounded() / 100
        default: break
        }
        t.pattern.seed = seed
        t.synth = nil
        return t
    }

    /// `track`'s sound nudged by up to `amount` (0...1) of each setting, and its pattern's
    /// rate or style varied a little. Deterministic per seed.
    public static func mutated(_ track: MusicTrack, amount: Float = 0.2, seed: Int) -> MusicTrack {
        var rng = SFXRandom(seed: UInt64(bitPattern: Int64(seed)) &+ 0xF00D)
        let a = min(max(amount, 0), 1)
        var t = track
        if !track.isDrums {
            let base = (track.synth ?? MusicSynthTweaks()).applied(to: MusicSynth.preset(named: track.instrument) ?? MusicInstruments.lead.synth)
            var tweaks = track.synth ?? MusicSynthTweaks()
            func jitter(_ v: Float, floor: Float) -> Float { ((v + rng.float(in: -1...1) * a * max(abs(v), floor)) * 1000).rounded() / 1000 }
            tweaks.attack = max(jitter(base.attack, floor: 0.01), 0.001)
            tweaks.decay = max(jitter(base.decay, floor: 0.05), 0.01)
            tweaks.release = max(jitter(base.release, floor: 0.05), 0.01)
            if base.cutoff > 0 { tweaks.cutoff = max(jitter(base.cutoff, floor: 200), 80) }
            tweaks.detune = jitter(base.detune, floor: 4)
            if base.vibrato > 0 { tweaks.vibrato = max(jitter(base.vibrato, floor: 0.05), 0) }
            if base.fm > 0 { tweaks.fm = max(jitter(base.fm, floor: 0.5), 0) }
            t.synth = tweaks
        }
        if let rate = track.pattern.rate, rng.chance(a) {
            t.pattern.rate = rng.chance(0.5) ? max(rate / 2, 0.125) : min(rate * 2, 4)
        }
        if rng.chance(a), let styles = MusicPattern.styles[track.pattern.kind], let style = rng.pick(styles), track.pattern.kind != "melody" {
            t.pattern.style = style
        }
        if track.pattern.kind == "melody" || track.pattern.kind == "arpeggio" { t.pattern.seed = seed }
        return t
    }

    /// The song with `track`'s explicit melody notes varied: about `amount` of the notes move a
    /// scale step (strong beats keep a chord tone). Deterministic per seed.
    public static func mutatedNotes(_ build: MusicBuild, track trackName: String, amount: Float = 0.2, seed: Int) -> MusicBuild {
        guard let track = build.track(named: trackName), !track.isDrums else { return build }
        var rng = SFXRandom(seed: UInt64(bitPattern: Int64(seed)) &+ 0xABCD)
        var build = build
        for i in build.sections.indices {
            let section = build.sections[i]
            guard var settings = section.tracks?[trackName], var notes = settings.notes, !notes.isEmpty else { continue }
            let key = build.key(of: section)
            for n in notes.indices where rng.chance(amount) {
                let note = notes[n]
                let midi: Int
                if let pitch = note.pitch, let m = MusicPitch.midi(pitch) { midi = m }
                else if let degree = note.degree { midi = key.midi(degree: degree, octave: note.octave ?? track.defaultOctave) }
                else { continue }
                let strong = MusicMelody.isStrong(note.start, bpb: build.beatsPerBar)
                var moved = key.step(midi, by: rng.chance(0.5) ? 1 : -1)
                if strong, let chord = build.chord(of: section, at: note.start) {
                    let tones = (midi - 7...midi + 7).filter { chord.contains($0) && key.contains($0) && $0 != midi }
                    moved = tones.min { abs($0 - midi) < abs($1 - midi) } ?? midi
                }
                notes[n].pitch = MusicPitch.name(moved, flats: key.prefersFlats)
                notes[n].degree = nil
                notes[n].octave = nil
            }
            settings.notes = notes
            build.sections[i].tracks?[trackName] = settings
        }
        return build
    }
}
