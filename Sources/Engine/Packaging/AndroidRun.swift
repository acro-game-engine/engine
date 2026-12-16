#if !os(WASI)
import Foundation
import EngineCore

// Running an exported Android app (GameExporterAndroid.swift) on a device or emulator with `adb`:
// the devices connected (`adb devices -l`), the emulators installed (`emulator -list-avds`), booting
// one when nothing is connected, installing, launching NativeActivity, the app's logcat lines
// (`IOSAppConsole` runs `adb logcat --pid`), screenshots and stopping. The editor's Build Game with
// `run` and `Editor --build-game --platform android --run` use these.

/// A device or emulator `adb devices -l` lists.
public struct AndroidDevice: Codable, Equatable, Sendable {
    /// adb's serial ("emulator-5554", "R5CT1234ABC", "192.168.1.5:5555").
    public var serial: String
    /// "device" (ready), "offline", "unauthorized", "booting"...
    public var state: String
    /// "Pixel_8" (`model:`), when listed.
    public var model: String?
    /// The emulator's AVD name, when known (`adb emu avd name`).
    public var avd: String?

    public var isEmulator: Bool { serial.hasPrefix("emulator-") }
    public var isReady: Bool { state == "device" }
    /// "Pixel 8 (emulator-5554)".
    public var title: String {
        let name = avd ?? model?.replacingOccurrences(of: "_", with: " ")
        return name.map { "\($0) (\(serial))" } ?? serial
    }
}

/// `adb` and the emulator.
public enum AndroidDevices {
    /// The devices in `adb devices -l` output.
    public static func parseDevices(_ output: String) -> [AndroidDevice] {
        output.split(whereSeparator: \.isNewline).compactMap { line in
            let text = line.trimmingCharacters(in: .whitespaces)
            // "List of devices attached", "* daemon started successfully", blank lines.
            guard !text.isEmpty, !text.hasPrefix("List of devices"), !text.hasPrefix("*") else { return nil }
            let words = text.split(whereSeparator: \.isWhitespace).map(String.init)
            guard words.count >= 2 else { return nil }
            var device = AndroidDevice(serial: words[0], state: words[1])
            for word in words.dropFirst(2) where word.hasPrefix("model:") { device.model = String(word.dropFirst("model:".count)) }
            return device
        }
    }

    /// The AVD names in `emulator -list-avds` output (without the emulator's INFO / WARNING lines).
    public static func parseAVDs(_ output: String) -> [String] {
        output.split(whereSeparator: \.isNewline).map { $0.trimmingCharacters(in: .whitespaces) }.filter { line in
            !line.isEmpty && !line.contains(" ") && !line.hasPrefix("INFO") && !line.hasPrefix("WARNING") && !line.hasPrefix("ERROR")
        }
    }

    /// The process id in `adb shell pidof <package>` output (the first when several), or nil.
    public static func parsePID(_ output: String) -> Int? {
        output.split(whereSeparator: \.isWhitespace).lazy.compactMap { Int($0) }.first
    }

    /// The connected devices (each emulator's AVD name filled in).
    public static func devices(toolchain: AndroidToolchain = .find()) throws -> [AndroidDevice] {
        let listed = adb(["devices", "-l"], toolchain: toolchain)
        guard listed.succeeded else { throw GameExportError.androidToolchain("adb devices failed: \(listed.output.suffix(300))") }
        return parseDevices(listed.output).map { device in
            guard device.isEmulator, device.isReady else { return device }
            var named = device
            let name = adb(["-s", device.serial, "emu", "avd", "name"], toolchain: toolchain)
            named.avd = name.succeeded ? name.output.split(whereSeparator: \.isNewline).first.map { $0.trimmingCharacters(in: .whitespaces) } : nil
            if named.avd == "OK" || named.avd?.isEmpty == true { named.avd = nil }
            return named
        }
    }

    /// The installed emulators (AVDs).
    public static func avds(toolchain: AndroidToolchain = .find()) -> [String] {
        guard let emulator = toolchain.emulator else { return [] }
        let listed = GameModuleBuilder.run([emulator.path, "-list-avds"], in: URL(fileURLWithPath: "/"))
        return listed.succeeded ? parseAVDs(listed.output) : []
    }

    /// Where to run: the ready device whose serial (or AVD name) is `wanted`, else the ready
    /// emulator of `avd`, else the only ready device. Nil when nothing fits and an emulator should
    /// be started; throws when `wanted` isn't connected or several devices are.
    public static func choose(_ devices: [AndroidDevice], wanted: String?, avd: String?) throws -> AndroidDevice? {
        let ready = devices.filter(\.isReady)
        if let wanted = wanted?.trimmingCharacters(in: .whitespaces), !wanted.isEmpty {
            if let device = ready.first(where: { $0.serial == wanted || $0.avd == wanted }) { return device }
            if let device = devices.first(where: { $0.serial == wanted }) {
                throw GameExportError.androidToolchain("\(device.serial) is \(device.state)"
                                                       + (device.state == "unauthorized" ? ": unlock it and allow USB debugging" : ""))
            }
            throw GameExportError.androidToolchain("No device \"\(wanted)\" (adb devices lists "
                                                   + "\(devices.isEmpty ? "none" : devices.map(\.serial).joined(separator: ", ")))")
        }
        if let avd = avd?.trimmingCharacters(in: .whitespaces), !avd.isEmpty {
            return ready.first { $0.avd == avd }
        }
        if ready.count > 1 {
            throw GameExportError.androidToolchain("Several devices are connected (\(ready.map(\.title).joined(separator: ", "))): "
                                                   + "pick one with build.android.device or --device")
        }
        if ready.isEmpty, let unauthorized = devices.first(where: { $0.state == "unauthorized" }) {
            throw GameExportError.androidToolchain("\(unauthorized.serial) is unauthorized: unlock it and allow USB debugging")
        }
        return ready.first
    }

    /// The AVD to start: `wanted`, else the first installed. Throws when there is none.
    public static func chooseAVD(_ avds: [String], wanted: String?) throws -> String {
        if let wanted = wanted?.trimmingCharacters(in: .whitespaces), !wanted.isEmpty {
            guard avds.contains(wanted) else {
                throw GameExportError.androidToolchain("No emulator \"\(wanted)\" (emulator -list-avds shows \(avds.isEmpty ? "none" : avds.joined(separator: ", ")))")
            }
            return wanted
        }
        guard let first = avds.first else {
            throw GameExportError.androidToolchain("No device is connected and there's no emulator: connect a phone with USB debugging on, "
                                                   + "or make an arm64 emulator: sdkmanager \"system-images;android-35;google_apis;arm64-v8a\" "
                                                   + "\"emulator\", then avdmanager create avd -n acro_phone -k \"system-images;android-35;google_apis;arm64-v8a\" -d pixel_8")
        }
        return first
    }

    /// Starts the emulator `avd` (in a window unless `headless`; `gpu` is its `-gpu` mode, which
    /// must give Vulkan: `swiftshader_indirect` always does) and waits until it has booted (at
    /// most `timeout` seconds). It keeps running after this process exits; `shutdown` stops it.
    public static func boot(avd: String, headless: Bool, gpu: String = "swiftshader_indirect", timeout: Double = 300,
                            toolchain: AndroidToolchain = .find(), progress: ((String) -> Void)? = nil) throws -> AndroidDevice {
        #if os(macOS) || os(Linux)
        guard let emulator = toolchain.emulator, FileManager.default.isExecutableFile(atPath: emulator.path) else {
            throw GameExportError.androidToolchain("The Android emulator isn't installed: sdkmanager \"emulator\"")
        }
        let before = Set(((try? devices(toolchain: toolchain)) ?? []).map(\.serial))
        let process = Process()
        process.executableURL = emulator
        process.arguments = ["-avd", avd, "-gpu", gpu, "-no-boot-anim", "-no-snapshot-save", "-no-audio"] + (headless ? ["-no-window"] : [])
        let log = FileManager.default.temporaryDirectory.appendingPathComponent("acro-emulator-\(avd).log")
        FileManager.default.createFile(atPath: log.path, contents: nil)
        let handle = try FileHandle(forWritingTo: log)
        process.standardOutput = handle
        process.standardError = handle
        process.standardInput = FileHandle.nullDevice
        try process.run()
        progress?("Starting the emulator \(avd) (-gpu \(gpu)\(headless ? ", no window" : "")); its log: \(log.path)")
        let deadline = Date().addingTimeInterval(timeout)
        var device: AndroidDevice?
        while Date() < deadline {
            guard process.isRunning else {
                let text = (try? String(contentsOf: log, encoding: .utf8)) ?? ""
                throw GameExportError.androidToolchain("The emulator \(avd) quit while starting: \(text.suffix(800))")
            }
            if device == nil {
                device = ((try? devices(toolchain: toolchain)) ?? []).first { $0.isEmulator && !before.contains($0.serial) && ($0.avd == avd || $0.avd == nil) }
            }
            if let found = device {
                let booted = adb(["-s", found.serial, "shell", "getprop", "sys.boot_completed"], toolchain: toolchain)
                if booted.output.trimmingCharacters(in: .whitespacesAndNewlines) == "1" {
                    var ready = found
                    ready.state = "device"
                    ready.avd = avd
                    progress?("Booted \(ready.title)")
                    return ready
                }
            }
            Thread.sleep(forTimeInterval: 2)
        }
        process.terminate()
        throw GameExportError.androidToolchain("The emulator \(avd) didn't boot within \(Int(timeout)) s (see \(log.path))")
        #else
        throw GameExportError.androidToolchain("Can't start the emulator on this platform")
        #endif
    }

    /// Wakes the screen and dismisses the keyguard; on emulators also turns off immersive mode's
    /// first-run hint, which would cover the game's first frames.
    public static func prepare(_ device: AndroidDevice, toolchain: AndroidToolchain = .find()) {
        _ = adb(["-s", device.serial, "shell", "input", "keyevent", "KEYCODE_WAKEUP"], toolchain: toolchain)
        _ = adb(["-s", device.serial, "shell", "wm", "dismiss-keyguard"], toolchain: toolchain)
        if device.isEmulator {
            _ = adb(["-s", device.serial, "shell", "settings", "put", "secure", "immersive_mode_confirmations", "confirmed"], toolchain: toolchain)
        }
    }

    /// `adb install -r` (replacing an installed version). A version signed with another key (a
    /// debug build over a release one) can't be replaced: on an emulator it is uninstalled first
    /// (its data goes too) when `package` is given; on a device that is left to you.
    public static func install(apk: URL, on device: AndroidDevice, package: String? = nil, toolchain: AndroidToolchain = .find(),
                               progress: ((String) -> Void)? = nil) throws {
        var installed = adb(["-s", device.serial, "install", "-r", apk.path], toolchain: toolchain)
        if installed.output.contains("INSTALL_FAILED_UPDATE_INCOMPATIBLE"), device.isEmulator, let package {
            progress?("\(package) is installed with another signing key: uninstalling it from the emulator first")
            _ = adb(["-s", device.serial, "uninstall", package], toolchain: toolchain)
            installed = adb(["-s", device.serial, "install", "-r", apk.path], toolchain: toolchain)
        }
        guard installed.succeeded, !installed.output.contains("Failure") else {
            let hint = installed.output.contains("INSTALL_FAILED_UPDATE_INCOMPATIBLE")
                ? " (it's installed with another signing key: uninstall it first, adb uninstall <package>)" : ""
            throw GameExportError.androidToolchain("Installing \(apk.lastPathComponent) on \(device.title) failed\(hint): \(installed.output.suffix(500))")
        }
    }

    /// Sets `debug.acro.log`, the app's `ENGINE_LOG` (read at launch; empty clears it).
    public static func setLogSpecification(_ spec: String, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) {
        _ = adb(["-s", device.serial, "shell", "setprop", "debug.acro.log", spec.isEmpty ? "''" : "'\(spec)'"], toolchain: toolchain)
    }

    /// Stops `package` if it runs and starts its NativeActivity; returns its process id once it has one.
    @discardableResult
    public static func launch(package: String, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) throws -> Int {
        _ = adb(["-s", device.serial, "shell", "am", "force-stop", package], toolchain: toolchain)
        let started = adb(["-s", device.serial, "shell", "am", "start", "-W", "-n", "\(package)/android.app.NativeActivity"], toolchain: toolchain)
        guard started.succeeded, !started.output.contains("Error") else {
            throw GameExportError.androidToolchain("Launching \(package) on \(device.title) failed: \(started.output.suffix(500))")
        }
        for _ in 0..<50 {
            if let pid = pid(of: package, on: device, toolchain: toolchain) { return pid }
            Thread.sleep(forTimeInterval: 0.2)
        }
        throw GameExportError.androidToolchain("\(package) didn't start on \(device.title) (adb logcat shows why)")
    }

    /// The app's process id, or nil when it isn't running.
    public static func pid(of package: String, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) -> Int? {
        let found = adb(["-s", device.serial, "shell", "pidof", package], toolchain: toolchain)
        return found.succeeded ? parsePID(found.output) : nil
    }

    /// The command that follows the app's log lines (`adb logcat --pid`, "I/Acro: …"), for
    /// `IOSAppConsole`: everything the engine logs (tag Acro: EngineLog, standard output and error)
    /// and the system's warnings and errors about the process (crashes, "not responding"), not the
    /// drivers' chatter.
    public static func logcatCommand(pid: Int, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) -> [String] {
        [toolchain.adb?.path ?? "adb", "-s", device.serial, "logcat", "-v", "tag", "--pid=\(pid)", "Acro:V", "*:W"]
    }

    /// A PNG of the screen.
    public static func screenshot(_ device: AndroidDevice, to file: URL, toolchain: AndroidToolchain = .find()) throws {
        #if os(macOS) || os(Linux)
        let process = Process()
        (process.executableURL, process.arguments) = GameModuleBuilder.launch([toolchain.adb?.path ?? "adb", "-s", device.serial, "exec-out", "screencap", "-p"])
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = FileHandle.nullDevice
        try process.run()
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        guard process.terminationStatus == 0, data.starts(with: [0x89, 0x50, 0x4E, 0x47]) else {
            throw GameExportError.androidToolchain("Screenshot of \(device.title) failed (adb exec-out screencap -p)")
        }
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: file)
        #else
        throw GameExportError.androidToolchain("Can't take screenshots on this platform")
        #endif
    }

    public static func stop(package: String, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) {
        _ = adb(["-s", device.serial, "shell", "am", "force-stop", package], toolchain: toolchain)
    }

    /// Shuts an emulator down (`adb emu kill`).
    public static func shutdown(_ device: AndroidDevice, toolchain: AndroidToolchain = .find()) {
        guard device.isEmulator else { return }
        _ = adb(["-s", device.serial, "emu", "kill"], toolchain: toolchain)
    }

    static func adb(_ arguments: [String], toolchain: AndroidToolchain) -> GameModuleBuilder.StepResult {
        GameModuleBuilder.run([toolchain.adb?.path ?? "adb"] + arguments, in: URL(fileURLWithPath: "/"))
    }
}
#endif
