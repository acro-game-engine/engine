#if !os(WASI)
import Foundation
import EngineAssets
import EngineCore

// The iOS export (`CookPlatform.ios`, docs/iOS.md "Exporting"): the game as an iPhone and iPad app,
// for the Simulator or for devices.
//
// ```
// <out>/<Name>.app/<Name>                     Engine + game module, one executable (arm64)
//                  Info.plist                 from build.mobile (identifier, name, version, orientation, status bar)
//                  <Name>.pack                the cooked assets (ASTC textures)
//                  Acro_EngineCore.bundle     shaders, fonts (and any other resource bundle the build made)
//                  Assets.car, AppIcon*.png   the icon (build.mobile.icon), compiled by actool
//                  embedded.mobileprovision   device builds: the provisioning profile
//                  _CodeSignature/            ad hoc (Simulator) or the identity's signature (device)
// <out>/<Name>.ipa                            device builds: Payload/<Name>.app zipped, for installing or uploading
// ```
//
// 1. **Build.** The same generated player package as the other platforms (its own copy in
//    `.build/game-export-ios[-simulator]/<Target>`, so the products never mix), built by Xcode's
//    Swift with `--triple arm64-apple-ios17.0[-simulator] --sdk <SDK>`. The engine's manifest has
//    the iOS conditions (`.when(platforms:)`), and its `main.swift` is the desktop one:
//    `GamePlayer.main(module:)` starts the UIKit app on iOS (GamePlayerIOS.swift).
// 2. **Build version.** SwiftPM links with the deployment target as the SDK version; iOS then
//    runs the app in compatibility mode (letterboxed). `vtool -set-build-version` records the SDK's
//    real version before signing.
// 3. **Bundle.** Flat, as iOS wants: the executable, Info.plist (with the UIScene manifest iOS 27
//    requires, `AcroSceneDelegate`), the resource bundles, the pack, the icon. The icon is
//    `build.mobile.icon` scaled to 1024 px (opaque) and compiled into an asset catalog by `actool`;
//    without actool, the classic PNG sizes and `CFBundleIcons`.
// 4. **Sign.** The Simulator takes an ad hoc signature. Devices need an identity from the
//    keychain and a provisioning profile for the bundle identifier (`IOSSigning`): the profile is
//    embedded and the entitlements come from it. A device build with `signs: false` stays unsigned
//    (to sign elsewhere). Then the .ipa.
// 5. **Run** (`IOSSimulator`, `IOSDevices`): `simctl boot / install / launch`, `devicectl device
//    install app / process launch`, done by the editor and `Editor --build-game --run`.

/// Where an iOS export runs.
public enum IOSExportTarget: String, Codable, Sendable, CaseIterable {
    /// The iOS Simulator on this Mac (arm64, signed ad hoc).
    case simulator
    /// iPhones and iPads (arm64, signed with an identity and a provisioning profile).
    case device

    public var title: String { self == .simulator ? "Simulator" : "Device" }
    /// The SDK `xcrun --sdk` names.
    public var sdkName: String { self == .simulator ? "iphonesimulator" : "iphoneos" }
    /// `swift build --triple`.
    public var triple: String { "arm64-apple-ios\(IOSToolchain.minimumOS)" + (self == .simulator ? "-simulator" : "") }
    /// `vtool -set-build-version`'s platform.
    var vtoolPlatform: String { self == .simulator ? "iossim" : "ios" }
    /// `CFBundleSupportedPlatforms`.
    var bundlePlatform: String { self == .simulator ? "iPhoneSimulator" : "iPhoneOS" }
}

/// The iOS-only part of an export (`GameExportOptions.ios`); the app's identity is
/// `GameExportOptions.mobileApp`.
public struct IOSExportOptions: Equatable, Sendable, Codable {
    public var target: IOSExportTarget
    /// `build.ios`, with `provisioningProfile` made absolute.
    public var signing: IOSBuildSettings
    /// Sign the app (always for the Simulator). False leaves a device app unsigned, to be signed elsewhere.
    public var signs: Bool
    /// Also write `<Name>.ipa`. Default: for device builds.
    public var makesIPA: Bool?

    public init(target: IOSExportTarget = .simulator, signing: IOSBuildSettings = IOSBuildSettings(), signs: Bool = true, makesIPA: Bool? = nil) {
        self.target = target
        self.signing = signing
        self.signs = signs
        self.makesIPA = makesIPA
    }

    var writesIPA: Bool { makesIPA ?? (target == .device) }
}

/// Xcode's tools for iOS: the SDKs (`xcrun --sdk iphoneos|iphonesimulator`), `actool`, `vtool`.
public struct IOSToolchain: Sendable, Equatable {
    /// The deployment target (`MinimumOSVersion`, the triple's version).
    public static let minimumOS = "17.0"

    public struct SDK: Sendable, Equatable {
        public var path: String
        public var version: String
    }

    public var simulatorSDK: SDK?
    public var deviceSDK: SDK?
    /// Why iOS apps can't be built here, or nil.
    public var problem: String?

    public func sdk(for target: IOSExportTarget) -> SDK? { target == .simulator ? simulatorSDK : deviceSDK }

    /// This machine's (looked up once per process: restart the editor after installing Xcode).
    public static func find() -> IOSToolchain { cached }
    private static let cached = probe()

    /// Asks `xcrun` for both SDKs.
    static func probe() -> IOSToolchain {
        #if os(macOS)
        func sdk(_ name: String) -> SDK? {
            let path = GameModuleBuilder.run(["xcrun", "--sdk", name, "--show-sdk-path"], in: URL(fileURLWithPath: "/"))
            let version = GameModuleBuilder.run(["xcrun", "--sdk", name, "--show-sdk-version"], in: URL(fileURLWithPath: "/"))
            guard path.succeeded, version.succeeded, let shown = GameExporter.lastAbsolutePath(in: path.output) else { return nil }
            let number = version.output.split(whereSeparator: \.isNewline).last.map { String($0).trimmingCharacters(in: .whitespaces) } ?? ""
            guard !number.isEmpty else { return nil }
            return SDK(path: shown, version: number)
        }
        return make(simulator: sdk("iphonesimulator"), device: sdk("iphoneos"), host: .macos)
        #else
        return make(simulator: nil, device: nil, host: .current)
        #endif
    }

    /// The toolchain from what `xcrun` found (nil: that SDK is missing) on a `host` machine.
    static func make(simulator: SDK?, device: SDK?, host: CookPlatform) -> IOSToolchain {
        var toolchain = IOSToolchain(simulatorSDK: simulator, deviceSDK: device, problem: nil)
        if host != .macos {
            toolchain.problem = "iOS apps are built on a Mac with Xcode; this is \(host.title)"
        } else if simulator == nil || device == nil {
            toolchain.problem = "iOS export needs Xcode with the iOS platform: install Xcode from the App Store, select it with "
                + "`sudo xcode-select -s /Applications/Xcode.app`, open it once and install iOS (Xcode › Settings › Components). "
                + "The Command Line Tools alone have no iOS SDK."
        }
        return toolchain
    }
}

extension GameExporter {
    /// The generated player package's folder suffix for an iOS export.
    var iosPackageSuffix: String { options.ios?.target == .device ? "-ios" : "-ios-simulator" }

    /// Cooked, built: lays out, signs and (devices) zips the app.
    func runIOS(cook: CookReport, start: Date, progress: (@Sendable (String) -> Void)?) throws -> GameExportReport {
        let ios = options.ios ?? IOSExportOptions()
        let app = options.mobileApp ?? MobileAppMetadata(identifier: MobileAppMetadata.defaultIdentifier(for: options.name),
                                                        displayName: options.name)
        let toolchain = IOSToolchain.find()
        guard let sdk = toolchain.sdk(for: ios.target) else { throw GameExportError.iosToolchain(toolchain.problem ?? "No iOS SDK") }
        let built = try buildNatively(progress: progress)

        let bundle = outputURL
        progress?("Writing \(bundle.path)")
        let laidOut = try Self.assembleIOSApp(at: bundle, name: options.name, built: built, pack: URL(fileURLWithPath: cook.packPath),
                                              regionPacks: (cook.regionPacks ?? []).map { URL(fileURLWithPath: $0.file) }, app: app,
                                              target: ios.target, sdkVersion: sdk.version, progress: progress)
        let executable = laidOut.executable, pack = laidOut.pack

        // Sign.
        let signing: String
        switch ios.target {
        case .simulator:
            let signed = GameModuleBuilder.run(["codesign", "--force", "--sign", "-", "--timestamp=none", bundle.path], in: options.output)
            guard signed.succeeded else { throw GameExportError.iosSigning("codesign (ad hoc) failed: \(signed.output)") }
            signing = "ad hoc (Simulator)"
        case .device where !ios.signs:
            signing = "unsigned"
            progress?("Left unsigned (sign it before installing: codesign with an identity, embedded.mobileprovision, entitlements)")
        case .device:
            do {
                let resolved = try IOSSigning.resolve(ios.signing, bundleID: app.identifier)
                progress?("Signing with \(resolved.identity.name) and the profile \"\(resolved.profile.name)\" (team \(resolved.profile.teamID))")
                try IOSSigning.sign(app: bundle, identity: resolved.identity, profile: resolved.profile, bundleID: app.identifier,
                                    work: options.output)
                signing = "\(resolved.identity.name), profile \"\(resolved.profile.name)\""
            } catch let error as GameExportError {
                guard case .iosSigning(let reason) = error else { throw error }
                throw GameExportError.iosSigning("\(reason)\nThe unsigned app is at \(bundle.path) (--no-sign / signs: false makes one on purpose).")
            }
        }

        var ipa: URL?
        if ios.writesIPA {
            let file = options.output.appendingPathComponent("\(options.name).ipa")
            try Self.writeIPA(app: bundle, to: file, work: options.output.appendingPathComponent(".\(options.name)-ipa", isDirectory: true))
            progress?("Wrote \(file.lastPathComponent)")
            ipa = file
        }

        var report = GameExportReport(outputPath: bundle.path, executablePath: executable.path, packPath: pack.path, cook: cook,
                                      buildSeconds: built.seconds, totalSeconds: 0, executableBytes: Self.size(of: executable),
                                      totalBytes: Self.size(of: bundle), linking: "static")
        report.cook.packPath = pack.path
        report.engineCache = engineCacheState
        report.compiledModules = built.compiledModules
        report.bundleIdentifier = app.identifier
        report.signing = signing
        report.ipaPath = ipa?.path
        report.iosTarget = ios.target
        report.totalSeconds = Date().timeIntervalSince(start)
        progress?(report.summary)
        return report
    }

    /// Lays out the flat app folder at `bundle` (replacing it): the executable named `name` (its SDK
    /// version set), the resource bundles, the pack and region packs (moved in), Info.plist, PkgInfo
    /// and the icon. Unsigned.
    static func assembleIOSApp(at bundle: URL, name: String, built: BuiltPlayer, pack: URL, regionPacks: [URL], app: MobileAppMetadata,
                               target: IOSExportTarget, sdkVersion: String,
                               progress: (@Sendable (String) -> Void)?) throws -> (executable: URL, pack: URL) {
        let fm = FileManager.default
        let output = bundle.deletingLastPathComponent()
        try? fm.removeItem(at: bundle)
        try fm.createDirectory(at: bundle, withIntermediateDirectories: true)
        let executable = bundle.appendingPathComponent(name)
        try fm.copyItem(at: built.executable, to: executable)
        // SwiftPM records the deployment target as the SDK version: without the real one iOS runs
        // the app in compatibility mode, letterboxed.
        let vtool = GameModuleBuilder.run(["xcrun", "vtool", "-set-build-version", target.vtoolPlatform, IOSToolchain.minimumOS,
                                           sdkVersion, "-replace", "-output", executable.path, executable.path], in: output)
        if !vtool.succeeded { progress?("Warning: couldn't set the SDK version (vtool): \(vtool.output.suffix(300))") }
        for resourceBundle in built.bundles {
            try fm.copyItem(at: resourceBundle, to: bundle.appendingPathComponent(resourceBundle.lastPathComponent))
        }
        let packed = bundle.appendingPathComponent("\(name).pack")
        try fm.moveItem(at: pack, to: packed)
        for region in regionPacks { try fm.moveItem(at: region, to: bundle.appendingPathComponent(region.lastPathComponent)) }

        var info = iosInfoPlist(app: app, executable: name, target: target, sdkVersion: sdkVersion)
        if let icon = app.icon {
            let keys = try writeIOSIcon(source: icon, into: bundle, target: target,
                                        work: output.appendingPathComponent(".\(name)-icon", isDirectory: true), progress: progress)
            for (key, value) in keys { info[key] = value }
        }
        try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0).write(to: bundle.appendingPathComponent("Info.plist"))
        try Data("APPL????".utf8).write(to: bundle.appendingPathComponent("PkgInfo"))
        return (executable, packed)
    }

    /// The app's Info.plist (see the notes at the top).
    public static func iosInfoPlist(app: MobileAppMetadata, executable: String, target: IOSExportTarget, sdkVersion: String) -> [String: Any] {
        let landscape = ["UIInterfaceOrientationLandscapeLeft", "UIInterfaceOrientationLandscapeRight"]
        let phone: [String], pad: [String]
        switch app.orientation {
        case .landscape: (phone, pad) = (landscape, landscape)
        case .portrait: (phone, pad) = (["UIInterfaceOrientationPortrait"], ["UIInterfaceOrientationPortrait", "UIInterfaceOrientationPortraitUpsideDown"])
        case .both:
            (phone, pad) = (["UIInterfaceOrientationPortrait"] + landscape,
                            ["UIInterfaceOrientationPortrait", "UIInterfaceOrientationPortraitUpsideDown"] + landscape)
        }
        return [
            "CFBundleDevelopmentRegion": "en",
            "CFBundleExecutable": executable,
            "CFBundleIdentifier": app.identifier,
            "CFBundleInfoDictionaryVersion": "6.0",
            "CFBundleName": String(app.displayName.prefix(15)),
            "CFBundleDisplayName": app.displayName,
            "CFBundlePackageType": "APPL",
            "CFBundleShortVersionString": app.version,
            "CFBundleVersion": app.buildNumber,
            "CFBundleSupportedPlatforms": [target.bundlePlatform],
            "DTPlatformName": target.sdkName,
            "DTPlatformVersion": sdkVersion,
            "DTSDKName": target.sdkName + sdkVersion,
            "LSRequiresIPhoneOS": true,
            "MinimumOSVersion": IOSToolchain.minimumOS,
            "UIDeviceFamily": [1, 2],
            "UIRequiredDeviceCapabilities": ["arm64", "metal"],
            // Without a launch screen iOS letterboxes the app.
            "UILaunchScreen": [String: Any](),
            "UIRequiresFullScreen": true,
            // Read by the engine's view controller too (UIKitWindow.swift).
            "UIStatusBarHidden": !app.showsStatusBar,
            // 120 Hz on ProMotion displays.
            "CADisableMinimumFrameDurationOnPhone": true,
            "UISupportedInterfaceOrientations": phone,
            "UISupportedInterfaceOrientations~ipad": pad,
            // iOS 27 requires the scene life cycle; the engine's scene delegate makes the window.
            "UIApplicationSceneManifest": [
                "UIApplicationSupportsMultipleScenes": false,
                "UISceneConfigurations": [
                    "UIWindowSceneSessionRoleApplication": [[
                        "UISceneConfigurationName": "Default",
                        "UISceneDelegateClassName": "AcroSceneDelegate",
                    ] as [String: Any]],
                ],
            ] as [String: Any],
        ]
    }

    /// The PNGs and Info.plist keys of the icon without an asset catalog: each size iOS 17 asks
    /// for (pixels), and `CFBundleIcons` / `CFBundleIcons~ipad` naming them.
    static let iosFallbackIconFiles: [(file: String, pixels: Int)] = [
        ("AppIcon60x60@2x.png", 120), ("AppIcon60x60@3x.png", 180),
        ("AppIcon76x76@2x~ipad.png", 152), ("AppIcon83.5x83.5@2x~ipad.png", 167),
    ]

    static var iosFallbackIconKeys: [String: Any] {
        [
            "CFBundleIcons": ["CFBundlePrimaryIcon": ["CFBundleIconFiles": ["AppIcon60x60"], "CFBundleIconName": "AppIcon"] as [String: Any]],
            "CFBundleIcons~ipad": ["CFBundlePrimaryIcon": ["CFBundleIconFiles": ["AppIcon60x60", "AppIcon76x76", "AppIcon83.5x83.5"],
                                                           "CFBundleIconName": "AppIcon"] as [String: Any]],
        ]
    }

    /// The `Contents.json` of a single-size (1024 px) iOS app icon set.
    static let iosAppIconSetContents = """
        {"images":[{"filename":"AppIcon.png","idiom":"universal","platform":"ios","size":"1024x1024"}],"info":{"author":"acro","version":1}}
        """

    /// Writes the icon into `bundle` and returns the Info.plist keys naming it: an asset catalog
    /// compiled by `actool` (Assets.car, what current iOS reads), else the PNG sizes.
    static func writeIOSIcon(source: URL, into bundle: URL, target: IOSExportTarget, work: URL,
                             progress: (@Sendable (String) -> Void)?) throws -> [String: Any] {
        let fm = FileManager.default
        let image = try MobileAppIcon.load(source)
        if image.width != image.height || image.width < 1024 {
            progress?("Note: the icon \(source.lastPathComponent) is \(image.width) x \(image.height); a square 1024 x 1024 PNG looks best")
        }
        try? fm.removeItem(at: work)
        defer { try? fm.removeItem(at: work) }
        let set = work.appendingPathComponent("Assets.xcassets/AppIcon.appiconset", isDirectory: true)
        try fm.createDirectory(at: set, withIntermediateDirectories: true)
        // App Store icons have no alpha: transparent parts become black.
        try MobileAppIcon.render(image, size: 1024, opaque: true).writePNG(to: set.appendingPathComponent("AppIcon.png"))
        try Data(iosAppIconSetContents.utf8).write(to: set.appendingPathComponent("Contents.json"))
        try Data(#"{"info":{"author":"acro","version":1}}"#.utf8).write(to: work.appendingPathComponent("Assets.xcassets/Contents.json"))
        let partial = work.appendingPathComponent("partial.plist")
        let actool = GameModuleBuilder.run(["xcrun", "actool", work.appendingPathComponent("Assets.xcassets").path, "--compile", bundle.path,
                                            "--platform", target.sdkName, "--minimum-deployment-target", IOSToolchain.minimumOS,
                                            "--app-icon", "AppIcon", "--target-device", "iphone", "--target-device", "ipad",
                                            "--output-partial-info-plist", partial.path, "--output-format", "human-readable-text",
                                            "--errors"], in: work)
        if actool.succeeded, let data = fm.contents(atPath: partial.path),
           let keys = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any], !keys.isEmpty {
            progress?("Icon: \(source.lastPathComponent) compiled into Assets.car (actool)")
            return keys
        }
        progress?("Icon: actool unavailable or failed, writing the PNG sizes instead\(actool.succeeded ? "" : ": \(actool.output.suffix(300))")")
        for (file, pixels) in iosFallbackIconFiles {
            try MobileAppIcon.render(image, size: pixels, opaque: true).writePNG(to: bundle.appendingPathComponent(file))
        }
        return iosFallbackIconKeys
    }

    /// Zips `app` as `Payload/<Name>.app` into `file` (an .ipa).
    static func writeIPA(app: URL, to file: URL, work: URL) throws {
        let fm = FileManager.default
        try? fm.removeItem(at: work)
        try? fm.removeItem(at: file)
        defer { try? fm.removeItem(at: work) }
        let payload = work.appendingPathComponent("Payload", isDirectory: true)
        try fm.createDirectory(at: payload, withIntermediateDirectories: true)
        // ditto keeps the symlinks, permissions and signature as they are.
        let copied = GameModuleBuilder.run(["ditto", app.path, payload.appendingPathComponent(app.lastPathComponent).path], in: work)
        guard copied.succeeded else { throw GameExportError.iosSigning("Couldn't copy the app into Payload/: \(copied.output)") }
        let zipped = GameModuleBuilder.run(["ditto", "-c", "-k", "--norsrc", "--noextattr", "--noacl", "--keepParent", "Payload", file.path], in: work)
        guard zipped.succeeded else { throw GameExportError.iosSigning("Couldn't write \(file.lastPathComponent): \(zipped.output)") }
    }
}

// MARK: - Signing

/// Code signing for iOS devices: the identity (a certificate with its private key in the
/// keychain) and the provisioning profile (which devices, which app, which team).
public enum IOSSigning {
    /// A code signing identity `security find-identity` lists.
    public struct Identity: Equatable, Sendable {
        /// The certificate's SHA-1 (what `codesign --sign` gets, unambiguous).
        public var hash: String
        /// "Apple Development: Jane Doe (XXXXXXXXXX)".
        public var name: String
    }

    /// A decoded provisioning profile.
    public struct Profile: Equatable, Sendable {
        public var url: URL
        public var name: String
        public var uuid: String
        public var teamID: String
        /// The app identifier without the team prefix: "com.example.game", "com.example.*" or "*".
        public var appIDPattern: String
        public var expiration: Date
        /// iOS, xrOS, ... (`Platform`).
        public var platforms: [String]
        /// The profile's entitlements as an XML property list.
        public var entitlements: Data
        /// Device UDIDs it may run on (development and ad hoc profiles); empty for App Store or enterprise ones.
        public var deviceCount: Int
    }

    public struct Resolved: Sendable {
        public var identity: Identity
        public var profile: Profile
    }

    /// Where Xcode keeps provisioning profiles (Xcode 16 and later, then older Xcodes).
    public static func profileFolders(home: String = NSHomeDirectory()) -> [URL] {
        ["Library/Developer/Xcode/UserData/Provisioning Profiles", "Library/MobileDevice/Provisioning Profiles"].map {
            URL(fileURLWithPath: home, isDirectory: true).appendingPathComponent($0, isDirectory: true)
        }
    }

    /// The identities in `security find-identity -v -p codesigning` output.
    public static func identities(inFindIdentityOutput output: String) -> [Identity] {
        output.split(whereSeparator: \.isNewline).compactMap { line in
            // `  1) 6699…A77 "Apple Development: Jane Doe (XXXXXXXXXX)"`
            let parts = line.trimmingCharacters(in: .whitespaces).split(separator: " ", maxSplits: 2)
            guard parts.count == 3, parts[0].hasSuffix(")"), parts[1].count == 40, parts[1].allSatisfy(\.isHexDigit),
                  parts[2].hasPrefix("\""), parts[2].hasSuffix("\""), parts[2].count >= 2 else { return nil }
            return Identity(hash: String(parts[1]), name: String(parts[2].dropFirst().dropLast()))
        }
    }

    /// The identity to sign with: the one `wanted` names (its SHA-1, its full name or part of
    /// it), else the first "Apple Development" (or older "iPhone Developer") one.
    public static func pickIdentity(_ identities: [Identity], wanted: String?) -> Identity? {
        if let wanted = wanted?.trimmingCharacters(in: .whitespaces), !wanted.isEmpty {
            return identities.first { $0.hash.caseInsensitiveCompare(wanted) == .orderedSame || $0.name == wanted }
                ?? identities.first { $0.name.localizedCaseInsensitiveContains(wanted) }
        }
        return identities.first { $0.name.hasPrefix("Apple Development:") } ?? identities.first { $0.name.hasPrefix("iPhone Developer:") }
    }

    /// A profile from its decoded property list (`security cms -D -i`), or nil when it isn't one.
    public static func profile(plist data: Data, url: URL) -> Profile? {
        guard let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
              let entitlements = plist["Entitlements"] as? [String: Any],
              let appID = entitlements["application-identifier"] as? String,
              let expiration = plist["ExpirationDate"] as? Date,
              let entitlementData = try? PropertyListSerialization.data(fromPropertyList: entitlements, format: .xml, options: 0) else {
            return nil
        }
        let team = (plist["TeamIdentifier"] as? [String])?.first ?? (entitlements["com.apple.developer.team-identifier"] as? String)
            ?? String(appID.prefix { $0 != "." })
        let pattern = appID.hasPrefix(team + ".") ? String(appID.dropFirst(team.count + 1)) : appID
        return Profile(url: url, name: plist["Name"] as? String ?? url.lastPathComponent, uuid: plist["UUID"] as? String ?? "",
                       teamID: team, appIDPattern: pattern, expiration: expiration, platforms: plist["Platform"] as? [String] ?? ["iOS"],
                       entitlements: entitlementData, deviceCount: (plist["ProvisionedDevices"] as? [String])?.count ?? 0)
    }

    /// Whether an app identifier pattern ("com.example.game", "com.example.*", "*") covers `bundleID`.
    public static func pattern(_ pattern: String, matches bundleID: String) -> Bool {
        if pattern == "*" { return true }
        if pattern.hasSuffix("*") { return bundleID.hasPrefix(String(pattern.dropLast())) }
        return pattern == bundleID
    }

    /// The best profile for `bundleID` (and `teamID`): unexpired, for iOS, an exact app ID before a
    /// wildcard, then the one that expires last.
    public static func pickProfile(_ profiles: [Profile], bundleID: String, teamID: String?, now: Date = Date()) -> Profile? {
        let team = teamID?.trimmingCharacters(in: .whitespaces).uppercased()
        return profiles.filter { profile in
            profile.expiration > now && profile.platforms.contains("iOS") && pattern(profile.appIDPattern, matches: bundleID)
                && (team?.isEmpty ?? true || profile.teamID.uppercased() == team)
        }.max { a, b in
            let exactA = !a.appIDPattern.hasSuffix("*"), exactB = !b.appIDPattern.hasSuffix("*")
            if exactA != exactB { return exactB }
            if a.appIDPattern.count != b.appIDPattern.count { return a.appIDPattern.count < b.appIDPattern.count }
            return a.expiration < b.expiration
        }
    }

    /// The entitlements to sign with: the profile's, with a wildcard app identifier made this app's
    /// and the keychain group limited to it.
    public static func entitlements(for profile: Profile, bundleID: String) throws -> Data {
        guard var dict = try PropertyListSerialization.propertyList(from: profile.entitlements, format: nil) as? [String: Any] else {
            throw GameExportError.iosSigning("The profile \(profile.name) has no entitlements")
        }
        let appID = "\(profile.teamID).\(bundleID)"
        dict["application-identifier"] = appID
        dict["com.apple.developer.team-identifier"] = profile.teamID
        if dict["keychain-access-groups"] != nil { dict["keychain-access-groups"] = [appID] }
        return try PropertyListSerialization.data(fromPropertyList: dict, format: .xml, options: 0)
    }

    /// Decodes a `.mobileprovision` (`security cms -D -i`).
    public static func loadProfile(_ url: URL) -> Profile? {
        let decoded = GameModuleBuilder.run(["security", "cms", "-D", "-i", url.path], in: url.deletingLastPathComponent())
        guard decoded.succeeded, let start = decoded.output.range(of: "<?xml"),
              let end = decoded.output.range(of: "</plist>", options: .backwards) else { return nil }
        return profile(plist: Data(decoded.output[start.lowerBound..<end.upperBound].utf8), url: url)
    }

    /// The installed profiles (`profileFolders`).
    public static func installedProfiles(home: String = NSHomeDirectory()) -> [Profile] {
        let fm = FileManager.default
        return profileFolders(home: home).flatMap { folder in
            ((try? fm.contentsOfDirectory(atPath: folder.path)) ?? []).sorted().filter { $0.hasSuffix(".mobileprovision") }
                .compactMap { loadProfile(folder.appendingPathComponent($0)) }
        }
    }

    /// The identity and profile for `bundleID` from `settings`, or an error saying what is missing
    /// and how to get it.
    public static func resolve(_ settings: IOSBuildSettings, bundleID: String) throws -> Resolved {
        let found = GameModuleBuilder.run(["security", "find-identity", "-v", "-p", "codesigning"], in: URL(fileURLWithPath: "/"))
        let identities = identities(inFindIdentityOutput: found.output)
        let profile: Profile
        if let path = settings.provisioningProfile, !path.isEmpty {
            let url = URL(fileURLWithPath: NSString(string: path).expandingTildeInPath)
            guard let loaded = loadProfile(url) else {
                throw GameExportError.iosSigning("build.ios.provisioningProfile \(url.path) isn't a provisioning profile security can decode")
            }
            guard pattern(loaded.appIDPattern, matches: bundleID) else {
                throw GameExportError.iosSigning("The profile \"\(loaded.name)\" is for \(loaded.teamID).\(loaded.appIDPattern), not \(bundleID): "
                                                 + "change build.mobile.identifier or pick its profile")
            }
            guard loaded.expiration > Date() else { throw GameExportError.iosSigning("The profile \"\(loaded.name)\" expired on \(loaded.expiration)") }
            profile = loaded
        } else {
            let installed = installedProfiles()
            guard let picked = pickProfile(installed, bundleID: bundleID, teamID: settings.teamID) else {
                throw GameExportError.iosSigning(missingProfileMessage(bundleID: bundleID, teamID: settings.teamID, installed: installed))
            }
            profile = picked
        }
        guard let identity = pickIdentity(identities, wanted: settings.signingIdentity) else {
            if let wanted = settings.signingIdentity, !wanted.isEmpty {
                throw GameExportError.iosSigning("No code signing identity \"\(wanted)\" in the keychain (`security find-identity -v -p codesigning` "
                                                 + "lists \(identities.isEmpty ? "none" : identities.map(\.name).joined(separator: ", ")))")
            }
            throw GameExportError.iosSigning("No Apple Development signing identity in the keychain: in Xcode › Settings › Accounts, add "
                                             + "your Apple ID, pick the team and Manage Certificates › + › Apple Development. Or set "
                                             + "build.ios.signingIdentity to one `security find-identity -v -p codesigning` lists.")
        }
        return Resolved(identity: identity, profile: profile)
    }

    /// What to do when no installed profile covers `bundleID`.
    static func missingProfileMessage(bundleID: String, teamID: String?, installed: [Profile]) -> String {
        let others = Set(installed.map { "\($0.teamID).\($0.appIDPattern)" }).sorted()
        let looked = profileFolders().map { $0.path.replacingOccurrences(of: NSHomeDirectory(), with: "~") }.joined(separator: " and ")
        var text = "Signing for a device needs a provisioning profile for \(bundleID)"
        if let teamID, !teamID.isEmpty { text += " in team \(teamID)" }
        text += ", and none was found in \(looked)"
        text += others.isEmpty ? " (there are none)." : " (those there are for \(others.joined(separator: ", ")))."
        if teamID?.isEmpty ?? true {
            text += " No team is set: set build.ios.teamID (Export Game › Team ID) to your Apple Developer team."
        }
        text += " To make a profile, create an iOS app in Xcode with the bundle identifier \(bundleID) (or set build.mobile.identifier "
            + "to one you have a profile for), choose your team under Signing & Capabilities and run it on the device once; "
            + "or download one from developer.apple.com and set build.ios.provisioningProfile."
        return text
    }

    /// Embeds the profile and signs `app` with `identity` and the profile's entitlements.
    public static func sign(app: URL, identity: Identity, profile: Profile, bundleID: String, work: URL) throws {
        let fm = FileManager.default
        let embedded = app.appendingPathComponent("embedded.mobileprovision")
        try? fm.removeItem(at: embedded)
        try fm.copyItem(at: profile.url, to: embedded)
        let file = work.appendingPathComponent(".\(app.deletingPathExtension().lastPathComponent).entitlements")
        try entitlements(for: profile, bundleID: bundleID).write(to: file)
        defer { try? fm.removeItem(at: file) }
        let signed = GameModuleBuilder.run(["codesign", "--force", "--sign", identity.hash, "--entitlements", file.path,
                                            "--generate-entitlement-der", "--timestamp=none", app.path], in: work)
        guard signed.succeeded else {
            throw GameExportError.iosSigning("codesign with \(identity.name) failed: \(signed.output.trimmingCharacters(in: .whitespacesAndNewlines))"
                                             + " (a locked keychain asks for its password in a dialog; `security unlock-keychain` in a terminal)")
        }
    }
}
#endif
