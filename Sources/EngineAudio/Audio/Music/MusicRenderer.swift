#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Renders a `MusicBuild` to stereo samples, a block at a time, so it can stream: the note
// events of the whole song are laid out up front (cheap), then each `render` call plays only
// the voices sounding in that stretch. Synth voices and drum hits are mixed with their track's
// volume and pan into a dry bus and reverb / echo sends; the master adds a Freeverb-style
// reverb, a ping-pong echo, the volume and a look-ahead limiter that keeps peaks under -1 dBFS.
// `MusicDecoder` wraps it as an `AudioDecoder`, so `.music` files play like audio files.

/// A note scheduled in the song.
struct MusicEvent {
    var sample: Int
    var holdSeconds: Double
    var track: Int
    var midi: Int
    var drum: MusicDrum?
    var velocity: Float
}

public final class MusicRenderer {
    public let build: MusicBuild
    public let sampleRate: Int
    /// The song's length in frames.
    public let frameCount: Int
    /// How many notes the song plays.
    public var eventCount: Int { events.count }
    /// Samples that couldn't be loaded (their tracks play the synth instead).
    public private(set) var sampleWarnings: [String] = []

    private let events: [MusicEvent]
    private struct TrackMix {
        var synth: MusicSynth
        var kit: MusicDrumKit?
        var gainL: Float
        var gainR: Float
        var reverb: Float
        var delay: Float
        /// The track's sampled instrument (MusicSamples.swift), when its samples loaded.
        var sampler: MusicSamplerPlayback?
        var samplerSynth: MusicSynth
    }
    private let mixes: [TrackMix]
    private var cursor = 0
    /// Frames handed out, and the song frame the next block starts at.
    private var position = 0
    private var renderPosition = 0
    private var block: [Float]
    private var blockRead = 0
    private var blockFill = 0
    private var synthVoices: [MusicSynthVoice] = []
    private var drumVoices: [MusicDrumVoice] = []
    private var sampleVoices: [MusicSampleVoice] = []
    /// Round robins: how many notes each sample zone has played (by `roundRobinKey`), so the next
    /// note plays its next take. Starts empty on every render, so output is deterministic.
    private var roundRobinCounts: [Int: Int] = [:]
    private var eventSeed: UInt64
    // Buses for one block.
    private let blockSize = 256
    private var dry: [Float]
    private var reverbSend: [Float]
    private var delaySend: [Float]
    private var reverb: MusicReverb
    private var echo: MusicEcho
    private var limiter: MusicLimiter
    private let masterVolume: Float
    private let reverbMix: Float
    private let delayMix: Float
    /// Most synth voices at once (the oldest released ones are cut first).
    public static let maxVoices = 64

    /// `samples` is asked for sample files first, then `MusicSampleLibrary`'s registered sources.
    public init(build: MusicBuild, samples: (any MusicSampleSource)? = nil) {
        self.build = build
        sampleRate = build.clampedSampleRate
        let sr = Double(sampleRate)
        let spb = build.secondsPerBeat
        let duration = min(build.duration, MusicBuild.maxDuration)
        frameCount = Int(duration * sr)
        eventSeed = UInt64(bitPattern: Int64(build.seed)) &* 0x2545F4914F6CDD1D
        // Mix settings per track.
        var sampleWarnings: [String] = []
        mixes = build.tracks.map { track in
            let synth = (track.synth ?? MusicSynthTweaks()).applied(to: MusicSynth.preset(named: track.instrument) ?? MusicInstruments.lead.synth)
            let pan = min(max(track.pan ?? 0, -1), 1)
            let volume = min(max(track.volume ?? 0.8, 0), 1.5)
            let angle = (pan + 1) * Float.pi / 4
            let kit = MusicDrumKit(rawValue: track.instrument)
            let (sampler, warnings) = MusicSamplerPlayback.load(track, source: samples)
            sampleWarnings += warnings
            let samplerSynth = (track.synth ?? MusicSynthTweaks()).applied(to: MusicSampler.baseSynth)
            let reverbDefault = kit != nil ? 0.1 : (sampler != nil ? samplerSynth.reverb : synth.reverb)
            return TrackMix(synth: synth, kit: kit, gainL: cos(angle) * volume * 1.414, gainR: sin(angle) * volume * 1.414,
                            reverb: min(max(track.reverb ?? reverbDefault, 0), 1),
                            delay: min(max(track.delay ?? 0, 0), 1), sampler: sampler, samplerSynth: samplerSynth)
        }
        self.sampleWarnings = sampleWarnings
        for warning in sampleWarnings { EngineLog.warning("Music: \(warning)", category: .audio) }
        // Lay out every note.
        var events: [MusicEvent] = []
        var occurrences: [String: Int] = [:]
        let timeline = build.timeline
        let swing = min(max(build.swing ?? 0, 0), 1)
        for (index, entry) in timeline.enumerated() {
            let occurrence = occurrences[entry.section.name, default: 0]
            occurrences[entry.section.name] = occurrence + 1
            for (t, track) in build.tracks.enumerated() {
                let notes = build.notes(of: track, in: entry.section, occurrence: occurrence, first: index == 0, last: index == timeline.count - 1)
                for note in notes {
                    var beat = Double(entry.start + note.start)
                    if swing > 0 {
                        let frac = beat - beat.rounded(.down)
                        if abs(frac - 0.5) < 0.01 { beat += Double(swing) / 6 }
                    }
                    let sample = Int(beat * spb * sr)
                    guard sample < frameCount else { continue }
                    events.append(MusicEvent(sample: sample, holdSeconds: Double(note.length) * spb, track: t, midi: note.midi,
                                             drum: note.drum, velocity: note.velocity))
                }
            }
        }
        events.sort { ($0.sample, $0.track, $0.midi) < ($1.sample, $1.track, $1.midi) }
        self.events = events
        dry = [Float](repeating: 0, count: blockSize * 2)
        block = [Float](repeating: 0, count: blockSize * 2)
        reverbSend = [Float](repeating: 0, count: blockSize)
        delaySend = [Float](repeating: 0, count: blockSize)
        let master = build.master ?? MusicMaster()
        reverb = MusicReverb(sampleRate: Float(sampleRate), size: min(max(master.reverbSize ?? 0.6, 0), 1))
        let delaySeconds = Float(Double(min(max(master.delayBeats ?? 0.75, 0.0625), 4)) * spb)
        echo = MusicEcho(sampleRate: Float(sampleRate), seconds: min(delaySeconds, 2), feedback: min(max(master.delayFeedback ?? 0.35, 0), 0.9))
        limiter = MusicLimiter(sampleRate: Float(sampleRate))
        // Headroom: a full arrangement at volume 0.8 sits around -16 dB RMS, so the limiter only
        // catches the loudest peaks.
        masterVolume = min(max(master.volume ?? 0.8, 0), 1.5) * 0.6
        reverbMix = min(max(master.reverbMix ?? 0.25, 0), 1) * 2
        delayMix = min(max(master.delayMix ?? 0.3, 0), 1)
    }

    /// Whether everything has been rendered.
    public var isAtEnd: Bool { position >= frameCount }

    /// Back to the start. With `keepTails` (a loop) notes still ringing and the reverb carry on
    /// into the new start, so the loop point is seamless; without, it starts clean.
    public func rewind(keepTails: Bool = true) {
        cursor = 0
        position = 0
        renderPosition = 0
        blockRead = 0
        blockFill = 0
        if !keepTails {
            synthVoices.removeAll()
            drumVoices.removeAll()
            sampleVoices.removeAll()
            roundRobinCounts.removeAll()
            reverb.clear()
            echo.clear()
            limiter.clear()
        }
    }

    /// Renders up to `frames` stereo frames (interleaved) into `out`. Returns the frames written; 0 at the end.
    @discardableResult
    public func render(into out: UnsafeMutablePointer<Float>, frames: Int) -> Int {
        let total = max(min(frames, frameCount - position), 0)
        var done = 0
        // Always render whole blocks on a fixed grid, so the samples don't depend on how the
        // song is read (one call or many small ones). The last block stops at the end of the
        // song: rendering past it would move ringing notes and the effects ahead of what was
        // heard, and a loop that rewinds (keeping tails) would jump there, a click.
        while done < total {
            if blockRead >= blockFill {
                let frames = min(blockSize, frameCount - renderPosition)
                block.withUnsafeMutableBufferPointer { renderBlock(into: $0.baseAddress!, frames: frames) }
                blockRead = 0
                blockFill = frames
            }
            let n = min(blockFill - blockRead, total - done)
            for i in 0..<(2 * n) { out[2 * done + i] = block[2 * blockRead + i] }
            blockRead += n
            done += n
            position += n
        }
        return total
    }

    /// The whole song (interleaved stereo), from the start.
    public func renderAll() -> [Float] {
        rewind(keepTails: false)
        var samples = [Float](repeating: 0, count: frameCount * 2)
        samples.withUnsafeMutableBufferPointer { buffer in
            guard let base = buffer.baseAddress else { return }
            _ = render(into: base, frames: frameCount)
        }
        return samples
    }

    /// After the end: renders `frames` more frames with no new notes (ringing notes, reverb and
    /// echo dying away), for exports with a tail. Returns `frames`.
    @discardableResult
    public func renderTail(into out: UnsafeMutablePointer<Float>, frames: Int) -> Int {
        var done = 0
        while done < frames {
            if blockRead >= blockFill {
                block.withUnsafeMutableBufferPointer { renderBlock(into: $0.baseAddress!, frames: blockSize) }
                blockRead = 0
                blockFill = blockSize
            }
            let n = min(blockFill - blockRead, frames - done)
            for i in 0..<(2 * n) { out[2 * done + i] = block[2 * blockRead + i] }
            blockRead += n
            done += n
        }
        return frames
    }

    /// Where a zone's round-robin count is kept: per track, and per drum or key zone.
    private static func roundRobinKey(track: Int, drum: Int?, zone: Int) -> Int {
        track << 24 | (drum.map { ($0 + 1) << 12 } ?? 0) | zone
    }

    /// The take of `zone` the next note plays (itself, then each round robin in turn).
    private func nextTake(of zone: MusicLoadedZone, key: Int) -> MusicLoadedZone {
        guard !zone.takes.isEmpty else { return zone }
        let n = roundRobinCounts[key, default: 0]
        roundRobinCounts[key] = n + 1
        return zone.take(n)
    }

    private func renderBlock(into out: UnsafeMutablePointer<Float>, frames: Int) {
        let sr = Float(sampleRate)
        dry.withUnsafeMutableBufferPointer { d in
            reverbSend.withUnsafeMutableBufferPointer { rv in
                delaySend.withUnsafeMutableBufferPointer { dl in
                    let dryP = d.baseAddress!, revP = rv.baseAddress!, delP = dl.baseAddress!
                    for i in 0..<(frames * 2) { dryP[i] = 0 }
                    for i in 0..<frames { revP[i] = 0; delP[i] = 0 }
                    // Voices already sounding.
                    for v in synthVoices.indices { synthVoices[v].render(into: dryP, reverb: revP, delay: delP, offset: 0, frames: frames) }
                    for v in drumVoices.indices { drumVoices[v].render(into: dryP, reverb: revP, offset: 0, frames: frames) }
                    for v in sampleVoices.indices { sampleVoices[v].render(into: dryP, reverb: revP, delay: delP, offset: 0, frames: frames) }
                    // Notes starting in this block, from their first sample.
                    let end = renderPosition + frames
                    while cursor < events.count && events[cursor].sample < end {
                        let e = events[cursor]
                        cursor += 1
                        let offset = max(e.sample - renderPosition, 0)
                        let mix = mixes[e.track]
                        eventSeed = eventSeed &+ 0x9E3779B97F4A7C15
                        if let kit = mix.kit {
                            let drum = e.drum ?? MusicDrum.fromMIDI(e.midi)
                            // A closed (or pedal) hat chokes an open one.
                            if drum == .closedHat || drum == .pedalHat {
                                for v in drumVoices.indices where drumVoices[v].drum == .openHat { drumVoices[v].choke() }
                                for v in sampleVoices.indices where sampleVoices[v].drum == .openHat { sampleVoices[v].choke() }
                            }
                            let drumIndex = MusicDrum.allCases.firstIndex(of: drum) ?? 0
                            if let sampler = mix.sampler, let layer = sampler.drumZone(drumIndex, velocity: e.velocity) {
                                let zone = nextTake(of: sampler.drums[drumIndex][layer], key: Self.roundRobinKey(track: e.track, drum: drumIndex, zone: layer))
                                var voice = MusicSampleVoice(zone: zone, synth: mix.samplerSynth, midi: 60, velocity: e.velocity, holdSeconds: 0,
                                                             sampleRate: sr, gainL: mix.gainL * (1 - max(drum.pan, 0)),
                                                             gainR: mix.gainR * (1 + min(drum.pan, 0)), sendReverb: mix.reverb, sendDelay: mix.delay,
                                                             drum: drum)
                                voice.render(into: dryP, reverb: revP, delay: delP, offset: offset, frames: frames - offset)
                                sampleVoices.append(voice)
                                continue
                            }
                            var voice = MusicDrumVoice(drum: drum, kit: kit, velocity: e.velocity, sampleRate: sr, gainL: mix.gainL,
                                                       gainR: mix.gainR, sendReverb: mix.reverb, seed: eventSeed)
                            voice.render(into: dryP, reverb: revP, offset: offset, frames: frames - offset)
                            drumVoices.append(voice)
                        } else if let sampler = mix.sampler {
                            let midi = e.midi + 12 * mix.samplerSynth.octave
                            for z in sampler.zones(for: midi, velocity: e.velocity) {
                                let zone = nextTake(of: sampler.zones[z], key: Self.roundRobinKey(track: e.track, drum: nil, zone: z))
                                var voice = MusicSampleVoice(zone: zone, synth: mix.samplerSynth, midi: midi, velocity: e.velocity,
                                                             holdSeconds: e.holdSeconds, sampleRate: sr, gainL: mix.gainL, gainR: mix.gainR,
                                                             sendReverb: mix.reverb, sendDelay: mix.delay)
                                voice.render(into: dryP, reverb: revP, delay: delP, offset: offset, frames: frames - offset)
                                sampleVoices.append(voice)
                            }
                        } else {
                            var voice = MusicSynthVoice(synth: mix.synth, midi: e.midi, velocity: e.velocity, holdSeconds: e.holdSeconds,
                                                        sampleRate: sr, gainL: mix.gainL, gainR: mix.gainR, sendReverb: mix.reverb,
                                                        sendDelay: mix.delay, track: e.track, seed: eventSeed)
                            voice.render(into: dryP, reverb: revP, delay: delP, offset: offset, frames: frames - offset)
                            synthVoices.append(voice)
                        }
                    }
                    synthVoices.removeAll { $0.finished }
                    drumVoices.removeAll { $0.finished }
                    sampleVoices.removeAll { $0.finished }
                    if sampleVoices.count > Self.maxVoices {
                        // As for synth voices: the oldest released first, then the oldest.
                        var excess = sampleVoices.count - Self.maxVoices
                        var i = 0
                        while excess > 0 && i < sampleVoices.count {
                            if sampleVoices[i].isReleased { sampleVoices.remove(at: i); excess -= 1 } else { i += 1 }
                        }
                        if excess > 0 { sampleVoices.removeFirst(excess) }
                    }
                    if synthVoices.count > Self.maxVoices {
                        // Cut the oldest released voices first, then the oldest.
                        var excess = synthVoices.count - Self.maxVoices
                        var i = 0
                        while excess > 0 && i < synthVoices.count {
                            if synthVoices[i].isReleased { synthVoices.remove(at: i); excess -= 1 } else { i += 1 }
                        }
                        if excess > 0 { synthVoices.removeFirst(excess) }
                    }
                    if drumVoices.count > 32 { drumVoices.removeFirst(drumVoices.count - 32) }
                    // Master: effects, volume, limiter.
                    for i in 0..<frames {
                        let (rl, rr) = reverb.process(revP[i])
                        let (el, er) = echo.process(delP[i])
                        var l = dryP[2 * i] + rl * reverbMix + el * delayMix
                        var r = dryP[2 * i + 1] + rr * reverbMix + er * delayMix
                        l *= masterVolume
                        r *= masterVolume
                        let (ol, or) = limiter.process(l, r)
                        out[2 * i] = ol
                        out[2 * i + 1] = or
                    }
                }
            }
        }
        renderPosition += frames
    }
}

// MARK: - Effects

/// A small Freeverb: eight damped combs and four all-passes per channel, mono in, stereo out.
struct MusicReverb {
    private var combs: [[Float]]
    private var combIndex: [Int]
    private var combStore: [Float]
    private var allpasses: [[Float]]
    private var allIndex: [Int]
    private let feedback: Float
    private let damp: Float = 0.35

    init(sampleRate: Float, size: Float) {
        let scale = sampleRate / 44100
        let combTunings = [1116, 1188, 1277, 1356, 1422, 1491, 1557, 1617]
        let allTunings = [556, 441, 341, 225]
        combs = (combTunings.map { Int(Float($0) * scale) } + combTunings.map { Int(Float($0 + 23) * scale) }).map { [Float](repeating: 0, count: max($0, 1)) }
        combIndex = [Int](repeating: 0, count: 16)
        combStore = [Float](repeating: 0, count: 16)
        allpasses = (allTunings.map { Int(Float($0) * scale) } + allTunings.map { Int(Float($0 + 23) * scale) }).map { [Float](repeating: 0, count: max($0, 1)) }
        allIndex = [Int](repeating: 0, count: 8)
        feedback = 0.7 + 0.28 * size
    }

    mutating func clear() {
        for i in combs.indices { for j in combs[i].indices { combs[i][j] = 0 } }
        for i in allpasses.indices { for j in allpasses[i].indices { allpasses[i][j] = 0 } }
        for i in combStore.indices { combStore[i] = 0 }
    }

    mutating func process(_ input: Float) -> (Float, Float) {
        let x = input * 0.03
        var outL: Float = 0, outR: Float = 0
        for c in 0..<16 {
            let idx = combIndex[c]
            let y = combs[c][idx]
            combStore[c] = y * (1 - damp) + combStore[c] * damp
            combs[c][idx] = x + combStore[c] * feedback
            combIndex[c] = idx + 1 == combs[c].count ? 0 : idx + 1
            if c < 8 { outL += y } else { outR += y }
        }
        for a in 0..<8 {
            let idx = allIndex[a]
            let b = allpasses[a][idx]
            let input = a < 4 ? outL : outR
            let y = -input + b
            allpasses[a][idx] = input + b * 0.5
            allIndex[a] = idx + 1 == allpasses[a].count ? 0 : idx + 1
            if a < 4 { outL = y } else { outR = y }
        }
        return (outL, outR)
    }
}

/// A ping-pong echo with a darkening feedback path.
struct MusicEcho {
    private var left: [Float]
    private var right: [Float]
    private var index = 0
    private let feedback: Float
    private var lowL: Float = 0, lowR: Float = 0

    init(sampleRate: Float, seconds: Float, feedback: Float) {
        let n = max(Int(seconds * sampleRate), 1)
        left = [Float](repeating: 0, count: n)
        right = [Float](repeating: 0, count: n)
        self.feedback = feedback
    }

    mutating func clear() {
        for i in left.indices { left[i] = 0; right[i] = 0 }
        lowL = 0
        lowR = 0
    }

    mutating func process(_ input: Float) -> (Float, Float) {
        let dl = left[index], dr = right[index]
        lowL += 0.35 * (dl - lowL)
        lowR += 0.35 * (dr - lowR)
        left[index] = input + lowR * feedback
        right[index] = lowL * feedback
        index = index + 1 == left.count ? 0 : index + 1
        return (dl, dr)
    }
}

/// A look-ahead peak limiter: the gain falls before a peak arrives and recovers slowly, keeping
/// the output under the ceiling without clipping.
struct MusicLimiter {
    private var delayL: [Float]
    private var delayR: [Float]
    private var index = 0
    private var gain: Float = 1
    private var peaks: [Float]
    private let attack: Float
    private let releaseCoefficient: Float
    let ceiling: Float = 0.89

    init(sampleRate: Float) {
        let n = max(Int(sampleRate * 0.003), 8)
        delayL = [Float](repeating: 0, count: n)
        delayR = [Float](repeating: 0, count: n)
        peaks = [Float](repeating: 0, count: n)
        attack = 1 / Float(n)
        releaseCoefficient = 1 - exp(-1 / (0.2 * sampleRate))
    }

    mutating func clear() {
        for i in delayL.indices { delayL[i] = 0; delayR[i] = 0; peaks[i] = 0 }
        gain = 1
    }

    mutating func process(_ l: Float, _ r: Float) -> (Float, Float) {
        let outL = delayL[index], outR = delayR[index]
        delayL[index] = l
        delayR[index] = r
        peaks[index] = max(abs(l), abs(r))
        index = index + 1 == delayL.count ? 0 : index + 1
        // The loudest sample within the look-ahead window sets the target.
        var peak: Float = 0
        for p in peaks where p > peak { peak = p }
        let target = peak > ceiling ? ceiling / peak : 1
        // Down fast enough to reach the target well inside the look-ahead; back up slowly.
        if target < gain { gain = max(gain - max((gain - target) * 0.15, attack * 0.25), target) } else { gain += (target - gain) * releaseCoefficient }
        let a = min(max(outL * gain, -ceiling), ceiling)
        let b = min(max(outR * gain, -ceiling), ceiling)
        return (a, b)
    }
}

// MARK: - Decoder and helpers

/// Plays a `MusicBuild` as an `AudioDecoder`, rendering as it is read (so a `.music` file
/// streams without rendering the whole song first). Looping keeps ringing notes across the loop point.
public final class MusicDecoder: AudioDecoder {
    public let channelCount = 2
    public let sampleRate: Double
    public var frameCount: Int? { renderer.frameCount }
    public let renderer: MusicRenderer

    public init(build: MusicBuild, samples: (any MusicSampleSource)? = nil) {
        renderer = MusicRenderer(build: build, samples: samples)
        sampleRate = Double(renderer.sampleRate)
    }

    public convenience init(data: Data, samples: (any MusicSampleSource)? = nil) throws {
        let build: MusicBuild
        do { build = try MusicBuild.decode(data) } catch {
            throw AudioError("Not a music build (.music) file: \(error)")
        }
        self.init(build: build, samples: samples)
    }

    public func read(into buffer: UnsafeMutablePointer<Float>, frames: Int) throws -> Int {
        renderer.render(into: buffer, frames: frames)
    }

    public func rewind() throws { renderer.rewind(keepTails: true) }
}

extension MusicBuild {
    /// The whole song as interleaved stereo samples (a pure function of the file).
    public func render() -> [Float] { MusicRenderer(build: self).renderAll() }

    /// The song as a stereo `SoundBuffer`.
    public func soundBuffer(name: String = "") -> SoundBuffer {
        SoundBuffer(samples: render(), channelCount: 2, sampleRate: Double(clampedSampleRate), name: name)
    }

    /// The song with only `section` in its arrangement (to preview one section); nil if there's no such section.
    public func only(section name: String) -> MusicBuild? {
        guard section(named: name) != nil else { return nil }
        var copy = self
        copy.arrangement = [name]
        return copy
    }

    /// The song from the `index`th entry of the arrangement on.
    public func starting(at index: Int) -> MusicBuild {
        var copy = self
        let order = playOrder.map(\.name)
        guard index > 0, index < order.count else { return copy }
        copy.arrangement = Array(order[index...])
        return copy
    }
}

extension MusicBuild {
    /// The whole song as a 16-bit stereo WAV file.
    public func wavData() -> Data { WAVWriter.encode(render(), channelCount: 2, sampleRate: clampedSampleRate) }
}
