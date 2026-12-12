#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineSteam

// The export's Steam step (Roadmap 7C): `steam_appid.txt` in exported builds of projects with
// Steam on (`runtime.steam`), and the depot layout for `steamcmd` from the builds already
// exported (SteamDepots.swift in EngineSteam). `game.build {steam: true}` and `steam.depots`
// (editor) call these; nothing is uploaded.

extension GameExporter {
    /// Writes `steam_appid.txt` beside an exported build's executable (inside a macOS .app, where
    /// SteamworksBackend looks) when the project's `runtime.steam` is on with an app ID. Returns
    /// where it went, nil when Steam is off or has no app ID.
    @discardableResult
    public static func writeSteamAppID(runtime: ProjectRuntimeSettings?, executable: URL) throws -> URL? {
        guard let steam = runtime?.steam, steam.isEnabled, let appID = steam.appID, appID != 0 else { return nil }
        let folder = executable.deletingLastPathComponent()
        try SteamDepots.writeAppIDFile(appID, into: folder)
        return folder.appendingPathComponent("steam_appid.txt")
    }

    /// What `layOutSteamDepots` will do for `project`, made on the main actor (the project's
    /// settings and folders) and run anywhere: `game.build {steam: true}` plans before the export
    /// and runs after it, once the build it adds exists.
    @MainActor
    public static func steamDepotPlan(for project: Project, platforms: [String]? = nil, configuration: BuildConfiguration = .release,
                                      sdk: URL? = ProcessInfo.processInfo.environment["STEAMWORKS_SDK"].map { URL(fileURLWithPath: $0) })
        throws -> SteamDepotPlan {
        let build = project.settings.build ?? GameBuildSettings()
        guard let settings = build.steam else { throw SteamDepotError(SteamDepots.validate(nil, platforms: []).joined()) }
        let wanted = platforms ?? SteamDepots.platforms.filter { settings.depots?[$0] != nil }
        let problems = SteamDepots.validate(settings, platforms: wanted)
        guard problems.isEmpty else { throw SteamDepotError(problems.joined(separator: "; ")) }
        var candidates: [SteamDepotPlan.Candidates] = []
        for name in wanted {
            guard let platform = CookPlatform(rawValue: name) else { continue }
            // This machine's architecture first; Steam's Windows and Linux depots are usually x86_64.
            let architectures = [BuildArchitecture.current] + BuildArchitecture.allCases.filter { $0 != .current }
            let builds = steamProjectURL(build.output ?? "Build", in: project)
            candidates.append(SteamDepotPlan.Candidates(platform: name, folders: architectures.map {
                builds.appendingPathComponent(outputFolderName(platform: platform, architecture: $0, configuration: configuration), isDirectory: true)
            }))
        }
        let output = steamProjectURL(settings.output ?? SteamDepots.defaultOutput, in: project)
        return SteamDepotPlan(settings: settings, candidates: candidates, requireAll: platforms != nil, output: output, sdk: sdk)
    }

    /// A path from Project.json: absolute, or relative to the project folder (whether or not its URL ends in "/").
    public static func steamProjectURL(_ path: String, in project: Project) -> URL {
        (NSString(string: path).isAbsolutePath ? URL(fileURLWithPath: path) : project.root.appendingPathComponent(path)).standardizedFileURL
    }

    /// Lays out Steam depots for the project's exported builds under `build.steam.output`
    /// (default Build/steam): every platform `build.steam.depots` names that has a build, or
    /// exactly `platforms`. `sdk` defaults to `STEAMWORKS_SDK`. Throws when the settings are
    /// incomplete or a build is missing.
    @MainActor
    public static func layOutSteamDepots(for project: Project, platforms: [String]? = nil, configuration: BuildConfiguration = .release,
                                         sdk: URL? = ProcessInfo.processInfo.environment["STEAMWORKS_SDK"].map { URL(fileURLWithPath: $0) })
        throws -> SteamDepotReport {
        try steamDepotPlan(for: project, platforms: platforms, configuration: configuration, sdk: sdk).run()
    }
}

/// A Steam depot layout to write: see `GameExporter.steamDepotPlan`.
public struct SteamDepotPlan: Sendable {
    /// A platform's possible build folders, in the order they are tried.
    public struct Candidates: Sendable {
        public var platform: String
        public var folders: [URL]
    }

    public var settings: SteamBuildSettings
    public var candidates: [Candidates]
    /// Fail when a platform has no build (else it is left out).
    public var requireAll: Bool
    public var output: URL
    public var sdk: URL?

    /// The platforms it lays out when their builds exist.
    public var platforms: [String] { candidates.map(\.platform) }

    /// The builds that exist now, one per platform.
    public var sources: [SteamDepotSource] {
        candidates.compactMap { candidate in
            candidate.folders.first { FileManager.default.fileExists(atPath: $0.path) }.map { SteamDepotSource(platform: candidate.platform, build: $0) }
        }
    }

    public func run() throws -> SteamDepotReport {
        let sources = sources
        if requireAll {
            let missing = platforms.filter { name in !sources.contains { $0.platform == name } }
            if !missing.isEmpty { throw SteamDepotError("No exported \(missing.joined(separator: ", ")) build: export it first (game.build)") }
        }
        return try SteamDepots.write(settings: settings, sources: sources, to: output, sdk: sdk)
    }
}
