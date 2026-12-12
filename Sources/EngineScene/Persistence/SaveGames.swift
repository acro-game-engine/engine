#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Save games: named slots in `<user data dir>/saves/`, each a JSON file `<slot>.save.json`
// (plus `<slot>.png` when there is a thumbnail).
//
// ```swift
// struct Progress: Codable { var level = 3; var gold = 120 }
// let saves = SaveGames(app: "MyGame")
// try saves.save(slot: "quick", state: Progress(), world: world, sceneName: "level3", playtime: 812)
// let game = try saves.load(slot: "quick")       // throws SaveError.corrupt for a damaged file
// let progress = try game.state(Progress.self)
// try game.apply(to: world)                       // despawns the Saveable entities, loads the saved ones
// ```
//
// What is saved:
// - `info`: slot name, time, playtime, scene name (what a load menu lists, see `list()`).
// - `state`: any Codable game value (progress, inventory, flags).
// - `world`: the entities marked `Saveable` and their subtrees, written by `World.save` (see
//   World+Serialization.swift), so components, hierarchy and `EntityID`s are the scene format's.
// - `parents`: for each saved entity whose parent isn't saved (a `Saveable` sword in a
//   level's weapon rack), the parent's `EntityID` (given one if it had none), its sibling
//   index and its world transform. `apply` puts it back under that parent, at that index,
//   with its saved local transform (so it follows the rack if the rack moved). If no entity
//   has that id at load time (the rack was destroyed, or the parent had no id in the scene
//   file and the scene was reloaded since), it loads as a root at its saved world transform.
//
// References: every saved entity is given a persistent `EntityID` first, and `apply` despawns
// the current `Saveable` entities before loading, so the loaded entities get their ids back
// and an `EntityRef` (from a saved entity to another saved one, or to a never-saved scene
// entity such as the level's door) resolves again. An `Entity` handle field points at a saved
// entity only (it loads as nil / `.invalid` for one that wasn't saved); use `EntityRef` for
// anything that can point outside the saved set.
//
// System slots: names starting with `_` (`_achievements`) hold the game's own records rather
// than a player's save, so `list()` (what load menus show) leaves them out.
//
// Cloud saves (Roadmap 7C): with `cloud` set (`SteamCloudSaves` in EngineSteam, or any
// `SaveGameCloud`), every save and delete is mirrored there as the same files, and `syncCloud()`
// (at startup) brings both sides up to date: the copy saved later wins, a slot only one side has
// goes to the other, and a damaged cloud copy is left alone and reported.
//
// File: `{"format": "Acro.Save", "version": N, "info": {...}, "state": {...},
// "world": "<the scene file's JSON, as a string>"}`. Older versions are rewritten by
// `migrate` (given the file as JSON) before decoding; newer ones throw `unsupportedVersion`.
// Writes are atomic, so a crash while saving leaves the previous save.

/// Marks an entity (and its descendants) as part of the save game.
public struct Saveable: Component, Equatable, Sendable {
    public static let componentName = "Saveable"
    public init() {}
}

/// What a load menu shows for a slot.
public struct SaveSlotInfo: Codable, Equatable, Sendable {
    public var slot: String
    public var savedAt: Date
    /// Seconds played, as the game counted them.
    public var playtime: Double
    public var sceneName: String
    /// Whether `<slot>.png` exists next to the save.
    public var hasThumbnail: Bool
}

/// One slot as `SaveGames.list()` found it.
public struct SaveSlotEntry {
    public var slot: String
    /// The metadata, or nil for a damaged file (then `error` says why).
    public var info: SaveSlotInfo?
    public var error: SaveError?
}

public enum SaveError: Error, Equatable, CustomStringConvertible {
    /// The slot name isn't letters, digits, `-`, `_` or `.` (it becomes a file name).
    case invalidSlotName(String)
    case notFound(String)
    /// The file couldn't be read as a save (truncated, edited by hand, wrong file).
    case corrupt(slot: String, reason: String)
    /// Written by a newer engine or game.
    case unsupportedVersion(Int)

    public var description: String {
        switch self {
        case .invalidSlotName(let name): "Invalid save slot name '\(name)'"
        case .notFound(let slot): "No save in slot '\(slot)'"
        case .corrupt(let slot, let reason): "Save slot '\(slot)' is damaged: \(reason)"
        case .unsupportedVersion(let v): "Save version \(v) is newer than this game supports"
        }
    }
}

/// A save read from disk. `apply` and `state` don't touch the disk again.
public struct SaveGame {
    public let info: SaveSlotInfo
    let state: JSONValue
    let worldData: Data?
    /// Unsaved parents of the world's roots.
    let parents: [SavedParentLink]

    /// The game state saved with it, decoded as `T`.
    public func state<T: Decodable>(_ type: T.Type = T.self) throws -> T {
        try state.decode(type)
    }

    /// Whether the save holds entities.
    public var hasWorld: Bool { worldData != nil }

    /// Replaces `world`'s `Saveable` entities with the saved ones and returns the saved roots
    /// (those that had an unsaved parent are back under it, see `parents` above). The file is
    /// checked first (decoded into a scratch world), so a damaged one throws before anything is
    /// despawned. Not callable inside a query.
    @MainActor
    @discardableResult
    public func apply(to world: World) throws -> [Entity] {
        guard let worldData else { return [] }
        do { _ = try World().load(worldData) } catch {
            throw SaveError.corrupt(slot: info.slot, reason: "\(error)")
        }
        for entity in world.saveableRoots() { world.despawn(entity) }
        let roots = try world.load(worldData)
        var moved = false
        for link in parents where link.root >= 0 && link.root < roots.count {
            let root = roots[link.root]
            if let parent = world.entity(for: link.parent), world.setParent(root, to: parent, at: link.index) {
                moved = true
            } else if world.has(Transform.self, for: root) {
                world.modify(Transform.self, for: root) { $0 = link.world }
                moved = true
            }
        }
        if moved { world.propagateTransforms() }
        return roots
    }
}

/// Where a saved root was in the hierarchy when its parent wasn't saved.
struct SavedParentLink: Codable, Equatable {
    /// The root's position among the world payload's roots.
    var root: Int
    var parent: EntityID
    /// Its sibling index under the parent.
    var index: Int
    /// Its world transform, for loading it without the parent.
    var world: Transform
}

extension World {
    /// The `Saveable` entities, in slot order.
    func saveableRoots() -> [Entity] {
        var found: [Entity] = []
        query(Saveable.self) { entity, _ in found.append(entity) }
        return found.sorted { $0.index < $1.index }
    }
}

/// A file in a `SaveGameCloud`.
public struct SaveCloudFile: Equatable, Sendable {
    /// The file's name: "<slot>.save.json" or "<slot>.png".
    public var name: String
    public var size: Int
    public var modified: Date
    public init(name: String, size: Int, modified: Date) {
        self.name = name
        self.size = size
        self.modified = modified
    }
}

/// Remote storage that `SaveGames` mirrors its slots to (Steam Cloud through EngineSteam's
/// `SteamCloudSaves`, or a test double). Files are flat names; calls return false or nil when
/// the storage refused them (quota, offline), which saving shrugs off: the local save stands.
@MainActor
public protocol SaveGameCloud: AnyObject {
    /// Whether the player and the game have the cloud turned on now.
    var isEnabled: Bool { get }
    func files() -> [SaveCloudFile]
    func read(_ name: String) -> Data?
    @discardableResult func write(_ name: String, _ data: Data) -> Bool
    @discardableResult func delete(_ name: String) -> Bool
}

/// What `SaveGames.syncCloud()` did.
public struct SaveCloudSyncReport: Equatable, Sendable {
    /// Slots copied from the cloud (newer there, or only there).
    public var downloaded: [String] = []
    /// Slots copied to the cloud (newer here, or only here).
    public var uploaded: [String] = []
    /// Slots the same on both sides.
    public var unchanged: [String] = []
    /// Problems: a damaged cloud copy, a write the cloud refused.
    public var problems: [String] = []
    public init() {}
}

/// The save slots of one game.
@MainActor
public final class SaveGames {
    public static let format = FileFormat.tag("Save")
    /// The version `save` writes. Bump it when the layout of `state` changes and add the
    /// conversion to `migrate`.
    public var version = 1
    /// Rewrites a file's JSON (`info`, `state`, `world`) from `fromVersion` to `version`, for
    /// files older than `version`. Throw to refuse the file.
    public var migrate: (_ file: inout [String: JSONValue], _ fromVersion: Int) throws -> Void = { _, _ in }
    public let directory: URL
    /// Where saves are mirrored (Steam Cloud); nil keeps them on this machine only. See the notes
    /// at the top of SaveGames.swift.
    public var cloud: (any SaveGameCloud)?

    /// Slots whose name starts with `_` are the game's own records (`_achievements`), not saves
    /// a player picks: `list()` leaves them out.
    public nonisolated static func isSystemSlot(_ slot: String) -> Bool { slot.hasPrefix("_") }

    /// `app` names the folder under the user's data directory (see `UserData`); `directory`
    /// replaces the whole user folder. Saves go to its `saves` subfolder.
    public init(app: String, directory: URL? = nil) {
        self.directory = (directory ?? UserData.directory(app: app)).appendingPathComponent("saves", isDirectory: true)
    }

    private struct Header: Codable {
        var format: String
        var version: Int
        var info: SaveSlotInfo
        var state: JSONValue
        var world: String?
        var parents: [SavedParentLink]?
    }

    // MARK: Slots

    /// Writes `slot`. `world` contributes its `Saveable` entities (none if nil); `thumbnail`
    /// is stored as a PNG next to the file. Returns the slot's info.
    @discardableResult
    public func save<State: Encodable>(slot: String, state: State, world: World? = nil, sceneName: String = "",
                                       playtime: Double = 0, thumbnail: Image? = nil, date: Date = Date()) throws -> SaveSlotInfo {
        try checkName(slot)
        defer { UserData.changed() }
        var worldText: String?
        var parents: [SavedParentLink] = []
        if let world {
            let roots = world.saveableRoots()
            for root in roots { world.ensureIDs(inSubtreeOf: root) }
            worldText = String(decoding: try world.save(roots), as: UTF8.self)
            // The file's roots (as `World.save` picks them, in that order) that have a parent.
            let fileRoots = roots.filter { entity in !roots.contains { world.isDescendant(entity, of: $0) } }
            for (k, root) in fileRoots.enumerated() {
                guard let parent = world.parent(of: root), let id = world.ensureID(of: parent) else { continue }
                parents.append(SavedParentLink(root: k, parent: id, index: world.siblingIndex(of: root) ?? 0,
                                               world: Transform(matrix: world.worldMatrix(of: root))))
            }
        }
        let info = SaveSlotInfo(slot: slot, savedAt: date, playtime: playtime, sceneName: sceneName, hasThumbnail: thumbnail != nil)
        let header = Header(format: Self.format, version: version, info: info, state: try JSONValue.encoding(state), world: worldText,
                            parents: parents.isEmpty ? nil : parents)
        let encoder = SceneCoder.encoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        let data = try encoder.encode(header)
        try AtomicFile.write(data, to: file(slot))
        defer { mirror(slot, data: data) }
        // The thumbnail is decoration: losing it must not fail the save.
        if let thumbnail {
            do { try AtomicFile.write(thumbnail.pngData(), to: thumbnailURL(slot)) } catch {
                try? FileManager.default.removeItem(at: thumbnailURL(slot))
                var fixed = info
                fixed.hasThumbnail = false
                return fixed
            }
        } else {
            try? FileManager.default.removeItem(at: thumbnailURL(slot))
        }
        return info
    }

    /// Copies a slot just written to the cloud (its thumbnail too, or removes the cloud's).
    private func mirror(_ slot: String, data: Data) {
        guard let cloud, cloud.isEnabled else { return }
        cloud.write("\(slot)\(Self.fileSuffix)", data)
        if let png = try? Data(contentsOf: thumbnailURL(slot)) {
            cloud.write("\(slot).png", png)
        } else {
            cloud.delete("\(slot).png")
        }
    }

    // MARK: Cloud

    /// Brings this machine's slots and the cloud's up to date with each other: for a slot on
    /// both sides the one saved later (`savedAt`) wins; a slot on one side only is copied to the
    /// other. A damaged cloud copy is never downloaded (listed in `problems`); a damaged local
    /// one loses to a good cloud copy. Nothing happens without an enabled `cloud`.
    @discardableResult
    public func syncCloud() -> SaveCloudSyncReport {
        var report = SaveCloudSyncReport()
        guard let cloud, cloud.isEnabled else { return report }
        let remote = Dictionary(cloud.files().map { ($0.name, $0) }, uniquingKeysWith: { a, _ in a })
        var slots = Set<String>()
        for name in remote.keys where name.hasSuffix(Self.fileSuffix) {
            let slot = String(name.dropLast(Self.fileSuffix.count))
            if (try? checkName(slot)) != nil { slots.insert(slot) }
        }
        for name in (try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? [] where name.hasSuffix(Self.fileSuffix) {
            let slot = String(name.dropLast(Self.fileSuffix.count))
            if (try? checkName(slot)) != nil { slots.insert(slot) }
        }
        for slot in slots.sorted() {
            let name = "\(slot)\(Self.fileSuffix)"
            let localData = try? Data(contentsOf: file(slot))
            let local = localData.flatMap { try? decode($0, slot: slot).info }
            var cloudData: Data?
            var theirs: SaveSlotInfo?
            if remote[name] != nil {
                cloudData = cloud.read(name)
                theirs = cloudData.flatMap { try? decode($0, slot: slot).info }
                if theirs == nil { report.problems.append("The cloud copy of '\(slot)' is damaged; kept this machine's") }
            }
            switch (local, theirs) {
            case (nil, nil):
                continue
            case (let mine?, let other?) where mine.savedAt == other.savedAt:
                report.unchanged.append(slot)
            case (let mine?, let other?) where mine.savedAt > other.savedAt:
                upload(slot, localData!, into: cloud, report: &report)
            case (_, _?):
                // Newer in the cloud, or only there (or damaged here).
                do {
                    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
                    try AtomicFile.write(cloudData!, to: file(slot))
                    if let png = remote["\(slot).png"] != nil ? cloud.read("\(slot).png") : nil {
                        try? AtomicFile.write(png, to: thumbnailURL(slot))
                    } else {
                        try? FileManager.default.removeItem(at: thumbnailURL(slot))
                    }
                    report.downloaded.append(slot)
                } catch {
                    report.problems.append("Couldn't write '\(slot)' from the cloud: \(error)")
                }
            case (_?, nil):
                upload(slot, localData!, into: cloud, report: &report)
            }
        }
        if !report.downloaded.isEmpty { UserData.changed() }
        return report
    }

    private func upload(_ slot: String, _ data: Data, into cloud: any SaveGameCloud, report: inout SaveCloudSyncReport) {
        guard cloud.write("\(slot)\(Self.fileSuffix)", data) else {
            report.problems.append("The cloud refused '\(slot)'")
            return
        }
        if let png = try? Data(contentsOf: thumbnailURL(slot)) { cloud.write("\(slot).png", png) }
        report.uploaded.append(slot)
    }

    /// Reads `slot`. Throws `notFound`, `corrupt` (not JSON, truncated, not a save, damaged
    /// entities) or `unsupportedVersion`; never traps.
    public func load(slot: String) throws -> SaveGame {
        try checkName(slot)
        guard let data = try? Data(contentsOf: file(slot)) else { throw SaveError.notFound(slot) }
        return try decode(data, slot: slot)
    }

    /// The thumbnail's PNG bytes, if the slot has one.
    public func thumbnail(slot: String) -> Data? {
        guard (try? checkName(slot)) != nil else { return nil }
        return try? Data(contentsOf: thumbnailURL(slot))
    }

    public func exists(slot: String) -> Bool {
        (try? checkName(slot)) != nil && FileManager.default.fileExists(atPath: file(slot).path)
    }

    /// Removes the slot's files (no error if it doesn't exist).
    public func delete(slot: String) throws {
        try checkName(slot)
        defer { UserData.changed() }
        for url in [file(slot), thumbnailURL(slot)] where FileManager.default.fileExists(atPath: url.path) {
            try FileManager.default.removeItem(at: url)
        }
        if let cloud, cloud.isEnabled {
            cloud.delete("\(slot)\(Self.fileSuffix)")
            cloud.delete("\(slot).png")
        }
    }

    /// Every slot, newest first; damaged ones are listed with their error rather than skipped.
    /// System slots (`_achievements`) only with `includeSystemSlots`.
    public func list(includeSystemSlots: Bool = false) -> [SaveSlotEntry] {
        let names = (try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? []
        let suffix = Self.fileSuffix
        var entries: [(Date, SaveSlotEntry)] = []
        for name in names where name.hasSuffix(suffix) && !name.hasPrefix(".") {
            let slot = String(name.dropLast(suffix.count))
            if !includeSystemSlots, Self.isSystemSlot(slot) { continue }
            do {
                let info = try load(slot: slot).info
                entries.append((info.savedAt, SaveSlotEntry(slot: slot, info: info, error: nil)))
            } catch let error as SaveError {
                entries.append((.distantPast, SaveSlotEntry(slot: slot, info: nil, error: error)))
            } catch {
                entries.append((.distantPast, SaveSlotEntry(slot: slot, info: nil, error: .corrupt(slot: slot, reason: "\(error)"))))
            }
        }
        return entries.sorted { ($0.0, $1.1.slot) > ($1.0, $0.1.slot) }.map(\.1)
    }

    // MARK: Decoding

    func decode(_ data: Data, slot: String) throws -> SaveGame {
        func corrupt(_ reason: Any) -> SaveError { .corrupt(slot: slot, reason: "\(reason)") }
        var root: [String: JSONValue]
        do {
            guard case .object(let object) = try SceneCoder.decoder().decode(JSONValue.self, from: data) else {
                throw corrupt("not a JSON object")
            }
            root = object
        } catch let error as SaveError {
            throw error
        } catch {
            throw corrupt("not valid JSON")
        }
        guard case .string(let format)? = root["format"], FileFormat.matches(format, Self.format), case .int(let fileVersion)? = root["version"] else {
            throw corrupt("not a save file")
        }
        if fileVersion > Int64(version) { throw SaveError.unsupportedVersion(Int(fileVersion)) }
        if fileVersion < Int64(version) {
            do { try migrate(&root, Int(fileVersion)) } catch { throw corrupt("migration failed: \(error)") }
        }
        do {
            let header = try JSONValue.object(root).decode(Header.self)
            var info = header.info
            info.slot = slot
            return SaveGame(info: info, state: header.state, worldData: header.world.map { Data($0.utf8) },
                            parents: header.parents ?? [])
        } catch {
            throw corrupt(error)
        }
    }

    // MARK: Paths

    private func checkName(_ slot: String) throws {
        let allowed = Set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_.")
        guard !slot.isEmpty, slot.count <= 64, !slot.hasPrefix("."), slot.allSatisfy({ allowed.contains($0) }) else {
            throw SaveError.invalidSlotName(slot)
        }
    }

    static let fileSuffix = ".save.json"
    private func file(_ slot: String) -> URL { directory.appendingPathComponent("\(slot)\(Self.fileSuffix)") }
    private func thumbnailURL(_ slot: String) -> URL { directory.appendingPathComponent("\(slot).png") }
}

/// Saves on a timer: call `update(dt:)` every frame and give it the save to run. A failed
/// autosave is kept in `lastError` rather than thrown into the game loop.
@MainActor
public final class Autosaver {
    public var interval: Double
    public var isEnabled = true
    public private(set) var lastError: Error?
    public private(set) var saveCount = 0
    private var elapsed = 0.0
    private let action: () throws -> Void

    public init(interval: Double = 120, action: @escaping () throws -> Void) {
        self.interval = interval
        self.action = action
    }

    public func update(dt: Double) {
        guard isEnabled else { return }
        elapsed += dt
        if elapsed >= interval { saveNow() }
    }

    /// Runs the save now and restarts the timer.
    public func saveNow() {
        elapsed = 0
        do {
            try action()
            saveCount += 1
            lastError = nil
        } catch {
            lastError = error
        }
    }
}
