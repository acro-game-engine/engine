/// Draw distances by category and hierarchical detail levels (HLOD) for big worlds.
///
/// `DrawDistance` puts an entity's `MeshRenderer` in a `DrawCategory`; past that category's
/// distance from the camera (`DrawDistanceSettings`, scaled by the render quality) it isn't drawn,
/// shrinking away over the last tenth of the distance instead of popping out. Entities without
/// one are drawn at any distance. `HLODCluster` on a parent draws its static descendants as a few
/// merged meshes (one per material) past its distance, so a far town block or forest patch is a
/// handful of draws instead of hundreds. The renderer builds the merged meshes the first time it
/// sees the cluster (`SceneRenderer`), from each member's coarsest `MeshLOD` level.
import EngineCore
import EngineScene

/// What kind of object a `DrawDistance` entity is; each has its own draw distance.
public enum DrawCategory: String, Codable, Sendable, CaseIterable {
    /// Houses, walls, towers, bridges: seen from far away.
    case building
    /// Furniture, crates, barrels, fences, lamps.
    case prop
    /// Trees and large plants.
    case foliage
    /// Small scattered plants, rocks and grass tufts.
    case scatter
    /// Characters and creatures.
    case character
    /// Small details: clutter, decals on props, debris.
    case detail
}

/// Stops drawing the entity's `MeshRenderer` past its category's draw distance
/// (`DrawDistanceSettings`), or past `distance` when that is set.
public struct DrawDistance: Component, Codable, Equatable, Sendable {
    public static let componentName = "DrawDistance"
    public static var fieldHints: [String: FieldHints] {
        ["category": FieldHints(tooltip: "building, prop, foliage, scatter, character or detail: each has its own draw distance"),
         "distance": FieldHints(range: 0...20000, step: 1, tooltip: "Meters from the camera this entity stops drawing (0: its category's)")]
    }

    public var category: DrawCategory
    /// Meters; 0 uses the category's distance.
    public var distance: Float

    public init(category: DrawCategory = .prop, distance: Float = 0) {
        self.category = category
        self.distance = distance
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(category: try c.decodeIfPresent(DrawCategory.self, forKey: .category) ?? .prop,
                  distance: try c.decodeIfPresent(Float.self, forKey: .distance) ?? 0)
    }

    /// The distance this entity stops drawing at under `settings` and `scale` (the quality's).
    public func limit(_ settings: DrawDistanceSettings, scale: Float) -> Float {
        distance > 0 ? distance : settings.distance(for: category) * settings.scale * scale
    }
}

/// The draw distance of each `DrawCategory`, in meters at high quality (other qualities scale
/// them by `RenderQuality.drawDistanceScale`). The world's first one applies; without one, the defaults.
public struct DrawDistanceSettings: Component, Codable, Equatable, Sendable {
    public static let componentName = "DrawDistanceSettings"
    public static var fieldHints: [String: FieldHints] {
        let meters = FieldHints(range: 0...20000, step: 5, tooltip: "Meters from the camera (at high quality)")
        return ["building": meters, "prop": meters, "foliage": meters, "scatter": meters, "character": meters, "detail": meters,
                "scale": FieldHints(range: 0...4, step: 0.05, tooltip: "Multiplies every distance")]
    }

    public var building: Float
    public var prop: Float
    public var foliage: Float
    public var scatter: Float
    public var character: Float
    public var detail: Float
    /// Multiplies every category's distance (a player's view distance slider).
    public var scale: Float

    public init(building: Float = 1500, prop: Float = 250, foliage: Float = 700, scatter: Float = 120, character: Float = 300,
                detail: Float = 60, scale: Float = 1) {
        self.building = building
        self.prop = prop
        self.foliage = foliage
        self.scatter = scatter
        self.character = character
        self.detail = detail
        self.scale = scale
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = DrawDistanceSettings()
        self.init(building: try c.decodeIfPresent(Float.self, forKey: .building) ?? d.building,
                  prop: try c.decodeIfPresent(Float.self, forKey: .prop) ?? d.prop,
                  foliage: try c.decodeIfPresent(Float.self, forKey: .foliage) ?? d.foliage,
                  scatter: try c.decodeIfPresent(Float.self, forKey: .scatter) ?? d.scatter,
                  character: try c.decodeIfPresent(Float.self, forKey: .character) ?? d.character,
                  detail: try c.decodeIfPresent(Float.self, forKey: .detail) ?? d.detail,
                  scale: try c.decodeIfPresent(Float.self, forKey: .scale) ?? d.scale)
    }

    public func distance(for category: DrawCategory) -> Float {
        switch category {
        case .building: building
        case .prop: prop
        case .foliage: foliage
        case .scatter: scatter
        case .character: character
        case .detail: detail
        }
    }

    /// The share of its size an entity keeps at `distance` meters with draw distance `limit`: 1
    /// until the last tenth of the distance, then shrinking to 0 at the limit (no pop).
    public static func fade(distance: Float, limit: Float) -> Float {
        guard limit > 0, limit.isFinite else { return 1 }
        let start = limit * 0.9
        if distance <= start { return 1 }
        if distance >= limit { return 0 }
        let t = (limit - distance) / (limit - start)
        return t * t * (3 - 2 * t)
    }
}

/// Draws the entity's static descendants (every `MeshRenderer` below it, at their coarsest
/// `MeshLOD` level) as one merged mesh per material once the camera is `distance` meters from
/// their bounds, instead of one draw per object: hierarchical detail levels for town blocks
/// (GridMap chunks get one), forest patches and other clusters that don't move.
///
/// With `distance` 0 the switch happens where every member has already reached its coarsest
/// level (the largest of their last `MeshLOD.distances`, plus `hysteresis`), so the merged mesh
/// looks exactly like the members did: nothing pops. Members without detail levels switch at
/// twice the cluster's radius. Members that move, appear or disappear after the merged mesh was
/// built aren't followed until `version` changes (or the members change in number).
public struct HLODCluster: Component, Codable, Equatable, Sendable {
    public static let componentName = "HLODCluster"
    public static var fieldHints: [String: FieldHints] {
        ["distance": FieldHints(range: 0...20000, step: 1, tooltip: "Meters from the cluster where the merged mesh takes over (0: automatic)"),
         "hysteresis": FieldHints(range: 0...0.5, step: 0.01, tooltip: "Fraction past the distance before switching"),
         "version": FieldHints(tooltip: "Change it to rebuild the merged mesh after editing the members")]
    }

    /// Meters from the cluster's bounds; 0: automatic (see the type's notes).
    public var distance: Float
    public var hysteresis: Float
    /// Bump to rebuild the merged mesh.
    public var version: Int

    public init(distance: Float = 0, hysteresis: Float = 0.1, version: Int = 0) {
        self.distance = distance
        self.hysteresis = hysteresis
        self.version = version
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(distance: try c.decodeIfPresent(Float.self, forKey: .distance) ?? 0,
                  hysteresis: try c.decodeIfPresent(Float.self, forKey: .hysteresis) ?? 0.1,
                  version: try c.decodeIfPresent(Int.self, forKey: .version) ?? 0)
    }
}

extension MeshGeometry {
    /// An octahedral impostor's mesh (see `Material.impostor` and impostor.glsl): one quad whose
    /// four corners sit at `center` (the shader turns them into a card facing the viewer, `radius`
    /// to each side), carrying the radius and `grid` (frames per side of the atlas) in the normal,
    /// the corner in the UVs and the object's x axis in the tangent, plus two unused vertices at the
    /// corners of the sphere's box, so the mesh's bounds (culling) hold the whole card.
    public static func octahedralImpostor(center: Vec3, radius: Float, grid: Int) -> MeshGeometry {
        let params = Vec3(radius, Float(grid), 1)
        var vertices = [(-1, -1), (1, -1), (1, 1), (-1, 1)].map { corner in
            MeshVertex(position: center, normal: params, uv: Vec2(Float(corner.0), Float(corner.1)), tangent: Vec4(1, 0, 0, 1))
        }
        for corner in [Vec3(repeating: -radius), Vec3(repeating: radius)] {
            vertices.append(MeshVertex(position: center + corner, normal: params, uv: .zero, tangent: Vec4(1, 0, 0, 1)))
        }
        return MeshGeometry(vertices: vertices, indices: [0, 1, 2, 0, 2, 3])
    }

    /// Whether this is an `octahedralImpostor` mesh (its corners share one position).
    public var isOctahedralImpostor: Bool {
        vertices.count == 6 && indices == [0, 1, 2, 0, 2, 3] && vertices[0].position == vertices[2].position
            && vertices[0].normal.z == 1 && vertices[0].normal.y >= 2
    }
}
