#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// What kind of device the game runs on, for choices that follow the device rather than the
/// operating system: phone-sized UI, touch controls, lighter rendering.
///
/// Native builds know at compile time: iOS and Android are phones (tablets included), every other
/// platform isn't. In a browser the page decides when it starts (Web/loader.js, `acro.isPhone`):
/// a phone or tablet browser (`navigator.userAgentData.mobile`, else a coarse primary pointer and
/// a touch screen) runs with `ENGINE_DEVICE=phone`, and `?env=ENGINE_DEVICE=desktop` (or `phone`)
/// overrides it.
public enum PlatformTraits {
    /// A phone or tablet: iOS, Android, or a browser on one. The engine's phone defaults
    /// (`EngineConfig.defaultQuality`, `GameSettings.defaultQuality`, ...) follow it.
    public static var isPhone: Bool { phone }

    /// Whether the main input is a touch screen. The same devices as `isPhone` (a desktop browser
    /// on a touch laptop still has a mouse, and reports its touches as touches anyway).
    public static var isTouchDevice: Bool { phone }

    #if os(iOS) || os(Android)
    private static let phone = true
    #elseif os(WASI)
    private static let phone = device(ProcessInfo.processInfo.environment["ENGINE_DEVICE"]) ?? false
    #else
    private static let phone = false
    #endif

    /// `ENGINE_DEVICE`'s value as a phone (true) or desktop (false); nil when it says neither.
    package static func device(_ value: String?) -> Bool? {
        switch value?.lowercased() {
        case "phone"?, "mobile"?, "tablet"?: true
        case "desktop"?: false
        default: nil
        }
    }
}
