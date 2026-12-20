import Foundation
import Testing
@testable import Engine

/// `GameModuleBuilder` finds the game's objects when `.build/<configuration>` is missing
/// (Windows without Developer Mode: SwiftPM can't make that link to the triple folder).
struct GameModuleBinFolderTests {
    private func makePackage() throws -> URL {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("BinFolder-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        return root
    }

    private func touch(_ url: URL) throws {
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try Data().write(to: url)
    }

    /// Project open links the built objects only when no source is newer (bug 2026-12-18 #1).
    @Test func sourcesNewerThanTheObjectsMeanTheyAreStale() throws {
        let package = try makePackage()
        defer { try? FileManager.default.removeItem(at: package) }
        let object = package.appendingPathComponent(".build/release/Game.build/main.swift.o")
        let source = package.appendingPathComponent("Sources/Game/Scripts/Player.swift")
        try touch(object)
        try touch(source)
        let builder = GameModuleBuilder(packageURL: package, target: "Game", configuration: "release")
        func setDate(_ url: URL, _ seconds: TimeInterval) throws {
            try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSinceNow: seconds)], ofItemAtPath: url.path)
        }
        try setDate(source, -120)
        try setDate(object, -60)
        #expect(!builder.sourcesChangedSinceObjects())
        try setDate(source, -10)  // edited after the build (a nested folder too)
        #expect(builder.sourcesChangedSinceObjects())
        // No objects at all: nothing to link.
        #expect(GameModuleBuilder(packageURL: package, target: "Other", configuration: "release").sourcesChangedSinceObjects())
    }

    @Test func findsObjectsInTripleFolderWhenStandardFolderIsMissing() throws {
        let package = try makePackage()
        defer { try? FileManager.default.removeItem(at: package) }
        let objlib = package.appendingPathComponent(".build/x86_64-unknown-windows-msvc/release/Game.objlib")
        try touch(objlib.appendingPathComponent("b.obj"))
        try touch(objlib.appendingPathComponent("a.obj"))
        let builder = GameModuleBuilder(packageURL: package, target: "Game", configuration: "release")
        let objects = try builder.objectFiles()
        #expect(objects.map(\.lastPathComponent) == ["a.obj", "b.obj"])
        #expect(builder.binURL.lastPathComponent == "release")
        #expect(builder.binURL.deletingLastPathComponent().lastPathComponent == "x86_64-unknown-windows-msvc")
    }

    @Test func prefersStandardFolderAndFallsBackWhenItHasNoObjects() throws {
        let package = try makePackage()
        defer { try? FileManager.default.removeItem(at: package) }
        // A stale, empty `.build/release` (a copied folder, not the link) and the real triple folder.
        try FileManager.default.createDirectory(at: package.appendingPathComponent(".build/release"), withIntermediateDirectories: true)
        try touch(package.appendingPathComponent(".build/aarch64-unknown-linux-gnu/release/Game.build/main.swift.o"))
        let builder = GameModuleBuilder(packageURL: package, target: "Game", configuration: "release")
        #expect(builder.binURL.lastPathComponent == "release")
        #expect(builder.binURL.deletingLastPathComponent().lastPathComponent == ".build")
        #expect(try builder.objectFiles().map(\.lastPathComponent) == ["main.swift.o"])
    }

    @Test func newestObjectsWinOverAStaleStandardFolder() throws {
        let package = try makePackage()
        defer { try? FileManager.default.removeItem(at: package) }
        // An old build left real objects in `.build/release`; today's build wrote the triple folder.
        let stale = package.appendingPathComponent(".build/release/Game.build/old.swift.o")
        let fresh = package.appendingPathComponent(".build/x86_64-unknown-windows-msvc/release/Game.build/new.swift.o")
        try touch(stale)
        try touch(fresh)
        try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSinceNow: -86_400)], ofItemAtPath: stale.path)
        let builder = GameModuleBuilder(packageURL: package, target: "Game", configuration: "release")
        #expect(try builder.objectFiles().map(\.lastPathComponent) == ["new.swift.o"])
        // And the other way round: a fresher standard folder still wins.
        try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSinceNow: -172_800)], ofItemAtPath: fresh.path)
        #expect(try builder.objectFiles().map(\.lastPathComponent) == ["old.swift.o"])
    }

    @Test func errorNamesEverySearchedFolder() throws {
        let package = try makePackage()
        defer { try? FileManager.default.removeItem(at: package) }
        try FileManager.default.createDirectory(at: package.appendingPathComponent(".build/x86_64-unknown-windows-msvc/release"),
                                                withIntermediateDirectories: true)
        let builder = GameModuleBuilder(packageURL: package, target: "Game", configuration: "release")
        #expect(throws: GameModuleError.self) { try builder.objectFiles() }
        do { _ = try builder.objectFiles() } catch {
            #expect("\(error)".contains("x86_64-unknown-windows-msvc"))
        }
    }
}
