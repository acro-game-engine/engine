#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Color vision filters (Roadmap 5C): correction for players with a color vision deficiency, and
// a simulation of it for designers (the editor's Scene view). Both are one 3x3 matrix on the
// final linear color, so they run at the end of the post pass (tonemap.frag) at no extra cost.
//
// - Simulation: Machado, Oliveira and Fernandes 2009, severity 1 (dichromacy), in linear RGB.
// - Correction ("daltonization", Fidaner et al. 2005): the colors the player can't tell apart
//   (the original minus its simulation) are moved into channels they can see: red-green errors
//   into green and blue for protanopia and deuteranopia, blue-yellow errors into red and green
//   for tritanopia. That is linear too: C = I + S (I - M).
//
// `ColorVisionFilter.apply` is the CPU mirror of the shader (tested against it on the GPU).

/// A color vision deficiency.
public enum ColorblindMode: String, Codable, CaseIterable, Sendable {
    case none
    /// Red-blind (no L cones): reds look dark, red and green are confused.
    case protanopia
    /// Green-blind (no M cones): the most common; red and green are confused.
    case deuteranopia
    /// Blue-blind (no S cones): blue and green, yellow and violet are confused.
    case tritanopia

    /// "Protanopia (red)", for menus.
    public var displayName: String {
        switch self {
        case .none: "Off"
        case .protanopia: "Protanopia (red)"
        case .deuteranopia: "Deuteranopia (green)"
        case .tritanopia: "Tritanopia (blue)"
        }
    }
}

/// A color filter applied to the final image: correction for a player (`simulate` false) or a
/// simulation of how someone with the deficiency sees it (`simulate` true).
public struct ColorVisionFilter: Equatable, Codable, Sendable {
    public var mode: ColorblindMode
    /// Show what someone with `mode` sees instead of correcting for them.
    public var simulate: Bool
    /// 0 (off) … 1 (full).
    public var strength: Float

    public init(_ mode: ColorblindMode = .none, simulate: Bool = false, strength: Float = 1) {
        self.mode = mode
        self.simulate = simulate
        self.strength = strength
    }

    public static let off = ColorVisionFilter()

    /// Whether it changes anything.
    public var isActive: Bool { mode != .none && strength > 0 }

    /// The code tonemap.frag reads (`pc.lut.z`): 0 none, 1–3 correct protanopia, deuteranopia,
    /// tritanopia, 4–6 simulate them.
    public var shaderCode: Int {
        guard isActive, let index = ColorblindMode.allCases.firstIndex(of: mode) else { return 0 }
        return index + (simulate ? 3 : 0)
    }

    /// The simulation matrix of `mode` (rows), Machado et al. 2009 at severity 1.
    public static func simulation(_ mode: ColorblindMode) -> [Vec3] {
        switch mode {
        case .none: [Vec3(1, 0, 0), Vec3(0, 1, 0), Vec3(0, 0, 1)]
        case .protanopia: [Vec3(0.152286, 1.052583, -0.204868), Vec3(0.114503, 0.786281, 0.099216), Vec3(-0.003882, -0.048116, 1.051998)]
        case .deuteranopia: [Vec3(0.367322, 0.860646, -0.227968), Vec3(0.280085, 0.672501, 0.047413), Vec3(-0.011820, 0.042940, 0.968881)]
        case .tritanopia: [Vec3(1.255528, -0.076749, -0.178779), Vec3(-0.078411, 0.930809, 0.147602), Vec3(0.004733, 0.691367, 0.303900)]
        }
    }

    /// The matrix (rows) the filter multiplies linear colors by at full strength.
    public var matrix: [Vec3] {
        let m = Self.simulation(mode)
        if simulate || mode == .none { return m }
        // Error = c - M c; correction adds S * error. Rows of S: tritanopia moves blue's error
        // into red and green; the others move red's into green and blue.
        let s: [Vec3] = mode == .tritanopia
            ? [Vec3(1, 0, 0.7), Vec3(0, 1, 0.7), Vec3(0, 0, 0)]
            : [Vec3(0, 0, 0), Vec3(0.7, 1, 0), Vec3(0.7, 0, 1)]
        let identity = [Vec3(1, 0, 0), Vec3(0, 1, 0), Vec3(0, 0, 1)]
        // I - M, by columns for the product.
        let e = (0..<3).map { r in identity[r] - m[r] }
        return (0..<3).map { r in
            let row = s[r]
            let product = Vec3((0..<3).reduce(Float(0)) { $0 + row[$1] * e[$1].x },
                               (0..<3).reduce(Float(0)) { $0 + row[$1] * e[$1].y },
                               (0..<3).reduce(Float(0)) { $0 + row[$1] * e[$1].z })
            return identity[r] + product
        }
    }

    /// `color` (linear RGB, 0…1) through the filter, clamped to 0…1, as tonemap.frag does.
    public func apply(_ color: Vec3) -> Vec3 {
        guard isActive else { return color }
        let color = Vec3(min(max(color.x, 0), 1), min(max(color.y, 0), 1), min(max(color.z, 0), 1))
        let m = matrix
        let filtered = Vec3(dot(m[0], color), dot(m[1], color), dot(m[2], color))
        let t = min(max(strength, 0), 1)
        let mixed = color + (filtered - color) * t
        return Vec3(min(max(mixed.x, 0), 1), min(max(mixed.y, 0), 1), min(max(mixed.z, 0), 1))
    }
}

/// What the player chose for the displayed image: a color vision correction and a brightness
/// offset. Games set `current` from their settings (the game UI layer does, from
/// `GameSettings`); `SceneRenderer` applies it to every frame it post-processes (turning
/// post-processing on for scenes without it), unless a renderer has its own `colorVision`.
public struct PlayerDisplaySettings: Equatable, Sendable {
    public var colorVision: ColorVisionFilter
    /// Exposure offset in EV (stops) on top of the scene's (−2…2; 0: as authored).
    public var brightness: Float

    public init(colorVision: ColorVisionFilter = .off, brightness: Float = 0) {
        self.colorVision = colorVision
        self.brightness = brightness
    }

    /// Whether it changes the image.
    public var isActive: Bool { colorVision.isActive || brightness != 0 }

    nonisolated(unsafe) public static var current = PlayerDisplaySettings()
}
