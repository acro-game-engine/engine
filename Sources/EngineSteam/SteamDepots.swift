#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets

// The Steam export step (Roadmap 7C): lays exported games out as Steam depots for `steamcmd`,
// without running it or uploading anything. From `build.steam` in Project.json
// (`SteamBuildSettings`: the app ID, a depot ID per platform, the description and branch) and the
// exported builds (one folder per platform, as `game.build` writes them):
//
// ```
// Build/steam/
//   README.txt                        how to upload (steamcmd +login … +run_app_build …)
//   scripts/app_build_<app>.vdf       the app build: description, branch, its depots
//   scripts/depot_build_<depot>.vdf   one per platform: content root, file mapping, exclusions
//   content/<platform>/…              a copy of each platform's build (the .app on macOS)
//   output/                           steamcmd's build logs and cache
// ```
//
// The Steamworks redistributable (steam_api64.dll, libsteam_api.dylib, libsteam_api.so) is copied
// into each platform's content from `STEAMWORKS_SDK` (the SDK's `sdk` folder) when that is set;
// otherwise a warning says the game will run without Steam. `steam_appid.txt` (development runs
// outside Steam) is written beside each exported build, never into a depot: the depot scripts
// exclude it, and Steam sets the app ID itself for games it launches.
//
// IDs are the project's own from the Steamworks partner site. The engine's tests and examples use
// placeholders (app 1000, depots 1001…); nothing in the repository holds a real one.

/// One platform's build to put in a depot.
public struct SteamDepotSource: Equatable, Sendable {
    /// "windows", "macos" or "linux" (a key of `SteamBuildSettings.depots`).
    public var platform: String
    /// The exported build: its folder (Windows, Linux) or the folder holding the .app (macOS).
    public var build: URL

    public init(platform: String, build: URL) {
        self.platform = platform
        self.build = build
    }
}

/// What `SteamDepots.write` laid out.
public struct SteamDepotReport: Codable, Equatable, Sendable {
    public var output: String
    /// scripts/app_build_<app>.vdf: what `steamcmd +run_app_build` takes.
    public var appBuildScript: String
    /// The depot scripts, by platform.
    public var depotScripts: [String: String]
    /// The content folders, by platform.
    public var contentFolders: [String: String]
    /// Files copied into each platform's content.
    public var fileCounts: [String: Int]
    /// Platforms that got the Steamworks library from STEAMWORKS_SDK.
    public var steamLibraries: [String]
    public var warnings: [String]
    /// The command that uploads it (`<account>` is a placeholder).
    public var command: String
}

/// Why depots can't be laid out.
public struct SteamDepotError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    public init(_ message: String) { self.message = message }
    public var description: String { message }
}

/// Writes Steam depot layouts: see the notes at the top of SteamDepots.swift.
public enum SteamDepots {
    /// The platforms depots are made for, and the Steamworks library each loads.
    public static let platforms = ["windows", "macos", "linux"]
    public static func steamLibrary(platform: String) -> (sdkPath: String, name: String)? {
        switch platform {
        case "windows": ("redistributable_bin/win64/steam_api64.dll", "steam_api64.dll")
        case "macos": ("redistributable_bin/osx/libsteam_api.dylib", "libsteam_api.dylib")
        case "linux": ("redistributable_bin/linux64/libsteam_api.so", "libsteam_api.so")
        default: nil
        }
    }

    /// Files kept out of every depot: development-only files and debug symbols.
    public static let exclusions = ["steam_appid.txt", "*.pdb", "*.dSYM", ".DS_Store"]

    /// The default layout folder, relative to the project (`build.steam.output` replaces it).
    public static let defaultOutput = "Build/steam"

    /// Problems with the settings for `platforms` (empty when depots can be laid out).
    public static func validate(_ settings: SteamBuildSettings?, platforms: [String]) -> [String] {
        guard let settings else { return ["Project.json has no build.steam: set its appID and a depot per platform"] }
        var problems: [String] = []
        if (settings.appID ?? 0) == 0 { problems.append("build.steam.appID isn't set (the app ID from the Steamworks partner site)") }
        var seen: [UInt32: String] = [:]
        for platform in platforms {
            guard Self.platforms.contains(platform) else {
                problems.append("'\(platform)' isn't a Steam platform (\(Self.platforms.joined(separator: ", ")))")
                continue
            }
            guard let depot = settings.depots?[platform], depot != 0 else {
                problems.append("build.steam.depots.\(platform) isn't set")
                continue
            }
            if depot == settings.appID { problems.append("depot \(depot) (\(platform)) is the app ID; depots have their own IDs") }
            if let other = seen[depot] { problems.append("depot \(depot) is both \(other)'s and \(platform)'s") }
            seen[depot] = platform
        }
        return problems
    }

    /// The app build script (`scripts/app_build_<app>.vdf`). Paths are relative to the script.
    public static func appBuildVDF(settings: SteamBuildSettings, platforms: [String]) -> String {
        var lines = ["\"AppBuild\"", "{"]
        lines.append("\t\"AppID\" \"\(settings.appID ?? 0)\"")
        lines.append("\t\"Desc\" \"\(escape(settings.description ?? ""))\"")
        lines.append("\t\"BuildOutput\" \"../output/\"")
        lines.append("\t\"ContentRoot\" \"../content/\"")
        if let branch = settings.branch, !branch.isEmpty, branch != "default" {
            lines.append("\t\"SetLive\" \"\(escape(branch))\"")
        }
        lines.append("\t\"Depots\"")
        lines.append("\t{")
        for platform in platforms {
            guard let depot = settings.depots?[platform] else { continue }
            lines.append("\t\t\"\(depot)\" \"depot_build_\(depot).vdf\"")
        }
        lines.append("\t}")
        lines.append("}")
        return lines.joined(separator: "\n") + "\n"
    }

    /// A depot build script (`scripts/depot_build_<depot>.vdf`): everything in the platform's
    /// content folder, recursively, but `exclusions`.
    public static func depotBuildVDF(depot: UInt32, platform: String) -> String {
        var lines = ["\"DepotBuild\"", "{"]
        lines.append("\t\"DepotID\" \"\(depot)\"")
        lines.append("\t\"ContentRoot\" \"../content/\(platform)/\"")
        lines.append("\t\"FileMapping\"")
        lines.append("\t{")
        lines.append("\t\t\"LocalPath\" \"*\"")
        lines.append("\t\t\"DepotPath\" \".\"")
        lines.append("\t\t\"Recursive\" \"1\"")
        lines.append("\t}")
        for exclusion in exclusions { lines.append("\t\"FileExclusion\" \"\(exclusion)\"") }
        lines.append("}")
        return lines.joined(separator: "\n") + "\n"
    }

    static func escape(_ text: String) -> String {
        text.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
            .replacingOccurrences(of: "\n", with: " ")
    }

    /// `steam_appid.txt` for a development run: the app ID alone.
    public static func appIDFile(_ appID: UInt32) -> String { "\(appID)\n" }

    /// Writes `steam_appid.txt` into an exported build (beside the executable, or beside the
    /// .app), so it runs under Steam outside the Steam client's launcher. Depots leave it out.
    public static func writeAppIDFile(_ appID: UInt32, into build: URL) throws {
        try Data(appIDFile(appID).utf8).write(to: build.appendingPathComponent("steam_appid.txt"))
    }

    /// Lays out the depots of `sources` under `output` (replacing its scripts and content).
    /// `sdk` is the Steamworks SDK's `sdk` folder (`STEAMWORKS_SDK`), for the redistributable.
    @discardableResult
    public static func write(settings: SteamBuildSettings, sources: [SteamDepotSource], to output: URL, sdk: URL? = nil) throws -> SteamDepotReport {
        let platforms = sources.map(\.platform)
        guard !sources.isEmpty else { throw SteamDepotError("No exported builds to put in depots: export the game first (game.build)") }
        let problems = validate(settings, platforms: platforms)
        guard problems.isEmpty else { throw SteamDepotError(problems.joined(separator: "; ")) }
        let fm = FileManager.default
        let scripts = output.appendingPathComponent("scripts", isDirectory: true)
        let content = output.appendingPathComponent("content", isDirectory: true)
        try? fm.removeItem(at: scripts)
        try fm.createDirectory(at: scripts, withIntermediateDirectories: true)
        try fm.createDirectory(at: output.appendingPathComponent("output", isDirectory: true), withIntermediateDirectories: true)
        let appID = settings.appID ?? 0
        var report = SteamDepotReport(output: output.path, appBuildScript: "", depotScripts: [:], contentFolders: [:], fileCounts: [:],
                                      steamLibraries: [], warnings: [], command: "")
        for source in sources {
            guard fm.fileExists(atPath: source.build.path) else {
                throw SteamDepotError("The \(source.platform) build isn't at \(source.build.path): export it first")
            }
            let depot = settings.depots![source.platform]!
            let folder = content.appendingPathComponent(source.platform, isDirectory: true)
            try? fm.removeItem(at: folder)
            try fm.createDirectory(at: folder, withIntermediateDirectories: true)
            var count = 0
            for name in try fm.contentsOfDirectory(atPath: source.build.path).sorted() where !isExcluded(name) {
                try fm.copyItem(at: source.build.appendingPathComponent(name), to: folder.appendingPathComponent(name))
                removeExcluded(in: folder.appendingPathComponent(name))
                count += fileCount(folder.appendingPathComponent(name))
            }
            if let library = steamLibrary(platform: source.platform) {
                if let sdk, fm.fileExists(atPath: sdk.appendingPathComponent(library.sdkPath).path) {
                    for destination in libraryDestinations(platform: source.platform, in: folder) {
                        try fm.createDirectory(at: destination, withIntermediateDirectories: true)
                        let target = destination.appendingPathComponent(library.name)
                        try? fm.removeItem(at: target)
                        try fm.copyItem(at: sdk.appendingPathComponent(library.sdkPath), to: target)
                        count += 1
                    }
                    report.steamLibraries.append(source.platform)
                } else {
                    report.warnings.append("No \(library.name) in the \(source.platform) depot: set STEAMWORKS_SDK to the Steamworks SDK's sdk folder "
                                           + "(the game runs without Steam until it ships the library)")
                }
            }
            let script = scripts.appendingPathComponent("depot_build_\(depot).vdf")
            try Data(depotBuildVDF(depot: depot, platform: source.platform).utf8).write(to: script)
            report.depotScripts[source.platform] = script.path
            report.contentFolders[source.platform] = folder.path
            report.fileCounts[source.platform] = count
            if count == 0 { report.warnings.append("The \(source.platform) build at \(source.build.path) is empty") }
        }
        let appScript = scripts.appendingPathComponent("app_build_\(appID).vdf")
        try Data(appBuildVDF(settings: settings, platforms: platforms).utf8).write(to: appScript)
        report.appBuildScript = appScript.path
        report.command = "steamcmd +login <account> +run_app_build \"\(appScript.path)\" +quit"
        if settings.branch == "default" {
            report.warnings.append("Steam doesn't set the default branch live from a build script: set it live on the partner site")
        }
        try Data(readme(settings: settings, report: report).utf8).write(to: output.appendingPathComponent("README.txt"))
        return report
    }

    /// Where the Steamworks library goes in a platform's content: beside the executable
    /// (Windows, Linux), or in each .app's Frameworks folder (macOS), where SteamworksBackend looks.
    static func libraryDestinations(platform: String, in folder: URL) -> [URL] {
        guard platform == "macos" else { return [folder] }
        let apps = ((try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? []).filter { $0.hasSuffix(".app") }.sorted()
        return apps.isEmpty ? [folder] : apps.map { folder.appendingPathComponent("\($0)/Contents/Frameworks", isDirectory: true) }
    }

    static func isExcluded(_ name: String) -> Bool {
        exclusions.contains { pattern in
            pattern.hasPrefix("*") ? name.hasSuffix(String(pattern.dropFirst())) : name == pattern
        }
    }

    /// Deletes excluded files inside a copied folder (a .app's steam_appid.txt).
    static func removeExcluded(in folder: URL) {
        // subpathsOfDirectory, not an enumerator: WebAssembly's Foundation has no `nextObject`.
        let paths = (try? FileManager.default.subpathsOfDirectory(atPath: folder.path)) ?? []
        let doomed = paths.map { folder.appendingPathComponent($0) }.filter { isExcluded($0.lastPathComponent) }
        for file in doomed { try? FileManager.default.removeItem(at: file) }
    }

    static func fileCount(_ url: URL) -> Int {
        var isDirectory: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDirectory) else { return 0 }
        guard isDirectory.boolValue else { return 1 }
        let paths = (try? FileManager.default.subpathsOfDirectory(atPath: url.path)) ?? []
        return paths.filter { path in
            var isDir: ObjCBool = false
            return FileManager.default.fileExists(atPath: url.appendingPathComponent(path).path, isDirectory: &isDir) && !isDir.boolValue
        }.count
    }

    static func readme(settings: SteamBuildSettings, report: SteamDepotReport) -> String {
        var text = """
        Steam depots for app \(settings.appID ?? 0), laid out by Acro (nothing was uploaded).

        Upload with steamcmd (from the Steamworks SDK's tools/ContentBuilder/builder* folder), signed in
        with a Steamworks account that may publish this app:

            \(report.command)

        Depots:

        """
        for platform in report.depotScripts.keys.sorted() {
            text += "    \(platform): depot \(settings.depots?[platform] ?? 0), content/\(platform) (\(report.fileCounts[platform] ?? 0) files)\n"
        }
        if let branch = settings.branch, !branch.isEmpty, branch != "default" {
            text += "\nThe build is set live on the '\(branch)' branch once uploaded.\n"
        } else {
            text += "\nThe build isn't set live on any branch: do that on the partner site.\n"
        }
        for warning in report.warnings { text += "\nWarning: \(warning)\n" }
        return text
    }
}
