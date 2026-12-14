#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Hard-surface detail (EngineMeshBuild/MeshBuildCuts.swift, MeshBuildText.swift,
// MeshBuildDecals.swift): the `text` part fields' alignment and a `decal` part's `decal` object.
// Every key optional; files without them build exactly as before.
//
// ```json
// {"name": "Label", "shape": "text", "text": "CARGO 07", "height": 0.08, "depth": 0.01, "align": "center"}
// {"name": "Stripes", "shape": "decal", "parent": "Crate", "position": [0, 0.2, -0.5],
//  "decal": {"from": "front", "size": [0.6, 0.12], "shape": "stripe", "background": [0.05, 0.05, 0.05]},
//  "color": [0.95, 0.75, 0.1]}
// ```

/// How the lines of a `text` part line up with its origin.
public enum MeshBuildTextAlign: String, Codable, CaseIterable, Sendable {
    /// Lines start at the origin and run to the reader's right.
    case left
    /// Lines are centered on the origin (the default).
    case center
    /// Lines end at the origin.
    case right
}

/// The mark a `decal` draws when it has no `text` and no `texture`.
public enum MeshBuildDecalShape: String, Codable, CaseIterable, Sendable {
    /// Fills the decal's rectangle (a panel marking, a painted square).
    case rect
    /// A disc filling the rectangle (an ellipse when it isn't square).
    case circle
    /// Diagonal hazard stripes: the part's color, with `background` (or nothing) between them.
    case stripe
}

/// A direction in a part's space: a side of the model (`"front"`: -Z, `"back"`: +Z, `"left"`:
/// -X, `"right"`: +X, `"top"`: +Y, `"bottom"`: -Y) or `[x, y, z]`.
public struct MeshBuildDirection: Codable, Equatable, Sendable {
    /// The side's name, when the file gave one.
    public var side: String?
    /// The vector, when the file gave one.
    public var vector: Vec3?

    public init(side: String) { self.side = side }
    public init(_ vector: Vec3) { self.vector = vector }

    /// The side names and their directions.
    public static let sides: [(String, Vec3)] = [("front", Vec3(0, 0, -1)), ("back", Vec3(0, 0, 1)), ("left", Vec3(-1, 0, 0)),
                                                  ("right", Vec3(1, 0, 0)), ("top", Vec3(0, 1, 0)), ("bottom", Vec3(0, -1, 0))]

    /// The unit direction (nil: an unknown side, or a zero or non-finite vector).
    public var unit: Vec3? {
        if let side {
            let key = side.trimmingCharacters(in: .whitespaces).lowercased()
            return Self.sides.first { $0.0 == key }?.1
        }
        guard let v = vector, v.x.isFinite, v.y.isFinite, v.z.isFinite else { return nil }
        let l = (v.x * v.x + v.y * v.y + v.z * v.z).squareRoot()
        return l > 1e-6 ? v / l : nil
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let side = try? c.decode(String.self) { self.side = side } else { vector = try c.decode(Vec3.self) }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        if let side { try c.encode(side) } else { try c.encode(vector ?? Vec3(0, 0, -1)) }
    }
}

/// A `decal` part's projection and mark (`MeshBuildPart.decal`). The decal's look is the part's
/// own fields (`color`, `opacity`, `roughness`, `metallic`, `glow`, `texture` for a logo image with
/// alpha); its letters are the part's `text`, `font`, `align` and `lineSpacing`.
public struct MeshBuildDecal: Codable, Equatable, Sendable {
    /// The side it is projected from, in the decal part's space (nil: "front", so it lands on the
    /// first surface behind the decal's position, seen from -Z).
    public var from: MeshBuildDirection?
    /// Width and height across the projection, meters (nil: [0.2, 0.2]).
    public var size: Vec2?
    /// Degrees turned about the projection axis, counter-clockwise as seen from `from`.
    public var angle: Float?
    /// The mark without `text` or `texture` (nil: rect).
    public var shape: MeshBuildDecalShape?
    /// A stripe decal's stripes across its width (nil: 6).
    public var stripes: Int?
    /// [r, g, b] 0-1 sRGB painted behind the mark (between the stripes, around the letters, outside
    /// the circle); nil: nothing there (the surface shows through).
    public var background: Vec3?
    /// Meters the decal floats off the surface so it doesn't flicker into it (nil: 0.001).
    public var offset: Float?
    /// How far in front of and behind the surface point at its center the decal still lands,
    /// meters along the projection (nil: half its larger side). Surfaces past it are left bare.
    public var depth: Float?
    /// Alpha tested (a hard edge, no blending: true) instead of alpha blended (nil, false).
    public var cutout: Bool?
    /// Texture pixels along the longer side for text, circles and stripes (16-2048, nil: 256).
    public var resolution: Int?

    public init(from: MeshBuildDirection? = nil, size: Vec2? = nil, angle: Float? = nil, shape: MeshBuildDecalShape? = nil,
                stripes: Int? = nil, background: Vec3? = nil, offset: Float? = nil, depth: Float? = nil, cutout: Bool? = nil,
                resolution: Int? = nil) {
        self.from = from
        self.size = size
        self.angle = angle
        self.shape = shape
        self.stripes = stripes
        self.background = background
        self.offset = offset
        self.depth = depth
        self.cutout = cutout
        self.resolution = resolution
    }

    private enum CodingKeys: String, CodingKey { case from, size, angle, shape, stripes, background, offset, depth, cutout, resolution }

    /// Lenient: a value of the wrong type reads as unset.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(from: (try? c.decodeIfPresent(MeshBuildDirection.self, forKey: .from)) ?? nil,
                  size: (try? c.decodeIfPresent(Vec2.self, forKey: .size)) ?? nil,
                  angle: (try? c.decodeIfPresent(Float.self, forKey: .angle)) ?? nil,
                  shape: (try? c.decodeIfPresent(MeshBuildDecalShape.self, forKey: .shape)) ?? nil,
                  stripes: (try? c.decodeIfPresent(Int.self, forKey: .stripes)) ?? nil,
                  background: (try? c.decodeIfPresent(Vec3.self, forKey: .background)) ?? nil,
                  offset: (try? c.decodeIfPresent(Float.self, forKey: .offset)) ?? nil,
                  depth: (try? c.decodeIfPresent(Float.self, forKey: .depth)) ?? nil,
                  cutout: (try? c.decodeIfPresent(Bool.self, forKey: .cutout)) ?? nil,
                  resolution: (try? c.decodeIfPresent(Int.self, forKey: .resolution)) ?? nil)
    }
}
