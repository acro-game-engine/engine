import Foundation
import Testing
@testable import Engine

// How tools find the engine's package (GameExporter.isEnginePackage, enginePackage(above:) and
// enginePackage(forBuildIn:)): this repository itself, and the engine as a dependency of another
// package's build (the editor's or a game's), by path or as a SwiftPM checkout.

@Suite struct EnginePackageLookupTests {
    static let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()

    @Test func thisRepositoryIsTheEnginePackage() {
        #expect(GameExporter.isEnginePackage(Self.root))
        #expect(GameExporter.enginePackage(above: Self.root.appendingPathComponent("Sources/Engine/GameModule"))?.path == Self.root.standardizedFileURL.path)
        #expect(!GameExporter.isEnginePackage(Self.root.appendingPathComponent("Tests")))
    }

    /// A host package's scratch folder with `workspace-state.json` listing `dependencies`.
    private func scratch(_ dependencies: [[String: Any]]) throws -> (host: URL, scratch: URL) {
        let host = FileManager.default.temporaryDirectory.appendingPathComponent("EnginePackageLookupTests-\(UUID().uuidString)", isDirectory: true)
        let scratch = host.appendingPathComponent(".build", isDirectory: true)
        try FileManager.default.createDirectory(at: scratch.appendingPathComponent("arm64-apple-macosx/debug"), withIntermediateDirectories: true)
        let state: [String: Any] = ["object": ["artifacts": [], "dependencies": dependencies], "version": 7]
        try JSONSerialization.data(withJSONObject: state).write(to: scratch.appendingPathComponent("workspace-state.json"))
        return (host, scratch)
    }

    @Test func findsTheEngineAsAPathDependency() throws {
        let other = ["packageRef": ["identity": "swift-crypto", "kind": "remoteSourceControl", "location": "https://github.com/apple/swift-crypto.git"],
                     "state": ["name": "sourceControlCheckout"], "subpath": "swift-crypto"] as [String: Any]
        let engine = ["packageRef": ["identity": "engine", "kind": "fileSystem", "location": Self.root.path, "name": "Acro"],
                      "state": ["name": "fileSystem", "path": Self.root.path], "subpath": "engine"] as [String: Any]
        let (host, scratch) = try scratch([other, engine])
        defer { try? FileManager.default.removeItem(at: host) }
        let found = GameExporter.enginePackage(forBuildIn: scratch.appendingPathComponent("arm64-apple-macosx/debug"))
        #expect(found?.path == Self.root.standardizedFileURL.path)
    }

    @Test func findsTheEngineAsACheckout() throws {
        let engine = ["packageRef": ["identity": "engine", "kind": "remoteSourceControl", "location": "https://github.com/acro-game-engine/engine"],
                      "state": ["name": "sourceControlCheckout"], "subpath": "engine"] as [String: Any]
        let (host, scratch) = try scratch([engine])
        defer { try? FileManager.default.removeItem(at: host) }
        let products = scratch.appendingPathComponent("arm64-apple-macosx/debug")
        #expect(GameExporter.enginePackage(forBuildIn: products) == nil)  // not checked out yet
        let checkout = scratch.appendingPathComponent("checkouts/engine", isDirectory: true)
        try FileManager.default.createDirectory(at: checkout.appendingPathComponent("Sources/Engine/GameModule"), withIntermediateDirectories: true)
        try Data().write(to: checkout.appendingPathComponent("Sources/Engine/GameModule/GameModule.swift"))
        #expect(GameExporter.enginePackage(forBuildIn: products)?.path == checkout.standardizedFileURL.path)
    }
}
