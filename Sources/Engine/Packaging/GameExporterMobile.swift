#if !os(WASI)
import Foundation
import EngineAssets
import EngineCore

// What every mobile export shares (GameExporterIOS.swift, GameExporterAndroid.swift): the app's
// identity resolved from `build.mobile` (`MobileAppMetadata`), and its icon drawn at the sizes a
// platform asks for (`MobileAppIcon`). A platform's exporter adds its own options next to
// `GameExportOptions.mobileApp` (`GameExportOptions.ios`, `.android`), writes its own manifest from the
// metadata (Info.plist, AndroidManifest.xml) and signs in its own way.

/// The app's identity for a mobile export: `build.mobile` with the defaults filled in and checked.
public struct MobileAppMetadata: Equatable, Sendable, Codable {
    /// Reverse-DNS ("com.example.mygame"): the iOS bundle identifier, the Android application id.
    public var identifier: String
    /// The name under the icon.
    public var displayName: String
    /// The version players see ("1.0").
    public var version: String
    /// The build number ("1").
    public var buildNumber: String
    public var orientation: MobileOrientation
    /// The icon's source PNG (resolved), or nil for none.
    public var icon: URL?
    public var showsStatusBar: Bool

    public init(identifier: String, displayName: String, version: String = "1.0", buildNumber: String = "1",
                orientation: MobileOrientation = .landscape, icon: URL? = nil, showsStatusBar: Bool = false) {
        self.identifier = identifier
        self.displayName = displayName
        self.version = version
        self.buildNumber = buildNumber
        self.orientation = orientation
        self.icon = icon
        self.showsStatusBar = showsStatusBar
    }

    /// The default identifier for an app called `name`: "dev.acro." + its letters and digits in
    /// lowercase ("Sample Game!" → "dev.acro.samplegame").
    public static func defaultIdentifier(for name: String) -> String {
        var word = String(name.unicodeScalars.filter { $0.isASCII && CharacterSet.alphanumerics.contains($0) }.map(Character.init)).lowercased()
        if word.isEmpty { word = "game" }
        if word.first!.isNumber { word = "game" + word }
        return "dev.acro." + word
    }

    /// Why `identifier` can't be a bundle identifier, or nil: two or more dot-separated parts of
    /// ASCII letters, digits and hyphens (Android allows no hyphens and wants each part to start
    /// with a letter; its exporter checks that on top).
    public static func identifierProblem(_ identifier: String) -> String? {
        let parts = identifier.split(separator: ".", omittingEmptySubsequences: false)
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-")
        guard parts.count >= 2, parts.allSatisfy({ !$0.isEmpty }),
              identifier.unicodeScalars.allSatisfy({ $0 == "." || allowed.contains($0) }) else {
            return "'\(identifier)' isn't a valid app identifier: use reverse-DNS, letters, digits and hyphens in two or more "
                + "dot-separated parts (\"com.example.mygame\"; build.mobile.identifier in Project.json)"
        }
        return nil
    }

    /// Why `version` can't be a version or build number ("1", "1.2", "1.2.3": up to three
    /// dot-separated integers), or nil.
    static func versionProblem(_ version: String, field: String) -> String? {
        let parts = version.split(separator: ".", omittingEmptySubsequences: false)
        guard (1...3).contains(parts.count), parts.allSatisfy({ !$0.isEmpty && $0.allSatisfy(\.isASCII) && $0.allSatisfy(\.isNumber) }) else {
            return "build.mobile.\(field) '\(version)' must be one to three numbers separated by dots (\"1.2.3\")"
        }
        return nil
    }

    /// The metadata from `settings` for an app called `name` (`build.name`, else the project's).
    /// `icon` paths are relative to `projectRoot`, else to its `Assets/` folder. Throws when the
    /// identifier or a version is malformed or the icon is missing.
    public static func resolve(_ settings: MobileAppSettings?, name: String, projectRoot: URL) throws -> MobileAppMetadata {
        let settings = settings ?? MobileAppSettings()
        func nonEmpty(_ string: String?) -> String? {
            guard let trimmed = string?.trimmingCharacters(in: .whitespaces), !trimmed.isEmpty else { return nil }
            return trimmed
        }
        let identifier = nonEmpty(settings.identifier) ?? defaultIdentifier(for: name)
        if let problem = identifierProblem(identifier) { throw GameExportError.mobile(problem) }
        let version = nonEmpty(settings.version) ?? "1.0"
        let build = nonEmpty(settings.buildNumber) ?? "1"
        if let problem = versionProblem(version, field: "version") ?? versionProblem(build, field: "buildNumber") {
            throw GameExportError.mobile(problem)
        }
        var icon: URL?
        if let path = nonEmpty(settings.icon) {
            let fm = FileManager.default
            let expanded = NSString(string: path).expandingTildeInPath
            let candidates = NSString(string: expanded).isAbsolutePath ? [URL(fileURLWithPath: expanded)]
                : [projectRoot.appendingPathComponent(expanded), projectRoot.appendingPathComponent("Assets").appendingPathComponent(expanded)]
            guard let found = candidates.first(where: { fm.fileExists(atPath: $0.path) }) else {
                throw GameExportError.mobile("build.mobile.icon '\(path)' doesn't exist (a PNG, relative to the project folder or Assets/)")
            }
            icon = found.standardizedFileURL
        }
        return MobileAppMetadata(identifier: identifier, displayName: nonEmpty(settings.displayName) ?? name, version: version,
                                 buildNumber: build, orientation: settings.orientation ?? .landscape, icon: icon,
                                 showsStatusBar: settings.showsStatusBar ?? false)
    }
}

/// App icons drawn from one source image (`build.mobile.icon`) at the sizes a platform needs.
public enum MobileAppIcon {
    /// Loads the icon's source image (PNG, JPEG or TGA).
    public static func load(_ url: URL) throws -> Image {
        let data = try Data(contentsOf: url)
        guard case .rgba8(let image) = try ImageDecoder.decodeAny(data) else {
            throw GameExportError.mobile("The app icon \(url.lastPathComponent) must be an 8-bit image (PNG, JPEG or TGA)")
        }
        return image
    }

    /// `image` scaled to `size` x `size` (box filter going down, bilinear going up; a non-square
    /// source is center-cropped to a square first). With `opaque`, transparent parts are filled
    /// with `background` (iOS app icons must have no alpha).
    public static func render(_ image: Image, size: Int, opaque: Bool = false, background: SIMD3<UInt8> = .zero) -> Image {
        let side = min(image.width, image.height)
        let x0 = (image.width - side) / 2, y0 = (image.height - side) / 2
        var pixels = [UInt8](repeating: 0, count: size * size * 4)
        let scale = Double(side) / Double(size)
        func sample(_ x: Int, _ y: Int) -> SIMD4<Double> {
            let i = ((y0 + min(max(y, 0), side - 1)) * image.width + x0 + min(max(x, 0), side - 1)) * 4
            return SIMD4(Double(image.pixels[i]), Double(image.pixels[i + 1]), Double(image.pixels[i + 2]), Double(image.pixels[i + 3]))
        }
        for y in 0..<size {
            for x in 0..<size {
                var color = SIMD4<Double>.zero
                if scale > 1 {
                    // Average the source pixels the target pixel covers (alpha-weighted, so
                    // transparent pixels' colors don't bleed in).
                    let sx0 = Int((Double(x) * scale).rounded(.down)), sx1 = max(sx0 + 1, Int((Double(x + 1) * scale).rounded(.up)))
                    let sy0 = Int((Double(y) * scale).rounded(.down)), sy1 = max(sy0 + 1, Int((Double(y + 1) * scale).rounded(.up)))
                    var weight = 0.0
                    for sy in sy0..<min(sy1, side) {
                        for sx in sx0..<min(sx1, side) {
                            let s = sample(sx, sy)
                            let a = s.w / 255
                            color += SIMD4(s.x * a, s.y * a, s.z * a, s.w)
                            weight += 1
                        }
                    }
                    color /= max(weight, 1)
                    let a = color.w / 255
                    if a > 0 { color = SIMD4(color.x / a, color.y / a, color.z / a, color.w) }
                } else {
                    let fx = (Double(x) + 0.5) * scale - 0.5, fy = (Double(y) + 0.5) * scale - 0.5
                    let ix = Int(fx.rounded(.down)), iy = Int(fy.rounded(.down))
                    let tx = fx - Double(ix), ty = fy - Double(iy)
                    let top = sample(ix, iy) * (1 - tx) + sample(ix + 1, iy) * tx
                    let bottom = sample(ix, iy + 1) * (1 - tx) + sample(ix + 1, iy + 1) * tx
                    color = top * (1 - ty) + bottom * ty
                }
                if opaque {
                    let a = color.w / 255
                    let back = SIMD3<Double>(Double(background.x), Double(background.y), Double(background.z))
                    color = SIMD4(color.x * a + back.x * (1 - a), color.y * a + back.y * (1 - a), color.z * a + back.z * (1 - a), 255)
                }
                let i = (y * size + x) * 4
                for c in 0..<4 { pixels[i + c] = UInt8(min(max(color[c].rounded(), 0), 255)) }
            }
        }
        return Image(width: size, height: size, pixels: pixels)
    }
}
#endif
