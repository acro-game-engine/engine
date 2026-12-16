import Foundation
import EngineAssets
import EngineCore
import EngineViewport
import EngineKit
import EngineGameUI

// Exporting a dedicated server (`Editor --build-server`, `game.buildServer`; docs/Server.md):
// GameExporter with `server` set, for Linux x86_64 and / or arm64 (built in Docker unless this
// is a Linux machine of that architecture) or this Mac. Each architecture gets its own folder,
// `<out>/<platform>-<arch>[-debug]-server/<Name>Server/`: the executable (Engine built headless,
// the game module linked in, `GameServer.main`), the pack (the cooked scenes and what they
// use, textures as imported: the server never samples them), run.sh, README.txt and, on Linux,
// a Dockerfile; `image` also builds that image (`<name>-server:<arch>`).

/// What a server export is asked for, beyond the game's export settings.
public struct GameServerExportRequest: Equatable, Sendable {
    public var platform: CookPlatform = .linux
    public var architectures: [BuildArchitecture] = [.current]
    public var configuration: BuildConfiguration = .release
    public var scenes: [String]?
    /// The folder the per-architecture folders go in (default: the project's `build.output` or `Build`).
    public var output: URL?
    /// Build the Docker image of each Linux export (`docker build`), tagged `<name>-server:<arch>`.
    public var image = false

    public init() {}
}

public enum GameServerExport {
    /// Export options for one architecture of a server export of `project`.
    @MainActor
    public static func options(for project: Project, request: GameServerExportRequest, architecture: BuildArchitecture,
                               game: GameModuleSettings? = nil, gameBase: URL? = nil) throws -> GameExportOptions {
        let build = project.settings.build ?? GameBuildSettings()
        let folder = GameExporter.outputFolderName(platform: request.platform, architecture: architecture, configuration: request.configuration) + "-server"
        let output = (request.output ?? URL(fileURLWithPath: build.output ?? "Build", relativeTo: project.root).standardizedFileURL)
            .appendingPathComponent(folder, isDirectory: true)
        let target = CookTarget(platform: request.platform, textureFamily: build.textureFamily)
        var options = try GameExporter.options(for: project, game: game, gameBase: gameBase, scenes: request.scenes, output: output,
                                               target: target, configuration: request.configuration, architecture: architecture)
        options.server = true
        options.name += "Server"
        options.cook.packName = options.name
        // The server never draws: no block compression (faster cooks), textures stay as imported.
        options.cook.textures = .asImported
        options.useDocker = request.platform == .linux && !(CookPlatform.current == .linux && architecture == .current)
        return options
    }

    /// Why this machine can't build a server for `platform` / `architecture`, or nil when it can.
    public static func unbuildableReason(platform: CookPlatform, architecture: BuildArchitecture) -> String? {
        switch platform {
        case .linux:
            let docker = !(CookPlatform.current == .linux && architecture == .current)
            return GameExporter.unbuildableReason(platform: .linux, architecture: architecture, useDocker: docker)
        case .macos:
            return GameExporter.unbuildableReason(platform: .macos, architecture: architecture, useDocker: false)
        case .windows, .web, .ios, .android:
            return "Dedicated servers run on Linux (or macOS for testing): UDP sockets are POSIX only so far"
        }
    }

    /// Problems worth knowing before the server runs: what replicates, what characters stand on,
    /// whether game code is linked. `scenes` are the scene files' contents (the start scene first).
    public static func warnings(scenes: [(path: String, data: Data)], sceneOnly: Bool) -> [String] {
        var warnings: [String] = []
        if sceneOnly {
            warnings.append("The project has no game code: the server runs only the engine's play systems (physics, behavior trees, visual scripts)")
        }
        if scenes.isEmpty {
            warnings.append("No scenes to cook: the server runs the module's networked world (GameModule.networkedWorld), and fails to start without one")
        }
        for scene in scenes {
            let text = String(decoding: scene.data, as: UTF8.self)
            if !text.contains("\"Replicated\"") {
                warnings.append("\(scene.path): no entity is marked Replicated, so the server sends every entity with a Transform "
                                + "(Transform, MeshRenderer, Name) to every client; mark what clients need (Replicated) to send less")
            }
            if !text.contains("\"Collider\"") {
                warnings.append("\(scene.path): no colliders, so characters spawned with --avatars float (gravity off) and nothing collides")
            }
        }
        return warnings
    }

    /// The scene files a request cooks: `request.scenes`, else the project's `build.scenes`, read from the project.
    @MainActor
    public static func sceneFiles(for project: Project, scenes: [String]?) -> [(path: String, data: Data)] {
        let paths = scenes ?? project.settings.build?.scenes ?? []
        return paths.compactMap { path in
            let candidates = [project.url(forAssetPath: path), project.root.appendingPathComponent(path)]
            guard let url = candidates.first(where: { FileManager.default.fileExists(atPath: $0.path) }),
                  let data = try? Data(contentsOf: url) else { return nil }
            return (path, data)
        }
    }

    /// `docker build` of a Linux server export's folder (its Dockerfile), tagged `tag`.
    public static func buildImage(folder: URL, tag: String, architecture: BuildArchitecture) -> GameModuleBuilder.StepResult {
        GameExporter.docker(["build", "--platform", architecture == .x86_64 ? "linux/amd64" : "linux/arm64", "-t", tag, folder.path], in: folder)
    }

    /// The image tag for one architecture of a server export ("samplegame-server:arm64").
    public static func imageTag(name: String, architecture: BuildArchitecture) -> String {
        let base = name.hasSuffix("Server") ? String(name.dropLast("Server".count)) : name
        let slug = String(base.lowercased().map { $0.isLetter || $0.isNumber ? $0 : "-" }).trimmingCharacters(in: CharacterSet(charactersIn: "-"))
        return "\(slug.isEmpty ? "game" : slug)-server:\(architecture == .x86_64 ? "amd64" : "arm64")"
    }
}
