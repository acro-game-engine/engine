#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// Where a game keeps per-user files (settings, save games), and how it writes them.
///
/// - macOS: `~/Library/Application Support/<app>/`
/// - iOS: `<app container>/Library/Application Support/<app>/` (backed up by iCloud/iTunes)
/// - Android: `<internal storage>/<app>/` (the app's private files; `AndroidApp` sets `HOME` to it)
/// - Linux: `$XDG_CONFIG_HOME/<app>/`, or `~/.config/<app>/`
/// - Windows: `%APPDATA%\<app>\`
/// - Web (WASI): `/userdata/<app>/` in the page's in-memory filesystem, which Web/saves.js loads
///   from IndexedDB before the game starts and writes back after each `changed()`
///
/// `ENGINE_USER_DATA_DIR` replaces the whole directory (no `<app>` is appended), so tests and
/// screenshot runs can point the game at a scratch folder and never see, or touch, the real
/// user's files.
public enum UserData {
    /// The environment variable that overrides the directory.
    public static let overrideVariable = "ENGINE_USER_DATA_DIR"

    /// Whether the directory is overridden (tests, screenshot runs).
    public static var isOverridden: Bool {
        guard let value = ProcessInfo.processInfo.environment[overrideVariable] else { return false }
        return !value.isEmpty
    }

    /// The directory for `app`'s files. Not created; `AtomicFile.write` creates it on demand.
    public static func directory(app: String) -> URL {
        let env = ProcessInfo.processInfo.environment
        if let value = env[overrideVariable], !value.isEmpty {
            return URL(fileURLWithPath: value, isDirectory: true)
        }
        #if os(iOS) || os(tvOS) || os(visionOS)
        // The app container's Application Support (iOS has no home directory to use).
        let home = URL(fileURLWithPath: NSHomeDirectory(), isDirectory: true)
        #else
        let home = FileManager.default.homeDirectoryForCurrentUser
        #endif
        let base: URL
        #if os(WASI)
        _ = home
        base = URL(fileURLWithPath: "/userdata", isDirectory: true)
        #elseif os(Windows)
        base = env["APPDATA"].map { URL(fileURLWithPath: $0, isDirectory: true) }
            ?? home.appendingPathComponent("AppData/Roaming", isDirectory: true)
        #elseif os(Android)
        base = env["HOME"].map { URL(fileURLWithPath: $0, isDirectory: true) } ?? home
        #elseif os(Linux)
        if let xdg = env["XDG_CONFIG_HOME"], !xdg.isEmpty {
            base = URL(fileURLWithPath: xdg, isDirectory: true)
        } else {
            base = home.appendingPathComponent(".config", isDirectory: true)
        }
        #else
        base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? home.appendingPathComponent("Library/Application Support", isDirectory: true)
        #endif
        return base.appendingPathComponent(app, isDirectory: true)
    }

    /// Called after the engine writes or removes user data files (`SaveGames`, `SettingsStore`).
    /// The web player persists the folder then (IndexedDB); nil elsewhere.
    nonisolated(unsafe) public static var onChange: (() -> Void)?

    /// Tells `onChange` that files under the user data directory changed.
    public static func changed() {
        onChange?()
    }
}

/// Crash-safe file writes: the data goes to a temporary file next to the destination, which
/// then replaces it in one step, so a crash or a full disk leaves either the old file or the new
/// one, never half of each.
public enum AtomicFile {
    /// Writes `data` to `url`, creating its folder. On failure the previous file (if any) is
    /// untouched and the temporary file is removed.
    public static func write(_ data: Data, to url: URL) throws {
        try write(data, to: url, beforeCommit: nil)
    }

    /// `beforeCommit` runs after the temporary file is written and before it replaces the
    /// destination; tests throw from it to check a failed write leaves the old file alone.
    static func write(_ data: Data, to url: URL, beforeCommit: (() throws -> Void)?) throws {
        let fm = FileManager.default
        try fm.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        let temp = url.deletingLastPathComponent().appendingPathComponent(".\(url.lastPathComponent).tmp-\(UUID().uuidString)")
        do {
            try data.write(to: temp)
            try beforeCommit?()
            if fm.fileExists(atPath: url.path) {
                #if os(WASI)
                // FoundationEssentials has no replaceItemAt; rename(2) replaces the file.
                guard rename(temp.path, url.path) == 0 else { throw CocoaError(.fileWriteUnknown, userInfo: [NSFilePathErrorKey: url.path]) }
                #else
                _ = try fm.replaceItemAt(url, withItemAt: temp)
                #endif
            } else {
                try fm.moveItem(at: temp, to: url)
            }
        } catch {
            try? fm.removeItem(at: temp)
            throw error
        }
    }
}
