#if os(iOS)
import Foundation
import UIKit
import EngineBackends
import EngineCore
import EngineKit

// The game's runtime on iOS (docs/iOS.md). UIKit owns the main run loop: `UIApplicationMain`
// never returns, and the window scene the engine draws into only exists once the app has
// launched. So `Engine.runApp` starts the app, makes the engine and the game when the scene
// connects, and runs one frame per display refresh from a `CADisplayLink`, like the browser's
// `requestAnimationFrame` loop (GamePlayerWeb.swift). The exported game's `main.swift` is the
// same as on the desktop: `GamePlayer.main(module:)`.

extension Engine {
    /// The iOS main loop. Starts the app; once its window scene connects, calls `make` to create
    /// the engine (which opens full screen in that scene) and the game, then runs a frame per
    /// display refresh until `quit()` or the scene goes away. Rendering pauses while the app is in
    /// the background. A failure to start is shown on screen and printed to standard error.
    /// Never returns. (Elsewhere, create the engine and call `run(_:)`.)
    public static func runApp(_ make: @escaping @MainActor () throws -> (engine: Engine, game: any Game)) -> Never {
        UIKitApp.run { scene in
            let engine: Engine
            do {
                let made = try make()
                engine = made.engine
                do {
                    try engine.start(made.game)
                } catch {
                    engine.finish()
                    throw error
                }
            } catch {
                FileHandle.standardError.write(Data("\(error)\n".utf8))
                UIKitApp.showError("The game couldn't start:\n\n\(error)", in: scene)
                return
            }
            UIKitFrameDriver.start(tick: { try engine.tick() }, finish: { error in
                engine.finish()
                if let error {
                    FileHandle.standardError.write(Data("\(error)\n".utf8))
                    UIKitApp.showError("The game stopped:\n\n\(error)", in: scene)
                    return
                }
                exit(0)
            })
        }
    }
}

extension GamePlayer {
    /// The exported game's `main` on iOS: parses the launch arguments (`xcrun simctl launch <device>
    /// <bundle id> --scene ...` passes them), finds the `.pack` in the app bundle and runs the game
    /// from `Engine.runApp`.
    public static func main(module entry: (UnsafeMutableRawPointer) -> Int32,
                            arguments: [String] = Array(CommandLine.arguments.dropFirst())) -> Never {
        let options: Options
        do {
            options = try Options.parse(arguments.filter { !$0.hasPrefix("-NS") && !$0.hasPrefix("-Apple") })
        } catch {
            FileHandle.standardError.write(Data("\(error)\n".utf8))
            exit(1)
        }
        if options.version {
            print(EngineVersion.displayName)
            exit(0)
        }
        // The executable's name, as on the desktop (it names the user data folder, docs/LiveOps.md).
        let app = URL(fileURLWithPath: CommandLine.arguments.first ?? "Game").deletingPathExtension().lastPathComponent
        CrashReportUploader.prepare(app: app, reportURL: options.resolvedReportURL)
        if let choice = options.telemetry { TelemetryConsent.set(choice, app: app) }
        TelemetryClient.shared = TelemetryClient.start(app: app, baseURL: options.resolvedReportURL)
        // `entry` can't outlive this call: register the module now; the engine comes once the app runs.
        let module: GameModule
        do {
            registerEngineComponents()
            module = try register(module: entry)
        } catch {
            FileHandle.standardError.write(Data("\(error)\n".utf8))
            exit(1)
        }
        Engine.runApp {
            try prepare(options: options, registered: module) { try AssetPack(url: try findPack(explicit: options.pack)) }
        }
    }
}
#endif
