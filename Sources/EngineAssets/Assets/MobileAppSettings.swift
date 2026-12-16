// `Project.json`'s `build.mobile`, `build.ios` and `build.android`: what a phone or tablet app is
// called and how it presents itself (shared by every mobile platform: the iOS and Android exports),
// and each platform's signing and packaging. `GameExporter` resolves them (`MobileAppMetadata`,
// GameExporterMobile.swift).
//
// ```json
// "build": {
//   "mobile": {"identifier": "com.example.mygame", "displayName": "My Game", "version": "1.2", "buildNumber": "7",
//              "orientation": "landscape", "icon": "Assets/UI/icon.png", "showsStatusBar": false},
//   "ios": {"teamID": "AB12CD34EF", "signingIdentity": "Apple Development: …", "provisioningProfile": "…/My.mobileprovision",
//           "simulator": "iPhone 17"},
//   "android": {"keystore": "../keys/release.jks", "keyAlias": "upload", "minSdk": 28, "targetSdk": 36, "format": "aab",
//               "device": "emulator-5554", "avd": "acro_phone"}
// }
// ```
//
// Nothing here is secret: certificates and their private keys stay in the keychain, a
// provisioning profile is a public document, and an Android keystore's passwords come from
// environment variables or the macOS keychain (`AndroidBuildSettings`), never from Project.json.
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

/// What an Android export writes (`build.android.format`).
public enum AndroidPackageFormat: String, Codable, Sendable, CaseIterable {
    /// An APK: installs with `adb install`, or from a file on the device.
    case apk
    /// An Android App Bundle (.aab): what Google Play takes. Needs bundletool.
    case aab
    /// Both.
    case both

    public var title: String {
        switch self {
        case .apk: "APK"
        case .aab: "App Bundle (AAB)"
        case .both: "APK and AAB"
        }
    }

    public var writesAPK: Bool { self != .aab }
    public var writesAAB: Bool { self != .apk }
}

/// `build.android`: the Android export's signing, SDK levels and package format, and where `Run`
/// installs it. Every field is optional.
///
/// Release builds are signed with `keystore` (a Java keystore, `.jks` or `.keystore`) and
/// `keyAlias`. Its passwords are never stored here: the export reads the keystore's from the
/// environment variable `keystorePasswordVariable` (default `ACRO_ANDROID_KEYSTORE_PASSWORD`), else
/// from the macOS keychain (a generic password with the service `acro.android.keystore` and the
/// alias as the account: `security add-generic-password -s acro.android.keystore -a <alias> -w`).
/// The key's password comes from `keyPasswordVariable` (default `ACRO_ANDROID_KEY_PASSWORD`), else
/// the keychain's `acro.android.key` entry, else it is the keystore's. Debug builds are signed with
/// the SDK's debug keystore (`~/.android/debug.keystore`, made when missing).
public struct AndroidBuildSettings: Equatable, Sendable, Codable {
    /// The release keystore, absolute or relative to the project folder. None: release builds are
    /// signed with the debug keystore (installable for testing; Play rejects it).
    public var keystore: String?
    /// The key in the keystore. Default: the keystore's only (first) key.
    public var keyAlias: String?
    /// The environment variable with the keystore's password. Default `ACRO_ANDROID_KEYSTORE_PASSWORD`.
    public var keystorePasswordVariable: String?
    /// The environment variable with the key's password. Default `ACRO_ANDROID_KEY_PASSWORD`.
    public var keyPasswordVariable: String?
    /// `minSdkVersion`. Default 28 (Android 9), the lowest the engine runs on.
    public var minSdk: Int?
    /// `targetSdkVersion`. Default: the newest platform installed in the Android SDK (Play wants a recent one).
    public var targetSdk: Int?
    /// `android:versionCode`. Default: from `build.mobile.buildNumber` (`AndroidManifest.versionCode`).
    public var versionCode: Int?
    /// APK, AAB or both. Default: APK.
    public var format: AndroidPackageFormat?
    /// The device or emulator `Run` installs on: an `adb devices` serial ("emulator-5554",
    /// "R5CT…"). Default: the only one connected.
    public var device: String?
    /// The emulator (AVD) to start when no device is connected. Default: the first `emulator -list-avds` shows.
    public var avd: String?

    public init(keystore: String? = nil, keyAlias: String? = nil, keystorePasswordVariable: String? = nil,
                keyPasswordVariable: String? = nil, minSdk: Int? = nil, targetSdk: Int? = nil, versionCode: Int? = nil,
                format: AndroidPackageFormat? = nil, device: String? = nil, avd: String? = nil) {
        self.keystore = keystore
        self.keyAlias = keyAlias
        self.keystorePasswordVariable = keystorePasswordVariable
        self.keyPasswordVariable = keyPasswordVariable
        self.minSdk = minSdk
        self.targetSdk = targetSdk
        self.versionCode = versionCode
        self.format = format
        self.device = device
        self.avd = avd
    }
}
