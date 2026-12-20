#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#endif

/// Writes a crash report when the engine hits `engineFatal` or the process gets a fatal signal
/// (SIGSEGV, SIGABRT, SIGILL, SIGBUS, SIGFPE, SIGTRAP: what Swift traps and `precondition`
/// failures raise). The report is a text file with the reason, a backtrace, engine / backend /
/// GPU information and the last log lines, written to `directory` (`ENGINE_CRASH_DIR`, default
/// `<temporary directory>/EngineCrashReports`); its path is printed to standard error.
/// `Engine.run` installs the handlers; `ENGINE_CRASH_REPORTS=0` turns that off.
///
/// Async-signal safety: a signal handler may only call a few C functions, and this one calls
/// Foundation (allocation, locks, file APIs) because a useful report needs it. That can deadlock
/// or crash again if the signal interrupted malloc or a lock, so it is best effort, with
/// mitigations: the log ring is read with a try-lock (skipped if held), handlers are reset to
/// the default before the report starts so a second fault terminates normally, and a 5 second
/// `alarm` kills a handler that hangs (POSIX). The handler runs on the crashing thread's own
/// stack, so a stack overflow can't be reported. Only `engineFatal` (not a signal) is fully
/// safe, since it runs in normal context.
public enum CrashReporter {
    /// Signals that get a report (POSIX; Windows has no SIGBUS).
    static var signals: [Int32] {
        #if os(Windows)
        [SIGSEGV, SIGABRT, SIGILL, SIGFPE]
        #elseif os(WASI)
        []  // No signals in WebAssembly: a trap ends the instance (the browser reports it).
        #else
        [SIGSEGV, SIGABRT, SIGILL, SIGBUS, SIGFPE, SIGTRAP]
        #endif
    }

    /// Where reports are written.
    public static var directory: URL {
        if let path = ProcessInfo.processInfo.environment["ENGINE_CRASH_DIR"], !path.isEmpty {
            return URL(fileURLWithPath: path, isDirectory: true)
        }
        return FileManager.default.temporaryDirectory.appendingPathComponent("EngineCrashReports", isDirectory: true)
    }

    /// How many log lines a report includes.
    public static let logLineCount = 200

    private static let lock = NSLock()
    nonisolated(unsafe) private static var info: [(key: String, value: String)] = []
    nonisolated(unsafe) private static var installed = false
    nonisolated(unsafe) private static var reported = false
    nonisolated(unsafe) private static var lastReport: URL?
    /// The frame being run (set by `Engine` each frame; a plain word, so a signal handler can read it).
    nonisolated(unsafe) public static var frame = 0

    /// Installs the signal handlers (once). Does nothing with `ENGINE_CRASH_REPORTS=0`.
    public static func install() {
        let enabled = ProcessInfo.processInfo.environment["ENGINE_CRASH_REPORTS"] != "0"
        let shouldInstall: Bool = lock.withLock {
            defer { installed = true }
            return enabled && !installed
        }
        guard shouldInstall else { return }
        #if os(Windows)
        for signalNumber in signals { signal(signalNumber, crashSignalHandler) }
        #elseif canImport(Darwin) || canImport(Glibc)
        // With SA_SIGINFO, so the report can name the instruction that faulted: a backtrace
        // taken in the handler starts at the faulting function's caller.
        for signalNumber in signals {
            var action = sigaction()
            #if canImport(Darwin)
            action.__sigaction_u = __sigaction_u(__sa_sigaction: crashSignalActionHandler)
            #else
            action.__sigaction_handler = .init(sa_sigaction: crashSignalActionHandler)
            #endif
            action.sa_flags = SA_SIGINFO
            sigaction(signalNumber, &action, nil)
        }
        #endif
    }

    /// Adds a line to the "Engine" section of reports (replaces an earlier line with the same key).
    public static func setInfo(_ key: String, _ value: String) {
        lock.withLock {
            if let i = info.firstIndex(where: { $0.key == key }) { info[i].value = value } else { info.append((key, value)) }
        }
    }

    /// The path of the report written by this process, if any.
    public static var lastReportURL: URL? { lock.withLock { lastReport } }

    /// Writes a report for `reason` and prints its path. Only the first call per process writes
    /// (a fatal error usually ends in a signal, which must not write a second report). Returns
    /// nil if a report was already written or the file couldn't be created.
    @discardableResult
    public static func writeReport(reason: String, directory: URL? = nil, backtrace: [String]? = nil) -> URL? {
        guard let acquired = acquireForCrash() else { return nil }
        defer { if acquired { lock.unlock() } }
        if reported { return nil }
        reported = true

        let directory = directory ?? Self.directory
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd-HHmmss"
        let now = Date()
        let process = ProcessInfo.processInfo
        let url = directory.appendingPathComponent("crash-\(formatter.string(from: now))-\(process.processIdentifier).txt")

        var text = "Engine crash report\n"
        text += "Reason: \(reason)\n"
        text += "Date: \(ISO8601DateFormatter().string(from: now))\n"
        text += "Process: \(process.processName) (pid \(process.processIdentifier))\n"
        text += "OS: \(process.operatingSystemVersionString)\n"
        #if DEBUG
        text += "Build: debug\n"
        #else
        text += "Build: release\n"
        #endif
        text += "Thread: \(Thread.isMainThread ? "main" : "other")\n"
        text += "Frame: \(frame)\n"
        text += "\nEngine\n"
        for (key, value) in info { text += "  \(key): \(value)\n" }
        text += "\nBacktrace\n"
        for line in backtrace ?? Thread.callStackSymbols { text += "  \(line)\n" }
        text += "\nLast log lines\n"
        if let entries = LogCore.shared.recentWithoutWaiting(logLineCount) {
            for entry in entries { text += "  \(entry.formatted)\n" }
        } else {
            text += "  (log busy; skipped)\n"
        }

        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            try text.write(to: url, atomically: false, encoding: .utf8)
        } catch {
            FileHandle.standardError.write(Data("Crash report could not be written to \(url.path): \(error)\n".utf8))
            return nil
        }
        lastReport = url
        FileHandle.standardError.write(Data("Crash report written to \(url.path)\n".utf8))
        return url
    }

    /// Re-arms `writeReport` (tests only).
    static func resetForTesting() { lock.withLock { reported = false; lastReport = nil } }

    // MARK: Fatal hooks

    nonisolated(unsafe) private static var fatalHooks: [(id: Int, run: () -> Void)] = []
    nonisolated(unsafe) private static var nextHookID = 0

    /// Adds `hook`, run on a fatal signal or `engineFatal` before the report is written: last
    /// chance to save the user's work (the editor writes its recovery files). Same caveats as
    /// the report (see the notes at the top): the process may be in any state, so a hook
    /// should only write data it prepared beforehand. Returns an id for `removeFatalHook`.
    @discardableResult
    public static func addFatalHook(_ hook: @escaping () -> Void) -> Int {
        lock.withLock {
            nextHookID += 1
            fatalHooks.append((nextHookID, hook))
            return nextHookID
        }
    }

    public static func removeFatalHook(_ id: Int) {
        lock.withLock { fatalHooks.removeAll { $0.id == id } }
    }

    nonisolated(unsafe) private static var hooksRan = false

    /// Takes `lock` on a crash path, where waiting for it could deadlock (the crash may have
    /// happened while this thread held it, inside `setInfo` or `addFatalHook`). Off the main
    /// thread: one try, nil if it is held (skip). On the main thread, which must still report:
    /// tries for up to 100 ms, so a background thread holding it briefly finishes first; false
    /// after that (most likely this thread holds it; go on without it).
    private static func acquireForCrash() -> Bool? {
        if lock.try() { return true }
        guard Thread.isMainThread else { return nil }
        for _ in 0..<100 {
            Thread.sleep(forTimeInterval: 0.001)
            if lock.try() { return true }
        }
        return false
    }

    /// Runs the fatal hooks once per process (a fatal error usually ends in a signal too).
    static func runFatalHooks() {
        guard let acquired = acquireForCrash() else { return }
        let hooks: [() -> Void]
        if hooksRan {
            hooks = []
        } else {
            hooksRan = true
            hooks = fatalHooks.map(\.run)
        }
        if acquired { lock.unlock() }
        for hook in hooks { hook() }
    }

    // MARK: Exit watch

    nonisolated(unsafe) private static var exitWatchArmed = false
    nonisolated(unsafe) private static var exitWatchInstalled = false

    /// From here until `disarmExitWatch`, a call to `exit()` (which ends the process without a
    /// signal, so without a crash report) prints a loud line and a backtrace to standard error:
    /// game code or a library calling exit while the engine runs. `Engine.run` arms it.
    public static func armExitWatch() {
        let install: Bool = lock.withLock {
            exitWatchArmed = true
            defer { exitWatchInstalled = true }
            return !exitWatchInstalled
        }
        if install { atexit { CrashReporter.exitCalled() } }
    }

    public static func disarmExitWatch() {
        lock.withLock { exitWatchArmed = false }
    }

    private static func exitCalled() {
        guard exitWatchArmed else { return }
        exitWatchArmed = false
        var text = "Engine: exit() was called while the main loop was running (not a quit: the engine didn't shut down)\n"
        for line in Thread.callStackSymbols { text += "  \(line)\n" }
        FileHandle.standardError.write(Data(text.utf8))
    }
}

#if !os(WASI)
/// `signal` handlers are C functions: no captures, so this forwards to `CrashReporter`.
private func crashSignalHandler(_ signalNumber: Int32) {
    signal(signalNumber, SIG_DFL)
    #if !os(Windows)
    alarm(5)
    #endif
    CrashReporter.runFatalHooks()
    CrashReporter.writeReport(reason: crashSignalName(signalNumber))
    raise(signalNumber)
}

#if canImport(Darwin) || canImport(Glibc)
/// The SA_SIGINFO handler: like `crashSignalHandler`, plus the faulting instruction as the
/// backtrace's first frame below the signal trampoline (and the bad address for SIGSEGV / SIGBUS).
private func crashSignalActionHandler(_ signalNumber: Int32, _ info: UnsafeMutablePointer<siginfo_t>?, _ context: UnsafeMutableRawPointer?) {
    signal(signalNumber, SIG_DFL)
    alarm(5)
    CrashReporter.runFatalHooks()
    var reason = crashSignalName(signalNumber)
    if signalNumber == SIGSEGV || signalNumber == SIGBUS, let address = crashFaultAddress(info) {
        reason += " at 0x" + String(UInt(bitPattern: address), radix: 16)
    }
    var backtrace = Thread.callStackSymbols
    if let pc = crashProgramCounter(context) {
        // Below the handler's own frames and the trampoline (_sigtramp, __restore_rt).
        let trampoline = backtrace.firstIndex { $0.contains("_sigtramp") || $0.contains("__restore_rt") }
        backtrace.insert(crashFrameDescription(pc), at: trampoline.map { $0 + 1 } ?? 0)
    }
    CrashReporter.writeReport(reason: reason, backtrace: backtrace)
    raise(signalNumber)
}

/// The interrupted program counter in a signal handler's context.
private func crashProgramCounter(_ context: UnsafeMutableRawPointer?) -> UInt? {
    guard let context else { return nil }
    let uc = context.assumingMemoryBound(to: ucontext_t.self)
    #if canImport(Darwin) && arch(arm64)
    guard let machine = uc.pointee.uc_mcontext else { return nil }
    return UInt(machine.pointee.__ss.__pc)
    #elseif canImport(Darwin) && arch(x86_64)
    guard let machine = uc.pointee.uc_mcontext else { return nil }
    return UInt(machine.pointee.__ss.__rip)
    #elseif os(Linux) && arch(arm64)
    return UInt(uc.pointee.uc_mcontext.pc)
    #elseif os(Linux) && arch(x86_64)
    // REG_RIP (16) is only declared with _GNU_SOURCE, which Swift's Glibc module doesn't set.
    return withUnsafeBytes(of: uc.pointee.uc_mcontext.gregs) { UInt(bitPattern: Int($0.load(fromByteOffset: 16 * 8, as: Int64.self))) }
    #else
    return nil
    #endif
}

/// The faulting address of a SIGSEGV / SIGBUS (glibc's `si_addr` is a macro into a union).
private func crashFaultAddress(_ info: UnsafeMutablePointer<siginfo_t>?) -> UnsafeMutableRawPointer? {
    #if canImport(Darwin)
    return info?.pointee.si_addr
    #else
    return info?.pointee._sifields._sigfault.si_addr
    #endif
}

#if canImport(Darwin)
private typealias CrashDlInfo = Dl_info
private func crashDladdr(_ address: UnsafeRawPointer?, _ info: inout CrashDlInfo) -> Bool { dladdr(address, &info) != 0 }
#else
/// glibc's `Dl_info` and `dladdr` are only declared with _GNU_SOURCE: the same layout, and the
/// function looked up at run time.
private struct CrashDlInfo {
    var dli_fname: UnsafePointer<CChar>? = nil
    var dli_fbase: UnsafeMutableRawPointer? = nil
    var dli_sname: UnsafePointer<CChar>? = nil
    var dli_saddr: UnsafeMutableRawPointer? = nil
}
private func crashDladdr(_ address: UnsafeRawPointer?, _ info: inout CrashDlInfo) -> Bool {
    typealias Dladdr = @convention(c) (UnsafeRawPointer?, UnsafeMutableRawPointer) -> Int32
    guard let symbol = dlsym(nil, "dladdr") else { return false }
    let dladdr = unsafeBitCast(symbol, to: Dladdr.self)
    return withUnsafeMutablePointer(to: &info) { dladdr(address, UnsafeMutableRawPointer($0)) } != 0
}
#endif

/// `pc` as a `Thread.callStackSymbols` line: "0   Image   0x0000000104b7c5d8 symbol + 12".
private func crashFrameDescription(_ pc: UInt) -> String {
    var info = CrashDlInfo()
    var image = "???", symbol = "0x" + String(pc, radix: 16)
    var offset: UInt = 0
    if crashDladdr(UnsafeRawPointer(bitPattern: pc), &info) {
        if let file = info.dli_fname { image = (String(cString: file) as NSString).lastPathComponent }
        if let name = info.dli_sname, let start = info.dli_saddr {
            symbol = String(cString: name)
            offset = pc &- UInt(bitPattern: start)
        }
    }
    let hex = String(pc, radix: 16)
    return "0   \(image)   0x\(String(repeating: "0", count: max(16 - hex.count, 0)))\(hex) \(symbol) + \(offset)"
}
#endif

private func crashSignalName(_ signalNumber: Int32) -> String {
    let name: String
    switch signalNumber {
    case SIGSEGV: name = "SIGSEGV (invalid memory access)"
    case SIGABRT: name = "SIGABRT (abort)"
    case SIGILL: name = "SIGILL (illegal instruction / Swift trap)"
    case SIGFPE: name = "SIGFPE (arithmetic error)"
    #if !os(Windows)
    case SIGBUS: name = "SIGBUS (bus error)"
    case SIGTRAP: name = "SIGTRAP (Swift trap)"
    #endif
    default: name = "signal \(signalNumber)"
    }
    return name
}
#endif
