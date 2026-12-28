import Foundation
import Testing
@testable import Engine

/// Build output read while the build runs, and SwiftPM's counts (BuildOutput.swift); where exports go.
@MainActor
struct BuildOutputTests {
    @Test func readsSwiftPMCounts() {
        #expect(BuildCount(line: "[312 / 1132] EngineRendering") == BuildCount(phase: .building, done: 312, total: 1132, item: "EngineRendering"))
        #expect(BuildCount(line: "[1 / 5]") == BuildCount(phase: .building, done: 1, total: 5))
        #expect(BuildCount(line: "[3/12] Compiling Game Player.swift") == BuildCount(phase: .building, done: 3, total: 12, item: "Compiling Game Player.swift"))
        #expect(BuildCount(line: "\u{1B}[1m[2 / 4] Game\u{1B}[0m") == BuildCount(phase: .building, done: 2, total: 4, item: "Game"))
        #expect(BuildCount(line: "[0/1] Planning build")?.phase == .planning)
        #expect(BuildCount(line: "[3 / 12] Game")?.step == "Compiling Game" && BuildCount(line: "[1 / 5]")?.step == "Compiling")
        #expect(BuildCount(line: "[3/12] Linking Game")?.step == "Linking Game")
        #expect(BuildCount(line: "[Provisioning 2 / 121]")?.phase == .planning)
        #expect(BuildCount(line: "[Pre-planning 1 / 1038]")?.phase == .planning)
        #expect(BuildCount(line: "[3/8864] Fetching swift-asn1, swift-metrics")?.phase == .fetching)
        for line in ["[Computing dependencies]", "Build complete! (27.56 sec)", "/a/b.swift:12:5: error: x[1/2]", "[5 / 0] x", "[9 / 3] x", ""] {
            #expect(BuildCount(line: line) == nil, "\(line)")
        }
    }

    @Test func splitsLines() {
        var lines = BuildOutput.LineSplitter()
        #expect(lines.add(Data("one\ntw".utf8)) == ["one"])
        #expect(lines.add(Data("o\r\nthree\rfo".utf8)) == ["two", "three"])
        #expect(lines.finish() == "fo" && lines.finish() == nil)
    }

    #if !os(Windows)
    /// Lines arrive while the command runs, and the collected output is the same as without an observer.
    @Test func reportsLinesWhileTheCommandRuns() {
        final class Seen: @unchecked Sendable {
            let lock = NSLock()
            var lines: [(BuildOutput.Event, Date)] = []
        }
        let seen = Seen(), command = ["sh", "-c", "echo '[1 / 2] A'; printf 'waiting...'; sleep 0.6; echo; echo oops >&2; printf end"]
        let folder = FileManager.default.temporaryDirectory
        let result = BuildOutput.$observer.withValue({ event in seen.lock.withLock { seen.lines.append((event, Date())) } }) {
            GameModuleBuilder.run(command, in: folder)
        }
        #expect(result.succeeded && result.output == "[1 / 2] A\nwaiting...\noops\nend")
        #expect(seen.lines.map(\.0) == [.line("[1 / 2] A"), .line("waiting..."), .line("oops"), .line("end")])
        #expect(seen.lines[2].1.timeIntervalSince(seen.lines[1].1) > 0.3)
        #expect(GameModuleBuilder.run(command, in: folder).output == result.output)
        #expect(seen.lines.count == 4)
    }
    #endif

    /// A project's relative paths start in its folder, also right after it was made.
    @Test func aNewProjectsPathsAreInsideIt() throws {
        let folder = URL(fileURLWithPath: NSTemporaryDirectory() + "BuildOutputTests-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let project = try Project.create(at: folder)
        for project in [project, try Project.open(at: folder)] {
            #expect(project.resolve("Build/x").path == project.root.path + "/Build/x")
            #expect(project.resolve("../Out").path == project.root.deletingLastPathComponent().path + "/Out")
            #expect(project.resolve("/abs").path == "/abs")
            #expect(GameExporter.defaultOutput(for: project).path.hasPrefix(project.root.path + "/Build/"))
        }
    }
}
