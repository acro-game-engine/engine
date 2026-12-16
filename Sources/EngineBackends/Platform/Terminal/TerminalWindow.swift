#if !os(WASI) && !os(Windows)
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#endif
import Foundation
import EngineCore
import EngineGraphics
#if canImport(Metal) && canImport(AppKit)
import QuartzCore
#endif
#if ENGINE_VULKAN && !os(Android)
import CGLFW
#endif

/// The terminal as the game's window (`EngineConfig.terminal`, `ENGINE_TERMINAL=1`): the GPU
/// renders offscreen as usual, each frame is read back and drawn as colored half-block
/// characters (`TerminalFrameEncoder`), and keys and the mouse come from standard input
/// (`TerminalInputParser`).
///
/// The framebuffer is `scale` pixels per cell across and `2 * scale` down (`ENGINE_TERMINAL_SCALE`,
/// default 4): each half cell averages a block, which antialiases and leaves room for UI.
/// Standard output and standard error go to a log file while it's open (they would draw over
/// the frame); its path is printed when the game quits.
///
/// Frames go out at most `ENGINE_TERMINAL_FPS` a second (default 30; 0 for no cap), written by a
/// thread of their own (`TerminalWriter`): while the terminal is still taking in the last frame,
/// new ones are skipped rather than the game waiting for it, and colors are quantized more
/// coarsely so frames get smaller until it keeps up.
///
/// Plain terminals report key presses and auto-repeat, not releases, so a key counts as held
/// until its repeats stop. Terminals with the kitty keyboard protocol (kitty, Ghostty, WezTerm,
/// foot, recent iTerm2) report releases, and are detected at startup.
@MainActor
package final class TerminalWindow: PlatformWindow {
    package private(set) var shouldClose = false
    package private(set) var closeReason: String?
    package var title: String {
        didSet { queue(TerminalFrameEncoder.escape("]0;\(title)\u{7}")) }
    }
    /// Framebuffer pixels per cell, across (twice this down).
    package let scale: Int
    package private(set) var columns: Int
    package private(set) var rows: Int
    package var framebufferSize: (width: Int, height: Int) { (columns * scale, rows * 2 * scale) }
    package var contentScale: Float { 1 }
    /// Where standard output and standard error went while the terminal showed the game.
    package let logURL: URL

    /// Called with the new framebuffer size when the terminal is resized.
    private var onResize: (((width: Int, height: Int)) -> Void)?
    /// The hidden window a Vulkan device presents to.
    private var hostWindow: PlatformWindow?

    /// Samples, encodes and writes frames on a thread of its own.
    private let writer: TerminalWriter
    /// Seconds between frames (0: every frame the game renders).
    private let frameInterval: Double
    private var lastFrameTime = -Double.infinity
    /// How far behind the terminal has been lately, 0 to `quantizations.count - 1`: picks the
    /// encoder's quantization.
    private var pressure = 0
    private var lastPressureChange = -Double.infinity
    /// When a due frame last had to wait for the terminal.
    private var lastBehind = -Double.infinity
    /// Stops at 3 bits (steps of 8): coarser steps band smooth gradients into lines across the
    /// screen and shift near-boundary colors (seen at 5 bits). Past that, frames are only skipped.
    private static let quantizations = [0, 1, 2, 3]
    private var parser = TerminalInputParser()
    /// The terminal reports key releases (kitty keyboard protocol).
    package private(set) var reportsReleases = false
    /// Without releases: when each held key (and modifier implied by a chord) lets go.
    private var heldUntil: [Key: Double] = [:]
    private var focused = true
    private var pointer = Vec2.zero
    private var captured = false
    private var lastCapturedPointer: Vec2?
    private var destroyed = false

    /// How long a key counts as held after its first press, and after each repeat, when the
    /// terminal doesn't report releases. The first is a little over the usual auto-repeat delay.
    private static let firstPressHold = 0.55
    private static let repeatHold = 0.12

    package init(title: String, environment: [String: String] = ProcessInfo.processInfo.environment) throws {
        guard isatty(STDIN_FILENO) == 1, isatty(STDOUT_FILENO) == 1 else {
            throw GraphicsError("The terminal renderer needs a terminal on standard input and output")
        }
        self.title = title
        scale = environment["ENGINE_TERMINAL_SCALE"].flatMap(Int.init).map { max(1, min($0, 16)) } ?? 4
        writer = TerminalWriter(encoder: TerminalFrameEncoder(colorMode: .fromEnvironment(environment)))
        let fps = environment["ENGINE_TERMINAL_FPS"].flatMap(Double.init) ?? 30
        frameInterval = fps > 0 ? 1 / fps : 0
        let size = TerminalState.size(fd: STDOUT_FILENO)
        columns = size.columns
        rows = size.rows
        logURL = environment["ENGINE_TERMINAL_LOG"].map { URL(fileURLWithPath: $0) }
            ?? FileManager.default.temporaryDirectory.appendingPathComponent("engine-terminal-\(getpid()).log")
        try TerminalState.enter(logPath: logURL.path)
        queue(TerminalFrameEncoder.escape("]0;\(title)\u{7}"))
    }

    /// A device that renders without a window of its own, for this terminal.
    package func makeDevice(backend: GraphicsBackend, sampleCount: Int) throws -> RenderDevice {
        switch backend {
        case .metal:
            #if canImport(Metal) && canImport(AppKit)
            // A layer in no window still hands out drawables, and they can be read back.
            return try MetalRenderDevice(layer: CAMetalLayer(), sampleCount: sampleCount)
            #else
            throw GraphicsError("The Metal backend is not available on this platform")
            #endif
        case .vulkan:
            #if ENGINE_VULKAN && !os(Android)
            let size = framebufferSize
            let host = try GLFWWindow(title: title, width: size.width, height: size.height, visible: false)
            hostWindow = host
            onResize = { [weak host] size in
                guard let host else { return }
                glfwSetWindowSize(host.handle, Int32(size.width), Int32(size.height))
            }
            return try VulkanRenderDevice(window: host, applicationName: title, sampleCount: sampleCount)
            #elseif os(Android)
            throw GraphicsError("The terminal renderer is not available on Android")
            #else
            throw GraphicsError("The Vulkan backend was not compiled in (install the Vulkan SDK and GLFW, then rebuild)")
            #endif
        case .null:
            return NullRenderDevice(sampleCount: sampleCount)
        case .webgpu, .webgl2:
            throw GraphicsError("The terminal renderer can't use the \(backend.rawValue) backend")
        }
    }

    // MARK: - Frames

    /// Whether to read back the frame about to render: one is due (`ENGINE_TERMINAL_FPS`) and
    /// the terminal has taken in the last. A due frame skipped for a backlog coarsens the colors.
    package func wantsFrame() -> Bool {
        guard !destroyed else { return false }
        let now = ProcessInfo.processInfo.systemUptime
        guard now - lastFrameTime >= frameInterval else { return false }
        if writer.isBusy {
            // Behind: coarser (smaller) frames, a step at a time. The frame goes out as soon as it catches up.
            if pressure < Self.quantizations.count - 1, now - lastPressureChange >= 0.1 {
                pressure += 1
                lastPressureChange = now
            }
            lastBehind = now
            return false
        }
        // Kept up for a second: try finer colors again.
        if pressure > 0, now - lastBehind >= 1, now - lastPressureChange >= 1 {
            pressure -= 1
            lastPressureChange = now
        }
        lastFrameTime = now
        return true
    }

    /// Draws a frame read back from the device (replacing one still waiting for the terminal).
    package func present(_ image: Image) {
        submit(TerminalWriter.Frame(pixels: image.pixels, width: image.width, height: image.height, bgra: false))
    }

    /// Draws a frame streamed from the device (replacing one still waiting for the terminal).
    package func present(_ frame: StreamedFrame) {
        submit(TerminalWriter.Frame(pixels: frame.bgra, width: frame.width, height: frame.height, bgra: true))
    }

    private func submit(_ frame: TerminalWriter.Frame) {
        guard !destroyed else { return }
        var frame = frame
        frame.columns = columns
        frame.rows = rows
        frame.quantization = Self.quantizations[pressure]
        writer.submit(frame)
    }

    private func queue(_ bytes: [UInt8]) {
        guard !destroyed else { return }
        writer.submit(bytes)
    }

    // MARK: - Events

    package func pollEvents(into input: Input) {
        if TerminalState.quitSignal != 0, !shouldClose {
            requestClose(reason: "the terminal sent a quit signal")
        }
        let size = TerminalState.size(fd: TerminalState.outputFD)
        if size.columns != columns || size.rows != rows {
            columns = size.columns
            rows = size.rows
            writer.invalidate()
            onResize?(framebufferSize)
        }

        let bytes = TerminalState.readAvailable()
        let events = bytes.isEmpty ? parser.flush() : parser.feed(bytes)
        let now = ProcessInfo.processInfo.systemUptime
        for event in events { apply(event, to: input, now: now) }

        if !reportsReleases {
            for (key, deadline) in heldUntil where deadline <= now {
                input.setKey(key, down: false)
                heldUntil[key] = nil
            }
        }
        if captured {
            if let last = lastCapturedPointer { input.addMouseMotion(pointer - last) }
            lastCapturedPointer = pointer
        } else {
            lastCapturedPointer = nil
            input.mousePosition = pointer
        }
        input.setWindowFocused(focused)
    }

    private func apply(_ event: TerminalInputEvent, to input: Input, now: Double) {
        switch event {
        case .key(let key, let modifiers, let action, let text):
            if key == .c, modifiers.contains(.control), action == .press {
                requestClose(reason: "Ctrl+C in the terminal")
                return
            }
            if action == .release {
                input.setKey(key, down: false)
                return
            }
            var isRepeat = action == .repeat
            if !reportsReleases {
                isRepeat = heldUntil[key] != nil
                let deadline = now + (isRepeat ? Self.repeatHold : Self.firstPressHold)
                heldUntil[key] = deadline
                // A plain terminal reports modifiers only with a key: hold them with it.
                for modifier in Self.modifierKeys(modifiers) {
                    input.setKey(modifier, down: true)
                    heldUntil[modifier] = deadline
                }
            }
            input.setKey(key, down: true)
            input.recordKeyPress(key, modifiers: modifiers, isRepeat: isRepeat)
            input.textKeyEvent(key, modifiers: modifiers, isRepeat: isRepeat)
            if !text.isEmpty { input.commitText(text) }
        case .text(let text):
            input.commitText(text)
        case .mouseMove(let column, let row):
            pointer = cellCenter(column: column, row: row)
        case .mouseButton(let button, let down, let column, let row):
            pointer = cellCenter(column: column, row: row)
            input.setButton(button, down: down)
        case .scroll(let dx, let dy):
            // Lines to points, as GLFW reports them elsewhere.
            input.addScroll(Vec2(Float(dx), Float(dy)) * 40)
        case .focus(let isFocused):
            focused = isFocused
            if !isFocused { input.releaseAll(); heldUntil.removeAll() }
        case .kittyKeyboard:
            reportsReleases = true
            // Keys held by the timeout from before the reply let go now; releases come from here on.
            for key in heldUntil.keys { input.setKey(key, down: false) }
            heldUntil.removeAll()
        }
    }

    private func cellCenter(column: Int, row: Int) -> Vec2 {
        Vec2((Float(column) + 0.5) * Float(scale), (Float(row) + 0.5) * Float(2 * scale))
    }

    private static func modifierKeys(_ modifiers: KeyModifiers) -> [Key] {
        var keys: [Key] = []
        if modifiers.contains(.shift) { keys.append(.leftShift) }
        if modifiers.contains(.control) { keys.append(.leftControl) }
        if modifiers.contains(.alt) { keys.append(.leftAlt) }
        if modifiers.contains(.command) { keys.append(.leftSuper) }
        return keys
    }

    /// The terminal's own pointer can't be hidden or locked; while captured, its movement is
    /// reported as raw motion.
    package func applyCursor(_ cursor: CursorShape, captured: Bool) {
        self.captured = captured
    }

    package func requestClose(reason: String) {
        shouldClose = true
        closeReason = closeReason ?? reason
    }

    package func setIcon(_ image: Image) {}

    package func destroy() {
        guard !destroyed else { return }
        destroyed = true
        hostWindow?.destroy()
        hostWindow = nil
        // Finish the frame being written (a cut-off escape would garble the shell's screen).
        writer.finish(timeout: 1)
        TerminalState.leave()
        let attributes = try? FileManager.default.attributesOfItem(atPath: logURL.path)
        if let bytes = attributes?[.size] as? Int, bytes > 0 {
            FileHandle.standardError.write(Data("Engine: the game's output while in the terminal is in \(logURL.path)\n".utf8))
        }
    }
}

/// The process-wide terminal state: raw mode, the redirected output, and how to put it all
/// back. Kept in plain globals so a signal handler (a crash, SIGTERM) can restore it.
enum TerminalState {
    nonisolated(unsafe) static var outputFD: Int32 = STDOUT_FILENO
    nonisolated(unsafe) static var savedStdout: Int32 = -1
    nonisolated(unsafe) static var savedStderr: Int32 = -1
    nonisolated(unsafe) static var savedTermios = termios()
    nonisolated(unsafe) static var active = false
    nonisolated(unsafe) static var quitSignal: Int32 = 0
    nonisolated(unsafe) static var fatalHook: Int?

    /// Cancels an escape a frame cut off part-way (CAN), then ends its synchronized update.
    /// Alternate screen, hidden cursor, no autowrap (the bottom-right cell would scroll),
    /// mouse motion in SGR form, focus reports, the kitty keyboard protocol (disambiguate,
    /// event types, all keys as escapes, their text) and a query for it.
    static let enterSequence: [UInt8] = Array("\u{1B}[?1049h\u{1B}[?25l\u{1B}[?7l\u{1B}[?1003h\u{1B}[?1006h\u{1B}[?1004h\u{1B}[>27u\u{1B}[?u".utf8)
    static let leaveSequence: [UInt8] = Array("\u{18}\u{1B}[?2026l\u{1B}[<u\u{1B}[?1004l\u{1B}[?1006l\u{1B}[?1003l\u{1B}[0m\u{1B}[?7h\u{1B}[?25h\u{1B}[?1049l".utf8)

    static func enter(logPath: String) throws {
        precondition(!active, "Only one terminal window at a time")
        guard tcgetattr(STDIN_FILENO, &savedTermios) == 0 else {
            throw GraphicsError("Reading the terminal settings failed (errno \(errno))")
        }
        let log = open(logPath, O_WRONLY | O_CREAT | O_TRUNC | O_APPEND, 0o644)
        guard log >= 0 else { throw GraphicsError("Opening the terminal log \(logPath) failed (errno \(errno))") }
        // The terminal itself, for frames; then stdout and stderr go to the log. Frames are
        // written without blocking, through a descriptor of their own: O_NONBLOCK on a dup would
        // also apply to the shell's after the game exits.
        fflush(nil)  // every stream: glibc's stdout/stderr globals aren't concurrency-safe in Swift 6
        if let name = ttyname(STDOUT_FILENO), case let fd = open(name, O_WRONLY | O_NOCTTY | O_NONBLOCK), fd >= 0 {
            outputFD = fd
        } else {
            outputFD = dup(STDOUT_FILENO)
        }
        savedStdout = dup(STDOUT_FILENO)
        savedStderr = dup(STDERR_FILENO)
        dup2(log, STDOUT_FILENO)
        dup2(log, STDERR_FILENO)
        close(log)

        var raw = savedTermios
        cfmakeraw(&raw)
        tcsetattr(STDIN_FILENO, TCSANOW, &raw)
        active = true
        write(enterSequence)

        atexit { TerminalState.restore() }
        for number in [SIGTERM, SIGHUP, SIGINT, SIGQUIT] {
            signal(number) { _ in TerminalState.quitSignal = 1 }
        }
        signal(SIGPIPE, SIG_IGN)
        // A crash report (written to stderr) should land on the screen, not under the frame.
        fatalHook = CrashReporter.addFatalHook { TerminalState.restore() }
    }

    static func leave() {
        restore()
        if let fatalHook { CrashReporter.removeFatalHook(fatalHook) }
        fatalHook = nil
        for number in [SIGTERM, SIGHUP, SIGINT, SIGQUIT] { signal(number, SIG_DFL) }
    }

    /// Puts the terminal back (settings, screen, standard output and error). Safe to call more
    /// than once, and from a signal handler: only `write`, `tcsetattr` and `dup2`.
    static func restore() {
        guard active else { return }
        active = false
        // Blocking again, so the whole sequence goes out.
        let flags = fcntl(outputFD, F_GETFL)
        if flags >= 0, flags & O_NONBLOCK != 0 { _ = fcntl(outputFD, F_SETFL, flags & ~O_NONBLOCK) }
        leaveSequence.withUnsafeBytes { _ = systemWrite(outputFD, $0.baseAddress, $0.count) }
        tcsetattr(STDIN_FILENO, TCSANOW, &savedTermios)
        fflush(nil)  // every stream: glibc's stdout/stderr globals aren't concurrency-safe in Swift 6
        if savedStdout >= 0 { dup2(savedStdout, STDOUT_FILENO); close(savedStdout); savedStdout = -1 }
        if savedStderr >= 0 { dup2(savedStderr, STDERR_FILENO); close(savedStderr); savedStderr = -1 }
        if outputFD != STDOUT_FILENO { close(outputFD); outputFD = STDOUT_FILENO }
    }

    /// Writes all of `bytes` to the terminal, waiting while it's busy (up to `timeout` seconds).
    static func write(_ bytes: [UInt8], timeout: Double = .infinity) {
        guard active else { return }
        let deadline = ProcessInfo.processInfo.systemUptime + timeout
        var offset = 0
        while offset < bytes.count, active {
            offset += writeAvailable(bytes[offset...])
            guard offset < bytes.count else { return }
            let left = deadline - ProcessInfo.processInfo.systemUptime
            guard left > 0 else { return }
            var descriptor = pollfd(fd: outputFD, events: Int16(POLLOUT), revents: 0)
            let ready = poll(&descriptor, 1, Int32(min(left, 0.1) * 1000))
            if ready < 0, errno != EINTR { return }
            if descriptor.revents & Int16(POLLERR | POLLHUP | POLLNVAL) != 0 { return }
        }
    }

    /// Writes as much of `bytes` as the terminal takes without waiting; returns how much.
    static func writeAvailable(_ bytes: ArraySlice<UInt8>) -> Int {
        guard active else { return bytes.count }
        return bytes.withUnsafeBytes { buffer in
            var offset = 0
            while offset < buffer.count {
                let written = systemWrite(outputFD, buffer.baseAddress! + offset, buffer.count - offset)
                if written > 0 {
                    offset += written
                } else if written < 0, errno == EINTR {
                    continue
                } else if written < 0, errno == EAGAIN {
                    break
                } else {
                    // The terminal is gone: drop the rest.
                    return buffer.count
                }
            }
            return offset
        }
    }

    /// Everything standard input has ready, without waiting.
    static func readAvailable() -> [UInt8] {
        var bytes: [UInt8] = []
        var buffer = [UInt8](repeating: 0, count: 4096)
        while true {
            var descriptor = pollfd(fd: STDIN_FILENO, events: Int16(POLLIN), revents: 0)
            guard poll(&descriptor, 1, 0) > 0, descriptor.revents & Int16(POLLIN) != 0 else { break }
            let count = buffer.withUnsafeMutableBytes { read(STDIN_FILENO, $0.baseAddress, $0.count) }
            guard count > 0 else { break }
            bytes += buffer[0..<count]
        }
        return bytes
    }

    /// The terminal's size in cells (80x24 if it doesn't say).
    static func size(fd: Int32) -> (columns: Int, rows: Int) {
        var size = winsize()
        guard ioctl(fd, UInt(TIOCGWINSZ), &size) == 0, size.ws_col > 0, size.ws_row > 0 else { return (80, 24) }
        return (Int(size.ws_col), Int(size.ws_row))
    }
}

/// Turns frames into terminal text and writes it, on a thread of its own: the game hands a
/// frame over and goes on while it's sampled, encoded and taken in by the terminal (`isBusy`
/// until it has; a frame submitted meanwhile replaces one still waiting).
final class TerminalWriter: @unchecked Sendable {
    struct Frame: Sendable {
        /// 4-byte pixels, rows top first: RGBA, or BGRA when `bgra`.
        var pixels: [UInt8]
        var width: Int
        var height: Int
        var bgra: Bool
        var columns = 0
        var rows = 0
        var quantization = 0
    }

    private let condition = NSCondition()
    // Shared, under `condition`:
    private var queuedFrame: Frame?
    private var queuedBytes: [UInt8] = []
    private var invalidated = false
    private var writing = false
    private var stopping = false
    /// Only the thread uses it once started.
    private var encoder: TerminalFrameEncoder

    init(encoder: TerminalFrameEncoder) {
        self.encoder = encoder
        let thread = Thread { [self] in run() }
        thread.name = "Terminal output"
        thread.qualityOfService = .userInteractive
        thread.start()
    }

    var isBusy: Bool { condition.withLock { writing || queuedFrame != nil || !queuedBytes.isEmpty } }

    func submit(_ frame: Frame) {
        condition.withLock {
            queuedFrame = frame
            condition.signal()
        }
    }

    /// Bytes to write as they are (before the next frame).
    func submit(_ bytes: [UInt8]) {
        guard !bytes.isEmpty else { return }
        condition.withLock {
            queuedBytes += bytes
            condition.signal()
        }
    }

    /// The next frame redraws every cell.
    func invalidate() {
        condition.withLock { invalidated = true }
    }

    /// Waits up to `timeout` seconds for what was submitted to be written, then ends the thread.
    func finish(timeout: Double) {
        let end = Date(timeIntervalSinceNow: timeout)
        condition.lock()
        while writing || queuedFrame != nil || !queuedBytes.isEmpty {
            if !condition.wait(until: end) { break }
        }
        stopping = true
        condition.broadcast()
        condition.unlock()
    }

    private func run() {
        var out: [UInt8] = []
        while true {
            condition.lock()
            while queuedFrame == nil, queuedBytes.isEmpty, !stopping { condition.wait() }
            if stopping {
                condition.unlock()
                return
            }
            let frame = queuedFrame
            queuedFrame = nil
            swap(&out, &queuedBytes)
            let invalidate = invalidated
            invalidated = false
            writing = true
            condition.unlock()

            if invalidate { encoder.invalidate() }
            if let frame, frame.columns > 0, frame.rows > 0 {
                let cells = frame.pixels.withUnsafeBufferPointer {
                    TerminalFrameEncoder.cells(from: $0, width: frame.width, height: frame.height, bgra: frame.bgra,
                                               columns: frame.columns, rows: frame.rows)
                }
                encoder.quantization = frame.quantization
                encoder.encode(cells: cells, columns: frame.columns, rows: frame.rows, into: &out)
            }
            // Stops early only once the terminal is put back (`TerminalState.active`).
            TerminalState.write(out)
            out.removeAll(keepingCapacity: true)
            condition.withLock {
                writing = false
                condition.broadcast()
            }
        }
    }
}

/// `write(2)`, named apart from `TerminalState.write`.
@inline(__always)
private func systemWrite(_ fd: Int32, _ buffer: UnsafeRawPointer?, _ count: Int) -> Int {
    #if canImport(Darwin)
    Darwin.write(fd, buffer, count)
    #elseif canImport(Android)
    Android.write(fd, buffer, count)
    #else
    Glibc.write(fd, buffer, count)
    #endif
}
#endif
