// `Project.json`'s `build.mobile` and `build.ios`: what a phone or tablet app is called and how it
// presents itself (shared by every mobile platform: the iOS export now, Android's later), and the
// iOS export's signing. `GameExporter` resolves them (`MobileAppMetadata`, GameExporterMobile.swift).
//
// ```json
// "build": {
//   "mobile": {"identifier": "com.example.mygame", "displayName": "My Game", "version": "1.2", "buildNumber": "7",
//              "orientation": "landscape", "icon": "Assets/UI/icon.png", "showsStatusBar": false},
//   "ios": {"teamID": "AB12CD34EF", "signingIdentity": "Apple Development: …", "provisioningProfile": "…/My.mobileprovision",
//           "simulator": "iPhone 17"}
// }
// ```
//
// Nothing here is secret: certificates and their private keys stay in the keychain, and a
// provisioning profile is a public document.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// `build.mobile`: the app's identity on phones and tablets. Every field is optional; the
/// export fills in defaults (`MobileAppMetadata.resolve`).
public struct MobileAppSettings: Equatable, Sendable, Codable {
    /// The bundle identifier (iOS) / application id (Android), reverse-DNS: "com.example.mygame".
    /// Default: "dev.acro." + the app's name in lowercase letters and digits.
    public var identifier: String?
    /// The name under the icon. Default: the app's name.
    public var displayName: String?
    /// The version players see ("1.2"; `CFBundleShortVersionString`). Default "1.0".
    public var version: String?
    /// The build number, increased for every upload ("7"; `CFBundleVersion`). Default "1".
    public var buildNumber: String?
    /// Which way the game is held. Default: landscape.
    public var orientation: MobileOrientation?
    /// A square PNG (1024 x 1024 is best), relative to the project folder or `Assets/`: the
    /// export makes every icon size from it. None: the platform's blank icon.
    public var icon: String?
    /// Show the status bar (clock, battery) over the game. Default: hidden.
    public var showsStatusBar: Bool?

    public init(identifier: String? = nil, displayName: String? = nil, version: String? = nil, buildNumber: String? = nil,
                orientation: MobileOrientation? = nil, icon: String? = nil, showsStatusBar: Bool? = nil) {
        self.identifier = identifier
        self.displayName = displayName
        self.version = version
        self.buildNumber = buildNumber
        self.orientation = orientation
        self.icon = icon
        self.showsStatusBar = showsStatusBar
    }
}

/// The orientations a mobile app supports.
public enum MobileOrientation: String, Codable, Sendable, CaseIterable {
    /// Held sideways, either way up.
    case landscape
    /// Held upright (and upside down on iPad).
    case portrait
    /// Any way; the game follows the device.
    case both

    public var title: String {
        switch self {
        case .landscape: "Landscape"
        case .portrait: "Portrait"
        case .both: "Both"
        }
    }
}

/// `build.ios`: signing for devices, and the Simulator `Run` uses. Simulator builds need none of
/// the signing fields (they are signed ad hoc).
public struct IOSBuildSettings: Equatable, Sendable, Codable {
    /// The Apple Developer team ID (ten characters, "AB12CD34EF"): picks the provisioning profile
    /// when several match. Default: the team of the profile found for the bundle identifier.
    public var teamID: String?
    /// The code signing identity, as `security find-identity -v -p codesigning` lists it (its name,
    /// "Apple Development: Jane Doe (XXXXXXXXXX)", or its SHA-1). Default: the first
    /// "Apple Development" identity in the keychain ("Apple Distribution" for App Store builds is
    /// picked by naming it).
    public var signingIdentity: String?
    /// The provisioning profile (`.mobileprovision`), absolute or relative to the project folder.
    /// Default: the newest valid profile for the bundle identifier (and team) in
    /// `~/Library/Developer/Xcode/UserData/Provisioning Profiles` or
    /// `~/Library/MobileDevice/Provisioning Profiles`, where Xcode keeps them.
    public var provisioningProfile: String?
    /// The Simulator device to run in: a name ("iPhone 17") or UDID. Default: an iPhone of the
    /// newest installed iOS runtime.
    public var simulator: String?
    /// The connected device to run on: a name, UDID or identifier `xcrun devicectl list devices`
    /// shows. Default: the only connected one.
    public var device: String?

    public init(teamID: String? = nil, signingIdentity: String? = nil, provisioningProfile: String? = nil,
                simulator: String? = nil, device: String? = nil) {
        self.teamID = teamID
        self.signingIdentity = signingIdentity
        self.provisioningProfile = provisioningProfile
        self.simulator = simulator
        self.device = device
    }
}
