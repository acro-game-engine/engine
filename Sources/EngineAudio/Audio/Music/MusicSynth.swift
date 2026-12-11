#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// The music synth: instrument presets (lead, pad, bass, pluck, bell, keys, strings, organ,
// chiptune…) and the per-note voice that plays them. Two oscillators (sine, triangle, saw,
// square, pulse, organ, chip triangle, noise) with detune and unison, optional FM, an ADSR,
// a resonant low-pass with its own envelope and key tracking, and delayed vibrato. Band-limited
// (polyBLEP) saw and square. Pure Swift and deterministic.

/// An oscillator shape.
public enum MusicWave: String, Codable, CaseIterable, Sendable {
    case sine, triangle, saw, square, pulse, organ, chipTriangle, noise
}

/// A synth instrument's full settings (`MusicSynth.preset(named:)` and `MusicSynthTweaks`).
public struct MusicSynth: Codable, Equatable, Sendable {
    public var wave: MusicWave = .saw
    /// The second oscillator: its shape, level 0...1 (0: off), pitch in semitones and fine detune in cents.
    public var wave2: MusicWave = .saw
    public var mix2: Float = 0
    public var semitones2: Float = 0
    public var detune: Float = 0
    /// Copies of each oscillator spread by `spread` cents and across the stereo field (1...7).
    public var unison: Int = 1
    public var spread: Float = 0
    /// Pulse width of `pulse` (0.5 is square).
    public var pulseWidth: Float = 0.25
    /// FM: a sine at `fmRatio` times the pitch modulates oscillator 1 by `fm` (index), decaying over `fmDecay` s (0: steady).
    public var fm: Float = 0
    public var fmRatio: Float = 1
    public var fmDecay: Float = 0
    /// Amplitude envelope, seconds (sustain is a level 0...1).
    public var attack: Float = 0.01
    public var decay: Float = 0.2
    public var sustain: Float = 0.7
    public var release: Float = 0.2
    /// Low-pass cutoff in Hz (0: off), resonance 0...1, and envelope depth in octaves with its own
    /// attack / decay / sustain (the amplitude release ends it).
    public var cutoff: Float = 0
    public var resonance: Float = 0
    public var filterEnv: Float = 0
    public var filterAttack: Float = 0.005
    public var filterDecay: Float = 0.3
    public var filterSustain: Float = 0
    /// How much the cutoff follows the note's pitch, 0...1.
    public var keyTrack: Float = 0.5
    /// Vibrato depth in semitones, speed in Hz and the delay before it fades in, seconds.
    public var vibrato: Float = 0
    public var vibratoRate: Float = 5.5
    public var vibratoDelay: Float = 0.3
    /// Level 0...1 before the track's volume.
    public var volume: Float = 0.7
    /// Default reverb send (the track's `reverb` overrides it).
    public var reverb: Float = 0.2
    /// Octaves the instrument sounds above the written note.
    public var octave: Int = 0

    public init() {}

    private enum CodingKeys: String, CodingKey {
        case wave, wave2, mix2, semitones2, detune, unison, spread, pulseWidth, fm, fmRatio, fmDecay, attack, decay, sustain, release,
             cutoff, resonance, filterEnv, filterAttack, filterDecay, filterSustain, keyTrack, vibrato, vibratoRate, vibratoDelay,
             volume, reverb, octave
    }

    /// The preset of that name (nil if unknown).
    public static func preset(named name: String) -> MusicSynth? {
        guard let instrument = MusicInstruments(rawValue: name) else { return nil }
        return instrument.synth
    }
}

/// Changes to a preset's sound: every key of `MusicSynth`, all optional.
public struct MusicSynthTweaks: Codable, Equatable, Sendable {
    public var wave: MusicWave?
    public var wave2: MusicWave?
    public var mix2: Float?
    public var semitones2: Float?
    public var detune: Float?
    public var unison: Int?
    public var spread: Float?
    public var pulseWidth: Float?
    public var fm: Float?
    public var fmRatio: Float?
    public var fmDecay: Float?
    public var attack: Float?
    public var decay: Float?
    public var sustain: Float?
    public var release: Float?
    public var cutoff: Float?
    public var resonance: Float?
    public var filterEnv: Float?
    public var filterAttack: Float?
    public var filterDecay: Float?
    public var filterSustain: Float?
    public var keyTrack: Float?
    public var vibrato: Float?
    public var vibratoRate: Float?
    public var vibratoDelay: Float?
    public var volume: Float?
    public var reverb: Float?
    public var octave: Int?

    public init() {}

    public var isEmpty: Bool { self == MusicSynthTweaks() }

    /// `base` with these changes.
    public func applied(to base: MusicSynth) -> MusicSynth {
        var s = base
        if let wave { s.wave = wave }
        if let wave2 { s.wave2 = wave2 }
        if let mix2 { s.mix2 = mix2 }
        if let semitones2 { s.semitones2 = semitones2 }
        if let detune { s.detune = detune }
        if let unison { s.unison = unison }
        if let spread { s.spread = spread }
        if let pulseWidth { s.pulseWidth = pulseWidth }
        if let fm { s.fm = fm }
        if let fmRatio { s.fmRatio = fmRatio }
        if let fmDecay { s.fmDecay = fmDecay }
        if let attack { s.attack = attack }
        if let decay { s.decay = decay }
        if let sustain { s.sustain = sustain }
        if let release { s.release = release }
        if let cutoff { s.cutoff = cutoff }
        if let resonance { s.resonance = resonance }
        if let filterEnv { s.filterEnv = filterEnv }
        if let filterAttack { s.filterAttack = filterAttack }
        if let filterDecay { s.filterDecay = filterDecay }
        if let filterSustain { s.filterSustain = filterSustain }
        if let keyTrack { s.keyTrack = keyTrack }
        if let vibrato { s.vibrato = vibrato }
        if let vibratoRate { s.vibratoRate = vibratoRate }
        if let vibratoDelay { s.vibratoDelay = vibratoDelay }
        if let volume { s.volume = volume }
        if let reverb { s.reverb = reverb }
        if let octave { s.octave = octave }
        return s
    }
}

/// The built-in synth instruments.
public enum MusicInstruments: String, CaseIterable, Sendable {
    case lead, softLead, pad, bass, subBass, pluck, bell, keys, strings, organ, chipSquare, chipPulse, chipTriangle

    /// Every instrument name, drum kits included.
    public static var names: [String] { allCases.map(\.rawValue) + MusicDrumKit.allCases.map(\.rawValue) }

    public var synth: MusicSynth {
        var s = MusicSynth()
        switch self {
        case .lead:
            s.wave = .saw; s.wave2 = .square; s.mix2 = 0.45; s.detune = 7
            s.attack = 0.01; s.decay = 0.25; s.sustain = 0.7; s.release = 0.18
            s.cutoff = 2400; s.resonance = 0.25; s.filterEnv = 1.2; s.filterDecay = 0.25; s.keyTrack = 0.6
            s.vibrato = 0.18; s.vibratoRate = 5.5; s.vibratoDelay = 0.25; s.volume = 0.42; s.reverb = 0.2
        case .softLead:
            s.wave = .triangle; s.wave2 = .sine; s.mix2 = 0.5; s.semitones2 = 12; s.detune = 3
            s.attack = 0.03; s.decay = 0.3; s.sustain = 0.75; s.release = 0.3
            s.cutoff = 3200; s.keyTrack = 0.5
            s.vibrato = 0.15; s.vibratoRate = 5; s.vibratoDelay = 0.3; s.volume = 0.62; s.reverb = 0.3
        case .pad:
            s.wave = .saw; s.wave2 = .triangle; s.mix2 = 0.5; s.semitones2 = 12; s.unison = 3; s.spread = 14
            s.attack = 0.6; s.decay = 1.2; s.sustain = 0.8; s.release = 1.4
            s.cutoff = 900; s.resonance = 0.1; s.filterEnv = 1.0; s.filterAttack = 0.8; s.filterDecay = 1.5; s.filterSustain = 0.4
            s.keyTrack = 0.3; s.volume = 0.32; s.reverb = 0.5
        case .bass:
            s.wave = .saw; s.wave2 = .square; s.mix2 = 0.5; s.semitones2 = -12
            s.attack = 0.004; s.decay = 0.25; s.sustain = 0.6; s.release = 0.08
            s.cutoff = 380; s.resonance = 0.3; s.filterEnv = 2.2; s.filterDecay = 0.18; s.keyTrack = 0.4
            s.volume = 0.55; s.reverb = 0.02
        case .subBass:
            s.wave = .sine; s.wave2 = .triangle; s.mix2 = 0.25
            s.attack = 0.008; s.decay = 0.3; s.sustain = 0.85; s.release = 0.1
            s.volume = 0.8; s.reverb = 0
        case .pluck:
            s.wave = .saw; s.wave2 = .square; s.mix2 = 0.3; s.detune = 5
            s.attack = 0.002; s.decay = 0.35; s.sustain = 0; s.release = 0.25
            s.cutoff = 600; s.resonance = 0.2; s.filterEnv = 3.2; s.filterDecay = 0.16; s.keyTrack = 0.7
            s.volume = 0.5; s.reverb = 0.3
        case .bell:
            s.wave = .sine; s.fm = 3; s.fmRatio = 3.5; s.fmDecay = 0.9; s.wave2 = .sine; s.mix2 = 0.2; s.semitones2 = 24
            s.attack = 0.002; s.decay = 1.6; s.sustain = 0; s.release = 1.2
            s.volume = 0.42; s.reverb = 0.45
        case .keys:
            s.wave = .sine; s.fm = 1.6; s.fmRatio = 1; s.fmDecay = 0.6; s.wave2 = .sine; s.mix2 = 0.15; s.semitones2 = 12
            s.attack = 0.003; s.decay = 1.3; s.sustain = 0.3; s.release = 0.35
            s.volume = 0.5; s.reverb = 0.25
        case .strings:
            s.wave = .saw; s.unison = 5; s.spread = 16; s.wave2 = .saw; s.mix2 = 0
            s.attack = 0.28; s.decay = 0.6; s.sustain = 0.85; s.release = 0.55
            s.cutoff = 2200; s.resonance = 0.05; s.keyTrack = 0.5
            s.vibrato = 0.1; s.vibratoRate = 5; s.vibratoDelay = 0.4; s.volume = 0.3; s.reverb = 0.45
        case .organ:
            s.wave = .organ; s.wave2 = .sine; s.mix2 = 0.2; s.semitones2 = 19
            s.attack = 0.01; s.decay = 0.1; s.sustain = 0.95; s.release = 0.08
            s.vibrato = 0.08; s.vibratoRate = 6.5; s.vibratoDelay = 0
            s.volume = 0.35; s.reverb = 0.3
        case .chipSquare:
            s.wave = .square; s.attack = 0.001; s.decay = 0.12; s.sustain = 0.65; s.release = 0.04
            s.vibrato = 0.12; s.vibratoRate = 6; s.vibratoDelay = 0.2; s.volume = 0.3; s.reverb = 0.08
        case .chipPulse:
            s.wave = .pulse; s.pulseWidth = 0.25; s.attack = 0.001; s.decay = 0.1; s.sustain = 0.6; s.release = 0.04
            s.volume = 0.3; s.reverb = 0.08
        case .chipTriangle:
            s.wave = .chipTriangle; s.attack = 0.001; s.decay = 0.05; s.sustain = 1; s.release = 0.03
            s.volume = 0.75; s.reverb = 0.02
        }
        return s
    }

    /// Instruments that fit a role, for randomizing.
    public static func choices(for kind: String) -> [String] {
        switch kind {
        case "bass": ["bass", "subBass", "pluck", "chipTriangle"]
        case "chords": ["pad", "keys", "strings", "organ", "pluck", "bell"]
        case "arpeggio": ["pluck", "bell", "keys", "chipPulse", "chipSquare", "softLead"]
        case "melody": ["lead", "softLead", "bell", "strings", "chipSquare", "keys"]
        case "drums": MusicDrumKit.allCases.map(\.rawValue)
        default: allCases.map(\.rawValue)
        }
    }
}

// MARK: - Voice

/// One sounding note of a synth instrument.
struct MusicSynthVoice {
    let synth: MusicSynth
    let sampleRate: Float
    let midi: Float
    let velocity: Float
    /// Samples the note is held for (then it releases).
    let holdSamples: Int
    /// Per-channel gains (track pan and volume, velocity).
    var gainL: Float
    var gainR: Float
    var sendReverb: Float
    var sendDelay: Float
    /// The track it plays on (for stealing within a track).
    let track: Int

    private var age = 0
    private var phases: [Float]
    private var phases2: [Float]
    private var fmPhase: Float = 0
    private var unisonPans: [(Float, Float)]
    private var unisonRatios: [Float]
    private var noise: SFXRandom
    // Envelope state.
    private var env: Float = 0
    private var releaseStart: Float = 0
    private var released = false
    private var releaseAge = 0
    // Filter state (TPT state-variable, one per channel).
    private var ic1L: Float = 0, ic2L: Float = 0, ic1R: Float = 0, ic2R: Float = 0
    private var g: Float = 1, k: Float = 2, a1: Float = 1, a2: Float = 0, a3: Float = 0
    private(set) var finished = false

    init(synth: MusicSynth, midi: Int, velocity: Float, holdSeconds: Double, sampleRate: Float, gainL: Float, gainR: Float,
         sendReverb: Float, sendDelay: Float, track: Int, seed: UInt64) {
        self.synth = synth
        self.sampleRate = sampleRate
        self.midi = Float(midi + 12 * synth.octave)
        self.velocity = velocity
        self.holdSamples = max(Int(holdSeconds * Double(sampleRate)), 1)
        self.gainL = gainL
        self.gainR = gainR
        self.sendReverb = sendReverb
        self.sendDelay = sendDelay
        self.track = track
        let count = min(max(synth.unison, 1), 7)
        noise = SFXRandom(seed: seed)
        // Random start phases keep unison copies from cancelling; deterministic per note.
        phases = (0..<count).map { _ in 0 }
        phases2 = (0..<count).map { _ in 0 }
        for i in 0..<count {
            phases[i] = count > 1 ? noise.float(in: 0...1) : 0
            phases2[i] = noise.float(in: 0...1)
        }
        unisonRatios = (0..<count).map { i in
            guard count > 1 else { return 1 }
            let offset = (Float(i) / Float(count - 1) - 0.5) * 2 * synth.spread
            return exp2(offset / 1200)
        }
        unisonPans = (0..<count).map { i in
            guard count > 1 else { return (1, 1) }
            let p = (Float(i) / Float(count - 1) - 0.5) * 1.2
            return (min(1 - p, 1), min(1 + p, 1))
        }
        let norm = 1 / Float(count).squareRoot()
        unisonPans = unisonPans.map { ($0.0 * norm, $0.1 * norm) }
    }

    /// Adds this voice's next `frames` frames to `out` (interleaved stereo) and the sends.
    mutating func render(into out: UnsafeMutablePointer<Float>, reverb: UnsafeMutablePointer<Float>, delay: UnsafeMutablePointer<Float>,
                         offset: Int, frames: Int) {
        guard !finished else { return }
        let sr = sampleRate
        let baseHz = MusicPitch.frequency(midi)
        let ratio2 = exp2((synth.semitones2 + synth.detune / 100) / 12)
        let mix1 = synth.mix2 > 0 ? 1 - synth.mix2 * 0.5 : 1
        let mix2 = synth.mix2
        let attack = max(synth.attack, 0.001), decay = max(synth.decay, 0.001), sustain = min(max(synth.sustain, 0), 1)
        let release = max(synth.release, 0.005)
        let level = synth.volume * velocity
        let unison = phases.count
        let useFilter = synth.cutoff > 0
        let block = 16
        var n = 0
        while n < frames {
            let count = min(block, frames - n)
            // Per block: pitch (vibrato), filter coefficients.
            let t = Float(age) / sr
            var vib: Float = 1
            if synth.vibrato > 0 {
                let fade = synth.vibratoDelay > 0 ? min(max((t - synth.vibratoDelay) / max(synth.vibratoDelay, 0.05), 0), 1) : 1
                vib = exp2(synth.vibrato * fade * sin(2 * Float.pi * synth.vibratoRate * t) / 12)
            }
            let hz = baseHz * vib
            let inc = hz / sr
            if useFilter {
                let fa = max(synth.filterAttack, 0.001)
                var fenv: Float
                if t < fa { fenv = t / fa } else {
                    let d = (t - fa) / max(synth.filterDecay, 0.001)
                    fenv = synth.filterSustain + (1 - synth.filterSustain) * exp(-d * 3)
                }
                if released { fenv *= max(1 - Float(releaseAge) / (release * sr), 0) }
                let tracked = synth.cutoff * exp2(synth.keyTrack * (midi - 60) / 12)
                let cutoff = min(max(tracked * exp2(synth.filterEnv * fenv), 30), sr * 0.45)
                g = tan(Float.pi * cutoff / sr)
                k = 2 - 1.9 * min(max(synth.resonance, 0), 1)
                a1 = 1 / (1 + g * (g + k))
                a2 = g * a1
                a3 = g * a2
            }
            let fmIndex = synth.fm > 0 ? synth.fm * (synth.fmDecay > 0 ? exp(-t / synth.fmDecay) : 1) : 0
            for i in 0..<count {
                // Envelope.
                if !released && age >= holdSamples {
                    released = true
                    releaseStart = env
                    releaseAge = 0
                }
                if released {
                    env = releaseStart * max(1 - Float(releaseAge) / (release * sr), 0)
                    env *= env > 0 ? 1 : 0
                    releaseAge += 1
                    if releaseAge > Int(release * sr) + 1 { finished = true; return }
                } else {
                    let at = Float(age) / sr
                    if at < attack { env = at / attack } else {
                        let d = (at - attack) / decay
                        env = sustain + (1 - sustain) * exp(-d * 4)
                    }
                    if sustain <= 0 && at > attack + decay * 2.5 && env < 0.002 { finished = true; return }
                }
                var l: Float = 0, r: Float = 0
                let fmOffset: Float = fmIndex > 0 ? fmIndex * sin(2 * Float.pi * fmPhase) / (2 * Float.pi) : 0
                if fmIndex > 0 {
                    fmPhase += inc * synth.fmRatio
                    fmPhase -= fmPhase.rounded(.down)
                }
                for u in 0..<unison {
                    let uinc = inc * unisonRatios[u]
                    var p = phases[u] + fmOffset
                    p -= p.rounded(.down)
                    var x = mix1 * oscillator(synth.wave, phase: p, inc: uinc)
                    phases[u] += uinc
                    if phases[u] >= 1 { phases[u] -= 1 }
                    if mix2 > 0 {
                        let inc2 = uinc * ratio2
                        x += mix2 * oscillator(synth.wave2, phase: phases2[u], inc: inc2)
                        phases2[u] += inc2
                        if phases2[u] >= 1 { phases2[u] -= phases2[u].rounded(.down) }
                    }
                    l += x * unisonPans[u].0
                    r += x * unisonPans[u].1
                }
                if useFilter {
                    // TPT SVF low-pass (Zavalishin / Simper).
                    let v3L = l - ic2L
                    let v1L = a1 * ic1L + a2 * v3L
                    let v2L = ic2L + a2 * ic1L + a3 * v3L
                    ic1L = 2 * v1L - ic1L
                    ic2L = 2 * v2L - ic2L
                    l = v2L
                    let v3R = r - ic2R
                    let v1R = a1 * ic1R + a2 * v3R
                    let v2R = ic2R + a2 * ic1R + a3 * v3R
                    ic1R = 2 * v1R - ic1R
                    ic2R = 2 * v2R - ic2R
                    r = v2R
                }
                let a = env * level
                l *= a
                r *= a
                let j = offset + n + i
                out[2 * j] += l * gainL
                out[2 * j + 1] += r * gainR
                let mono = (l * gainL + r * gainR) * 0.5
                reverb[j] += mono * sendReverb
                delay[j] += mono * sendDelay
                age += 1
            }
            n += count
        }
    }

    /// Whether the note has been let go (its release is running).
    var isReleased: Bool { released || age >= holdSamples }

    private mutating func oscillator(_ wave: MusicWave, phase p: Float, inc: Float) -> Float {
        switch wave {
        case .sine: return sin(2 * Float.pi * p)
        case .triangle: return 4 * abs(p - 0.5) - 1
        case .saw: return 2 * p - 1 - Self.polyBLEP(p, inc)
        case .square:
            var x: Float = p < 0.5 ? 1 : -1
            x += Self.polyBLEP(p, inc)
            var q = p + 0.5
            if q >= 1 { q -= 1 }
            x -= Self.polyBLEP(q, inc)
            return x * 0.8
        case .pulse:
            let w = min(max(synth.pulseWidth, 0.05), 0.95)
            var x: Float = p < w ? 1 : -1
            x += Self.polyBLEP(p, inc)
            var q = p + 1 - w
            if q >= 1 { q -= 1 }
            x -= Self.polyBLEP(q, inc)
            return x * 0.8
        case .organ:
            let w = 2 * Float.pi * p
            return (sin(w) + 0.5 * sin(2 * w) + 0.32 * sin(3 * w) + 0.2 * sin(4 * w)) * 0.5
        case .chipTriangle:
            // A 4-bit stepped triangle (16 levels), like an NES.
            let tri = 4 * abs(p - 0.5) - 1
            return ((tri * 7.5).rounded() / 7.5)
        case .noise:
            return noise.float(in: -1...1)
        }
    }

    /// The polyBLEP correction around a discontinuity at phase 0.
    @inline(__always)
    static func polyBLEP(_ t: Float, _ dt: Float) -> Float {
        guard dt > 0 else { return 0 }
        if t < dt {
            let x = t / dt
            return x + x - x * x - 1
        }
        if t > 1 - dt {
            let x = (t - 1) / dt
            return x * x + x + x + 1
        }
        return 0
    }
}
