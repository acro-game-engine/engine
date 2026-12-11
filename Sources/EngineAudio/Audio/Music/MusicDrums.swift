#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// The synthesized drum kit and the drum grooves. Every drum is made from sines with pitch
// drops, filtered noise and detuned square clusters (hats, cymbals); three kits change the
// tuning and character: `drums` (a punchy acoustic-ish kit), `drums808` (long boomy kick, snappy
// clap) and `chipDrums` (8-bit noise and square). Grooves are written on a 16-step grid per
// 4/4 bar (12 steps for shuffle), with fills at section ends.

/// One drum of the kit.
public enum MusicDrum: String, Codable, CaseIterable, Sendable {
    case kick, snare, clap, closedHat, openHat, lowTom, midTom, highTom, crash, ride, rim, pedalHat

    /// Reads a drum name, with a few aliases ("hat", "hihat", "bd", "sd", "tom").
    public static func named(_ text: String) -> MusicDrum? {
        if let exact = MusicDrum(rawValue: text) { return exact }
        switch text.lowercased() {
        case "bd", "bassdrum", "kickdrum": return .kick
        case "sd": return .snare
        case "hat", "hihat", "hh", "closedhat", "ch": return .closedHat
        case "openhat", "oh": return .openHat
        case "pedalhat", "ph", "foothat", "hihatpedal", "pedal": return .pedalHat
        case "tom", "midtom": return .midTom
        case "lowtom", "floortom": return .lowTom
        case "hightom": return .highTom
        case "cymbal", "crash": return .crash
        case "rimshot", "sidestick", "rim": return .rim
        default: return nil
        }
    }

    /// The General MIDI drum note, for drum notes given as pitches (C1 kick, D1 snare…).
    public static func fromMIDI(_ midi: Int) -> MusicDrum {
        switch midi {
        case ...36: .kick
        case 37: .rim
        case 38, 40: .snare
        case 39: .clap
        case 41, 43: .lowTom
        case 42: .closedHat
        case 44: .pedalHat
        case 45, 47: .midTom
        case 46: .openHat
        case 48, 50: .highTom
        case 49, 52, 55, 57: .crash
        case 51, 53, 59: .ride
        default: .closedHat
        }
    }

    /// Where the drum sits in the stereo field (-1...1).
    var pan: Float {
        switch self {
        case .closedHat, .openHat, .pedalHat: 0.3
        case .highTom: 0.25
        case .lowTom: -0.25
        case .crash: -0.3
        case .ride: 0.35
        default: 0
        }
    }
}

/// A drum kit (a track's `instrument`).
public enum MusicDrumKit: String, CaseIterable, Sendable {
    case drums, drums808, chipDrums
}

/// Ready-made drum patterns.
public enum MusicDrumGroove: String, CaseIterable, Sendable {
    case rock, fourOnFloor, halfTime, shuffle, breakbeat, march, waltz, sparse, chip

    /// Hits of one bar: (drum, step, velocity). `steps` steps per bar of `beats` beats.
    func bar(beats: Int, variation: Int) -> (steps: Int, hits: [(MusicDrum, Int, Float)]) {
        if beats == 3 || beats == 6 {
            return waltzBar(beats: beats, variation: variation)
        }
        var hits: [(MusicDrum, Int, Float)] = []
        func add(_ drum: MusicDrum, _ steps: [Int], _ velocity: Float) { for s in steps { hits.append((drum, s, velocity)) } }
        switch self {
        case .rock:
            add(.kick, variation % 2 == 0 ? [0, 8] : [0, 7, 8], 0.95)
            add(.snare, [4, 12], 0.9)
            add(.closedHat, [0, 4, 8, 12], 0.6)
            add(.closedHat, [2, 6, 10, 14], 0.4)
        case .fourOnFloor:
            add(.kick, [0, 4, 8, 12], 1)
            add(.clap, [4, 12], 0.8)
            add(.openHat, [2, 6, 10, 14], 0.45)
            add(.closedHat, [1, 3, 5, 7, 9, 11, 13, 15], 0.22)
        case .halfTime:
            add(.kick, variation % 2 == 0 ? [0, 10] : [0, 3, 10], 0.95)
            add(.snare, [8], 0.95)
            add(.closedHat, [0, 2, 4, 6, 8, 10, 12, 14], 0.4)
        case .shuffle:
            // 12 steps: triplet eighths.
            var h: [(MusicDrum, Int, Float)] = []
            for s in [0, 6] { h.append((.kick, s, 0.95)) }
            if variation % 2 == 1 { h.append((.kick, 8, 0.6)) }
            for s in [3, 9] { h.append((.snare, s, 0.85)) }
            for beat in 0..<4 {
                h.append((.ride, beat * 3, 0.5))
                h.append((.ride, beat * 3 + 2, 0.32))
            }
            return (12, h)
        case .breakbeat:
            add(.kick, [0, 2, 10], 0.95)
            add(.snare, [4, 12], 0.95)
            add(.snare, variation % 2 == 0 ? [7, 15] : [7, 9], 0.3)
            add(.closedHat, [0, 2, 4, 6, 8, 10, 12, 14], 0.45)
            add(.openHat, [14], 0.3)
        case .march:
            add(.kick, [0, 8], 0.85)
            add(.snare, [4, 12], 0.9)
            add(.snare, [2, 6, 10, 14], 0.35)
            add(.snare, variation % 2 == 0 ? [13, 15] : [14, 15], 0.3)
            add(.crash, variation % 4 == 0 ? [0] : [], 0.25)
        case .waltz:
            add(.kick, [0], 0.9)
            add(.closedHat, [4, 8, 12], 0.4)
            add(.snare, [8], 0.5)
        case .sparse:
            add(.kick, [0], 0.8)
            add(.rim, [12], 0.4)
            add(.closedHat, [8], 0.25)
        case .chip:
            add(.kick, [0, 8, 10], 0.9)
            add(.snare, [4, 12], 0.8)
            add(.closedHat, [0, 2, 4, 6, 8, 10, 12, 14], 0.35)
        }
        // Bars of other lengths (2/4, 5/4, 7/8…): keep the steps that fit.
        let steps = beats * 4
        if beats != 4 {
            hits = hits.filter { $0.1 < steps }
            if beats > 4 { for s in stride(from: 16, to: steps, by: 4) { hits.append((.kick, s, 0.7)); hits.append((.closedHat, s + 2, 0.4)) } }
        }
        return (steps, hits)
    }

    private func waltzBar(beats: Int, variation: Int) -> (steps: Int, hits: [(MusicDrum, Int, Float)]) {
        // 3 beats (3/4) or 6 eighths (6/8, felt in two).
        var hits: [(MusicDrum, Int, Float)] = []
        if beats == 3 {
            hits.append((.kick, 0, 0.9))
            hits += [(.closedHat, 4, 0.45), (.closedHat, 8, 0.45)]
            if self != .sparse && self != .waltz { hits.append((.snare, 4, 0.6)); hits.append((.snare, 8, 0.6)) }
            if variation % 2 == 1 { hits.append((.kick, 10, 0.5)) }
            return (12, hits)
        }
        hits += [(.kick, 0, 0.9), (.snare, 12, 0.8)]
        for s in stride(from: 0, to: 24, by: 4) { hits.append((.closedHat, s, s % 12 == 0 ? 0.5 : 0.3)) }
        if variation % 2 == 1 { hits.append((.kick, 20, 0.5)) }
        return (24, hits)
    }

    /// A fill over the last `beats` beats of a section (16th notes, toms falling, snare on top).
    static func fill(beats: Float, variation: Int) -> [(MusicDrum, Float, Float)] {
        let count = Int(beats * 4)
        let drums: [MusicDrum] = variation % 2 == 0 ? [.snare, .highTom, .midTom, .lowTom] : [.highTom, .snare, .midTom, .lowTom]
        return (0..<count).map { i in
            let drum = drums[min(i * drums.count / max(count, 1), drums.count - 1)]
            return (drum, Float(i) * 0.25, 0.55 + 0.4 * Float(i) / Float(max(count, 1)))
        }
    }
}

/// One drum hit sounding.
struct MusicDrumVoice {
    let drum: MusicDrum
    let kit: MusicDrumKit
    let sampleRate: Float
    var gainL: Float
    var gainR: Float
    var sendReverb: Float
    let velocity: Float
    private var age = 0
    private var phase: Float = 0
    private var phases: [Float] = [0, 0, 0, 0, 0, 0]
    private var rng: SFXRandom
    private var bp1: Float = 0, bp2: Float = 0, hp: Float = 0, lp: Float = 0
    private var length: Int
    /// Set by `choke`: the hit fades out over the rest of its length.
    private var chokeStart: Int?
    /// Chip noise: held value and its counter.
    private var held: Float = 0
    private var holdCount = 0
    private(set) var finished = false

    init(drum: MusicDrum, kit: MusicDrumKit, velocity: Float, sampleRate: Float, gainL: Float, gainR: Float, sendReverb: Float, seed: UInt64) {
        self.drum = drum
        self.kit = kit
        self.velocity = velocity
        self.sampleRate = sampleRate
        self.gainL = gainL * (1 - max(drum.pan, 0))
        self.gainR = gainR * (1 + min(drum.pan, 0))
        self.sendReverb = sendReverb
        rng = SFXRandom(seed: seed)
        let seconds: Float
        switch drum {
        case .kick: seconds = kit == .drums808 ? 1.2 : 0.45
        case .snare: seconds = 0.3
        case .clap: seconds = 0.35
        case .closedHat: seconds = 0.09
        case .pedalHat: seconds = 0.07
        case .openHat: seconds = 0.45
        case .lowTom, .midTom, .highTom: seconds = 0.5
        case .crash: seconds = 1.8
        case .ride: seconds = 1.0
        case .rim: seconds = 0.08
        }
        length = Int(seconds * sampleRate)
    }

    /// Cuts the hit short with a 5 ms fade (a closed hat stopping an open one).
    mutating func choke() {
        guard chokeStart == nil else { return }
        chokeStart = age
        length = min(length, age + Int(sampleRate * 0.005) + 1)
    }

    mutating func render(into out: UnsafeMutablePointer<Float>, reverb: UnsafeMutablePointer<Float>, offset: Int, frames: Int) {
        guard !finished else { return }
        let sr = sampleRate
        for i in 0..<frames {
            if age >= length { finished = true; return }
            let t = Float(age) / sr
            var x = sample(t) * velocity
            if let chokeStart { x *= max(1 - Float(age - chokeStart) / max(Float(length - chokeStart), 1), 0) }
            let j = offset + i
            out[2 * j] += x * gainL
            out[2 * j + 1] += x * gainR
            reverb[j] += x * sendReverb * 0.5 * (gainL + gainR)
            age += 1
        }
    }

    private mutating func white() -> Float {
        if kit == .chipDrums {
            // Sample-and-hold noise at a lower rate: the 8-bit hiss.
            if holdCount <= 0 {
                held = rng.float(in: -1...1)
                holdCount = drum == .closedHat || drum == .openHat || drum == .pedalHat || drum == .crash ? 1 : 3
            }
            holdCount -= 1
            return held
        }
        return rng.float(in: -1...1)
    }

    /// A band-pass of white noise around `hz` (two one-pole stages), for snares and claps.
    private mutating func coloredNoise(lowCut: Float, highCut: Float) -> Float {
        let n = white()
        let aH = 1 - exp(-2 * Float.pi * lowCut / sampleRate)
        let aL = 1 - exp(-2 * Float.pi * highCut / sampleRate)
        hp += aH * (n - hp)
        let high = n - hp
        lp += aL * (high - lp)
        return lp
    }

    private mutating func sine(_ hz: Float) -> Float {
        phase += hz / sampleRate
        phase -= phase.rounded(.down)
        if kit == .chipDrums {
            // Square-ish chip tone.
            return phase < 0.5 ? 0.8 : -0.8
        }
        return sin(2 * Float.pi * phase)
    }

    /// Six detuned squares: the metallic part of hats and cymbals.
    private mutating func metal(_ base: Float) -> Float {
        let ratios: [Float] = [2, 3, 4.16, 5.43, 6.79, 8.21]
        var sum: Float = 0
        for k in 0..<6 {
            phases[k] += base * ratios[k] / sampleRate
            phases[k] -= phases[k].rounded(.down)
            sum += phases[k] < 0.5 ? 1 : -1
        }
        return sum / 6
    }

    private mutating func sample(_ t: Float) -> Float {
        switch drum {
        case .kick:
            let boom = kit == .drums808
            let start: Float = boom ? 120 : 150, end: Float = boom ? 46 : 52
            let hz = end + (start - end) * exp(-t * (boom ? 22 : 35))
            let decay: Float = boom ? 2.2 : 9
            var x = sine(hz) * exp(-t * decay)
            if !boom { x += white() * exp(-t * 300) * 0.25 }  // the beater click
            return tanh(x * 1.6) * (boom ? 0.8 : 0.95)
        case .snare:
            let tone = sine(185 + 40 * exp(-t * 60)) * exp(-t * 22) * 0.5
            let rattle = coloredNoise(lowCut: 1200, highCut: 8000) * exp(-t * (kit == .chipDrums ? 12 : 16)) * 1.4
            return (tone + rattle) * 0.75
        case .clap:
            // Three quick bursts then a tail.
            let burst = t < 0.03 ? exp(-(t.truncatingRemainder(dividingBy: 0.01)) * 300) : exp(-(t - 0.03) * 14)
            return coloredNoise(lowCut: 900, highCut: 3000) * burst * 1.6
        case .closedHat:
            let x = kit == .chipDrums ? white() : (metal(320) * 0.6 + white() * 0.5)
            hp += 0.6 * (x - hp)
            return (x - hp) * exp(-t * 55) * 0.55
        case .pedalHat:
            // The foot closing the hats: a short, softer chick.
            let x = kit == .chipDrums ? white() : (metal(300) * 0.7 + white() * 0.3)
            hp += 0.55 * (x - hp)
            return (x - hp) * exp(-t * 70) * 0.4
        case .openHat:
            let x = kit == .chipDrums ? white() : (metal(320) * 0.6 + white() * 0.5)
            hp += 0.6 * (x - hp)
            return (x - hp) * exp(-t * 7) * 0.45
        case .lowTom, .midTom, .highTom:
            let base: Float = drum == .lowTom ? 90 : (drum == .midTom ? 130 : 180)
            let hz = base * (1 + 0.5 * exp(-t * 25))
            return (sine(hz) * exp(-t * 8) + white() * exp(-t * 60) * 0.15) * 0.8
        case .crash:
            let x = metal(410) * 0.5 + white() * 0.6
            hp += 0.5 * (x - hp)
            return (x - hp) * exp(-t * 2.2) * 0.35
        case .ride:
            let x = metal(520) * 0.7 + white() * 0.2
            hp += 0.5 * (x - hp)
            return (x - hp) * exp(-t * 4) * 0.3 + sine(1800) * exp(-t * 12) * 0.05
        case .rim:
            return (sine(800) * 0.6 + coloredNoise(lowCut: 2000, highCut: 6000)) * exp(-t * 60) * 0.7
        }
    }
}
