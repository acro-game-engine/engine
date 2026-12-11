#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Melody writing over a section's chords. Phrases of two bars (one in short sections) follow an
// A A' B A'' plan: a rhythm made from beat-sized cells (quarters, eighths, dotted rhythms,
// syncopation, ties, rests) by density; chord tones on strong beats (the scale's notes first),
// stepwise motion between them, a gentle arch over each phrase, repeated phrases re-fitted to
// the chords underneath, and a held cadence note at phrase and section ends (the tonic when the
// chord allows). Deterministic per seed.

extension SFXRandom {
    /// A random element (nil when empty).
    mutating func pick<T>(_ options: [T]) -> T? {
        guard !options.isEmpty else { return nil }
        return options[Int(next() % UInt64(options.count))]
    }

    /// True with probability `p`.
    mutating func chance(_ p: Float) -> Bool { float(in: 0...1) < p }

    /// An index chosen by weight.
    mutating func weighted(_ weights: [Float]) -> Int {
        let total = weights.reduce(0, +)
        guard total > 0 else { return 0 }
        var x = float(in: 0...total)
        for (i, w) in weights.enumerated() {
            if x < w { return i }
            x -= w
        }
        return weights.count - 1
    }
}

/// A melody note (MIDI, beats from the section's start).
public struct MusicMelodyNote: Equatable, Sendable {
    public var midi: Int
    public var start: Float
    public var length: Float
    public var velocity: Float
}

public enum MusicMelody {
    /// One rhythm event: an onset (or a rest) at a beat offset in the bar.
    struct Onset {
        var beat: Float
        var rest: Bool
    }

    /// Writes a melody for `section` of `build`. `style` lyrical | busy | sparse sets the
    /// baseline busyness; `density` 0...1 moves it.
    public static func generate(build: MusicBuild, section: MusicSection, octave: Int = 5, style: String = "lyrical",
                                density: Float = 0.5, seed: Int) -> [MusicMelodyNote] {
        let key = build.key(of: section)
        let bpb = build.beatsPerBar
        let bars = max(section.bars, 0)
        guard bars > 0 else { return [] }
        let chords = build.chords(of: section)
        guard !chords.isEmpty else { return [] }
        var rng = SFXRandom(seed: UInt64(bitPattern: Int64(seed)) &+ 0x51_7cc1)
        let busy: Float = min(max((style == "busy" ? 0.75 : style == "sparse" ? 0.2 : 0.45) + (density - 0.5) * 0.6, 0), 1)

        // Range: about an octave and a third around the key's root nearest D in `octave` (D5 for a lead).
        let d = 12 * (octave + 1) + 2
        let center = [d - 12, d, d + 12].map { $0 - ((($0 - key.root) % 12) + 12) % 12 }.flatMap { [$0, $0 + 12] }
            .min { abs($0 - d) < abs($1 - d) }!
        let low = center - 7, high = center + 9
        let scaleNotes = key.notes(from: low, to: high)
        guard !scaleNotes.isEmpty else { return [] }

        func chord(at beat: Float) -> MusicChord { chords.last { $0.start <= beat + 1e-4 }?.chord ?? chords[0].chord }
        /// Notes usable on a weak beat under `chord`: the scale, with chord tones replacing scale notes a semitone off them.
        func weakNotes(_ chord: MusicChord) -> [Int] {
            let chordPCs = chord.pitchClasses
            var pcs = Set(key.pitchClasses)
            for pc in chordPCs where !pcs.contains(pc) {
                pcs.remove((pc + 1) % 12)
                pcs.remove((pc + 11) % 12)
                pcs.insert(pc)
            }
            return (low...high).filter { pcs.contains((($0 % 12) + 12) % 12) }
        }
        func strongNotes(_ chord: MusicChord) -> [Int] {
            let inScale = (low...high).filter { chord.contains($0) && key.contains($0) }
            return inScale.isEmpty ? (low...high).filter { chord.contains($0) } : inScale
        }
        func nearest(_ target: Int, in notes: [Int]) -> Int { notes.min { abs($0 - target) < abs($1 - target) } ?? target }

        // Phrases.
        let phraseBars = bars >= 4 ? 2 : 1
        let phraseCount = max(bars / phraseBars, 1)
        let plan: [Character] = (0..<phraseCount).map { i in
            if phraseCount == 1 { return "A" }
            if phraseCount == 2 { return i == 0 ? "A" : "B" }
            return i % 4 == 2 ? "B" : "A"
        }
        var rhythms: [Character: [Onset]] = [:]
        var contours: [Character: [Int]] = [:]
        var notes: [MusicMelodyNote] = []
        var previous = nearest(center + (section.name.lowercased().contains("chorus") ? 4 : 0), in: scaleNotes)

        for p in 0..<phraseCount {
            let label = plan[p]
            let phraseStart = Float(p * phraseBars * bpb)
            let phraseBeats = Float(phraseBars * bpb)
            let lastPhrase = p == phraseCount - 1
            // The last phrase also takes any leftover bars.
            let span = lastPhrase ? Float(bars * bpb) - phraseStart : phraseBeats
            var rhythm: [Onset]
            if let saved = rhythms[label], span == phraseBeats {
                rhythm = saved
                // A' varies the second half a little.
                if p > 1 || label == "A" && p > 0 {
                    rhythm = rhythm.filter { $0.beat < phraseBeats / 2 } + makeRhythm(beats: phraseBeats / 2, bpb: bpb, busy: busy, rng: &rng, cadence: true)
                        .map { Onset(beat: $0.beat + phraseBeats / 2, rest: $0.rest) }
                }
            } else {
                rhythm = makeRhythm(beats: span, bpb: bpb, busy: busy, rng: &rng, cadence: true)
                if span == phraseBeats { rhythms[label] = rhythm }
            }
            // Pitches.
            let saved = contours[label]
            var steps: [Int] = []
            let arch = rng.chance(0.5) ? 1 : -1
            for (i, onset) in rhythm.enumerated() where !onset.rest {
                let t = phraseStart + onset.beat
                let c = chord(at: t)
                let strong = isStrong(onset.beat, bpb: bpb)
                let progress = onset.beat / span
                let isLast = !rhythm[(i + 1)...].contains { !$0.rest }
                var n: Int
                if isLast {
                    // Cadence: the tonic if the chord has it, else the chord's root, near the last note.
                    let tonics = strongNotes(c).filter { (($0 % 12) + 12) % 12 == key.root }
                    let roots = strongNotes(c).filter { (($0 % 12) + 12) % 12 == c.root }
                    let pool = lastPhrase && !tonics.isEmpty ? tonics : (roots.isEmpty ? strongNotes(c) : roots)
                    n = nearest(previous, in: pool)
                } else if let saved, steps.count < saved.count {
                    // A repeated phrase: same motion, fitted to the chord underneath.
                    let target = previous + saved[steps.count]
                    n = strong ? nearest(target, in: strongNotes(c)) : nearest(target, in: weakNotes(c))
                } else if strong {
                    // Chord tones near the arch's target.
                    let lift = Int((sin(progress * Float.pi) * 4).rounded()) * arch
                    let target = (steps.isEmpty ? previous : previous + (rng.chance(0.3) ? lift : 0))
                    let pool = strongNotes(c).filter { abs($0 - target) <= 7 }
                    if let jump = rng.pick(pool.filter { $0 != previous }), rng.chance(0.35) {
                        n = jump
                    } else {
                        n = nearest(target + (rng.chance(0.5) ? 1 : -1), in: strongNotes(c))
                    }
                } else {
                    // Step from the last note, toward the middle of the range.
                    let pool = weakNotes(c)
                    let direction: Int
                    if previous > center + 7 { direction = -1 } else if previous < center - 2 { direction = 1 } else {
                        direction = progress < 0.5 ? arch : -arch
                    }
                    if rng.chance(0.15) { n = previous } else {
                        let above = pool.filter { $0 > previous }.min() ?? previous
                        let below = pool.filter { $0 < previous }.max() ?? previous
                        n = direction > 0 ? above : below
                        if rng.chance(0.2) { n = direction > 0 ? (pool.filter { $0 > above }.min() ?? above) : (pool.filter { $0 < below }.max() ?? below) }
                    }
                }
                n = min(max(n, low), high)
                steps.append(n - previous)
                previous = n
                // Length: to the next event.
                let next = rhythm[(i + 1)...].first.map { $0.beat } ?? span
                var length = next - onset.beat
                if isLast { length = max(span - onset.beat - (lastPhrase ? 0.05 : 0.25), 0.25) }
                let velocity: Float = (strong ? 0.85 : 0.7) + rng.float(in: -0.05...0.05)
                notes.append(MusicMelodyNote(midi: n, start: t, length: isLast ? length : max(length * 0.95, 0.1), velocity: velocity))
            }
            if saved == nil { contours[label] = steps }
        }
        return notes
    }

    static func isStrong(_ beat: Float, bpb: Int) -> Bool {
        let inBar = beat.truncatingRemainder(dividingBy: Float(bpb))
        if abs(inBar) < 0.01 { return true }
        if bpb == 4, abs(inBar - 2) < 0.01 { return true }
        if bpb == 6, abs(inBar - 3) < 0.01 { return true }
        return false
    }

    /// Onsets over `beats` beats from beat-sized cells. With `cadence` the last beat or two hold.
    static func makeRhythm(beats: Float, bpb: Int, busy: Float, rng: inout SFXRandom, cadence: Bool) -> [Onset] {
        var out: [Onset] = []
        let whole = Int(beats.rounded(.down))
        let holdFrom = cadence ? max(whole - (whole >= 4 ? 2 : 1), 1) : whole
        for b in 0..<whole {
            let t = Float(b)
            if b >= holdFrom {
                if b == holdFrom { out.append(Onset(beat: t, rest: false)) }
                continue
            }
            if b == 0 { // Phrases start on the beat.
                out.append(Onset(beat: 0, rest: false))
                if rng.chance(busy * 0.6) { out.append(Onset(beat: 0.5, rest: false)) }
                continue
            }
            // Cells: quarter, two eighths, dotted eighth + sixteenth, offbeat (syncopation), tie, rest, four sixteenths.
            let weights: [Float] = [0.35, 0.15 + busy * 0.45, 0.05 + busy * 0.1, 0.08, 0.3 * (1 - busy), 0.08 * (1 - busy), busy * busy * 0.25]
            switch rng.weighted(weights) {
            case 0: out.append(Onset(beat: t, rest: false))
            case 1: out += [Onset(beat: t, rest: false), Onset(beat: t + 0.5, rest: false)]
            case 2: out += [Onset(beat: t, rest: false), Onset(beat: t + 0.75, rest: false)]
            case 3: out.append(Onset(beat: t + 0.5, rest: false))
            case 4: break  // tie: the previous note holds
            case 5: out.append(Onset(beat: t, rest: true))
            default: out += (0..<4).map { Onset(beat: t + Float($0) * 0.25, rest: false) }
            }
        }
        if !cadence && out.isEmpty { out.append(Onset(beat: 0, rest: false)) }
        return out
    }
}
