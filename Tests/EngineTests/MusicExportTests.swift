import Foundation
import Testing
@testable import EngineAudio

// Songs rendered to WAV: loops, tails, sections, formats, sample rates, progress and cancel.

@Suite struct MusicExportTests {
    /// Two short sections at a fast tempo and a low sample rate, so debug renders stay quick.
    static func song() -> MusicBuild {
        MusicBuild(tempo: 240, sections: [MusicSection(name: "a", bars: 1, progression: "I"), MusicSection(name: "b", bars: 1, progression: "V")],
                   tracks: [MusicTrack(name: "Keys", instrument: "keys", pattern: MusicPattern(kind: "chords", style: "block", rate: 4))],
                   sampleRate: 16000)
    }

    @Test func loopsTailSectionsAndFormats() throws {
        let build = Self.song()
        let plain = try #require(try MusicWAVExport.render(build))
        #expect(plain == MusicRenderer(build: build).renderAll())
        // Two loops and half a second of tail: the second loop carries the first's ringing notes.
        let options = MusicWAVExportOptions(loops: 2, tail: 0.5)
        let looped = try #require(try MusicWAVExport.render(build, options))
        let frames = MusicRenderer(build: build).frameCount
        #expect(looped.count == 2 * (2 * frames + 8000))
        #expect(MusicWAVExport.frameCount(build, options) == 2 * frames + 8000)
        #expect(Array(looped.prefix(2 * frames)) == plain)
        #expect(looped.suffix(8000 * 2).contains { abs($0) > 1e-4 })  // the tail rings
        #expect(looped.allSatisfy { abs($0) <= 1 })

        // One section, float, another rate.
        let data = try #require(try MusicWAVExport.wavData(build, MusicWAVExportOptions(section: "b", format: .float32, sampleRate: 8000)))
        let decoded = try WAVDecoder(data: data)
        #expect(decoded.sampleRate == 8000 && decoded.channelCount == 2)
        #expect(decoded.frameCount == Int(build.only(section: "b")!.duration * 8000))
        let pcm = try #require(try MusicWAVExport.wavData(build))
        #expect(pcm.count == 44 + 2 * 2 * frames)
        #expect(throws: (any Error).self) { try MusicWAVExport.render(build, MusicWAVExportOptions(section: "nowhere")) }
        #expect(throws: (any Error).self) { try MusicWAVExport.render(build, MusicWAVExportOptions(sampleRate: 100)) }
    }

    /// A loop's seam: the song's length isn't a whole number of render blocks, and its first bar is
    /// silent, so the start of the second pass must be exactly the first pass ringing on (no jump).
    @Test func loopSeamContinuesTheTails() throws {
        let build = MusicBuild(tempo: 230, sections: [MusicSection(name: "rest", bars: 1, progression: "I", tracks: ["Keys": MusicSectionTrack(mute: true)]),
                                                     MusicSection(name: "play", bars: 1, progression: "V")],
                               tracks: [MusicTrack(name: "Keys", instrument: "keys", pattern: MusicPattern(kind: "chords", style: "block", rate: 1))],
                               sampleRate: 16000)
        let reference = MusicRenderer(build: build)
        let frames = reference.frameCount
        #expect(frames % 256 != 0)
        let seam = 2000
        var played = [Float](repeating: 0, count: 2 * frames), tail = [Float](repeating: 0, count: 2 * seam)
        reference.render(into: &played, frames: frames)
        reference.renderTail(into: &tail, frames: seam)
        #expect(tail.contains { abs($0) > 1e-3 })  // notes still ring at the end

        // Read as a stream would, in odd-sized pieces, then loop.
        let looping = MusicRenderer(build: build)
        var chunk = [Float](repeating: 0, count: 2 * 300)
        while looping.render(into: &chunk, frames: 300) > 0 {}
        looping.rewind(keepTails: true)
        var second = [Float](repeating: 0, count: 2 * seam)
        looping.render(into: &second, frames: seam)
        #expect(second == tail)
    }

    @Test func progressAndCancel() throws {
        let build = Self.song()
        var reports: [Double] = []
        _ = try MusicWAVExport.render(build) { reports.append($0); return true }
        #expect(!reports.isEmpty && reports == reports.sorted() && reports.last == 1)
        var calls = 0
        let cancelled = try MusicWAVExport.render(build, MusicWAVExportOptions(loops: 4)) { _ in calls += 1; return calls < 2 }
        #expect(cancelled == nil && calls == 2)
    }
}
