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
        // Vertices replaced in place (cloth): copied into the meshes' buffers before the frame's
        // passes (`uploadRuntimeVertices`); the CPU copy and bounds change now.
        guard registry.vertexRevision != runtimeVertexSync else { return }
        for (key, vertices) in registry.vertexChanges(since: runtimeVertexSync, meshesSince: seenRevision) {
            guard let mesh = prep.meshes.id(of: key), mesh < geometries.count, geometries[mesh].vertices.count == vertices.count,
                  !meshes[mesh].isSkinned else { continue }
            geometries[mesh].vertices = vertices
            let bounds = geometries[mesh].bounds
            meshes[mesh].bounds = bounds
            prep.meshes.register(bounds, key: key)
            pendingVertexUploads[mesh] = vertices
        }
        runtimeVertexSync = registry.vertexRevision
    }

    /// Copies the runtime vertices `syncRuntimeMeshes` queued into their meshes' vertex buffers
    /// (`RenderDevice.updateBuffer`, Metal and Vulkan alike). Between passes, before the first.
    func uploadRuntimeVertices(frame: Frame) {
        guard !pendingVertexUploads.isEmpty else { return }
        for mesh in pendingVertexUploads.keys.sorted() {
            guard let vertices = pendingVertexUploads[mesh], mesh < meshes.count else { continue }
            do {
                try device.updateBuffer(meshes[mesh].vertexBuffer, elements: vertices)
            } catch {
                print("SceneRenderer: runtime vertex upload failed: \(error)")
            }
        }
        pendingVertexUploads.removeAll(keepingCapacity: true)
    }
}
