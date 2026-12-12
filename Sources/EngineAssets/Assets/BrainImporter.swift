#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Imports a `.brain` file (Roadmap 7B): checks that it decodes and warns about its problems
/// (`Brain.validate`; behavior trees its actions name are checked by the editor's tools, which
/// can read them). A brain makes no objects: the brain system (BrainRuntime.swift) reads the file
/// through `AssetDatabase.brain(_:)`, again whenever it is reimported, so edits apply to running
/// NPCs while playing. A cooked game ships the file as written, with the trees it names.
public struct BrainImporter: AssetImporter {
    public init() {}

    public var name: String { "brain" }
    public var fileExtensions: [String] { ["brain"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let brain: Brain
        do { brain = try AssetJSON.decoder().decode(Brain.self, from: context.data()) } catch {
            throw AssetError.unreadable("not a brain: \(error)")
        }
        for issue in brain.validate() { context.warn(issue.description) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `brain` to a new `.brain` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createBrain(_ brain: Brain, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try brain.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Whether `id` is a `.brain` file.
    public func isBrain(_ id: AssetID) -> Bool { record(id)?.importer == BrainImporter().name }

    /// References to every `.brain` file, sorted by path.
    public func brainReferences() -> [AssetReference] {
        allRecords.filter { $0.importer == BrainImporter().name }.map { AssetReference($0.id) }
    }

    /// The contents of the `.brain` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func brainContents(of id: AssetID) -> Brain? {
        guard isBrain(id), let data = try? fileData(of: id) else { return nil }
        return try? AssetJSON.decoder().decode(Brain.self, from: data)
    }

    /// Overwrites the `.brain` asset `id` with `brain` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeBrain(_ brain: Brain, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try brain.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }

    /// The `.brain` asset a `BrainRunner` names: "asset:<id>" or a path under `Assets/`.
    public func brainID(for reference: String) -> AssetID? {
        guard !reference.isEmpty else { return nil }
        if reference.hasPrefix(AssetReference.scheme) {
            guard let parsed = AssetReference(reference), isBrain(parsed.asset) else { return nil }
            return parsed.asset
        }
        let path = reference.hasPrefix("Assets/") ? String(reference.dropFirst("Assets/".count)) : reference
        return id(forPath: path).flatMap { isBrain($0) ? $0 : nil }
    }

    /// The `.brain` asset a runner names and its revision (reimported first when it changed).
    public func brainRevision(_ reference: String) -> (id: AssetID, revision: Int)? {
        guard let id = brainID(for: reference) else { return nil }
        if pack == nil { _ = asset(id) }
        return (id, pack == nil ? revision(of: id) : 0)
    }

    /// The brain a runner names and the revision it was read at.
    public func brain(_ reference: String) -> (brain: Brain, revision: Int)? {
        guard let (id, revision) = brainRevision(reference), let brain = brainContents(of: id) else { return nil }
        return (brain, revision)
    }
}
