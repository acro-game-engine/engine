#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// A water surface in a scene (Roadmap 5A). Its rest height is the entity's world Y (a river's
/// points carry their own heights); its look and waves come from `profile`.
///
/// Shapes:
/// - `ocean`: endless, follows the camera (one per scene is enough).
/// - `box`: a `size.x` × `size.y` rectangle (XZ, turned with the entity): lakes and pools. Where
///   the ground rises above it, the shore cuts it (foam where the water gets shallow).
/// - `river`: a strip `width` wide along `points` (entity space, a `.path`'s centerline), flowing
///   from the first point to the last at the profile's `flowSpeed`.
public struct WaterBody: Component, Codable, Equatable, Sendable {
    public static let componentName = "WaterBody"
    public enum Shape: String, Codable, CaseIterable, Sendable { case ocean, box, river }

    public static var fieldHints: [String: FieldHints] {
        ["profile": FieldHints(tooltip: "A .water file (path under Assets/), asset:<id> or preset:<ocean|lake|pond|river|tropical|storm|swamp>"),
         "shape": FieldHints(tooltip: "ocean: endless around the camera; box: a lake of size x × z; river: a strip along points"),
         "size": FieldHints(tooltip: "Box extents in meters (x, z)"),
         "width": FieldHints(range: 0.1...1000, step: 0.1, tooltip: "River width in meters"),
         "points": FieldHints(tooltip: "River centerline (entity space), upstream first"),
         "flowSpeed": FieldHints(range: -1...30, step: 0.1, tooltip: "River flow in m/s (negative: the profile's)"),
         "priority": FieldHints(tooltip: "Where bodies overlap, the higher priority wins")]
    }

    public var profile: String
    public var shape: Shape
    public var size: Vec2
    public var width: Float
    public var points: [Vec3]
    public var flowSpeed: Float
    public var priority: Int

    public init(profile: String = "preset:lake", shape: Shape = .box, size: Vec2 = Vec2(40, 40), width: Float = 8, points: [Vec3] = [],
                flowSpeed: Float = -1, priority: Int = 0) {
        self.profile = profile
        self.shape = shape
        self.size = size
        self.width = width
        self.points = points
        self.flowSpeed = flowSpeed
        self.priority = priority
    }

    private enum CodingKeys: String, CodingKey { case profile, shape, size, width, points, flowSpeed, priority }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WaterBody()
        self.init(profile: try c.water(.profile, d.profile), shape: try c.water(.shape, d.shape), size: try c.water(.size, d.size),
                  width: try c.water(.width, d.width), points: try c.water(.points, d.points), flowSpeed: try c.water(.flowSpeed, d.flowSpeed),
                  priority: try c.water(.priority, d.priority))
    }
}

/// What the water is like at a point (`WaterNode.sample`).
public struct WaterSample: Equatable, Sendable {
    public var entity: Entity
    /// The surface's world height above (or below) the point.
    public var height: Float
    /// The surface normal there.
    public var normal: Vec3
    /// The current (m/s, world): a river's flow, zero elsewhere.
    public var flow: Vec3
    public var profile: WaterProfile
}

/// A body ready to query: its world transform, profile and waves.
public struct ResolvedWaterBody: Sendable {
    public var entity: Entity
    public var body: WaterBody
    public var matrix: Mat4
    public var inverse: Mat4
    public var profile: WaterProfile
    public var waves: WaterWaveSet
    /// The river's centerline in world space, with the flow direction at each point.
    public var river: [Vec3]

    /// The rest height of the surface (the entity's Y; for a river, the centerline's under `p`).
    public var restHeight: Float { matrix.c3.y }

    /// Flow speed in m/s.
    public var flowSpeed: Float { body.flowSpeed >= 0 ? body.flowSpeed : profile.flowSpeed }

    /// Whether world point `p` (XZ) is inside the body's area, and for a river the nearest
    /// centerline point (its height and flow direction).
    public func locate(_ p: Vec3) -> (height: Float, flow: Vec3)? {
        switch body.shape {
        case .ocean:
            return (restHeight, .zero)
        case .box:
            let l = inverse * Vec4(p.x, p.y, p.z, 1)
            guard abs(l.x) <= body.size.x * 0.5, abs(l.z) <= body.size.y * 0.5 else { return nil }
            return (restHeight, .zero)
        case .river:
            guard river.count >= 2 else { return nil }
            var best: (d: Float, h: Float, dir: Vec3)?
            for i in 0..<(river.count - 1) {
                let a = river[i], b = river[i + 1]
                let ab = Vec2(b.x - a.x, b.z - a.z)
                let len2 = (ab * ab).sum()
                guard len2 > 1e-8 else { continue }
                let t = min(max((Vec2(p.x - a.x, p.z - a.z) * ab).sum() / len2, 0), 1)
                let q = Vec2(a.x, a.z) + ab * t
                let dq = Vec2(p.x, p.z) - q
                let d = (dq * dq).sum().squareRoot()
                if best == nil || d < best!.d {
                    let dir = normalize(Vec3(ab.x, b.y - a.y, ab.y))
                    best = (d, a.y + (b.y - a.y) * t, dir)
                }
            }
            guard let best, best.d <= body.width * 0.5 else { return nil }
            return (best.h, best.dir * flowSpeed)
        }
    }
}

/// A world's water (`world.water`): finds the bodies and answers "where is the surface?" with the
/// same Gerstner waves the renderer draws (`WaterWaveSet`), for buoyancy, swimming and game code.
@MainActor
public final class WaterNode {
    public weak var world: World?
    /// Finds a profile by key ("preset:<name>", a path or "asset:<id>"). The default knows the
    /// presets; EngineAssets replaces it to read `.water` files (`World.useWaterAssets`).
    public var profiles: (String) -> WaterProfile? = { key in
        key.hasPrefix("preset:") ? WaterPreset.named(String(key.dropFirst(7)))?.profile : nil
    } {
        didSet {
            readsFiles = true
            cache = nil
        }
    }
    /// Whether `profiles` was replaced; the renderer connects its asset database when it wasn't.
    public private(set) var readsFiles = false
    /// The wave clock in seconds. Default: the world's elapsed time, wrapped every hour as the
    /// renderer's (so CPU and GPU see the same waves).
    public var clock: (() -> Float)?
    private var cache: (revision: Int, bodies: [ResolvedWaterBody])?

    init(world: World) { self.world = world }

    /// The waves' time now.
    public var time: Float {
        if let clock { return clock() }
        return Self.waveTime(world?.time.elapsed ?? 0)
    }

    /// Elapsed seconds as the renderer feeds them to the waves.
    nonisolated public static func waveTime(_ elapsed: Double) -> Float { Float(elapsed.truncatingRemainder(dividingBy: 3600)) }

    /// Forgets resolved bodies (after editing a profile file).
    public func invalidate() { cache = nil }

    /// Every `WaterBody`, resolved, highest priority first. A body's waves are made again only
    /// when it, its transform or its profile changed.
    public func bodies() -> [ResolvedWaterBody] {
        guard let world, world.existingStore(WaterBody.self) != nil else { return [] }
        var previous: [Entity: ResolvedWaterBody] = [:]
        for b in cache?.bodies ?? [] { previous[b.entity] = b }
        var list: [ResolvedWaterBody] = []
        world.query(WaterBody.self) { e, body in
            let m = world.get(GlobalTransform.self, for: e)?.matrix ?? world.worldMatrix(of: e)
            let profile = profiles(body.profile) ?? WaterPreset.lake.profile
            if let old = previous[e], old.body == body, old.matrix == m, old.profile == profile {
                list.append(old)
                return
            }
            let river = body.points.map { p -> Vec3 in
                let w = m * Vec4(p.x, p.y, p.z, 1)
                return Vec3(w.x, w.y, w.z)
            }
            list.append(ResolvedWaterBody(entity: e, body: body, matrix: m, inverse: m.inverse, profile: profile,
                                          waves: WaterWaveSet(profile), river: river))
        }
        list.sort { $0.body.priority > $1.body.priority }
        cache = (0, list)
        return list
    }

    /// The water at world point `p` (XZ; the surface may be above or below `p.y`), at `time`
    /// (default: now). Nil outside every body.
    public func sample(at p: Vec3, time: Float? = nil) -> WaterSample? {
        let t = time ?? self.time
        for b in bodies() {
            guard let (rest, flow) = b.locate(p) else { continue }
            let x = Vec2(p.x, p.z)
            let x0 = b.waves.restPoint(under: x, time: t)
            let h = rest + b.waves.displacement(x0: x0, time: t).y
            let n = b.waves.normal(x0: x0, time: t).normal
            return WaterSample(entity: b.entity, height: h, normal: n, flow: flow, profile: b.profile)
        }
        return nil
    }

    /// The surface's height under (or over) `p`, nil outside every body.
    public func height(at p: Vec3, time: Float? = nil) -> Float? { sample(at: p, time: time)?.height }

    /// How deep `p` is under the surface (negative above it), nil outside every body.
    public func depth(at p: Vec3, time: Float? = nil) -> Float? { height(at: p, time: time).map { $0 - p.y } }
}

@MainActor
enum WaterAttachment {
    private struct Entry {
        weak var world: World?
        let node: WaterNode
    }
    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func node(for world: World) -> WaterNode {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.node }
        entries = entries.filter { $0.value.world != nil }
        let node = WaterNode(world: world)
        entries[key] = Entry(world: world, node: node)
        return node
    }
}

extension World {
    /// This world's water: its `WaterBody`s and the wave height anywhere (Roadmap 5A).
    @MainActor public var water: WaterNode { WaterAttachment.node(for: self) }
}
