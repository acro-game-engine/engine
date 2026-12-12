#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// A player's keybind overrides (`KeybindOverrides`), kept as JSON in the user data folder of
/// this device (`<user data>/<app>/keybinds.json`; `profile` names a file per player). Only the
/// changes from the project's defaults are stored, so new defaults in a game update reach every
/// binding the player didn't touch. (Account sync is later: the file is per device.)
///
/// ```swift
/// let store = KeybindStore(app: "WorldOfDoug")
/// let keybinds = Keybinds(defaults: projectMap, overrides: store.load())
/// keybinds.onChange = { try? store.save(keybinds.overrides) }
/// ```
public final class KeybindStore {
    public static var format: String { FileFormat.tag("Keybinds") }

    public let url: URL
    /// Why the last `load()` found nothing usable (nil: it loaded, or there was no file).
    public private(set) var lastLoadError: String?

    /// `app` names the folder under the user's data directory (see `UserData`); `directory`
    /// replaces the whole folder. `profile` (a player or character name) gets a file of its own.
    public init(app: String, profile: String = "", directory: URL? = nil) {
        let safe = profile.filter { $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" }
        url = (directory ?? UserData.directory(app: app)).appendingPathComponent(safe.isEmpty ? "keybinds.json" : "keybinds-\(safe).json")
    }

    /// The saved overrides (nil: none saved, or the file is damaged; see `lastLoadError`).
    public func load() -> KeybindOverrides? {
        lastLoadError = nil
        guard let data = try? Data(contentsOf: url) else { return nil }
        do {
            guard case .object(let root) = try JSONDecoder().decode(JSONValue.self, from: data),
                  case .string(let format)? = root["format"], FileFormat.matches(format, Self.format),
                  let bindings = root["bindings"] else {
                lastLoadError = "Not a keybinds file"
                return nil
            }
            var clickToMove: Bool?
            if case .bool(let flag)? = root["clickToMove"] { clickToMove = flag }
            // Hold / toggle, timing and the one-handed layout (Roadmap 5C); a damaged one is dropped alone.
            let pressModes = (try? root["pressModes"]?.decode([String: KeybindPressMode].self)) ?? [:]
            let timing = try? root["timing"]?.decode(KeybindTiming.self)
            let layout = try? root["layout"]?.decode(KeybindLayout.self)
            return KeybindOverrides(bindings: try bindings.decode([String: [String: String]].self), clickToMove: clickToMove,
                                    pressModes: pressModes, timing: timing ?? nil, layout: layout ?? nil)
        } catch {
            lastLoadError = "\(error)"
            return nil
        }
    }

    /// Writes `overrides` atomically (an empty set removes the file).
    public func save(_ overrides: KeybindOverrides) throws {
        if overrides.isEmpty {
            try reset()
            return
        }
        var fields: [String: JSONValue] = ["format": .string(Self.format), "version": .int(1),
                                           "bindings": try JSONValue.encoding(overrides.bindings)]
        if let clickToMove = overrides.clickToMove { fields["clickToMove"] = .bool(clickToMove) }
        if !overrides.pressModes.isEmpty { fields["pressModes"] = try JSONValue.encoding(overrides.pressModes) }
        if let timing = overrides.timing { fields["timing"] = try JSONValue.encoding(timing) }
        if let layout = overrides.layout { fields["layout"] = .string(layout.rawValue) }
        let file = JSONValue.object(fields)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        try AtomicFile.write(try encoder.encode(file), to: url)
        UserData.changed()
    }

    /// Deletes the file (the defaults apply again).
    public func reset() throws {
        guard FileManager.default.fileExists(atPath: url.path) else { return }
        try FileManager.default.removeItem(at: url)
        UserData.changed()
    }
}

extension Keybinds {
    /// Loads `store`'s overrides over the defaults and saves the player's changes to it from now on.
    @MainActor public func persist(to store: KeybindStore) {
        if let overrides = store.load() { map = defaults.applying(overrides) }
        let previous = onChange
        onChange = { [weak self, store] in
            previous?()
            guard let self else { return }
            try? store.save(self.overrides)
        }
    }
}
