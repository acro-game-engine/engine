import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore

// The iOS export (GameExporterIOS.swift, docs/iOS.md "Exporting"): CookPlatform.ios, the app's
// identity from build.mobile, Info.plist, the app bundle's layout, the icon, signing settings
// (identities, provisioning profiles, entitlements), the Simulator and device lists. Nothing here
// builds the engine for iOS: the end-to-end export is `Editor --build-game --platform ios --run`.

private func iosExportFolder() throws -> URL {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("IOSExportTests-\(UUID().uuidString)", isDirectory: true)
    try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
    return url
}

@Suite struct IOSExportTests {
    @Test func cookPlatformIOSRoundTripsAndCooksASTC() throws {
        #expect(CookPlatform(rawValue: "ios") == .ios && CookPlatform.ios.title == "iOS" && CookPlatform.ios.isMobile)
        #expect(CookPlatform.ios.defaultTextureFamily == .astc && CookPlatform.ios.defaultTextureFamilies == [.astc])
        #expect(CookTarget(platform: .ios).textureFamily == .astc)
        let data = try JSONEncoder().encode(CookTarget(platform: .ios))
        #expect(String(decoding: data, as: UTF8.self).contains("\"ios\""))
        #expect(try JSONDecoder().decode(CookTarget.self, from: data) == CookTarget(platform: .ios))
        // Older platforms decode as before.
        #expect(try JSONDecoder().decode(CookPlatform.self, from: Data("\"macos\"".utf8)) == .macos)
        #expect(!CookPlatform.macos.isMobile && !CookPlatform.web.isMobile)
        // Memory budgets accept it.
        #expect(MemoryBudgetSettings(budgets: ["ios": ["gpu": 512]]).validationError() == nil)
    }

    @Test func buildSettingsDecodeMobileAndIOS() throws {
        let json = """
            {"scenes": ["Scenes/Main.scene"], "mobile": {"identifier": "com.example.game", "displayName": "My Game", "version": "1.2",
             "buildNumber": "7", "orientation": "portrait", "icon": "icon.png", "showsStatusBar": true},
             "ios": {"teamID": "AB12CD34EF", "signingIdentity": "Apple Development: X", "provisioningProfile": "p.mobileprovision",
                     "simulator": "iPhone 17"}}
            """
        let build = try JSONDecoder().decode(GameBuildSettings.self, from: Data(json.utf8))
        #expect(build.mobile?.identifier == "com.example.game" && build.mobile?.orientation == .portrait && build.mobile?.showsStatusBar == true)
        #expect(build.ios?.teamID == "AB12CD34EF" && build.ios?.simulator == "iPhone 17")
        let again = try JSONDecoder().decode(GameBuildSettings.self, from: JSONEncoder().encode(build))
        #expect(again == build)
        // Without them, as before.
        #expect(try JSONDecoder().decode(GameBuildSettings.self, from: Data("{}".utf8)) == GameBuildSettings())
    }

    @Test func mobileMetadataDefaultsAndChecks() throws {
        let root = try iosExportFolder()
        defer { try? FileManager.default.removeItem(at: root) }
        let defaults = try MobileAppMetadata.resolve(nil, name: "Sample Game!", projectRoot: root)
        #expect(defaults == MobileAppMetadata(identifier: "dev.acro.samplegame", displayName: "Sample Game!", version: "1.0",
                                              buildNumber: "1", orientation: .landscape, icon: nil, showsStatusBar: false))
        #expect(MobileAppMetadata.defaultIdentifier(for: "3D Racer") == "dev.acro.game3dracer")
        #expect(MobileAppMetadata.defaultIdentifier(for: "!!") == "dev.acro.game")
        #expect(MobileAppMetadata.identifierProblem("com.example.my-game") == nil)
        for bad in ["game", "com..game", "com.example.my_game", "com.exämple.game", ".com.game"] {
            #expect(MobileAppMetadata.identifierProblem(bad) != nil, "\(bad)")
        }
        #expect(throws: GameExportError.self) { try MobileAppMetadata.resolve(MobileAppSettings(identifier: "nope"), name: "G", projectRoot: root) }
        #expect(throws: GameExportError.self) { try MobileAppMetadata.resolve(MobileAppSettings(version: "1.x"), name: "G", projectRoot: root) }
        #expect(throws: GameExportError.self) { try MobileAppMetadata.resolve(MobileAppSettings(icon: "missing.png"), name: "G", projectRoot: root) }
        // The icon: relative to the project, else to Assets/.
        try FileManager.default.createDirectory(at: root.appendingPathComponent("Assets/UI"), withIntermediateDirectories: true)
        try Image(width: 4, height: 4, pixels: [UInt8](repeating: 255, count: 64)).writePNG(to: root.appendingPathComponent("Assets/UI/icon.png"))
        let app = try MobileAppMetadata.resolve(MobileAppSettings(identifier: " com.example.game ", displayName: "Game", version: "2.1.3",
                                                                  buildNumber: "42", orientation: .both, icon: "UI/icon.png"),
                                                name: "G", projectRoot: root)
        #expect(app.identifier == "com.example.game" && app.version == "2.1.3" && app.buildNumber == "42" && app.orientation == .both)
        #expect(app.icon?.lastPathComponent == "icon.png")
    }

    @Test func infoPlistHasTheSceneManifestAndOrientations() throws {
        var app = MobileAppMetadata(identifier: "com.example.game", displayName: "A Very Long Game Name", version: "1.2", buildNumber: "7")
        let info = GameExporter.iosInfoPlist(app: app, executable: "Game", target: .simulator, sdkVersion: "27.3")
        #expect(info["CFBundleIdentifier"] as? String == "com.example.game" && info["CFBundleExecutable"] as? String == "Game")
        #expect(info["CFBundleShortVersionString"] as? String == "1.2" && info["CFBundleVersion"] as? String == "7")
        #expect(info["CFBundleDisplayName"] as? String == "A Very Long Game Name" && (info["CFBundleName"] as? String)?.count == 15)
        #expect(info["CFBundleSupportedPlatforms"] as? [String] == ["iPhoneSimulator"] && info["DTSDKName"] as? String == "iphonesimulator27.3")
        #expect(info["MinimumOSVersion"] as? String == "17.0" && info["UIDeviceFamily"] as? [Int] == [1, 2])
        #expect(info["UIRequiredDeviceCapabilities"] as? [String] == ["arm64", "metal"])
        #expect(info["UILaunchScreen"] is [String: Any] && info["UIRequiresFullScreen"] as? Bool == true)
        #expect(info["UIStatusBarHidden"] as? Bool == true && info["CADisableMinimumFrameDurationOnPhone"] as? Bool == true)
        #expect(info["UISupportedInterfaceOrientations"] as? [String] == ["UIInterfaceOrientationLandscapeLeft", "UIInterfaceOrientationLandscapeRight"])
        let scenes = (info["UIApplicationSceneManifest"] as? [String: Any])?["UISceneConfigurations"] as? [String: Any]
        let role = scenes?["UIWindowSceneSessionRoleApplication"] as? [[String: Any]]
        #expect(role?.first?["UISceneDelegateClassName"] as? String == "AcroSceneDelegate")

        app.orientation = .portrait
        app.showsStatusBar = true
        let portrait = GameExporter.iosInfoPlist(app: app, executable: "Game", target: .device, sdkVersion: "27.3")
        #expect(portrait["UISupportedInterfaceOrientations"] as? [String] == ["UIInterfaceOrientationPortrait"])
        #expect((portrait["UISupportedInterfaceOrientations~ipad"] as? [String])?.contains("UIInterfaceOrientationPortraitUpsideDown") == true)
        #expect(portrait["UIStatusBarHidden"] as? Bool == false && portrait["CFBundleSupportedPlatforms"] as? [String] == ["iPhoneOS"])
        app.orientation = .both
        #expect((GameExporter.iosInfoPlist(app: app, executable: "G", target: .device, sdkVersion: "27.3")["UISupportedInterfaceOrientations"]
                 as? [String])?.count == 3)
        // It serializes as a valid property list.
        let data = try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
        #expect(try PropertyListSerialization.propertyList(from: data, format: nil) is [String: Any])
    }

    @MainActor @Test func exportOptionsAndOutputFolders() throws {
        #expect(GameExporter.outputFolderName(platform: .ios, architecture: .arm64, configuration: .release) == "ios-simulator")
        #expect(GameExporter.outputFolderName(platform: .ios, architecture: .arm64, configuration: .debug, iosTarget: .device) == "ios-device-debug")
        #expect(GameExporter.outputFolderName(platform: .macos, architecture: .arm64, configuration: .release) == "macos-arm64")
        #expect(IOSExportTarget.simulator.triple == "arm64-apple-ios17.0-simulator" && IOSExportTarget.device.triple == "arm64-apple-ios17.0")
        #expect(BuildArchitecture.x86_64.canBuild(for: .ios) == false)
        #expect(BuildArchitecture.arm64.canBuild(for: .ios) == (CookPlatform.current == .macos))
        #expect(GameExporter.unbuildableReason(platform: .ios, architecture: .x86_64, useDocker: false)?.contains("arm64") == true
                || CookPlatform.current != .macos)
        let game = try iosExportFolder()
        defer { try? FileManager.default.removeItem(at: game) }
        let sources = game.appendingPathComponent("Sources/IOSGame")
        try FileManager.default.createDirectory(at: sources, withIntermediateDirectories: true)
        try Data("import Engine\n@_cdecl(\"\(GameModuleABI.entryPoint)\") public func entry(_ m: UnsafeMutableRawPointer) -> Int32 { 1 }\n".utf8)
            .write(to: sources.appendingPathComponent("Game.swift"))
        let engine = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        var options = GameExportOptions(name: "G", gameTarget: "IOSGame", gamePackage: game, enginePackage: engine,
                                        output: game.appendingPathComponent("Out"),
                                        cook: CookOptions(scenes: ["a.scene"], target: CookTarget(platform: .ios)), architecture: .arm64)
        options.ios = IOSExportOptions(target: .device)
        let exporter = GameExporter(options: options, cookPlan: try AssetCooker.plan(
            database: AssetDatabase(project: try Project.create(at: game.appendingPathComponent("Project"))),
            options: CookOptions(scenes: [sources.appendingPathComponent("Game.swift").path])))
        #expect(exporter.outputURL == game.appendingPathComponent("Out/G.app", isDirectory: true))
        #expect(exporter.playerPackage.path.hasSuffix(".build/game-export-ios/IOSGame"))
        try exporter.writePlayerPackage()
        let manifest = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Package.swift"), encoding: .utf8)
        #expect(manifest.contains("platforms: [.macOS(.v14), .iOS(.v17)]"))
        let main = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Sources/Player/main.swift"), encoding: .utf8)
        #expect(main.contains("GamePlayer.main(module:"))
        #expect(exporter.buildEnvironment.isEmpty)
        var simulator = options
        simulator.ios?.target = .simulator
        #expect(GameExporter(options: simulator, cookPlan: exporter.cookPlan).playerPackage.path.hasSuffix(".build/game-export-ios-simulator/IOSGame"))
        #expect(exporter.buildFlags.contains("--triple") && exporter.buildFlags.contains("arm64-apple-ios17.0"))
        #expect(IOSExportOptions(target: .device).writesIPA && !IOSExportOptions(target: .simulator).writesIPA)
        #expect(IOSToolchain.make(simulator: nil, device: nil, host: .linux).problem?.contains("on a Mac") == true)
        #expect(IOSToolchain.make(simulator: nil, device: .init(path: "/x", version: "27.3"), host: .macos).problem?.contains("Xcode") == true)
        #expect(IOSToolchain.make(simulator: .init(path: "/s", version: "27.3"), device: .init(path: "/d", version: "27.3"), host: .macos).problem == nil)
    }

    /// The app folder from a built player: flat, with the pack, the resource bundles, Info.plist and the icon.
    @Test func appBundleLayout() throws {
        let folder = try iosExportFolder()
        defer { try? FileManager.default.removeItem(at: folder) }
        let fm = FileManager.default
        let bin = folder.appendingPathComponent("bin", isDirectory: true)
        try fm.createDirectory(at: bin.appendingPathComponent("Acro_EngineCore.bundle/Shaders"), withIntermediateDirectories: true)
        try Data("shader".utf8).write(to: bin.appendingPathComponent("Acro_EngineCore.bundle/Shaders/ui.metal"))
        try Data("not mach-o".utf8).write(to: bin.appendingPathComponent("GPlayer"))
        let pack = folder.appendingPathComponent("G.pack")
        try Data("SGEPACK".utf8).write(to: pack)
        let icon = folder.appendingPathComponent("icon.png")
        try Image(width: 8, height: 8, pixels: [UInt8](repeating: 128, count: 256)).writePNG(to: icon)
        let app = MobileAppMetadata(identifier: "com.example.g", displayName: "G", icon: icon)
        let bundle = folder.appendingPathComponent("out/G.app", isDirectory: true)
        let built = GameExporter.BuiltPlayer(executable: bin.appendingPathComponent("GPlayer"), bundles: [bin.appendingPathComponent("Acro_EngineCore.bundle")],
                                             libraries: nil, seconds: 0)
        let laidOut = try GameExporter.assembleIOSApp(at: bundle, name: "G", built: built, pack: pack, regionPacks: [], app: app,
                                                      target: .simulator, sdkVersion: "27.3", progress: nil)
        #expect(laidOut.executable == bundle.appendingPathComponent("G") && laidOut.pack == bundle.appendingPathComponent("G.pack"))
        for file in ["G", "G.pack", "Info.plist", "PkgInfo", "Acro_EngineCore.bundle/Shaders/ui.metal"] {
            #expect(fm.fileExists(atPath: bundle.appendingPathComponent(file).path), "\(file)")
        }
        let info = try #require(PropertyListSerialization.propertyList(from: Data(contentsOf: bundle.appendingPathComponent("Info.plist")),
                                                                       format: nil) as? [String: Any])
        #expect(info["CFBundleIdentifier"] as? String == "com.example.g")
        // The icon: Assets.car from actool where Xcode is, else the PNG sizes; Info.plist names it either way.
        #expect(info["CFBundleIcons"] != nil)
        let hasCatalog = fm.fileExists(atPath: bundle.appendingPathComponent("Assets.car").path)
        let hasPNGs = fm.fileExists(atPath: bundle.appendingPathComponent("AppIcon60x60@2x.png").path)
        #expect(hasCatalog || hasPNGs)
        #expect(!fm.fileExists(atPath: folder.appendingPathComponent("out/.G-icon").path))

        #if os(macOS)
        // The .ipa: Payload/G.app zipped.
        let ipa = folder.appendingPathComponent("out/G.ipa")
        try GameExporter.writeIPA(app: bundle, to: ipa, work: folder.appendingPathComponent("ipa-work"))
        let listing = GameModuleBuilder.run(["unzip", "-l", ipa.path], in: folder)
        #expect(listing.output.contains("Payload/G.app/Info.plist") && listing.output.contains("Payload/G.app/G.pack"), "\(listing.output)")
        #endif
    }

    @Test func iconsScaleAndFlatten() {
        // Half transparent red, 4x2 (cropped to the center square).
        var pixels: [UInt8] = []
        for _ in 0..<8 { pixels += [255, 0, 0, 128] }
        let image = Image(width: 4, height: 2, pixels: pixels)
        let big = MobileAppIcon.render(image, size: 16, opaque: true)
        #expect(big.width == 16 && big.height == 16)
        #expect(big.pixels[3] == 255 && big.pixels[0] > 120 && big.pixels[0] < 135 && big.pixels[1] == 0)
        let small = MobileAppIcon.render(Image(width: 64, height: 64, pixels: [UInt8](repeating: 200, count: 64 * 64 * 4)), size: 7)
        #expect(small.width == 7 && small.pixels.allSatisfy { $0 == 200 })
        #expect(GameExporter.iosFallbackIconFiles.map(\.pixels) == [120, 180, 152, 167])
    }

    @Test func signingIdentitiesAndProfiles() throws {
        let output = """
              1) 66996652151765354288DA9025874AA15FB1FA77 "Apple Development: Jane Doe (XXXXXXXXXX)"
              2) 0123456789ABCDEF0123456789ABCDEF01234567 "Apple Distribution: Example Inc (AB12CD34EF)"
                 2 valid identities found
            """
        let identities = IOSSigning.identities(inFindIdentityOutput: output)
        #expect(identities.map(\.name) == ["Apple Development: Jane Doe (XXXXXXXXXX)", "Apple Distribution: Example Inc (AB12CD34EF)"])
        #expect(IOSSigning.pickIdentity(identities, wanted: nil)?.name.hasPrefix("Apple Development") == true)
        #expect(IOSSigning.pickIdentity(identities, wanted: "Distribution")?.hash == "0123456789ABCDEF0123456789ABCDEF01234567")
        #expect(IOSSigning.pickIdentity(identities, wanted: "0123456789abcdef0123456789abcdef01234567")?.name.hasPrefix("Apple Distribution") == true)
        #expect(IOSSigning.pickIdentity(identities, wanted: "Nobody") == nil)
        #expect(IOSSigning.pickIdentity([], wanted: nil) == nil)

        func profile(_ appID: String, team: String = "AB12CD34EF", expires: Date = Date().addingTimeInterval(86_400), name: String) throws -> IOSSigning.Profile {
            let plist: [String: Any] = [
                "Name": name, "UUID": UUID().uuidString, "TeamIdentifier": [team], "ExpirationDate": expires, "Platform": ["iOS"],
                "ProvisionedDevices": ["00008110-000000000000001E"],
                "Entitlements": ["application-identifier": "\(team).\(appID)", "com.apple.developer.team-identifier": team,
                                 "get-task-allow": true, "keychain-access-groups": ["\(team).*"]] as [String: Any],
            ]
            let data = try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
            return try #require(IOSSigning.profile(plist: data, url: URL(fileURLWithPath: "/tmp/\(name).mobileprovision")))
        }
        let wildcard = try profile("*", name: "Wildcard")
        let exact = try profile("com.example.game", name: "Exact")
        let prefix = try profile("com.example.*", name: "Prefix")
        let expired = try profile("com.example.game", expires: Date().addingTimeInterval(-60), name: "Expired")
        let otherTeam = try profile("com.example.game", team: "ZZZZZZZZZZ", name: "Other team")
        #expect(exact.teamID == "AB12CD34EF" && exact.appIDPattern == "com.example.game" && exact.deviceCount == 1)
        #expect(IOSSigning.pattern("*", matches: "a.b") && IOSSigning.pattern("com.example.*", matches: "com.example.game"))
        #expect(!IOSSigning.pattern("com.example.*", matches: "com.other.game") && !IOSSigning.pattern("com.example.game", matches: "com.example.gam"))
        let all = [wildcard, prefix, exact, expired, otherTeam]
        #expect(IOSSigning.pickProfile(all, bundleID: "com.example.game", teamID: "AB12CD34EF")?.name == "Exact")
        #expect(IOSSigning.pickProfile([wildcard, prefix, expired], bundleID: "com.example.game", teamID: nil)?.name == "Prefix")
        #expect(IOSSigning.pickProfile(all, bundleID: "com.example.game", teamID: "zzzzzzzzzz")?.name == "Other team")
        #expect(IOSSigning.pickProfile([expired, otherTeam], bundleID: "com.example.game", teamID: "AB12CD34EF") == nil)
        #expect(IOSSigning.pickProfile([exact], bundleID: "dev.acro.samplegame", teamID: nil) == nil)

        // Entitlements: the wildcard made this app's.
        let entitlements = try #require(PropertyListSerialization.propertyList(from: IOSSigning.entitlements(for: wildcard, bundleID: "com.example.game"),
                                                                               format: nil) as? [String: Any])
        #expect(entitlements["application-identifier"] as? String == "AB12CD34EF.com.example.game")
        #expect(entitlements["keychain-access-groups"] as? [String] == ["AB12CD34EF.com.example.game"])
        #expect(entitlements["get-task-allow"] as? Bool == true)

        // Without a profile for the app: what to do, naming the team setting when none is set.
        let message = IOSSigning.missingProfileMessage(bundleID: "dev.acro.samplegame", teamID: nil, installed: [exact])
        #expect(message.contains("dev.acro.samplegame") && message.contains("build.ios.teamID") && message.contains("AB12CD34EF.com.example.game"))
        #expect(!IOSSigning.missingProfileMessage(bundleID: "a.b", teamID: "AB12CD34EF", installed: []).contains("No team is set"))
        #expect(IOSSigning.profileFolders(home: "/Users/x").map(\.path) == ["/Users/x/Library/Developer/Xcode/UserData/Provisioning Profiles",
                                                                             "/Users/x/Library/MobileDevice/Provisioning Profiles"])
    }

    @Test func simulatorAndDeviceLists() throws {
        let simctl = """
            {"devices": {
              "com.apple.CoreSimulator.SimRuntime.iOS-26-2": [{"name": "iPhone 16", "udid": "OLD", "state": "Shutdown", "isAvailable": true}],
              "com.apple.CoreSimulator.SimRuntime.iOS-27-0": [
                {"name": "iPad Pro 13-inch (M5)", "udid": "PAD", "state": "Shutdown", "isAvailable": true},
                {"name": "iPhone 18 Pro", "udid": "NEW", "state": "Shutdown", "isAvailable": true},
                {"name": "iPhone 17", "udid": "SEVENTEEN", "state": "Shutdown", "isAvailable": true}],
              "com.apple.CoreSimulator.SimRuntime.watchOS-12-0": [{"name": "Apple Watch", "udid": "WATCH", "state": "Shutdown"}]}}
            """
        let devices = IOSSimulator.parseDevices(Data(simctl.utf8))
        #expect(devices.map(\.udid) == ["PAD", "NEW", "SEVENTEEN", "OLD"])
        #expect(devices[1].title == "iPhone 18 Pro (iOS 27.0)")
        #expect(IOSSimulator.choose(devices, wanted: nil)?.udid == "NEW")
        #expect(IOSSimulator.choose(devices, wanted: "iPhone 17")?.udid == "SEVENTEEN")
        #expect(IOSSimulator.choose(devices, wanted: "old")?.udid == "OLD")
        #expect(IOSSimulator.choose(devices, wanted: "iPhone 16 (iOS 26.2)")?.udid == "OLD")
        var booted = devices
        booted[2].state = "Booted"
        #expect(IOSSimulator.choose(booted, wanted: nil)?.udid == "SEVENTEEN")
        #expect(IOSSimulator.launchCommand(bundleID: "a.b", on: devices[1]).contains("--console-pty"))

        let devicectl = """
            {"result": {"devices": [
              {"identifier": "ID1", "deviceProperties": {"name": "Jane's iPhone"}, "hardwareProperties": {"platform": "iOS", "udid": "U1"},
               "connectionProperties": {"pairingState": "paired", "tunnelState": "connected"}},
              {"identifier": "ID2", "deviceProperties": {"name": "Old iPad"}, "hardwareProperties": {"platform": "iOS"},
               "connectionProperties": {"pairingState": "paired", "tunnelState": "unavailable"}},
              {"identifier": "ID3", "deviceProperties": {"name": "Watch"}, "hardwareProperties": {"platform": "watchOS"}}]}}
            """
        let connected = IOSDevices.parseDevices(Data(devicectl.utf8))
        #expect(connected.map(\.identifier) == ["ID1", "ID2"] && connected.map(\.isAvailable) == [true, false])
        #expect(try IOSDevices.choose(connected, wanted: nil).identifier == "ID1")
        #expect(try IOSDevices.choose(connected, wanted: "Old iPad").identifier == "ID2")
        #expect(throws: GameExportError.self) { try IOSDevices.choose([], wanted: nil) }
        #expect(throws: GameExportError.self) { try IOSDevices.choose(connected, wanted: "Nope") }
    }
}
