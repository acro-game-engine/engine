#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// MIDI files (type 0 and 1) into `.music` songs. The first tempo, time signature and key
// signature set the song's (with no key signature the key is found from the notes); every
// track and channel with notes becomes a music track of explicit notes (channel 10 a drum track
// with drum names), with its instrument picked from the General MIDI program and its volume,
// pan and reverb from controllers 7, 10 and 91. Notes can be snapped to a grid and swing can be
// found and taken out (the song's swing puts it back). The song is cut into sections at its
// markers, or every N bars, and sections with identical notes are played again instead of
// copied. Each section gets a Roman-numeral progression guessed from its notes (best effort:
// the chords only label the section, since the imported tracks play notes, not patterns).
// Running status, system exclusive and unknown meta events, note-on with velocity 0, the sustain
// pedal and overlapping notes of the same pitch are handled; tempo and meter changes, pitch
// bends and other controllers are reported as warnings.

/// How a MIDI file is read into a song.
public struct MusicMIDIImportOptions: Codable, Equatable, Sendable {
    /// Snap note starts and lengths to this note value: 4, 8, 16 (default), 32, or 12 / 24 for
    /// triplets. 0 keeps the timing as played.
    public var quantize: Int?
    /// Section length in bars when the file has no markers (default 8).
    public var barsPerSection: Int?
    /// Cut sections at the file's markers (default true).
    public var useMarkers: Bool?
    /// Play a section again when its notes repeat an earlier one exactly (default true).
    public var mergeRepeats: Bool?
    /// Guess each section's chords as Roman numerals (default true; otherwise every section is "I").
    public var detectChords: Bool?
    /// Find swung eighths and store them straight with the song's swing (default true).
    public var detectSwing: Bool?

    public init(quantize: Int? = nil, barsPerSection: Int? = nil, useMarkers: Bool? = nil, mergeRepeats: Bool? = nil,
                detectChords: Bool? = nil, detectSwing: Bool? = nil) {
        self.quantize = quantize
        self.barsPerSection = barsPerSection
        self.useMarkers = useMarkers
        self.mergeRepeats = mergeRepeats
        self.detectChords = detectChords
        self.detectSwing = detectSwing
    }
}

public enum MusicMIDIImport {
    /// Reads `.mid` bytes into a song. Throws when the bytes aren't a MIDI file.
    public static func song(from data: Data, options: MusicMIDIImportOptions = MusicMIDIImportOptions()) throws -> (build: MusicBuild, warnings: [String]) {
        song(from: try MIDIFile.parse(data), options: options)
    }

    /// A played note, in ticks.
    struct TickNote {
        var start: Int
        var end: Int
        var midi: Int
        var velocity: Int
    }

    /// A note in beats from the song's start.
    struct BeatNote: Equatable {
        var start: Double
        var length: Double
        var midi: Int
        var velocity: Int
    }

    /// One track (or one channel of a track) with notes.
    struct Group {
        var name: String
        var channel: Int
        var instrument: String
        var volume: Float?
        var pan: Float?
        var reverb: Float?
        var notes: [BeatNote]
        var isDrums: Bool { channel == 9 }
    }

    public static func song(from file: MIDIFile, options: MusicMIDIImportOptions = MusicMIDIImportOptions()) -> (build: MusicBuild, warnings: [String]) {
        var warnings = file.warnings
        let tpq = file.effectiveTicksPerQuarter
        if file.smpte != nil { warnings.append("the file uses SMPTE timing (seconds, not beats): read at 120 BPM") }
        if file.format == 2 { warnings.append("format 2 (separate patterns): the tracks are read as if they play together") }

        // Song-wide events, from every track.
        var tempos: [(tick: Int, us: Int)] = []
        var meters: [(tick: Int, n: Int, d: Int)] = []
        var keys: [(tick: Int, sharps: Int, minor: Bool)] = []
        var markers: [(tick: Int, text: String)] = []
        var acro: [(tick: Int, track: Int, key: String, value: String)] = []
        var sysexCount = 0
        for (t, track) in file.tracks.enumerated() {
            for event in track {
                if let us = event.tempoMicroseconds { tempos.append((event.tick, us)) }
                if let (n, d) = event.timeSignature { meters.append((event.tick, n, d)) }
                if let k = event.keySignature { keys.append((event.tick, k.sharps, k.minor)) }
                if case .sysex = event.kind { sysexCount += 1 }
                if case .meta(let type, _) = event.kind, let text = event.metaText {
                    if type == MIDIEvent.metaMarker || (type == MIDIEvent.metaCuePoint && file.tracks.count == 1) {
                        let name = text.trimmingCharacters(in: .whitespacesAndNewlines)
                        if !name.isEmpty { markers.append((event.tick, name)) }
                    } else if type == MIDIEvent.metaText, text.hasPrefix("acro:"), let eq = text.firstIndex(of: "=") {
                        acro.append((event.tick, t, String(text[text.index(text.startIndex, offsetBy: 5)..<eq]), String(text[text.index(after: eq)...])))
                    }
                }
            }
        }
        if sysexCount > 0 { warnings.append("\(sysexCount) system exclusive message\(sysexCount == 1 ? "" : "s") ignored") }
        tempos.sort { $0.tick < $1.tick }
        meters.sort { $0.tick < $1.tick }
        keys.sort { $0.tick < $1.tick }
        markers.sort { $0.tick < $1.tick }

        // Tempo and meter: the first of each.
        let firstTempo = tempos.last { $0.tick == (tempos.first?.tick ?? 0) }?.us ?? 500_000
        let tempoChanges = tempos.filter { $0.tick > (tempos.first?.tick ?? 0) && abs($0.us - firstTempo) > firstTempo / 200 }
        var numerator = meters.first?.n ?? 4
        var denominator = meters.first?.d ?? 4
        if meters.contains(where: { $0.tick > (meters.first?.tick ?? 0) && ($0.n != numerator || $0.d != denominator) }) {
            let other = meters.first { $0.n != numerator || $0.d != denominator }.map { "\($0.n)/\($0.d)" } ?? ""
            warnings.append("time signature changes (to \(other)) aren't supported: the whole song is in \(numerator)/\(denominator)")
        }
        if ![2, 4, 8, 16].contains(denominator) {
            warnings.append("time signature \(numerator)/\(denominator) isn't supported; using \(numerator)/4")
            denominator = 4
        }
        if numerator < 1 || numerator > 16 {
            warnings.append("\(numerator) beats per bar isn't supported; using 4")
            numerator = 4
        }
        let ticksPerBeat = tpq * 4 / Double(denominator)
        var tempo = Float(60_000_000 / Double(firstTempo) * Double(denominator) / 4)
        if !tempoChanges.isEmpty {
            let bpms = tempoChanges.map { Int((60_000_000 / Double($0.us) * Double(denominator) / 4).rounded()) }
            warnings.append("\(tempoChanges.count) tempo change\(tempoChanges.count == 1 ? "" : "s") (\(bpms.min() ?? 0)-\(bpms.max() ?? 0) BPM) "
                            + "aren't supported: the whole song plays at \(Int(tempo.rounded())) BPM, so later parts drift from the original's timing")
        }
        if tempo < 30 || tempo > 300 {
            warnings.append("tempo \(Int(tempo)) BPM is outside 30...300; clamped")
            tempo = min(max(tempo, 30), 300)
        }
        let beatsPerBar = numerator

        // Notes per track and channel.
        var groups: [Group] = []
        var pitchBends = 0, pressure = 0, strayOffs = 0, unclosed = 0
        for (t, track) in file.tracks.enumerated() {
            var trackName: String?
            var instrumentName: String?
            var acroInstrument: String?
            var programs: [Int: Int] = [:]
            var controllers: [Int: [Int: Int]] = [:]  // channel -> controller -> first value
            var open: [Int: [Int: [(Int, Int)]]] = [:]  // channel -> pitch -> [(start, velocity)] (oldest first)
            var held: [Int: [Int: [(Int, Int)]]] = [:]  // released while the sustain pedal is down
            var pedal: [Int: Bool] = [:]
            var notes: [Int: [TickNote]] = [:]
            var lastTick = 0
            func finish(_ channel: Int, _ pitch: Int, _ start: (Int, Int), at tick: Int) {
                notes[channel, default: []].append(TickNote(start: start.0, end: max(tick, start.0 + 1), midi: pitch, velocity: start.1))
            }
            for event in track {
                lastTick = max(lastTick, event.tick)
                switch event.kind {
                case .meta(let type, _):
                    if type == MIDIEvent.metaTrackName, trackName == nil { trackName = event.metaText }
                    if type == MIDIEvent.metaInstrumentName, instrumentName == nil { instrumentName = event.metaText }
                    if type == MIDIEvent.metaText, let text = event.metaText, text.hasPrefix("acro:instrument=") {
                        acroInstrument = String(text.dropFirst("acro:instrument=".count))
                    }
                case .programChange(let c, let p):
                    if notes[c] == nil && open[c] == nil { programs[c] = p } else if programs[c] == nil { programs[c] = p }
                case .controlChange(let c, let cc, let v):
                    if cc == 64 {
                        let down = v >= 64
                        if !down, pedal[c] == true {
                            for (pitch, starts) in held[c] ?? [:] { for s in starts { finish(c, pitch, s, at: event.tick) } }
                            held[c] = [:]
                        }
                        pedal[c] = down
                    } else if controllers[c]?[cc] == nil {
                        controllers[c, default: [:]][cc] = v
                    }
                case .noteOn(let c, let n, let v):
                    // A key struck again while the pedal holds it ends the held note.
                    if let starts = held[c]?[n], !starts.isEmpty {
                        for s in starts { finish(c, n, s, at: event.tick) }
                        held[c]?[n] = nil
                    }
                    open[c, default: [:]][n, default: []].append((event.tick, v))
                case .noteOff(let c, let n, _):
                    guard var starts = open[c]?[n], !starts.isEmpty else { strayOffs += 1; continue }
                    let s = starts.removeFirst()
                    open[c]?[n] = starts
                    if pedal[c] == true { held[c, default: [:]][n, default: []].append(s) } else { finish(c, n, s, at: event.tick) }
                case .pitchBend: pitchBends += 1
                case .polyPressure, .channelPressure: pressure += 1
                case .sysex: break
                }
            }
            for (c, pitches) in open { for (n, starts) in pitches { for s in starts { unclosed += 1; finish(c, n, s, at: max(lastTick, s.0 + Int(tpq))) } } }
            for (c, pitches) in held { for (n, starts) in pitches { for s in starts { finish(c, n, s, at: lastTick) } } }
            let channels = notes.keys.sorted()
            for c in channels {
                guard let tickNotes = notes[c], !tickNotes.isEmpty else { continue }
                // The program in force for the channel: this track's, else one from another track (type 0 / conductor).
                let program = programs[c] ?? file.tracks.lazy.flatMap { $0 }.compactMap { e -> Int? in
                    if case .programChange(let pc, let p) = e.kind, pc == c { return p }
                    return nil
                }.first ?? 0
                var instrument: String
                if let acroInstrument, MusicInstruments.names.contains(acroInstrument), (c == 9) == (MusicDrumKit(rawValue: acroInstrument) != nil) {
                    instrument = acroInstrument
                } else if c == 9 {
                    instrument = program == 25 ? MusicDrumKit.drums808.rawValue : MusicDrumKit.drums.rawValue
                } else {
                    instrument = MusicMIDIPrograms.instrument(for: program).rawValue
                }
                var name = trackName?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                if name.isEmpty { name = instrumentName?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "" }
                if name.isEmpty { name = c == 9 ? "Drums" : "Track \(t + 1)" }
                if channels.count > 1 { name += " ch\(c + 1)" }
                let ccs = controllers[c] ?? [:]
                let beatNotes = tickNotes.map {
                    BeatNote(start: Double($0.start) / ticksPerBeat, length: Double($0.end - $0.start) / ticksPerBeat, midi: $0.midi, velocity: $0.velocity)
                }
                groups.append(Group(name: name, channel: c, instrument: instrument,
                                    volume: ccs[7].map { (Float($0) / 127 * 100).rounded() / 100 },
                                    pan: ccs[10].map { (max(Float($0 - 64) / 63, -1) * 100).rounded() / 100 },
                                    reverb: ccs[91].map { (Float($0) / 127 * 100).rounded() / 100 }, notes: beatNotes.sorted { ($0.start, $0.midi) < ($1.start, $1.midi) }))
            }
        }
        if pitchBends > 0 { warnings.append("\(pitchBends) pitch bend\(pitchBends == 1 ? "" : "s") ignored") }
        if pressure > 0 { warnings.append("\(pressure) aftertouch message\(pressure == 1 ? "" : "s") ignored") }
        if strayOffs > 0 { warnings.append("\(strayOffs) note-off\(strayOffs == 1 ? "" : "s") without a note playing ignored") }
        if unclosed > 0 { warnings.append("\(unclosed) note\(unclosed == 1 ? "" : "s") never ended; ended at the end of the track") }
        if groups.isEmpty { warnings.append("the file has no notes") }

        // Swing: off-beat eighths played late by a steady amount.
        var swing: Float?
        if let text = acro.first(where: { $0.key == "swing" })?.value, let value = Float(text) {
            swing = min(max(value, 0), 1)
        } else if options.detectSwing ?? true, (options.quantize ?? 16) != 0 {
            swing = detectSwing(groups.flatMap(\.notes).map(\.start))
        }
        if let swing, swing > 0 {
            let shift = Double(swing) / 6
            for g in groups.indices {
                for n in groups[g].notes.indices {
                    let start = groups[g].notes[n].start
                    let frac = start - start.rounded(.down)
                    if abs(frac - (0.5 + shift)) < 0.06 { groups[g].notes[n].start -= shift }
                }
            }
        }

        // Quantize, then clean up overlaps and doubled notes.
        let quantize = options.quantize ?? 16
        let grid: Double? = quantize > 0 ? Double(denominator) / Double(quantize) : nil
        for g in groups.indices {
            var notes = groups[g].notes.map { n -> BeatNote in
                var n = n
                if let grid {
                    n.start = (n.start / grid).rounded() * grid
                    n.length = max((n.length / grid).rounded() * grid, grid)
                } else {
                    n.start = (n.start * 960).rounded() / 960
                    n.length = max((n.length * 960).rounded() / 960, 1.0 / 960)
                }
                n.start = max(n.start, 0)
                return n
            }
            notes.sort { ($0.start, $0.midi, -$0.length) < ($1.start, $1.midi, -$1.length) }
            var cleaned: [BeatNote] = []
            var lastOfPitch: [Int: Int] = [:]
            for n in notes {
                if let i = lastOfPitch[n.midi] {
                    if abs(cleaned[i].start - n.start) < 1e-6 {
                        cleaned[i].velocity = max(cleaned[i].velocity, n.velocity)
                        continue  // the same note twice
                    }
                    if cleaned[i].start + cleaned[i].length > n.start { cleaned[i].length = n.start - cleaned[i].start }
                }
                lastOfPitch[n.midi] = cleaned.count
                cleaned.append(n)
            }
            groups[g].notes = cleaned
        }

        // Key: the round-trip text, else the first key signature, else from the notes.
        let pitched = groups.filter { !$0.isDrums }.flatMap(\.notes)
        let key: MusicKey
        if let text = acro.first(where: { $0.key == "key" })?.value, let parsed = parseKey(text) {
            key = parsed
        } else if let first = keys.first {
            key = MusicKey.fromMIDI(sharps: first.sharps, minor: first.minor)
        } else if !pitched.isEmpty {
            key = detectKey(pitched)
            warnings.append("no key signature: \(key.name) was found from the notes")
        } else {
            key = MusicKey(root: 0, scale: .major)
        }

        // Sections: at markers, or every N bars.
        let lastStart = groups.flatMap(\.notes).map(\.start).max() ?? 0
        // The bar of the last note, or the last whole bar before the tracks end (a closing rest).
        let endBeats = Double(file.trackEnds.max() ?? 0) / ticksPerBeat
        let totalBars = max(Int((lastStart / Double(beatsPerBar)).rounded(.down)) + 1,
                            Int((endBeats / Double(beatsPerBar) + 0.01).rounded(.down)), 1)
        var boundaries: [(bar: Int, name: String?)] = []
        if options.useMarkers ?? true, !markers.isEmpty {
            for marker in markers {
                let bar = Int((Double(marker.tick) / ticksPerBeat / Double(beatsPerBar)).rounded())
                guard bar < totalBars else { continue }
                if let i = boundaries.firstIndex(where: { $0.bar == bar }) { boundaries[i].name = marker.text } else { boundaries.append((bar, marker.text)) }
            }
            if !boundaries.contains(where: { $0.bar == 0 }) { boundaries.append((0, nil)) }
            boundaries.sort { $0.bar < $1.bar }
        } else {
            let n = max(options.barsPerSection ?? 8, 1)
            boundaries = stride(from: 0, to: totalBars, by: n).map { ($0, nil) }
        }
        // Section headers written by the exporter (progression, chord lengths, key), by tick.
        var headers: [Int: MusicSection] = [:]
        for entry in acro where entry.key == "section" {
            if let section = try? JSONDecoder().decode(MusicSection.self, from: Data(entry.value.utf8)) {
                headers[Int((Double(entry.tick) / ticksPerBeat / Double(beatsPerBar)).rounded())] = section
            }
        }

        var tracks: [MusicTrack] = []
        var trackNames: [String] = []
        for group in groups {
            var name = group.name
            var n = 2
            while trackNames.contains(name) { name = group.name + " \(n)"; n += 1 }
            trackNames.append(name)
            tracks.append(MusicTrack(name: name, instrument: group.instrument, pattern: MusicPattern(kind: "none"), volume: group.volume,
                                     pan: group.pan.flatMap { abs($0) < 0.01 ? nil : $0 }, reverb: group.reverb))
        }
        var sections: [MusicSection] = []
        var arrangement: [String] = []
        var outOfRange = 0
        let merge = options.mergeRepeats ?? true
        for (i, boundary) in boundaries.enumerated() {
            let endBar = i + 1 < boundaries.count ? boundaries[i + 1].bar : totalBars
            let bars = endBar - boundary.bar
            guard bars > 0 else { continue }
            let from = Double(boundary.bar * beatsPerBar), to = Double(endBar * beatsPerBar)
            // (The exporter writes a section's header once; later entries find it by their marker.)
            let header = headers[boundary.bar] ?? boundary.name.flatMap { name in headers.values.first { $0.name == name } }
            var sectionKey = key
            if let header {
                sectionKey = MusicKey(root: header.key.flatMap(MusicPitch.pitchClass) ?? key.root, scale: header.scale ?? key.scale)
            } else if let change = keys.last(where: { Double($0.tick) / ticksPerBeat <= from + 1e-6 }), keys.count > 1 {
                sectionKey = MusicKey.fromMIDI(sharps: change.sharps, minor: change.minor)
            }
            var parts: [String: MusicSectionTrack] = [:]
            var sectionNotes: [BeatNote] = []
            for (g, group) in groups.enumerated() {
                var notes: [MusicNote] = []
                for n in group.notes where n.start >= from - 1e-9 && n.start < to - 1e-9 {
                    let start = Float(n.start - from)
                    let velocity = (Float(n.velocity) / 127 * 100).rounded() / 100
                    if group.isDrums {
                        notes.append(MusicNote(pitch: MusicDrum.fromMIDI(n.midi).rawValue, start: start, velocity: velocity))
                    } else {
                        var midi = n.midi
                        if midi < 21 || midi > 108 {
                            outOfRange += 1
                            while midi < 21 { midi += 12 }
                            while midi > 108 { midi -= 12 }
                        }
                        notes.append(MusicNote(pitch: MusicPitch.name(midi, flats: sectionKey.prefersFlats), start: start,
                                               length: Float((n.length * 10000).rounded() / 10000), velocity: velocity))
                        sectionNotes.append(BeatNote(start: n.start - from, length: n.length, midi: midi, velocity: n.velocity))
                    }
                }
                if !notes.isEmpty { parts[tracks[g].name] = MusicSectionTrack(notes: notes) }
            }
            // A repeat of an earlier section plays that one again.
            if merge, let same = sections.first(where: { $0.bars == bars && ($0.tracks ?? [:]) == parts
                                                        && (header == nil || $0.progression == header?.progression) }) {
                arrangement.append(same.name)
                continue
            }
            var base = header?.name ?? boundary.name ?? "part\(sections.count + 1)"
            base = base.replacingOccurrences(of: ",", with: " ")
            var name = base
            var n = 2
            while sections.contains(where: { $0.name == name }) { name = base + "\(n)"; n += 1 }
            var progression = sectionKey.scale.isMinor ? "i" : "I"
            var chordBeats: Float?
            if let header {
                progression = header.progression
                chordBeats = header.chordBeats
            } else if options.detectChords ?? true {
                (progression, chordBeats) = detectProgression(sectionNotes, bars: bars, beatsPerBar: beatsPerBar, key: sectionKey)
            }
            let keyChanged = sectionKey != key
            sections.append(MusicSection(name: name, bars: bars, progression: progression, chordBeats: chordBeats,
                                         key: keyChanged ? MusicPitch.className(sectionKey.root, flats: sectionKey.prefersFlats) : nil,
                                         scale: keyChanged ? sectionKey.scale : nil, tracks: parts.isEmpty ? nil : parts))
            arrangement.append(name)
        }
        if outOfRange > 0 { warnings.append("\(outOfRange) note\(outOfRange == 1 ? "" : "s") outside A0...C8 moved by octaves into range") }
        if sections.isEmpty { sections = [MusicSection(name: "part1", bars: 1, progression: key.scale.isMinor ? "i" : "I")]; arrangement = ["part1"] }

        var build = MusicBuild(key: MusicPitch.className(key.root, flats: key.prefersFlats), scale: key.scale, tempo: (tempo * 100).rounded() / 100,
                               timeSignature: [numerator, denominator], swing: swing.flatMap { $0 > 0 ? $0 : nil }, sections: sections,
                               arrangement: arrangement, tracks: tracks)
        if arrangement == sections.map(\.name) { build.arrangement = [] }
        if build.duration > MusicBuild.maxDuration {
            warnings.append("the song is \(Int(build.duration)) s long; only the first \(Int(MusicBuild.maxDuration)) s play")
        }
        return (build, warnings)
    }

    // MARK: Analysis

    /// "D dorian", "F# naturalMinor".
    static func parseKey(_ text: String) -> MusicKey? {
        let parts = text.split(separator: " ")
        guard parts.count == 2, let root = MusicPitch.pitchClass(String(parts[0])), let scale = MusicScale.named(String(parts[1])) else { return nil }
        return MusicKey(root: root, scale: scale)
    }

    /// The swing amount (0...1) when most off-beat eighths land late by about the same amount; nil if straight.
    static func detectSwing(_ starts: [Double]) -> Float? {
        var late: [Double] = []
        var straight = 0
        for start in starts {
            let frac = start - start.rounded(.down)
            if frac >= 0.46 && frac < 0.53 { straight += 1 } else if frac >= 0.53 && frac <= 0.7 { late.append(frac) }
        }
        guard late.count >= 8, late.count >= 3 * straight else { return nil }
        late.sort()
        let median = late[late.count / 2]
        let swing = Float(((median - 0.5) * 6 * 20).rounded() / 20)
        return swing >= 0.1 ? min(swing, 1) : nil
    }

    /// The best-fitting major or minor key for the notes (Krumhansl-Kessler profiles against
    /// the duration-weighted pitch-class histogram).
    static func detectKey(_ notes: [BeatNote]) -> MusicKey {
        var histogram = [Double](repeating: 0, count: 12)
        for n in notes { histogram[n.midi % 12] += max(n.length, 0.1) }
        let major = [6.35, 2.23, 3.48, 2.33, 4.38, 4.09, 2.52, 5.19, 2.39, 3.66, 2.29, 2.88]
        let minor = [6.33, 2.68, 3.52, 5.38, 2.60, 3.53, 2.54, 4.75, 3.98, 2.69, 3.34, 3.17]
        func correlation(_ a: [Double], _ b: [Double]) -> Double {
            let ma = a.reduce(0, +) / 12, mb = b.reduce(0, +) / 12
            var num = 0.0, da = 0.0, db = 0.0
            for i in 0..<12 {
                num += (a[i] - ma) * (b[i] - mb)
                da += (a[i] - ma) * (a[i] - ma)
                db += (b[i] - mb) * (b[i] - mb)
            }
            return da > 0 && db > 0 ? num / (da * db).squareRoot() : 0
        }
        var best = (score: -2.0, key: MusicKey(root: 0, scale: .major))
        for root in 0..<12 {
            let rotated = (0..<12).map { histogram[(root + $0) % 12] }
            let maj = correlation(rotated, major), min = correlation(rotated, minor)
            if maj > best.score { best = (maj, MusicKey(root: root, scale: .major)) }
            if min > best.score { best = (min, MusicKey(root: root, scale: .naturalMinor)) }
        }
        return best.key
    }

    /// A Roman-numeral progression, one chord per bar, from the notes sounding in each bar (best
    /// effort): the chord of the key (or a common borrowed one) whose tones cover the most of
    /// the bar's sound, favoring diatonic chords and a matching bass. Repeats are folded.
    static func detectProgression(_ notes: [BeatNote], bars: Int, beatsPerBar: Int, key: MusicKey) -> (progression: String, chordBeats: Float?) {
        let tonic = key.scale.isMinor ? "i" : "I"
        guard bars > 0, !notes.isEmpty else { return (tonic, nil) }
        // Candidates: each degree as major, minor and diminished, plus borrowed flat chords.
        let numerals = ["I", "II", "III", "IV", "V", "VI", "VII"]
        var candidates: [(token: String, pcs: Set<Int>, root: Int, diatonic: Bool)] = []
        let scalePCs = Set(MusicKey(root: key.root, scale: key.scale.heptatonic).pitchClasses)
        var tokens: [String] = []
        for numeral in numerals { tokens += [numeral, numeral.lowercased(), numeral.lowercased() + "°"] }
        tokens += ["bVII", "bVI", "bIII", "bII"]
        for token in tokens {
            guard let chord = try? MusicChord.parse(token, in: key) else { continue }
            let pcs = Set(chord.pitchClasses)
            guard !candidates.contains(where: { $0.pcs == pcs }) else { continue }
            candidates.append((token, pcs, chord.root, pcs.isSubset(of: scalePCs)))
        }
        // Diatonic chords first, so ties go to them.
        candidates.sort { $0.diatonic && !$1.diatonic }
        guard !candidates.isEmpty else { return (tonic, nil) }
        var chosen: [String] = []
        let barBeats = Double(beatsPerBar)
        for bar in 0..<bars {
            let from = Double(bar) * barBeats, to = from + barBeats
            var histogram = [Double](repeating: 0, count: 12)
            var bass: (midi: Int, weight: Double)?
            for n in notes {
                let overlap = min(n.start + n.length, to) - max(n.start, from)
                guard overlap > 0 else { continue }
                let weight = overlap * Double(n.velocity) / 127
                histogram[n.midi % 12] += weight
                if bass == nil || n.midi < bass!.midi { bass = (n.midi, weight) }
            }
            let total = histogram.reduce(0, +)
            guard total > 0 else {
                chosen.append(chosen.last ?? tonic)
                continue
            }
            var best = (score: -Double.infinity, token: tonic)
            for c in candidates {
                var score = 0.0
                for pc in 0..<12 { score += c.pcs.contains(pc) ? histogram[pc] : -0.6 * histogram[pc] }
                if c.diatonic { score += 0.1 * total }
                if let bass, bass.midi % 12 == c.root { score += 0.15 * total }
                if c.token == chosen.last { score += 0.05 * total }
                if score > best.score { best = (score, c.token) }
            }
            chosen.append(best.token)
        }
        // Chords that each last k bars (the longest such k) become one chord of k bars…
        var run = 1
        for k in stride(from: bars, through: 2, by: -1) where bars % k == 0 && chosen.indices.allSatisfy({ chosen[$0] == chosen[$0 - $0 % k] }) {
            run = k
            break
        }
        let chords = stride(from: 0, to: chosen.count, by: run).map { chosen[$0] }
        let chordBeats: Float? = run > 1 ? Float(run * beatsPerBar) : nil
        // …and the shortest cycle that repeats to fill the bars is written once.
        for period in 1...chords.count where chords.indices.allSatisfy({ chords[$0] == chords[$0 % period] }) {
            return (chords[0..<period].joined(separator: " "), period == 1 ? nil : chordBeats)
        }
        return (chords.joined(separator: " "), chordBeats)
    }
}

extension MusicBuild {
    /// A song from `.mid` bytes (see `MusicMIDIImport`), and what couldn't be read exactly.
    public static func fromMIDI(_ data: Data, options: MusicMIDIImportOptions = MusicMIDIImportOptions()) throws -> (build: MusicBuild, warnings: [String]) {
        try MusicMIDIImport.song(from: data, options: options)
    }
}
