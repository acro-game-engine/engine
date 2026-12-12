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
        /// The `vertexRevision` of the last `updateVertices` (0: none since it was set).
        var vertexRevision = 0
        /// The latest `updateVertices` calls (vertex revision, span; nil span: every vertex), and the
        /// revision of the call before the oldest one kept (0: none was dropped).
        var updates: [(revision: Int, changed: Range<Int>?)] = []
        var droppedThrough = 0
    }

    /// Goes up with every change.
    public private(set) var revision = 0
    /// Goes up with every `updateVertices` (which leaves `revision` alone: renderers copy the new
    /// vertices into the mesh's buffer instead of registering it again).
    public private(set) var vertexRevision = 0
    private(set) var meshes: [String: Entry<MeshGeometry>] = [:]
    private(set) var materials: [String: Entry<Material>] = [:]

    public init() {}

    /// Sets (or replaces) the mesh under `key`.
    public func setMesh(_ geometry: MeshGeometry, key: String) {
        revision += 1
        meshes[key] = Entry(value: geometry, revision: revision)
    }

    /// Replaces the vertices of the mesh under `key`, keeping its indices, skin and paint (cloth
    /// does this every frame). Renderers copy them into the mesh's vertex buffer before the frame's
    /// passes (`RenderDevice.updateBuffer`) rather than registering it again: only the vertices in
    /// `changed` when given (blend shapes), else all. Returns false, and changes nothing, when there
    /// is no such mesh or the vertex count differs (use `setMesh`).
    @discardableResult
    public func updateVertices(_ vertices: [MeshVertex], key: String, changed: Range<Int>? = nil) -> Bool {
        guard var entry = meshes[key], entry.value.vertices.count == vertices.count else { return false }
        vertexRevision += 1
        entry.value.vertices = vertices
        entry.vertexRevision = vertexRevision
        entry.updates.append((vertexRevision, changed.map { max($0.lowerBound, 0)..<min($0.upperBound, vertices.count) }))
        if entry.updates.count > 8 { entry.droppedThrough = entry.updates.removeFirst().revision }
        meshes[key] = entry
        return true
    }

    /// Meshes whose vertices `updateVertices` replaced since vertex revision `since`, with them,
    /// unless the mesh itself was set again since topology revision `meshesSince` (then `changes` has it).
    public func vertexChanges(since: Int, meshesSince: Int) -> [(String, [MeshVertex])] {
        meshes.filter { $0.value.vertexRevision > since && $0.value.revision <= meshesSince }.map { ($0.key, $0.value.value.vertices) }
    }

    /// `vertexChanges(since:meshesSince:)` with the span of vertices that changed since `since`
    /// (nil: all of them, or unknown).
    public func vertexChangeSpans(since: Int, meshesSince: Int) -> [(key: String, vertices: [MeshVertex], changed: Range<Int>?)] {
        meshes.filter { $0.value.vertexRevision > since && $0.value.revision <= meshesSince }.map { key, entry in
            var span: Range<Int>?
            if since >= entry.droppedThrough {
                for update in entry.updates where update.revision > since {
                    guard let changed = update.changed else { span = nil; break }
                    span = span.map { min($0.lowerBound, changed.lowerBound)..<max($0.upperBound, changed.upperBound) } ?? changed
                }
            }
            return (key, entry.value.vertices, span)
        }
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
