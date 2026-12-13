#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The project style (Roadmap 9C): `Assets/Project.style`, one JSON file (every key optional) that
// keeps a project's assets looking like they belong together.
//
// ```json
// {
//   "preset": "stylized",
//   "colors": "palette",
//   "palette": {"stone": "#7d7468", "wood": "#8c5a32", "gold": [0.85, 0.66, 0.22]},
//   "palettes": {"skin": {"light": "#e8b796", "dark": "#8a5a3c"}},
//   "saturation": [0.1, 0.9], "value": [0.1, 0.95],
//   "roughness": [0.3, 1], "metalness": "binary", "edgeWear": 0.4,
//   "texelDensity": 256,
//   "pixelArt": {"pixelsPerUnit": 16, "paletteLock": true},
//   "exclude": ["Imported/*", "Models/Logo.meshbuild"]
// }
// ```
//
// - **Colors** (display sRGB, "#rrggbb" or [r, g, b] 0...1). `colors` is `free` (left alone),
//   `range` (saturation and value clamped to `saturation` / `value`, HSV 0...1) or `palette`
//   (snapped to the nearest named color, by OKLab distance). A field's category picks its palette
//   from `palettes` (a mesh build part's `look` name or "metal", a character's region "skin",
//   "body", "legs", "accent", "eyes", a groom's "hair", cloth's "cloth", terrain layers'
//   "terrain", water's "water", weather's "sky"), else `palette`; water and sky only use a
//   palette of their own. With no palette to snap to, `range` rules apply.
// - **Surfaces**: `roughness` [min, max] clamps PBR roughness; `metalness` is `any`, `binary`
//   (0 or 1, split at 0.5) or `none` (always 0); `edgeWear` is the wear (0...1) mesh build look
//   parts get when they don't set one.
// - **Texel density**: `texelDensity` texture pixels per meter. Mesh build looks are generated at
//   the power of two closest to it over their `lookScale`; terrains with an automatic
//   `albedoSize` bake at it; `worldUV` textures and explicit terrain sizes more than twice off are
//   reported (`style.apply` rescales them).
// - **Pixel art** (2D projects): `pixelArt.pixelsPerUnit` for sprites and tile maps, sprite pivots
//   on whole pixels, and `paletteLock` snapping sprite palettes to `palette`.
// - **Opt-out**: `exclude` lists asset paths under `Assets/` (`*` matches any run of characters)
//   that keep their own look; `applyOnImport: false` makes the style a check only.
//
// Builders apply the style when they generate (their importers call
// `ImportContext.applyProjectStyle(to:)`, which reads this file as a dependency, so editing it
// reimports what it styles); the check (`AssetDatabase.styleCheck`, EngineMeshBuild) reports
// source files whose values the style changes, with the fix, and `style.apply` writes the fixes.
// Each builder's file type lists its styled fields once (`ProjectStyled.visitStyle`,
// ProjectStyle+Builders.swift): the hook and the check both run through it.

/// A color in a style file: "#rrggbb" or [r, g, b] (display sRGB 0...1). Written as "#rrggbb".
public struct StyleColor: Codable, Equatable, Hashable, Sendable, CustomStringConvertible {
    public var rgb: Vec3

    public init(_ rgb: Vec3) { self.rgb = rgb }

    public init?(hex: String) {
        guard let pixel = PixelColor(hex: hex) else { return nil }
        self.init(Vec3(Float(pixel.r), Float(pixel.g), Float(pixel.b)) / 255)
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let text = try? container.decode(String.self) {
            guard let color = StyleColor(hex: text) else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "'\(text)' isn't a #rrggbb color")
            }
            self = color
        } else {
            let values = try container.decode([Float].self)
            guard values.count >= 3 else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "a color needs [r, g, b]")
            }
            self.init(Vec3(values[0], values[1], values[2]))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(description)
    }

    /// "#rrggbb".
    public var description: String { Self.hex(rgb) }

    static func hex(_ c: Vec3) -> String {
        func byte(_ x: Float) -> Int { Int((min(max(x, 0), 1) * 255).rounded()) }
        return String(format: "#%02x%02x%02x", byte(c.x), byte(c.y), byte(c.z))
    }
}

/// The contents of `Assets/Project.style` (see the notes at the top of this file).
public struct ProjectStyle: Codable, Equatable, Sendable {
    /// The style file's path under `Assets/`.
    public static let fileName = "Project.style"
    public static let fileExtension = "style"

    public enum ColorMode: String, Codable, CaseIterable, Sendable {
        /// Colors are left alone.
        case free
        /// Saturation and value are clamped to `saturation` and `value`.
        case range
        /// Colors snap to the nearest palette color.
        case palette
    }

    public enum Metalness: String, Codable, CaseIterable, Sendable {
        /// Any metalness.
        case any
        /// 0 or 1 (split at 0.5): a surface is a metal or it isn't.
        case binary
        /// Always 0.
        case none
    }

    /// 2D settings.
    public struct PixelArt: Codable, Equatable, Sendable {
        /// Pixels per world unit for every sprite and tile map.
        public var pixelsPerUnit: Float?
        /// Sprite palettes snap to the project's `palette`.
        public var paletteLock: Bool?

        public init(pixelsPerUnit: Float? = nil, paletteLock: Bool? = nil) {
            self.pixelsPerUnit = pixelsPerUnit
            self.paletteLock = paletteLock
        }
    }

    /// The preset it started from (informational: the keys below are what counts).
    public var preset: String?
    /// How colors are styled (nil: `palette` when there is a palette, else `range`).
    public var colors: ColorMode?
    /// Named colors.
    public var palette: [String: StyleColor]
    /// Category → named colors, used instead of `palette` for that category's fields.
    public var palettes: [String: [String: StyleColor]]
    /// HSV saturation [min, max], 0...1 (`range` colors).
    public var saturation: Vec2?
    /// HSV value (brightness) [min, max], 0...1 (`range` colors).
    public var value: Vec2?
    /// PBR roughness [min, max].
    public var roughness: Vec2?
    public var metalness: Metalness?
    /// The wear mesh build look parts without a `wear` get (0...1).
    public var edgeWear: Float?
    /// Texture pixels per meter.
    public var texelDensity: Float?
    public var pixelArt: PixelArt?
    /// false: importers leave assets alone and the style is only checked (default true).
    public var applyOnImport: Bool?
    /// Asset paths under `Assets/` that keep their own look (`*` matches any characters).
    public var exclude: [String]

    public init(preset: String? = nil, colors: ColorMode? = nil, palette: [String: StyleColor] = [:],
                palettes: [String: [String: StyleColor]] = [:], saturation: Vec2? = nil, value: Vec2? = nil, roughness: Vec2? = nil,
                metalness: Metalness? = nil, edgeWear: Float? = nil, texelDensity: Float? = nil, pixelArt: PixelArt? = nil,
                applyOnImport: Bool? = nil, exclude: [String] = []) {
        self.preset = preset
        self.colors = colors
        self.palette = palette
        self.palettes = palettes
        self.saturation = saturation
        self.value = value
        self.roughness = roughness
        self.metalness = metalness
        self.edgeWear = edgeWear
        self.texelDensity = texelDensity
        self.pixelArt = pixelArt
        self.applyOnImport = applyOnImport
        self.exclude = exclude
    }

    /// The file's keys.
    public static let keys = ["preset", "colors", "palette", "palettes", "saturation", "value", "roughness", "metalness", "edgeWear",
                       "texelDensity", "pixelArt", "applyOnImport", "exclude"]

    private enum CodingKeys: String, CodingKey {
        case preset, colors, palette, palettes, saturation, value, roughness, metalness, edgeWear, texelDensity, pixelArt
        case applyOnImport, exclude
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(preset: try c.decodeIfPresent(String.self, forKey: .preset),
                  colors: try c.decodeIfPresent(ColorMode.self, forKey: .colors),
                  palette: try c.decodeIfPresent([String: StyleColor].self, forKey: .palette) ?? [:],
                  palettes: try c.decodeIfPresent([String: [String: StyleColor]].self, forKey: .palettes) ?? [:],
                  saturation: try c.decodeIfPresent(Vec2.self, forKey: .saturation),
                  value: try c.decodeIfPresent(Vec2.self, forKey: .value),
                  roughness: try c.decodeIfPresent(Vec2.self, forKey: .roughness),
                  metalness: try c.decodeIfPresent(Metalness.self, forKey: .metalness),
                  edgeWear: try c.decodeIfPresent(Float.self, forKey: .edgeWear),
                  texelDensity: try c.decodeIfPresent(Float.self, forKey: .texelDensity),
                  pixelArt: try c.decodeIfPresent(PixelArt.self, forKey: .pixelArt),
                  applyOnImport: try c.decodeIfPresent(Bool.self, forKey: .applyOnImport),
                  exclude: try c.decodeIfPresent([String].self, forKey: .exclude) ?? [])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encodeIfPresent(preset, forKey: .preset)
        try c.encodeIfPresent(colors, forKey: .colors)
        if !palette.isEmpty { try c.encode(palette, forKey: .palette) }
        if !palettes.isEmpty { try c.encode(palettes, forKey: .palettes) }
        try c.encodeIfPresent(saturation, forKey: .saturation)
        try c.encodeIfPresent(value, forKey: .value)
        try c.encodeIfPresent(roughness, forKey: .roughness)
        try c.encodeIfPresent(metalness, forKey: .metalness)
        try c.encodeIfPresent(edgeWear, forKey: .edgeWear)
        try c.encodeIfPresent(texelDensity, forKey: .texelDensity)
        try c.encodeIfPresent(pixelArt, forKey: .pixelArt)
        try c.encodeIfPresent(applyOnImport, forKey: .applyOnImport)
        if !exclude.isEmpty { try c.encode(exclude, forKey: .exclude) }
    }

    public static func decode(_ data: Data) throws -> ProjectStyle { try AssetJSON.decoder().decode(ProjectStyle.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    // MARK: Rules

    /// How colors are styled.
    public var colorMode: ColorMode { colors ?? (palette.isEmpty ? .range : .palette) }

    /// Whether `path` (under `Assets/`) is in `exclude`.
    public func excludes(_ path: String) -> Bool {
        exclude.contains { Self.matches(pattern: $0.trimmingCharacters(in: .whitespaces), path) }
    }

    /// `*` matches any run of characters (slashes included); a pattern ending in "/" matches the folder's files.
    static func matches(pattern: String, _ path: String) -> Bool {
        let pattern = pattern.hasPrefix("Assets/") ? String(pattern.dropFirst("Assets/".count)) : pattern
        if pattern.hasSuffix("/") { return path.hasPrefix(pattern) }
        let p = Array(pattern), s = Array(path)
        var memo: [Int: Bool] = [:]
        func match(_ i: Int, _ j: Int) -> Bool {
            if let hit = memo[i * (s.count + 1) + j] { return hit }
            let result: Bool
            if i == p.count {
                result = j == s.count
            } else if p[i] == "*" {
                result = match(i + 1, j) || (j < s.count && match(i, j + 1))
            } else {
                result = j < s.count && p[i] == s[j] && match(i + 1, j + 1)
            }
            memo[i * (s.count + 1) + j] = result
            return result
        }
        return match(0, 0)
    }

    /// The named colors a category's fields snap to: `palettes[category]`, else `palette` when
    /// `fallsBack` (nil when there are none).
    public func paletteColors(for category: String?, fallsBack: Bool = true) -> [String: StyleColor]? {
        if let category, let own = palettes[category], !own.isEmpty { return own }
        return fallsBack && !palette.isEmpty ? palette : nil
    }

    /// The side of a generated texture covering `meters` at `texelDensity` (the power of two
    /// closest to it, 64...2048), or nil without a density.
    public func textureResolution(covering meters: Float) -> Int? {
        guard let density = texelDensity, density.isFinite, density > 0, meters.isFinite, meters > 0 else { return nil }
        return Self.powerOfTwo(density * meters, in: 64...2048)
    }

    static func powerOfTwo(_ pixels: Float, in range: ClosedRange<Int>) -> Int {
        let exponent = Int(log2(max(pixels, 1)).rounded())
        return min(max(1 << min(max(exponent, 0), 16), range.lowerBound), range.upperBound)
    }

    /// Problems with the style itself (the importer's warnings). `json`: the file, for unknown keys.
    public func problems(json: JSONValue? = nil) -> [String] {
        var problems: [String] = []
        if case .object(let keys)? = json {
            for key in keys.keys.sorted() where !Self.keys.contains(key) {
                problems.append("unknown key '\(key)' (keys: \(Self.keys.joined(separator: ", ")))")
            }
        }
        if let preset, ProjectStylePreset(rawValue: preset) == nil {
            problems.append("unknown preset '\(preset)' (presets: \(ProjectStylePreset.allCases.map(\.rawValue).joined(separator: ", ")))")
        }
        for (name, range) in [("saturation", saturation), ("value", value), ("roughness", roughness)] {
            guard let range else { continue }
            if !(range.x >= 0 && range.y <= 1 && range.x <= range.y) { problems.append("\(name) must be [min, max] within 0...1") }
        }
        if colors == .palette && palette.isEmpty && palettes.isEmpty { problems.append("colors is 'palette' but there is no palette") }
        if let edgeWear, !(0...1).contains(edgeWear) { problems.append("edgeWear must be 0...1") }
        if let texelDensity, !(texelDensity.isFinite && texelDensity > 0) { problems.append("texelDensity must be pixels per meter > 0") }
        if let ppu = pixelArt?.pixelsPerUnit, !(ppu.isFinite && ppu > 0) { problems.append("pixelArt.pixelsPerUnit must be > 0") }
        if pixelArt?.paletteLock == true && palette.isEmpty { problems.append("pixelArt.paletteLock needs a palette") }
        if colorMode == .palette, let saturation, let value {
            for (name, color) in palette.sorted(by: { $0.key < $1.key }) {
                let hsv = StyleColorMath.hsv(color.rgb)
                if hsv.y < saturation.x - 0.02 || hsv.y > saturation.y + 0.02 || hsv.z < value.x - 0.02 || hsv.z > value.y + 0.02 {
                    problems.append("palette color '\(name)' \(color) is outside the saturation or value range")
                }
            }
        }
        return problems
    }
}

/// Ready-made styles (`style.presets`, `style.set {preset}`).
public enum ProjectStylePreset: String, CaseIterable, Codable, Sendable {
    /// Physically plausible: albedo kept out of pure black and white, metal or not, light wear, fine textures.
    case realistic
    /// Hand-painted: a warm palette, matte surfaces, chunky worn edges, soft low-resolution textures.
    case stylized
    /// Low-poly flat: a flat palette, no metal, no wear, no textures to speak of.
    case lowPoly
    /// Pixel art (2D): the PICO-8 palette locked on sprites, 16 pixels per unit, pivots on whole pixels.
    case pixelArt

    public var summary: String {
        switch self {
        case .realistic: "Physically plausible albedo (saturation ≤ 0.85, value 0.1-0.94), binary metalness, light edge wear (0.25), 512 px/m"
        case .stylized: "Hand-painted: a 20-color palette, matte (roughness 0.3-1), chunky edge wear (0.4), 256 px/m"
        case .lowPoly: "Low-poly flat: a 16-color flat palette, rough (0.7-1), no metal, no wear"
        case .pixelArt: "Pixel art: the PICO-8 palette locked on sprites, 16 pixels per unit, pivots on whole pixels"
        }
    }

    public var style: ProjectStyle {
        func palette(_ entries: KeyValuePairs<String, String>) -> [String: StyleColor] {
            Dictionary(uniqueKeysWithValues: entries.map { ($0.key, StyleColor(hex: $0.value)!) })
        }
        switch self {
        case .realistic:
            return ProjectStyle(preset: rawValue, colors: .range, saturation: Vec2(0, 0.85), value: Vec2(0.1, 0.94),
                                roughness: Vec2(0.05, 1), metalness: .binary, edgeWear: 0.25, texelDensity: 512)
        case .stylized:
            return ProjectStyle(preset: rawValue, colors: .palette, palette: palette([
                "ink": "#2b2233", "shadow": "#4a3f55", "stone": "#7d7468", "stoneLight": "#a39a88", "earth": "#6b4a2f",
                "wood": "#8c5a32", "woodLight": "#b5824f", "moss": "#5f7f3a", "leaf": "#86a845", "sand": "#d8c08a",
                "cream": "#efe3c8", "sky": "#6fa8d6", "water": "#3f78a8", "deepBlue": "#2d4a7a", "plum": "#7a3f6e",
                "red": "#b23a30", "orange": "#d9772e", "gold": "#d8a838", "steel": "#9aa3ad", "iron": "#4e555e",
            ]), saturation: Vec2(0.05, 0.9), value: Vec2(0.1, 0.95), roughness: Vec2(0.3, 1), metalness: .binary, edgeWear: 0.4,
                                texelDensity: 256)
        case .lowPoly:
            return ProjectStyle(preset: rawValue, colors: .palette, palette: palette([
                "night": "#22223b", "slate": "#4a4e69", "mist": "#9a8c98", "sand": "#f2e9e4", "grass": "#6a994e",
                "forest": "#386641", "lime": "#a7c957", "soil": "#7f5539", "clay": "#b08968", "sea": "#219ebc",
                "deep": "#023047", "sun": "#ffb703", "fire": "#fb8500", "berry": "#c1121f", "snow": "#f8f9fa", "rock": "#6c757d",
            ]), roughness: Vec2(0.7, 1), metalness: ProjectStyle.Metalness.none, edgeWear: 0, texelDensity: 64)
        case .pixelArt:
            return ProjectStyle(preset: rawValue, colors: .palette, palette: Self.pico8Palette, roughness: Vec2(0.8, 1),
                                metalness: ProjectStyle.Metalness.none, pixelArt: .init(pixelsPerUnit: 16, paletteLock: true))
        }
    }

    /// PICO-8's 16 colors by name.
    static var pico8Palette: [String: StyleColor] {
        let names = ["black", "darkBlue", "darkPurple", "darkGreen", "brown", "darkGray", "lightGray", "white",
                     "red", "orange", "yellow", "green", "blue", "lavender", "pink", "peach"]
        return Dictionary(uniqueKeysWithValues: zip(names, PixelPalette.pico8.colors).map { name, pixel in
            (name, StyleColor(Vec3(Float(pixel.r), Float(pixel.g), Float(pixel.b)) / 255))
        })
    }
}

// MARK: - Color math

/// HSV and OKLab for the style rules (display sRGB in, 0...1).
public enum StyleColorMath {
    /// Hue 0...1, saturation, value.
    public static func hsv(_ c: Vec3) -> Vec3 {
        let r = min(max(c.x, 0), 1), g = min(max(c.y, 0), 1), b = min(max(c.z, 0), 1)
        let high = max(r, g, b), low = min(r, g, b), d = high - low
        var h: Float = 0
        if d > 1e-6 {
            if high == r { h = (g - b) / d + (g < b ? 6 : 0) } else if high == g { h = (b - r) / d + 2 } else { h = (r - g) / d + 4 }
            h /= 6
        }
        return Vec3(h, high > 1e-6 ? d / high : 0, high)
    }

    public static func rgb(hsv: Vec3) -> Vec3 {
        let h = (hsv.x - floorf(hsv.x)) * 6, s = hsv.y, v = hsv.z
        let i = Int(h) % 6, f = h - floorf(h)
        let p = v * (1 - s), q = v * (1 - s * f), t = v * (1 - s * (1 - f))
        switch i {
        case 0: return Vec3(v, t, p)
        case 1: return Vec3(q, v, p)
        case 2: return Vec3(p, v, t)
        case 3: return Vec3(p, q, v)
        case 4: return Vec3(t, p, v)
        default: return Vec3(v, p, q)
        }
    }

    /// OKLab of a display sRGB color (perceptual: distances read as how different colors look).
    public static func oklab(_ c: Vec3) -> Vec3 {
        let l = linear(c)
        let lms = Vec3(0.4122214708 * l.x + 0.5363325363 * l.y + 0.0514459929 * l.z,
                       0.2119034982 * l.x + 0.6806995451 * l.y + 0.1073969566 * l.z,
                       0.0883024619 * l.x + 0.2817188376 * l.y + 0.6299787005 * l.z)
        let r = Vec3(cbrtf(lms.x), cbrtf(lms.y), cbrtf(lms.z))
        return Vec3(0.2104542553 * r.x + 0.7936177850 * r.y - 0.0040720468 * r.z,
                    1.9779984951 * r.x - 2.4285922050 * r.y + 0.4505937099 * r.z,
                    0.0259040371 * r.x + 0.7827717662 * r.y - 0.8086757660 * r.z)
    }

    /// Linear from display sRGB.
    public static func linear(_ c: Vec3) -> Vec3 { MeshBuildColor.linear(fromSRGB: c) }

    /// Display sRGB from linear.
    public static func srgb(fromLinear c: Vec3) -> Vec3 {
        func f(_ x: Float) -> Float {
            let x = min(max(x, 0), 1)
            return x <= 0.0031308 ? x * 12.92 : 1.055 * powf(x, 1 / 2.4) - 0.055
        }
        return Vec3(f(c.x), f(c.y), f(c.z))
    }

    /// The largest difference of one channel.
    public static func maxDifference(_ a: Vec3, _ b: Vec3) -> Float { pointwiseMax(a - b, b - a).max() }

    /// The palette color closest to `c` by OKLab distance: its name, color and the distance.
    public static func nearest(_ c: Vec3, in palette: [String: StyleColor]) -> (name: String, color: Vec3, distance: Float)? {
        let lab = oklab(c)
        var best: (name: String, color: Vec3, distance: Float)?
        for (name, entry) in palette.sorted(by: { $0.key < $1.key }) {
            let d = length(oklab(entry.rgb) - lab)
            if best == nil || d < best!.distance { best = (name, entry.rgb, d) }
        }
        return best
    }
}

// MARK: - Issues and the visitor

/// Where a styled value sits in its file: keys and indices ("parts", 2, "color").
public struct StylePath: Codable, Hashable, Sendable, CustomStringConvertible, ExpressibleByArrayLiteral {
    public enum Key: Hashable, Sendable, ExpressibleByStringLiteral {
        case key(String)
        case index(Int)
        public init(stringLiteral value: String) { self = .key(value) }
    }

    public var keys: [Key]

    public init(_ keys: [Key]) { self.keys = keys }
    public init(arrayLiteral elements: Key...) { keys = elements }

    public static func + (path: StylePath, key: Key) -> StylePath { StylePath(path.keys + [key]) }

    /// "parts[2].color".
    public var description: String {
        var text = ""
        for key in keys {
            switch key {
            case .key(let name): text += text.isEmpty ? name : "." + name
            case .index(let i): text += "[\(i)]"
            }
        }
        return text
    }

    public init(from decoder: any Decoder) throws {
        var container = try decoder.unkeyedContainer()
        var keys: [Key] = []
        while !container.isAtEnd {
            if let i = try? container.decode(Int.self) { keys.append(.index(i)) } else { keys.append(.key(try container.decode(String.self))) }
        }
        self.keys = keys
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.unkeyedContainer()
        for key in keys {
            switch key {
            case .key(let name): try container.encode(name)
            case .index(let i): try container.encode(i)
            }
        }
    }

    /// `json` with the value at this path set to `value` (objects and arrays on the way are made as needed).
    public func setting(_ value: JSONValue, in json: JSONValue) -> JSONValue {
        func set(_ node: JSONValue, _ rest: ArraySlice<Key>) -> JSONValue {
            guard let key = rest.first else { return value }
            switch key {
            case .key(let name):
                var object: [String: JSONValue] = [:]
                if case .object(let existing) = node { object = existing }
                object[name] = set(object[name] ?? .null, rest.dropFirst())
                return .object(object)
            case .index(let i):
                guard case .array(var array) = node, array.indices.contains(i) else { return node }
                array[i] = set(array[i], rest.dropFirst())
                return .array(array)
            }
        }
        return set(json, keys[...])
    }
}

/// A value that doesn't match the project style.
public struct StyleIssue: Codable, Equatable, Sendable {
    public enum Severity: String, Codable, CaseIterable, Comparable, Sendable {
        /// A small difference (the importer applies it anyway).
        case info
        case warning
        /// Far from the style.
        case error

        private var rank: Int { Self.allCases.firstIndex(of: self)! }
        public static func < (a: Severity, b: Severity) -> Bool { a.rank < b.rank }
    }

    public enum Rule: String, Codable, CaseIterable, Sendable {
        case palette, saturation, value, roughness, metalness, edgeWear, texelDensity, pixelsPerUnit, pixelGrid, paletteLock
    }

    /// The asset's path under `Assets/`.
    public var asset: String
    /// The field ("parts[2].color").
    public var field: String
    public var path: StylePath
    public var rule: Rule
    public var severity: Severity
    public var message: String
    /// The value in the file.
    public var value: JSONValue
    /// The value the style gives it (what `style.apply` writes).
    public var fix: JSONValue
}

/// What a file type's `visitStyle` calls for each styled field. With `writes` it changes the
/// values (the importer hook, `applyStyle`); either way it records an issue for every value the
/// style changes (`issues`).
public struct StyleVisitor {
    public let style: ProjectStyle
    /// The asset's path under `Assets/`.
    public let asset: String
    public let writes: Bool
    /// The pixel size of a texture a field names (path under `Assets/` or "asset:<id>"), for
    /// texel density checks; nil skips them (importers).
    public var textureSize: ((String) -> SIMD2<Int>?)?
    public private(set) var issues: [StyleIssue] = []

    public init(style: ProjectStyle, asset: String, writes: Bool, textureSize: ((String) -> SIMD2<Int>?)? = nil) {
        self.style = style
        self.asset = asset
        self.writes = writes
        self.textureSize = textureSize
    }

    private mutating func report<V: Encodable, F: Encodable>(_ rule: StyleIssue.Rule, _ path: StylePath, _ severity: StyleIssue.Severity,
                                                              _ message: String, value: V, fix: F) {
        issues.append(StyleIssue(asset: asset, field: path.description, path: path, rule: rule, severity: severity,
                                 message: "\(path): \(message)", value: (try? AssetJSON.value(value)) ?? .null,
                                 fix: (try? AssetJSON.value(fix)) ?? .null))
    }

    /// Rounded to 3 decimals, as fixes are written.
    static func rounded(_ v: Vec3) -> Vec3 { (v * 1000).rounded(.toNearestOrEven) / 1000 }
    static func rounded(_ x: Float) -> Float { (x * 1000).rounded() / 1000 }

    /// A display (sRGB 0...1) color. `category` picks a palette (see the notes at the top of
    /// the file); `fallsBack: false` uses only that category's own palette.
    public mutating func color(_ c: inout Vec3, at path: StylePath, category: String? = nil, fallsBack: Bool = true) {
        if let fixed = styledColor(c, at: path, category: category, fallsBack: fallsBack), writes { c = fixed }
    }

    /// A linear RGBA color (materials' `baseColor`), styled as its display color; alpha stays.
    public mutating func linearColor(_ c: inout Vec4, at path: StylePath, category: String? = nil) {
        let display = StyleColorMath.srgb(fromLinear: Vec3(c.x, c.y, c.z))
        guard let fixed = styledValue(display, category: category, fallsBack: true) else { return }
        // Five decimals: linear values near black move the display color a lot.
        let linear = (StyleColorMath.linear(fixed) * 100_000).rounded(.toNearestOrAwayFromZero) / 100_000
        let styled = Vec4(linear.x, linear.y, linear.z, c.w)
        if let message = colorMessage(display, fixed, category: category) {
            report(message.rule, path, message.severity, message.text, value: c, fix: styled)
        }
        if writes { c = styled }
    }

    /// A linear RGB color (water, fog), styled as its display color.
    public mutating func linearColor(_ c: inout Vec3, at path: StylePath, category: String? = nil, fallsBack: Bool = true) {
        let display = StyleColorMath.srgb(fromLinear: c)
        guard let fixed = styledValue(display, category: category, fallsBack: fallsBack) else { return }
        let styled = (StyleColorMath.linear(fixed) * 100_000).rounded(.toNearestOrAwayFromZero) / 100_000
        if let message = colorMessage(display, fixed, category: category, fallsBack: fallsBack) {
            report(message.rule, path, message.severity, message.text, value: c, fix: styled)
        }
        if writes { c = styled }
    }

    private typealias ColorMessage = (rule: StyleIssue.Rule, severity: StyleIssue.Severity, text: String)

    /// The styled color, or nil when `c` already matches; reports the difference.
    private mutating func styledColor(_ c: Vec3, at path: StylePath, category: String?, fallsBack: Bool) -> Vec3? {
        guard let fixed = styledValue(c, category: category, fallsBack: fallsBack) else { return nil }
        let rounded = Self.rounded(fixed)
        if let message = colorMessage(c, fixed, category: category, fallsBack: fallsBack) {
            report(message.rule, path, message.severity, message.text, value: c, fix: rounded)
        }
        return rounded
    }

    private func styledValue(_ c: Vec3, category: String?, fallsBack: Bool) -> Vec3? {
        if style.colorMode == .palette, let palette = style.paletteColors(for: category, fallsBack: fallsBack),
           let nearest = StyleColorMath.nearest(c, in: palette) {
            return StyleColorMath.maxDifference(nearest.color, c) <= 1.0 / 255 ? nil : nearest.color
        }
        guard style.colorMode != .free, style.saturation != nil || style.value != nil else { return nil }
        var hsv = StyleColorMath.hsv(c)
        let tolerance: Float = 0.005
        var changed = false
        if let s = style.saturation, hsv.y < s.x - tolerance || hsv.y > s.y + tolerance {
            hsv.y = min(max(hsv.y, s.x), s.y)
            changed = true
        }
        if let v = style.value, hsv.z < v.x - tolerance || hsv.z > v.y + tolerance {
            hsv.z = min(max(hsv.z, v.x), v.y)
            changed = true
        }
        return changed ? StyleColorMath.rgb(hsv: hsv) : nil
    }

    private func colorMessage(_ c: Vec3, _ fixed: Vec3, category: String?, fallsBack: Bool = true) -> ColorMessage? {
        let distance = length(StyleColorMath.oklab(fixed) - StyleColorMath.oklab(c))
        let severity: StyleIssue.Severity = distance > 0.15 ? .error : distance > 0.04 ? .warning : .info
        let hex = StyleColor.hex(c)
        if style.colorMode == .palette, let palette = style.paletteColors(for: category, fallsBack: fallsBack),
           let nearest = StyleColorMath.nearest(c, in: palette) {
            let which = category.flatMap { style.palettes[$0] != nil ? "the \($0) palette" : nil } ?? "the palette"
            return (.palette, severity, "\(hex) isn't in \(which); nearest is '\(nearest.name)' \(StyleColor.hex(nearest.color)) "
                + "(difference \(String(format: "%.3f", distance)))")
        }
        let before = StyleColorMath.hsv(c), after = StyleColorMath.hsv(fixed)
        let rule: StyleIssue.Rule = abs(before.y - after.y) >= abs(before.z - after.z) ? .saturation : .value
        var parts: [String] = []
        if let s = style.saturation, abs(before.y - after.y) > 0.001 {
            parts.append("saturation \(String(format: "%.2f", before.y)) is outside \(String(format: "%.2f-%.2f", s.x, s.y))")
        }
        if let v = style.value, abs(before.z - after.z) > 0.001 {
            parts.append("value \(String(format: "%.2f", before.z)) is outside \(String(format: "%.2f-%.2f", v.x, v.y))")
        }
        return (rule, severity, "\(hex): \(parts.joined(separator: ", ")); styled \(StyleColor.hex(fixed))")
    }

    /// PBR roughness.
    public mutating func roughness(_ r: inout Float, at path: StylePath) {
        guard let range = style.roughness, r.isFinite else { return }
        let fixed = min(max(r, range.x), range.y)
        guard abs(fixed - r) > 0.001 else { return }
        let off = abs(fixed - r)
        report(.roughness, path, off > 0.3 ? .error : off > 0.1 ? .warning : .info,
               "roughness \(String(format: "%.2f", r)) is outside \(String(format: "%.2f-%.2f", range.x, range.y))", value: r, fix: Self.rounded(fixed))
        if writes { r = Self.rounded(fixed) }
    }

    /// PBR metalness.
    public mutating func metalness(_ m: inout Float, at path: StylePath) {
        let fixed: Float
        switch style.metalness ?? .any {
        case .any: return
        case .binary: fixed = m >= 0.5 ? 1 : 0
        case .none: fixed = 0
        }
        guard m.isFinite, abs(fixed - m) > 0.001 else { return }
        let rule = style.metalness == .binary ? "metal or not (0 or 1)" : "never metal"
        report(.metalness, path, abs(fixed - m) > 0.3 ? .warning : .info,
               "metalness \(String(format: "%.2f", m)) (the style is \(rule))", value: m, fix: fixed)
        if writes { m = fixed }
    }

    /// The wear of a part with a look (nil: none set): gets the style's `edgeWear`.
    public mutating func edgeWear(_ w: inout Float?, at path: StylePath) {
        guard w == nil, let wear = style.edgeWear, wear > 0 else { return }
        report(.edgeWear, path, .info, "no wear set; the style's edge wear is \(String(format: "%.2f", wear))", value: JSONValue.null, fix: wear)
        if writes { w = wear }
    }

    /// The side in pixels of a texture covering `meters` (0: automatic, which gets the style's
    /// density without an issue).
    public mutating func textureSide(_ side: inout Int, covering meters: Float, at path: StylePath) {
        guard let target = style.texelDensity, target > 0, meters.isFinite, meters > 0 else { return }
        let fixed = ProjectStyle.powerOfTwo(target * meters, in: 16...2048)
        if side == 0 {
            if writes { side = fixed }
            return
        }
        let density = Float(side) / meters
        let ratio = density / target
        guard ratio > 2 || ratio < 0.5, fixed != side else { return }
        report(.texelDensity, path, ratio > 4 || ratio < 0.25 ? .error : .warning,
               "\(side) px over \(String(format: "%.3g", meters)) m is \(Int(density.rounded())) px/m; the style's texel density is \(Int(target)) px/m",
               value: side, fix: fixed)
        if writes { side = fixed }
    }

    /// The repeats per meter of a `worldUV` texture: its pixels times this is its texel density.
    public mutating func textureScale(_ scale: inout Vec2, texture: String, worldUV: Bool, at path: StylePath) {
        guard worldUV, !texture.trimmingCharacters(in: .whitespaces).isEmpty, let target = style.texelDensity, target > 0,
              let size = textureSize?(texture), size.x > 0, size.y > 0 else { return }
        let density = Vec2(Float(size.x), Float(size.y)) * scale
        let ratio = max(density.x, density.y) / target
        guard ratio > 2 || ratio < 0.5 else { return }
        let fixed = Vec2(target / Float(size.x), target / Float(size.y))
        let rounded = Vec2((fixed.x * 1000).rounded() / 1000, (fixed.y * 1000).rounded() / 1000)
        report(.texelDensity, path, ratio > 4 || ratio < 0.25 ? .error : .warning,
               "'\(texture)' (\(size.x)x\(size.y)) repeats \(scale.x)x\(scale.y) per meter: \(Int(density.x.rounded())) px/m; "
                   + "the style's texel density is \(Int(target)) px/m", value: scale, fix: rounded)
        if writes { scale = rounded }
    }

    /// A sprite's or tile map's pixels per unit.
    public mutating func pixelsPerUnit(_ ppu: inout Float, at path: StylePath) {
        guard let target = style.pixelArt?.pixelsPerUnit, target > 0, abs(ppu - target) > 0.001 else { return }
        report(.pixelsPerUnit, path, .error, "\(ppu) pixels per unit; the style's is \(target)", value: ppu, fix: target)
        if writes { ppu = target }
    }

    /// A sprite's pivot (fractions of its `width` x `height` frame): on whole pixels in pixel art.
    public mutating func pixelPivot(_ pivot: inout Vec2, width: Int, height: Int, at path: StylePath) {
        guard style.pixelArt != nil, width > 0, height > 0 else { return }
        let pixels = pivot * Vec2(Float(width), Float(height))
        let snapped = pixels.rounded(.toNearestOrAwayFromZero)
        guard pointwiseMax(pixels - snapped, snapped - pixels).max() > 0.01 else { return }
        let fixed = snapped / Vec2(Float(width), Float(height))
        let rounded = Vec2((fixed.x * 10000).rounded() / 10000, (fixed.y * 10000).rounded() / 10000)
        report(.pixelGrid, path, .warning,
               "pivot [\(pivot.x), \(pivot.y)] is at pixel [\(pixels.x), \(pixels.y)], off the pixel grid", value: pivot, fix: rounded)
        if writes { pivot = rounded }
    }

    /// A sprite's palette: locked to the project palette with `pixelArt.paletteLock`.
    public mutating func pixelPalette(_ colors: inout [PixelColor], at path: StylePath) {
        guard style.pixelArt?.paletteLock == true, !style.palette.isEmpty else { return }
        for i in colors.indices {
            let pixel = colors[i]
            let c = Vec3(Float(pixel.r), Float(pixel.g), Float(pixel.b)) / 255
            guard let nearest = StyleColorMath.nearest(c, in: style.palette),
                  StyleColorMath.maxDifference(nearest.color, c) > 0.5 / 255 else { continue }
            let byte = (nearest.color * 255).rounded(.toNearestOrAwayFromZero)
            let fixed = PixelColor(UInt8(byte.x), UInt8(byte.y), UInt8(byte.z), pixel.a)
            report(.paletteLock, path + .index(i), nearest.distance > 0.04 ? .warning : .info,
                   "\(pixel) isn't in the locked palette; nearest is '\(nearest.name)' \(fixed)", value: pixel, fix: fixed)
            if writes { colors[i] = fixed }
        }
    }
}

/// A builder file type whose fields the project style applies to (ProjectStyle+Builders.swift).
public protocol ProjectStyled {
    /// Calls `visitor` with every styled field (paths as the file's keys).
    mutating func visitStyle(_ visitor: inout StyleVisitor)
    /// The file's contents (JSON by default).
    static func decodeForStyle(_ data: Data) throws -> Self
}

extension ProjectStyled where Self: Decodable {
    public static func decodeForStyle(_ data: Data) throws -> Self { try AssetJSON.decoder().decode(Self.self, from: data) }
}

extension ProjectStyled {
    /// The values in `self` that `style` changes, for the asset at `asset`.
    public func styleIssues(_ style: ProjectStyle, asset: String = "", textureSize: ((String) -> SIMD2<Int>?)? = nil) -> [StyleIssue] {
        var copy = self
        var visitor = StyleVisitor(style: style, asset: asset, writes: false, textureSize: textureSize)
        copy.visitStyle(&visitor)
        return visitor.issues
    }

    /// Applies `style`; returns what changed.
    @discardableResult
    public mutating func applyStyle(_ style: ProjectStyle, asset: String = "", textureSize: ((String) -> SIMD2<Int>?)? = nil) -> [StyleIssue] {
        var visitor = StyleVisitor(style: style, asset: asset, writes: true, textureSize: textureSize)
        visitStyle(&visitor)
        return visitor.issues
    }
}

// MARK: - Importers

extension ImportContext {
    /// The project style for the asset at `path` (default: this one), read from
    /// `Assets/Project.style` as a dependency (editing the style reimports the asset). nil when
    /// there is no readable style, it doesn't apply on import, or it excludes the asset.
    public func projectStyle(for path: String? = nil) -> ProjectStyle? {
        let depth = assetPath.split(separator: "/").count - 1
        guard let data = try? readDependency(relativePath: String(repeating: "../", count: max(depth, 0)) + ProjectStyle.fileName),
              let style = try? ProjectStyle.decode(data), style.applyOnImport ?? true, !style.excludes(path ?? assetPath) else { return nil }
        return style
    }

    /// The builder hook: applies the project style to `value` (a builder file's contents, of the
    /// asset at `path`, default this one) when there is one for it. Returns the style applied.
    @discardableResult
    public func applyProjectStyle<T: ProjectStyled>(to value: inout T, path: String? = nil) -> ProjectStyle? {
        guard let style = projectStyle(for: path) else { return nil }
        value.applyStyle(style, asset: path ?? assetPath)
        return style
    }
}

/// Imports `Assets/Project.style`: checks it (problems become warnings). It has no objects;
/// builders read it through `ImportContext.applyProjectStyle(to:)`.
public struct ProjectStyleImporter: AssetImporter {
    public init() {}

    public var name: String { "style" }
    public var fileExtensions: [String] { [ProjectStyle.fileExtension] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let data = try context.data()
        let style: ProjectStyle
        do { style = try ProjectStyle.decode(data) } catch {
            throw AssetError.unreadable("not a project style: \(error)")
        }
        if context.assetPath != ProjectStyle.fileName {
            context.warn("only Assets/\(ProjectStyle.fileName) styles the project; this file isn't used")
        }
        for problem in style.problems(json: try? AssetJSON.decoder().decode(JSONValue.self, from: data)) { context.warn(problem) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// The project style (`Assets/Project.style`), nil when there is none or it can't be read. Works in a cooked pack too.
    public func projectStyle() -> ProjectStyle? {
        guard let id = id(forPath: ProjectStyle.fileName), let data = try? fileData(of: id) else { return nil }
        return try? ProjectStyle.decode(data)
    }

    /// The project style for the asset at `path` when builders apply it (nil: none, check-only or excluded).
    public func projectStyle(applyingTo path: String) -> ProjectStyle? {
        guard let style = projectStyle(), style.applyOnImport ?? true, !style.excludes(path) else { return nil }
        return style
    }

    /// Writes `style` to `Assets/Project.style` (made or replaced; nil removes it) and rescans, which
    /// reimports every asset it styles. Returns the style file's import warnings.
    @discardableResult
    public func writeProjectStyle(_ style: ProjectStyle?) throws -> [String] {
        let url = project.url(forAssetPath: ProjectStyle.fileName)
        if let style {
            try style.fileData().write(to: url, options: .engineAtomic)
        } else if FileManager.default.fileExists(atPath: url.path) {
            try FileManager.default.removeItem(at: url)
            try? FileManager.default.removeItem(at: AssetSidecar.url(for: url))
        }
        let report = refresh()
        let path = ProjectStyle.fileName
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }
}
