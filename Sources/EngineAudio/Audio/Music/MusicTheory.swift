#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Music theory for `.music` files (MusicBuild.swift): note names, scales and modes, keys, and
// chords written as Roman numerals. Pure functions, no audio.
//
// Pitches are MIDI note numbers: C4 (middle C) is 60, A4 (440 Hz) is 69. Pitch classes are
// 0...11 with C = 0.
//
// Roman numerals (`MusicChord.parse`):
// - The numeral's case sets the triad: `I` major, `i` minor. `°`/`o`/`dim` diminished,
//   `+`/`aug` augmented, `ø` half-diminished (a seventh chord).
// - With no accidental the root is that degree of the key's scale (in C minor `III` is E♭).
//   With `b` or `#` the root is that degree of the *major* scale on the key's root, moved by a
//   semitone (in any C key `bVII` is B♭ and `bIII` is E♭). Five- and six-note scales use the
//   major (pentatonic major) or natural minor (pentatonic minor, blues) scale for degrees.
// - Sevenths: `7` (a dominant seventh on a major numeral, minor seventh on a minor one,
//   diminished seventh on `°`), `maj7`/`M7`/`Δ7`, `ø7`; `9` adds a seventh and ninth, `maj9`;
//   `add9`, `add6`/`6add` (added sixth), `sus2`, `sus4`.
// - Inversions as figured bass: `6` first, `64` second (triads); `65`, `43`, `42` (sevenths). Or
//   name the bass: `/3`, `/5`, `/7` (the chord's third, fifth or seventh).
// - Secondary chords: `V/V`, `V7/ii`, `vii°/V`: the chord in the key of the numeral after `/`.
// - A length in beats after a colon: `IV:2`. `%` repeats the previous chord.

/// A scale or mode: the intervals of its notes above the root.
public enum MusicScale: String, Codable, CaseIterable, Sendable {
    case major, naturalMinor, harmonicMinor, melodicMinor, dorian, phrygian, lydian, mixolydian, locrian
    case pentatonicMajor, pentatonicMinor, blues

    /// Semitones above the root, ascending, starting with 0.
    public var intervals: [Int] {
        switch self {
        case .major: [0, 2, 4, 5, 7, 9, 11]
        case .naturalMinor: [0, 2, 3, 5, 7, 8, 10]
        case .harmonicMinor: [0, 2, 3, 5, 7, 8, 11]
        case .melodicMinor: [0, 2, 3, 5, 7, 9, 11]
        case .dorian: [0, 2, 3, 5, 7, 9, 10]
        case .phrygian: [0, 1, 3, 5, 7, 8, 10]
        case .lydian: [0, 2, 4, 6, 7, 9, 11]
        case .mixolydian: [0, 2, 4, 5, 7, 9, 10]
        case .locrian: [0, 1, 3, 5, 6, 8, 10]
        case .pentatonicMajor: [0, 2, 4, 7, 9]
        case .pentatonicMinor: [0, 3, 5, 7, 10]
        case .blues: [0, 3, 5, 6, 7, 10]
        }
    }

    /// The seven-note scale Roman numerals count degrees in.
    public var heptatonic: MusicScale {
        switch self {
        case .pentatonicMajor: .major
        case .pentatonicMinor, .blues: .naturalMinor
        default: self
        }
    }

    /// Whether the scale's third is minor.
    public var isMinor: Bool { heptatonic.intervals[2] == 3 }

    /// Reads a scale name, accepting common aliases ("minor", "aeolian", "ionian", "pentatonic"…).
    public static func named(_ text: String) -> MusicScale? {
        let key = text.lowercased().filter { $0.isLetter }
        if let exact = allCases.first(where: { $0.rawValue.lowercased() == key }) { return exact }
        switch key {
        case "ionian": return .major
        case "minor", "aeolian", "naturalminor": return .naturalMinor
        case "harmonic": return .harmonicMinor
        case "melodic", "jazzminor": return .melodicMinor
        case "pentatonic", "majorpentatonic": return .pentatonicMajor
        case "minorpentatonic": return .pentatonicMinor
        case "minorblues", "bluesscale": return .blues
        default: return nil
        }
    }

    public init(from decoder: any Decoder) throws {
        let text = try decoder.singleValueContainer().decode(String.self)
        guard let scale = MusicScale.named(text) else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                    debugDescription: "unknown scale \"\(text)\" (one of \(MusicScale.allCases.map(\.rawValue).joined(separator: ", ")))"))
        }
        self = scale
    }
}

/// Note names, pitch classes and MIDI numbers.
public enum MusicPitch {
    static let sharpNames = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]
    static let flatNames = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"]

    /// The pitch class of a note name without octave ("C", "F#", "Bb", "e♭"); nil if unreadable.
    public static func pitchClass(_ name: String) -> Int? {
        var chars = Array(name.trimmingCharacters(in: .whitespaces))
        guard let first = chars.first, let letter = "CDEFGAB".firstIndex(of: Character(first.uppercased())) else { return nil }
        let base = [0, 2, 4, 5, 7, 9, 11][letter.utf16Offset(in: "CDEFGAB")]
        chars.removeFirst()
        var shift = 0
        for c in chars {
            switch c {
            case "#", "♯": shift += 1
            case "b", "♭": shift -= 1
            default: return nil
            }
        }
        return ((base + shift) % 12 + 12) % 12
    }

    /// The MIDI number of a note name with octave ("C4" = 60, "A4" = 69, "Bb2", "F#-1"); nil if unreadable.
    public static func midi(_ name: String) -> Int? {
        let text = name.trimmingCharacters(in: .whitespaces)
        guard let digitStart = text.firstIndex(where: { $0.isNumber || $0 == "-" }), digitStart != text.startIndex,
              let octave = Int(text[digitStart...]) else { return nil }
        let letters = String(text[..<digitStart])
        guard let pc = pitchClass(letters) else { return nil }
        // Octave from the letter, so "Cb4" is B3 and "B#3" is C4.
        let base = [0, 2, 4, 5, 7, 9, 11]["CDEFGAB".firstIndex(of: Character(letters.prefix(1).uppercased()))!.utf16Offset(in: "CDEFGAB")]
        let shift = pc - base
        let wrapped = shift > 6 ? shift - 12 : (shift < -6 ? shift + 12 : shift)
        return 12 * (octave + 1) + base + wrapped
    }

    /// "C4", "F#3" (sharps) or with `flats` "Gb3".
    public static func name(_ midi: Int, flats: Bool = false) -> String {
        let pc = ((midi % 12) + 12) % 12
        let octave = Int((Double(midi) / 12).rounded(.down)) - 1
        return (flats ? flatNames : sharpNames)[pc] + "\(octave)"
    }

    /// The name of a pitch class ("C", "F#" or with `flats` "Gb").
    public static func className(_ pc: Int, flats: Bool = false) -> String {
        (flats ? flatNames : sharpNames)[((pc % 12) + 12) % 12]
    }

    /// Hz of a MIDI note (A4 = 440).
    public static func frequency(_ midi: Float) -> Float { 440 * exp2((midi - 69) / 12) }
}

/// A key: a root pitch class and a scale.
public struct MusicKey: Equatable, Sendable {
    public var root: Int
    public var scale: MusicScale

    public init(root: Int, scale: MusicScale) {
        self.root = ((root % 12) + 12) % 12
        self.scale = scale
    }

    /// Whether to spell notes with flats (F, B♭, E♭… majors and their relative minors).
    public var prefersFlats: Bool {
        let major = scale.isMinor ? (root + 3) % 12 : root
        return [5, 10, 3, 8, 1, 6].contains(major)
    }

    /// The pitch classes of the scale.
    public var pitchClasses: [Int] { scale.intervals.map { (root + $0) % 12 } }

    public func contains(_ midi: Int) -> Bool { pitchClasses.contains(((midi % 12) + 12) % 12) }

    /// The MIDI note of scale degree `degree` (1 = the root; 8 the root an octave up in a
    /// seven-note scale; 0 and below go down) with degree 1 in `octave`.
    public func midi(degree: Int, octave: Int) -> Int {
        let n = scale.intervals.count
        let index = degree > 0 ? degree - 1 : degree  // 0 is the note below the root
        let wraps = Int((Double(index) / Double(n)).rounded(.down))
        let step = index - wraps * n
        return 12 * (octave + 1) + root + scale.intervals[step] + 12 * wraps
    }

    /// The nearest note of the scale to `midi` (ties go down).
    public func snapped(_ midi: Int) -> Int {
        if contains(midi) { return midi }
        for d in 1...6 {
            if contains(midi - d) { return midi - d }
            if contains(midi + d) { return midi + d }
        }
        return midi
    }

    /// The scale notes from `low` to `high` (MIDI), ascending.
    public func notes(from low: Int, to high: Int) -> [Int] {
        guard low <= high else { return [] }
        return (low...high).filter(contains)
    }

    /// Steps `midi` (snapped onto the scale first) by `steps` scale notes.
    public func step(_ midi: Int, by steps: Int) -> Int {
        var note = snapped(midi)
        var left = steps
        while left != 0 {
            note += left > 0 ? 1 : -1
            while !contains(note) { note += left > 0 ? 1 : -1 }
            left += left > 0 ? -1 : 1
        }
        return note
    }

    /// "C major", "A naturalMinor".
    public var name: String { MusicPitch.className(root, flats: prefersFlats) + " " + scale.rawValue }
}

/// A chord: a root pitch class and the intervals above it, with the note in the bass.
public struct MusicChord: Equatable, Sendable {
    /// What was written ("V7/ii").
    public var symbol: String
    public var root: Int
    /// Semitones above the root, ascending from 0 (and the 9th as 14).
    public var intervals: [Int]
    /// Which of `intervals` is in the bass (0: root position).
    public var bassIndex: Int
    /// Length in beats (nil: the default, one bar).
    public var beats: Float?

    public init(symbol: String = "", root: Int, intervals: [Int], bassIndex: Int = 0, beats: Float? = nil) {
        self.symbol = symbol
        self.root = ((root % 12) + 12) % 12
        self.intervals = intervals
        self.bassIndex = min(max(bassIndex, 0), max(intervals.count - 1, 0))
        self.beats = beats
    }

    /// The chord's pitch classes, root first.
    public var pitchClasses: [Int] { intervals.map { (root + $0) % 12 } }

    /// The pitch class in the bass.
    public var bass: Int { (root + intervals[bassIndex]) % 12 }

    /// The fifth's pitch class (or the root's when the chord has no fifth).
    public var fifth: Int { (root + (intervals.first { $0 == 7 || $0 == 6 || $0 == 8 } ?? 0)) % 12 }

    public func contains(_ midi: Int) -> Bool { pitchClasses.contains(((midi % 12) + 12) % 12) }

    /// Note names ("C", "E", "G").
    public func noteNames(flats: Bool = false) -> [String] { pitchClasses.map { MusicPitch.className($0, flats: flats) } }

    /// The bass note in `octave` (C`octave` ... B`octave`).
    public func bassMidi(octave: Int) -> Int { 12 * (octave + 1) + bass }

    /// The chord as MIDI notes in close position, bass first, starting at or above `low`.
    public func closeVoicing(from low: Int) -> [Int] {
        var notes: [Int] = []
        let order = (0..<intervals.count).map { intervals[($0 + bassIndex) % intervals.count] % 12 }
        var current = low
        for pcOffset in order {
            let pc = (root + pcOffset) % 12
            var n = current
            while ((n % 12) + 12) % 12 != pc { n += 1 }
            notes.append(n)
            current = n + 1
        }
        return notes
    }

    /// A voicing of the chord near `previous` (smallest total movement) with its notes between
    /// `low` and `low + 19`. Every pitch class appears once; the bass note isn't forced.
    public func voiceLed(from previous: [Int]?, around low: Int) -> [Int] {
        let pcs = intervals.count > 4 ? Array(pitchClasses.prefix(1) + pitchClasses.suffix(3)) : pitchClasses
        var candidates: [[Int]] = []
        for rotation in 0..<pcs.count {
            for base in [low - 2, low, low + 3, low + 5] {
                var notes: [Int] = []
                var current = base
                for i in 0..<pcs.count {
                    let pc = pcs[(i + rotation) % pcs.count]
                    var n = current
                    while ((n % 12) + 12) % 12 != pc { n += 1 }
                    notes.append(n)
                    current = n + 1
                }
                if let top = notes.last, top <= low + 19, notes[0] >= low - 4 { candidates.append(notes) }
            }
        }
        guard !candidates.isEmpty else { return closeVoicing(from: low) }
        guard let previous, !previous.isEmpty else {
            return candidates.min { abs($0[0] - low - 2) < abs($1[0] - low - 2) }!
        }
        func cost(_ v: [Int]) -> Int {
            let center = previous.reduce(0, +) / previous.count
            var total = abs(v.reduce(0, +) / v.count - center) * 2
            for n in v { total += previous.map { abs($0 - n) }.min() ?? 0 }
            return total
        }
        return candidates.min { cost($0) < cost($1) }!
    }

    // MARK: Parsing Roman numerals

    /// Reads one progression token (`ii7`, `V/V`, `bVII:2`, `I64`) in `key`. Throws a readable error.
    public static func parse(_ token: String, in key: MusicKey) throws -> MusicChord {
        var text = token.trimmingCharacters(in: .whitespaces)
        var beats: Float?
        if let colon = text.firstIndex(of: ":") {
            guard let b = Float(text[text.index(after: colon)...]), b > 0 else {
                throw MusicTheoryError("\"\(token)\": the length after ':' must be a positive number of beats")
            }
            beats = b
            text = String(text[..<colon])
        }
        // Secondary: the part after the last "/" that is a numeral.
        var target: (root: Int, minor: Bool)?
        if let slash = text.lastIndex(of: "/") {
            let after = String(text[text.index(after: slash)...])
            if !after.isEmpty, after.allSatisfy({ "#b♯♭IViv".contains($0) }) {
                let targetChord = try parse(after, in: key)
                guard !after.contains(where: { "°ø+".contains($0) }) else {
                    throw MusicTheoryError("\"\(token)\": can't tonicize a diminished or augmented chord")
                }
                target = (targetChord.root, targetChord.intervals.count > 1 && targetChord.intervals[1] == 3)
                text = String(text[..<slash])
            }
        }
        let local = target.map { MusicKey(root: $0.root, scale: $0.minor ? .harmonicMinor : .major) } ?? key
        var chord = try parseSimple(text, in: local, token: token)
        chord.symbol = token.trimmingCharacters(in: .whitespaces)
        chord.beats = beats
        return chord
    }

    private static let numerals = ["vii", "iii", "vi", "iv", "ii", "v", "i"]
    private static let numeralDegrees = ["i": 1, "ii": 2, "iii": 3, "iv": 4, "v": 5, "vi": 6, "vii": 7]

    private static func parseSimple(_ text: String, in key: MusicKey, token: String) throws -> MusicChord {
        var rest = Substring(text)
        var accidental = 0
        var hasAccidental = false
        while let c = rest.first, "b#♭♯".contains(c) {
            accidental += (c == "#" || c == "♯") ? 1 : -1
            hasAccidental = true
            rest = rest.dropFirst()
        }
        guard let numeral = numerals.first(where: { rest.lowercased().hasPrefix($0) }) else {
            throw MusicTheoryError("\"\(token)\" isn't a Roman numeral chord (I, ii, V7, bVII, V/V…)")
        }
        let written = rest.prefix(numeral.count)
        let upper = written.allSatisfy { $0.isUppercase }
        let lower = written.allSatisfy { $0.isLowercase }
        guard upper || lower else { throw MusicTheoryError("\"\(token)\": write the numeral all upper case (major) or all lower case (minor)") }
        rest = rest.dropFirst(numeral.count)
        let degree = numeralDegrees[numeral]!
        let root: Int
        if hasAccidental {
            root = key.root + MusicScale.major.intervals[degree - 1] + accidental
        } else {
            root = key.root + key.scale.heptatonic.intervals[degree - 1]
        }
        // Quality and extensions.
        var suffix = String(rest)
        var quality = upper ? "major" : "minor"
        func take(_ options: [String]) -> Bool {
            for o in options where suffix.hasPrefix(o) {
                suffix.removeFirst(o.count)
                return true
            }
            return false
        }
        if take(["°", "o", "dim"]) { quality = "dim" }
        else if take(["ø", "h"]) { quality = "halfdim" }
        else if take(["+", "aug"]) { quality = "aug" }
        var third = quality == "major" || quality == "aug" ? 4 : 3
        var fifth = quality == "dim" || quality == "halfdim" ? 6 : (quality == "aug" ? 8 : 7)
        var seventh: Int?
        var ninth = false
        var add: [Int] = []
        var bassIndex = 0
        var guardCount = 0
        while !suffix.isEmpty {
            guardCount += 1
            if guardCount > 12 { break }
            if take(["maj9", "M9", "Δ9"]) { seventh = 11; ninth = true; continue }
            if take(["maj7", "M7", "Δ7", "Δ", "(maj7)"]) { seventh = 11; continue }
            if take(["add9", "add2"]) { add.append(14); continue }
            if take(["add6", "6add"]) { add.append(9); continue }
            if take(["sus2"]) { third = 2; continue }
            if take(["sus4", "sus"]) { third = 5; continue }
            if take(["65"]) { if seventh == nil { seventh = defaultSeventh(quality) }; bassIndex = 1; continue }
            if take(["43"]) { if seventh == nil { seventh = defaultSeventh(quality) }; bassIndex = 2; continue }
            if take(["42", "2"]) { if seventh == nil { seventh = defaultSeventh(quality) }; bassIndex = 3; continue }
            if take(["64"]) { bassIndex = 2; continue }
            if take(["9"]) { if seventh == nil { seventh = defaultSeventh(quality) }; ninth = true; continue }
            if take(["7"]) { if seventh == nil { seventh = defaultSeventh(quality) }; continue }
            if take(["6"]) { bassIndex = 1; continue }
            if take(["/3"]) { bassIndex = 1; continue }
            if take(["/5"]) { bassIndex = 2; continue }
            if take(["/7"]) {
                guard seventh != nil else { throw MusicTheoryError("\"\(token)\": /7 needs a seventh chord") }
                bassIndex = 3
                continue
            }
            throw MusicTheoryError("\"\(token)\": don't know \"\(suffix)\" (try 7, maj7, 9, sus4, add9, 6, 64, 65, 43, 42, /V)")
        }
        _ = fifth
        if quality == "halfdim" && seventh == nil { seventh = 10 }
        if quality == "dim" && seventh == 10 { quality = "halfdim" }
        fifth = quality == "dim" || quality == "halfdim" ? 6 : (quality == "aug" ? 8 : 7)
        var intervals = [0, third, fifth]
        if let seventh { intervals.append(seventh) }
        if ninth { intervals.append(14) }
        intervals += add
        // Inversions that name the seventh need one.
        return MusicChord(root: root, intervals: intervals, bassIndex: min(bassIndex, intervals.count - 1))
    }

    private static func defaultSeventh(_ quality: String) -> Int {
        switch quality {
        case "dim": 9  // diminished seventh
        case "halfdim": 10
        case "aug": 10
        case "major": 10  // dominant
        default: 10  // minor seventh
        }
    }

    /// Splits a progression ("I V vi IV", "| ii7 | V7 | Imaj7 |") into tokens; `%` repeats the previous chord.
    public static func tokens(of progression: String) -> [String] {
        let separators = CharacterSet.whitespacesAndNewlines.union(CharacterSet(charactersIn: "|,-"))
        var tokens = progression.components(separatedBy: separators).filter { !$0.isEmpty }
        for i in tokens.indices where tokens[i].hasPrefix("%") {
            let length = tokens[i].dropFirst()
            if i > 0 {
                let previous = tokens[i - 1].split(separator: ":").first.map(String.init) ?? tokens[i - 1]
                tokens[i] = previous + (length.isEmpty ? "" : String(length))
            }
        }
        return tokens
    }

    /// Reads a whole progression. Unreadable chords are skipped and reported in `problems`.
    public static func progression(_ text: String, in key: MusicKey) -> (chords: [MusicChord], problems: [String]) {
        var chords: [MusicChord] = []
        var problems: [String] = []
        for token in tokens(of: text) {
            do { chords.append(try parse(token, in: key)) } catch { problems.append("\(error)") }
        }
        return (chords, problems)
    }
}

/// A theory error with a readable message.
public struct MusicTheoryError: Error, CustomStringConvertible, Sendable {
    public var description: String
    public init(_ description: String) { self.description = description }
}
