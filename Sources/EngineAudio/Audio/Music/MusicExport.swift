#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Songs rendered to WAV files: the whole song or one section, played a number of times (each
// repeat carries the previous one's ringing notes and reverb across the seam, like the looping
// stream), then an optional tail where the last notes and the reverb die away. 16-bit integer
// or 32-bit float, at the song's sample rate or another. Rendering reports its progress and can
// be cancelled, so the editor runs it off the main thread.

/// How `MusicWAVExport` renders a song.
public struct MusicWAVExportOptions: Codable, Equatable, Sendable {
    public enum Format: String, Codable, CaseIterable, Sendable {
        case pcm16, float32
    }

    /// Only this section instead of the arrangement.
    public var section: String?
    /// How many times it plays (default 1, at most 64).
    public var loops: Int?
    /// Seconds after the end for ringing notes and the reverb (default 0, at most 30).
    public var tail: Double?
    /// pcm16 (default) or float32.
    public var format: Format?
    /// Default the song's (8000...96000).
    public var sampleRate: Int?

    public init(section: String? = nil, loops: Int? = nil, tail: Double? = nil, format: Format? = nil, sampleRate: Int? = nil) {
        self.section = section
        self.loops = loops
        self.tail = tail
        self.format = format
        self.sampleRate = sampleRate
    }
}

public enum MusicWAVExport {
    /// The song the options play (one section or all, at the sample rate), or why not.
    public static func song(_ build: MusicBuild, _ options: MusicWAVExportOptions) throws -> MusicBuild {
        var song = build
        if let name = options.section {
            guard let only = build.only(section: name) else { throw MusicTheoryError("no section named \"\(name)\"") }
            song = only
        }
        if let rate = options.sampleRate {
            guard (8000...96000).contains(rate) else { throw MusicTheoryError("sample rate \(rate) is outside 8000...96000") }
            song.sampleRate = rate
        }
        return song
    }

    /// Frames the export will have.
    public static func frameCount(_ build: MusicBuild, _ options: MusicWAVExportOptions) -> Int {
        guard let song = try? song(build, options) else { return 0 }
        let loops = min(max(options.loops ?? 1, 1), 64)
        let frames = Int(min(song.duration, MusicBuild.maxDuration) * Double(song.clampedSampleRate))
        return frames * loops + Int(min(max(options.tail ?? 0, 0), 30) * Double(song.clampedSampleRate))
    }

    /// Interleaved stereo samples. `progress` is called every block with 0...1 and returns
    /// false to cancel (the result is then nil).
    public static func render(_ build: MusicBuild, _ options: MusicWAVExportOptions = MusicWAVExportOptions(),
                              progress: (Double) -> Bool = { _ in true }) throws -> [Float]? {
        let song = try song(build, options)
        let renderer = MusicRenderer(build: song)
        let loops = min(max(options.loops ?? 1, 1), 64)
        let tailFrames = Int(min(max(options.tail ?? 0, 0), 30) * Double(renderer.sampleRate))
        let total = renderer.frameCount * loops + tailFrames
        var samples = [Float](repeating: 0, count: total * 2)
        let chunk = 8192
        var written = 0
        let cancelled = samples.withUnsafeMutableBufferPointer { buffer -> Bool in
            guard let base = buffer.baseAddress else { return false }
            for loop in 0..<loops {
                if loop > 0 { renderer.rewind(keepTails: true) }
                while !renderer.isAtEnd {
                    let n = renderer.render(into: base + 2 * written, frames: min(chunk, total - written))
                    if n == 0 { break }
                    written += n
                    if !progress(Double(written) / Double(max(total, 1))) { return true }
                }
            }
            while written < total {
                let n = min(chunk, total - written)
                renderer.renderTail(into: base + 2 * written, frames: n)
                written += n
                if !progress(Double(written) / Double(max(total, 1))) { return true }
            }
            return false
        }
        return cancelled ? nil : samples
    }

    /// A WAV file of the song (see `render`); nil when cancelled.
    public static func wavData(_ build: MusicBuild, _ options: MusicWAVExportOptions = MusicWAVExportOptions(),
                               progress: (Double) -> Bool = { _ in true }) throws -> Data? {
        let song = try song(build, options)
        guard let samples = try render(build, options, progress: progress) else { return nil }
        return WAVWriter.encode(samples, channelCount: 2, sampleRate: song.clampedSampleRate,
                                encoding: options.format == .float32 ? .float32 : .pcm16)
    }
}
