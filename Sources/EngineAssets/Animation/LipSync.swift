#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Lip sync (Roadmap 8C): a line of speech becomes a `VisemeTrack`, the mouth shapes to show over
// time, which a `Face` plays (FaceSystem.swift). From a recording, the track comes from the
// signal itself: in windows of 1/30 s, loudness (silence is `sil`), the zero-crossing rate and the
// energy at a few fixed frequencies (Goertzel filters near the first and second formants and the
// hiss of fricatives) pick a viseme, cheaply and deterministically (the same samples always give
// the same track). Without a recording, the line's text is spelled into visemes (letters and
// digraphs), timed by how long each takes to say and stretched to the line's duration.

/// A mouth shape (the 15 visemes of the Oculus / ARKit-era convention, as `viseme_aa` and so on in
/// many avatar files).
public enum Viseme: String, CaseIterable, Codable, Sendable {
    /// Silence: the mouth at rest.
    case sil
    /// p, b, m: lips pressed.
    case PP
    /// f, v: lower lip under the upper teeth.
    case FF
    /// th.
    case TH
    /// t, d.
    case DD
    /// k, g.
    case kk
    /// ch, j, sh.
    case CH
    /// s, z.
    case SS
    /// n, l.
    case nn
    /// r.
    case RR
    /// a (father).
    case aa
    /// e (bed).
    case E
    /// i (see).
    case I
    /// o (boat).
    case O
    /// u (boot), w.
    case U

    /// The viseme named `name` (case-insensitive, with or without a `viseme_` prefix).
    public init?(name: String) {
        var n = name
        if n.lowercased().hasPrefix("viseme_") { n = String(n.dropFirst(7)) }
        if let exact = Viseme(rawValue: n) { self = exact; return }
        guard let match = Viseme.allCases.first(where: { $0.rawValue.lowercased() == n.lowercased() }) else { return nil }
        self = match
    }
}

/// One mouth shape held from `time` until the next key.
public struct VisemeKey: Codable, Equatable, Sendable {
    public var time: Float
    public var viseme: Viseme
    /// How far the mouth goes into the shape (0 to 1).
    public var weight: Float

    public init(time: Float, viseme: Viseme, weight: Float = 1) {
        self.time = time
        self.viseme = viseme
        self.weight = weight
    }
}

/// Mouth shapes over a line of speech: keys in time order, each crossfading in over `blend`
/// seconds from the one before. After `duration` the mouth rests.
public struct VisemeTrack: Codable, Equatable, Sendable {
    public var keys: [VisemeKey]
    public var duration: Float
    /// Crossfade between keys, in seconds.
    public var blend: Float

    public init(keys: [VisemeKey] = [], duration: Float? = nil, blend: Float = 0.07) {
        self.keys = keys.sorted { $0.time < $1.time }
        self.duration = duration ?? (keys.last.map { $0.time + 0.1 } ?? 0)
        self.blend = blend
    }

    /// The visemes showing at `time` and their weights (none before the first key and after the end).
    public func sample(at time: Float) -> [Viseme: Float] {
        guard let first = keys.first, time >= first.time, time < duration else { return [:] }
        var lo = 0, hi = keys.count - 1
        while lo < hi {
            let mid = (lo + hi + 1) / 2
            if keys[mid].time <= time { lo = mid } else { hi = mid - 1 }
        }
        let key = keys[lo]
        // Ease out at the very end too.
        let tail = min(max((duration - time) / max(blend, 1e-3), 0), 1)
        let u = blend > 0 ? min(max((time - key.time) / blend, 0), 1) : 1
        var out: [Viseme: Float] = [:]
        if key.viseme != .sil { out[key.viseme, default: 0] += key.weight * u * tail }
        if u < 1, lo > 0, keys[lo - 1].viseme != .sil {
            out[keys[lo - 1].viseme, default: 0] += keys[lo - 1].weight * (1 - u) * tail
        }
        return out
    }

    /// The viseme with the most weight at `time` (`sil` when none shows).
    public func dominant(at time: Float) -> Viseme {
        sample(at: time).max { $0.value < $1.value || $0.value == $1.value && $0.key.rawValue > $1.key.rawValue }?.key ?? .sil
    }

    /// The keys after merging runs of the same viseme (the weight is the run's largest).
    func merged() -> VisemeTrack {
        var out: [VisemeKey] = []
        for key in keys {
            if let last = out.last, last.viseme == key.viseme {
                out[out.count - 1].weight = max(last.weight, key.weight)
            } else {
                out.append(key)
            }
        }
        return VisemeTrack(keys: out, duration: duration, blend: blend)
    }
}

/// Builds `VisemeTrack`s from recordings and text (see the notes at the top of LipSync.swift).
public enum LipSync {
    /// Analysis windows per second.
    public static let windowRate: Float = 30
    /// Speech sounds per second when timing text without a recording.
    public static let unitsPerSecond: Float = 13

    // MARK: Audio

    /// What one analysis window measured.
    public struct Window: Equatable, Sendable {
        public var rms: Float
        /// Zero crossings per second.
        public var crossings: Float
        /// Energy at `LipSync.bands` (Hz), normalized to sum to 1 (all zero for silence).
        public var bands: [Float]
    }

    /// The frequencies (Hz) whose energy picks the viseme: low voice, first formant, second formant, hiss.
    public static let bands: [Float] = [250, 500, 800, 1200, 1800, 2500, 3500, 5000, 7000]

    /// The track of a recording: `samples` interleaved over `channelCount` channels at `sampleRate`.
    public static func track(samples: [Float], channelCount: Int = 1, sampleRate: Double) -> VisemeTrack {
        let windows = analyze(samples: samples, channelCount: channelCount, sampleRate: sampleRate)
        let duration = channelCount > 0 && sampleRate > 0 ? Float(Double(samples.count / max(channelCount, 1)) / sampleRate) : 0
        return track(windows: windows, duration: duration)
    }

    /// One `Window` per 1/`windowRate` seconds of the mono mix.
    public static func analyze(samples: [Float], channelCount: Int = 1, sampleRate: Double) -> [Window] {
        let channels = max(channelCount, 1)
        let frames = samples.count / channels
        guard frames > 0, sampleRate > 0 else { return [] }
        let size = max(Int((sampleRate / Double(windowRate)).rounded()), 16)
        var mono = [Float](repeating: 0, count: frames)
        for f in 0..<frames {
            var sum: Float = 0
            for c in 0..<channels { sum += samples[f * channels + c] }
            mono[f] = sum / Float(channels)
        }
        let nyquist = Float(sampleRate / 2)
        var windows: [Window] = []
        var start = 0
        while start < frames {
            let end = min(start + size, frames)
            let count = end - start
            var energy: Float = 0, crossings = 0
            for i in start..<end {
                energy += mono[i] * mono[i]
                if i > start, (mono[i] >= 0) != (mono[i - 1] >= 0) { crossings += 1 }
            }
            let rms = (energy / Float(count)).squareRoot()
            // Goertzel power at each band (bands past Nyquist weigh nothing).
            var powers = bands.map { frequency -> Float in
                guard frequency < nyquist * 0.95 else { return 0 }
                let w = 2 * Float.pi * frequency / Float(sampleRate)
                let coefficient = 2 * cosf(w)
                var s1: Float = 0, s2: Float = 0
                for i in start..<end {
                    // A Hann window keeps a band from leaking into its neighbors.
                    let hann = 0.5 - 0.5 * cosf(2 * Float.pi * Float(i - start) / Float(max(count - 1, 1)))
                    let s0 = mono[i] * hann + coefficient * s1 - s2
                    s2 = s1
                    s1 = s0
                }
                return max(s1 * s1 + s2 * s2 - coefficient * s1 * s2, 0)
            }
            let total = powers.reduce(0, +)
            if total > 0 { powers = powers.map { $0 / total } }
            windows.append(Window(rms: rms, crossings: Float(crossings) * Float(sampleRate) / Float(count), bands: powers))
            start = end
        }
        return windows
    }

    /// The viseme of one window, `level` its loudness against the loudest window (0 to 1).
    public static func viseme(_ window: Window, level: Float) -> Viseme {
        guard level >= 0.12, window.bands.count == bands.count else { return .sil }
        let b = window.bands
        let low = b[0] + b[1], f1 = b[2] + b[3], f2 = b[4] + b[5], hiss = b[6] + b[7] + b[8]
        if hiss > 0.45 || window.crossings > 3200 {
            if level < 0.3 && b[6] >= b[7] + b[8] { return .FF }
            if b[7] + b[8] > b[6] * 1.2 { return .SS }
            return b[4] + b[5] > b[3] ? .CH : .TH
        }
        if level < 0.3 && low > 0.6 { return .nn }
        let open = f1 / max(low + f1, 1e-6)
        let front = f2 / max(f1 + f2, 1e-6)
        if open > 0.55 { return .aa }
        if front > 0.5 { return open > 0.3 ? .E : .I }
        return open > 0.3 ? .O : .U
    }

    /// The track of analyzed windows: each window's viseme at its start, runs merged.
    public static func track(windows: [Window], duration: Float) -> VisemeTrack {
        // Loudness against the 95th percentile window, so one pop doesn't silence the rest.
        let sorted = windows.map(\.rms).sorted()
        let reference = sorted.isEmpty ? 0 : sorted[min(Int(Float(sorted.count) * 0.95), sorted.count - 1)]
        guard reference > 1e-5 else { return VisemeTrack(keys: [], duration: duration) }
        var keys: [VisemeKey] = []
        for (i, window) in windows.enumerated() {
            let level = min(window.rms / reference, 1.5)
            let viseme = self.viseme(window, level: level)
            let weight = viseme == .sil ? 0 : min(0.4 + 0.6 * level, 1)
            keys.append(VisemeKey(time: Float(i) / windowRate, viseme: viseme, weight: weight))
        }
        return VisemeTrack(keys: keys, duration: duration).merged()
    }

    // MARK: Text

    /// How long `text` takes to say at `unitsPerSecond`, in seconds (at least 0.3).
    public static func speakingDuration(_ text: String) -> Float {
        max(units(text).reduce(0) { $0 + $1.units } / unitsPerSecond, 0.3)
    }

    /// The track of `text` spoken over `duration` seconds (default: `speakingDuration`), from `start`.
    public static func track(text: String, duration: Float? = nil, start: Float = 0) -> VisemeTrack {
        let sounds = units(text)
        let total = sounds.reduce(0) { $0 + $1.units }
        guard total > 0 else { return VisemeTrack(keys: [], duration: start + (duration ?? 0)) }
        let length = duration.map { max($0, 0.05) } ?? max(total / unitsPerSecond, 0.3)
        let scale = length / total
        var keys: [VisemeKey] = []
        var time = start
        for sound in sounds {
            keys.append(VisemeKey(time: time, viseme: sound.viseme, weight: sound.viseme == .sil ? 0 : sound.weight))
            time += sound.units * scale
        }
        keys.append(VisemeKey(time: start + length, viseme: .sil, weight: 0))
        return VisemeTrack(keys: keys, duration: start + length + 0.1).merged()
    }

    /// The speech sounds of `text`: letters and digraphs as visemes with how long each takes
    /// (vowels 1, consonants 0.6, a space 0.4, a comma 1.6, a full stop 2.6 units).
    static func units(_ text: String) -> [(viseme: Viseme, units: Float, weight: Float)] {
        let letters = Array(text.lowercased())
        var out: [(Viseme, Float, Float)] = []
        var i = 0
        func push(_ viseme: Viseme, _ units: Float, _ weight: Float = 1) {
            // A doubled letter ("ll", "ss") is one sound.
            if let last = out.last, last.0 == viseme, viseme != .sil, units < 1 { return }
            out.append((viseme, units, weight))
        }
        while i < letters.count {
            let c = letters[i]
            let next: Character? = i + 1 < letters.count ? letters[i + 1] : nil
            let pair = next.map { String([c, $0]) } ?? ""
            switch pair {
            case "th": push(.TH, 0.6, 0.8); i += 2; continue
            case "ch", "sh": push(.CH, 0.7, 0.8); i += 2; continue
            case "ph": push(.FF, 0.6, 0.8); i += 2; continue
            case "ng", "ck": push(pair == "ng" ? .nn : .kk, 0.6, 0.8); i += 2; continue
            case "qu": push(.kk, 0.5, 0.8); push(.U, 0.6, 0.8); i += 2; continue
            case "oo", "ou": push(.U, 1.1); i += 2; continue
            case "ee", "ea": push(.I, 1.1); i += 2; continue
            case "ai", "ay": push(.E, 1.1); i += 2; continue
            default: break
            }
            switch c {
            case "a": push(.aa, 1)
            case "e":
                // A final e is mostly silent.
                let final = next == nil || !(next!.isLetter)
                push(.E, final ? 0.5 : 1, final ? 0.5 : 1)
            case "i", "y": push(.I, 1)
            case "o": push(.O, 1)
            case "u": push(.U, 1)
            case "w": push(.U, 0.6, 0.8)
            case "p", "b", "m": push(.PP, 0.6, 0.9)
            case "f", "v": push(.FF, 0.6, 0.8)
            case "t", "d": push(.DD, 0.5, 0.8)
            case "k", "g", "c", "q", "x": push(.kk, 0.5, 0.8)
            case "j": push(.CH, 0.6, 0.8)
            case "s", "z": push(.SS, 0.6, 0.8)
            case "n", "l": push(.nn, 0.5, 0.8)
            case "r": push(.RR, 0.5, 0.8)
            case "h": break  // breath: the mouth carries on
            case " ", "\n", "\t", "-": push(.sil, 0.4)
            case ",", ";", ":": push(.sil, 1.6)
            case ".", "!", "?": push(.sil, 2.6)
            default:
                if c.isLetter { push(.aa, 0.8, 0.6) } else if c.isNumber { push(.E, 1.5, 0.7) }
            }
            i += 1
        }
        // Leading and trailing pauses take no time.
        while let first = out.first, first.0 == .sil { out.removeFirst() }
        while let last = out.last, last.0 == .sil { out.removeLast() }
        return out.map { (viseme: $0.0, units: $0.1, weight: $0.2) }
    }
}
