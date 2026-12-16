#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineBackends
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

public struct EngineConfig: Sendable {
    public var title: String
    public var width: Int
    public var height: Int
    /// Keep the window at `width` x `height` even when that is larger than the screen (macOS,
    /// Metal only; it hangs off the bottom right). Otherwise it is shrunk to fit, as usual.
    public var allowsWindowLargerThanScreen = false
    /// The smallest size (points) the user can resize the window to (`NSWindow.contentMinSize`,
    /// `glfwSetWindowSizeLimits`); nil leaves it to the OS. A smaller `width` x `height` opens
    /// at this size (`openingWindowSize`).
    public var minimumWindowSize: (width: Int, height: Int)?
    /// The app icon: the Dock icon on macOS (Metal and Vulkan), the window and taskbar icon
    /// elsewhere (`glfwSetWindowIcon`; Wayland ignores it). nil keeps the OS default. A square
    /// image of 256 pixels or more looks sharp everywhere.
    public var icon: Image?
    /// The size the window opens at: `width` x `height`, at least `minimumWindowSize`.
    public var openingWindowSize: (width: Int, height: Int) {
        guard let minimum = minimumWindowSize else { return (width, height) }
        return (max(width, minimum.width), max(height, minimum.height))
    }
    /// nil picks the `ENGINE_BACKEND` environment variable, then the platform default.
    public var backend: GraphicsBackend?
    /// Show the game in the terminal it was started from instead of a window (also
    /// `ENGINE_TERMINAL=1`): the GPU renders offscreen and each frame is drawn as colored
    /// half-block characters; keys and the mouse come from the terminal (TerminalWindow.swift).
    /// macOS and Linux, with the Metal, Vulkan or null backend.
    public var terminal = false
    public var clearColor: Vec4
    /// Show the performance overlay at startup (overridable with `ENGINE_OVERLAY=0|1`).
    public var showDebugOverlay: Bool
    /// Key that toggles the overlay; nil disables the shortcut.
    public var debugOverlayKey: Key?
    /// Quality preset (overridable with `ENGINE_QUALITY=low|medium|high|ultra`). Defaults to
    /// `defaultQuality`.
    public var quality: RenderQuality
    /// Lowers the render scale when the GPU can't keep up with the display, and raises it back
    /// (`DynamicResolution`); nil renders at `renderResolution` always. Defaults to
    /// `defaultDynamicResolution`; `ENGINE_DYNAMIC_RESOLUTION=0|1` overrides it.
    public var dynamicResolution: DynamicResolution? = EngineConfig.defaultDynamicResolution
    #if os(iOS) || os(Android)
    /// Phones: Low at up to the screen's full resolution, with dynamic resolution holding the
    /// display's rate (the same as `GameSettings`' defaults). On a Snapdragon 6 Gen 1 (Adreno 710,
    /// 2400x1080, 120 Hz) SampleGame holds 120 FPS at full resolution (6.2 ms of GPU a frame);
    /// High needed 31 ms.
    public static let defaultQuality = RenderQuality.low
    public static let defaultRenderResolution = RenderResolution.native
    public static let defaultDynamicResolution: DynamicResolution? = DynamicResolution()
    #else
    public static let defaultQuality = RenderQuality.high
    public static let defaultRenderResolution = RenderResolution.native
    public static let defaultDynamicResolution: DynamicResolution? = nil
    #endif
    /// MSAA samples for the screen pass (clamped to what the GPU supports). nil uses
    /// `quality.sampleCount`.
    public var sampleCount: Int?
    /// Size the scene renders at (overridable with `ENGINE_RESOLUTION=720p|4k|16k|1920x1080|performance|native…`).
    public var renderResolution: RenderResolution
    /// Scales an offscreen scene into the window (overridable with
    /// `ENGINE_UPSCALER=bilinear|fsr1|fsr1:<sharpness>|metalfx|metalfx-temporal|taau|taau:<sharpness>|fsr3|fsr3:<sharpness>`).
    /// A temporal upscaler forces MSAA to 1x.
    public var upscaler: Upscaler
    /// Cap the frame rate at the display refresh rate (overridable with `ENGINE_VSYNC=0|1`).
    /// Turn it off to see how fast a scene really runs.
    public var vsync: Bool
    /// Host an MCP server so AI clients can pause, step, drive (injected input), screenshot and
    /// inspect the game (see GameMCP.swift). Off by default; `ENGINE_MCP=1` (stdio),
    /// `ENGINE_MCP=http[:<port>]` or `ENGINE_MCP=0` override it.
    public var mcp: EngineMCPMode = .off
    /// Key that toggles the CPU profiler and its timeline in the overlay (`ENGINE_PROFILER=1`
    /// starts it on); nil disables the shortcut. See `Profiler`.
    public var profilerKey: Key? = .f3
    /// Key that saves the profiler's recent frames as Chrome trace JSON; nil disables it.
    public var profilerExportKey: Key? = .f4

    public init(
        title: String = "Game",
        width: Int = 1280,
        height: Int = 720,
        backend: GraphicsBackend? = nil,
        clearColor: Vec4 = Vec4(0.05, 0.05, 0.08, 1),
        showDebugOverlay: Bool = true,
        debugOverlayKey: Key? = .grave,
        quality: RenderQuality = EngineConfig.defaultQuality,
        sampleCount: Int? = nil,
        renderResolution: RenderResolution = EngineConfig.defaultRenderResolution,
        upscaler: Upscaler = .bilinear,
        vsync: Bool = true
    ) {
        self.title = title
        self.width = width
        self.height = height
        self.backend = backend
        self.clearColor = clearColor
        self.showDebugOverlay = showDebugOverlay
        self.debugOverlayKey = debugOverlayKey
        self.quality = quality
        self.sampleCount = sampleCount
        self.renderResolution = renderResolution
        self.upscaler = upscaler
        self.vsync = vsync
    }
}

/// Implement this to make a game. All callbacks run on the main thread.
@MainActor
public protocol Game: AnyObject {
    /// Create GPU resources here.
    func setup(engine: Engine) throws
    /// Advance simulation. `dt` is in seconds.
    func update(engine: Engine, dt: Float)
    /// Record offscreen passes (shadow maps, …) before the screen pass. Optional.
    func renderOffscreen(engine: Engine, frame: Frame)
    /// Record the screen pass.
    func render(engine: Engine, pass: RenderPass)
}

extension Game {
    public func renderOffscreen(engine: Engine, frame: Frame) {}
}

@MainActor
public final class Engine {
    public let device: RenderDevice
    public let input = Input()
    public var clearColor: Vec4
    /// The active quality preset. Games use it to size shadow maps, filters, etc.
    /// Active quality preset. Changes apply to engine-managed rendering on the next frame
    /// (including bloom and `SceneRenderer` shadow settings). The device's MSAA sample count
    /// is fixed when the engine is created; changing this property does not recreate it.
    public var quality: RenderQuality
    /// Depth the screen pass clears to: 1 for standard depth, 0 for reversed-Z.
    public var clearDepth: Float = 1
    /// Post-processing for the scene (exposure, bloom, tonemapping; see `PostProcessSettings`).
    /// nil (the default) renders the scene straight into the sRGB target as before. Otherwise
    /// the scene pass renders linear HDR into an RGBA16F image and `PostProcessor` turns it into
    /// the displayed image before the upscaler and the window pass. `SceneRenderer.prepare` sets
    /// it from the world's `PostProcess` component every frame. Switching it on or off takes
    /// effect at the next frame (the scene pass's format is chosen when a frame begins), and
    /// `quality.bloom` false turns bloom off.
    public var postProcess: PostProcessSettings? {
        didSet {
            // Turning auto exposure on (or post-processing back on) converges at once instead of adapting.
            if postProcess?.autoExposure == true && oldValue?.autoExposure != true { postProcessor?.resetExposure() }
        }
    }
    /// Runs `postProcess` (created at startup; nil if its shaders failed to load).
    public private(set) var postProcessor: PostProcessor?
    /// Size the scene renders at. Changes take effect next frame; a size larger than
    /// `device.maxTextureSize`, or too big for the MSAA memory budget at the current sample
    /// count, is rejected (printed) and the previous value kept.
    /// Lowers the render scale below `renderResolution` while the GPU can't keep up with the
    /// display (`DynamicResolution`); nil turns it off (the scale goes back to 1).
    public var dynamicResolution: DynamicResolution? {
        didSet { if dynamicResolution == nil { dynamicController = DynamicResolutionController() } }
    }
    /// The share of `renderResolution`'s scale dynamic resolution renders at now (1: all of it).
    public var dynamicResolutionScale: Float { dynamicResolution == nil ? 1 : dynamicController.scale }
    var dynamicController = DynamicResolutionController()
    /// `renderResolution` scaled by dynamic resolution: what this frame renders at.
    public var effectiveRenderResolution: RenderResolution {
        dynamicResolution == nil ? renderResolution : DynamicResolution.apply(dynamicController.scale, to: renderResolution)
    }
    public var renderResolution: RenderResolution {
        didSet {
            if let error = validate(renderResolution) {
                EngineLog.warning("Render resolution \(renderResolution) rejected: \(error)")
                renderResolution = oldValue
            }
        }
    }
    /// How an offscreen scene is scaled into the window. One that can't run here (the backend
    /// doesn't support it, or it's temporal and the device was created with MSAA; the sample
    /// count is fixed at startup: start with a temporal upscaler, or `sampleCount: 1`, to switch
    /// to one at runtime) falls back along `Upscaler.fallbacks` (FSR 3 → TAAU → FSR 1 →
    /// bilinear), logging which it picked and why; reading it back gives the one in use.
    public var upscaler: Upscaler {
        didSet {
            upscaler = Self.resolve(upscaler, unsupported: unsupported)
            device.upscaler = upscaler
        }
    }

    /// `requested`, or the fallback `Upscaler.choose` picks (logged once, with the reason).
    private static func resolve(_ requested: Upscaler, unsupported: (Upscaler) -> String?) -> Upscaler {
        let (chosen, reason) = Upscaler.choose(requested, unsupported: unsupported)
        if let reason { EngineLog.info("Upscaler \(requested) can't run (\(reason)); using \(chosen) instead") }
        return chosen
    }

    /// Whether `upscaler` can be selected now (see `upscaler`).
    public func supports(_ upscaler: Upscaler) -> Bool {
        unsupported(upscaler) == nil
    }

    private func unsupported(_ upscaler: Upscaler) -> String? {
        if !device.supports(upscaler) { return "not supported on \(device.backend.rawValue)" }
        if upscaler.isTemporal && device.sampleCount > 1 {
            return "temporal upscalers need 1x MSAA, and this device was created with \(device.sampleCount)x"
        }
        return nil
    }

    /// Whether a temporal upscaler is in use this frame (selected, and the scene renders
    /// offscreen). Then `jitter` is nonzero and the scene pass has a motion-vector attachment.
    public var temporalUpscaling: Bool {
        upscaler.isTemporal && effectiveRenderResolution.size(window: window.framebufferSize) != nil
    }

    /// This frame's sub-pixel projection jitter in render pixels (Halton 2, 3; see
    /// `TemporalJitter`), or zero without temporal upscaling. Apply it with `jittered(_:)`.
    public var jitter: Vec2 {
        let window = window.framebufferSize
        guard upscaler.isTemporal, let render = effectiveRenderResolution.size(window: window) else { return .zero }
        let output = letterboxRect(image: render, window: window)
        let phases = TemporalJitter.phaseCount(renderWidth: render.width, outputWidth: output.width)
        return TemporalJitter.offset(frame: frameCount, phaseCount: phases)
    }

    /// The jitter the previous frame was rendered with (zero if it had none).
    public private(set) var previousJitter: Vec2 = .zero

    /// `projection` (or a view-projection) shifted by this frame's `jitter`. Unchanged without
    /// temporal upscaling. Compute motion vectors from the unjittered matrices. The upscaler also
    /// gets `projection` (`TemporalInputs.projection`; FSR 3 converts depth to distance with it),
    /// so jitter the main camera's projection last.
    public func jittered(_ projection: Mat4) -> Mat4 {
        let jitter = jitter
        guard jitter != .zero else { return projection }
        device.temporalInputs.projection = projection
        return projection.jittered(clipOffset: TemporalJitter.clipOffset(jitter, renderSize: renderSize))
    }

    /// Discards a temporal upscaler's accumulated history next frame. Call on camera cuts and
    /// scene switches; the engine does it itself when the render or window size, or the upscaler, changes.
    public func resetTemporalHistory() {
        historyResetRequested = true
        postProcessor?.resetExposure()
    }

    private var historyResetRequested = true
    /// What the last frame's temporal history was accumulated for; a change resets it.
    private var lastTemporalSetup: (render: (width: Int, height: Int), window: (width: Int, height: Int), upscaler: Upscaler)?
    /// Wait for the display refresh before presenting. false renders as fast as possible
    /// (may tear on Vulkan when the surface only offers immediate presentation).
    public var vsync: Bool {
        get { device.vsync }
        set { device.vsync = newValue }
    }
    /// Seconds since `run` started.
    public private(set) var time: Double = 0
    public private(set) var frameCount = 0
    /// Why the main loop ended ("the window's close button was clicked", "quit() was called"):
    /// set when `run` returns, and printed to standard error then.
    public private(set) var quitReason: String?
    /// Timing and draw statistics for the previous frame.
    public private(set) var stats = FrameStats()
    /// Every rendered frame's per-pass GPU times, draws, triangles and GPU memory, and the
    /// captures made of them (`profiler.*` MCP tools, the editor's Profiler panel).
    public let gpuProfiler = GPUProfileRecorder()
    public var showDebugOverlay: Bool
    public var debugOverlayKey: Key?
    /// Extra lines for the debug overlay, under the frame stats (refreshed with them, four times
    /// a second): a game's own numbers, such as a network connection's
    /// (`{ client.statsReport().overlayLines }`, see NetStats.swift).
    public var debugOverlayLines: (@MainActor () -> [String])?
    public var profilerKey: Key?
    public var profilerExportKey: Key?
    /// Set via ENGINE_PROFILE_TRACE=<path.json>: the whole run's profile is written there at exit.
    private var profileTraceURL: URL?
    /// The 2D UI draw list (see `UIDrawList`). Cleared at the start of each frame; fill it in
    /// `Game.update` or `Game.render`, in points. The engine draws it in the window pass, at
    /// window resolution, over the scene and under the debug overlay.
    public let ui = UIDrawList()
    /// Immediate-mode 3D debug shapes (see `DebugDraw`). Aged every frame before `Game.update`
    /// (shapes without a duration last one frame). A `SceneRenderer` made with `init(engine:)`
    /// draws it in the screen pass; pass it to `SceneRenderer.renderView` or a
    /// `DebugDrawRenderer` to draw it elsewhere.
    public let debugDraw = DebugDraw()
    /// Opt-in entity world. When set, `run` calls `world.update(dt:)` (fixed steps, update
    /// stages, transform propagation, render prep) right after `Game.update` each frame, with
    /// the same dt (a fixed 1/60 s in screenshot mode, so fixed steps stay deterministic).
    public var world: World?
    /// Sound output (see `AudioSystem`). Created on first use, so games without sound never
    /// open an audio device: the platform default (`ENGINE_AUDIO` overrides it), or the silent
    /// offline device during automated screenshots so frames don't depend on audio timing.
    /// `run` calls `audio.update(dt:)` after `Game.update` each frame and shuts it down at exit.
    public var audio: AudioSystem {
        if let audioSystem { return audioSystem }
        // The null backend has no device to show frames on, and no speakers to play to either.
        let system = AudioSystem.makeDefault(headless: automatedScreenshot != nil || device.backend == .null)
        audioSystem = system
        return system
    }
    private var audioSystem: AudioSystem?

    /// Scripted input (`InputStep`s) played into `input` over game time, after the window's
    /// events each frame (see InputInjection.swift). Waits while paused.
    public let inputPlayer = InputPlayer()
    /// Multiplies the dt `Game.update` and `world` get (0 to 100). Audio and `time` keep real time.
    public var timeScale: Double = 1 {
        didSet { timeScale = min(max(timeScale.isFinite ? timeScale : 1, 0), 100) }
    }
    /// While paused `Game.update` and `world` get dt 0 and `inputPlayer` waits; the window
    /// keeps rendering and handling events. `step(frames:)` runs frames one at a time.
    public var isPaused = false
    /// Frames `step(frames:)` still has to run.
    public private(set) var pendingSteps = 0
    /// Game time: the scaled dt summed over the frames that weren't paused.
    public private(set) var gameTime: Double = 0
    public private(set) var gameFrameCount = 0
    /// The MCP server, when `EngineConfig.mcp` or `ENGINE_MCP` turned it on.
    public private(set) var mcp: GameMCP?

    /// Pauses and runs `frames` frames at a fixed 1/60 s (the world's fixed step, when there is
    /// a world), one per rendered frame, so stepping is deterministic.
    public func step(frames: Int = 1) {
        isPaused = true
        pendingSteps += max(frames, 0)
    }

    let window: PlatformWindow
    #if !os(WASI) && !os(Windows)
    /// The window when the game shows in the terminal (`EngineConfig.terminal`): each frame is read back and drawn there.
    private var terminalWindow: TerminalWindow?
    #endif
    /// Windows from `openWindow`, until closed.
    var extraWindows: [EngineWindow] = []

    func windowClosed(_ closed: EngineWindow) {
        extraWindows.removeAll { $0 === closed }
    }

    /// Puts `items` in the macOS app menu above Quit ("Settings…" with Cmd+,); ignored on
    /// other platforms. Replaces the items set before.
    public func setAppMenuItems(_ items: [AppMenuItem]) {
        window.setAppMenuItems(items)
    }

    /// The insets, in window points, of the area clear of the screen's rounded corners, notch or
    /// Dynamic Island and home indicator (on Android: the display cutout and any system bars):
    /// keep buttons and text inside it. Changes with rotation; read it each frame. Zero on
    /// desktops and in browsers.
    public var safeAreaInsets: SafeAreaInsets { window.safeAreaInsets }
    /// The display's refresh rate in Hz (120 on phones with such screens); nil where the window
    /// doesn't know (desktop windows).
    public var displayRefreshRate: Double? { window.displayRefreshRate }
    private var overlay: DebugOverlay?
    private var uiRenderer: UIRenderer?
    /// The main loop's state from `start` on (nil before it).
    private final class MainLoop {
        let game: Game
        let clock = ContinuousClock()
        /// When setup ended (`time` counts from it), and when the last frame began.
        var start: ContinuousClock.Instant
        var last: ContinuousClock.Instant
        init(game: Game) {
            self.game = game
            start = clock.now
            last = start
        }
    }
    private var loop: MainLoop?
    private var loopFinished = false
    private let countingPass = CountingRenderPass()
    /// Receives window events during automated screenshots so stray keyboard/mouse input
    /// (e.g. the window grabbing focus mid-run) can't change the captured frame.
    private let ignoredInput = Input()
    private var fpsWindow = (frames: 0, elapsed: 0.0)
    private var pendingScreenshots: [URL] = []
    /// `captureFrame` requests: called with the next captured frame (nil if it couldn't be read back).
    private var pendingCaptures: [@MainActor (Image?) -> Void] = []
    /// Frames captured for screenshots and `captureFrame` whose images haven't come back yet,
    /// oldest first (only on devices whose `capturesArriveLate`: WebGPU).
    private var capturesInFlight: [(screenshots: [URL], captures: [@MainActor (Image?) -> Void])] = []
    /// Set via ENGINE_SCREENSHOT=<path.png>: capture after ENGINE_SCREENSHOT_FRAME frames (default 60), then quit.
    private var automatedScreenshot: (url: URL, frame: Int)?
    /// Per-frame sums during an automated screenshot, printed as averages when it's saved.
    private var screenshotTotals = (frames: 0, frame: 0.0, update: 0.0, render: 0.0, gpu: 0.0, gpuFrames: 0, skipped: 0)
    /// Per-pass GPU time sums during an automated screenshot, in first-seen order.
    private var screenshotPassTotals: [(name: String, total: Double, count: Int)] = []

    private func printScreenshotAverages() {
        let t = screenshotTotals
        guard t.frames > 0 else { return }
        func ms(_ total: Double, _ count: Int) -> String { String(format: "%.2f ms", total / Double(count) * 1000) }
        let gpu = t.gpuFrames > 0 ? ms(t.gpu, t.gpuFrames) : "n/a"
        let fps = t.frame > 0 ? Double(t.frames) / t.frame : 0
        print("Averages over \(t.frames) frames: frame \(ms(t.frame, t.frames)) (\(Int(fps.rounded())) FPS), "
            + "update \(ms(t.update, t.frames)), render \(ms(t.render, t.frames)), "
            + "GPU \(gpu); last frame \(stats.drawCalls) draws, \(stats.triangles) triangles"
            + (t.skipped > 0 ? "; \(t.skipped) frames skipped (no drawable)" : ""))
        if !screenshotPassTotals.isEmpty {
            let passes = screenshotPassTotals.map { "\($0.name) \(ms($0.total, $0.count))" }
            let busy = screenshotPassTotals.reduce(0) { $0 + $1.total / Double($1.count) }
            print("GPU passes: " + passes.joined(separator: ", ") + String(format: " (sum %.2f ms)", busy * 1000))
        }
        // ENGINE_GPU_PROFILE=<file.json>: the same frames as a GPU profiler capture (profiler.compare reads it).
        if let path = ProcessInfo.processInfo.environment["ENGINE_GPU_PROFILE"], !path.isEmpty {
            let url = URL(fileURLWithPath: path)
            let capture = gpuProfiler.captureRecent(frames: t.frames, name: url.deletingPathExtension().lastPathComponent)
            do {
                try capture.save(to: url)
                print("Saved GPU profile to \(url.path)")
            } catch {
                print("Couldn't save the GPU profile to \(url.path): \(error)")
            }
        }
    }

    /// The window title. Changes are applied at most every `titleUpdateInterval`: setting a
    /// window title redraws the title bar, which waits for the display, so updating it every
    /// frame would cap the frame rate at the refresh rate even with vsync off.
    public var title: String {
        get { pendingTitle ?? window.title }
        set { pendingTitle = newValue }
    }
    private var pendingTitle: String?
    private var lastTitleUpdate = -Double.infinity
    static let titleUpdateInterval = 0.25

    private func applyPendingTitle() {
        guard let pendingTitle, time - lastTitleUpdate >= Self.titleUpdateInterval else { return }
        if pendingTitle != window.title { window.title = pendingTitle }
        self.pendingTitle = nil
        lastTitleUpdate = time
    }

    /// Feeds the last GPU time to dynamic resolution. Screenshot runs keep the full scale (so
    /// they're reproducible) unless `ENGINE_DYNAMIC_RESOLUTION=1` asked for it.
    private func updateDynamicResolution() {
        guard let settings = dynamicResolution else { return }
        if automatedScreenshot != nil && !dynamicResolutionForced { return }
        guard let base = DynamicResolution.baseScale(renderResolution) else { return }
        let rate = settings.targetFrameRate ?? window.displayRefreshRate ?? 60
        if dynamicController.update(gpuSeconds: stats.gpuTime, frameRate: rate, baseScale: base, settings: settings) {
            let size = effectiveRenderResolution.size(window: window.framebufferSize) ?? window.framebufferSize
            EngineLog.debug("Dynamic resolution: \(Int((base * dynamicController.scale * 100).rounded()))% (\(size.width)x\(size.height)) for \(Int(rate.rounded())) FPS", category: .rendering)
        }
    }
    private var dynamicResolutionForced = false

    /// The size the scene renders at: the fixed or scaled render resolution, or the window's framebuffer.
    public var renderSize: (width: Int, height: Int) {
        let window = window.framebufferSize
        return effectiveRenderResolution.size(window: window) ?? window
    }

    /// Render width / height. Use this for projection matrices.
    public var aspectRatio: Float {
        let size = renderSize
        return size.height > 0 ? Float(size.width) / Float(size.height) : 1
    }

    public init(config: EngineConfig = EngineConfig()) throws {
        // First: a stdio transport claims standard output before anything is printed.
        let mcpMode = EngineMCPMode.fromEnvironment() ?? config.mcp
        if mcpMode != .off {
            let mcp = GameMCP()
            mcp.start(mcpMode)
            self.mcp = mcp
        }
        let env = ProcessInfo.processInfo.environment["ENGINE_BACKEND"]?.lowercased()
        #if os(WASI)
        // In a browser the page picked the renderer and made its context (`acro.renderer`, Web/loader.js).
        let backend = WebHost.renderer ?? config.backend ?? env.flatMap(GraphicsBackend.init(rawValue:)) ?? .platformDefault
        #else
        let backend = config.backend ?? env.flatMap(GraphicsBackend.init(rawValue:)) ?? .platformDefault
        #endif
        clearColor = config.clearColor
        let envQuality = ProcessInfo.processInfo.environment["ENGINE_QUALITY"].flatMap { RenderQuality(rawValue: $0.lowercased()) }
        quality = envQuality ?? config.quality
        let envResolution = ProcessInfo.processInfo.environment["ENGINE_RESOLUTION"]
        let resolution = try envResolution.map {
            guard let resolution = RenderResolution($0) else { throw GraphicsError("Invalid ENGINE_RESOLUTION '\($0)'") }
            return resolution
        } ?? config.renderResolution
        renderResolution = resolution
        switch ProcessInfo.processInfo.environment["ENGINE_DYNAMIC_RESOLUTION"] {
        case "0"?: dynamicResolution = nil
        case "1"?:
            dynamicResolution = config.dynamicResolution ?? DynamicResolution()
            dynamicResolutionForced = true
        default: dynamicResolution = config.dynamicResolution
        }
        let envUpscaler = ProcessInfo.processInfo.environment["ENGINE_UPSCALER"]
        let upscaler = try envUpscaler.map {
            guard let upscaler = Upscaler($0) else { throw GraphicsError("Invalid ENGINE_UPSCALER '\($0)'") }
            return upscaler
        } ?? config.upscaler
        self.upscaler = upscaler
        // An explicit sample count wins unless ENGINE_QUALITY overrides the preset.
        var requestedSamples = envQuality == nil ? config.sampleCount ?? quality.sampleCount : quality.sampleCount
        if upscaler.isTemporal && requestedSamples > 1 {
            // Temporal upscalers anti-alias themselves and need single-sample depth and motion vectors.
            EngineLog.info("MSAA reduced from \(requestedSamples)x to 1x for the \(upscaler) upscaler")
            requestedSamples = 1
        }
        // Huge render sizes get fewer samples so the multisampled targets fit in memory.
        let sampleCount = resolution.affordableSampleCount(requestedSamples)
        if sampleCount < requestedSamples {
            EngineLog.info("MSAA reduced from \(requestedSamples)x to \(sampleCount)x to fit \(resolution) in memory")
        }
        // In the terminal the overlay would cover half the picture at a size too small to read,
        // so it starts hidden there (ENGINE_OVERLAY=1 or its key still shows it).
        let inTerminal = ProcessInfo.processInfo.environment["ENGINE_TERMINAL"].map { $0 != "0" && !$0.isEmpty } ?? config.terminal
        showDebugOverlay = ProcessInfo.processInfo.environment["ENGINE_OVERLAY"].map { $0 != "0" } ?? (config.showDebugOverlay && !inTerminal)
        debugOverlayKey = config.debugOverlayKey
        profilerKey = config.profilerKey
        profilerExportKey = config.profilerExportKey
        let environment = ProcessInfo.processInfo.environment
        if environment["ENGINE_PROFILER"].map({ $0 != "0" }) == true { Profiler.isEnabled = true }
        if let path = environment["ENGINE_PROFILE_TRACE"], !path.isEmpty {
            profileTraceURL = URL(fileURLWithPath: path)
            Profiler.startTraceCapture()
        }
        CrashReporter.install()
        if let path = ProcessInfo.processInfo.environment["ENGINE_SCREENSHOT"] {
            let frame = ProcessInfo.processInfo.environment["ENGINE_SCREENSHOT_FRAME"].flatMap(Int.init) ?? 60
            automatedScreenshot = (URL(fileURLWithPath: path), frame)
        }

        let terminalEnv = ProcessInfo.processInfo.environment["ENGINE_TERMINAL"].map { $0 != "0" && !$0.isEmpty }
        let terminal = terminalEnv ?? config.terminal
        if terminal, mcpMode == .stdio {
            throw GraphicsError("The terminal renderer and an MCP server on standard input/output can't share the terminal (use ENGINE_MCP=http)")
        }
        #if !os(WASI) && !os(Windows)
        if terminal {
            let terminalWindow = try TerminalWindow(title: config.title)
            do {
                device = try terminalWindow.makeDevice(backend: backend, sampleCount: sampleCount)
            } catch {
                terminalWindow.destroy()
                throw error
            }
            window = terminalWindow
            self.terminalWindow = terminalWindow
        } else {
            (window, device) = try Self.makeWindowAndDevice(backend: backend, config: config, sampleCount: sampleCount)
        }
        #else
        if terminal { throw GraphicsError("The terminal renderer is only available on macOS and Linux") }
        (window, device) = try Self.makeWindowAndDevice(backend: backend, config: config, sampleCount: sampleCount)
        #endif
        if let icon = config.icon { window.setIcon(icon) }
        if let error = validate(resolution) { throw GraphicsError("Render resolution \(resolution): \(error)") }
        // One this device can't run falls back (FSR 3 → TAAU → FSR 1 → bilinear) with a log line.
        self.upscaler = Self.resolve(upscaler, unsupported: unsupported)
        device.upscaler = self.upscaler
        device.vsync = ProcessInfo.processInfo.environment["ENGINE_VSYNC"].map { $0 != "0" } ?? config.vsync
        // Screenshots normally capture the scene at render resolution; `window` captures the
        // upscaled image the window shows instead.
        device.captureWindow = ProcessInfo.processInfo.environment["ENGINE_SCREENSHOT_SOURCE"]?.lowercased() == "window"
        // The terminal shows what a window would: the upscaled scene with its UI.
        if terminal { device.captureWindow = true }
        mcp?.engine = self
        CrashReporter.setInfo("Backend", backend.rawValue)
        CrashReporter.setInfo("GPU", device.deviceName)
        CrashReporter.setInfo("Quality", "\(quality)")
        CrashReporter.setInfo("Render resolution", "\(resolution), \(sampleCount)x MSAA, upscaler \(self.upscaler)")
        CrashReporter.setInfo("Window", "\(window.framebufferSize.width)x\(window.framebufferSize.height) pixels")
        EngineLog.debug("\(backend.rawValue) on \(device.deviceName), quality \(quality)")
    }

    /// Why `resolution` can't be used on this device, or nil if it can.
    private func validate(_ resolution: RenderResolution) -> String? {
        guard let (width, height) = resolution.size else { return nil }
        if max(width, height) > device.maxTextureSize {
            return "exceeds this GPU's maximum texture size of \(device.maxTextureSize)"
        }
        if resolution.affordableSampleCount(device.sampleCount) < device.sampleCount {
            return "too large for \(device.sampleCount)x MSAA (start with this resolution, or lower quality, to reduce MSAA)"
        }
        return nil
    }

    /// The OS window (or canvas, or none) each backend draws into, and its device.
    private static func makeWindowAndDevice(backend: GraphicsBackend, config: EngineConfig, sampleCount: Int) throws
        -> (PlatformWindow, RenderDevice) {
        switch backend {
        case .metal:
            #if canImport(Metal) && canImport(AppKit)
            let size = config.openingWindowSize
            let appKitWindow = AppKitWindow(
                title: config.title, width: size.width, height: size.height,
                allowsLargerThanScreen: config.allowsWindowLargerThanScreen, minimumSize: config.minimumWindowSize
            )
            return (appKitWindow, try MetalRenderDevice(layer: appKitWindow.metalLayer, sampleCount: sampleCount))
            #elseif canImport(Metal) && os(iOS)
            // Full screen in the app's window scene; the window size settings don't apply.
            guard let scene = UIKitApp.windowScene else {
                throw GraphicsError("On iOS the engine starts inside the app: create it in Engine.runApp's closure (or GamePlayer.main)")
            }
            let uiKitWindow = UIKitWindow(scene: scene, title: config.title)
            return (uiKitWindow, try MetalRenderDevice(layer: uiKitWindow.metalLayer, sampleCount: sampleCount))
            #else
            throw GraphicsError("The Metal backend is not available on this platform")
            #endif
        case .vulkan:
            #if ENGINE_VULKAN && os(Android)
            // Full screen in the activity's native window; the window size settings don't apply.
            let androidWindow = try AndroidWindow(title: config.title)
            let vulkanDevice = try VulkanRenderDevice(window: androidWindow, applicationName: config.title, sampleCount: sampleCount)
            androidWindow.device = vulkanDevice
            return (androidWindow, vulkanDevice)
            #elseif ENGINE_VULKAN
            let size = config.openingWindowSize
            let glfwWindow = try GLFWWindow(title: config.title, width: size.width, height: size.height,
                                            minimumSize: config.minimumWindowSize)
            return (glfwWindow, try VulkanRenderDevice(window: glfwWindow, applicationName: config.title, sampleCount: sampleCount))
            #else
            throw GraphicsError("The Vulkan backend was not compiled in (install the Vulkan SDK and GLFW, then rebuild)")
            #endif
        case .webgpu, .webgl2:
            #if os(WASI)
            // The page's canvas and the GPUDevice or WebGL 2 context it made (globalThis.acro: see
            // Web/loader.js). The canvas is sized by the page's CSS, so the configured window size doesn't apply.
            let canvasWindow = try CanvasWindow()
            // Saves and settings go to IndexedDB after each write (Web/saves.js).
            UserData.onChange = { MainActor.assumeIsolated { WebHost.userDataChanged() } }
            if !config.title.isEmpty { canvasWindow.title = config.title }
            if backend == .webgl2 {
                return (canvasWindow, try WebGL2RenderDevice(sampleCount: sampleCount))
            } else {
                return (canvasWindow, try WebGPURenderDevice(sampleCount: sampleCount))
            }
            #else
            throw GraphicsError("The \(backend.rawValue) backend is only available in WebAssembly builds")
            #endif
        case .null:
            // No GPU, no window (NullRenderDevice.swift): servers and pixel-free checks.
            let size = config.openingWindowSize
            return (HeadlessWindow(title: config.title, width: size.width, height: size.height), NullRenderDevice(sampleCount: sampleCount))
        }
    }

    /// Runs the main loop until the window closes or `quit()` is called: `start`, `tick` until
    /// it returns false, then `finish` (also when `start` or a frame throws).
    public func run(_ game: Game) throws {
        defer { finish() }
        try start(game)
        while try tick() {}
    }

    /// Ends the main loop: prints why, saves the profile trace, stops MCP and audio, and shuts
    /// the device and window down. Call it once after `start`, also when `start` or `tick`
    /// threw; it does nothing before `start` or a second time. `run` calls it for you.
    public func finish() {
        guard loop != nil, !loopFinished else { return }
        loopFinished = true
        CrashReporter.disarmExitWatch()
        let reason = quitReason ?? window.closeReason ?? "an error ended the main loop"
        quitReason = reason
        FileHandle.standardError.write(Data("Engine: quitting after \(frameCount) frames: \(reason)\n".utf8))
        if let url = profileTraceURL {
            do {
                try Profiler.finishTraceCapture(to: url)
                EngineLog.info("Saved profile trace to \(url.path)", category: .engine)
            } catch {
                EngineLog.error("Saving the profile trace to \(url.path) failed: \(error)")
            }
        }
        mcp?.stop()
        audioSystem?.shutdown()
        device.waitIdle()
        for extra in extraWindows { extra.close() }
        // (Captures still on their way back from an asynchronous device won't arrive now.)
        for group in capturesInFlight { for capture in group.captures { capture(nil) } }
        capturesInFlight.removeAll()
        device.shutdown()
        window.destroy()
    }

    /// Sets `game` up and readies the main loop. Then call `tick` once per frame, and `finish`
    /// at the end. For hosts that own the loop (a browser's `requestAnimationFrame`); `run`
    /// does all three. Call it once per engine.
    public func start(_ game: Game) throws {
        precondition(loop == nil, "Engine.start was already called")
        CrashReporter.armExitWatch()
        let loop = MainLoop(game: game)
        self.loop = loop

        ui.beginFrame(framebufferSize: window.framebufferSize, scale: window.contentScale)
        try game.setup(engine: self)
        do {
            uiRenderer = try UIRenderer(device: device)
        } catch {
            EngineLog.warning("UI renderer unavailable: \(error)")
        }
        do {
            overlay = try DebugOverlay(device: device)
        } catch {
            EngineLog.warning("Debug overlay unavailable: \(error)")
        }
        do {
            postProcessor = try PostProcessor(device: device)
        } catch {
            EngineLog.warning("Post-processing unavailable: \(error)")
        }

        // `time` counts from the end of setup.
        loop.start = loop.clock.now
        loop.last = loop.start
    }

    /// Runs one frame: events, update, render, present. Returns false, without running a
    /// frame, once the window has closed or `quit()` was called; then call `finish`.
    public func tick() throws -> Bool {
        #if canImport(ObjectiveC)
        // Each frame drains its own autorelease pool. The loop never returns to an NSApplication
        // run loop, so without one every frame's autoreleased drawable and command buffers stay
        // alive until exit, each holding an IOSurfaceSharedEvent: at 120 Hz that exhausted the
        // system-wide pool (65,535) in about 9 minutes, after which no process on the Mac could
        // create one (browsers lost WebGPU, Metal apps failed to start).
        return try autoreleasepool { try tickFrame() }
        #else
        return try tickFrame()
        #endif
    }

    private func tickFrame() throws -> Bool {
        guard let loop, !loopFinished else { preconditionFailure("Engine.tick needs start(_:) and no finish()") }
        guard !window.shouldClose else { return false }
        let game = loop.game, clock = loop.clock, start = loop.start
        do {
            input.beginFrame()
            // Other windows' events arrive while the main window pumps them.
            for extra in extraWindows { extra.input.beginFrame() }
            CrashReporter.frame = frameCount
            Profiler.scope("events") {
                window.pollEvents(into: automatedScreenshot == nil ? input : ignoredInput)
                for extra in extraWindows {
                    extra.platform?.pollEvents(into: extra.input)
                    extra.input.endEvents()
                }
            }
            // MCP requests (they may inject input, pause or step), then this frame's injected input.
            if let mcp {
                mcp.pump()
                if mcp.stdioClientDisconnected { quit(reason: "the MCP stdio client disconnected") }
            }
            let stepping = isPaused && pendingSteps > 0
            if stepping { pendingSteps -= 1 }
            let advancing = !isPaused || stepping
            if advancing { inputPlayer.apply(to: input) }
            let framebuffer = window.framebufferSize, contentScale = max(window.contentScale, 0.01)
            input.screenSize = Vec2(Float(framebuffer.width), Float(framebuffer.height)) / contentScale
            input.endEvents()

            let now = clock.now
            stats.frameTime = Self.seconds(now - loop.last)
            var dt = min(stats.frameTime, 0.25)
            loop.last = now
            if automatedScreenshot != nil {
                // Deterministic timing so screenshots are reproducible across runs and backends.
                dt = 1.0 / 60.0
                time += dt
            } else {
                time = Self.seconds(now - start)
            }
            // The game's dt: scaled, 0 while paused, a fixed step when stepping.
            let gameDt = stepping ? world?.fixedTimestep ?? 1.0 / 60.0 : advancing ? dt * timeScale : 0

            if let key = debugOverlayKey, input.wasPressed(key) { showDebugOverlay.toggle() }
            if let key = profilerKey, input.wasPressed(key) { Profiler.isEnabled.toggle() }
            if let key = profilerExportKey, input.wasPressed(key) { saveProfilerTrace() }

            ui.beginFrame(framebufferSize: window.framebufferSize, scale: window.contentScale)
            for extra in extraWindows { extra.ui.beginFrame(framebufferSize: extra.framebufferSize, scale: extra.contentScale) }
            debugDraw.beginFrame(dt: Float(dt))
            let updateStart = clock.now
            Profiler.scope("update") { game.update(engine: self, dt: Float(gameDt)) }
            Profiler.scope("world") { world?.update(dt: gameDt) }
            if advancing {
                inputPlayer.advance(by: gameDt)
                gameTime += gameDt
                gameFrameCount += 1
            }
            Profiler.scope("audio") { audioSystem?.update(dt: dt) }
            if automatedScreenshot == nil {
                // Screenshot runs leave the user's cursor alone (their input is ignored anyway).
                window.applyCursor(input.cursor, captured: input.isMouseCaptured)
                for extra in extraWindows { extra.platform?.applyCursor(extra.input.cursor, captured: extra.input.isMouseCaptured) }
            }
            applyPendingTitle()
            stats.updateTime = Self.seconds(clock.now - updateStart)
            fpsWindow.frames += 1
            fpsWindow.elapsed += stats.frameTime
            if fpsWindow.elapsed >= 0.5 {
                stats.fps = Double(fpsWindow.frames) / fpsWindow.elapsed
                fpsWindow = (0, 0)
            }
            stats.gpuTime = device.gpuFrameTime
            stats.gpuPassTimes = device.gpuPassTimes
            updateDynamicResolution()
            stats.descriptorPools = device.descriptorPoolCount

            if let shot = automatedScreenshot, frameCount == shot.frame {
                pendingScreenshots.append(shot.url)
            }
            // Captures asked for until now get this frame (later ones the next).
            let captures = pendingCaptures
            pendingCaptures.removeAll()
            // A device whose captures arrive late gets each request once; its image is matched
            // to the request when it comes back (see `capturesInFlight`).
            let capturesLate = device.capturesArriveLate
            let screenshots = capturesLate ? pendingScreenshots : []
            if capturesLate { pendingScreenshots.removeAll() }
            let capturing = !pendingScreenshots.isEmpty || !screenshots.isEmpty || !captures.isEmpty
            #if !os(WASI) && !os(Windows)
            // The terminal draws frames from read-back images, at its own pace: streamed (the
            // GPU isn't waited for; the image arrives a frame or two later) where the device
            // can, otherwise captured with this frame.
            var terminalCapture = false
            if let terminalWindow, terminalWindow.wantsFrame() {
                if let streaming = device as? FrameStreaming {
                    // Each half cell is a `scale`-pixel square: averaged on the GPU.
                    streaming.streamReduction = terminalWindow.scale
                    streaming.streamNextFrame = true
                } else {
                    terminalCapture = true
                }
            }
            device.captureNextFrame = capturing || terminalCapture
            #else
            device.captureNextFrame = capturing
            #endif

            let framebufferSize = window.framebufferSize
            let renderSize = effectiveRenderResolution.size(window: framebufferSize)
            let temporalInputs = nextTemporalInputs(renderSize: renderSize, window: framebufferSize)
            device.temporalInputs = temporalInputs
            let hdrFrame = postProcess != nil && postProcessor != nil
            device.hdrScene = hdrFrame
            Profiler.begin("acquire")
            let frameBegan = try device.beginFrame(framebufferSize: framebufferSize, renderSize: renderSize)
            Profiler.end()
            if frameBegan {
                countingPass.resetCounts()
                let renderStart = clock.now
                Profiler.scope("renderOffscreen") {
                    game.renderOffscreen(engine: self, frame: Frame(device: device, counter: countingPass))
                }
                // Starting the screen pass can block until the window has an image to draw into
                // (when it renders straight to the window); that wait isn't recording time.
                let screenPassStart = clock.now
                // An sRGB target stores the clear color as an 8-bit code; clearing to one exactly
                // keeps every backend and pass layout on the same code (see `snappedToSRGB8`).
                let pass = Profiler.scope("window wait") {
                    device.beginScreenPass(
                        clearColor: hdrFrame ? clearColor : PostProcessMath.snappedToSRGB8(clearColor), clearDepth: clearDepth)
                }
                let windowWait = clock.now - screenPassStart
                countingPass.inner = pass
                Profiler.scope("render") { game.render(engine: self, pass: countingPass) }
                if hdrFrame { Profiler.scope("postprocess") { renderPostProcessing(dt: Float(dt)) } }
                stats.renderTime = Self.seconds(clock.now - renderStart - windowWait)
                stats.drawCalls = countingPass.drawCalls
                stats.triangles = countingPass.triangles
                if automatedScreenshot != nil {
                    screenshotTotals.frames += 1
                    screenshotTotals.frame += stats.frameTime
                    screenshotTotals.update += stats.updateTime
                    screenshotTotals.render += stats.renderTime
                    if let gpu = stats.gpuTime {
                        screenshotTotals.gpu += gpu
                        screenshotTotals.gpuFrames += 1
                    }
                    var seen: [String: Int] = [:]
                    for pass in stats.gpuPassTimes {
                        // Repeated names (e.g. several depth passes) are numbered by occurrence.
                        let occurrence = seen[pass.name, default: 0]
                        seen[pass.name] = occurrence + 1
                        let name = occurrence == 0 ? pass.name : "\(pass.name)#\(occurrence + 1)"
                        if let i = screenshotPassTotals.firstIndex(where: { $0.name == name }) {
                            screenshotPassTotals[i].total += pass.seconds
                            screenshotPassTotals[i].count += 1
                        } else {
                            screenshotPassTotals.append((name, pass.seconds, 1))
                        }
                    }
                }

                // UI at window resolution (this also scales a fixed-resolution scene into the window).
                let windowPass = device.beginWindowPass()
                overlay?.record(stats)
                Profiler.scope("ui") { uiRenderer?.render(ui, into: windowPass) }
                if showDebugOverlay, let overlay {
                    Profiler.scope("overlay") {
                        overlay.render(
                            pass: windowPass, stats: stats, time: time, framebufferSize: framebufferSize,
                            renderSize: renderSize, upscaler: upscaler, vsync: device.vsync, contentScale: window.contentScale,
                            backend: device.backend, deviceName: device.deviceName, extraLines: debugOverlayLines)
                    }
                }
                // Other windows' UI, each in a pass of its own, presented with the frame.
                if !extraWindows.isEmpty, let windowDevice = device as? WindowSurfaceRendering {
                    Profiler.scope("windows") {
                        for extra in extraWindows {
                            guard let surface = extra.surface,
                                  let pass = windowDevice.beginWindowPass(on: surface, size: extra.framebufferSize,
                                                                          clearColor: extra.clearColor) else { continue }
                            uiRenderer?.render(extra.ui, into: pass)
                        }
                    }
                }
                Profiler.begin("present")
                let captured = try device.endFrame()
                Profiler.end()
                #if !os(WASI) && !os(Windows)
                if let terminalWindow {
                    if let streaming = device as? FrameStreaming {
                        if let frame = streaming.takeStreamedFrame() {
                            Profiler.scope("terminal") { terminalWindow.present(frame) }
                        }
                    } else if terminalCapture, let captured, !capturesLate {
                        Profiler.scope("terminal") { terminalWindow.present(captured) }
                    }
                }
                #endif
                var delivered: (image: Image?, screenshots: [URL], captures: [@MainActor (Image?) -> Void])?
                if capturesLate {
                    if capturing { capturesInFlight.append((screenshots, captures)) }
                    if let image = captured, !capturesInFlight.isEmpty {
                        let group = capturesInFlight.removeFirst()
                        delivered = (image, group.screenshots, group.captures)
                    }
                } else {
                    delivered = (captured, captured == nil ? [] : pendingScreenshots, captures)
                    if captured != nil { pendingScreenshots.removeAll() }
                }
                if let delivered {
                    for capture in delivered.captures { capture(delivered.image) }
                }
                if let delivered, let image = delivered.image {
                    for url in delivered.screenshots { try Self.save(image, to: url) }
                    if let shot = automatedScreenshot, frameCount >= shot.frame, delivered.screenshots.contains(shot.url) || !capturesLate {
                        print("Saved screenshot to \(shot.url.path)")
                        printScreenshotAverages()
                        quit(reason: "the ENGINE_SCREENSHOT frame was saved")
                    }
                }
                previousJitter = temporalInputs.jitter
                if gpuProfiler.backend.isEmpty {
                    gpuProfiler.backend = device.backend.rawValue
                    gpuProfiler.device = device.deviceName
                }
                gpuProfiler.record(GPUProfileFrame(index: frameCount, stats: stats, gpuMemoryBytes: GPUMemory.snapshot().totalBytes))
                frameCount += 1
            } else {
                // Minimized or no drawable: don't spin the CPU. A reset that wasn't delivered stays pending.
                if temporalInputs.resetHistory { historyResetRequested = true }
                pendingCaptures.insert(contentsOf: captures, at: 0)
                pendingScreenshots.insert(contentsOf: screenshots, at: 0)
                if automatedScreenshot != nil { screenshotTotals.skipped += 1 }
                #if !os(WASI)
                // (In a browser, requestAnimationFrame paces the next frame instead.)
                Thread.sleep(forTimeInterval: 1.0 / 60.0)
                #endif
            }
            Profiler.endFrame(gpuPasses: stats.gpuPassTimes)
        }
        return !window.shouldClose
    }

    /// Writes the profiler's recent frames as Chrome trace JSON (the profiler key's export).
    private func saveProfilerTrace() {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd-HHmmss"
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("EngineProfiles", isDirectory: true)
            .appendingPathComponent("profile-\(formatter.string(from: Date())).json")
        do {
            try Profiler.exportChromeTrace(to: url)
            EngineLog.info("Saved profile trace (\(Profiler.frames.count) frames) to \(url.path)")
        } catch {
            EngineLog.error("Saving the profile trace failed: \(error)")
        }
    }

    /// Ends the HDR scene pass, then runs `postProcess` into the scene image the window pass shows.
    private func renderPostProcessing(dt: Float) {
        device.endPass()
        guard let postProcessor, let scene = device.sceneHDRTexture else { preconditionFailure("No HDR scene image to post-process") }
        var settings = postProcess ?? .passthrough
        if !quality.bloom { settings.bloom = false }
        let inputs = postProcessor.render(scene: scene, settings: settings, dt: dt)
        let output = device.beginSceneOutputPass(label: "tonemap")
        postProcessor.drawOutput(into: output, scene: scene, settings: settings, inputs: inputs)
        device.endPass()
    }

    /// This frame's temporal-upscaler inputs. Resets the history when asked to, and when the
    /// render size, window size or upscaler differ from the last frame that used one.
    private func nextTemporalInputs(renderSize: (width: Int, height: Int)?, window: (width: Int, height: Int)) -> TemporalInputs {
        guard upscaler.isTemporal, let renderSize else {
            lastTemporalSetup = nil
            return TemporalInputs()
        }
        let unchanged = lastTemporalSetup.map {
            $0.render == renderSize && $0.window == window && $0.upscaler == upscaler
        } ?? false
        let reset = historyResetRequested || !unchanged
        lastTemporalSetup = (renderSize, window, upscaler)
        historyResetRequested = false
        return TemporalInputs(jitter: jitter, resetHistory: reset, reversedDepth: clearDepth == 0)
    }

    /// Writes a screenshot. In a browser it goes to the page's `acro.onScreenshot` when there is one.
    private static func save(_ image: Image, to url: URL) throws {
        #if os(WASI)
        if WebHost.screenshot(image, path: url.path) { return }
        #endif
        try image.writePNG(to: url)
    }

    /// Saves the next rendered frame as a PNG.
    public func saveScreenshot(to url: URL) {
        pendingScreenshots.append(url)
    }

    /// Reads the next rendered frame back, as `saveScreenshot` would save it (the window, UI
    /// included, when there is no render size), and calls `completion` with it at the end of
    /// that frame; nil if the backend can't read the window back.
    public func captureFrame(_ completion: @escaping @MainActor (Image?) -> Void) {
        pendingCaptures.append(completion)
    }

    /// Ends the main loop after this frame; `reason` is printed when it does (see `quitReason`).
    public func quit(reason: String = "quit() was called") {
        window.requestClose(reason: reason)
    }

    private static func seconds(_ d: Duration) -> Double {
        let (s, attoseconds) = d.components
        return Double(s) + Double(attoseconds) * 1e-18
    }
}

extension Engine: SceneRenderHost {
    /// `frameCount` while a temporal upscaler accumulates the scene (`temporalUpscaling`), else nil.
    public var temporalNoiseFrame: Int? { temporalUpscaling ? frameCount : nil }
}

extension UIContext {
    /// Processes this frame's engine input and lays out; call early in `Game.update`.
    public func update(engine: Engine, dt: Float) {
        update(input: engine.input, dt: dt, viewportSize: engine.ui.size, scale: engine.ui.scale)
    }
}

extension ProjectRuntimeSettings {
    /// Lays the window settings over `config`.
    public func apply(to config: inout EngineConfig) {
        guard let window else { return }
        if let title = window.title, !title.isEmpty { config.title = title }
        if let width = window.width { config.width = width }
        if let height = window.height { config.height = height }
        if let vsync = window.vsync { config.vsync = vsync }
        if let quality = window.quality { config.quality = quality }
        if let overlay = window.showDebugOverlay { config.showDebugOverlay = overlay }
        if let resolution = window.parsedRenderResolution { config.renderResolution = resolution }
        if let upscaler = window.parsedUpscaler { config.upscaler = upscaler }
        if let msaa = window.msaa { config.sampleCount = msaa }
        if let backend = window.backend { config.backend = backend }
        if window.minWidth != nil || window.minHeight != nil {
            config.minimumWindowSize = (window.minWidth ?? Self.windowSizeRange.lowerBound, window.minHeight ?? Self.windowSizeRange.lowerBound)
        }
        if let larger = window.allowLargerThanScreen { config.allowsWindowLargerThanScreen = larger }
    }
}
