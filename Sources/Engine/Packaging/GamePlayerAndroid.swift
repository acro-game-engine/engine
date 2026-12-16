#if os(Android)
import Foundation
import EngineBackends
import EngineCore
import EngineKit

// The game's runtime on Android (docs/Android.md). Android's NativeActivity owns the process: it
// loads the game's shared library and calls `ANativeActivity_onCreate` on the main thread, which
// calls the game's `acro_android_main` (Sources/CAndroid/glue.c). The native window the engine
// draws into only exists once the activity has started, and frames come from `AChoreographer`, as
// on iOS from a `CADisplayLink` (GamePlayerIOS.swift). A game's library therefore has no
// `main.swift`; it exports its entry point instead:
//
//     @_cdecl("acro_android_main") public func androidMain() {
//         Engine.runApp { (try Engine(config: EngineConfig(title: "My Game")), MyGame()) }
//     }
//
// or, for an exported game, `GamePlayer.androidMain(module:)`.

extension Engine {
    /// The Android main loop. Installs the activity's callbacks and returns; once the activity's
    /// window exists, calls `make` to create the engine (full screen in that window) and the game,
    /// then runs a frame per display refresh until `quit()` or the activity is destroyed. Frames
    /// pause while the app is in the background (no window). Call it from `acro_android_main`, on
    /// the main thread. A failure to start is logged (logcat, tag "Acro") and ends the activity.
    public nonisolated static func runApp(_ make: @escaping @MainActor () throws -> (engine: Engine, game: any Game)) {
        MainActor.assumeIsolated {
            AndroidApp.run {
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
                    EngineLog.fault("The game couldn't start: \(error)", category: .engine)
                    AndroidApp.finish()
                    return
                }
                AndroidFrameDriver.start(tick: { try engine.tick() }, finish: { error in
                    engine.finish()
                    if let error { EngineLog.fault("The game stopped: \(error)", category: .engine) }
                    AndroidApp.finish()
                })
            }
        }
    }
}

extension GamePlayer {
    /// The exported game's entry point on Android, called from its `acro_android_main`: registers
    /// the module and runs the game from `Engine.runApp`, with the `.pack` the APK carries
    /// (extracted to internal storage: `ENGINE_PACK`). Launch arguments aren't available
    /// (`am start` extras would need Java), so `options` stands in for them.
    public nonisolated static func androidMain(module entry: (UnsafeMutableRawPointer) -> Int32, arguments: [String] = []) {
        // Called on the main thread (acro_android_main), where `entry` is used and then dropped.
        nonisolated(unsafe) let entry = entry
        MainActor.assumeIsolated {
            let options: Options
            let module: GameModule
            do {
                options = try Options.parse(arguments)
                registerEngineComponents()
                module = try register(module: entry)
            } catch {
                EngineLog.fault("\(error)", category: .engine)
                return
            }
            let app = ProcessInfo.processInfo.processName
            CrashReportUploader.prepare(app: app, reportURL: options.resolvedReportURL)
            if let choice = options.telemetry { TelemetryConsent.set(choice, app: app) }
            TelemetryClient.shared = TelemetryClient.start(app: app, baseURL: options.resolvedReportURL)
            Engine.runApp {
                try prepare(options: options, registered: module) { try AssetPack(url: try findPack(explicit: options.pack)) }
            }
        }
    }
}
#endif
