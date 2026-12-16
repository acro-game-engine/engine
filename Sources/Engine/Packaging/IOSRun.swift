#if !os(WASI)
import Foundation
import EngineCore

// Running an exported iOS app (GameExporterIOS.swift): in the Simulator (`xcrun simctl`) or on a
// connected device (`xcrun devicectl`), with the app's output streamed (`IOSAppConsole`). The editor's
// Build Game with `run` and `Editor --build-game --platform ios --run` use these.

/// A Simulator device `simctl list devices` shows.
public struct IOSSimulatorDevice: Codable, Equatable, Sendable {
    public var name: String
    public var udid: String
    /// "Booted", "Shutdown"...
    public var state: String
    /// "iOS 27.0".
    public var runtime: String

    public var isBooted: Bool { state == "Booted" }
    public var isPhone: Bool { name.hasPrefix("iPhone") }
    /// The runtime's version numbers ([27, 0]), for sorting.
    var runtimeVersion: [Int] { runtime.split(whereSeparator: { !$0.isNumber }).compactMap { Int($0) } }
    /// "iPhone 17 (iOS 27.0)".
    public var title: String { "\(name) (\(runtime))" }
}

/// `xcrun simctl`: Simulator devices, installing and launching apps, screenshots.
public enum IOSSimulator {
    /// The available iOS devices (`simctl list devices available -j`).
    public static func devices() throws -> [IOSSimulatorDevice] {
        let listed = GameModuleBuilder.run(["xcrun", "simctl", "list", "devices", "available", "-j"], in: URL(fileURLWithPath: "/"))
        guard listed.succeeded, let start = listed.output.firstIndex(of: "{") else {
            throw GameExportError.iosToolchain("Couldn't list the Simulator's devices (xcrun simctl): \(listed.output.suffix(300))")
        }
        return parseDevices(Data(listed.output[start...].utf8))
    }

    /// The iOS devices in `simctl list devices -j` output, newest runtime first.
    public static func parseDevices(_ json: Data) -> [IOSSimulatorDevice] {
        guard let object = try? JSONSerialization.jsonObject(with: json) as? [String: Any],
              let runtimes = object["devices"] as? [String: [[String: Any]]] else { return [] }
        var devices: [IOSSimulatorDevice] = []
        for (key, list) in runtimes {
            // "com.apple.CoreSimulator.SimRuntime.iOS-27-0" → "iOS 27.0"
            guard let range = key.range(of: "SimRuntime.iOS-") else { continue }
            let runtime = "iOS " + key[range.upperBound...].replacingOccurrences(of: "-", with: ".")
            for device in list where (device["isAvailable"] as? Bool) ?? true {
                guard let name = device["name"] as? String, let udid = device["udid"] as? String else { continue }
                devices.append(IOSSimulatorDevice(name: name, udid: udid, state: device["state"] as? String ?? "Shutdown", runtime: runtime))
            }
        }
        // Newest runtime first; within it, as listed (stable by name).
        return devices.enumerated().sorted { a, b in
            if a.element.runtimeVersion != b.element.runtimeVersion { return a.element.runtimeVersion.lexicographicallyPrecedes(b.element.runtimeVersion) == false }
            return a.offset < b.offset
        }.map(\.element)
    }

    /// The device `wanted` names (a UDID or a name, the newest runtime's first), else a booted
    /// iPhone, else an iPhone of the newest runtime, else any device.
    public static func choose(_ devices: [IOSSimulatorDevice], wanted: String?) -> IOSSimulatorDevice? {
        if let wanted = wanted?.trimmingCharacters(in: .whitespaces), !wanted.isEmpty {
            return devices.first { $0.udid.caseInsensitiveCompare(wanted) == .orderedSame } ?? devices.first { $0.name == wanted }
                ?? devices.first { $0.title == wanted } ?? devices.first { $0.name.localizedCaseInsensitiveContains(wanted) }
        }
        let newest = devices.first?.runtimeVersion
        return devices.first { $0.isBooted && $0.isPhone }
            ?? devices.first { $0.isPhone && $0.runtimeVersion == newest } ?? devices.first
    }

    /// Boots `device` unless it is booted, and waits until it has finished. Returns whether it booted it.
    @discardableResult
    public static func boot(_ device: IOSSimulatorDevice, showWindow: Bool = false) throws -> Bool {
        var booted = false
        if !device.isBooted {
            let boot = simctl(["boot", device.udid])
            // "Unable to boot device in current state: Booted" is fine.
            guard boot.succeeded || boot.output.contains("current state: Booted") else {
                throw GameExportError.iosToolchain("Couldn't boot \(device.title): \(boot.output)")
            }
            booted = boot.succeeded
        }
        #if os(macOS)
        if showWindow { _ = GameModuleBuilder.run(["open", "-a", "Simulator", "--args", "-CurrentDeviceUDID", device.udid], in: URL(fileURLWithPath: "/")) }
        #endif
        let status = simctl(["bootstatus", device.udid, "-b"])
        guard status.succeeded else { throw GameExportError.iosToolchain("\(device.title) didn't finish booting: \(status.output.suffix(300))") }
        return booted
    }

    public static func install(app: URL, on device: IOSSimulatorDevice) throws {
        let installed = simctl(["install", device.udid, app.path])
        guard installed.succeeded else { throw GameExportError.iosToolchain("Installing \(app.lastPathComponent) in \(device.title) failed: \(installed.output)") }
    }

    /// The command that launches `bundleID` and stays attached to its output until it exits
    /// (`simctl launch --console-pty`), for `IOSAppConsole`.
    public static func launchCommand(bundleID: String, on device: IOSSimulatorDevice, arguments: [String] = []) -> [String] {
        ["xcrun", "simctl", "launch", "--console-pty", "--terminate-running-process", device.udid, bundleID] + arguments
    }

    public static func terminate(bundleID: String, on device: IOSSimulatorDevice) {
        _ = simctl(["terminate", device.udid, bundleID])
    }

    /// A PNG of the device's screen.
    public static func screenshot(_ device: IOSSimulatorDevice, to file: URL) throws {
        let shot = simctl(["io", device.udid, "screenshot", file.path])
        guard shot.succeeded else { throw GameExportError.iosToolchain("Screenshot of \(device.title) failed: \(shot.output)") }
    }

    public static func shutdown(_ device: IOSSimulatorDevice) {
        _ = simctl(["shutdown", device.udid])
    }

    static func simctl(_ arguments: [String]) -> GameModuleBuilder.StepResult {
        GameModuleBuilder.run(["xcrun", "simctl"] + arguments, in: URL(fileURLWithPath: "/"))
    }
}

/// A connected iPhone or iPad (`xcrun devicectl list devices`).
public struct IOSConnectedDevice: Codable, Equatable, Sendable {
    /// devicectl's identifier (what `--device` takes).
    public var identifier: String
    public var name: String
    public var udid: String?
    public var model: String?
    /// Whether it can take an app now (connected and paired).
    public var isAvailable: Bool
}

/// `xcrun devicectl`: devices connected by cable or the network, installing and launching apps.
public enum IOSDevices {
    /// The paired iOS devices.
    public static func devices() throws -> [IOSConnectedDevice] {
        let file = FileManager.default.temporaryDirectory.appendingPathComponent("acro-devicectl-\(ProcessInfo.processInfo.processIdentifier).json")
        defer { try? FileManager.default.removeItem(at: file) }
        let listed = GameModuleBuilder.run(["xcrun", "devicectl", "list", "devices", "--quiet", "--json-output", file.path], in: URL(fileURLWithPath: "/"))
        guard listed.succeeded, let data = FileManager.default.contents(atPath: file.path) else {
            throw GameExportError.iosToolchain("Couldn't list devices (xcrun devicectl, Xcode 15 or later): \(listed.output.suffix(300))")
        }
        return parseDevices(data)
    }

    /// The iOS devices in `devicectl list devices --json-output` output.
    public static func parseDevices(_ json: Data) -> [IOSConnectedDevice] {
        guard let object = try? JSONSerialization.jsonObject(with: json) as? [String: Any],
              let result = object["result"] as? [String: Any], let devices = result["devices"] as? [[String: Any]] else { return [] }
        return devices.compactMap { device in
            guard let identifier = device["identifier"] as? String else { return nil }
            let hardware = device["hardwareProperties"] as? [String: Any] ?? [:]
            let properties = device["deviceProperties"] as? [String: Any] ?? [:]
            let connection = device["connectionProperties"] as? [String: Any] ?? [:]
            if let platform = hardware["platform"] as? String, platform != "iOS" { return nil }
            let paired = (connection["pairingState"] as? String).map { $0 == "paired" } ?? true
            let tunnel = connection["tunnelState"] as? String
            return IOSConnectedDevice(identifier: identifier, name: properties["name"] as? String ?? identifier,
                                      udid: hardware["udid"] as? String, model: hardware["marketingName"] as? String,
                                      isAvailable: paired && tunnel != "unavailable")
        }
    }

    /// The device `wanted` names (identifier, UDID or name), else the only available one.
    public static func choose(_ devices: [IOSConnectedDevice], wanted: String?) throws -> IOSConnectedDevice {
        if let wanted = wanted?.trimmingCharacters(in: .whitespaces), !wanted.isEmpty {
            guard let device = devices.first(where: { $0.identifier == wanted || $0.udid == wanted || $0.name == wanted }) else {
                throw GameExportError.iosToolchain("No device \"\(wanted)\" (xcrun devicectl list devices shows "
                                                   + "\(devices.isEmpty ? "none" : devices.map(\.name).joined(separator: ", ")))")
            }
            return device
        }
        let available = devices.filter(\.isAvailable)
        guard let first = available.first else {
            throw GameExportError.iosToolchain("No iPhone or iPad is connected: connect one by cable, unlock it, trust this Mac "
                                               + "and turn on Developer Mode (Settings › Privacy & Security), then try again")
        }
        guard available.count == 1 else {
            throw GameExportError.iosToolchain("Several devices are connected (\(available.map(\.name).joined(separator: ", "))): "
                                               + "pick one with build.ios.device or --device")
        }
        return first
    }

    public static func install(app: URL, on device: IOSConnectedDevice) throws {
        let installed = GameModuleBuilder.run(["xcrun", "devicectl", "device", "install", "app", "--device", device.identifier, app.path],
                                              in: URL(fileURLWithPath: "/"))
        guard installed.succeeded else { throw GameExportError.iosToolchain("Installing on \(device.name) failed: \(installed.output)") }
    }

    /// The command that launches `bundleID` on `device`, attached to its console until it exits.
    public static func launchCommand(bundleID: String, on device: IOSConnectedDevice, arguments: [String] = []) -> [String] {
        ["xcrun", "devicectl", "device", "process", "launch", "--console", "--terminate-existing", "--device", device.identifier, bundleID]
            + arguments
    }
}

/// A running app's output, line by line: runs a launch command that stays attached to the app
/// (`IOSSimulator.launchCommand`, `IOSDevices.launchCommand`) and hands each line it prints to
/// `onLine` (on a background thread). Ends when the app exits or `stop()`.
public final class IOSAppConsole: @unchecked Sendable {
    #if os(macOS) || os(Linux) || os(Windows)
    private let process = Process()
    #endif
    private let lock = NSLock()
    private var buffer = Data()

    public init(command: [String], onLine: @escaping @Sendable (String) -> Void, onExit: (@Sendable (Int32) -> Void)? = nil) throws {
        #if os(macOS) || os(Linux) || os(Windows)
        (process.executableURL, process.arguments) = GameModuleBuilder.launch(command)
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        process.standardInput = FileHandle.nullDevice
        pipe.fileHandleForReading.readabilityHandler = { [weak self] handle in
            let data = handle.availableData
            guard let self else { return }
            if data.isEmpty {
                handle.readabilityHandler = nil
                self.flush(onLine, final: true)
                return
            }
            self.lock.withLock { self.buffer.append(data) }
            self.flush(onLine, final: false)
        }
        process.terminationHandler = { process in onExit?(process.terminationStatus) }
        try process.run()
        #else
        throw GameExportError.iosToolchain("Can't run processes on this platform")
        #endif
    }

    private func flush(_ onLine: @Sendable (String) -> Void, final: Bool) {
        let lines: [String] = lock.withLock {
            var lines: [String] = []
            while let newline = buffer.firstIndex(of: UInt8(ascii: "\n")) {
                lines.append(String(decoding: buffer[buffer.startIndex..<newline], as: UTF8.self))
                buffer.removeSubrange(buffer.startIndex...newline)
            }
            if final, !buffer.isEmpty {
                lines.append(String(decoding: buffer, as: UTF8.self))
                buffer.removeAll()
            }
            return lines
        }
        for line in lines { onLine(line.trimmingCharacters(in: CharacterSet(charactersIn: "\r"))) }
    }

    public var isRunning: Bool {
        #if os(macOS) || os(Linux) || os(Windows)
        process.isRunning
        #else
        false
        #endif
    }

    /// Stops following the app (simctl's `--console-pty` also ends the app).
    public func stop() {
        #if os(macOS) || os(Linux) || os(Windows)
        if process.isRunning { process.terminate() }
        #endif
    }

    public func waitUntilExit() {
        #if os(macOS) || os(Linux) || os(Windows)
        process.waitUntilExit()
        #endif
    }
}
#endif
