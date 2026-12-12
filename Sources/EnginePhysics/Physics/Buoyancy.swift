import EngineCore
import EngineScene

/// Floats a dynamic `RigidBody` on the world's water (`WaterBody`, Roadmap 5A).
///
/// Each fixed step, every sample point (entity space) asks `world.water` for the surface
/// height, with the same Gerstner waves the renderer draws, and gets a share of Archimedes'
/// force, ρ g V / N, scaled by how deep it is: from 0 with the point `depthRange / 2` above the
/// surface to 1 at `depthRange / 2` below it. The water's drag pushes each submerged point
/// toward the water's own velocity (a river's flow), so a body tilts, bobs and drifts as its
/// points rise and fall with the waves.
public struct Buoyancy: Component, Codable, Equatable, Sendable {
    public static let componentName = "Buoyancy"

    public static var fieldHints: [String: FieldHints] {
        ["points": FieldHints(tooltip: "Sample points in entity space (empty: the eight corners of the collider's bounds pulled in a quarter, and its center)"),
         "volume": FieldHints(range: 0...100_000, step: 0.01, tooltip: "m³ of water displaced fully submerged (0: mass / collider density)"),
         "depthRange": FieldHints(range: 0...100, step: 0.05, tooltip: "Meters over which a point goes from dry to fully submerged (0: the bounds' height / 2)"),
         "linearDrag": FieldHints(range: 0...50, step: 0.05, tooltip: "Per second: how fast the water stops a body moving through it"),
         "angularDrag": FieldHints(range: 0...50, step: 0.05, tooltip: "Per second: how fast the water stops a body turning"),
         "buoyancyScale": FieldHints(range: 0...10, step: 0.05, tooltip: "Multiplies the lift (below 1 sits lower, above 1 rides higher)")]
    }

    public var points: [Vec3]
    public var volume: Float
    public var depthRange: Float
    public var linearDrag: Float
    public var angularDrag: Float
    public var buoyancyScale: Float

    public init(points: [Vec3] = [], volume: Float = 0, depthRange: Float = 0, linearDrag: Float = 2.5, angularDrag: Float = 1,
                buoyancyScale: Float = 1) {
        self.points = points
        self.volume = volume
        self.depthRange = depthRange
        self.linearDrag = linearDrag
        self.angularDrag = angularDrag
        self.buoyancyScale = buoyancyScale
    }

    private enum CodingKeys: String, CodingKey { case points, volume, depthRange, linearDrag, angularDrag, buoyancyScale }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = Buoyancy()
        self.init(points: try c.decodeIfPresent([Vec3].self, forKey: .points) ?? d.points,
                  volume: try c.decodeIfPresent(Float.self, forKey: .volume) ?? d.volume,
                  depthRange: try c.decodeIfPresent(Float.self, forKey: .depthRange) ?? d.depthRange,
                  linearDrag: try c.decodeIfPresent(Float.self, forKey: .linearDrag) ?? d.linearDrag,
                  angularDrag: try c.decodeIfPresent(Float.self, forKey: .angularDrag) ?? d.angularDrag,
                  buoyancyScale: try c.decodeIfPresent(Float.self, forKey: .buoyancyScale) ?? d.buoyancyScale)
    }
}

/// What `applyBuoyancy` did to one body in the last step (tests, debug tools).
public struct BuoyancyState: Equatable, Sendable {
    /// 0 dry ... 1 fully under.
    public var submerged: Float
    /// The lift in newtons.
    public var force: Float
}

extension PhysicsWorld {
    /// Applies `Buoyancy` forces for the next step (the "physics" system calls it after the
    /// sync). No-op without `Buoyancy` or `WaterBody` components.
    public func applyBuoyancy(in world: World, dt: Float) {
        buoyancyStates.removeAll(keepingCapacity: true)
        guard world.existingStore(Buoyancy.self) != nil, world.existingStore(WaterBody.self) != nil, dt > 0 else { return }
        let water = world.water
        let time = water.time
        let g = length(gravity)
        world.query(Buoyancy.self) { entity, buoyancy in
            guard let i = bodyForEntity[entity], bodies[i].isAlive, bodies[i].motion == .dynamic else { return }
            let body = bodies[i]
            let pose = body.pose
            // Sample points and the size they stand for.
            var points = buoyancy.points
            var range = buoyancy.depthRange
            if points.isEmpty || range <= 0, let shape = body.shape {
                let b = shape.localBounds
                let lo = shapeOffsetBounds(b, body.shapeOffset).min, hi = shapeOffsetBounds(b, body.shapeOffset).max
                if points.isEmpty {
                    let c = (lo + hi) * 0.5, h = (hi - lo) * 0.25
                    points = [c]
                    for sx in [-1, 1] as [Float] { for sy in [-1, 1] as [Float] { for sz in [-1, 1] as [Float] {
                        points.append(c + Vec3(sx * h.x, sy * h.y, sz * h.z))
                    } } }
                }
                if range <= 0 { range = max((hi.y - lo.y) * 0.5, 0.05) }
            }
            guard !points.isEmpty else { return }
            range = max(range, 0.01)
            let volume = buoyancy.volume > 0 ? buoyancy.volume : body.mass / max(body.material.density, 1e-3)
            let share = 1 / Float(points.count)
            var submergedSum: Float = 0
            var lift: Float = 0
            var anyWater = false
            for local in points {
                let p = pose.transform(local)
                guard let sample = water.sample(at: p, time: time) else { continue }
                anyWater = true
                let s = min(max((sample.height - p.y) / range + 0.5, 0), 1)
                guard s > 0 else { continue }
                submergedSum += s
                let up = sample.profile.density * g * volume * share * s * max(buoyancy.buoyancyScale, 0)
                lift += up
                var force = Vec3(0, up, 0)
                // Drag toward the water's velocity, at most what stops the point this step.
                let v = body.linearVelocity + cross(body.angularVelocity, p - body.center) - sample.flow
                let rate = min(buoyancy.linearDrag * max(sample.profile.drag, 0) * s, 1 / dt)
                force -= v * (body.mass * share * rate)
                bodies[i].force += force
                bodies[i].torque += cross(p - body.center, force)
            }
            guard anyWater else { return }
            let submerged = submergedSum * share
            if submerged > 0, buoyancy.angularDrag > 0 {
                // Turning drag: a fraction of the angular velocity per second, as a torque.
                let rate = min(buoyancy.angularDrag * submerged, 1 / dt)
                let w = body.angularVelocity
                if lengthSquared(w) > 0 {
                    let inertia = body.invInertiaWorld.inverse
                    bodies[i].torque -= inertia * w * rate
                }
            }
            if submerged > 0 { wake(i) }
            buoyancyStates[entity] = BuoyancyState(submerged: submerged, force: lift)
        }
    }

    /// The last step's buoyancy of `entity` (nil when it wasn't in any water).
    public func buoyancy(of entity: Entity) -> BuoyancyState? { buoyancyStates[entity] }

    private func shapeOffsetBounds(_ b: AABB, _ offset: Pose) -> AABB {
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        for x in [b.min.x, b.max.x] { for y in [b.min.y, b.max.y] { for z in [b.min.z, b.max.z] {
            let p = offset.transform(Vec3(x, y, z))
            lo = pointwiseMin(lo, p)
            hi = pointwiseMax(hi, p)
        } } }
        return AABB(min: lo, max: hi)
    }
}
