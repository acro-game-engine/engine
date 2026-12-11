/// Draw distances (`DrawDistance`) and hierarchical detail levels (`HLODCluster`) in the gather.
import EngineAssets
import EngineCore
import EngineScene

/// An `HLODCluster`'s merged meshes (built by `SceneRenderer.syncHLOD`), in the cluster's space.
public struct HLODProxy: Sendable {
    public struct Part: Sendable {
        public var mesh: String
        public var material: String
        public var tint: Vec3
        public var castsShadows: Bool
        public var receivesShadows: Bool

        public init(mesh: String, material: String, tint: Vec3 = Vec3(1, 1, 1), castsShadows: Bool = true, receivesShadows: Bool = true) {
            self.mesh = mesh
            self.material = material
            self.tint = tint
            self.castsShadows = castsShadows
            self.receivesShadows = receivesShadows
        }
    }

    public var parts: [Part]
    /// The entities the parts stand in for (hidden while the proxy draws).
    public var members: [Entity]
    /// The members' bounds in the cluster's space.
    public var bounds: Bounds
    /// Meters from `bounds` where the proxy takes over (before `RenderPrep.lodScale`).
    public var distance: Float
    /// The `HLODCluster.version` it was built for.
    public var version: Int

    public init(parts: [Part], members: [Entity], bounds: Bounds, distance: Float, version: Int) {
        self.parts = parts
        self.members = members
        self.bounds = bounds
        self.distance = distance
        self.version = version
    }
}

/// What draw distances and HLOD clusters did in the last `RenderPrep.gather`.
public struct RenderPrepStats: Sendable, Equatable {
    /// Entities past their draw distance (not drawn), and ones shrinking over its last tenth.
    public var beyondDrawDistance = 0
    public var fading = 0
    /// Clusters drawn as merged meshes, the members they hid and the proxy parts drawn instead.
    public var hlodClusters = 0
    public var hlodMembersHidden = 0
    public var hlodParts = 0
}

extension RenderPrep {
    /// The world's first `DrawDistanceSettings`, or the defaults.
    static func findDrawDistanceSettings(in world: World) -> DrawDistanceSettings {
        guard world.existingStore(DrawDistanceSettings.self) != nil else { return DrawDistanceSettings() }
        var best: (entity: Entity, settings: DrawDistanceSettings)?
        world.query(DrawDistanceSettings.self) { entity, settings in
            if best == nil || entity.index < best!.entity.index { best = (entity, settings) }
        }
        return best?.settings ?? DrawDistanceSettings()
    }

    /// `m` scaled by `factor` about the world point `center`.
    static func shrink(_ m: Mat4, about center: Vec3, by factor: Float) -> Mat4 {
        var out = m
        out.c0 *= factor
        out.c1 *= factor
        out.c2 *= factor
        let t = Vec3(m.c3.x, m.c3.y, m.c3.z)
        out.c3 = Vec4(center + (t - center) * factor, 1)
        return out
    }

    /// Decides which clusters draw their proxy this frame (with hysteresis), adds the proxies'
    /// items and fills `hlodHidden` with their members; lists clusters without an up-to-date proxy.
    mutating func gatherHLOD(world: World, drawSettings: DrawDistanceSettings) {
        hlodHidden.removeAll(keepingCapacity: true)
        pendingHLODClusters.removeAll(keepingCapacity: true)
        guard world.existingStore(HLODCluster.self) != nil else {
            if !hlodFar.isEmpty { hlodFar.removeAll() }
            return
        }
        let hasDrawDistances = world.existingStore(DrawDistance.self) != nil
        var seen = 0
        world.query(GlobalTransform.self, HLODCluster.self) { entity, transform, cluster in
            seen += 1
            guard let proxy = hlodProxies[entity], proxy.version == cluster.version else {
                pendingHLODClusters.append(entity)
                return
            }
            guard let eye = lodViewpoint, !proxy.parts.isEmpty || !proxy.members.isEmpty else { return }
            let model = transform.matrix
            let bounds = proxy.bounds.transformed(by: model)
            var distance = MeshLOD.distance(from: eye, to: bounds)
            if lodScale > 0 && lodScale != 1 { distance /= lodScale }
            let h = min(max(cluster.hysteresis, 0), 0.5)
            let wasFar = hlodFar[entity] ?? false
            let far = wasFar ? distance > proxy.distance * (1 - h) : distance > proxy.distance * (1 + h)
            hlodFar[entity] = far
            guard far else { return }
            hlodHidden.formUnion(proxy.members)
            worldStats.hlodClusters += 1
            worldStats.hlodMembersHidden += proxy.members.count
            var fade: Float = 1
            if hasDrawDistances, let drawDistance = world.get(DrawDistance.self, for: entity) {
                fade = DrawDistanceSettings.fade(distance: MeshLOD.distance(from: eye, to: bounds),
                                                 limit: drawDistance.limit(drawSettings, scale: drawDistanceScale))
                if fade <= 0 {
                    worldStats.beyondDrawDistance += 1
                    return
                }
            }
            var current = model
            var previous = motion.previousMatrix(for: entity, current: model)
            if fade < 1 {
                current = Self.shrink(current, about: bounds.center, by: fade)
                previous = Self.shrink(previous, about: bounds.center, by: fade)
            }
            for part in proxy.parts {
                guard let mesh = meshes.id(of: part.mesh), let material = materials.id(of: part.material) else {
                    if !meshes.contains(part.mesh) { missingKeys.insert(part.mesh); missingMeshKeys.insert(part.mesh) }
                    if !materials.contains(part.material) { missingKeys.insert(part.material); missingMaterialKeys.insert(part.material) }
                    continue
                }
                worldStats.hlodParts += 1
                items.append(RenderItem(
                    entity: entity, mesh: mesh, material: material,
                    instance: MeshInstance(model: current, previousModel: previous, color: Vec4(part.tint, 1),
                                           params: Vec4(part.receivesShadows ? 1 : 0, 0, 0, 0)),
                    bounds: meshes[mesh].transformed(by: current), castsShadows: part.castsShadows,
                    transparent: materials[material].blends, alphaTested: materials[material].alphaTested))
            }
        }
        if hlodFar.count > 2 * seen + 16 { hlodFar = hlodFar.filter { world.isAlive($0.key) } }
    }
}
