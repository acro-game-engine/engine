#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Game-ready sculpts (EngineMeshBuild/MeshBuildSimplify.swift, MeshBuildBake.swift): a sculpt's
// `simplify` and `bake` keys. Both optional; files without them build exactly as before.
//
// ```json
// {"name": "Stone", "shape": "sculpt", "simplify": true}
// {"name": "Stone", "shape": "sculpt", "simplify": {"tolerance": 0.002}}
// {"name": "Stone", "shape": "sculpt", "simplify": {"ratio": 0.25}}
// {"name": "Stone", "shape": "sculpt", "bake": {"textureSize": 512, "ratio": 0.1}}
// ```

/// A sculpt's decimation (`MeshBuildPart.simplify`): edge collapses until `ratio` or `triangles`
/// is reached, never moving the surface more than `tolerance` meters. With neither target, it
/// collapses everything the tolerance allows. `true` in the file is all defaults.
public struct MeshBuildSimplify: Codable, Equatable, Sendable {
    /// Keep about this share of the triangles (0...1; nil: no count target).
    public var ratio: Float?
    /// Keep about this many triangles (nil: no count target).
    public var triangles: Int?
    /// The most the surface (and so the silhouette) may move, meters (nil: a quarter of the
    /// sculpt's cell, the size of its own meshing error).
    public var tolerance: Float?

    public init(ratio: Float? = nil, triangles: Int? = nil, tolerance: Float? = nil) {
        self.ratio = ratio
        self.triangles = triangles
        self.tolerance = tolerance
    }

    private enum CodingKeys: String, CodingKey { case ratio, triangles, tolerance }

    /// `true` (all defaults) or an object; lenient: values of the wrong type read as unset.
    public init(from decoder: any Decoder) throws {
        if let single = try? decoder.singleValueContainer(), let on = try? single.decode(Bool.self) {
            guard on else { throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "simplify false")) }
            self.init()
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(ratio: (try? c.decodeIfPresent(Float.self, forKey: .ratio)) ?? nil,
                  triangles: (try? c.decodeIfPresent(Int.self, forKey: .triangles)) ?? nil,
                  tolerance: (try? c.decodeIfPresent(Float.self, forKey: .tolerance)) ?? nil)
    }

    /// All defaults are written as `true`.
    public func encode(to encoder: any Encoder) throws {
        if self == MeshBuildSimplify() {
            var single = encoder.singleValueContainer()
            try single.encode(true)
            return
        }
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encodeIfPresent(ratio, forKey: .ratio)
        try c.encodeIfPresent(triangles, forKey: .triangles)
        try c.encodeIfPresent(tolerance, forKey: .tolerance)
    }
}

/// A sculpt baked onto a low mesh (`MeshBuildPart.bake`): decimated to about `ratio` of its
/// triangles, unwrapped into a texture atlas, with the full mesh's normals (tangent space) and
/// occlusion baked into a `textureSize` texture that the low mesh draws under its look.
public struct MeshBuildBake: Codable, Equatable, Sendable {
    /// Texture side in pixels (128...2048, rounded down to a power of two; default 512).
    public var textureSize: Int?
    /// Share of the full mesh's triangles the low mesh keeps (0.01...1; default 0.1).
    public var ratio: Float?

    public static let defaultTextureSize = 512
    public static let textureSizes = 128...2048
    public static let defaultRatio: Float = 0.1

    public init(textureSize: Int? = nil, ratio: Float? = nil) {
        self.textureSize = textureSize
        self.ratio = ratio
    }

    private enum CodingKeys: String, CodingKey { case textureSize, ratio }

    /// `true` (all defaults) or an object; lenient: values of the wrong type read as unset.
    public init(from decoder: any Decoder) throws {
        if let single = try? decoder.singleValueContainer(), let on = try? single.decode(Bool.self) {
            guard on else { throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "bake false")) }
            self.init()
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(textureSize: (try? c.decodeIfPresent(Int.self, forKey: .textureSize)) ?? nil,
                  ratio: (try? c.decodeIfPresent(Float.self, forKey: .ratio)) ?? nil)
    }

    public func encode(to encoder: any Encoder) throws {
        if self == MeshBuildBake() {
            var single = encoder.singleValueContainer()
            try single.encode(true)
            return
        }
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encodeIfPresent(textureSize, forKey: .textureSize)
        try c.encodeIfPresent(ratio, forKey: .ratio)
    }

    /// The texture side used: `textureSize` clamped to `textureSizes` and rounded down to a power of two.
    public var effectiveTextureSize: Int {
        let s = min(max(textureSize ?? Self.defaultTextureSize, Self.textureSizes.lowerBound), Self.textureSizes.upperBound)
        var p = 1
        while p * 2 <= s { p *= 2 }
        return p
    }

    /// The triangle share used: `ratio` clamped to 0.01...1.
    public var effectiveRatio: Float {
        guard let ratio, ratio.isFinite else { return Self.defaultRatio }
        return min(max(ratio, 0.01), 1)
    }
}
