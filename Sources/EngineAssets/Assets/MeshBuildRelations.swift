#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The data types of relative placement in a mesh build: parts attached to other parts'
// surfaces or anchors (`attach`, `anchors`), copies along a path or spread over a surface
// (`repeat.along`, `repeat.on`) and other builds drawn inside this one (shape `include`). The
// algorithms are in EngineMeshBuild (MeshBuildAttach.swift, MeshBuildInclude.swift); the notes on
// what each field does are there.

// MARK: - Directions and anchors

/// A direction in the model's space: a side's name (`"front"` is -Z, `"back"` +Z, `"right"` +X,
/// `"left"` -X, `"top"` +Y, `"bottom"` -Y) or `[x, y, z]`.
public enum MeshBuildSide: Codable, Equatable, Sendable {
    case named(String)
    case vector(Vec3)

    public static let sides: [String: Vec3] = [
        "front": Vec3(0, 0, -1), "back": Vec3(0, 0, 1), "right": Vec3(1, 0, 0), "left": Vec3(-1, 0, 0),
        "top": Vec3(0, 1, 0), "bottom": Vec3(0, -1, 0), "up": Vec3(0, 1, 0), "down": Vec3(0, -1, 0),
    ]

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let name = try? c.decode(String.self) {
            self = .named(name)
        } else {
            let v = try c.decode([Float].self)
            self = .vector(Vec3(v.count > 0 ? v[0] : 0, v.count > 1 ? v[1] : 0, v.count > 2 ? v[2] : 0))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .named(let name): try c.encode(name)
        case .vector(let v): try c.encode(v)
        }
    }

    /// The unit direction (nil: an unknown name or a zero vector).
    public var direction: Vec3? {
        switch self {
        case .named(let name): return Self.sides[name.lowercased()]
        case .vector(let v):
            let l = length(v)
            return l > 1e-9 && l.isFinite ? v / l : nil
        }
    }
}

/// A named point of a part, in the part's own space: `[x, y, z]` or `{position, normal?}`.
public struct MeshBuildAnchor: Codable, Equatable, Sendable {
    public var position: Vec3
    /// The direction out of the part there (nil: the nearest surface's normal, else the part's +Y).
    public var normal: Vec3?

    public init(position: Vec3, normal: Vec3? = nil) {
        self.position = position
        self.normal = normal
    }

    private enum CodingKeys: String, CodingKey { case position, normal }

    public init(from decoder: any Decoder) throws {
        if let point = try? decoder.singleValueContainer().decode(Vec3.self) {
            self.init(position: point)
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(position: try c.decodeIfPresent(Vec3.self, forKey: .position) ?? .zero,
                  normal: (try? c.decodeIfPresent(Vec3.self, forKey: .normal)) ?? nil)
    }

    /// A bare point is written as `[x, y, z]`.
    public func encode(to encoder: any Encoder) throws {
        if normal == nil {
            var c = encoder.singleValueContainer()
            try c.encode(position)
        } else {
            var c = encoder.container(keyedBy: CodingKeys.self)
            try c.encode(position, forKey: .position)
            try c.encodeIfPresent(normal, forKey: .normal)
        }
    }
}

// MARK: - Attach (EngineMeshBuild/MeshBuildAttach.swift)

/// Where on the target an attached part goes: fractions `[u, v]` across the target as seen from
/// `from`, or the name of one of the target's anchors.
public enum MeshBuildAttachSpot: Codable, Equatable, Sendable {
    case fractions(Vec2)
    case anchor(String)

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let name = try? c.decode(String.self) {
            self = .anchor(name)
        } else {
            let v = try c.decode([Float].self)
            self = .fractions(Vec2(v.count > 0 ? v[0] : 0.5, v.count > 1 ? v[1] : 0.5))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .fractions(let uv): try c.encode(uv)
        case .anchor(let name): try c.encode(name)
        }
    }
}

/// A part placed on another part's surface (or anchor), worked out on the target's built mesh
/// each time the model is built. See EngineMeshBuild/MeshBuildAttach.swift.
public struct MeshBuildAttach: Codable, Equatable, Sendable {
    /// The target part ("" or nil: the parent), or "Part.Anchor" for one of its anchors.
    public var to: String?
    /// The direction the part comes from onto the target, in the model's space (default top).
    public var from: MeshBuildSide?
    /// Fractions across the target seen from `from` (default the middle), or an anchor's name.
    public var at: MeshBuildAttachSpot?
    /// A point in the model's space: the line of sight passes through it (with `from`), else the
    /// closest surface point to it.
    public var near: Vec3?
    /// "normal" turns the part's `axis` (default +Y) to the surface normal; "none" (default) keeps its rotation.
    public var align: String?
    /// The part axis `align` turns to the normal: "x", "y", "z", "-x", "-y", "-z" (default "y").
    public var axis: String?
    /// Meters along the normal (negative sinks in).
    public var offset: Float?
    /// Puts the part's own nearest face on the surface instead of its center.
    public var flush: Bool?

    public init(to: String? = nil, from: MeshBuildSide? = nil, at: MeshBuildAttachSpot? = nil, near: Vec3? = nil,
                align: String? = nil, axis: String? = nil, offset: Float? = nil, flush: Bool? = nil) {
        self.to = to
        self.from = from
        self.at = at
        self.near = near
        self.align = align
        self.axis = axis
        self.offset = offset
        self.flush = flush
    }

    private enum CodingKeys: String, CodingKey { case to, from, at, near, align, axis, offset, flush }

    /// Lenient: a field of the wrong type reads as unset (the checks report it).
    public init(from decoder: any Decoder) throws {
        if let name = try? decoder.singleValueContainer().decode(String.self) {
            self.init(to: name)  // "attach": "Body" is {"to": "Body"}
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(to: (try? c.decodeIfPresent(String.self, forKey: .to)) ?? nil,
                  from: (try? c.decodeIfPresent(MeshBuildSide.self, forKey: .from)) ?? nil,
                  at: (try? c.decodeIfPresent(MeshBuildAttachSpot.self, forKey: .at)) ?? nil,
                  near: (try? c.decodeIfPresent(Vec3.self, forKey: .near)) ?? nil,
                  align: (try? c.decodeIfPresent(String.self, forKey: .align)) ?? nil,
                  axis: (try? c.decodeIfPresent(String.self, forKey: .axis)) ?? nil,
                  offset: (try? c.decodeIfPresent(Float.self, forKey: .offset)) ?? nil,
                  flush: (try? c.decodeIfPresent(Bool.self, forKey: .flush)) ?? nil)
    }
}

// MARK: - Repeat along a path or over a surface (EngineMeshBuild/MeshBuildAttach.swift)

/// Copies spaced along a path: a sweep's (`part`) or points of its own (`path`, the parent's space).
public struct MeshBuildRepeatAlong: Codable, Equatable, Sendable {
    /// A sweep (or loft with a spine) whose path the copies follow.
    public var part: String?
    /// Or a path of its own, `[x, y, z]` points in the parent's space (a smooth curve through them).
    public var path: [Vec3]?
    /// Straight segments between the `path` points instead of a smooth curve.
    public var straight: Bool?
    /// A `path` that loops back to its start.
    public var closed: Bool?
    /// Copies in all (the original included); or `spacing`.
    public var count: Int?
    /// Meters between copies along the path (instead of `count`).
    public var spacing: Float?
    /// Where along the path the copies start and end, fractions 0–1 of its length (default 0 and 1).
    public var from: Float?
    public var to: Float?
    /// Turn each copy with the path: its +X along the direction of travel, +Y toward `up`.
    public var align: Bool?
    /// The up hint for `align` (default +Y; the model's space).
    public var up: Vec3?

    public init(part: String? = nil, path: [Vec3]? = nil, straight: Bool? = nil, closed: Bool? = nil, count: Int? = nil,
                spacing: Float? = nil, from: Float? = nil, to: Float? = nil, align: Bool? = nil, up: Vec3? = nil) {
        self.part = part
        self.path = path
        self.straight = straight
        self.closed = closed
        self.count = count
        self.spacing = spacing
        self.from = from
        self.to = to
        self.align = align
        self.up = up
    }

    private enum CodingKeys: String, CodingKey { case part, path, straight, closed, count, spacing, from, to, align, up }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(part: (try? c.decodeIfPresent(String.self, forKey: .part)) ?? nil,
                  path: (try? c.decodeIfPresent([Vec3].self, forKey: .path)) ?? nil,
                  straight: (try? c.decodeIfPresent(Bool.self, forKey: .straight)) ?? nil,
                  closed: (try? c.decodeIfPresent(Bool.self, forKey: .closed)) ?? nil,
                  count: (try? c.decodeIfPresent(Int.self, forKey: .count)) ?? nil,
                  spacing: (try? c.decodeIfPresent(Float.self, forKey: .spacing)) ?? nil,
                  from: (try? c.decodeIfPresent(Float.self, forKey: .from)) ?? nil,
                  to: (try? c.decodeIfPresent(Float.self, forKey: .to)) ?? nil,
                  align: (try? c.decodeIfPresent(Bool.self, forKey: .align)) ?? nil,
                  up: (try? c.decodeIfPresent(Vec3.self, forKey: .up)) ?? nil)
    }
}

/// A box in the model's space.
public struct MeshBuildRegion: Codable, Equatable, Sendable {
    public var min: Vec3
    public var max: Vec3

    public init(min: Vec3, max: Vec3) {
        self.min = min
        self.max = max
    }
}

/// Copies spread evenly over another part's surface.
public struct MeshBuildRepeatOn: Codable, Equatable, Sendable {
    /// The part whose surface the copies cover.
    public var part: String
    /// Copies in all (the original included); or `spacing`.
    public var count: Int?
    /// The least distance between copies, meters (instead of `count`).
    public var spacing: Float?
    /// Changes which spots are picked (default 0).
    public var seed: Int?
    /// "normal" (default) turns each copy's `axis` (default +Y) to the surface normal; "none" keeps its rotation.
    public var align: String?
    public var axis: String?
    /// Meters along the normal (negative sinks in).
    public var offset: Float?
    /// Each copy's own nearest face on the surface instead of its center.
    public var flush: Bool?
    /// Only the surface inside this box (the model's space).
    public var region: MeshBuildRegion?
    /// Only where the surface faces this way (within 60°): "top", "front"… or [x, y, z].
    public var facing: MeshBuildSide?

    public init(part: String = "", count: Int? = nil, spacing: Float? = nil, seed: Int? = nil, align: String? = nil,
                axis: String? = nil, offset: Float? = nil, flush: Bool? = nil, region: MeshBuildRegion? = nil,
                facing: MeshBuildSide? = nil) {
        self.part = part
        self.count = count
        self.spacing = spacing
        self.seed = seed
        self.align = align
        self.axis = axis
        self.offset = offset
        self.flush = flush
        self.region = region
        self.facing = facing
    }

    private enum CodingKeys: String, CodingKey { case part, count, spacing, seed, align, axis, offset, flush, region, facing }

    public init(from decoder: any Decoder) throws {
        if let name = try? decoder.singleValueContainer().decode(String.self) {
            self.init(part: name)
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(part: (try? c.decodeIfPresent(String.self, forKey: .part)) ?? "",
                  count: (try? c.decodeIfPresent(Int.self, forKey: .count)) ?? nil,
                  spacing: (try? c.decodeIfPresent(Float.self, forKey: .spacing)) ?? nil,
                  seed: (try? c.decodeIfPresent(Int.self, forKey: .seed)) ?? nil,
                  align: (try? c.decodeIfPresent(String.self, forKey: .align)) ?? nil,
                  axis: (try? c.decodeIfPresent(String.self, forKey: .axis)) ?? nil,
                  offset: (try? c.decodeIfPresent(Float.self, forKey: .offset)) ?? nil,
                  flush: (try? c.decodeIfPresent(Bool.self, forKey: .flush)) ?? nil,
                  region: (try? c.decodeIfPresent(MeshBuildRegion.self, forKey: .region)) ?? nil,
                  facing: (try? c.decodeIfPresent(MeshBuildSide.self, forKey: .facing)) ?? nil)
    }
}

/// Not in the file: one copy's place worked out for `repeat.along` / `repeat.on`, in the parent's space.
public struct MeshBuildRepeatPlacement: Equatable, Sendable {
    public var position: Vec3
    /// Euler degrees (the part's own rotation already applied).
    public var rotation: Vec3
    /// The turn from the first copy's frame to this one's, for its animation tracks.
    public var turn: Quat

    public init(position: Vec3, rotation: Vec3, turn: Quat = .identity) {
        self.position = position
        self.rotation = rotation
        self.turn = turn
    }
}

// MARK: - Includes (EngineMeshBuild/MeshBuildInclude.swift)

/// Reads the builds `include` parts name. `load` takes the part's `build` value (a path under
/// `Assets/`, "Assets/…" or "asset:<id>") and gives the file's path under `Assets/` (used to
/// find include loops) and its contents; nil when it can't be read.
public struct MeshBuildIncludeLoader: Sendable {
    /// The path (under `Assets/`) of the build being expanded, so a build including itself is caught at once.
    public var root: String?
    public var load: @Sendable (String) -> (path: String, build: MeshBuild)?

    public init(root: String? = nil, load: @escaping @Sendable (String) -> (path: String, build: MeshBuild)?) {
        self.root = root
        self.load = load
    }
}

extension MeshBuild {
    /// How `include` parts are read while expanding a build (`MeshBuild.expansion()`): set it
    /// with `MeshBuild.$includeLoader.withValue(loader) { ... }`. nil: include parts draw nothing (with a warning).
    @TaskLocal public static var includeLoader: MeshBuildIncludeLoader?
}
