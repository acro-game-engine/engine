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
