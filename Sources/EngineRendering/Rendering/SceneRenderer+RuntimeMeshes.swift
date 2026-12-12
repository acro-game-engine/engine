#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

extension SceneRenderer {
    /// Uploads the world's runtime meshes and materials (`World.runtimeMeshes`: characters built
    /// from an appearance, simulated cloth) that changed since the last frame and releases removed
    /// meshes; meshes whose vertices alone changed (`RuntimeMeshes.updateVertices`) are copied into
    /// their existing buffers instead.
    func syncRuntimeMeshes(_ world: World) {
        guard let registry = world.existingRuntimeMeshes else { return }
        let id = ObjectIdentifier(registry)
        if runtimeSync.registry != id {
            runtimeSync = (id, 0, runtimeSync.keys)
            runtimeVertexSync = 0
        }
        let seenRevision = runtimeSync.revision
        if registry.revision != seenRevision {
            let changes = registry.changes(since: seenRevision)
            for (key, material) in changes.materials {
                do { try registerMaterial(material, key: key) } catch { print("SceneRenderer: runtime material \(key) failed: \(error)") }
            }
            for (key, geometry) in changes.meshes {
                do { try registerMesh(geometry, key: key) } catch { print("SceneRenderer: runtime mesh \(key) failed: \(error)") }
            }
            for key in runtimeSync.keys.subtracting(changes.meshKeys) { unregisterMesh(key: key) }
            runtimeSync.revision = registry.revision
            runtimeSync.keys = changes.meshKeys
        }
        // Vertices replaced in place (cloth, blend shapes): copied into the meshes' buffers before
        // the frame's passes (`uploadRuntimeVertices`), only the span that changed when known; the
        // CPU copy and bounds change now.
        guard registry.vertexRevision != runtimeVertexSync else { return }
        for change in registry.vertexChangeSpans(since: runtimeVertexSync, meshesSince: seenRevision) {
            let (key, vertices) = (change.key, change.vertices)
            guard let mesh = prep.meshes.id(of: key), mesh < geometries.count, geometries[mesh].vertices.count == vertices.count
            else { continue }
            geometries[mesh].vertices = vertices
            let bounds = geometries[mesh].bounds
            meshes[mesh].bounds = bounds
            prep.meshes.register(bounds, key: key)
            if meshes[mesh].isSkinned {
                // Posed bounds come from each joint's vertices, which the shapes moved.
                prep.skinnedMeshes[mesh] = SkinnedMeshInfo(jointBounds: geometries[mesh].jointBounds)
            }
            let span = change.changed ?? 0..<vertices.count
            if let pending = pendingVertexUploads[mesh] {
                pendingVertexUploads[mesh] = min(pending.lowerBound, span.lowerBound)..<max(pending.upperBound, span.upperBound)
            } else {
                pendingVertexUploads[mesh] = span
            }
        }
        runtimeVertexSync = registry.vertexRevision
    }

    /// Copies the runtime vertices `syncRuntimeMeshes` queued into their meshes' vertex buffers
    /// (`RenderDevice.updateBuffer`, Metal and Vulkan alike): the queued span of each, as
    /// `SkinnedMeshVertex`es (with the mesh's joints and weights) for skinned meshes. Between
    /// passes, before the first.
    func uploadRuntimeVertices(frame: Frame) {
        guard !pendingVertexUploads.isEmpty else { return }
        for mesh in pendingVertexUploads.keys.sorted() {
            guard let span = pendingVertexUploads[mesh], mesh < meshes.count, mesh < geometries.count else { continue }
            let geometry = geometries[mesh]
            let range = max(span.lowerBound, 0)..<min(span.upperBound, geometry.vertices.count)
            guard !range.isEmpty else { continue }
            do {
                if meshes[mesh].isSkinned, let skin = geometry.skin, skin.count == geometry.vertices.count {
                    let skinned = range.map { SkinnedMeshVertex(geometry.vertices[$0], skin: skin[$0]) }
                    try device.updateBuffer(meshes[mesh].vertexBuffer, offset: range.lowerBound * MemoryLayout<SkinnedMeshVertex>.stride,
                                            elements: skinned)
                } else if !meshes[mesh].isSkinned {
                    try device.updateBuffer(meshes[mesh].vertexBuffer, offset: range.lowerBound * MemoryLayout<MeshVertex>.stride,
                                            elements: Array(geometry.vertices[range]))
                }
            } catch {
                print("SceneRenderer: runtime vertex upload failed: \(error)")
            }
        }
        pendingVertexUploads.removeAll(keepingCapacity: true)
    }
}
