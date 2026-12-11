#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene

extension SceneRenderer {
    /// Uploads the world's runtime meshes and materials (`World.runtimeMeshes`: characters built
    /// from an appearance) that changed since the last frame and releases removed meshes.
    func syncRuntimeMeshes(_ world: World) {
        guard let registry = world.existingRuntimeMeshes else { return }
        let id = ObjectIdentifier(registry)
        if runtimeSync.registry != id { runtimeSync = (id, 0, runtimeSync.keys) }
        guard registry.revision != runtimeSync.revision else { return }
        let changes = registry.changes(since: runtimeSync.revision)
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
}
