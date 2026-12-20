#if !os(WASI)
import Foundation
import EngineAssets
import EngineCore

// The Android export (`CookPlatform.android`, docs/Android.md "Exporting"): the game as an APK
// (installable, for testing and side-loading) and/or an Android App Bundle (what Google Play takes),
// arm64-v8a, Android 9 (API 28) and later. No Gradle and no Java: the app's only activity is the
// platform's `android.app.NativeActivity`, which loads the game's library.
//
// ```
// <out>/<Name>.apk   lib/arm64-v8a/lib<Target>Player.so   Engine + game module (acro_android_main), stripped of DWARF
//                    lib/arm64-v8a/libswiftCore.so …      the Swift runtime libraries it needs, and libc++_shared.so
//                    assets/acro/manifest.txt             a version stamp, then every file (AndroidAssets extracts them)
//                    assets/acro/<Name>.pack              the cooked assets (ASTC textures), region packs beside it
//                    assets/acro/engine/Shaders/**.spv    from Acro_EngineCore.bundle
//                    assets/acro/engine/Fonts/**
//                    res/mipmap-*/ic_launcher.png         the icon (build.mobile.icon), when there is one
//                    AndroidManifest.xml, resources.arsc  from build.mobile / build.android (`AndroidManifest`)
// <out>/<Name>.aab   the same as a bundle module (base/manifest, base/lib, base/assets, base/res, resources.pb)
// <out>/<Name>.pack  the pack it carries, kept for inspection
// ```
//
// 1. **Build.** The generated player package (`.build/game-export-android/<Target>`) is a `.dynamic`
//    library whose only source exports `acro_android_main` (GamePlayerAndroid.swift), built with
//    `ENGINE_ANDROID=1 swift build --swift-sdk aarch64-unknown-linux-android28` and the swiftly
//    toolchain the Swift SDK for Android matches (`AndroidToolchain`). Its segments are 16 KB
//    aligned (`-z max-page-size=16384`), as Google Play requires; the SDK's runtime libraries are.
// 2. **Stage** (`AndroidPackager.stage`): the library stripped of debug info (`llvm-strip
//    --strip-debug`: a debug build is about 200 MB with it), the runtime libraries it needs found by
//    following `DT_NEEDED` (`llvm-readelf -d`) into the Swift SDK, `libc++_shared.so` from the NDK
//    (also stripped of debug info: 104 MB to 87), then the assets. Symbols stay, for crash reports.
// 3. **Link** (`aapt2 link`): the manifest, the assets (the pack stored uncompressed) and the icon's
//    mipmaps (`aapt2 compile`). The libraries are added stored, `zipalign -P 16` aligns them to
//    16 KB pages (the manifest has `extractNativeLibs="false"`: Android maps them from the APK), and
//    `apksigner` signs: debug builds with the SDK's debug keystore (`~/.android/debug.keystore`,
//    made with `keytool` when missing), release builds with `build.android.keystore`
//    (`AndroidSigning`; the passwords come from the environment or the keychain).
// 4. **Bundle** (`format: aab` or `both`): `aapt2 link --proto-format`, the module laid out as
//    bundletool wants it, `bundletool build-bundle`, then `jarsigner` with the same key.
// 5. **Run** (`AndroidDevices`, AndroidRun.swift): `adb install -r`, `am start`, logcat for the
//    app's process, done by the editor and `Editor --build-game --platform android --run`.

/// The Android-only part of an export (`GameExportOptions.android`); the app's identity is
/// `GameExportOptions.mobileApp`.
public struct AndroidExportOptions: Equatable, Sendable, Codable {
    /// `build.android`, with `keystore` made absolute.
    public var settings: AndroidBuildSettings
    /// APK, AAB or both.
    public var format: AndroidPackageFormat

    public init(settings: AndroidBuildSettings = AndroidBuildSettings(), format: AndroidPackageFormat? = nil) {
        self.settings = settings
        self.format = format ?? settings.format ?? .apk
    }
}

// MARK: - Toolchain

/// What an Android export needs on this machine: the Android SDK (build-tools, a platform,
/// platform-tools), the NDK, the Swift SDK for Android and the Swift toolchain it matches, a JDK
/// (apksigner, keytool, jarsigner) and, for App Bundles, bundletool.
public struct AndroidToolchain: Sendable, Equatable {
    /// `swift build --swift-sdk`: arm64, API 28.
    public static let swiftSDKTarget = "aarch64-unknown-linux-android28"
    /// The lowest `minSdkVersion` the engine runs on (Android 9).
    public static let minimumSdk = 28
    /// The only ABI exported.
    public static let abi = "arm64-v8a"
    /// The oldest build-tools with `zipalign -P` (16 KB page alignment).
    public static let minimumBuildTools = 35

    /// The Android SDK (`ANDROID_HOME`).
    public var sdk: URL?
    public var ndk: URL?
    /// The newest `build-tools/<version>` (aapt2, zipalign, apksigner).
    public var buildTools: URL?
    /// The newest `platforms/android-<level>` (android.jar).
    public var platform: URL?
    public var platformLevel: Int?
    /// The `swift` that matches the Swift SDK (swiftly's by default).
    public var swift: URL?
    /// The Swift SDK bundle's variant folder (`…/swift-<version>-RELEASE_android.artifactbundle/swift-android`).
    public var swiftSDK: URL?
    /// The JDK's `bin` folder (java, keytool, jarsigner).
    public var javaBin: URL?
    /// bundletool: a jar (run with java) or an executable.
    public var bundletool: URL?
    /// Why APKs can't be built here, or nil.
    public var problem: String?
    /// Why App Bundles can't be built here (no bundletool), or nil.
    public var bundleProblem: String?

    public var aapt2: URL? { buildTools?.appendingPathComponent("aapt2") }
    public var zipalign: URL? { buildTools?.appendingPathComponent("zipalign") }
    public var apksigner: URL? { buildTools?.appendingPathComponent("apksigner") }
    public var androidJar: URL? { platform?.appendingPathComponent("android.jar") }
    public var adb: URL? { sdk?.appendingPathComponent("platform-tools/adb") }
    public var emulator: URL? { sdk?.appendingPathComponent("emulator/emulator") }
    /// The NDK's LLVM tools (`toolchains/llvm/prebuilt/<host>/bin`).
    public var ndkBin: URL? {
        guard let ndk else { return nil }
        let prebuilt = ndk.appendingPathComponent("toolchains/llvm/prebuilt", isDirectory: true)
        let hosts = ((try? FileManager.default.contentsOfDirectory(atPath: prebuilt.path)) ?? []).sorted()
        return hosts.first.map { prebuilt.appendingPathComponent($0).appendingPathComponent("bin", isDirectory: true) }
    }
    public var libcxxShared: URL? {
        ndkBin?.deletingLastPathComponent().appendingPathComponent("sysroot/usr/lib/aarch64-linux-android/libc++_shared.so")
    }
    /// The Swift runtime's shared libraries for arm64 Android.
    public var swiftRuntimeLibraries: URL? { swiftSDK?.appendingPathComponent("swift-resources/usr/lib/swift-aarch64/android", isDirectory: true) }
    public func javaTool(_ name: String) -> String { javaBin.map { $0.appendingPathComponent(name).path } ?? name }

    /// This machine's (looked up once per process: restart the editor after installing something).
    public static func find() -> AndroidToolchain { cached }
    private static let cached = discover(environment: ProcessInfo.processInfo.environment, home: URL(fileURLWithPath: NSHomeDirectory()),
                                         host: .current, swiftVersion: swiftVersion)

    /// `swift --version`'s version ("6.4.2"), or nil.
    static func swiftVersion(_ swift: URL) -> String? {
        let shown = GameModuleBuilder.run([swift.path, "--version"], in: URL(fileURLWithPath: "/"))
        guard shown.succeeded, let range = shown.output.range(of: "Swift version ") else { return nil }
        return String(shown.output[range.upperBound...].prefix { !$0.isWhitespace })
    }

    /// Finds the tools from `environment` and `home` (see `find`); `swiftVersion` asks a `swift` for
    /// its version (nil: don't check it against the Swift SDK's).
    public static func discover(environment: [String: String], home: URL, host: CookPlatform,
                                swiftVersion: (URL) -> String? = { _ in nil }) -> AndroidToolchain {
        let fm = FileManager.default
        func exists(_ url: URL) -> Bool { fm.fileExists(atPath: url.path) }
        func folder(_ path: String?) -> URL? {
            guard let path, !path.isEmpty else { return nil }
            let url = URL(fileURLWithPath: NSString(string: path).expandingTildeInPath, isDirectory: true)
            var isFolder: ObjCBool = false
            return fm.fileExists(atPath: url.path, isDirectory: &isFolder) && isFolder.boolValue ? url : nil
        }
        func children(_ url: URL) -> [String] { ((try? fm.contentsOfDirectory(atPath: url.path)) ?? []).filter { !$0.hasPrefix(".") } }
        func onPath(_ name: String) -> URL? {
            (environment["PATH"] ?? "").split(separator: ":").map { URL(fileURLWithPath: String($0)).appendingPathComponent(name) }
                .first { fm.isExecutableFile(atPath: $0.path) }
        }

        var toolchain = AndroidToolchain()
        var problems: [String] = []
        let defaultSDK = host == .macos ? "~/Library/Android/sdk" : "~/Android/Sdk"
        let sdkCandidates: [String?] = [environment["ANDROID_HOME"], environment["ANDROID_SDK_ROOT"],
                             home.appendingPathComponent(host == .macos ? "Library/Android/sdk" : "Android/Sdk").path]
        toolchain.sdk = sdkCandidates.lazy.compactMap(folder).first
        if let sdk = toolchain.sdk {
            let tools = sdk.appendingPathComponent("build-tools", isDirectory: true)
            if let newest = children(tools).sorted(by: Self.versionOrder).last(where: { exists(tools.appendingPathComponent($0).appendingPathComponent("aapt2")) }) {
                toolchain.buildTools = tools.appendingPathComponent(newest, isDirectory: true)
                if (Self.versionNumbers(newest).first ?? 0) < minimumBuildTools {
                    problems.append("build-tools \(newest) is too old (zipalign -P, 16 KB alignment, needs \(minimumBuildTools) or later): "
                                    + "sdkmanager \"build-tools;36.0.0\"")
                }
            } else {
                problems.append("The Android SDK at \(sdk.path) has no build-tools (aapt2, zipalign, apksigner): sdkmanager \"build-tools;36.0.0\"")
            }
            let platforms = sdk.appendingPathComponent("platforms", isDirectory: true)
            let levels = children(platforms).compactMap { name -> (Int, String)? in
                guard name.hasPrefix("android-"), let level = Int(name.dropFirst("android-".count)),
                      exists(platforms.appendingPathComponent(name).appendingPathComponent("android.jar")) else { return nil }
                return (level, name)
            }.sorted { $0.0 < $1.0 }
            if let newest = levels.last {
                toolchain.platform = platforms.appendingPathComponent(newest.1, isDirectory: true)
                toolchain.platformLevel = newest.0
            } else {
                problems.append("The Android SDK at \(sdk.path) has no platform (android.jar): sdkmanager \"platforms;android-36\"")
            }
            if !exists(sdk.appendingPathComponent("platform-tools/adb")) {
                problems.append("The Android SDK has no platform-tools (adb): sdkmanager \"platform-tools\"")
            }
        } else {
            problems.append("No Android SDK: install Android Studio (or the command-line tools) and set ANDROID_HOME, or put it in "
                            + "\(defaultSDK); then sdkmanager \"platform-tools\" \"build-tools;36.0.0\" \"platforms;android-36\" \"ndk;27.3.13750724\"")
        }

        let ndkRoot = toolchain.sdk?.appendingPathComponent("ndk", isDirectory: true)
        let newestNDK = ndkRoot.flatMap { root in children(root).sorted(by: Self.versionOrder).last.map { root.appendingPathComponent($0, isDirectory: true) } }
        toolchain.ndk = [environment["ANDROID_NDK_HOME"], environment["ANDROID_NDK_ROOT"]].lazy.compactMap(folder).first
            ?? newestNDK ?? toolchain.sdk.flatMap { folder($0.appendingPathComponent("ndk-bundle").path) }
        if toolchain.ndk == nil {
            problems.append("No Android NDK (r27 or later): sdkmanager \"ndk;27.3.13750724\", or set ANDROID_NDK_HOME")
        } else if toolchain.ndkBin.map({ !exists($0.appendingPathComponent("llvm-readelf")) }) ?? true {
            problems.append("The NDK at \(toolchain.ndk!.path) has no LLVM tools (toolchains/llvm/prebuilt/*/bin/llvm-readelf): reinstall it")
        }

        // The Swift SDK for Android, where `swift sdk install` puts bundles.
        let sdkRoots = [home.appendingPathComponent("Library/org.swift.swiftpm/swift-sdks"), home.appendingPathComponent(".swiftpm/swift-sdks"),
                        URL(fileURLWithPath: environment["XDG_CONFIG_HOME"] ?? home.appendingPathComponent(".config").path).appendingPathComponent("swiftpm/swift-sdks")]
        var bundles: [URL] = []
        for root in sdkRoots {
            for name in children(root).sorted(by: Self.versionOrder) where name.lowercased().contains("android") && name.hasSuffix(".artifactbundle") {
                let bundle = root.appendingPathComponent(name, isDirectory: true)
                for variant in children(bundle).sorted() where exists(bundle.appendingPathComponent(variant)
                    .appendingPathComponent("swift-resources/usr/lib/swift-aarch64/android/libswiftCore.so")) {
                    bundles.append(bundle.appendingPathComponent(variant, isDirectory: true))
                }
            }
        }

        toolchain.swift = environment["SWIFT"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0) }
            ?? [home.appendingPathComponent(".swiftly/bin/swift")].first { fm.isExecutableFile(atPath: $0.path) } ?? onPath("swift")
        let version = toolchain.swift.flatMap(swiftVersion)
        // The bundle for this Swift ("swift-6.4.2-RELEASE_android"), else the newest.
        toolchain.swiftSDK = version.flatMap { v in bundles.last { $0.deletingLastPathComponent().lastPathComponent.contains("swift-\(v)-") } }
            ?? bundles.last
        if let bundle = toolchain.swiftSDK {
            let bundleName = bundle.deletingLastPathComponent().lastPathComponent
            if let version, !bundleName.contains("swift-\(version)-") {
                problems.append("The Swift SDK for Android (\(bundleName)) doesn't match \(toolchain.swift!.path) (Swift \(version)): "
                                + "they must be the same release. Install that Swift with swiftly (swiftly install <version>) or the SDK for \(version)")
            }
            if !exists(bundle.appendingPathComponent("ndk-sysroot/usr/include")) {
                problems.append("The Swift SDK for Android isn't linked to the NDK yet: run ANDROID_NDK_HOME=<ndk> "
                                + "\(bundle.appendingPathComponent("scripts/setup-android-sdk.sh").path) once (docs/Android.md, Toolchain)")
            }
        } else {
            problems.append("No Swift SDK for Android: install swiftly (swift.org/install), swiftly install 6.4.2, then "
                            + "swift sdk install <the release's swift-6.4.2-RELEASE_android.artifactbundle.tar.gz URL> --checksum <sha256> "
                            + "(both in https://www.swift.org/api/v1/install/releases.json) and run its scripts/setup-android-sdk.sh (docs/Android.md)")
        }
        if toolchain.swift == nil {
            problems.append("No swift: install swiftly (swift.org/install) and the toolchain the Swift SDK for Android matches")
        }

        // A JDK: apksigner is a java program; keytool makes the debug keystore; jarsigner signs bundles.
        let javaHome = folder(environment["JAVA_HOME"]).map { $0.appendingPathComponent("bin", isDirectory: true) }
        toolchain.javaBin = [javaHome, onPath("java")?.deletingLastPathComponent()].compactMap { $0 }
            .first { fm.isExecutableFile(atPath: $0.appendingPathComponent("java").path) }
        if toolchain.javaBin == nil {
            problems.append("No Java (apksigner, keytool and jarsigner need a JDK 17 or later): install one (brew install openjdk, or "
                            + "Android Studio's) and set JAVA_HOME")
        }

        // bundletool: BUNDLETOOL (a jar or an executable), a jar in <sdk>/bundletool/, or `bundletool` on PATH.
        let sdkJars = toolchain.sdk.map { sdk -> [URL] in
            let folder = sdk.appendingPathComponent("bundletool", isDirectory: true)
            return children(folder).filter { $0.hasSuffix(".jar") }.sorted(by: Self.versionOrder).map { folder.appendingPathComponent($0) }
        } ?? []
        toolchain.bundletool = environment["BUNDLETOOL"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0) }.flatMap { exists($0) ? $0 : nil }
            ?? sdkJars.last ?? onPath("bundletool")
        if toolchain.bundletool == nil {
            toolchain.bundleProblem = "App Bundles (.aab) need bundletool: download bundletool-all-<version>.jar from "
                + "github.com/google/bundletool/releases into \(toolchain.sdk?.appendingPathComponent("bundletool").path ?? "<Android SDK>/bundletool"), "
                + "brew install bundletool, or set BUNDLETOOL to the jar"
        }
        if !problems.isEmpty {
            toolchain.problem = "Android export needs: " + problems.joined(separator: "; ")
        }
        return toolchain
    }

    /// The numbers in a version-like name ("36.0.0" → [36, 0, 0], "bundletool-all-1.18.3.jar" → [1, 18, 3]).
    static func versionNumbers(_ name: String) -> [Int] {
        name.split(whereSeparator: { !$0.isNumber }).compactMap { Int($0) }
    }

    static func versionOrder(_ a: String, _ b: String) -> Bool {
        let x = versionNumbers(a), y = versionNumbers(b)
        return x == y ? a < b : x.lexicographicallyPrecedes(y)
    }
}

// MARK: - Manifest

/// AndroidManifest.xml from the app's metadata, and the checks Android adds to `build.mobile`.
public enum AndroidManifest {
    /// Java keywords: a package name's parts can't be one.
    static let keywords: Set<String> = [
        "abstract", "assert", "boolean", "break", "byte", "case", "catch", "char", "class", "const", "continue", "default", "do",
        "double", "else", "enum", "extends", "false", "final", "finally", "float", "for", "goto", "if", "implements", "import",
        "instanceof", "int", "interface", "long", "native", "new", "null", "package", "private", "protected", "public", "return",
        "short", "static", "strictfp", "super", "switch", "synchronized", "this", "throw", "throws", "transient", "true", "try",
        "void", "volatile", "while",
    ]

    /// Why `identifier` can't be an Android package name (application id), or nil: a bundle
    /// identifier (`MobileAppMetadata.identifierProblem`) with no hyphens, each part starting with a
    /// letter and not a Java keyword.
    public static func packageNameProblem(_ identifier: String) -> String? {
        if let problem = MobileAppMetadata.identifierProblem(identifier) { return problem }
        if identifier.contains("-") {
            return "'\(identifier)' isn't a valid Android package name: hyphens aren't allowed (use letters, digits and underscores; "
                + "build.mobile.identifier in Project.json)"
        }
        for part in identifier.split(separator: ".") {
            guard let first = part.unicodeScalars.first, CharacterSet.letters.contains(first) else {
                return "'\(identifier)' isn't a valid Android package name: each part must start with a letter ('\(part)' doesn't)"
            }
            if keywords.contains(String(part)) {
                return "'\(identifier)' isn't a valid Android package name: '\(part)' is a Java keyword"
            }
        }
        return nil
    }

    /// The largest `versionCode` Google Play accepts.
    public static let maximumVersionCode = 2_100_000_000

    /// `android:versionCode`: `override` (`build.android.versionCode`), else the build number: "7" is
    /// 7, and a dotted one is read as major.minor.patch with up to three digits each ("1.2.3" is
    /// 1002003). Throws when it isn't a positive integer up to `maximumVersionCode`.
    public static func versionCode(buildNumber: String, override: Int? = nil) throws -> Int {
        let code: Int
        if let override {
            code = override
        } else {
            let parts = buildNumber.split(separator: ".", omittingEmptySubsequences: false).map { Int($0) }
            guard (1...3).contains(parts.count), parts.allSatisfy({ $0 != nil && $0! >= 0 }) else {
                throw GameExportError.mobile("build.mobile.buildNumber '\(buildNumber)' isn't a number (Android's versionCode)")
            }
            let numbers = parts.map { $0! }
            if numbers.count == 1 {
                code = numbers[0]
            } else {
                guard numbers.dropFirst().allSatisfy({ $0 < 1000 }) else {
                    throw GameExportError.mobile("build.mobile.buildNumber '\(buildNumber)': the parts after the first must be below 1000 "
                                                 + "to make an Android versionCode (or set build.android.versionCode)")
                }
                let padded = numbers + Array(repeating: 0, count: 3 - numbers.count)
                code = padded[0] * 1_000_000 + padded[1] * 1_000 + padded[2]
            }
        }
        guard (1...maximumVersionCode).contains(code) else {
            throw GameExportError.mobile("The Android versionCode \(code) must be between 1 and \(maximumVersionCode) "
                                         + "(build.mobile.buildNumber or build.android.versionCode)")
        }
        return code
    }

    /// `android:screenOrientation`.
    public static func screenOrientation(_ orientation: MobileOrientation) -> String {
        switch orientation {
        case .landscape: "sensorLandscape"
        case .portrait: "sensorPortrait"
        case .both: "fullUser"
        }
    }

    /// Every configuration change the activity handles itself (the engine follows the window), so
    /// none of them destroys it. The newest flags only when the platform `aapt2` links against
    /// (`compileSdk`) knows them: `fontWeightAdjustment` (31), `grammaticalGender` (34).
    public static func configChanges(compileSdk: Int) -> String {
        var flags = ["orientation", "screenSize", "screenLayout", "smallestScreenSize", "keyboard", "keyboardHidden", "navigation",
                     "uiMode", "density", "fontScale", "layoutDirection", "locale", "mcc", "mnc", "touchscreen", "colorMode"]
        if compileSdk >= 31 { flags.append("fontWeightAdjustment") }
        if compileSdk >= 34 { flags.append("grammaticalGender") }
        return flags.joined(separator: "|")
    }

    /// A value for an XML attribute: escaped, and (aapt2 reads `@…` and `?…` as references) a leading @ or ? escaped too.
    static func attribute(_ string: String) -> String {
        var text = string.replacingOccurrences(of: "&", with: "&amp;").replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;").replacingOccurrences(of: "\"", with: "&quot;")
        if text.hasPrefix("@") || text.hasPrefix("?") { text = "\\" + text }
        return text
    }

    /// The manifest: `app`'s package name, label, versions and orientation; NativeActivity loading
    /// `lib<libraryName>.so`; Vulkan 1.1 required; libraries mapped from the APK.
    public static func xml(app: MobileAppMetadata, libraryName: String, versionCode: Int, minSdk: Int, targetSdk: Int, compileSdk: Int,
                           debuggable: Bool, hasIcon: Bool) -> String {
        """
        <?xml version="1.0" encoding="utf-8"?>
        <!-- Generated by GameExporter (GameExporterAndroid.swift) from build.mobile and build.android. -->
        <manifest xmlns:android="http://schemas.android.com/apk/res/android"
            package="\(attribute(app.identifier))" android:versionCode="\(versionCode)" android:versionName="\(attribute(app.version))">
            <uses-sdk android:minSdkVersion="\(minSdk)" android:targetSdkVersion="\(targetSdk)" />
            <uses-feature android:name="android.hardware.vulkan.version" android:version="0x401000" android:required="true" />
            <uses-feature android:name="android.hardware.vulkan.level" android:version="0" android:required="true" />
            <uses-feature android:glEsVersion="0x00030000" android:required="false" />
            <uses-feature android:name="android.hardware.touchscreen" android:required="false" />
            <uses-feature android:name="android.hardware.gamepad" android:required="false" />
            <uses-permission android:name="android.permission.INTERNET" />
            <application android:label="\(attribute(app.displayName))" android:hasCode="false" android:extractNativeLibs="false"
                android:appCategory="game" android:isGame="true"\(hasIcon ? " android:icon=\"@mipmap/ic_launcher\"" : "")\(debuggable ? " android:debuggable=\"true\"" : "")
                android:theme="@android:style/Theme.NoTitleBar.Fullscreen">
                <activity android:name="android.app.NativeActivity" android:exported="true"
                    android:configChanges="\(configChanges(compileSdk: compileSdk))"
                    android:screenOrientation="\(screenOrientation(app.orientation))" android:launchMode="singleTask"
                    android:resizeableActivity="true" android:windowSoftInputMode="adjustNothing">
                    <meta-data android:name="android.app.lib_name" android:value="\(attribute(libraryName))" />
                    <intent-filter>
                        <action android:name="android.intent.action.MAIN" />
                        <category android:name="android.intent.category.LAUNCHER" />
                    </intent-filter>
                </activity>
            </application>
        </manifest>

        """
    }
}

// MARK: - Staging

/// Lays out an APK's (or bundle module's) native libraries and assets, and packages them.
public enum AndroidPackager {
    /// The launcher icon's sizes: `res/mipmap-<density>/ic_launcher.png` (48 dp at each density).
    public static let iconSizes: [(density: String, pixels: Int)] = [
        ("mdpi", 48), ("hdpi", 72), ("xhdpi", 96), ("xxhdpi", 144), ("xxxhdpi", 192),
    ]

    /// The `NEEDED` entries in `llvm-readelf -d` output ("0x… (NEEDED) Shared library: [libswiftCore.so]").
    public static func neededLibraries(inReadelfOutput output: String) -> [String] {
        output.split(whereSeparator: \.isNewline).compactMap { line in
            guard line.contains("(NEEDED)"), let open = line.lastIndex(of: "["), let close = line.lastIndex(of: "]"), open < close else { return nil }
            return String(line[line.index(after: open)..<close])
        }
    }

    /// The libraries to ship next to `root`, in the order found: every library `root` needs,
    /// transitively, that `bundled` says ships with the app (the Swift runtime's, libc++_shared);
    /// the system's (libc, libm, liblog, libandroid, libvulkan, libz…) stay out. `needed` lists a
    /// library's `DT_NEEDED` entries.
    public static func runtimeLibraries(for root: String, needed: (String) throws -> [String], bundled: (String) -> Bool) rethrows -> [String] {
        var found: [String] = []
        var seen: Set<String> = [root]
        var queue = [root]
        while !queue.isEmpty {
            let current = queue.removeFirst()
            for library in try needed(current) where !seen.contains(library) {
                seen.insert(library)
                guard bundled(library) else { continue }
                found.append(library)
                queue.append(library)
            }
        }
        return found
    }

    /// `assets/acro/manifest.txt`: a version stamp line, then one path per line (`files` as given:
    /// the game's pack first, which is the one `ENGINE_PACK` names).
    public static func assetManifest(files: [String], stamp: String) -> String {
        (["acro-assets \(stamp)"] + files).joined(separator: "\n") + "\n"
    }

    /// The engine's resource files an APK carries, relative to its resource bundle: the SPIR-V
    /// shaders (`Shaders/**/*.spv`) and the fonts (`Fonts/**`), sorted.
    public static func engineResourceFiles(in bundle: URL) -> [String] {
        let fm = FileManager.default
        var files: [String] = []
        for (folder, keep) in [("Shaders", { (name: String) in name.hasSuffix(".spv") }), ("Fonts", { (_: String) in true })] {
            let root = bundle.appendingPathComponent(folder, isDirectory: true)
            guard let walker = fm.enumerator(at: root, includingPropertiesForKeys: [.isRegularFileKey]) else { continue }
            for case let file as URL in walker where keep(file.lastPathComponent)
                && (try? file.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile) == true {
                let relative = file.standardizedFileURL.path.dropFirst(root.standardizedFileURL.path.count + 1)
                files.append("\(folder)/\(relative)")
            }
        }
        return files.sorted()
    }

    /// What `stage` laid out.
    public struct Staged: Sendable {
        /// `lib/arm64-v8a/` file names: the game's library first, then the runtime libraries.
        public var libraries: [String]
        /// `assets/acro/` paths, as manifest.txt lists them.
        public var assets: [String]
        public var libraryBytes: Int
    }

    /// Lays out `stage/lib/arm64-v8a/` and `stage/assets/acro/` (replacing `stage`): `library`
    /// (as `lib<libraryName>.so`, stripped of debug info with `strip`), the runtime libraries it
    /// needs from `runtimeFolder` (or `libcxx`, also stripped of debug info), `packs` (the game's first) and the engine's
    /// resources from `resourceBundle`. `readelf` / `strip` are the NDK's tools (nil: copy unstripped,
    /// and `needed` must be given).
    public static func stage(at stage: URL, library: URL, libraryName: String, runtimeFolder: URL, libcxx: URL?, packs: [URL],
                             resourceBundle: URL?, readelf: URL?, strip: URL?,
                             needed: ((URL) throws -> [String])? = nil) throws -> Staged {
        let fm = FileManager.default
        try? fm.removeItem(at: stage)
        let lib = stage.appendingPathComponent("lib/\(AndroidToolchain.abi)", isDirectory: true)
        let assets = stage.appendingPathComponent("assets/acro", isDirectory: true)
        try fm.createDirectory(at: lib, withIntermediateDirectories: true)
        try fm.createDirectory(at: assets, withIntermediateDirectories: true)

        let main = "lib\(libraryName).so"
        let staged = lib.appendingPathComponent(main)
        if let strip {
            let stripped = GameModuleBuilder.run([strip.path, "--strip-debug", "-o", staged.path, library.path], in: stage)
            guard stripped.succeeded else { throw GameExportError.androidToolchain("llvm-strip failed: \(stripped.output.suffix(500))") }
        } else {
            try fm.copyItem(at: library, to: staged)
        }
        let readNeeded: (URL) throws -> [String] = needed ?? { file in
            guard let readelf else { return [] }
            let shown = GameModuleBuilder.run([readelf.path, "-d", file.path], in: stage)
            guard shown.succeeded else { throw GameExportError.androidToolchain("llvm-readelf -d \(file.lastPathComponent) failed: \(shown.output.suffix(500))") }
            return neededLibraries(inReadelfOutput: shown.output)
        }
        func source(_ name: String) -> URL? {
            let runtime = runtimeFolder.appendingPathComponent(name)
            if fm.fileExists(atPath: runtime.path) { return runtime }
            if name == "libc++_shared.so", let libcxx, fm.fileExists(atPath: libcxx.path) { return libcxx }
            return nil
        }
        let runtime = try runtimeLibraries(for: main, needed: { name in
            try readNeeded(name == main ? staged : (source(name) ?? lib.appendingPathComponent(name)))
        }, bundled: { source($0) != nil })
        for name in runtime {
            // The Swift SDK's and the NDK's libraries carry DWARF too (17 MB of the 104): stripped
            // the same way, their symbols kept, so crash reports still name their functions.
            let destination = lib.appendingPathComponent(name)
            if let strip, GameModuleBuilder.run([strip.path, "--strip-debug", "-o", destination.path, source(name)!.path], in: stage).succeeded {
                continue
            }
            try? fm.removeItem(at: destination)
            try fm.copyItem(at: source(name)!, to: destination)
        }

        var files: [String] = []
        for pack in packs {
            let destination = assets.appendingPathComponent(pack.lastPathComponent)
            // A hard link where it can (the pack can be large), else a copy.
            if (try? fm.linkItem(at: pack, to: destination)) == nil { try fm.copyItem(at: pack, to: destination) }
            files.append(pack.lastPathComponent)
        }
        if let resourceBundle {
            for file in engineResourceFiles(in: resourceBundle) {
                let destination = assets.appendingPathComponent("engine/\(file)")
                try fm.createDirectory(at: destination.deletingLastPathComponent(), withIntermediateDirectories: true)
                try fm.copyItem(at: resourceBundle.appendingPathComponent(file), to: destination)
                files.append("engine/\(file)")
            }
        }
        // The stamp changes whenever any file does: AndroidAssets extracts them again then.
        var hashes = ""
        for file in files {
            let data = try Data(contentsOf: assets.appendingPathComponent(file), options: .alwaysMapped)
            hashes += "\(file) \(data.count) \(ContentHash.hex(data))\n"
        }
        try Data(assetManifest(files: files, stamp: ContentHash.hex(Data(hashes.utf8))).utf8)
            .write(to: assets.appendingPathComponent("manifest.txt"))
        let bytes = ([main] + runtime).reduce(0) { $0 + GameExporter.size(of: lib.appendingPathComponent($1)) }
        return Staged(libraries: [main] + runtime, assets: files, libraryBytes: bytes)
    }

    /// The ELF program headers' `LOAD` alignments in `llvm-readelf -l` output.
    public static func loadAlignments(inReadelfOutput output: String) -> [Int] {
        output.split(whereSeparator: \.isNewline).compactMap { line in
            let words = line.split(whereSeparator: \.isWhitespace)
            guard words.first == "LOAD", let last = words.last, last.hasPrefix("0x") else { return nil }
            return Int(last.dropFirst(2), radix: 16)
        }
    }
}

// MARK: - Signing

/// The key an Android export is signed with.
public struct AndroidSigningKey: Sendable, Equatable {
    public var keystore: URL
    public var alias: String
    public var storePassword: String
    public var keyPassword: String
    /// "debug keystore" or the keystore's file name and alias.
    public var title: String
    public var isDebug: Bool

    /// The SDK's debug keystore: made with `keytool` when missing (as Android Studio does).
    public static func debug(toolchain: AndroidToolchain, home: URL = URL(fileURLWithPath: NSHomeDirectory())) throws -> AndroidSigningKey {
        let keystore = home.appendingPathComponent(".android/debug.keystore")
        if !FileManager.default.fileExists(atPath: keystore.path) {
            try FileManager.default.createDirectory(at: keystore.deletingLastPathComponent(), withIntermediateDirectories: true)
            let made = GameModuleBuilder.run([toolchain.javaTool("keytool"), "-genkeypair", "-keystore", keystore.path, "-storepass", "android",
                                              "-keypass", "android", "-alias", "androiddebugkey", "-keyalg", "RSA", "-keysize", "2048",
                                              "-validity", "10000", "-dname", "CN=Android Debug,O=Android,C=US"], in: keystore.deletingLastPathComponent())
            guard made.succeeded else { throw GameExportError.androidSigning("Couldn't make the debug keystore (keytool): \(made.output.suffix(500))") }
        }
        return AndroidSigningKey(keystore: keystore, alias: "androiddebugkey", storePassword: "android", keyPassword: "android",
                                 title: "debug keystore", isDebug: true)
    }
}

/// Release signing: the keystore from `build.android`, its passwords from the environment or the keychain.
public enum AndroidSigning {
    public static let defaultStorePasswordVariable = "ACRO_ANDROID_KEYSTORE_PASSWORD"
    public static let defaultKeyPasswordVariable = "ACRO_ANDROID_KEY_PASSWORD"
    /// The macOS keychain's generic password services (account: the key alias).
    public static let storeKeychainService = "acro.android.keystore"
    public static let keyKeychainService = "acro.android.key"

    /// A password from `environment[variable]`, else (macOS) the keychain's generic password for
    /// `service` and `account` (`keychain` looks it up; nil: not there).
    public static func password(variable: String, environment: [String: String], service: String, account: String?,
                                keychain: (String, String?) -> String? = keychainPassword) -> String? {
        if let value = environment[variable], !value.isEmpty { return value }
        return keychain(service, account)
    }

    /// `security find-generic-password -s <service> [-a <account>] -w` (macOS), else nil.
    public static func keychainPassword(service: String, account: String?) -> String? {
        #if os(macOS)
        let found = GameModuleBuilder.run(["security", "find-generic-password", "-s", service] + (account.map { ["-a", $0] } ?? []) + ["-w"],
                                          in: URL(fileURLWithPath: "/"))
        guard found.succeeded else { return nil }
        let value = found.output.trimmingCharacters(in: .newlines)
        return value.isEmpty ? nil : value
        #else
        return nil
        #endif
    }

    /// The aliases in `keytool -list -v` output ("Alias name: upload").
    public static func aliases(inKeytoolOutput output: String) -> [String] {
        output.split(whereSeparator: \.isNewline).compactMap { line in
            let text = line.trimmingCharacters(in: .whitespaces)
            guard text.hasPrefix("Alias name:") else { return nil }
            return text.dropFirst("Alias name:".count).trimmingCharacters(in: .whitespaces)
        }
    }

    /// The key to sign a release build with: `settings.keystore` and its alias (default its
    /// first key), with the passwords found (see `AndroidBuildSettings`). Throws with what to set
    /// when a password is missing.
    public static func resolve(_ settings: AndroidBuildSettings, toolchain: AndroidToolchain,
                               environment: [String: String] = ProcessInfo.processInfo.environment) throws -> AndroidSigningKey {
        guard let path = settings.keystore, !path.isEmpty else { throw GameExportError.androidSigning("No build.android.keystore") }
        let keystore = URL(fileURLWithPath: NSString(string: path).expandingTildeInPath)
        guard FileManager.default.fileExists(atPath: keystore.path) else {
            throw GameExportError.androidSigning("build.android.keystore \(keystore.path) doesn't exist. Make one with keytool -genkeypair "
                                                 + "-keystore <file>.jks -alias upload -keyalg RSA -keysize 4096 -validity 10000 (docs/Android.md)")
        }
        let storeVariable = settings.keystorePasswordVariable ?? defaultStorePasswordVariable
        let keyVariable = settings.keyPasswordVariable ?? defaultKeyPasswordVariable
        let alias0 = settings.keyAlias.flatMap { $0.isEmpty ? nil : $0 }
        guard let storePassword = password(variable: storeVariable, environment: environment, service: storeKeychainService, account: alias0) else {
            throw GameExportError.androidSigning("No password for the keystore \(keystore.lastPathComponent): set the environment variable "
                                                 + "\(storeVariable)\(CookPlatform.current == .macos ? ", or add it to the keychain: security add-generic-password -s \(storeKeychainService) -a \(alias0 ?? "<alias>") -w" : "")")
        }
        var alias = alias0
        if alias == nil {
            let listed = run([toolchain.javaTool("keytool"), "-list", "-v", "-keystore", keystore.path, "-storepass:env", "ACRO_KS_PASS"],
                             in: keystore.deletingLastPathComponent(), environment: ["ACRO_KS_PASS": storePassword])
            guard listed.succeeded else {
                throw GameExportError.androidSigning("keytool couldn't open \(keystore.lastPathComponent) (wrong password?): \(listed.output.suffix(300))")
            }
            alias = aliases(inKeytoolOutput: listed.output).first
            guard alias != nil else { throw GameExportError.androidSigning("The keystore \(keystore.lastPathComponent) has no key") }
        }
        let keyPassword = password(variable: keyVariable, environment: environment, service: keyKeychainService, account: alias) ?? storePassword
        return AndroidSigningKey(keystore: keystore, alias: alias!, storePassword: storePassword, keyPassword: keyPassword,
                                 title: "\(keystore.lastPathComponent) (\(alias!))", isDebug: false)
    }

    /// Signs `input` into `output` with `apksigner` (v2 and v3 signatures; the passwords go
    /// through the environment, not the command line).
    public static func signAPK(_ input: URL, to output: URL, key: AndroidSigningKey, toolchain: AndroidToolchain, minSdk: Int) throws {
        guard let apksigner = toolchain.apksigner else { throw GameExportError.androidToolchain(toolchain.problem ?? "No apksigner") }
        let signed = run([apksigner.path, "sign", "--ks", key.keystore.path, "--ks-key-alias", key.alias, "--ks-pass", "env:ACRO_KS_PASS",
                          "--key-pass", "env:ACRO_KEY_PASS", "--min-sdk-version", String(minSdk), "--out", output.path, input.path],
                         in: output.deletingLastPathComponent(), environment: environment(key, toolchain))
        guard signed.succeeded else { throw GameExportError.androidSigning("apksigner failed: \(signed.output.suffix(800))") }
    }

    /// Signs an App Bundle in place with `jarsigner` (what Play expects of an upload).
    public static func signBundle(_ bundle: URL, key: AndroidSigningKey, toolchain: AndroidToolchain) throws {
        let signed = run([toolchain.javaTool("jarsigner"), "-keystore", key.keystore.path, "-storepass:env", "ACRO_KS_PASS",
                          "-keypass:env", "ACRO_KEY_PASS", "-sigalg", "SHA256withRSA", "-digestalg", "SHA-256", bundle.path, key.alias],
                         in: bundle.deletingLastPathComponent(), environment: environment(key, toolchain))
        guard signed.succeeded else { throw GameExportError.androidSigning("jarsigner failed: \(signed.output.suffix(800))") }
    }

    static func environment(_ key: AndroidSigningKey, _ toolchain: AndroidToolchain) -> [String: String] {
        var environment = ["ACRO_KS_PASS": key.storePassword, "ACRO_KEY_PASS": key.keyPassword]
        // apksigner is a script that runs `java` from PATH.
        if let java = toolchain.javaBin {
            environment["PATH"] = java.path + ":" + (ProcessInfo.processInfo.environment["PATH"] ?? "/usr/bin:/bin")
            // Only a real JDK home (it has a `release` file): macOS's /usr/bin/java launcher hangs with JAVA_HOME=/usr.
            if java.lastPathComponent == "bin", FileManager.default.fileExists(atPath: java.deletingLastPathComponent().appendingPathComponent("release").path) {
                environment["JAVA_HOME"] = java.deletingLastPathComponent().path
            }
        }
        return environment
    }

    /// Runs a command with extra environment variables (secrets stay off the command line).
    static func run(_ arguments: [String], in folder: URL, environment: [String: String]) -> GameModuleBuilder.StepResult {
        #if os(macOS) || os(Linux)
        let start = Date()
        let process = Process()
        (process.executableURL, process.arguments) = GameModuleBuilder.launch(arguments)
        process.currentDirectoryURL = folder
        process.environment = ProcessInfo.processInfo.environment.merging(environment) { $1 }
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        process.standardInput = FileHandle.nullDevice  // a password prompt fails instead of waiting
        do {
            try process.run()
        } catch {
            return .init(succeeded: false, output: "Couldn't run \(arguments.first ?? ""): \(error)", seconds: 0)
        }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        return .init(succeeded: process.terminationStatus == 0, output: String(decoding: data, as: UTF8.self), seconds: Date().timeIntervalSince(start))
        #else
        return .init(succeeded: false, output: "Can't run processes on this platform", seconds: 0)
        #endif
    }
}

// MARK: - Export

extension GameExporter {
    /// The generated player package's manifest for Android: the game target and a `.dynamic`
    /// library product NativeActivity loads (`lib<Target>Player.so`), 16 KB-aligned.
    func androidPlayerManifest(engine: URL, identity: String) -> String {
        """
        // swift-tools-version: 6.0
        // Generated by GameExporter (Sources/Engine/Packaging/GameExporterAndroid.swift); rewritten on every export.
        // Links \(options.gameTarget) and Engine statically into one shared library that Android's NativeActivity loads.
        // Build with ENGINE_ANDROID=1 and --swift-sdk \(AndroidToolchain.swiftSDKTarget).
        import PackageDescription

        let package = Package(
            name: "\(options.gameTarget)Export",
            products: [.library(name: \(Self.literal(playerTarget)), type: .dynamic, targets: [\(Self.literal(playerTarget))])],
            dependencies: [.package(path: \(Self.literal(engine.path)))],
            targets: [
                .target(name: \(Self.literal(options.gameTarget)), dependencies: [.product(name: "Engine", package: \(Self.literal(identity)))],
                        path: \(Self.literal("Sources/\(options.gameTarget)"))),
                .target(name: \(Self.literal(playerTarget)),
                        dependencies: [\(Self.literal(options.gameTarget)), .product(name: "Engine", package: \(Self.literal(identity)))],
                        path: "Sources/Player",
                        // `@_extern(c)` in AndroidMain.swift.
                        swiftSettings: [.enableExperimentalFeature("Extern")],
                        // Google Play requires 16 KB page alignment (Android 15 devices with 16 KB pages).
                        linkerSettings: [.unsafeFlags(["-Xlinker", "-z", "-Xlinker", "max-page-size=16384"])]),
            ]
        )

        """
    }

    /// The player library's only source: `acro_android_main`, which NativeActivity's glue calls.
    func androidPlayerSource(entryDeclarations: String, callMain: String, callScripts: String) -> String {
        """
        // Generated by GameExporter (GameExporterAndroid.swift). The game module's entry points, linked in statically,
        // and the entry point Android's NativeActivity calls (through the engine's CAndroid glue) on the main thread.
        import Engine

        \(entryDeclarations)
        @_cdecl("acro_android_main")
        public func androidMain() {
            GamePlayer.androidMain(module: { GameModuleABI.callEntryPoints($0, main: \(callMain), scripts: \(callScripts)) })
        }

        """
    }

    /// The `minSdk` and `targetSdk` an export uses.
    static func androidSdkLevels(_ settings: AndroidBuildSettings, toolchain: AndroidToolchain) throws -> (min: Int, target: Int) {
        let minSdk = settings.minSdk ?? AndroidToolchain.minimumSdk
        guard minSdk >= AndroidToolchain.minimumSdk else {
            throw GameExportError.mobile("build.android.minSdk \(minSdk) is below \(AndroidToolchain.minimumSdk), the lowest the engine runs on")
        }
        let targetSdk = settings.targetSdk ?? max(toolchain.platformLevel ?? 35, minSdk)
        guard targetSdk >= minSdk else { throw GameExportError.mobile("build.android.targetSdk \(targetSdk) is below minSdk \(minSdk)") }
        return (minSdk, targetSdk)
    }

    /// Builds the player library with the Swift SDK for Android.
    func buildAndroid(toolchain: AndroidToolchain, progress: (@Sendable (String) -> Void)?) throws -> (library: URL, bundles: [URL], seconds: Double) {
        progress?("Building \(options.gameTarget) with Engine for Android (\(options.configuration.rawValue), \(AndroidToolchain.abi)) "
                  + "(in \(playerPackage.path): \((buildEnvironment + buildCommand).joined(separator: " ")))")
        let started = Date()
        let build = GameModuleBuilder.run(buildEnvironment + buildCommand, in: playerPackage)
        guard build.succeeded else { throw GameExportError.buildFailed(build.output) }
        progress?(String(format: "Built in %.1f s", build.seconds))
        _ = finishEngineBuild(since: started, progress: progress)
        let swift = toolchain.swift?.path ?? "swift"
        let shown = GameModuleBuilder.run(buildEnvironment + [swift, "build"] + buildFlags + ["--show-bin-path"], in: playerPackage)
        let file = "lib\(playerTarget).so"
        let config = options.configuration == .release ? "Release" : "Debug"
        let candidates = [shown.succeeded ? Self.lastAbsolutePath(in: shown.output).map { URL(fileURLWithPath: $0, isDirectory: true) } : nil,
                          scratchFolder.appendingPathComponent("out/Products/\(config)-android-aarch64", isDirectory: true),
                          scratchFolder.appendingPathComponent("\(AndroidToolchain.swiftSDKTarget)/\(options.configuration.rawValue)", isDirectory: true),
                          scratchFolder.appendingPathComponent(options.configuration.rawValue, isDirectory: true)]
            .compactMap { $0?.resolvingSymlinksInPath() }
        guard let bin = candidates.first(where: { FileManager.default.fileExists(atPath: $0.appendingPathComponent(file).path) }) else {
            throw GameExportError.missingProduct(candidates.first?.appendingPathComponent(file).path ?? file)
        }
        let bundles = ((try? FileManager.default.contentsOfDirectory(atPath: bin.path)) ?? [])
            .filter { $0.hasSuffix(".bundle") || $0.hasSuffix(".resources") }.sorted().map { bin.appendingPathComponent($0) }
        return (bin.appendingPathComponent(file), bundles, build.seconds)
    }

    /// Cooked: builds, stages, links, aligns and signs the APK and/or bundle.
    func runAndroid(cook: CookReport, start: Date, progress: (@Sendable (String) -> Void)?) throws -> GameExportReport {
        let fm = FileManager.default
        let android = options.android ?? AndroidExportOptions()
        let app = options.mobileApp ?? MobileAppMetadata(identifier: MobileAppMetadata.defaultIdentifier(for: options.name),
                                                        displayName: options.name)
        if let problem = AndroidManifest.packageNameProblem(app.identifier) { throw GameExportError.mobile(problem) }
        let versionCode = try AndroidManifest.versionCode(buildNumber: app.buildNumber, override: android.settings.versionCode)
        let toolchain = AndroidToolchain.find()
        if let problem = toolchain.problem { throw GameExportError.androidToolchain(problem) }
        if android.format.writesAAB, let problem = toolchain.bundleProblem { throw GameExportError.androidToolchain(problem) }
        let levels = try Self.androidSdkLevels(android.settings, toolchain: toolchain)
        // Signing first: a missing password fails before minutes of building.
        let key: AndroidSigningKey
        if options.configuration == .release, android.settings.keystore?.isEmpty == false {
            key = try AndroidSigning.resolve(android.settings, toolchain: toolchain)
        } else {
            key = try AndroidSigningKey.debug(toolchain: toolchain)
            if options.configuration == .release {
                progress?("Note: no build.android.keystore, so this release build is signed with the debug keystore "
                          + "(fine for testing; Google Play needs your own key: docs/Android.md, Signing)")
            }
        }

        let built = try buildAndroid(toolchain: toolchain, progress: progress)
        if let readelf = toolchain.ndkBin?.appendingPathComponent("llvm-readelf") {
            let headers = GameModuleBuilder.run([readelf.path, "-l", built.library.path], in: options.output)
            let alignments = AndroidPackager.loadAlignments(inReadelfOutput: headers.output)
            if headers.succeeded, let smallest = alignments.min(), smallest < 16384 {
                progress?("Warning: lib\(playerTarget).so has \(smallest)-byte segment alignment; Google Play requires 16 KB")
            }
        }

        // The pack (and region packs) beside the output, then staged.
        try fm.createDirectory(at: options.output, withIntermediateDirectories: true)
        var packs: [URL] = []
        for source in [cook.packPath] + (cook.regionPacks ?? []).map(\.file) {
            let destination = options.output.appendingPathComponent(source.pathLastComponent)
            try? fm.removeItem(at: destination)
            try fm.moveItem(at: URL(fileURLWithPath: source), to: destination)
            packs.append(destination)
        }
        let work = options.output.appendingPathComponent(".\(options.name)-android", isDirectory: true)
        try? fm.removeItem(at: work)
        try fm.createDirectory(at: work, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: work) }
        let stage = work.appendingPathComponent("stage", isDirectory: true)
        progress?("Staging lib/\(AndroidToolchain.abi)/ and assets/acro/")
        let resources = built.bundles.first { $0.lastPathComponent.hasPrefix("Acro_EngineCore.") }
            ?? built.bundles.first { $0.lastPathComponent.contains("EngineCore") }
        if resources == nil { progress?("Warning: no Acro_EngineCore resource bundle in the build: the app has no shaders or fonts") }
        guard let runtime = toolchain.swiftRuntimeLibraries else { throw GameExportError.androidToolchain(toolchain.problem ?? "No Swift SDK for Android") }
        let staged = try AndroidPackager.stage(at: stage, library: built.library, libraryName: playerTarget, runtimeFolder: runtime,
                                               libcxx: toolchain.libcxxShared, packs: packs, resourceBundle: resources,
                                               readelf: toolchain.ndkBin?.appendingPathComponent("llvm-readelf"),
                                               strip: toolchain.ndkBin?.appendingPathComponent("llvm-strip"))
        progress?("Libraries: \(staged.libraries.joined(separator: ", ")) (\(String(format: "%.1f MB", Double(staged.libraryBytes) / 1_048_576)))")

        // The manifest and the icon.
        var flats: [URL] = []
        if let icon = app.icon {
            let image = try MobileAppIcon.load(icon)
            if image.width != image.height || image.width < 512 {
                progress?("Note: the icon \(icon.lastPathComponent) is \(image.width) x \(image.height); a square 512 x 512 or larger PNG looks best")
            }
            let res = work.appendingPathComponent("res", isDirectory: true)
            let compiled = work.appendingPathComponent("compiled", isDirectory: true)
            try fm.createDirectory(at: compiled, withIntermediateDirectories: true)
            for (density, pixels) in AndroidPackager.iconSizes {
                let file = res.appendingPathComponent("mipmap-\(density)/ic_launcher.png")
                try fm.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
                try MobileAppIcon.render(image, size: pixels).writePNG(to: file)
                let compile = GameModuleBuilder.run([toolchain.aapt2!.path, "compile", "-o", compiled.path, file.path], in: work)
                guard compile.succeeded else { throw GameExportError.androidToolchain("aapt2 compile \(file.lastPathComponent) failed: \(compile.output.suffix(500))") }
            }
            flats = ((try? fm.contentsOfDirectory(atPath: compiled.path)) ?? []).sorted().map { compiled.appendingPathComponent($0) }
            progress?("Icon: \(icon.lastPathComponent) as \(AndroidPackager.iconSizes.map { "\($0.pixels)" }.joined(separator: ", ")) px mipmaps")
        }
        let manifest = work.appendingPathComponent("AndroidManifest.xml")
        try Data(AndroidManifest.xml(app: app, libraryName: playerTarget, versionCode: versionCode, minSdk: levels.min, targetSdk: levels.target,
                                     compileSdk: toolchain.platformLevel ?? levels.target, debuggable: options.configuration == .debug, hasIcon: !flats.isEmpty).utf8).write(to: manifest)

        func link(_ output: URL, proto: Bool) throws {
            let linked = GameModuleBuilder.run([toolchain.aapt2!.path, "link", "-o", output.path, "--manifest", manifest.path,
                                                "-I", toolchain.androidJar!.path, "-A", stage.appendingPathComponent("assets").path,
                                                // The pack is compressed already, and stored it can be read in place later.
                                                "-0", ".pack"] + (proto ? ["--proto-format"] : []) + flats.map(\.path), in: work)
            guard linked.succeeded else { throw GameExportError.androidToolchain("aapt2 link failed: \(linked.output.suffix(1500))") }
        }
        func zip(_ archive: URL, _ items: [String], in folder: URL, store: Bool) throws {
            let zipped = GameModuleBuilder.run(["zip", "-q", "-r"] + (store ? ["-0"] : []) + [archive.path] + items, in: folder)
            guard zipped.succeeded else { throw GameExportError.androidToolchain("zip failed (is zip installed?): \(zipped.output.suffix(500))") }
        }

        var apk: URL?
        if android.format.writesAPK {
            let unsigned = work.appendingPathComponent("unsigned.apk"), aligned = work.appendingPathComponent("aligned.apk")
            progress?("Linking the APK (aapt2), adding the libraries stored, aligning (zipalign -P 16) and signing with the \(key.title)")
            try link(unsigned, proto: false)
            try zip(unsigned, ["lib"], in: stage, store: true)
            let align = GameModuleBuilder.run([toolchain.zipalign!.path, "-f", "-P", "16", "4", unsigned.path, aligned.path], in: work)
            guard align.succeeded else { throw GameExportError.androidToolchain("zipalign failed: \(align.output.suffix(500))") }
            let file = options.output.appendingPathComponent("\(options.name).apk")
            try? fm.removeItem(at: file)
            try AndroidSigning.signAPK(aligned, to: file, key: key, toolchain: toolchain, minSdk: levels.min)
            try? fm.removeItem(at: options.output.appendingPathComponent("\(options.name).apk.idsig"))
            progress?("Wrote \(file.lastPathComponent) (\(String(format: "%.1f MB", Double(Self.size(of: file)) / 1_048_576)))")
            apk = file
        }
        var aab: URL?
        if android.format.writesAAB, let bundletool = toolchain.bundletool {
            progress?("Building the App Bundle (aapt2 --proto-format, bundletool) and signing it with the \(key.title)")
            let proto = work.appendingPathComponent("proto.apk")
            try link(proto, proto: true)
            let module = work.appendingPathComponent("module", isDirectory: true)
            try fm.createDirectory(at: module, withIntermediateDirectories: true)
            let unzipped = GameModuleBuilder.run(["unzip", "-q", "-o", proto.path, "-d", module.path], in: work)
            guard unzipped.succeeded else { throw GameExportError.androidToolchain("unzip failed: \(unzipped.output.suffix(500))") }
            // The bundle module layout: manifest/, resources.pb, res/, assets/, lib/.
            try fm.createDirectory(at: module.appendingPathComponent("manifest"), withIntermediateDirectories: true)
            try fm.moveItem(at: module.appendingPathComponent("AndroidManifest.xml"), to: module.appendingPathComponent("manifest/AndroidManifest.xml"))
            try fm.copyItem(at: stage.appendingPathComponent("lib"), to: module.appendingPathComponent("lib"))
            let items = ["manifest", "resources.pb", "assets", "lib"] + (fm.fileExists(atPath: module.appendingPathComponent("res").path) ? ["res"] : [])
            let base = work.appendingPathComponent("base.zip")
            try zip(base, items, in: module, store: false)
            let config = work.appendingPathComponent("BundleConfig.json")
            try Data(Self.androidBundleConfig.utf8).write(to: config)
            let file = options.output.appendingPathComponent("\(options.name).aab")
            try? fm.removeItem(at: file)
            let command = (bundletool.pathExtension == "jar" ? [toolchain.javaTool("java"), "-jar", bundletool.path] : [bundletool.path])
                + ["build-bundle", "--modules=\(base.path)", "--config=\(config.path)", "--output=\(file.path)"]
            let bundled = GameModuleBuilder.run(command, in: work)
            guard bundled.succeeded else { throw GameExportError.androidToolchain("bundletool build-bundle failed: \(bundled.output.suffix(1500))") }
            try AndroidSigning.signBundle(file, key: key, toolchain: toolchain)
            progress?("Wrote \(file.lastPathComponent) (\(String(format: "%.1f MB", Double(Self.size(of: file)) / 1_048_576)))")
            aab = file
        }

        guard let output = apk ?? aab else { throw GameExportError.androidToolchain("Nothing was written") }
        var report = GameExportReport(outputPath: output.path, executablePath: built.library.path, packPath: packs[0].path, cook: cook,
                                      buildSeconds: built.seconds, totalSeconds: 0, executableBytes: staged.libraryBytes,
                                      totalBytes: Self.size(of: output), linking: "static")
        report.cook.packPath = packs[0].path
        report.engineCache = engineCacheState
        report.bundleIdentifier = app.identifier
        report.signing = key.title
        report.apkPath = apk?.path
        report.aabPath = aab?.path
        report.totalSeconds = Date().timeIntervalSince(start)
        progress?(report.summary)
        return report
    }

    /// bundletool's BundleConfig.json: libraries stored and 16 KB-aligned in the APKs Play makes
    /// from the bundle, the pack stored.
    static let androidBundleConfig = """
        {"optimizations": {"uncompressNativeLibraries": {"enabled": true, "alignment": "PAGE_ALIGNMENT_16K"}},
         "compression": {"uncompressedGlob": ["assets/acro/*.pack"]}}
        """
}
#endif
