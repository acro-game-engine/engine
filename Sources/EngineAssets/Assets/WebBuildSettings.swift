// `Project.json`'s `build.web`: the Web export's defaults (GameExporterWeb.swift) and where Run
// opens it (WebRun.swift, docs/Web.md "Running from the editor").
//
// ```json
// "build": {
//   "web": {"renderer": "auto", "textureFamilies": ["bc", "astc"], "open": "android", "device": "ZD222WGPHX",
//           "port": 8080, "lan": false}
// }
// ```
//
// Explicit options (`game.build`'s arguments, `Editor --build-game` flags) win over these.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// The renderer a Web export's page starts with (`renderer` in player.json; Web/loader.js). A
/// `?renderer=` page option and the player's saved choice (`WebHost.setRenderer`) come first.
public enum WebRenderer: String, Sendable, Codable, CaseIterable {
    /// WebGPU when the browser has it (an adapter and a device come up), else WebGL 2.
    case auto
    case webgpu
    /// WebGL 2 even where WebGPU works (no compute: particles simulate on the CPU, without depth-buffer collisions).
    case webgl2

    public var title: String {
        switch self {
        case .auto: "Auto (WebGPU, else WebGL 2)"
        case .webgpu: "WebGPU"
        case .webgl2: "WebGL 2"
        }
    }
}

/// Where Run opens a served Web export.
public enum WebOpenTarget: String, Sendable, Codable, CaseIterable {
    /// This computer's default browser, at http://localhost:<port>/.
    case browser
    /// Chrome (the default browser) on a USB-connected Android device: `adb reverse` makes the
    /// computer's port the phone's localhost, a secure context, so WebGPU works there.
    case android
    /// Nothing is opened: the server listens on the local network and prints its addresses, to
    /// open on any device on the same network. Plain HTTP from another address isn't a secure
    /// context, so pages opened that way use WebGL 2.
    case network

    public var title: String {
        switch self {
        case .browser: "This computer's browser"
        case .android: "An Android device (USB)"
        case .network: "Other devices on the network (WebGL 2)"
        }
    }
}

/// `build.web`: the Web export's renderer and texture packs, and how Run serves and opens it.
/// Every field is optional.
public struct WebBuildSettings: Equatable, Sendable, Codable {
    /// The renderer the page starts with. Default: auto (WebGPU, else WebGL 2).
    public var renderer: WebRenderer?
    /// The texture families to ship a pack of (the page downloads the one the GPU samples).
    /// Default: every family (BC and ASTC).
    public var textureFamilies: [TextureFamily]?
    /// Where Run opens the export. Default: this computer's browser.
    public var open: WebOpenTarget?
    /// `open: android`: the device's `adb devices` serial. Default: the only one connected.
    public var device: String?
    /// The local server's port. Default 8080; when it is taken, the next free one.
    public var port: Int?
    /// Listen on the local network too (not just this computer), so other devices can open the
    /// game. Default: off; `open: network` turns it on.
    public var lan: Bool?

    public init(renderer: WebRenderer? = nil, textureFamilies: [TextureFamily]? = nil, open: WebOpenTarget? = nil,
                device: String? = nil, port: Int? = nil, lan: Bool? = nil) {
        self.renderer = renderer
        self.textureFamilies = textureFamilies
        self.open = open
        self.device = device
        self.port = port
        self.lan = lan
    }
}
