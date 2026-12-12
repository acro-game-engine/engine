/// The CPU side of `SceneRenderer`, free of GPU resources (and unit-tested on its own):
/// gathering entities into `RenderItem`s (`RenderPrep`), remembering last frame's
/// transforms for motion vectors (`MotionHistory`), and culling, batching and sorting them
/// into instanced draws (`RenderList`).
import EngineAssets
import EngineAudio
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineText

/// Per-instance data, vertex buffer 1 of the mesh shaders (160 bytes).
public struct MeshInstance: Equatable, Sendable, BitwiseCopyable {
    public var model: Mat4
    /// Last frame's model matrix, for motion vectors (equal to `model` for a still object).
    public var previousModel: Mat4
    /// Linear RGB tint times the material color, a: opacity.
    public var color: Vec4
    /// x: receives shadows (0 / 1), yzw: the emissive multiplier minus one (`MeshRenderer.emissiveTint`
    /// x `emissiveStrength`; zero is the material's emission unchanged).
    public var params: Vec4

    public init(model: Mat4, previousModel: Mat4, color: Vec4, params: Vec4) {
        self.model = model
        self.previousModel = previousModel
        self.color = color
        self.params = params
    }

    static let zero = MeshInstance(model: .identity, previousModel: .identity, color: .zero, params: .zero)

    static let layout = VertexLayout(
        stride: MemoryLayout<MeshInstance>.stride,
        attributes: (0..<8).map { VertexAttribute(location: 3 + $0, format: .float4, offset: $0 * MemoryLayout<Vec4>.stride) } + [
            VertexAttribute(location: 11, format: .float4, offset: MemoryLayout<MeshInstance>.offset(of: \.color)!),
            VertexAttribute(location: 12, format: .float4, offset: MemoryLayout<MeshInstance>.offset(of: \.params)!),
        ])
}

/// Each entity's previous-frame world matrix, so moving objects get motion vectors.
///
/// Keyed by entity slot index and checked against the generation, so despawned entities
/// (and reused slots) never pick up someone else's history. An entry counts only if it
/// was recorded in the immediately preceding frame; otherwise the object is treated as
/// still (it just appeared or wasn't drawn last frame).
public struct MotionHistory: Sendable {
    struct Slot: Sendable {
        var generation: UInt32
        var frame: Int
        var matrix: Mat4
    }

    private var slots: [Slot] = []
    public private(set) var frame = 0

    public init() {}

    /// Starts a new frame; call once before the frame's `previousMatrix` calls.
    public mutating func beginFrame() { frame += 1 }

    /// Forgets all history (camera cuts, teleports): next frame nothing has motion.
    public mutating func reset() { frame += 1 }

    /// Returns `entity`'s matrix from the previous frame (or `current` if there is none) and
    /// records `current` for the next frame.
    public mutating func previousMatrix(for entity: Entity, current: Mat4) -> Mat4 {
        let index = Int(entity.index)
        if index >= slots.count {
            slots.append(contentsOf: repeatElement(Slot(generation: .max, frame: .min, matrix: .identity),
                                                   count: max(index + 1 - slots.count, slots.count)))
        }
        return withUnsafeMutablePointer(to: &slots[index]) { slot in
            let previous = slot.pointee.generation == entity.generation && slot.pointee.frame == frame - 1
                ? slot.pointee.matrix : current
            slot.pointee = Slot(generation: entity.generation, frame: frame, matrix: current)
            return previous
        }
    }
}

/// One entity to draw this frame, resolved from its components.
public struct RenderItem: Sendable {
    public var entity: Entity
    public var mesh: Int
    public var material: Int
    public var instance: MeshInstance
    /// World-space bounds.
    public var bounds: Bounds
    public var castsShadows: Bool
    public var transparent: Bool
    /// The material is alpha-tested (`MaterialTraits.alphaTested`), so its shadow batch keeps it.
    public var alphaTested: Bool
    /// Index into `RenderPrep.skins` for a skinned mesh (drawn in a batch of its own), else -1.
    public var skin: Int

    public init(entity: Entity, mesh: Int, material: Int, instance: MeshInstance, bounds: Bounds,
                castsShadows: Bool, transparent: Bool, alphaTested: Bool = false, skin: Int = -1) {
        self.entity = entity
        self.mesh = mesh
        self.material = material
        self.instance = instance
        self.bounds = bounds
        self.castsShadows = castsShadows
        self.transparent = transparent
        self.alphaTested = alphaTested
        self.skin = skin
    }
}

/// Collects a world's `MeshRenderer`s into `RenderItem`s and finds its camera, light and
/// environment. Mesh and material handles resolve through `meshes` (local bounds) and
/// `materials` (whether the material blends or is alpha-tested); entities naming unknown keys are skipped.
/// Entities drawing a mesh in `skinnedMeshes` get this frame's joint matrices (`skins`, from
/// their `Skin`) and bounds around the posed mesh.
@MainActor
public struct RenderPrep {
    public var meshes = AssetRegistry<Bounds>()
    public var materials = AssetRegistry<MaterialTraits>()
    /// Skinned meshes by mesh id.
    public var skinnedMeshes: [Int: SkinnedMeshInfo] = [:]
    public var motion = MotionHistory()
    public var skinHistory = SkinHistory()
    /// Poses skinned meshes in parallel (the result doesn't depend on its thread count).
    public var jobs = JobSystem.shared
    public internal(set) var items: [RenderItem] = []
    /// The joint matrices of this frame's skinned items (`RenderItem.skin`).
    public private(set) var skins: [SkinPose] = []
    /// Keys entities referenced that aren't registered (reported once by the renderer).
    public internal(set) var missingKeys: Set<String> = []
    /// The same, split by what the entity wanted the key for.
    public internal(set) var missingMeshKeys: Set<String> = []
    public internal(set) var missingMaterialKeys: Set<String> = []
    /// Where `MeshLOD` distances are measured from (the camera); nil draws every entity's level 0.
    public var lodViewpoint: Vec3?
    /// Draws `MeshLOD.lowQualityMaterial`s instead of the renderers' materials.
    public var lowQuality = false
    /// Multiplies every `MeshLOD` and `HLODCluster` distance (`RenderQuality.detailDistanceScale`).
    public var lodScale: Float = 1
    /// Multiplies every `DrawDistance` (`RenderQuality.drawDistanceScale`).
    public var drawDistanceScale: Float = 1
    /// Merged meshes of `HLODCluster`s by cluster entity (built by `SceneRenderer`; RenderPrep+HLOD.swift).
    public var hlodProxies: [Entity: HLODProxy] = [:]
    /// Clusters the last gather found without an up-to-date proxy (for `SceneRenderer` to build).
    public internal(set) var pendingHLODClusters: [Entity] = []
    /// Whether each cluster drew its proxy last frame (for hysteresis).
    var hlodFar: [Entity: Bool] = [:]
    /// Members of clusters drawn as proxies this gather.
    var hlodHidden: Set<Entity> = []
    /// What draw distances and HLOD clusters did in the last gather.
    public internal(set) var worldStats = RenderPrepStats()
    /// The `MeshLOD` level each entity drew last (for hysteresis) and the frame it was seen.
    private var lodLevels: [Entity: (level: Int, frame: Int)] = [:]
    private var lodFrame = 0
    /// Fur (RenderPrep+Fur.swift): this gather's fur items per entity, the springs by entity, the
    /// skinned springs by `RenderItem.skin` (world-space lags, one per joint), and the clock.
    var furGroups: [FurGroup] = []
    var furSpringState: [Entity: FurSprings] = [:]
    public internal(set) var furSkinSprings: [Int: [Vec4]] = [:]
    var furFrame = 0
    /// The tag of the fur meshes registered per "material|mesh" pair (`SceneRenderer.syncGroomMeshes`).
    var furTags: [String: String] = [:]
    /// Pixels per meter at 1 m from the camera (projection y scale x half the render height; 0:
    /// unknown) and the projected fur length each drawn shell covers (`RenderPrep.furShellCount`).
    public var furPixelScale: Float = 0
    public var furPixelsPerShell: Float = 3
    /// Seconds the fur's springs run by (`SceneRenderer` sets it each frame).
    public var furTime: Float = 0

    public init() {}

    /// The `MeshLOD` level `entity` drew in the last gather (nil if it has none or nothing was measured).
    public func lodLevel(of entity: Entity) -> Int? { lodLevels[entity]?.level }

    /// The mesh and material keys `renderer` draws with this frame under `lod` (an empty mesh key:
    /// nothing at this level). A level's mesh or material that isn't registered yet is reported
    /// missing (so it loads) and the entity keeps what it drew.
    private mutating func lodKeys(_ lod: MeshLOD, entity: Entity, renderer: MeshRenderer, model: Mat4) -> (mesh: String, material: String) {
        var materialKey = renderer.material.key
        if lowQuality, let low = lod.lowQualityMaterial?.key {
            if materials.contains(low) { materialKey = low } else { missingKeys.insert(low); missingMaterialKeys.insert(low) }
        }
        guard let eye = lodViewpoint else { return (renderer.mesh.key, materialKey) }
        var distance: Float
        if let sphere = lod.sphere {
            distance = MeshLOD.distance(from: eye, toSphere: sphere, model: model)
        } else {
            guard let base = meshes.id(of: renderer.mesh.key) else { return (renderer.mesh.key, materialKey) }
            distance = MeshLOD.distance(from: eye, to: meshes[base].transformed(by: model))
        }
        if lodScale > 0 && lodScale != 1 { distance /= lodScale }
        let previous = lodLevels[entity]?.level ?? -1
        var level = lod.level(distance: distance, current: previous)
        // Whether a level's mesh and material are ready, reporting what isn't.
        func ready(_ level: Int, report: Bool) -> Bool {
            guard level > 0 else { return true }
            let key = lod.mesh(level: level, base: renderer.mesh).key
            var ok = true
            if !key.isEmpty && !meshes.contains(key) {
                if report { missingKeys.insert(key); missingMeshKeys.insert(key) }
                ok = false
            }
            if let material = lod.material(level: level)?.key, !materials.contains(material) {
                if report { missingKeys.insert(material); missingMaterialKeys.insert(material) }
                ok = false
            }
            return ok
        }
        if !ready(level, report: true) {
            level = max(previous, 0)
            if !ready(level, report: false) { level = 0 }
        }
        lodLevels[entity] = (level, lodFrame)
        return (lod.mesh(level: level, base: renderer.mesh).key, lod.material(level: level)?.key ?? materialKey)
    }

    /// Rebuilds `items` from every visible entity with a `GlobalTransform` and a
    /// `MeshRenderer`, and advances the motion history by one frame.
    public mutating func gather(world: World) {
        motion.beginFrame()
        items.removeAll(keepingCapacity: true)
        skins.removeAll(keepingCapacity: true)
        let hasArrays = world.existingStore(MeshArray.self) != nil
        let hasLODs = world.existingStore(MeshLOD.self) != nil
        let hasGrooms = world.existingStore(GroomRenderer.self) != nil
        let hasCloth = world.existingStore(Cloth.self) != nil
        let hasBlendShapes = world.existingStore(BlendShapes.self) != nil
        let hasDrawDistances = world.existingStore(DrawDistance.self) != nil && lodViewpoint != nil
        let drawSettings = hasDrawDistances ? Self.findDrawDistanceSettings(in: world) : DrawDistanceSettings()
        worldStats = RenderPrepStats()
        gatherHLOD(world: world, drawSettings: drawSettings)
        let hidesMembers = !hlodHidden.isEmpty
        furGroups.removeAll(keepingCapacity: true)
        furSkinSprings.removeAll(keepingCapacity: true)
        lodFrame += 1
        var lodSeen = 0
        world.query(GlobalTransform.self, MeshRenderer.self) { entity, transform, renderer in
            guard renderer.isVisible else { return }
            if hidesMembers && hlodHidden.contains(entity) { return }  // drawn by its cluster's merged mesh
            // Draw distance: past it nothing, over its last tenth a shrinking copy.
            var fade: Float = 1
            if hasDrawDistances, let drawDistance = world.get(DrawDistance.self, for: entity), let eye = lodViewpoint,
               let base = meshes.id(of: renderer.mesh.key) {
                let bounds = meshes[base].transformed(by: transform.matrix)
                fade = DrawDistanceSettings.fade(distance: MeshLOD.distance(from: eye, to: bounds),
                                                 limit: drawDistance.limit(drawSettings, scale: drawDistanceScale))
                if fade <= 0 {
                    worldStats.beyondDrawDistance += 1
                    return
                }
                if fade < 1 { worldStats.fading += 1 }
            }
            var meshKey = renderer.mesh.key, materialKey = renderer.material.key
            if hasLODs, let lod = world.get(MeshLOD.self, for: entity) {
                (meshKey, materialKey) = lodKeys(lod, entity: entity, renderer: renderer, model: transform.matrix)
                lodSeen += 1
                if meshKey.isEmpty { return }  // nothing at this level
            }
            // Simulated cloth (ClothSystem.swift) draws its own mesh in place of the source mesh.
            if hasCloth, meshKey == renderer.mesh.key, let cloth = world.get(Cloth.self, for: entity), !cloth.simulatedMesh.isEmpty,
               meshes.contains(cloth.simulatedMesh) {
                meshKey = cloth.simulatedMesh
            }
            // Blend shapes (BlendShapes.swift) draw their entity's morphed copy of the mesh.
            if hasBlendShapes, meshKey == renderer.mesh.key, let shapes = world.get(BlendShapes.self, for: entity),
               !shapes.morphedMesh.isEmpty, meshes.contains(shapes.morphedMesh) {
                meshKey = shapes.morphedMesh
            }
            let mesh = meshes.id(of: meshKey), material = materials.id(of: materialKey)
            guard let mesh, let material else {
                if mesh == nil {
                    missingKeys.insert(meshKey)
                    missingMeshKeys.insert(meshKey)
                }
                if material == nil {
                    missingKeys.insert(materialKey)
                    missingMaterialKeys.insert(materialKey)
                }
                return
            }
            var model = transform.matrix
            var previous = motion.previousMatrix(for: entity, current: model)
            if fade < 1 {
                let center = meshes[mesh].transformed(by: model).center
                model = Self.shrink(model, about: center, by: fade)
                previous = Self.shrink(previous, about: center, by: fade)
            }
            if hasArrays, let array = world.get(MeshArray.self, for: entity) {
                // One item per copy; copies don't skin.
                let local = meshes[mesh]
                let transparent = renderer.opacity < 1 || materials[material].blends
                let alphaTested = materials[material].alphaTested
                let receives = Vec4(renderer.receivesShadows ? 1 : 0, 0, 0, 0)
                let placements = array.placements()
                items.reserveCapacity(items.count + placements.count)
                for placement in placements {
                    let m = MeshArray.offset(model, by: placement.offset)
                    items.append(RenderItem(
                        entity: entity, mesh: mesh, material: material,
                        instance: MeshInstance(model: m, previousModel: MeshArray.offset(previous, by: placement.offset),
                                               color: Vec4(renderer.tint * placement.tint, renderer.opacity), params: receives),
                        bounds: local.transformed(by: m), castsShadows: renderer.castsShadows,
                        transparent: transparent, alphaTested: alphaTested))
                }
                return
            }
            var skin = -1
            if !skinnedMeshes.isEmpty, let info = skinnedMeshes[mesh] {
                // Posed below, in parallel.
                skin = skins.count
                skins.append(SkinPose(joints: [], previousJoints: []))
                pendingSkins.append(PendingSkin(item: items.count, entity: entity, model: model, skin: world.get(Skin.self, for: entity),
                                                info: info))
            }
            items.append(RenderItem(
                entity: entity, mesh: mesh, material: material,
                instance: MeshInstance(model: model, previousModel: previous, color: Vec4(renderer.tint, renderer.opacity),
                                       params: Vec4(renderer.receivesShadows ? 1 : 0, renderer.emissiveTint.x * renderer.emissiveStrength - 1,
                                                    renderer.emissiveTint.y * renderer.emissiveStrength - 1,
                                                    renderer.emissiveTint.z * renderer.emissiveStrength - 1)),
                bounds: meshes[mesh].transformed(by: model),
                castsShadows: renderer.castsShadows,
                transparent: renderer.opacity < 1 || materials[material].blends,
                alphaTested: materials[material].alphaTested,
                skin: skin))
            if hasGrooms, let groom = world.get(GroomRenderer.self, for: entity), groom.isVisible {
                appendFur(groom, base: items.count - 1, meshKey: renderer.mesh.key, entity: entity)
            }
        }
        if lodLevels.count > 2 * lodSeen + 64 { lodLevels = lodLevels.filter { $0.value.frame == lodFrame } }
        gatherLines(world: world)
        poseSkins(world: world)
        finishFur(world: world)
    }

    /// Adds an item for every visible `LineRenderer` whose generated mesh is registered under
    /// `LineRenderer.meshKey(for:)` (`SceneRenderer.syncLineMeshes`).
    private mutating func gatherLines(world: World) {
        world.query(GlobalTransform.self, LineRenderer.self) { entity, transform, line in
            guard line.isVisible, let mesh = meshes.id(of: LineRenderer.meshKey(for: entity)),
                  let material = materials.id(of: line.material.key) else {
                if !materials.contains(line.material.key) {
                    missingKeys.insert(line.material.key)
                    missingMaterialKeys.insert(line.material.key)
                }
                return
            }
            let model = transform.matrix
            let previous = motion.previousMatrix(for: entity, current: model)
            items.append(RenderItem(
                entity: entity, mesh: mesh, material: material,
                instance: MeshInstance(model: model, previousModel: previous, color: Vec4(line.tint, line.opacity),
                                       params: Vec4(line.receivesShadows ? 1 : 0, 0, 0, 0)),
                bounds: meshes[mesh].transformed(by: model),
                castsShadows: line.castsShadows,
                transparent: line.opacity < 1 || materials[material].blends,
                alphaTested: materials[material].alphaTested,
                skin: -1))
        }
    }

    /// A skinned item waiting for its joint matrices.
    private struct PendingSkin {
        var item: Int
        var entity: Entity
        var model: Mat4
        var skin: Skin?
        var info: SkinnedMeshInfo
    }
    private var pendingSkins: [PendingSkin] = []

    /// Computes the joint matrices and posed bounds of this frame's skinned items on `jobs`
    /// (each reads only its joints' `GlobalTransform`s), then records the history in item order.
    private mutating func poseSkins(world: World) {
        guard !pendingSkins.isEmpty else { return }
        defer { pendingSkins.removeAll(keepingCapacity: true) }
        let pending = pendingSkins
        let transforms = world.existingStore(GlobalTransform.self)?.view
        let posed = jobs.parallelMap(pending.count, batchSize: 16, name: "skin poses") { k -> (joints: [Mat4], bounds: Bounds?) in
            let p = pending[k]
            let joints = SkinPose.joints(of: p.skin, meshWorld: p.model, jointCount: p.info.jointCount) { joint in
                guard let transforms, let dense = transforms.denseIndex(of: joint) else { return nil }
                return transforms.values[dense].matrix
            }
            return (joints, SkinPose.bounds(p.info.jointBounds, joints: joints))
        }
        for (k, (p, pose)) in zip(pending, posed).enumerated() {
            let previousJoints = skinHistory.previousJoints(for: p.entity, current: pose.joints, frame: motion.frame)
            skins[k] = SkinPose(joints: pose.joints, previousJoints: previousJoints)
            if let bounds = pose.bounds { items[p.item].bounds = bounds.transformed(by: p.model) }
        }
    }

    /// The camera to render from: `preferred` if it has a `Camera`, else the active camera
    /// with the lowest entity index.
    public static func findCamera(in world: World, preferred: Entity? = nil) -> (entity: Entity, camera: Camera, world: Mat4)? {
        func worldMatrix(_ entity: Entity) -> Mat4 {
            world.get(GlobalTransform.self, for: entity)?.matrix ?? world.worldMatrix(of: entity)
        }
        if let preferred, let camera = world.get(Camera.self, for: preferred) {
            return (preferred, camera, worldMatrix(preferred))
        }
        var best: (entity: Entity, camera: Camera)?
        world.query(Camera.self) { entity, camera in
            guard camera.isActive else { return }
            if best == nil || entity.index < best!.entity.index { best = (entity, camera) }
        }
        return best.map { ($0.entity, $0.camera, worldMatrix($0.entity)) }
    }

    /// The directional light with the lowest entity index, with its world matrix.
    public static func findLight(in world: World) -> (light: DirectionalLight, world: Mat4)? {
        var best: (entity: Entity, light: DirectionalLight)?
        world.query(DirectionalLight.self) { entity, light in
            if best == nil || entity.index < best!.entity.index { best = (entity, light) }
        }
        return best.map { ($0.light, world.get(GlobalTransform.self, for: $0.entity)?.matrix ?? world.worldMatrix(of: $0.entity)) }
    }

    /// The `SceneEnvironment` with the lowest entity index, or the defaults.
    public static func findEnvironment(in world: World) -> SceneEnvironment {
        var best: (entity: Entity, environment: SceneEnvironment)?
        world.query(SceneEnvironment.self) { entity, environment in
            if best == nil || entity.index < best!.entity.index { best = (entity, environment) }
        }
        return best?.environment ?? SceneEnvironment()
    }
}

/// Decides which shadow casters can affect the image: a caster must be inside the light's
/// frustum, and the volume its shadow can fall in (its box swept away from the light down
/// to the lowest receiver) must intersect the camera's frustum.
public struct ShadowCasterCulling: Sendable {
    public var lightFrustum: Frustum
    /// Unit direction toward the light.
    public var toLight: Vec3
    /// The lowest y of any shadow receiver: shadows can't land below it.
    public var receiverFloor: Float
    /// Longest sweep, for grazing light (the shadow frustum's depth is a good bound).
    public var maxSweep: Float

    public init(lightFrustum: Frustum, toLight: Vec3, receiverFloor: Float, maxSweep: Float) {
        self.lightFrustum = lightFrustum
        self.toLight = toLight
        self.receiverFloor = receiverFloor
        self.maxSweep = maxSweep
    }

    public func castsVisibleShadow(_ bounds: Bounds, view: Frustum) -> Bool {
        guard lightFrustum.intersects(center: bounds.center, halfExtent: bounds.halfExtent) else { return false }
        let drop = bounds.center.y + bounds.halfExtent.y - receiverFloor
        let length = toLight.y > 0 ? min(max(drop, 0) / toLight.y, maxSweep) : maxSweep
        return view.intersects(center: bounds.center, halfExtent: bounds.halfExtent, sweptBy: -toLight * length)
    }
}

/// A run of instances in `RenderList.instances` drawn with one mesh and material.
public struct RenderBatch: Equatable, Sendable {
    public var mesh: Int
    /// -1 for shadow batches drawn depth only (any material); alpha-tested shadow batches keep theirs.
    public var material: Int
    public var first: Int
    public var count: Int
    /// The skinned item's `RenderItem.skin` (its batch has one instance), else -1.
    public var skin: Int

    public init(mesh: Int, material: Int, first: Int, count: Int, skin: Int = -1) {
        self.mesh = mesh
        self.material = material
        self.first = first
        self.count = count
        self.skin = skin
    }
}

/// Counters from the last `RenderList.build`.
public struct RenderListStats: Equatable, Sendable {
    public var items = 0
    public var opaque = 0
    public var transparent = 0
    /// Outside the camera's frustum.
    public var culled = 0
    public var shadowCasters = 0
    /// Casters skipped because their shadow can't be seen.
    public var culledShadowCasters = 0
    public var drawCalls = 0
}

/// One frame's draws: culled, grouped into instanced batches and sorted.
///
/// `instances` holds every instance once per pass that draws it, laid out as opaque
/// batches, then the transparent ones, then the shadow batches, so it can be uploaded in
/// one copy. Opaque batches group by (mesh, material) in order of first appearance;
/// transparent instances are sorted back to front by the distance from the camera to their
/// bounds' center (ties by entity index), and consecutive ones sharing mesh and material
/// share a batch. Shadow batches group casters by mesh, and alpha-tested ones by mesh and
/// material (their batch keeps the material, others have -1). Skinned items get a batch each, except consecutive ones sharing skin, mesh and material (an entity fur shells).
public struct RenderList {
    public private(set) var instances: [MeshInstance] = []
    public private(set) var opaque: [RenderBatch] = []
    public private(set) var transparent: [RenderBatch] = []
    public private(set) var shadow: [RenderBatch] = []
    public private(set) var stats = RenderListStats()

    // Scratch, kept between frames to avoid reallocating.
    private var slotOfItem: [Int32] = []
    private var shadowSlotOfItem: [Int32] = []
    private var transparentItems: [(item: Int32, distance: Float)] = []
    private var opaqueSlots: [Int64: Int] = [:]
    private var shadowSlots: [Int64: Int] = [:]
    private var visibility: [UInt8] = []
    /// Runs the visibility tests (in batches of 4096 items; the result doesn't depend on its
    /// thread count).
    public var jobs = JobSystem.shared

    public init() {}

    /// Culls and batches `items` for a camera seeing `view` from `cameraPosition`, plus, with
    /// `shadows`, the casters whose shadow it can see. `cameraBatches: false` builds only the
    /// shadow batches (opaque and transparent stay empty, and nothing counts as culled).
    public mutating func build(items: [RenderItem], view: Frustum, cameraPosition: Vec3, shadows: ShadowCasterCulling?,
                               cameraBatches: Bool = true) {
        stats = RenderListStats(items: items.count)
        opaque.removeAll(keepingCapacity: true)
        transparent.removeAll(keepingCapacity: true)
        shadow.removeAll(keepingCapacity: true)
        transparentItems.removeAll(keepingCapacity: true)
        opaqueSlots.removeAll(keepingCapacity: true)
        shadowSlots.removeAll(keepingCapacity: true)
        slotOfItem.removeAll(keepingCapacity: true)
        slotOfItem.append(contentsOf: repeatElement(-1, count: items.count))
        shadowSlotOfItem.removeAll(keepingCapacity: true)
        shadowSlotOfItem.append(contentsOf: repeatElement(-1, count: items.count))

        // Visibility tests first, in parallel: one flag byte per item (1: in view, 2: casts a
        // visible shadow).
        visibility.removeAll(keepingCapacity: true)
        visibility.append(contentsOf: repeatElement(0, count: items.count))
        let jobs = self.jobs
        visibility.withUnsafeMutableBufferPointer { flags in
            jobs.parallelFor(items.indices, batchSize: 4096, name: "cull") { range in
                for i in range {
                    let item = items[i]
                    var flag: UInt8 = 0
                    if cameraBatches && view.intersects(center: item.bounds.center, halfExtent: item.bounds.halfExtent) { flag |= 1 }
                    if let shadows, item.castsShadows, shadows.castsVisibleShadow(item.bounds, view: view) { flag |= 2 }
                    flags[i] = flag
                }
            }
        }

        // Classify and count, in item order. `count` of each batch is used as a counter here.
        var lastKey = Int64.min, lastSlot = -1  // Int64 keys: Int is 32-bit on wasm32
        var lastSkinned: (skin: Int, mesh: Int, material: Int)?
        for (i, item) in items.enumerated() {
            if shadows != nil, item.castsShadows {
                if visibility[i] & 2 != 0 {
                    let slot: Int
                    // Alpha-tested casters need their material; the rest share a depth-only batch per mesh.
                    let material = item.alphaTested ? item.material : -1
                    let key = Int64(item.mesh) << 32 | (Int64(material) & 0xffff_ffff)
                    if item.skin < 0, let existing = shadowSlots[key] {
                        slot = existing
                    } else {
                        slot = shadow.count
                        if item.skin < 0 { shadowSlots[key] = slot }
                        shadow.append(RenderBatch(mesh: item.mesh, material: material, first: 0, count: 0, skin: item.skin))
                    }
                    shadow[slot].count += 1
                    shadowSlotOfItem[i] = Int32(slot)
                    stats.shadowCasters += 1
                } else {
                    stats.culledShadowCasters += 1
                }
            }
            guard cameraBatches else { continue }
            guard visibility[i] & 1 != 0 else {
                stats.culled += 1
                continue
            }
            if item.transparent {
                let d = item.bounds.center - cameraPosition
                transparentItems.append((Int32(i), dot(d, d)))
                continue
            }
            let key = item.skin < 0 ? Int64(item.mesh) << 32 | Int64(item.material) : Int64.min
            let slot: Int
            if key == lastKey && item.skin < 0 {
                slot = lastSlot
            } else if item.skin >= 0, let last = lastSkinned, last == (item.skin, item.mesh, item.material) {
                // Instances of one posed mesh (a skinned entity's fur shells) share its batch and pose.
                slot = lastSlot
            } else if item.skin < 0, let existing = opaqueSlots[key] {
                slot = existing
            } else {
                slot = opaque.count
                if item.skin < 0 { opaqueSlots[key] = slot }
                opaque.append(RenderBatch(mesh: item.mesh, material: item.material, first: 0, count: 0, skin: item.skin))
            }
            lastKey = key
            lastSlot = slot
            lastSkinned = item.skin >= 0 ? (item.skin, item.mesh, item.material) : nil
            opaque[slot].count += 1
            slotOfItem[i] = Int32(slot)
        }

        // Back to front; ties by entity so the order is stable across runs and backends.
        transparentItems.sort {
            if $0.distance != $1.distance { return $0.distance > $1.distance }
            let a = items[Int($0.item)].entity.index, b = items[Int($1.item)].entity.index
            // Then item order: one entity's layers (fur shells) keep the order they were added in.
            return a != b ? a < b : $0.item < $1.item
        }

        // Lay out: opaque batches, transparent runs, shadow batches.
        var next = 0
        for slot in opaque.indices {
            opaque[slot].first = next
            next += opaque[slot].count
        }
        let transparentStart = next
        next += transparentItems.count
        for slot in shadow.indices {
            shadow[slot].first = next
            next += shadow[slot].count
        }
        stats.opaque = transparentStart
        stats.transparent = transparentItems.count

        instances.removeAll(keepingCapacity: true)
        instances.append(contentsOf: repeatElement(.zero, count: next))
        instances.withUnsafeMutableBufferPointer { out in
            var opaqueFill = opaque.map(\.first), shadowFill = shadow.map(\.first)
            for i in items.indices {
                let slot = Int(slotOfItem[i])
                if slot >= 0 {
                    out[opaqueFill[slot]] = items[i].instance
                    opaqueFill[slot] += 1
                }
                let shadowSlot = Int(shadowSlotOfItem[i])
                if shadowSlot >= 0 {
                    out[shadowFill[shadowSlot]] = items[i].instance
                    shadowFill[shadowSlot] += 1
                }
            }
            for (n, entry) in transparentItems.enumerated() {
                let item = items[Int(entry.item)]
                out[transparentStart + n] = item.instance
                // Consecutive instances of one mesh and material share a draw (skinned ones when
                // they share the pose too: an entity's fur shells).
                if let last = transparent.last, last.mesh == item.mesh, last.material == item.material, last.skin == item.skin {
                    transparent[transparent.count - 1].count += 1
                } else {
                    transparent.append(RenderBatch(mesh: item.mesh, material: item.material, first: transparentStart + n, count: 1,
                                                   skin: item.skin))
                }
            }
        }
        stats.drawCalls = opaque.count + transparent.count + shadow.count
    }
}
