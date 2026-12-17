#if !os(WASI)
import Foundation
import EngineAssets

// Running an exported Web game (GameExporterWeb.swift): serving its folder with
// `WebExportServer` and opening it where `build.web.open` says (`WebOpenTarget`):
//
// - **browser**: this computer's default browser at http://localhost:<port>/ (`open` on macOS,
//   `xdg-open` on Linux, `start` on Windows).
// - **android**: a USB-connected Android device (AndroidRun.swift's device listing and toolchain):
//   `adb reverse tcp:<port> tcp:<port>` makes the computer's port the phone's localhost, then
//   `am start -a android.intent.action.VIEW -d http://localhost:<port>/` opens it in the
//   default browser. localhost is a secure context, so WebGPU works there.
// - **network**: nothing is opened; the server listens on the local network and its addresses
//   are printed, to open on any device on the same network. Plain HTTP from another address
//   isn't a secure context, so those pages fall back to WebGL 2.
//
// The editor's Run after export, Play in Browser and `game.build {run: true}`, and
// `Editor --build-game --platform web --run`, use these.

/// How Run serves and opens a Web export: `build.web` with the defaults filled in.
public struct WebRunOptions: Equatable, Sendable {
    public var open: WebOpenTarget
    /// `open: android`: the device's adb serial; nil: the only connected one.
    public var device: String?
    /// The port tried first (taken: the next free one).
    public var port: Int
    /// Listen on the local network (always for `open: network`).
    public var lan: Bool

    public init(open: WebOpenTarget = .browser, device: String? = nil, port: Int = WebExportServer.defaultPort, lan: Bool = false) {
        self.open = open
        self.device = device
        self.port = port
        self.lan = lan
    }

    /// `build.web`'s choices (nil fields: the defaults).
    public init(settings: WebBuildSettings?) {
        self.init(open: settings?.open ?? .browser, device: settings?.device, port: settings?.port ?? WebExportServer.defaultPort,
                  lan: settings?.lan ?? false)
    }

    /// Whether the server listens on every interface.
    public var listensOnNetwork: Bool { lan || open == .network }
}

/// A served export and where it was opened. `stop` stops the server (and the device's port
/// forwarding).
public final class WebRunSession: @unchecked Sendable {
    public let server: WebExportServer
    public let options: WebRunOptions
    /// Where it was opened: "this computer's browser", the device's title, "the local network".
    public let place: String
    /// `open: android`: the device.
    public let device: AndroidDevice?
    /// The URL opened (`server.localURL`), then the local network's, when it listens there.
    public var urls: [String] { server.urls }

    init(server: WebExportServer, options: WebRunOptions, place: String, device: AndroidDevice?) {
        self.server = server
        self.options = options
        self.place = place
        self.device = device
    }

    public var isRunning: Bool { server.isRunning }

    public func stop() {
        guard server.isRunning else { return }
        server.stop()
        if let device { WebRun.removeReverse(port: server.port, on: device) }
    }
}

public enum WebRun {
    /// Serves `site` (an export's folder, with index.html) and opens it as `options` says;
    /// `progress` gets the URLs and what happened. The server runs until the session is stopped.
    public static func start(site: URL, options: WebRunOptions, progress: (String) -> Void) throws -> WebRunSession {
        guard FileManager.default.fileExists(atPath: site.appendingPathComponent("index.html").path) else {
            throw GameExportError.webServer("\(site.path) isn't a web export (no index.html)")
        }
        let server = try WebExportServer.start(root: site, port: options.port, lan: options.listensOnNetwork)
        if Int(server.port) != options.port, options.port != 0 {
            progress("Port \(options.port) is taken: serving on \(server.port)")
        }
        progress("Serving \(site.path) at \(server.localURL)")
        do {
            switch options.open {
            case .browser:
                try openInBrowser(server.localURL)
                progress("Opened \(server.localURL) in this computer's browser")
                for line in networkLines(server.networkURLs) { progress(line) }
                return WebRunSession(server: server, options: options, place: "this computer's browser", device: nil)
            case .android:
                let device = try openOnAndroid(port: server.port, wanted: options.device, progress: progress)
                for line in networkLines(server.networkURLs) { progress(line) }
                return WebRunSession(server: server, options: options, place: device.title, device: device)
            case .network:
                for line in networkLines(server.networkURLs) { progress(line) }
                return WebRunSession(server: server, options: options, place: "the local network", device: nil)
            }
        } catch {
            server.stop()
            throw error
        }
    }

    /// The lines that give the local network's addresses, and why they use WebGL 2.
    public static func networkLines(_ urls: [String]) -> [String] {
        guard !urls.isEmpty else { return [] }
        return ["On the local network: \(urls.joined(separator: ", "))",
                "Pages opened from another device over plain HTTP aren't a secure context, so they use WebGL 2 (WebGPU needs "
                    + "localhost or HTTPS: open on Android over USB for WebGPU on a phone)"]
    }

    /// The command that opens `url` in the default browser on `platform`.
    public static func openCommand(for url: String, on platform: CookPlatform = .current) -> [String] {
        switch platform {
        case .macos: ["open", url]
        case .windows: ["cmd", "/c", "start", "", url]
        default: ["xdg-open", url]
        }
    }

    /// Opens `url` in this computer's default browser.
    public static func openInBrowser(_ url: String) throws {
        #if os(macOS) || os(Linux) || os(Windows)
        let opened = GameModuleBuilder.run(openCommand(for: url), in: URL(fileURLWithPath: NSTemporaryDirectory()))
        guard opened.succeeded else {
            throw GameExportError.webServer("Couldn't open \(url) in the browser (\(openCommand(for: url).first ?? "")): \(opened.output.suffix(300))")
        }
        #else
        throw GameExportError.webServer("Can't open a browser on this platform: open \(url)")
        #endif
    }

    /// adb's arguments that make the device's localhost:`port` the computer's.
    public static func reverseArguments(port: UInt16, serial: String) -> [String] {
        ["-s", serial, "reverse", "tcp:\(port)", "tcp:\(port)"]
    }

    /// adb's arguments that open `url` in the device's browser.
    public static func viewArguments(url: String, serial: String) -> [String] {
        ["-s", serial, "shell", "am", "start", "-a", "android.intent.action.VIEW", "-d", url]
    }

    /// Forwards the device's localhost:`port` to this computer's and opens http://localhost:`port`/
    /// in its browser, on the device `wanted` (an adb serial), else the only connected one.
    /// Returns the device.
    public static func openOnAndroid(port: UInt16, wanted: String?, toolchain: AndroidToolchain = .find(),
                                     progress: (String) -> Void) throws -> AndroidDevice {
        guard let adb = toolchain.adb, FileManager.default.isExecutableFile(atPath: adb.path) else {
            throw GameExportError.webServer("Opening on Android needs adb (the Android SDK's platform-tools): install Android Studio or "
                                            + "the command-line tools, then sdkmanager \"platform-tools\"; ANDROID_HOME names the SDK")
        }
        let devices = try AndroidDevices.devices(toolchain: toolchain)
        guard let device = try AndroidDevices.choose(devices, wanted: wanted, avd: nil) else {
            throw GameExportError.webServer("No Android device is connected: connect one with USB debugging on (adb devices lists it), "
                                            + "or open the game on the network instead")
        }
        let reversed = AndroidDevices.adb(reverseArguments(port: port, serial: device.serial), toolchain: toolchain)
        guard reversed.succeeded else {
            throw GameExportError.webServer("adb reverse on \(device.title) failed: \(reversed.output.suffix(300))")
        }
        AndroidDevices.prepare(device, toolchain: toolchain)
        let url = "http://localhost:\(port)/"
        let opened = AndroidDevices.adb(viewArguments(url: url, serial: device.serial), toolchain: toolchain)
        guard opened.succeeded, !opened.output.contains("Error") else {
            throw GameExportError.webServer("Opening \(url) on \(device.title) failed: \(opened.output.suffix(300))")
        }
        progress("Opened \(url) on \(device.title) (adb reverse tcp:\(port) forwards it to this computer; localhost is a secure "
                 + "context, so WebGPU works)")
        return device
    }

    /// Undoes `openOnAndroid`'s port forwarding.
    public static func removeReverse(port: UInt16, on device: AndroidDevice, toolchain: AndroidToolchain = .find()) {
        _ = AndroidDevices.adb(["-s", device.serial, "reverse", "--remove", "tcp:\(port)"], toolchain: toolchain)
    }
}
#endif
