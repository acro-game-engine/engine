#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Meshes and materials a world makes while it runs (characters built from a
/// `CharacterAppearance`): `MeshRenderer`s name them by key like any registered mesh, and every
/// `SceneRenderer` drawing the world uploads new and changed ones and releases removed ones
/// before it draws (`SceneRenderer.syncRuntimeMeshes`). Headless worlds (servers, tests) keep
/// the data without drawing it.
@MainActor
public final class RuntimeMeshes {
    struct Entry<T> {
        var value: T
        var revision: Int
    }

    /// Goes up with every change.
    public private(set) var revision = 0
    private(set) var meshes: [String: Entry<MeshGeometry>] = [:]
    private(set) var materials: [String: Entry<Material>] = [:]

    public init() {}

    /// Sets (or replaces) the mesh under `key`.
    public func setMesh(_ geometry: MeshGeometry, key: String) {
        revision += 1
        meshes[key] = Entry(value: geometry, revision: revision)
    }

    /// Sets (or replaces) the material under `key`.
    public func setMaterial(_ material: Material, key: String) {
        revision += 1
        materials[key] = Entry(value: material, revision: revision)
    }

    /// Forgets the mesh (renderers release it) and material under `key`.
    public func remove(_ key: String) {
        guard meshes[key] != nil || materials[key] != nil else { return }
        revision += 1
        meshes[key] = nil
        materials[key] = nil
    }

    public func mesh(_ key: String) -> MeshGeometry? { meshes[key]?.value }
    public func material(_ key: String) -> Material? { materials[key]?.value }
    public var meshKeys: [String] { meshes.keys.sorted() }

    /// Meshes and materials changed since `since` (a revision), and every mesh key now.
    public func changes(since: Int) -> (meshes: [(String, MeshGeometry)], materials: [(String, Material)], meshKeys: Set<String>) {
        (meshes.filter { $0.value.revision > since }.map { ($0.key, $0.value.value) },
         materials.filter { $0.value.revision > since }.map { ($0.key, $0.value.value) },
         Set(meshes.keys))
    }
}

@MainActor
enum RuntimeMeshesAttachment {
    private struct Entry {
        weak var world: World?
        let meshes: RuntimeMeshes
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func meshes(for world: World) -> RuntimeMeshes {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.meshes }
        entries = entries.filter { $0.value.world != nil }
        let meshes = RuntimeMeshes()
        entries[key] = Entry(world: world, meshes: meshes)
        return meshes
    }

    static func existing(for world: World) -> RuntimeMeshes? {
        guard let entry = entries[ObjectIdentifier(world)], entry.world === world else { return nil }
        return entry.meshes
    }
}

extension World {
    /// The meshes and materials this world made at run time (see `RuntimeMeshes`).
    @MainActor public var runtimeMeshes: RuntimeMeshes { RuntimeMeshesAttachment.meshes(for: self) }
    /// Its runtime meshes if it has any, without making them.
    @MainActor public var existingRuntimeMeshes: RuntimeMeshes? { RuntimeMeshesAttachment.existing(for: self) }
}
