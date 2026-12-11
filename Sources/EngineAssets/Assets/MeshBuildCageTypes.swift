#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// The file types of a `cage` part (subdivision surfaces). The algorithm and the notes on what
// each field does are in EngineMeshBuild/MeshBuildCage.swift.

/// A crease on a cage edge: the edge between points `a` and `b` and how sharp it stays when the
/// cage is smoothed, 0 (smooth) ... 10 (sharp for good). Written `[a, b, sharpness]`; `[a, b]` is
/// sharp for good.
public struct MeshBuildCrease: Codable, Equatable, Sendable {
    public var a: Int
    public var b: Int
    public var sharpness: Float

    /// The sharpness that never wears off (OpenSubdiv's `SHARPNESS_INFINITE`).
    public static let infinite: Float = 10

    public init(_ a: Int, _ b: Int, _ sharpness: Float = MeshBuildCrease.infinite) {
        self.a = a
        self.b = b
        self.sharpness = sharpness
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        let v = try c.decode([Float].self)
        guard v.count >= 2, v[0].isFinite, v[1].isFinite else {
            throw DecodingError.dataCorruptedError(in: c, debugDescription: "a crease is [a, b, sharpness]: two point indices and 0-10")
        }
        self.init(Int(v[0].rounded()), Int(v[1].rounded()), v.count > 2 ? v[2] : Self.infinite)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.unkeyedContainer()
        try c.encode(a)
        try c.encode(b)
        try c.encode(sharpness)
    }
}

/// A ready-made cage a `cage` part starts from when it has no `points`: `"box"`, or
/// `{"shape": "box", "segments": [x, y, z]}`. The editing tools write its points and faces into
/// the file so they can be moved.
public struct MeshBuildCageStart: Codable, Equatable, Sendable {
    public enum Shape: String, Codable, CaseIterable, Sendable {
        /// A box grid filling `size` (segments [x, y, z], default 2 each).
        case box
        /// A box grid pushed out onto the ellipsoid of `size` (a head, a body, a pebble).
        case sphere
        /// A ring of quads along Y with n-sided caps (segments [around, along], default [8, 1]).
        case cylinder
        /// An open grid in XZ facing up (segments [x, z], default 2 each): shows the boundary rules.
        case plane
    }

    public var shape: Shape
    /// Divisions per axis (see each shape); nil: the shape's default.
    public var segments: [Int]?

    public init(_ shape: Shape = .box, segments: [Int]? = nil) {
        self.shape = shape
        self.segments = segments
    }

    private enum CodingKeys: String, CodingKey { case shape, segments }

    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.singleValueContainer(), let shape = try? c.decode(Shape.self) {
            self.init(shape)
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let segments = (try? c.decodeIfPresent([Int].self, forKey: .segments))
            ?? (try? c.decodeIfPresent(Int.self, forKey: .segments)).flatMap { $0.map { [$0] } }
        self.init(try c.decodeIfPresent(Shape.self, forKey: .shape) ?? .box, segments: segments)
    }

    /// A bare shape name when it has no segments.
    public func encode(to encoder: any Encoder) throws {
        if segments == nil {
            var c = encoder.singleValueContainer()
            try c.encode(shape)
        } else {
            var c = encoder.container(keyedBy: CodingKeys.self)
            try c.encode(shape, forKey: .shape)
            try c.encodeIfPresent(segments, forKey: .segments)
        }
    }
}
