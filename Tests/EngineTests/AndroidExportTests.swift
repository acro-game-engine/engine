import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore

// The Android export (GameExporterAndroid.swift, AndroidRun.swift, docs/Android.md "Exporting"):
// CookPlatform.android, build.android, the package name and versionCode checks, the manifest,
// the staging layout and runtime library resolution, toolchain discovery, signing settings and
// adb's output. Nothing here builds the engine for Android: the end-to-end export is
// `Editor --build-game --platform android --run`.

private func androidExportFolder() throws -> URL {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("AndroidExportTests-\(UUID().uuidString)", isDirectory: true)
    try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
    return url
}

private func touch(_ url: URL, _ text: String = "x") throws {
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data(text.utf8).write(to: url)
}

@Suite struct AndroidExportTests {
    @Test func cookPlatformAndroidRoundTripsAndCooksASTC() throws {
        #expect(CookPlatform(rawValue: "android") == .android && CookPlatform.android.title == "Android" && CookPlatform.android.isMobile)
        #expect(CookPlatform.android.defaultTextureFamily == .astc && CookPlatform.android.defaultTextureFamilies == [.astc])
        #expect(CookTarget(platform: .android).textureFamily == .astc)
        let data = try JSONEncoder().encode(CookTarget(platform: .android))
        #expect(String(decoding: data, as: UTF8.self).contains("\"android\""))
        #expect(try JSONDecoder().decode(CookTarget.self, from: data) == CookTarget(platform: .android))
        // The others decode as before.
        #expect(try JSONDecoder().decode(CookPlatform.self, from: Data("\"ios\"".utf8)) == .ios)
        #expect(MemoryBudgetSettings(budgets: ["android": ["gpu": 512]]).validationError() == nil)
        #expect(BuildArchitecture.arm64.title(on: .android) == "arm64-v8a")
        #expect(!BuildArchitecture.x86_64.canBuild(for: .android))
        #expect(GameExporter.unbuildableReason(platform: .android, architecture: .x86_64, useDocker: false)?.contains("arm64") == true)
    }

    @Test func buildSettingsDecodeAndroid() throws {
        let json = """
            {"mobile": {"identifier": "com.example.game"},
             "android": {"keystore": "keys/release.jks", "keyAlias": "upload", "minSdk": 29, "targetSdk": 36, "versionCode": 12,
                         "format": "both", "device": "emulator-5554", "avd": "acro_phone"}}
            """
        let build = try JSONDecoder().decode(GameBuildSettings.self, from: Data(json.utf8))
        #expect(build.android == AndroidBuildSettings(keystore: "keys/release.jks", keyAlias: "upload", minSdk: 29, targetSdk: 36,
                                                      versionCode: 12, format: .both, device: "emulator-5554", avd: "acro_phone"))
        #expect(try JSONDecoder().decode(GameBuildSettings.self, from: JSONEncoder().encode(build)) == build)
        // No passwords in Project.json: nothing to decode them into.
        let encoded = String(decoding: try JSONEncoder().encode(build), as: UTF8.self)
        #expect(!encoded.lowercased().contains("password\":\""))
        #expect(try JSONDecoder().decode(GameBuildSettings.self, from: Data("{}".utf8)).android == nil)
        #expect(AndroidPackageFormat.apk.writesAPK && !AndroidPackageFormat.apk.writesAAB)
        #expect(AndroidPackageFormat.both.writesAPK && AndroidPackageFormat.both.writesAAB && !AndroidPackageFormat.aab.writesAPK)
        #expect(AndroidExportOptions(settings: AndroidBuildSettings(format: .aab)).format == .aab)
        #expect(AndroidExportOptions(settings: AndroidBuildSettings(format: .aab), format: .apk).format == .apk)
    }

    @Test func packageNames() {
        #expect(AndroidManifest.packageNameProblem("com.example.game") == nil)
        #expect(AndroidManifest.packageNameProblem("dev.acro.samplegame") == nil)
        #expect(AndroidManifest.packageNameProblem("com.Example.game2") == nil)
        #expect(AndroidManifest.packageNameProblem("com.example.my-game")?.contains("hyphens") == true)
        #expect(AndroidManifest.packageNameProblem("com.3d.racer")?.contains("start with a letter") == true)
        #expect(AndroidManifest.packageNameProblem("com.example.class")?.contains("keyword") == true)
        #expect(AndroidManifest.packageNameProblem("game") != nil)
        #expect(AndroidManifest.packageNameProblem("com..game") != nil)
        // The default identifier is always a valid package name.
        for name in ["Sample Game!", "3D Racer", "!!", "über"] {
            #expect(AndroidManifest.packageNameProblem(MobileAppMetadata.defaultIdentifier(for: name)) == nil, "\(name)")
        }
    }

    @Test func versionCodes() throws {
        #expect(try AndroidManifest.versionCode(buildNumber: "1") == 1)
        #expect(try AndroidManifest.versionCode(buildNumber: "42") == 42)
        #expect(try AndroidManifest.versionCode(buildNumber: "1.2") == 1_002_000)
        #expect(try AndroidManifest.versionCode(buildNumber: "1.2.3") == 1_002_003)
        #expect(try AndroidManifest.versionCode(buildNumber: "2.10.999") == 2_010_999)
        #expect(try AndroidManifest.versionCode(buildNumber: "1.x", override: 7) == 7)
        #expect(throws: GameExportError.self) { try AndroidManifest.versionCode(buildNumber: "0") }
        #expect(throws: GameExportError.self) { try AndroidManifest.versionCode(buildNumber: "1.1000") }
        #expect(throws: GameExportError.self) { try AndroidManifest.versionCode(buildNumber: "abc") }
        #expect(throws: GameExportError.self) { try AndroidManifest.versionCode(buildNumber: "3000000000") }
        #expect(throws: GameExportError.self) { try AndroidManifest.versionCode(buildNumber: "1", override: 0) }
        #expect(try AndroidManifest.versionCode(buildNumber: "2100000000") == AndroidManifest.maximumVersionCode)
    }

    @Test func manifestXML() throws {
        let app = MobileAppMetadata(identifier: "com.example.game", displayName: "Tom & \"Jerry\" <3", version: "1.2", buildNumber: "7",
                                    orientation: .portrait)
        let xml = AndroidManifest.xml(app: app, libraryName: "SampleGamePlayer", versionCode: 7, minSdk: 28, targetSdk: 36, compileSdk: 36,
                                      debuggable: false, hasIcon: true)
        for part in ["package=\"com.example.game\"", "android:versionCode=\"7\"", "android:versionName=\"1.2\"",
                     "android:minSdkVersion=\"28\"", "android:targetSdkVersion=\"36\"", "android:hasCode=\"false\"",
                     "android:extractNativeLibs=\"false\"", "android:name=\"android.app.NativeActivity\"",
                     "android:name=\"android.app.lib_name\" android:value=\"SampleGamePlayer\"",
                     "android:name=\"android.hardware.vulkan.version\" android:version=\"0x401000\" android:required=\"true\"",
                     "android.permission.INTERNET", "android:screenOrientation=\"sensorPortrait\"", "android:icon=\"@mipmap/ic_launcher\"",
                     "android:label=\"Tom &amp; &quot;Jerry&quot; &lt;3\"", "android.intent.category.LAUNCHER", "grammaticalGender"] {
            #expect(xml.contains(part), "\(part)")
        }
        #expect(!xml.contains("debuggable"))
        // Every configuration change: the activity is never destroyed for one.
        for change in ["orientation", "screenSize", "smallestScreenSize", "keyboard", "keyboardHidden", "density", "uiMode", "locale", "navigation"] {
            #expect(AndroidManifest.configChanges(compileSdk: 36).split(separator: "|").contains(Substring(change)), "\(change)")
        }
        #expect(!AndroidManifest.configChanges(compileSdk: 30).contains("fontWeightAdjustment"))
        let debug = AndroidManifest.xml(app: MobileAppMetadata(identifier: "a.b", displayName: "@string/x"), libraryName: "P", versionCode: 1,
                                        minSdk: 28, targetSdk: 35, compileSdk: 35, debuggable: true, hasIcon: false)
        #expect(debug.contains("android:debuggable=\"true\"") && !debug.contains("android:icon") && debug.contains("android:label=\"\\@string/x\""))
        #expect(debug.contains("android:screenOrientation=\"sensorLandscape\""))
        #expect(AndroidManifest.screenOrientation(.both) == "fullUser")
        // Well-formed XML.
        _ = try XMLDocumentCheck.parse(xml)
    }

    @Test func sdkLevels() throws {
        let toolchain = AndroidToolchain(platformLevel: 36)
        #expect(try GameExporter.androidSdkLevels(AndroidBuildSettings(), toolchain: toolchain) == (28, 36))
        #expect(try GameExporter.androidSdkLevels(AndroidBuildSettings(minSdk: 30, targetSdk: 35), toolchain: toolchain) == (30, 35))
        #expect(throws: GameExportError.self) { try GameExporter.androidSdkLevels(AndroidBuildSettings(minSdk: 24), toolchain: toolchain) }
        #expect(throws: GameExportError.self) { try GameExporter.androidSdkLevels(AndroidBuildSettings(minSdk: 30, targetSdk: 29), toolchain: toolchain) }
    }

    @Test func runtimeLibraryResolution() throws {
        let readelf = """

            Dynamic section at offset 0x3c1f0 contains 32 entries:
              Tag                Type           Name/Value
              0x0000000000000001 (NEEDED)       Shared library: [libswiftCore.so]
              0x0000000000000001 (NEEDED)       Shared library: [libFoundation.so]
              0x0000000000000001 (NEEDED)       Shared library: [libvulkan.so]
              0x0000000000000001 (NEEDED)       Shared library: [libc++_shared.so]
              0x000000000000000e (SONAME)       Library soname: [libGamePlayer.so]
            """
        #expect(AndroidPackager.neededLibraries(inReadelfOutput: readelf) == ["libswiftCore.so", "libFoundation.so", "libvulkan.so", "libc++_shared.so"])
        // A fake dependency graph: the system's libraries stay out, each runtime library once.
        let graph: [String: [String]] = [
            "libGamePlayer.so": ["libswiftCore.so", "libFoundation.so", "liblog.so", "libvulkan.so", "libc++_shared.so"],
            "libFoundation.so": ["libFoundationEssentials.so", "lib_FoundationICU.so", "libswiftCore.so", "libdispatch.so"],
            "libFoundationEssentials.so": ["libswiftCore.so", "libswiftSynchronization.so"],
            "libdispatch.so": ["libBlocksRuntime.so", "libc.so"],
            "libswiftCore.so": ["libc++_shared.so", "libm.so"],
        ]
        let bundled: Set<String> = ["libswiftCore.so", "libFoundation.so", "libFoundationEssentials.so", "lib_FoundationICU.so", "libdispatch.so",
                                    "libBlocksRuntime.so", "libswiftSynchronization.so", "libc++_shared.so", "libXCTest.so"]
        let libraries = AndroidPackager.runtimeLibraries(for: "libGamePlayer.so", needed: { graph[$0] ?? [] }, bundled: bundled.contains)
        #expect(libraries == ["libswiftCore.so", "libFoundation.so", "libc++_shared.so", "libFoundationEssentials.so", "lib_FoundationICU.so",
                              "libdispatch.so", "libswiftSynchronization.so", "libBlocksRuntime.so"])
        #expect(!libraries.contains("libXCTest.so") && !libraries.contains("liblog.so"))

        // The real Swift SDK, when it's installed: libswiftCore needs libc++_shared and nothing else of the runtime.
        let toolchain = AndroidToolchain.find()
        if let runtime = toolchain.swiftRuntimeLibraries, let readelfTool = toolchain.ndkBin?.appendingPathComponent("llvm-readelf"),
           FileManager.default.fileExists(atPath: readelfTool.path) {
            let core = GameModuleBuilder.run([readelfTool.path, "-d", runtime.appendingPathComponent("libFoundation.so").path], in: runtime)
            let needed = AndroidPackager.neededLibraries(inReadelfOutput: core.output)
            #expect(needed.contains("libswiftCore.so"), "\(core.output.prefix(400))")
            let headers = GameModuleBuilder.run([readelfTool.path, "-l", runtime.appendingPathComponent("libswiftCore.so").path], in: runtime)
            #expect(AndroidPackager.loadAlignments(inReadelfOutput: headers.output).allSatisfy { $0 >= 16384 })
        }
        let program = """
              Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
              PHDR           0x000040 0x0000000000000040 0x0000000000000040 0x000230 0x000230 R   0x8
              LOAD           0x000000 0x0000000000000000 0x0000000000000000 0x587d70 0x587d70 R E 0x4000
              LOAD           0x587d70 0x000000000058bd70 0x000000000058bd70 0x015ba8 0x016290 RW  0x1000
            """
        #expect(AndroidPackager.loadAlignments(inReadelfOutput: program) == [0x4000, 0x1000])
    }

    /// The APK's staging folder: lib/arm64-v8a/ with the game's library and the runtime ones it
    /// needs, assets/acro/ with the pack (first in the manifest), the engine's shaders and fonts.
    @Test func stagingLayout() throws {
        let folder = try androidExportFolder()
        defer { try? FileManager.default.removeItem(at: folder) }
        let fm = FileManager.default
        let runtime = folder.appendingPathComponent("sdk/android", isDirectory: true)
        for name in ["libswiftCore.so", "libFoundation.so", "libXCTest.so"] { try touch(runtime.appendingPathComponent(name), name) }
        let libcxx = folder.appendingPathComponent("ndk/libc++_shared.so")
        try touch(libcxx)
        let library = folder.appendingPathComponent("build/libGPlayer.so")
        try touch(library, "ELF")
        let bundle = folder.appendingPathComponent("build/Acro_EngineCore.bundle", isDirectory: true)
        try touch(bundle.appendingPathComponent("Shaders/Vulkan/ui.frag.spv"))
        try touch(bundle.appendingPathComponent("Shaders/Vulkan/ui.frag.glsl"))
        try touch(bundle.appendingPathComponent("Shaders/ui.metal"))
        try touch(bundle.appendingPathComponent("Fonts/Inter.ttf"))
        let pack = folder.appendingPathComponent("out/G.pack")
        try touch(pack, "SGEPACK")
        let region = folder.appendingPathComponent("out/G.region-0-0.pack")
        try touch(region, "SGEPACK region")
        let graph: [String: [String]] = ["libGPlayer.so": ["libswiftCore.so", "libFoundation.so", "libc.so", "libc++_shared.so"],
                                         "libFoundation.so": ["libswiftCore.so"]]
        let stage = folder.appendingPathComponent("stage", isDirectory: true)
        let staged = try AndroidPackager.stage(at: stage, library: library, libraryName: "GPlayer", runtimeFolder: runtime, libcxx: libcxx,
                                               packs: [pack, region], resourceBundle: bundle, readelf: nil, strip: nil,
                                               needed: { graph[$0.lastPathComponent] ?? [] })
        #expect(staged.libraries == ["libGPlayer.so", "libswiftCore.so", "libFoundation.so", "libc++_shared.so"])
        for file in ["lib/arm64-v8a/libGPlayer.so", "lib/arm64-v8a/libswiftCore.so", "lib/arm64-v8a/libFoundation.so", "lib/arm64-v8a/libc++_shared.so",
                     "assets/acro/G.pack", "assets/acro/G.region-0-0.pack", "assets/acro/engine/Shaders/Vulkan/ui.frag.spv",
                     "assets/acro/engine/Fonts/Inter.ttf", "assets/acro/manifest.txt"] {
            #expect(fm.fileExists(atPath: stage.appendingPathComponent(file).path), "\(file)")
        }
        #expect(!fm.fileExists(atPath: stage.appendingPathComponent("lib/arm64-v8a/libXCTest.so").path))
        #expect(!fm.fileExists(atPath: stage.appendingPathComponent("assets/acro/engine/Shaders/ui.metal").path))
        #expect(!fm.fileExists(atPath: stage.appendingPathComponent("assets/acro/engine/Shaders/Vulkan/ui.frag.glsl").path))
        let manifest = try String(contentsOf: stage.appendingPathComponent("assets/acro/manifest.txt"), encoding: .utf8)
        let lines = manifest.split(separator: "\n").map(String.init)
        #expect(lines.first?.hasPrefix("acro-assets ") == true)
        #expect(Array(lines.dropFirst()) == ["G.pack", "G.region-0-0.pack", "engine/Fonts/Inter.ttf", "engine/Shaders/Vulkan/ui.frag.spv"])
        // The stamp follows the contents: a changed pack is extracted again.
        try touch(pack, "SGEPACK v2")
        _ = try AndroidPackager.stage(at: stage, library: library, libraryName: "GPlayer", runtimeFolder: runtime, libcxx: libcxx,
                                      packs: [pack], resourceBundle: bundle, readelf: nil, strip: nil, needed: { graph[$0.lastPathComponent] ?? [] })
        let again = try String(contentsOf: stage.appendingPathComponent("assets/acro/manifest.txt"), encoding: .utf8)
        #expect(again.split(separator: "\n").first.map(String.init) != lines.first)
        #expect(AndroidPackager.assetManifest(files: ["a.pack", "engine/x"], stamp: "s") == "acro-assets s\na.pack\nengine/x\n")
        #expect(AndroidPackager.iconSizes.map(\.pixels) == [48, 72, 96, 144, 192])
    }

    @MainActor @Test func exportOptionsAndPlayerPackage() throws {
        #expect(GameExporter.outputFolderName(platform: .android, architecture: .arm64, configuration: .release) == "android")
        #expect(GameExporter.outputFolderName(platform: .android, architecture: .arm64, configuration: .debug) == "android-debug")
        let game = try androidExportFolder()
        defer { try? FileManager.default.removeItem(at: game) }
        let sources = game.appendingPathComponent("Sources/DroidGame")
        try FileManager.default.createDirectory(at: sources, withIntermediateDirectories: true)
        try Data("import Engine\n@_cdecl(\"\(GameModuleABI.entryPoint)\") public func entry(_ m: UnsafeMutableRawPointer) -> Int32 { 1 }\n".utf8)
            .write(to: sources.appendingPathComponent("Game.swift"))
        let engine = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        var options = GameExportOptions(name: "G", gameTarget: "DroidGame", gamePackage: game, enginePackage: engine,
                                        output: game.appendingPathComponent("Out"),
                                        cook: CookOptions(scenes: ["a.scene"], target: CookTarget(platform: .android)), architecture: .arm64)
        options.android = AndroidExportOptions(format: .both)
        let exporter = GameExporter(options: options, cookPlan: try AssetCooker.plan(
            database: AssetDatabase(project: try Project.create(at: game.appendingPathComponent("Project"))),
            options: CookOptions(scenes: [sources.appendingPathComponent("Game.swift").path])))
        #expect(exporter.outputURL == game.appendingPathComponent("Out/G.apk"))
        #expect(exporter.playerPackage.path.hasSuffix(".build/game-export-android/DroidGame"))
        #expect(exporter.buildEnvironment == ["ENGINE_ANDROID=1"])
        #expect(exporter.buildFlags.contains("--swift-sdk") && exporter.buildFlags.contains(AndroidToolchain.swiftSDKTarget))
        try exporter.writePlayerPackage()
        let manifest = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Package.swift"), encoding: .utf8)
        #expect(manifest.contains(".library(name: \"DroidGamePlayer\", type: .dynamic, targets: [\"DroidGamePlayer\"])"))
        #expect(manifest.contains("max-page-size=16384") && !manifest.contains("executableTarget"))
        let player = try String(contentsOf: exporter.playerPackage.appendingPathComponent("Sources/Player/AndroidMain.swift"), encoding: .utf8)
        #expect(player.contains("@_cdecl(\"acro_android_main\")") && player.contains("GamePlayer.androidMain(module:"))
        #expect(player.contains("@_extern(c, \"\(GameModuleABI.entryPoint)\")"))
        #expect(!FileManager.default.fileExists(atPath: exporter.playerPackage.appendingPathComponent("Sources/Player/main.swift").path))
        options.android?.format = .aab
        #expect(GameExporter(options: options, cookPlan: exporter.cookPlan).outputURL == game.appendingPathComponent("Out/G.aab"))
    }

    @MainActor @Test func mobileSettingsApplyToAndroid() throws {
        let folder = try androidExportFolder()
        defer { try? FileManager.default.removeItem(at: folder) }
        var project = try Project.create(at: folder.appendingPathComponent("Game"))
        var settings = project.settings
        settings.build = GameBuildSettings(mobile: MobileAppSettings(identifier: "com.example.game"),
                                           android: AndroidBuildSettings(keystore: "keys/release.jks", keyAlias: "upload", format: .aab))
        project.settings = settings
        var options = GameExportOptions(name: "G", gameTarget: "G", gamePackage: folder, enginePackage: folder, output: folder,
                                        cook: CookOptions(scenes: [], target: CookTarget(platform: .android)))
        try GameExporter.applyMobileSettings(to: &options, project: project, build: settings.build!, iosTarget: .simulator)
        #expect(options.mobileApp?.identifier == "com.example.game")
        #expect(options.android?.format == .aab && options.android?.settings.keyAlias == "upload")
        // Made absolute, against the project folder.
        let keystore = try #require(options.android?.settings.keystore)
        #expect(keystore.hasPrefix("/") && keystore.hasSuffix("/Game/keys/release.jks"), "\(keystore)")
        // A bundle identifier iOS takes but Android doesn't.
        settings.build?.mobile?.identifier = "com.example.my-game"
        #expect(throws: GameExportError.self) {
            try GameExporter.applyMobileSettings(to: &options, project: project, build: settings.build!, iosTarget: .simulator)
        }
    }

    @Test func toolchainDiscovery() throws {
        let home = try androidExportFolder()
        defer { try? FileManager.default.removeItem(at: home) }
        // Nothing installed: every message says how to install it.
        let none = AndroidToolchain.discover(environment: ["PATH": ""], home: home, host: .macos)
        let problem = try #require(none.problem)
        for part in ["No Android SDK", "~/Library/Android/sdk", "ANDROID_HOME", "No Android NDK", "sdkmanager", "No Swift SDK for Android",
                     "swift sdk install", "No Java", "JAVA_HOME"] {
            #expect(problem.contains(part), "\(part)")
        }
        #expect(none.bundleProblem?.contains("bundletool") == true)
        #expect(AndroidToolchain.discover(environment: ["PATH": ""], home: home, host: .linux).problem?.contains("~/Android/Sdk") == true)

        // A fake installation under ANDROID_HOME, the Swift SDK in its usual place, a JDK on PATH.
        let sdk = home.appendingPathComponent("android-sdk", isDirectory: true)
        for file in ["build-tools/34.0.0/aapt2", "build-tools/36.0.0/aapt2", "platforms/android-35/android.jar", "platforms/android-36/android.jar",
                     "platform-tools/adb", "ndk/26.1.10909125/toolchains/llvm/prebuilt/darwin-x86_64/bin/llvm-readelf",
                     "ndk/27.3.13750724/toolchains/llvm/prebuilt/darwin-x86_64/bin/llvm-readelf", "bundletool/bundletool-all-1.9.0.jar",
                     "bundletool/bundletool-all-1.18.3.jar"] {
            try touch(sdk.appendingPathComponent(file))
        }
        let bundle = home.appendingPathComponent("Library/org.swift.swiftpm/swift-sdks/swift-6.4.2-RELEASE_android.artifactbundle/swift-android")
        try touch(bundle.appendingPathComponent("swift-resources/usr/lib/swift-aarch64/android/libswiftCore.so"))
        let jdk = home.appendingPathComponent("jdk/bin")
        try touch(jdk.appendingPathComponent("java"))
        try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: jdk.appendingPathComponent("java").path)
        let swift = home.appendingPathComponent(".swiftly/bin/swift")
        try touch(swift)
        try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: swift.path)

        var found = AndroidToolchain.discover(environment: ["ANDROID_HOME": sdk.path, "PATH": jdk.path], home: home, host: .macos,
                                              swiftVersion: { _ in "6.4.2" })
        #expect(found.sdk?.standardizedFileURL == sdk.standardizedFileURL)
        #expect(found.buildTools?.lastPathComponent == "36.0.0" && found.platformLevel == 36)
        #expect(found.ndk?.lastPathComponent == "27.3.13750724")
        #expect(found.swift?.path == swift.path && found.swiftSDK?.lastPathComponent == "swift-android")
        #expect(found.bundletool?.lastPathComponent == "bundletool-all-1.18.3.jar" && found.bundleProblem == nil)
        // Only the NDK link is missing: the Swift SDK's setup script says how.
        #expect(found.problem?.contains("setup-android-sdk.sh") == true)
        try touch(bundle.appendingPathComponent("ndk-sysroot/usr/include/stdio.h"))
        found = AndroidToolchain.discover(environment: ["ANDROID_HOME": sdk.path, "PATH": jdk.path], home: home, host: .macos,
                                          swiftVersion: { _ in "6.4.2" })
        #expect(found.problem == nil, "\(found.problem ?? "")")
        #expect(found.aapt2?.path.hasSuffix("build-tools/36.0.0/aapt2") == true && found.adb?.path.hasSuffix("platform-tools/adb") == true)
        // A Swift that isn't the SDK's.
        let mismatch = AndroidToolchain.discover(environment: ["ANDROID_HOME": sdk.path, "PATH": jdk.path], home: home, host: .macos,
                                                 swiftVersion: { _ in "6.3.1" })
        #expect(mismatch.problem?.contains("doesn't match") == true)
        // Old build-tools only: zipalign -P is missing.
        try FileManager.default.removeItem(at: sdk.appendingPathComponent("build-tools/36.0.0"))
        let old = AndroidToolchain.discover(environment: ["ANDROID_HOME": sdk.path, "PATH": jdk.path], home: home, host: .macos,
                                            swiftVersion: { _ in "6.4.2" })
        #expect(old.problem?.contains("too old") == true)
    }

    @Test func signingSettings() throws {
        #expect(AndroidSigning.password(variable: "KS", environment: ["KS": "secret"], service: "s", account: "a", keychain: { _, _ in "keychain" }) == "secret")
        #expect(AndroidSigning.password(variable: "KS", environment: [:], service: "s", account: "a", keychain: { service, account in
            service == "s" && account == "a" ? "keychain" : nil }) == "keychain")
        #expect(AndroidSigning.password(variable: "KS", environment: ["KS": ""], service: "s", account: nil, keychain: { _, _ in nil }) == nil)
        let keytool = """
            Keystore type: PKCS12
            Keystore provider: SUN

            Your keystore contains 1 entry

            Alias name: upload
            Creation date: Dec 15, 2026
            Entry type: PrivateKeyEntry
            """
        #expect(AndroidSigning.aliases(inKeytoolOutput: keytool) == ["upload"])
        // A missing keystore or password fails before building, saying what to set.
        let toolchain = AndroidToolchain()
        #expect(throws: GameExportError.self) {
            try AndroidSigning.resolve(AndroidBuildSettings(keystore: "/nonexistent/release.jks"), toolchain: toolchain, environment: [:])
        }
        let folder = try androidExportFolder()
        defer { try? FileManager.default.removeItem(at: folder) }
        let keystore = folder.appendingPathComponent("release.jks")
        try touch(keystore)
        do {
            _ = try AndroidSigning.resolve(AndroidBuildSettings(keystore: keystore.path, keyAlias: "nobody-\(UUID().uuidString)"),
                                           toolchain: toolchain, environment: [:])
            Issue.record("resolved without a password")
        } catch let error as GameExportError {
            #expect("\(error)".contains("ACRO_ANDROID_KEYSTORE_PASSWORD"))
        }
        let key = try AndroidSigning.resolve(AndroidBuildSettings(keystore: keystore.path, keyAlias: "upload", keystorePasswordVariable: "MY_KS"),
                                             toolchain: toolchain, environment: ["MY_KS": "store", "ACRO_ANDROID_KEY_PASSWORD": "key"])
        #expect(key.alias == "upload" && key.storePassword == "store" && key.keyPassword == "key" && !key.isDebug)
        #expect(key.title == "release.jks (upload)")
    }

    @Test func adbOutput() throws {
        let devices = """
            * daemon not running; starting now at tcp:5037
            * daemon started successfully
            List of devices attached
            emulator-5554          device product:sdk_gphone64_arm64 model:sdk_gphone64_arm64 device:emu64a transport_id:1
            R5CT1234ABC            unauthorized usb:1-1 transport_id:2
            192.168.1.5:5555       device product:husky model:Pixel_8_Pro device:husky transport_id:3

            """
        let parsed = AndroidDevices.parseDevices(devices)
        #expect(parsed.map(\.serial) == ["emulator-5554", "R5CT1234ABC", "192.168.1.5:5555"])
        #expect(parsed[0].isEmulator && parsed[0].isReady && parsed[0].model == "sdk_gphone64_arm64")
        #expect(!parsed[1].isReady && parsed[1].state == "unauthorized")
        #expect(parsed[2].title == "Pixel 8 Pro (192.168.1.5:5555)")
        #expect(AndroidDevices.parseDevices("List of devices attached\n\n").isEmpty)
        #expect(AndroidDevices.parseAVDs("INFO    | Storing crashdata in: /tmp/x\nacro_phone\nPixel_8_API_35\n") == ["acro_phone", "Pixel_8_API_35"])
        #expect(AndroidDevices.parsePID("12345\n") == 12345 && AndroidDevices.parsePID("") == nil && AndroidDevices.parsePID("812 813") == 812)

        var emulator = parsed[0]
        emulator.avd = "acro_phone"
        let phone = parsed[2]
        // Wanted by serial or AVD name; an unauthorized one says what to do.
        #expect(try AndroidDevices.choose([emulator, phone], wanted: "192.168.1.5:5555", avd: nil) == phone)
        #expect(try AndroidDevices.choose([emulator, phone], wanted: "acro_phone", avd: nil) == emulator)
        do {
            _ = try AndroidDevices.choose(parsed, wanted: "R5CT1234ABC", avd: nil)
            Issue.record("chose an unauthorized device")
        } catch {
            #expect("\(error)".contains("allow USB debugging"))
        }
        #expect(throws: GameExportError.self) { try AndroidDevices.choose([emulator], wanted: "nope", avd: nil) }
        // Several ready: pick one. One: that one. None: start an emulator (nil).
        #expect(throws: GameExportError.self) { try AndroidDevices.choose([emulator, phone], wanted: nil, avd: nil) }
        #expect(try AndroidDevices.choose([phone], wanted: nil, avd: nil) == phone)
        #expect(try AndroidDevices.choose([], wanted: nil, avd: nil) == nil)
        // An AVD: its running emulator, else nil (start it), even with a phone connected.
        #expect(try AndroidDevices.choose([emulator, phone], wanted: nil, avd: "acro_phone") == emulator)
        #expect(try AndroidDevices.choose([phone], wanted: nil, avd: "acro_phone") == nil)
        #expect(try AndroidDevices.chooseAVD(["a", "b"], wanted: nil) == "a")
        #expect(try AndroidDevices.chooseAVD(["a", "b"], wanted: "b") == "b")
        #expect(throws: GameExportError.self) { try AndroidDevices.chooseAVD(["a"], wanted: "c") }
        do {
            _ = try AndroidDevices.chooseAVD([], wanted: nil)
        } catch {
            #expect("\(error)".contains("avdmanager create avd"))
        }
        #expect(AndroidDevices.logcatCommand(pid: 42, on: phone, toolchain: AndroidToolchain()).suffix(7)
                == ["192.168.1.5:5555", "logcat", "-v", "tag", "--pid=42", "Acro:V", "*:W"])
    }
}

/// A minimal well-formedness check for generated XML (XMLParser where Foundation has it).
private enum XMLDocumentCheck {
    static func parse(_ text: String) throws -> Bool {
        #if os(macOS)
        let parser = XMLParser(data: Data(text.utf8))
        #expect(parser.parse(), "\(parser.parserError.map { "\($0)" } ?? "")")
        return true
        #else
        return true
        #endif
    }
}
