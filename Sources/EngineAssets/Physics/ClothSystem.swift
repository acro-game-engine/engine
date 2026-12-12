#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGameplay
import EnginePhysics
import EngineScene

// Cloth at run time (Roadmap 6A). A `Cloth` next to a `MeshRenderer` simulates that mesh (a
// `.cloth` file's generated sheet, or any mesh, skinned or not) with the `.cloth` profile it names.
//
// `ClothSystem` (`World.addClothSimulation`, ScenePlayback adds it) runs in `.renderPrep`, after
// animation and transform propagation, so pins and colliders see this frame's pose. It takes as
// many steps of `World.fixedTimestep` as the world's fixed update ran this frame (none while
// paused), sweeping the pins and colliders from last frame's pose to this one's across them, so
// cloth moves at the engine's fixed step like physics and the same frames give the same motion.
// Cloths are independent: each frame gathers every cloth's targets, colliders and wind on the
// main thread, steps them in parallel on the job system (one cloth per job, a cloth's own solve is
// sequential, so the result doesn't depend on the thread count) and writes the vertices back.
//
// The simulated vertices (in the mesh's own space, normals and tangents recomputed) go into a
// runtime mesh (`World.runtimeMeshes`, "cloth:<entity>…") updated in place every frame
// (`RuntimeMeshes.updateVertices`; renderers copy them into the vertex buffer), which the entity
// draws instead of its source mesh (`Cloth.simulatedMesh`, not saved). Skinned sources draw it
// unskinned: the skinning is already in the positions. Edit mode (no systems) draws the source mesh.

/// A sphere or capsule riding an entity (a bone): `center` and `end` in that entity's space.
public struct ClothBodyCollider: Codable, Equatable, Sendable {
    /// The entity it rides (`.invalid`: the cloth's own entity).
    public var entity: Entity
    public var center: Vec3
    public var radius: Float
    /// A capsule's other end (nil: a sphere).
    public var end: Vec3?

    public init(entity: Entity = .invalid, center: Vec3 = .zero, radius: Float = 0.1, end: Vec3? = nil) {
        self.entity = entity
        self.center = center
        self.radius = radius
        self.end = end
    }
}

/// Simulates its entity's mesh as cloth (see the notes at the top of ClothSystem.swift).
public struct Cloth: Component, Codable, Equatable, Sendable {
    public static let componentName = "Cloth"
    public static var fieldHints: [String: FieldHints] {
        ["cloth": FieldHints(tooltip: "A .cloth file (path under Assets/), asset:<id> or preset:<cape|flag|skirt|banner>; cloth.apply sets it"),
         "colliders": FieldHints(tooltip: "Spheres and capsules on bones the cloth keeps out of (a character's fitted body)"),
         "collidesWithCharacters": FieldHints(tooltip: "Keep out of nearby CharacterController capsules and sphere / capsule Colliders"),
         "isSimulating": FieldHints(tooltip: "Simulate (off: the mesh draws as it is)")]
    }

    /// The profile: a `.cloth` path under `Assets/`, "asset:<id>" or "preset:<name>".
    public var cloth: String
    public var colliders: [ClothBodyCollider]
    /// Nearby `CharacterController` capsules and sphere / capsule `Collider`s push the cloth too
    /// (those on the cloth's own character skipped when it has `colliders`).
    public var collidesWithCharacters: Bool
    public var isSimulating: Bool
    /// The runtime mesh the entity draws while simulated (set by `ClothSystem`; not saved).
    public var simulatedMesh: String = ""

    public init(cloth: String = "preset:flag", colliders: [ClothBodyCollider] = [], collidesWithCharacters: Bool = true, isSimulating: Bool = true) {
        self.cloth = cloth
        self.colliders = colliders
        self.collidesWithCharacters = collidesWithCharacters
        self.isSimulating = isSimulating
    }

    private enum CodingKeys: String, CodingKey { case cloth, colliders, collidesWithCharacters, isSimulating }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(cloth: try c.decodeIfPresent(String.self, forKey: .cloth) ?? "",
                  colliders: try c.decodeIfPresent([ClothBodyCollider].self, forKey: .colliders) ?? [],
                  collidesWithCharacters: try c.decodeIfPresent(Bool.self, forKey: .collidesWithCharacters) ?? true,
                  isSimulating: try c.decodeIfPresent(Bool.self, forKey: .isSimulating) ?? true)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(cloth, forKey: .cloth)
        try c.encode(colliders, forKey: .colliders)
        try c.encode(collidesWithCharacters, forKey: .collidesWithCharacters)
        try c.encode(isSimulating, forKey: .isSimulating)
    }
}

/// Steps every `Cloth` of a world (see the notes at the top of ClothSystem.swift).
@MainActor
public final class ClothSystem {
    public static let systemName = "cloth"

    /// One simulated cloth.
    final class Instance: @unchecked Sendable {
        let tag: String
        let profile: ClothProfile
        let binding: ClothBinding
        var simulation: ClothSimulation
        let meshKey: String
        var vertices: [MeshVertex]
        var targets: [Vec3] = []
        var previousTargets: [Vec3] = []
        var colliders: [ClothCollider] = []
        var previousColliders: [ClothCollider] = []
        var wind = ClothWind.calm
        var model = Mat4.identity
        var lastModel = Mat4.identity
        var frame = 0
        var published = false

        init(tag: String, profile: ClothProfile, binding: ClothBinding, simulation: ClothSimulation, meshKey: String) {
            self.tag = tag
            self.profile = profile
            self.binding = binding
            self.simulation = simulation
            self.meshKey = meshKey
            vertices = binding.source.vertices
        }
    }

    /// Resolves a `Cloth.cloth` key to a profile (presets always resolve).
    public var profiles: (String) -> ClothProfile?
    /// Resolves a `MeshRenderer` mesh key to its vertices (runtime meshes, then this closure).
    public var meshes: (String) -> MeshGeometry?
    public var jobs: JobSystem
    /// Cloths simulated in the last `step` and the seconds it took.
    public private(set) var simulatedCount = 0
    public private(set) var lastStepSeconds: Double = 0
    /// Steps taken in total.
    public private(set) var stepCount = 0

    private var instances: [Entity: Instance] = [:]
    private var frame = 0
    private let serial: Int
    private static var serials = 0

    public init(profiles: @escaping (String) -> ClothProfile? = { ClothResolver.profile($0, assets: nil) },
                meshes: @escaping (String) -> MeshGeometry? = { _ in nil }, jobs: JobSystem = .shared) {
        self.profiles = profiles
        self.meshes = meshes
        self.jobs = jobs
        Self.serials += 1
        serial = Self.serials
    }

    /// The simulation of `entity`'s cloth (nil before its first step or when it isn't simulated).
    public func simulation(of entity: Entity) -> ClothSimulation? { instances[entity]?.simulation }

    /// Steps every cloth `steps` times by `dt` (the world's fixed step), moving pins and colliders
    /// from where they were at the last call to where they are now, and publishes the vertices.
    public func step(_ world: World, steps: Int, dt: Float) {
        let start = ContinuousClock.now
        frame += 1
        var active: [Instance] = []
        let runtime = world.runtimeMeshes
        let environment = Self.environmentWind(world)
        let hasWeather = world.existingStore(WeatherVolume.self) != nil
        var characters: [(entity: Entity, collider: ClothCollider)] = []
        var gatheredCharacters = false

        world.query(Cloth.self, MeshRenderer.self) { entity, cloth, renderer in
            guard cloth.isSimulating, let profile = profiles(cloth.cloth) else { return }
            guard let matrix = world.get(GlobalTransform.self, for: entity)?.matrix else { return }
            let tag = cloth.cloth + "|" + renderer.mesh.key
            var instance = instances[entity]
            if instance?.tag != tag || instance?.profile != profile {
                guard let geometry = runtime.mesh(renderer.mesh.key) ?? meshes(renderer.mesh.key), !geometry.indices.isEmpty else { return }
                let binding = ClothBinding(geometry: geometry, profile: profile)
                guard binding.particleCount > 0 else { return }
                if let old = instance { runtime.remove(old.meshKey) }
                let key = "cloth:\(entity.index).\(entity.generation)#\(serial)"
                let fresh = Instance(tag: tag, profile: profile, binding: binding,
                                     simulation: ClothSimulation(rest: binding.rest, triangles: binding.triangles, pinned: binding.pinned,
                                                                 parameters: ClothParameters(profile)),
                                     meshKey: key)
                instances[entity] = fresh
                instance = fresh
            }
            guard let instance else { return }
            let first = instance.frame == 0
            instance.frame = frame
            instance.lastModel = first ? matrix : instance.model
            instance.model = matrix
            let joints = Self.joints(of: entity, binding: instance.binding, model: matrix, in: world)
            let targets = instance.binding.targets(model: matrix, joints: joints)
            instance.previousTargets = first || instance.targets.count != targets.count ? targets : instance.targets
            instance.targets = targets
            // Colliders: the profile's, the component's, nearby characters' and a floor.
            var colliders: [ClothCollider] = []
            if profile.collide {
                for shape in profile.colliders {
                    let frame = shape.bone.isEmpty ? matrix : (Self.bone(named: shape.bone, of: entity, in: world) ?? matrix)
                    colliders.append(Self.collider(center: shape.center, end: shape.end, radius: shape.radius, frame: frame))
                }
                for shape in cloth.colliders {
                    let owner = shape.entity == .invalid ? entity : shape.entity
                    guard let frame = world.get(GlobalTransform.self, for: owner)?.matrix else { continue }
                    colliders.append(Self.collider(center: shape.center, end: shape.end, radius: shape.radius, frame: frame))
                }
                if cloth.collidesWithCharacters {
                    if !gatheredCharacters {
                        characters = Self.characterColliders(world)
                        gatheredCharacters = true
                    }
                    let own = cloth.colliders.isEmpty ? Set<Entity>() : Set(Self.ancestors(of: entity, in: world))
                    let bounds = Self.bounds(of: targets, padding: profile.clampedSize.x + profile.clampedSize.y)
                    for (owner, collider) in characters where owner != entity && !own.contains(owner) {
                        guard let reach = collider.reach, Self.overlaps(bounds, reach) else { continue }
                        colliders.append(collider)
                    }
                }
                if let floor = profile.floor, floor.isFinite { colliders.append(.plane(point: Vec3(0, floor, 0), normal: Vec3(0, 1, 0))) }
            }
            instance.previousColliders = instance.colliders.count == colliders.count ? instance.colliders : colliders
            instance.colliders = colliders
            // Wind: the scene's, blended toward the weather's where it blows.
            var wind = environment
            if hasWeather {
                let c = world.weather.conditions(at: Vec3(matrix.c3.x, matrix.c3.y, matrix.c3.z))
                if c.presence > 0 {
                    wind.direction = Vec3(c.windDirection.x, 0, c.windDirection.y)
                    wind.strength += (c.windStrength - wind.strength) * c.presence
                    wind.gustiness += (c.gustiness - wind.gustiness) * c.presence
                }
            }
            let scale = profile.wind.isFinite ? max(profile.wind, 0) : 1
            let d = wind.horizontalDirection
            instance.wind = ClothWind(velocity: Vec3(d.x, 0, d.y) * (wind.effectiveStrength * ClothWind.speedPerStrength * scale),
                                      gustiness: wind.effectiveGustiness)
            // A first frame, or a jump of more than 2 m, starts at the targets.
            let jump = Vec3(matrix.c3.x - instance.lastModel.c3.x, matrix.c3.y - instance.lastModel.c3.y, matrix.c3.z - instance.lastModel.c3.z)
            if first || dot(jump, jump) > 4 {
                instance.simulation.reset(targets)
                instance.previousTargets = targets
            }
            active.append(instance)
        }

        // Step every cloth in parallel: one cloth per job, each sequential.
        let time = world.time.fixedElapsed
        let count = steps
        if count > 0 && !active.isEmpty {
            jobs.parallelFor(0..<active.count, batchSize: 1, name: "cloth") { range in
                for i in range { Self.advance(active[i], steps: count, dt: dt, time: time) }
            }
            stepCount += count
        }
        // Write back and publish.
        jobs.parallelFor(0..<active.count, batchSize: 1, name: "cloth.write") { range in
            for i in range {
                let instance = active[i]
                instance.binding.write(instance.simulation.positions, inverseModel: instance.model.inverse, into: &instance.vertices)
            }
        }
        for instance in active {
            if !instance.published || !runtime.updateVertices(instance.vertices, key: instance.meshKey) {
                var geometry = instance.binding.source
                geometry.vertices = instance.vertices
                geometry.skin = nil  // posed already
                runtime.setMesh(geometry, key: instance.meshKey)
                instance.published = true
            }
        }
        // Point each entity at its mesh; forget cloths that went away.
        for (entity, instance) in instances {
            if instance.frame != frame {
                runtime.remove(instance.meshKey)
                instances[entity] = nil
                if var cloth = world.get(Cloth.self, for: entity), !cloth.simulatedMesh.isEmpty {
                    cloth.simulatedMesh = ""
                    world.add(cloth, to: entity)
                }
            } else if var cloth = world.get(Cloth.self, for: entity), cloth.simulatedMesh != instance.meshKey {
                cloth.simulatedMesh = instance.meshKey
                world.add(cloth, to: entity)
            }
        }
        simulatedCount = active.count
        let d = ContinuousClock.now - start
        lastStepSeconds = Double(d.components.seconds) + Double(d.components.attoseconds) * 1e-18
    }

    /// Forgets every cloth (their meshes too).
    public func removeAll(from world: World) {
        for (entity, instance) in instances {
            world.runtimeMeshes.remove(instance.meshKey)
            if var cloth = world.get(Cloth.self, for: entity) {
                cloth.simulatedMesh = ""
                world.add(cloth, to: entity)
            }
        }
        instances = [:]
    }

    /// `steps` fixed steps of one cloth, the pins and colliders swept across them.
    nonisolated private static func advance(_ instance: Instance, steps: Int, dt: Float, time: Double) {
        let from = instance.previousTargets, to = instance.targets
        let oldColliders = instance.previousColliders, newColliders = instance.colliders
        var lastTargets = from
        for k in 0..<steps {
            let t = Float(k + 1) / Float(steps)
            let targets = t >= 1 ? to : zip(from, to).map { $0 + ($1 - $0) * t }
            let colliders = t >= 1 ? newColliders : newColliders.indices.map { newColliders[$0].lerp(from: oldColliders[$0], t) }
            let previous = k == 0 ? oldColliders : newColliders.indices.map {
                newColliders[$0].lerp(from: oldColliders[$0], Float(k) / Float(steps))
            }
            instance.simulation.step(dt: dt, targets: targets, previousTargets: lastTargets, colliders: colliders,
                                     previousColliders: previous, wind: instance.wind, time: time - Double(dt) * Double(steps - k - 1))
            lastTargets = targets
        }
    }

    // MARK: Gathering

    /// The joint matrices posing `entity`'s skinned mesh (nil for a rigid one or no `Skin`).
    static func joints(of entity: Entity, binding: ClothBinding, model: Mat4, in world: World) -> [Mat4]? {
        guard binding.skin != nil, binding.jointCount > 0, let skin = world.get(Skin.self, for: entity) else { return nil }
        return SkinPose.joints(of: skin, meshWorld: model, jointCount: binding.jointCount) { joint in
            world.get(GlobalTransform.self, for: joint)?.matrix
        }
    }

    /// The world matrix of the joint named `name` in `entity`'s `Skin`, else of an ancestor's descendant so named.
    static func bone(named name: String, of entity: Entity, in world: World) -> Mat4? {
        if let skin = world.get(Skin.self, for: entity) {
            for joint in skin.joints where world.get(Name.self, for: joint)?.value == name {
                return world.get(GlobalTransform.self, for: joint)?.matrix
            }
        }
        return nil
    }

    static func collider(center: Vec3, end: Vec3?, radius: Float, frame: Mat4) -> ClothCollider {
        func point(_ p: Vec3) -> Vec3 {
            let q = frame * Vec4(p, 1)
            return Vec3(q.x, q.y, q.z)
        }
        let scale = length(Vec3(frame.c0.x, frame.c0.y, frame.c0.z))
        let r = max(radius.isFinite ? radius : 0, 0) * (scale.isFinite && scale > 0 ? scale : 1)
        if let end { return .capsule(a: point(center), b: point(end), radius: r) }
        return .sphere(center: point(center), radius: r)
    }

    /// Every `CharacterController` capsule and sphere / capsule `Collider` (not triggers) in world space.
    static func characterColliders(_ world: World) -> [(entity: Entity, collider: ClothCollider)] {
        var out: [(Entity, ClothCollider)] = []
        world.query(CharacterController.self) { entity, controller in
            guard let m = world.get(GlobalTransform.self, for: entity)?.matrix else { return }
            let r = controller.radius, h = max(controller.height, 2 * r)
            out.append((entity, collider(center: Vec3(0, r, 0), end: Vec3(0, h - r, 0), radius: r, frame: m)))
        }
        world.query(Collider.self) { entity, c in
            guard !c.isTrigger, let m = world.get(GlobalTransform.self, for: entity)?.matrix else { return }
            let frame = m * Mat4(translation: c.offset, rotation: c.rotation, scale: Vec3(1, 1, 1))
            switch c.shape {
            case .sphere(let radius): out.append((entity, collider(center: .zero, end: nil, radius: radius, frame: frame)))
            case .capsule(let radius, let halfHeight):
                out.append((entity, collider(center: Vec3(0, -halfHeight, 0), end: Vec3(0, halfHeight, 0), radius: radius, frame: frame)))
            default: break
            }
        }
        return out
    }

    static func ancestors(of entity: Entity, in world: World) -> [Entity] {
        var out: [Entity] = []
        var up = world.parent(of: entity)
        while let e = up, out.count < 256 {
            out.append(e)
            up = world.parent(of: e)
        }
        // The character's own collider entities hang under the same root.
        if let root = out.last {
            var stack = world.children(of: root)
            while let e = stack.popLast(), out.count < 4096 {
                out.append(e)
                stack += world.children(of: e)
            }
        }
        return out
    }

    static func bounds(of points: [Vec3], padding: Float) -> (lo: Vec3, hi: Vec3) {
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        for p in points {
            lo = pointwiseMin(lo, p)
            hi = pointwiseMax(hi, p)
        }
        return (lo - Vec3(repeating: padding), hi + Vec3(repeating: padding))
    }

    static func overlaps(_ box: (lo: Vec3, hi: Vec3), _ sphere: (center: Vec3, radius: Float)) -> Bool {
        let c = pointwiseMin(pointwiseMax(sphere.center, box.lo), box.hi)
        let d = c - sphere.center
        return dot(d, d) <= sphere.radius * sphere.radius
    }

    /// The scene's wind (`SceneEnvironment` with the lowest entity index, else calm).
    static func environmentWind(_ world: World) -> Wind {
        var best: (Entity, Wind)?
        world.query(SceneEnvironment.self) { entity, environment in
            if best == nil || entity.index < best!.0.index { best = (entity, environment.wind) }
        }
        return best?.1 ?? .calm
    }
}

extension ClothCollider {
    /// Interpolated a fraction `t` of the way from `previous` (same kind) to self.
    func lerp(from previous: ClothCollider, _ t: Float) -> ClothCollider {
        switch (previous, self) {
        case let (.sphere(c0, _), .sphere(c1, r)): .sphere(center: c0 + (c1 - c0) * t, radius: r)
        case let (.capsule(a0, b0, _), .capsule(a1, b1, r)): .capsule(a: a0 + (a1 - a0) * t, b: b0 + (b1 - b0) * t, radius: r)
        default: self
        }
    }
}

extension World {
    /// Adds the "cloth" system in `.renderPrep` (see the notes at the top of ClothSystem.swift),
    /// reading `.cloth` files and asset meshes from `assets`. Returns it (`step` it yourself in
    /// worlds whose systems don't run).
    @discardableResult
    public func addClothSimulation(assets: @escaping @MainActor () -> AssetDatabase?, jobs: JobSystem = .shared) -> ClothSystem {
        let system = ClothSystem(profiles: { ClothResolver.profile($0, assets: assets()) },
                                 meshes: { key in
                                     guard let reference = AssetReference(key) else { return nil }
                                     return assets()?.mesh(reference)
                                 }, jobs: jobs)
        removeSystem(named: ClothSystem.systemName)
        addSystem(ClothSystem.systemName, stage: .renderPrep) { world in
            guard world.existingStore(Cloth.self) != nil else { return }
            system.step(world, steps: world.time.fixedStepsThisFrame, dt: Float(world.fixedTimestep))
        }
        return system
    }
}
