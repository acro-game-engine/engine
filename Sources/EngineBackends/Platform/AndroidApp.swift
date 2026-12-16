#if os(Android)
import CAndroid
import Foundation
import EngineCore

/// The Android app around the engine (docs/Android.md). Android's `NativeActivity` loads the
/// game's shared library and calls `ANativeActivity_onCreate` (Sources/CAndroid/glue.c), which
/// calls the game's `acro_android_main`, which calls `Engine.runApp` and so `AndroidApp.run`.
///
/// Everything runs on the activity's main thread, the app process's first thread: the activity's
/// callbacks, the input queue and sensors (on that thread's `ALooper`) and the frames
/// (`AChoreographer`, one per display refresh, `AndroidFrameDriver`). That thread is Swift's main
/// actor: the runtime takes the process's first thread as the main thread, and libdispatch's main
/// queue is drained from the same looper (`DispatchQueue.main`, `Task { @MainActor in }`), so the
/// `@MainActor` engine needs no thread of its own. (The NDK's android_native_app_glue runs the
/// game on a second thread instead, where `MainActor.assumeIsolated` would trap.) A frame that
/// blocks the main thread for seconds makes Android report the app as not responding, as a slow
/// frame in any app would.
///
/// Life cycle: the engine is made when the first native window arrives (`start`); while the app
/// has no window (in the background) frames stop and the Vulkan surface is released; a new window
/// gets a new surface. When the activity is destroyed, the engine finishes and the process exits
/// (the manifest's `configChanges` keeps rotation and keyboard changes from destroying it).
@MainActor
package enum AndroidApp {
    package private(set) static var activity: UnsafeMutablePointer<ANativeActivity>?
    /// The activity's current native window (`ANativeWindow`); nil in the background.
    package private(set) static var nativeWindow: OpaquePointer?
    /// Between onResume and onPause.
    package private(set) static var isResumed = false
    package private(set) static var hasFocus = false
    /// The engine's window, which gets input, window and sensor changes.
    static weak var window: AndroidWindow?
    /// Where the APK's `assets/acro/` files were extracted (internal storage).
    package private(set) static var assetDirectory: URL?
    private static var start: (@MainActor () -> Void)?
    private static var looper: OpaquePointer?
    private static var inputQueue: OpaquePointer?
    /// Called when the activity is destroyed (the engine finishes).
    package static var onDestroy: (@MainActor () -> Void)?

    /// Installs the activity callbacks and readies the process (logging, the main queue, files,
    /// assets). `start` runs once, when the activity's first window exists. Returns at once:
    /// Android drives everything after from the main thread's looper.
    package static func run(start: @escaping @MainActor () -> Void) {
        guard let activity = acro_android_activity() else {
            FileHandle.standardError.write(Data("AndroidApp.run: no activity (call Engine.runApp from acro_android_main)\n".utf8))
            return
        }
        self.activity = activity
        self.start = start
        looper = ALooper_forThread()
        installLogHandler()
        applyLogProperty()
        prepareFiles(activity)
        applyEnvironmentProperty(activity)
        installCallbacks(activity)
        watchMainQueue()
        acro_android_set_immersive(activity)
        requestMaxRefreshRate()
    }

    /// The display's refresh rate the app asked for (its highest at the current resolution: 120 Hz
    /// on phones that have it, where Android otherwise keeps apps at 60); 0 until known.
    package private(set) static var refreshRate: Float = 0

    private static func requestMaxRefreshRate() {
        guard let activity else { return }
        refreshRate = acro_android_request_max_refresh_rate(activity)
        if refreshRate > 0 { EngineLog.info("Android: display refresh \(Int(refreshRate.rounded())) Hz", category: .engine) }
    }

    // MARK: Callbacks

    private static func installCallbacks(_ activity: UnsafeMutablePointer<ANativeActivity>) {
        let callbacks = activity.pointee.callbacks!
        callbacks.pointee.onStart = { _ in }
        callbacks.pointee.onResume = { _ in MainActor.assumeIsolated { AndroidApp.setResumed(true) } }
        callbacks.pointee.onPause = { _ in MainActor.assumeIsolated { AndroidApp.setResumed(false) } }
        callbacks.pointee.onStop = { _ in }
        callbacks.pointee.onDestroy = { _ in MainActor.assumeIsolated { AndroidApp.destroyed() } }
        callbacks.pointee.onSaveInstanceState = { _, size in
            size?.pointee = 0
            return nil
        }
        callbacks.pointee.onWindowFocusChanged = { _, focused in
            MainActor.assumeIsolated { AndroidApp.setFocus(focused != 0) }
        }
        callbacks.pointee.onNativeWindowCreated = { _, window in
            MainActor.assumeIsolated { AndroidApp.windowCreated(window) }
        }
        callbacks.pointee.onNativeWindowResized = { _, _ in
            MainActor.assumeIsolated { AndroidApp.window?.layoutChanged() }
        }
        callbacks.pointee.onNativeWindowRedrawNeeded = { _, _ in }
        callbacks.pointee.onNativeWindowDestroyed = { _, window in
            MainActor.assumeIsolated { AndroidApp.windowDestroyed(window) }
        }
        callbacks.pointee.onInputQueueCreated = { _, queue in
            MainActor.assumeIsolated { AndroidApp.attachInputQueue(queue) }
        }
        callbacks.pointee.onInputQueueDestroyed = { _, queue in
            MainActor.assumeIsolated { AndroidApp.detachInputQueue(queue) }
        }
        callbacks.pointee.onContentRectChanged = { _, _ in
            MainActor.assumeIsolated { AndroidApp.window?.layoutChanged() }
        }
        callbacks.pointee.onConfigurationChanged = { _ in
            MainActor.assumeIsolated { AndroidApp.window?.configurationChanged() }
        }
        callbacks.pointee.onLowMemory = { _ in
            MainActor.assumeIsolated { EngineLog.warning("Android: low memory", category: .engine) }
        }
    }

    private static func setResumed(_ resumed: Bool) {
        isResumed = resumed
        window?.lifecycleChanged()
        if resumed, let activity {
            acro_android_set_immersive(activity)
            requestMaxRefreshRate()
        }
        AndroidFrameDriver.update()
    }

    private static func setFocus(_ focused: Bool) {
        hasFocus = focused
        window?.lifecycleChanged()
        // Leaving immersive mode (a swipe from the edge, a dialog) ends with focus coming back.
        if focused, let activity { acro_android_set_immersive(activity) }
    }

    private static func windowCreated(_ window: OpaquePointer?) {
        nativeWindow = window
        if let start {
            self.start = nil
            start()
        } else {
            self.window?.nativeWindowChanged()
        }
        AndroidFrameDriver.update()
    }

    private static func windowDestroyed(_ window: OpaquePointer?) {
        // Before returning, nothing may use the window any more: the surface goes now.
        if nativeWindow == window { nativeWindow = nil }
        self.window?.nativeWindowChanged()
        AndroidFrameDriver.update()
    }

    private static func destroyed() {
        EngineLog.info("Android: the activity was destroyed", category: .engine)
        AndroidFrameDriver.stop(nil)
        onDestroy?()
        onDestroy = nil
        exit(0)
    }

    /// Ends the activity (the game quit): Android then destroys it, and `onDestroy` exits.
    package static func finish() {
        if let activity { ANativeActivity_finish(activity) }
    }

    // MARK: Input queue

    private static let inputIdent: Int32 = 1
    private static let mainQueueIdent: Int32 = 2
    private static let sensorIdent: Int32 = 3

    private static func attachInputQueue(_ queue: OpaquePointer?) {
        guard let queue else { return }
        inputQueue = queue
        AInputQueue_attachLooper(queue, looper, inputIdent, { _, _, _ in
            MainActor.assumeIsolated { AndroidApp.drainInput() }
            return 1
        }, nil)
    }

    private static func detachInputQueue(_ queue: OpaquePointer?) {
        guard let queue, queue == inputQueue else { return }
        AInputQueue_detachLooper(queue)
        inputQueue = nil
    }

    private static func drainInput() {
        guard let queue = inputQueue else { return }
        var event: OpaquePointer?
        while AInputQueue_getEvent(queue, &event) >= 0, let current = event {
            // The IME may take the event (the soft keyboard's keys).
            if AInputQueue_preDispatchEvent(queue, current) != 0 { continue }
            let handled = window?.handle(current) ?? false
            AInputQueue_finishEvent(queue, current, handled ? 1 : 0)
        }
    }

    // MARK: Main queue

    /// libdispatch's main queue runs from this looper (see the type's notes).
    private static func watchMainQueue() {
        let fd = acro_android_main_queue_fd()
        guard fd >= 0 else { return }
        ALooper_addFd(looper, fd, mainQueueIdent, Int32(ALOOPER_EVENT_INPUT), { _, _, _ in
            acro_android_drain_main_queue()
            return 1
        }, nil)
        // Work queued before the fd was watched.
        acro_android_drain_main_queue()
    }

    /// The main thread's looper, for sensor queues.
    static var mainLooper: OpaquePointer? { looper }
    static var sensorLooperIdent: Int32 { sensorIdent }

    // MARK: Logging and files

    /// EngineLog to logcat at its level (standard output and error go there too, as info lines:
    /// glue.c). Tag "Acro".
    /// Apps get no environment, so `ENGINE_LOG` can't be set for them: the system property
    /// `debug.acro.log` stands in for it, read at launch (`adb shell setprop debug.acro.log input=debug`,
    /// then start the app; `setprop debug.acro.log ""` to clear it).
    private static func applyLogProperty() {
        var value = [CChar](repeating: 0, count: 128)  // PROP_VALUE_MAX is 92
        guard __system_property_get("debug.acro.log", &value) > 0 else { return }
        let spec = String(cString: value)
        let ignored = EngineLog.configure(spec)
        EngineLog.info("Android: debug.acro.log = \(spec)\(ignored.isEmpty ? "" : " (ignored: \(ignored.joined(separator: ", ")))")",
                       category: .engine)
    }

    /// Apps get no environment either: the system property `debug.acro.env` sets engine variables
    /// at launch, comma-separated `NAME=value` pairs where `ENGINE_` may be left off (a property
    /// holds 91 characters): `adb shell setprop debug.acro.env quality=low,resolution=1.5x`, then
    /// start the app; `setprop debug.acro.env ""` to clear it. Relative paths are in the app's
    /// internal storage (`adb shell run-as <package> cat files/s.png`).
    ///
    /// Longer settings go in `acro.env` in the app's external files folder, one `NAME=value` a line
    /// (`adb push acro.env /sdcard/Android/data/<package>/files/`); `adb pull` reads files the app
    /// writes there (a release build's internal storage can't be read).
    private static func applyEnvironmentProperty(_ activity: UnsafeMutablePointer<ANativeActivity>) {
        var pairs: [Substring] = []
        var value = [CChar](repeating: 0, count: 128)
        if __system_property_get("debug.acro.env", &value) > 0 { pairs += String(cString: value).split(separator: ",") }
        if let external = activity.pointee.externalDataPath.map({ String(cString: $0) }),
           let text = try? String(contentsOfFile: external + "/acro.env", encoding: .utf8) {
            pairs += text.split(whereSeparator: \.isNewline).filter { !$0.hasPrefix("#") }
        }
        guard !pairs.isEmpty else { return }
        var applied: [String] = []
        for pair in pairs {
            let parts = pair.split(separator: "=", maxSplits: 1).map { $0.trimmingCharacters(in: .whitespaces) }
            guard parts.count == 2, !parts[0].isEmpty else { continue }
            let upper = parts[0].uppercased()
            let name = upper.hasPrefix("ENGINE_") ? upper : "ENGINE_" + upper
            setenv(name, parts[1], 1)
            applied.append("\(name)=\(parts[1])")
        }
        EngineLog.info("Android: debug.acro.env / acro.env set \(applied.joined(separator: " "))", category: .engine)
    }

    private static func installLogHandler() {
        EngineLog.setHandler { level, text in
            let priority: android_LogPriority = switch level {
            case .trace: ANDROID_LOG_VERBOSE
            case .debug: ANDROID_LOG_DEBUG
            case .info: ANDROID_LOG_INFO
            case .warning: ANDROID_LOG_WARN
            case .error: ANDROID_LOG_ERROR
            case .fault: ANDROID_LOG_FATAL
            }
            _ = __android_log_write(Int32(priority.rawValue), "Acro", text)
        }
    }

    /// HOME, TMPDIR and the user data folder go to the app's internal storage (no other place is
    /// writable), and the APK's `assets/acro/` files (engine shaders and fonts, the game's pack)
    /// are extracted there: see `AndroidAssets`. `ENGINE_RESOURCES` and `ENGINE_PACK` then point at
    /// them unless already set.
    private static func prepareFiles(_ activity: UnsafeMutablePointer<ANativeActivity>) {
        guard let path = activity.pointee.internalDataPath.map({ String(cString: $0) }) else { return }
        let home = URL(fileURLWithPath: path, isDirectory: true)
        let tmp = home.appendingPathComponent("tmp", isDirectory: true)
        try? FileManager.default.createDirectory(at: tmp, withIntermediateDirectories: true)
        setenv("HOME", path, 1)
        setenv("TMPDIR", tmp.path, 1)
        // The process starts in "/", which isn't writable: relative paths (ENGINE_SCREENSHOT=s.png) land here.
        _ = FileManager.default.changeCurrentDirectoryPath(path)
        guard let manager = activity.pointee.assetManager else { return }
        let destination = home.appendingPathComponent("acro", isDirectory: true)
        do {
            let files = try AndroidAssets.extract(from: manager, to: destination)
            assetDirectory = destination
            let engine = destination.appendingPathComponent("engine", isDirectory: true)
            if FileManager.default.fileExists(atPath: engine.path) { setenv("ENGINE_RESOURCES", engine.path, 0) }
            if let pack = files.first(where: { $0.hasSuffix(".pack") && !$0.contains("/") }) {
                setenv("ENGINE_PACK", destination.appendingPathComponent(pack).path, 0)
            }
        } catch {
            EngineLog.error("Android: extracting the app's assets failed: \(error)", category: .engine)
        }
    }
}

/// The APK's `assets/acro/` folder. Android can't list an APK's asset folders recursively, so
/// the packager writes `assets/acro/manifest.txt`: one relative path per line (`engine/Shaders/
/// blit.frag.spv`, `Game.pack`), first line a version stamp. Files are copied to internal storage
/// on first launch, and again whenever the manifest changes (a new APK), since the engine reads
/// resources and packs through file paths.
package enum AndroidAssets {
    package static let manifestName = "manifest.txt"

    /// Copies the files the manifest lists into `destination` unless the same manifest was
    /// extracted there already. Returns the listed paths; [] when the APK has no manifest.
    @discardableResult
    package static func extract(from manager: OpaquePointer, to destination: URL) throws -> [String] {
        guard let manifest = read(manager, "acro/\(manifestName)") else { return [] }
        let text = String(decoding: manifest, as: UTF8.self)
        let files = text.split(separator: "\n").dropFirst().map { String($0) }.filter { !$0.isEmpty }
        let stamp = destination.appendingPathComponent(manifestName)
        if let existing = try? Data(contentsOf: stamp), existing == manifest { return files }
        let started = Date()
        try? FileManager.default.removeItem(at: destination)
        for file in files {
            guard !file.contains(".."), let asset = AAssetManager_open(manager, "acro/\(file)", Int32(AASSET_MODE_STREAMING)) else {
                throw AndroidAssetError(file: file)
            }
            defer { AAsset_close(asset) }
            let url = destination.appendingPathComponent(file)
            try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
            guard let out = fopen(url.path, "wb") else { throw AndroidAssetError(file: file) }
            defer { fclose(out) }
            var buffer = [UInt8](repeating: 0, count: 1 << 16)
            while true {
                let count = buffer.withUnsafeMutableBytes { AAsset_read(asset, $0.baseAddress, $0.count) }
                if count < 0 { throw AndroidAssetError(file: file) }
                if count == 0 { break }
                guard buffer.withUnsafeBytes({ fwrite($0.baseAddress!, 1, Int(count), out) }) == Int(count) else {
                    throw AndroidAssetError(file: file)
                }
            }
        }
        // Written last: an interrupted extraction is redone on the next launch.
        try manifest.write(to: stamp)
        EngineLog.info("Android: extracted \(files.count) asset files in \(Int(Date().timeIntervalSince(started) * 1000)) ms",
                       category: .engine)
        return files
    }

    private static func read(_ manager: OpaquePointer, _ name: String) -> Data? {
        guard let asset = AAssetManager_open(manager, name, Int32(AASSET_MODE_BUFFER)) else { return nil }
        defer { AAsset_close(asset) }
        guard let bytes = AAsset_getBuffer(asset) else { return nil }
        return Data(bytes: bytes, count: Int(AAsset_getLength(asset)))
    }
}

struct AndroidAssetError: Error, CustomStringConvertible {
    var file: String
    var description: String { "couldn't copy assets/acro/\(file) out of the APK" }
}

/// Runs a main loop from `AChoreographer`: `tick` once per display refresh while the app is
/// resumed and has a window, until it returns false or throws; then `finish` once. Like
/// `UIKitFrameDriver` on iOS and `requestAnimationFrame` in browsers.
@MainActor
package enum AndroidFrameDriver {
    private static var tick: (@MainActor () throws -> Bool)?
    private static var finish: (@MainActor (Error?) -> Void)?
    /// A frame callback is posted and hasn't run yet.
    private static var posted = false
    /// Display refreshes that ran `tick`.
    package private(set) static var frames = 0

    package static func start(tick: @escaping @MainActor () throws -> Bool, finish: @escaping @MainActor (Error?) -> Void) {
        precondition(self.tick == nil, "AndroidFrameDriver is already running")
        self.tick = tick
        self.finish = finish
        update()
    }

    private static var shouldRun: Bool { tick != nil && AndroidApp.nativeWindow != nil && AndroidApp.isResumed }

    /// Posts the next frame if frames should run and none is posted (call after a life cycle change).
    static func update() {
        guard shouldRun, !posted else { return }
        posted = true
        acro_android_post_frame_callback({ _, _ in
            MainActor.assumeIsolated { AndroidFrameDriver.frame() }
        }, nil)
    }

    private static func frame() {
        posted = false
        guard shouldRun, let tick else { return }
        frames += 1
        do {
            if try tick() {
                update()
                return
            }
            stop(nil)
        } catch {
            stop(error)
        }
    }

    static func stop(_ error: Error?) {
        guard tick != nil else { return }
        tick = nil
        let finish = self.finish
        self.finish = nil
        finish?(error)
    }
}
#endif
