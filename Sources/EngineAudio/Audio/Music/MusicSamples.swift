#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Sampled instruments for the music builder: a track's `samples` plays recorded sounds instead
// of the synth. Key zones map audio files in the project (WAV, Ogg Vorbis, MP3, or `.sfx`) to
// note ranges; each zone has a root note, optional velocity range, loop points, tuning, gain and
// pan, and the track's `synth` tweaks (envelope, filter, vibrato, volume, octave) play on top.
// A drum track can map drum names to samples instead. Samples are read through
// `MusicSampleLibrary` (the asset database registers the project's `Assets/` folder and mounted
// packs there), decoded once and cached by content, and played back with 4-point Hermite
// interpolation, which also converts the sample rate. A sample that can't be found or decoded
// falls back to the track's synth preset (or the synth drum), with a warning.
//
// ```json
// {"name": "Piano", "instrument": "keys",
//  "samples": {"zones": [{"sample": "Sounds/piano C4.wav", "root": "C4"}]}}
// {"name": "Drums", "instrument": "drums",
//  "samples": {"drums": {"kick": "Sounds/kick.wav", "snare": {"sample": "Sounds/snare.ogg", "gain": -3}}}}
// ```

/// One sample of a sampled instrument and the notes it plays.
public struct MusicSampleZone: Codable, Equatable, Sendable {
    /// The audio file, by path under `Assets/` ("Sounds/piano C4.wav"): WAV, Ogg Vorbis, MP3 or `.sfx`.
    public var sample: String
    /// The note the recording plays at its own speed ("C4" or a MIDI number; default C4).
    public var root: String?
    /// The lowest and highest note this zone plays (default the whole keyboard).
    public var low: String?
    public var high: String?
    /// The velocity range, 0...127 (default all).
    public var velocityLow: Int?
    public var velocityHigh: Int?
    /// Loop while the note sounds (default: on when `loopStart` or `loopEnd` is set, else off: a one-shot).
    public var loop: Bool?
    /// The loop, in frames of the file: the first frame of the loop and the frame after its end (default the whole file).
    public var loopStart: Int?
    public var loopEnd: Int?
    /// After the note is let go, play on past the loop to the end of the file (SoundFont loop mode 3).
    public var loopUntilRelease: Bool?
    /// Fine tuning in cents (100 = a semitone up).
    public var tune: Float?
    /// Gain in dB (default 0).
    public var gain: Float?
    /// -1 (left) ... 1 (right).
    public var pan: Float?
    /// This zone's envelope in seconds (sustain is a level 0...1); the track's synth tweaks override it.
    /// Unset: a fast attack, the sample's own decay (sustain 1) and a 0.3 s release.
    public var attack: Float?
    public var hold: Float?
    public var decay: Float?
    public var sustain: Float?
    public var release: Float?
    /// Other recordings of this zone, played in turn (round robins): the zone's first note plays
    /// its own `sample`, the next one the first of these, and so on, then back to the start. A
    /// take's settings left unset are the zone's; its key and velocity range are always the zone's.
    /// Cycling is per zone and starts over with each render, so a song always sounds the same.
    public var roundRobin: [MusicSampleZone]?
    /// Drum samples only: more zones for the same drum, each with its own velocity range (and
    /// round robins). A hit plays the zone or layer whose `velocityLow`...`velocityHigh` holds
    /// its velocity (else the closest).
    public var layers: [MusicSampleZone]?

    public init(sample: String, root: String? = nil, low: String? = nil, high: String? = nil, velocityLow: Int? = nil, velocityHigh: Int? = nil,
                loop: Bool? = nil, loopStart: Int? = nil, loopEnd: Int? = nil, loopUntilRelease: Bool? = nil, tune: Float? = nil,
                gain: Float? = nil, pan: Float? = nil, attack: Float? = nil, hold: Float? = nil, decay: Float? = nil, sustain: Float? = nil,
                release: Float? = nil, roundRobin: [MusicSampleZone]? = nil, layers: [MusicSampleZone]? = nil) {
        self.sample = sample
        self.root = root
        self.low = low
        self.high = high
        self.velocityLow = velocityLow
        self.velocityHigh = velocityHigh
        self.loop = loop
        self.loopStart = loopStart
        self.loopEnd = loopEnd
        self.loopUntilRelease = loopUntilRelease
        self.tune = tune
        self.gain = gain
        self.pan = pan
        self.attack = attack
        self.hold = hold
        self.decay = decay
        self.sustain = sustain
        self.release = release
        self.roundRobin = roundRobin
        self.layers = layers
    }

    private enum CodingKeys: String, CodingKey {
        case sample, root, low, high, velocityLow, velocityHigh, loop, loopStart, loopEnd, loopUntilRelease, tune, gain, pan,
             attack, hold, decay, sustain, release, roundRobin, layers
    }

    /// A zone is an object, or just the sample's path.
    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.container(keyedBy: CodingKeys.self) {
            func note(_ key: CodingKeys) -> String? {
                if let text = try? c.decodeIfPresent(String.self, forKey: key) { return text }
                return (try? c.decodeIfPresent(Int.self, forKey: key)).flatMap { $0.map { MusicPitch.name($0) } }
            }
            self.init(sample: try c.decodeIfPresent(String.self, forKey: .sample) ?? "", root: note(.root), low: note(.low), high: note(.high),
                      velocityLow: try c.decodeIfPresent(Int.self, forKey: .velocityLow),
                      velocityHigh: try c.decodeIfPresent(Int.self, forKey: .velocityHigh),
                      loop: try c.decodeIfPresent(Bool.self, forKey: .loop), loopStart: try c.decodeIfPresent(Int.self, forKey: .loopStart),
                      loopEnd: try c.decodeIfPresent(Int.self, forKey: .loopEnd),
                      loopUntilRelease: try c.decodeIfPresent(Bool.self, forKey: .loopUntilRelease),
                      tune: try c.decodeIfPresent(Float.self, forKey: .tune), gain: try c.decodeIfPresent(Float.self, forKey: .gain),
                      pan: try c.decodeIfPresent(Float.self, forKey: .pan), attack: try c.decodeIfPresent(Float.self, forKey: .attack),
                      hold: try c.decodeIfPresent(Float.self, forKey: .hold), decay: try c.decodeIfPresent(Float.self, forKey: .decay),
                      sustain: try c.decodeIfPresent(Float.self, forKey: .sustain), release: try c.decodeIfPresent(Float.self, forKey: .release),
                      roundRobin: try c.decodeIfPresent([MusicSampleZone].self, forKey: .roundRobin),
                      layers: try c.decodeIfPresent([MusicSampleZone].self, forKey: .layers))
            return
        }
        self.init(sample: try decoder.singleValueContainer().decode(String.self))
    }

    /// The root as a MIDI note (default 60).
    public var rootMIDI: Int { root.flatMap(Self.midi) ?? 60 }
    public var lowMIDI: Int { low.flatMap(Self.midi) ?? 0 }
    public var highMIDI: Int { high.flatMap(Self.midi) ?? 127 }

    /// A note name or a MIDI number as text.
    static func midi(_ text: String) -> Int? { MusicPitch.midi(text) ?? Int(text.trimmingCharacters(in: .whitespaces)) }

    /// Whether the zone loops.
    public var loops: Bool { loop ?? (loopStart != nil || loopEnd != nil) }

    /// The zone's round-robin takes as whole zones: each take's unset settings filled in from
    /// this zone, with this zone's key and velocity range. The zone itself is not included.
    public var takes: [MusicSampleZone] {
        (roundRobin ?? []).map { t in
            var z = self
            z.sample = t.sample
            z.root = t.root ?? root
            z.loop = t.loop ?? loop
            z.loopStart = t.loopStart ?? (t.loop == nil && t.loopEnd == nil ? loopStart : nil)
            z.loopEnd = t.loopEnd ?? (t.loop == nil && t.loopStart == nil ? loopEnd : nil)
            z.loopUntilRelease = t.loopUntilRelease ?? loopUntilRelease
            z.tune = t.tune ?? tune
            z.gain = t.gain ?? gain
            z.pan = t.pan ?? pan
            z.attack = t.attack ?? attack
            z.hold = t.hold ?? hold
            z.decay = t.decay ?? decay
            z.sustain = t.sustain ?? sustain
            z.release = t.release ?? release
            z.roundRobin = nil
            z.layers = nil
            return z
        }
    }

    /// Every sample file the zone names (its own, its round robins', its layers'), in order.
    public var allSamples: [String] {
        [sample] + (roundRobin ?? []).flatMap(\.allSamples) + (layers ?? []).flatMap(\.allSamples)
    }

    /// The zone with `transform` applied to every sample path it names (round robins and layers too).
    public func mappingSamples(_ transform: (String) -> String) -> MusicSampleZone {
        var z = self
        z.sample = transform(sample)
        z.roundRobin = roundRobin?.map { $0.mappingSamples(transform) }
        z.layers = layers?.map { $0.mappingSamples(transform) }
        return z
    }
}

extension MusicSampleZone: ExpressibleByStringLiteral {
    /// A zone that is just its sample's path.
    public init(stringLiteral value: String) { self.init(sample: value) }
}

/// A track's sampled instrument: key zones, or on a drum track samples per drum.
public struct MusicSampler: Codable, Equatable, Sendable {
    /// Samples and the notes they play. Where zones overlap they all play (layers); a note no
    /// zone covers plays the zone with the nearest root.
    public var zones: [MusicSampleZone]?
    /// Drum tracks: samples by drum name (kick, snare, clap, closedHat, openHat, pedalHat, lowTom,
    /// midTom, highTom, crash, ride, rim); a drum's zone can have velocity `layers` and round
    /// robins. Drums without one use the track's synth kit.
    public var drums: [String: MusicSampleZone]?
    /// Where an imported SoundFont preset came from (informational).
    public var soundFont: String?
    public var preset: String?
    /// The General MIDI program (0-based) this instrument is written as in MIDI exports; an
    /// imported SoundFont preset in bank 0 sets it. Nil: the track's synth preset's program.
    public var program: Int?

    public init(zones: [MusicSampleZone]? = nil, drums: [String: MusicSampleZone]? = nil, soundFont: String? = nil, preset: String? = nil,
                program: Int? = nil) {
        self.zones = zones
        self.drums = drums
        self.soundFont = soundFont
        self.preset = preset
        self.program = program
    }

    public var isEmpty: Bool { (zones ?? []).isEmpty && (drums ?? [:]).isEmpty }

    /// Every sample path the instrument names.
    public var samplePaths: [String] {
        var seen = Set<String>()
        return ((zones ?? []).flatMap(\.allSamples) + (drums ?? [:]).keys.sorted().flatMap { drums?[$0]?.allSamples ?? [] })
            .filter { !$0.isEmpty && seen.insert($0).inserted }
    }

    /// The synth settings sample voices start from (before the track's tweaks): a fast attack,
    /// full sustain (the recording's own decay), a 0.3 s release and no filter.
    public static var baseSynth: MusicSynth {
        var s = MusicSynth()
        s.attack = 0.002
        s.decay = 0.3
        s.sustain = 1
        s.release = 0.3
        s.cutoff = 0
        s.volume = 0.6
        s.reverb = 0.2
        return s
    }
}

extension MusicTrack {
    /// Whether the track plays samples (it has zones, or drum samples on a drum track).
    public var usesSamples: Bool { samples.map { !$0.isEmpty } ?? false }
}

extension MusicBuild {
    /// Every sample path the song's tracks name, sorted.
    public var samplePaths: [String] { Array(Set(tracks.flatMap { $0.samples?.samplePaths ?? [] })).sorted() }

    /// Problems with the tracks' sample settings that don't need the files (ranges, roots, loops).
    func samplerProblems() -> [String] {
        var problems: [String] = []
        for track in tracks {
            guard let sampler = track.samples else { continue }
            let place = "track \"\(track.name)\" samples"
            for (i, zone) in (sampler.zones ?? []).enumerated() {
                problems += Self.zoneProblems(zone, where: "\(place) zone \(i)")
                if zone.layers?.isEmpty == false {
                    problems.append("\(place) zone \(i): layers are for drum samples (add more zones with velocity ranges instead)")
                }
            }
            for (name, zone) in (sampler.drums ?? [:]).sorted(by: { $0.key < $1.key }) {
                if MusicDrum.named(name) == nil {
                    problems.append("\(place): \"\(name)\" isn't a drum (\(MusicDrum.allCases.map(\.rawValue).joined(separator: ", ")))")
                }
                problems += Self.zoneProblems(zone, where: "\(place) drum \"\(name)\"")
            }
            if sampler.drums?.isEmpty == false && !track.isDrums {
                problems.append("\(place): drum samples need a drum kit instrument (drums, drums808, chipDrums)")
            }
            if sampler.zones?.isEmpty == false && track.isDrums {
                problems.append("\(place): a drum track plays `drums` samples; its zones are ignored")
            }
        }
        return problems
    }

    static func zoneProblems(_ zone: MusicSampleZone, where place: String) -> [String] {
        var problems: [String] = []
        if zone.sample.trimmingCharacters(in: .whitespaces).isEmpty { problems.append("\(place): no sample file") }
        for (label, value) in [("root", zone.root), ("low", zone.low), ("high", zone.high)] {
            if let value, MusicSampleZone.midi(value) == nil { problems.append("\(place): \(label) \"\(value)\" isn't a note like C4 or a MIDI number") }
        }
        if zone.lowMIDI > zone.highMIDI { problems.append("\(place): low is above high") }
        if (zone.velocityLow ?? 0) > (zone.velocityHigh ?? 127) { problems.append("\(place): velocityLow is above velocityHigh") }
        if let start = zone.loopStart, let end = zone.loopEnd, end <= start { problems.append("\(place): loopEnd must be after loopStart") }
        if let start = zone.loopStart, start < 0 { problems.append("\(place): loopStart is negative") }
        for (i, take) in (zone.roundRobin ?? []).enumerated() {
            if take.roundRobin?.isEmpty == false || take.layers?.isEmpty == false {
                problems.append("\(place) round robin \(i): a take can't have its own round robins or layers")
            }
            problems += zoneProblems(take, where: "\(place) round robin \(i)")
        }
        for (i, layer) in (zone.layers ?? []).enumerated() {
            if layer.layers?.isEmpty == false { problems.append("\(place) layer \(i): a layer can't have its own layers") }
            problems += zoneProblems(layer, where: "\(place) layer \(i)")
        }
        return problems
    }
}

// MARK: - Finding and decoding samples

/// Where the music renderer reads sample files: by path relative to `Assets/`.
public protocol MusicSampleSource: Sendable {
    /// The bytes of the file at `path` (relative to `Assets/`), nil if there is none.
    func data(forPath path: String) -> Data?
}

/// Sample files in a project's `Assets/` folder.
public struct MusicFileSampleSource: MusicSampleSource {
    public let assetsDirectory: URL

    public init(assetsDirectory: URL) { self.assetsDirectory = assetsDirectory }

    /// The source for a song file at `url`: the `Assets` folder it is in (else its own folder).
    public init(forFileAt url: URL) {
        var dir = url.deletingLastPathComponent()
        var probe = dir
        while probe.pathComponents.count > 1 {
            if probe.lastPathComponent == "Assets" { dir = probe; break }
            probe = probe.deletingLastPathComponent()
        }
        assetsDirectory = dir
    }

    public func data(forPath path: String) -> Data? {
        let url = MusicSampleLibrary.normalized(path).split(separator: "/").reduce(assetsDirectory) { $0.appendingPathComponent(String($1)) }
        return try? Data(contentsOf: url)
    }
}

/// A decoded sample: planar channels (mono files share one array) at the file's sample rate.
public final class MusicSampleData: @unchecked Sendable {
    public let left: [Float]
    public let right: [Float]
    public let frameCount: Int
    public let sampleRate: Double
    public let isStereo: Bool

    public init(left: [Float], right: [Float]? = nil, sampleRate: Double) {
        self.left = left
        self.right = right ?? left
        frameCount = left.count
        self.sampleRate = sampleRate
        isStereo = right != nil
    }

    /// Decodes an audio file's bytes (WAV, Ogg Vorbis, MP3, `.sfx`).
    public convenience init(decoding data: Data) throws {
        let sound = try SoundBuffer(data: data)
        let samples = sound.samples
        let frames = sound.frameCount
        if sound.channelCount >= 2 {
            var l = [Float](repeating: 0, count: frames), r = [Float](repeating: 0, count: frames)
            let channels = sound.channelCount
            for i in 0..<frames {
                l[i] = samples[i * channels]
                r[i] = samples[i * channels + 1]
            }
            self.init(left: l, right: r, sampleRate: sound.sampleRate)
        } else {
            self.init(left: samples, sampleRate: sound.sampleRate)
        }
    }
}

/// Finds and caches the samples songs play. The asset database registers its project's
/// `Assets/` folder and mounted packs as sources; a renderer can be handed its own source too.
/// Decoded samples are cached by path and content, so editing a sample file is picked up the
/// next time a song is rendered.
public enum MusicSampleLibrary {
    private final class State: @unchecked Sendable {
        let lock = NSLock()
        var sources: [(key: String, source: any MusicSampleSource)] = []
        var cache: [String: (hash: UInt64, data: MusicSampleData)] = [:]
        var cachedFrames = 0
    }
    private static let state = State()
    /// Most decoded frames kept in the cache (about 256 MB of floats); past it the cache is cleared.
    public static let cacheLimitFrames = 32 * 1024 * 1024

    /// Adds `source` under `key` (replacing an earlier one with that key). Newer sources are asked first.
    public static func register(_ source: any MusicSampleSource, key: String) {
        state.lock.withLock {
            state.sources.removeAll { $0.key == key }
            state.sources.append((key, source))
            if state.sources.count > 16 { state.sources.removeFirst(state.sources.count - 16) }
        }
    }

    public static func unregister(key: String) {
        state.lock.withLock { state.sources.removeAll { $0.key == key } }
    }

    /// Drops every decoded sample.
    public static func clearCache() {
        state.lock.withLock {
            state.cache.removeAll()
            state.cachedFrames = 0
        }
    }

    /// `path` without a leading `Assets/` or slashes.
    public static func normalized(_ path: String) -> String {
        var p = path.trimmingCharacters(in: .whitespaces)
        while p.hasPrefix("/") { p.removeFirst() }
        if p.hasPrefix("Assets/") { p = String(p.dropFirst("Assets/".count)) }
        return p
    }

    /// The bytes of the sample at `path`: from `source` first, then the registered sources (newest first).
    public static func data(forPath path: String, source: (any MusicSampleSource)? = nil) -> Data? {
        let path = normalized(path)
        guard !path.isEmpty else { return nil }
        if let data = source?.data(forPath: path) { return data }
        let sources = state.lock.withLock { state.sources.map(\.source) }
        for registered in sources.reversed() {
            if let data = registered.data(forPath: path) { return data }
        }
        return nil
    }

    /// The decoded sample at `path`, or why it can't be played.
    public static func sample(_ path: String, source: (any MusicSampleSource)? = nil) -> Result<MusicSampleData, AudioError> {
        let path = normalized(path)
        guard let bytes = data(forPath: path, source: source) else { return .failure(AudioError("sample \"\(path)\" not found")) }
        let hash = contentHash(bytes)
        if let hit = state.lock.withLock({ state.cache[path] }), hit.hash == hash { return .success(hit.data) }
        let decoded: MusicSampleData
        do { decoded = try MusicSampleData(decoding: bytes) } catch {
            return .failure(AudioError("sample \"\(path)\" can't be decoded: \(error)"))
        }
        guard decoded.frameCount > 0 else { return .failure(AudioError("sample \"\(path)\" is empty")) }
        state.lock.withLock {
            if state.cachedFrames + decoded.frameCount > cacheLimitFrames {
                state.cache.removeAll()
                state.cachedFrames = 0
            }
            state.cache[path] = (hash, decoded)
            state.cachedFrames += decoded.frameCount * (decoded.isStereo ? 2 : 1)
        }
        return .success(decoded)
    }

    /// FNV-1a over 8-byte words (fast enough to run on every load).
    static func contentHash(_ data: Data) -> UInt64 {
        var h: UInt64 = 0xcbf2_9ce4_8422_2325 ^ UInt64(data.count)
        data.withUnsafeBytes { raw in
            let words = raw.count / 8
            for i in 0..<words {
                h = (h ^ raw.loadUnaligned(fromByteOffset: i * 8, as: UInt64.self)) &* 0x100_0000_01b3
            }
            for i in (words * 8)..<raw.count { h = (h ^ UInt64(raw[i])) &* 0x100_0000_01b3 }
        }
        return h
    }
}

// MARK: - Playback

/// A zone ready to play: its sample decoded and its settings resolved.
struct MusicLoadedZone {
    let data: MusicSampleData
    /// The root note with the zone's tuning (fractional).
    let root: Float
    let low: Int, high: Int, velocityLow: Int, velocityHigh: Int
    /// 0 one-shot, 1 loop, 2 loop until released.
    let loopMode: Int
    let loopStart: Double, loopEnd: Double
    let gain: Float
    let panL: Float, panR: Float
    let attack: Float, hold: Float, decay: Float, sustain: Float, release: Float
    /// The zone's round-robin takes (loaded), played in turn after the zone itself.
    var takes: [MusicLoadedZone] = []

    /// How many recordings the zone cycles through (itself and its takes).
    var takeCount: Int { takes.count + 1 }

    /// Take `n` of the cycle (0 is the zone itself).
    func take(_ n: Int) -> MusicLoadedZone { n % takeCount == 0 ? self : takes[n % takeCount - 1] }

    init(zone: MusicSampleZone, data: MusicSampleData, tweaks: MusicSynthTweaks?) {
        self.data = data
        root = Float(zone.rootMIDI) - (zone.tune ?? 0) / 100
        low = zone.lowMIDI
        high = zone.highMIDI
        velocityLow = zone.velocityLow ?? 0
        velocityHigh = zone.velocityHigh ?? 127
        let frames = data.frameCount
        let start = min(max(zone.loopStart ?? 0, 0), max(frames - 1, 0))
        let end = min(max(zone.loopEnd ?? frames, start + 1), frames)
        loopMode = zone.loops && end - start >= 2 ? (zone.loopUntilRelease == true ? 2 : 1) : 0
        loopStart = Double(start)
        loopEnd = Double(end)
        gain = pow(10, (zone.gain ?? 0) / 20)
        let pan = min(max(zone.pan ?? 0, -1), 1)
        panL = min(1 - pan, 1)
        panR = min(1 + pan, 1)
        // The track's tweaks win, then the zone's envelope, then the sampler's defaults.
        let base = MusicSampler.baseSynth
        attack = max(tweaks?.attack ?? zone.attack ?? base.attack, 0.0005)
        hold = max(zone.hold ?? 0, 0)
        decay = max(tweaks?.decay ?? zone.decay ?? base.decay, 0.001)
        sustain = min(max(tweaks?.sustain ?? zone.sustain ?? base.sustain, 0), 1)
        release = max(tweaks?.release ?? zone.release ?? base.release, 0.005)
    }

    /// A one-shot drum sample (no envelope beyond a short release when choked).
    init(drum zone: MusicSampleZone, data: MusicSampleData) {
        var z = zone
        z.root = "60"
        self.init(zone: z, data: data, tweaks: nil)
    }
}

/// A track's sampled instrument with its samples loaded.
struct MusicSamplerPlayback {
    var zones: [MusicLoadedZone] = []
    /// By `MusicDrum` index (`allCases` order): the drum's zone, then its velocity layers (empty: the synth drum plays).
    var drums: [[MusicLoadedZone]] = Array(repeating: [], count: MusicDrum.allCases.count)

    /// Which of `drum`'s zones (`drums[drum]` index) plays at `velocity` (0...1): the one whose
    /// range holds it, else the closest range. Nil when the drum has no samples.
    func drumZone(_ drum: Int, velocity: Float) -> Int? {
        let layers = drums[drum]
        guard !layers.isEmpty else { return nil }
        let vel = min(max(Int((velocity * 127).rounded()), 0), 127)
        var best = 0, bestMiss = Int.max
        for (i, z) in layers.enumerated() {
            let miss = vel < z.velocityLow ? z.velocityLow - vel : (vel > z.velocityHigh ? vel - z.velocityHigh : 0)
            if miss < bestMiss { bestMiss = miss; best = i }
        }
        return best
    }

    /// The zones that play `midi` at `velocity` (0...1): every zone that covers it, else the nearest root.
    func zones(for midi: Int, velocity: Float) -> [Int] {
        let vel = min(max(Int((velocity * 127).rounded()), 0), 127)
        var hits: [Int] = []
        for (i, z) in zones.enumerated() where midi >= z.low && midi <= z.high && vel >= z.velocityLow && vel <= z.velocityHigh { hits.append(i) }
        if !hits.isEmpty { return hits }
        // No zone covers it: the closest one by key range (velocity matches preferred).
        var best = -1
        var bestScore = Int.max
        for (i, z) in zones.enumerated() {
            let keyDistance = midi < z.low ? z.low - midi : (midi > z.high ? midi - z.high : 0)
            let velocityMiss = vel >= z.velocityLow && vel <= z.velocityHigh ? 0 : 1
            let score = keyDistance * 4 + velocityMiss * 1000 + abs(Int(z.root.rounded()) - midi)
            if score < bestScore { bestScore = score; best = i }
        }
        return best >= 0 ? [best] : []
    }

    /// Loads `zone` and its round-robin takes (`drum`: as a one-shot drum sample). Takes that fail
    /// are left out with a warning; nil when the zone's own sample fails.
    static func loadZone(_ zone: MusicSampleZone, drum: Bool, tweaks: MusicSynthTweaks?, source: (any MusicSampleSource)?,
                         warnings: inout [String], track: String) -> MusicLoadedZone? {
        func one(_ z: MusicSampleZone) -> MusicLoadedZone? {
            switch MusicSampleLibrary.sample(z.sample, source: source) {
            case .success(let data): return drum ? MusicLoadedZone(drum: z, data: data) : MusicLoadedZone(zone: z, data: data, tweaks: tweaks)
            case .failure(let error): warnings.append("track \"\(track)\": \(error.description)"); return nil
            }
        }
        guard var loaded = one(zone) else { return nil }
        loaded.takes = zone.takes.compactMap(one)
        return loaded
    }

    /// Loads `track`'s samples; warnings name the samples that failed (those parts fall back to the synth).
    static func load(_ track: MusicTrack, source: (any MusicSampleSource)?) -> (MusicSamplerPlayback?, [String]) {
        guard let sampler = track.samples, !sampler.isEmpty else { return (nil, []) }
        var playback = MusicSamplerPlayback()
        var warnings: [String] = []
        if track.isDrums {
            for (name, zone) in (sampler.drums ?? [:]).sorted(by: { $0.key < $1.key }) {
                guard let drum = MusicDrum.named(name), let index = MusicDrum.allCases.firstIndex(of: drum) else { continue }
                var layers: [MusicLoadedZone] = []
                for z in [zone] + (zone.layers ?? []) {
                    if let loaded = loadZone(z, drum: true, tweaks: nil, source: source, warnings: &warnings, track: track.name) { layers.append(loaded) }
                }
                if layers.isEmpty { warnings.append("track \"\(track.name)\": the synth \(name) plays") }
                playback.drums[index] = layers
            }
            return (playback.drums.contains { !$0.isEmpty } ? playback : nil, warnings)
        }
        for zone in sampler.zones ?? [] {
            if let loaded = loadZone(zone, drum: false, tweaks: track.synth, source: source, warnings: &warnings, track: track.name) {
                playback.zones.append(loaded)
            }
        }
        if playback.zones.isEmpty {
            if !(sampler.zones ?? []).isEmpty { warnings.append("track \"\(track.name)\": no sample loaded; the \(track.instrument) synth plays") }
            return (nil, warnings)
        }
        return (playback, warnings)
    }
}

/// One sounding note of a sample zone: Hermite-interpolated playback with loop, envelope,
/// the track's filter and vibrato, and the same sends as a synth voice.
struct MusicSampleVoice {
    private let zone: MusicLoadedZone
    private let synth: MusicSynth
    private let sampleRate: Float
    /// Frames of the file per output frame at the root pitch, and the pitch ratio of the note.
    private let baseStep: Double
    private let midi: Float
    private let level: Float
    private let holdSamples: Int
    private let gainL: Float, gainR: Float
    private let sendReverb: Float, sendDelay: Float
    /// Set on drum voices (for hat choking).
    let drum: MusicDrum?

    private var position: Double = 0
    private var age = 0
    private var env: Float = 0
    private var released = false
    private var releaseStart: Float = 0
    private var releaseAge = 0
    private var releaseLength: Float
    private var ic1L: Float = 0, ic2L: Float = 0, ic1R: Float = 0, ic2R: Float = 0
    private(set) var finished = false

    init(zone: MusicLoadedZone, synth: MusicSynth, midi: Int, velocity: Float, holdSeconds: Double, sampleRate: Float,
         gainL: Float, gainR: Float, sendReverb: Float, sendDelay: Float, drum: MusicDrum? = nil) {
        self.zone = zone
        self.synth = synth
        self.sampleRate = sampleRate
        self.midi = Float(midi)
        baseStep = zone.data.sampleRate / Double(sampleRate) * Double(exp2((Float(midi) - zone.root) / 12))
        level = synth.volume * velocity * zone.gain
        // Drums ring out whole: their note length doesn't cut them.
        holdSamples = drum != nil ? Int.max : max(Int(holdSeconds * Double(sampleRate)), 1)
        self.gainL = gainL * zone.panL
        self.gainR = gainR * zone.panR
        self.sendReverb = sendReverb
        self.sendDelay = sendDelay
        self.drum = drum
        releaseLength = zone.release * sampleRate
    }

    var isReleased: Bool { released || age >= holdSamples }

    /// Lets go now with a 5 ms fade (a closed hat stopping an open one).
    mutating func choke() {
        guard !finished else { return }
        releaseStart = env
        released = true
        releaseAge = 0
        releaseLength = sampleRate * 0.005
    }

    /// 4-point, 3rd-order Hermite.
    @inline(__always)
    private static func hermite(_ x0: Float, _ x1: Float, _ x2: Float, _ x3: Float, _ t: Float) -> Float {
        let c1 = 0.5 * (x2 - x0)
        let c2 = x0 - 2.5 * x1 + 2 * x2 - 0.5 * x3
        let c3 = 0.5 * (x3 - x0) + 1.5 * (x1 - x2)
        return ((c3 * t + c2) * t + c1) * t + x1
    }

    mutating func render(into out: UnsafeMutablePointer<Float>, reverb: UnsafeMutablePointer<Float>, delay: UnsafeMutablePointer<Float>,
                         offset: Int, frames: Int) {
        guard !finished else { return }
        let sr = sampleRate
        let useFilter = synth.cutoff > 0
        var g: Float = 1, k: Float = 2, a1: Float = 1, a2: Float = 0, a3: Float = 0
        let frameCount = zone.data.frameCount
        let lastFrame = frameCount - 1
        let attackS = zone.attack * sr, holdS = zone.hold * sr, decayS = zone.decay * sr
        let sustain = zone.sustain
        let stereo = zone.data.isStereo
        zone.data.left.withUnsafeBufferPointer { leftBuffer in
            zone.data.right.withUnsafeBufferPointer { rightBuffer in
                let left = leftBuffer.baseAddress!, right = rightBuffer.baseAddress!
                // Reads frame `i`, wrapping into the loop while it is active and treating frames past the end as silence.
                @inline(__always) func frame(_ i: Int, _ looping: Bool) -> (Float, Float) {
                    var j = i
                    if looping {
                        let ls = Int(zone.loopStart), le = Int(zone.loopEnd)
                        if j >= le { j = ls + (j - le) % max(le - ls, 1) }
                    }
                    if j < 0 { j = 0 }
                    if j > lastFrame { return (0, 0) }
                    return (left[j], right[j])
                }
                var n = 0
                while n < frames {
                    let count = min(16, frames - n)
                    let t = Float(age) / sr
                    var step = baseStep
                    if synth.vibrato > 0 {
                        let fade = synth.vibratoDelay > 0 ? min(max((t - synth.vibratoDelay) / max(synth.vibratoDelay, 0.05), 0), 1) : 1
                        step *= Double(exp2(synth.vibrato * fade * sin(2 * Float.pi * synth.vibratoRate * t) / 12))
                    }
                    if useFilter {
                        let fa = max(synth.filterAttack, 0.001)
                        var fenv: Float
                        if t < fa { fenv = t / fa } else {
                            fenv = synth.filterSustain + (1 - synth.filterSustain) * exp(-(t - fa) / max(synth.filterDecay, 0.001) * 3)
                        }
                        if released { fenv *= max(1 - Float(releaseAge) / max(releaseLength, 1), 0) }
                        let tracked = synth.cutoff * exp2(synth.keyTrack * (midi - 60) / 12)
                        let cutoff = min(max(tracked * exp2(synth.filterEnv * fenv), 30), sr * 0.45)
                        g = tan(Float.pi * cutoff / sr)
                        k = 2 - 1.9 * min(max(synth.resonance, 0), 1)
                        a1 = 1 / (1 + g * (g + k))
                        a2 = g * a1
                        a3 = g * a2
                    }
                    for i in 0..<count {
                        // Envelope: attack, hold, decay to sustain; release from where it is.
                        if !released && age >= holdSamples {
                            released = true
                            releaseStart = env
                            releaseAge = 0
                        }
                        if released {
                            env = releaseStart * max(1 - Float(releaseAge) / max(releaseLength, 1), 0)
                            releaseAge += 1
                            if Float(releaseAge) > releaseLength + 1 { finished = true; return }
                        } else {
                            let a = Float(age)
                            if a < attackS { env = a / attackS } else if a < attackS + holdS { env = 1 } else if sustain >= 1 { env = 1 } else {
                                env = sustain + (1 - sustain) * exp(-(a - attackS - holdS) / decayS * 4)
                                if sustain <= 0 && env < 0.0005 { finished = true; return }
                            }
                        }
                        // The sample.
                        let looping = zone.loopMode == 1 || (zone.loopMode == 2 && !released)
                        if looping && position >= zone.loopEnd {
                            position = zone.loopStart + (position - zone.loopEnd).truncatingRemainder(dividingBy: zone.loopEnd - zone.loopStart)
                        }
                        if !looping && position >= Double(frameCount) { finished = true; return }
                        let index = Int(position)
                        let frac = Float(position - Double(index))
                        var l: Float, r: Float
                        if index >= 1 && index + 2 <= lastFrame && (!looping || Double(index + 2) < zone.loopEnd) {
                            l = Self.hermite(left[index - 1], left[index], left[index + 1], left[index + 2], frac)
                            r = stereo ? Self.hermite(right[index - 1], right[index], right[index + 1], right[index + 2], frac) : l
                        } else {
                            let f0 = frame(index - 1, looping), f1 = frame(index, looping), f2 = frame(index + 1, looping), f3 = frame(index + 2, looping)
                            l = Self.hermite(f0.0, f1.0, f2.0, f3.0, frac)
                            r = stereo ? Self.hermite(f0.1, f1.1, f2.1, f3.1, frac) : l
                        }
                        position += step
                        if useFilter {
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
                        let amp = env * level
                        let ol = l * amp * gainL, or = r * amp * gainR
                        let j = offset + n + i
                        out[2 * j] += ol
                        out[2 * j + 1] += or
                        let mono = (ol + or) * 0.5
                        reverb[j] += mono * sendReverb
                        delay[j] += mono * sendDelay
                        age += 1
                    }
                    n += count
                }
            }
        }
    }
}
