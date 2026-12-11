#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

// Hierarchical detail levels (`HLODCluster`): the renderer merges a cluster's static members into
// one mesh per material (and tint, shadow flags and vertex paint) in the cluster's space, from
// each member's coarsest `MeshLOD` level, and hands them to `RenderPrep` (RenderPrep+HLOD.swift),
// which draws them instead of the members once the camera is far enough away.
//
// Built on the CPU from the registered meshes' CPU copies the first frame a cluster is seen with
// all its meshes and materials loaded (a cluster waiting for an asset is retried every frame),
// and again when `HLODCluster.version` changes. Members that blend, sway in the wind, grow fur,
// are skinned or are `MeshArray`s stay out of the merge and keep drawing on their own.
// Octahedral impostors merge too: each card keeps its center, radius and the member's turn in its
// vertices (impostor.glsl), so a far forest patch is one draw of cards.

extension SceneRenderer {
    /// Builds the merged meshes of the clusters `prep`'s last gather found without one. Called by
    /// `gather` before the gather it is for.
    func syncHLOD(_ world: World) {
        guard world.existingStore(HLODCluster.self) != nil else {
            if !prep.hlodProxies.isEmpty { prep.hlodProxies.removeAll() }
            return
        }
        // The previous gather's list, plus clusters seen for the first time (none on the very first frame).
        var pending = prep.pendingHLODClusters
        if prep.hlodProxies.isEmpty && pending.isEmpty {
            world.query(HLODCluster.self) { entity, _ in pending.append(entity) }
        }
        for cluster in pending {
            guard let settings = world.get(HLODCluster.self, for: cluster) else { continue }
            if let proxy = buildHLODProxy(cluster, settings: settings, world: world) {
                prep.hlodProxies[cluster] = proxy
            }
        }
        if prep.hlodProxies.count > 2 * hlodClusterCount(world) + 16 {
            prep.hlodProxies = prep.hlodProxies.filter { world.isAlive($0.key) && world.get(HLODCluster.self, for: $0.key) != nil }
        }
    }

    private func hlodClusterCount(_ world: World) -> Int {
        var count = 0
        world.query(HLODCluster.self) { _, _ in count += 1 }
        return count
    }

    private struct HLODGroupKey: Hashable {
        var material: String
        var tint: SIMD3<Float>
        var castsShadows: Bool
        var receivesShadows: Bool
        var painted: Bool
    }

    /// The cluster's merged meshes (registered), or nil while a member's mesh or material is loading.
    func buildHLODProxy(_ cluster: Entity, settings: HLODCluster, world: World) -> HLODProxy? {
        guard let clusterTransform = world.get(GlobalTransform.self, for: cluster) else { return nil }
        let toCluster = clusterTransform.matrix.inverse
        var members: [Entity] = []
        var order: [HLODGroupKey] = []
        var groups: [HLODGroupKey: MeshGeometry] = [:]
        var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
        var lodDistance: Float = 0
        var hasLevels = false
        var waiting = false

        var stack = world.children(of: cluster).reversed().map { $0 }
        while let entity = stack.popLast() {
            stack += world.children(of: entity).reversed()
            guard let renderer = world.get(MeshRenderer.self, for: entity), renderer.isVisible, renderer.opacity >= 1,
                  let transform = world.get(GlobalTransform.self, for: entity), world.get(Skin.self, for: entity) == nil,
                  world.get(MeshArray.self, for: entity) == nil, world.get(HLODCluster.self, for: entity) == nil else { continue }
            let lod = world.get(MeshLOD.self, for: entity)
            let level = lod?.levelCount ?? 0
            let meshKey = lod?.mesh(level: level, base: renderer.mesh).key ?? renderer.mesh.key
            let materialKey = lod?.material(level: level)?.key ?? renderer.material.key
            guard let materialID = prep.materials.id(of: materialKey) else {
                prep.missingKeys.insert(materialKey)
                prep.missingMaterialKeys.insert(materialKey)
                waiting = true
                continue
            }
            let material = materials[materialID].material
            guard !material.blends, !material.sways, material.fur == nil, material.graph == nil || material.graph?.key == "terrain-splat" else {
                continue
            }
            var meshID: Int?
            if !meshKey.isEmpty {
                guard let id = prep.meshes.id(of: meshKey) else {
                    prep.missingKeys.insert(meshKey)
                    prep.missingMeshKeys.insert(meshKey)
                    waiting = true
                    continue
                }
                guard !meshes[id].isSkinned else { continue }
                meshID = id
            }
            members.append(entity)
            let model = transform.matrix
            if let lod, lod.levelCount > 0 {
                hasLevels = true
                // Past this, the member draws its coarsest level wherever the camera is around the cluster.
                let reach: Float
                if let sphere = lod.sphere {
                    let scale = max(length(Vec3(model.c0.x, model.c0.y, model.c0.z)), length(Vec3(model.c1.x, model.c1.y, model.c1.z)),
                                    length(Vec3(model.c2.x, model.c2.y, model.c2.z)))
                    reach = sphere.w * scale
                } else {
                    reach = length(prep.meshes[prep.meshes.id(of: renderer.mesh.key) ?? meshID ?? 0].transformed(by: model).halfExtent)
                }
                let h = min(max(lod.hysteresis, 0), 0.5)
                lodDistance = max(lodDistance, lod.distances[lod.levelCount - 1] * (1 + h) + reach)
            }
            guard let meshID else { continue }
            let relative = toCluster * model
            let geometry = Self.hlodTransformed(geometries[meshID], by: relative, impostor: material.impostor)
            for v in geometry.vertices {
                lo = pointwiseMin(lo, v.position)
                hi = pointwiseMax(hi, v.position)
            }
            if material.impostor {
                // The card reaches its radius around its center.
                let r = geometry.vertices.first.map { Vec3(repeating: $0.normal.x) } ?? .zero
                for v in geometry.vertices.prefix(1) {
                    lo = pointwiseMin(lo, v.position - r)
                    hi = pointwiseMax(hi, v.position + r)
                }
            }
            let key = HLODGroupKey(material: materialKey, tint: renderer.tint, castsShadows: renderer.castsShadows,
                                   receivesShadows: renderer.receivesShadows, painted: geometry.paint != nil)
            if groups[key] == nil {
                order.append(key)
                groups[key] = MeshGeometry(vertices: [], indices: [], paint: key.painted ? [] : nil)
            }
            Self.hlodAppend(geometry, to: &groups[key]!)
        }
        guard !waiting else { return nil }

        var parts: [HLODProxy.Part] = []
        for (n, key) in order.enumerated() {
            guard let geometry = groups[key], !geometry.indices.isEmpty else { continue }
            let meshKey = "hlod:\(cluster.index).\(cluster.generation)/\(settings.version)/\(n)"
            do {
                _ = try registerMesh(geometry, key: meshKey)
            } catch {
                print("SceneRenderer: HLOD mesh for cluster \(cluster.index) unavailable: \(error)")
                continue
            }
            parts.append(HLODProxy.Part(mesh: meshKey, material: key.material, tint: key.tint, castsShadows: key.castsShadows,
                                        receivesShadows: key.receivesShadows))
        }
        let bounds = lo.x <= hi.x ? Bounds(center: (lo + hi) / 2, halfExtent: (hi - lo) / 2) : Bounds(center: .zero, halfExtent: .zero)
        let radius = length(bounds.halfExtent)
        let distance = settings.distance > 0 ? settings.distance : hasLevels ? max(lodDistance, radius) : 2 * radius
        return HLODProxy(parts: parts, members: members, bounds: bounds, distance: distance, version: settings.version)
    }

    /// `g` moved into the cluster's space by `m`: positions, normals (inverse transpose) and
    /// tangents, winding reversed under a mirroring `m`. Impostor cards (`MeshGeometry.octahedralImpostor`)
    /// keep their parameters: the radius scales and the tangent carries the member's turn.
    static func hlodTransformed(_ g: MeshGeometry, by m: Mat4, impostor: Bool) -> MeshGeometry {
        var out = g.withTangents()
        let a = Vec3(m.c0.x, m.c0.y, m.c0.z), b = Vec3(m.c1.x, m.c1.y, m.c1.z), c = Vec3(m.c2.x, m.c2.y, m.c2.z)
        let det = dot(cross(a, b), c)
        let sign: Float = det < 0 ? -1 : 1
        func linear(_ v: Vec3) -> Vec3 { a * v.x + b * v.y + c * v.z }
        // Cofactor columns: the inverse transpose times the determinant.
        let ca = cross(b, c), cb = cross(c, a), cc = cross(a, b)
        let scale = (length(a) + length(b) + length(c)) / 3
        for i in out.vertices.indices {
            var v = out.vertices[i]
            v.position = linear(v.position) + Vec3(m.c3.x, m.c3.y, m.c3.z)
            if impostor {
                v.normal.x *= scale
                // Only the turn: the member's scale is in the radius already (the shader scales
                // the radius by the length of the x axis it gets, which is the cluster's then).
                let x = linear(Vec3(v.tangent.x, v.tangent.y, v.tangent.z))
                let lx = length(x)
                v.tangent = Vec4(lx > 1e-12 ? x / lx : Vec3(1, 0, 0), v.tangent.w)
            } else {
                let n = (ca * v.normal.x + cb * v.normal.y + cc * v.normal.z) * sign
                let ln = length(n)
                v.normal = ln > 1e-12 ? n / ln : v.normal
                let t = linear(Vec3(v.tangent.x, v.tangent.y, v.tangent.z))
                let lt = length(t)
                v.tangent = Vec4(lt > 1e-12 ? t / lt : Vec3(1, 0, 0), v.tangent.w * sign)
            }
            out.vertices[i] = v
        }
        if det < 0 && !impostor {
            for t in stride(from: 0, to: out.indices.count - 2, by: 3) { out.indices.swapAt(t + 1, t + 2) }
        }
        return out
    }

    /// Appends `g` to `merged` (paint streams only when both have one).
    static func hlodAppend(_ g: MeshGeometry, to merged: inout MeshGeometry) {
        let base = UInt32(merged.vertices.count)
        merged.vertices += g.vertices
        merged.indices += g.indices.map { $0 + base }
        if merged.paint != nil, let paint = g.paint { merged.paint! += paint }
    }
}
