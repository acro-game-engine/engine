#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Blend shapes at run time (Roadmap 8C). A `BlendShapes` next to a `MeshRenderer` whose mesh has
// morph targets (MorphTargets.swift) weighs them by name. `BlendShapeSystem`
// (`World.addBlendShapes`, ScenePlayback adds it) runs in `.renderPrep`, after animation (glTF
// `weights` clips) and faces (`Face`, FaceSystem.swift) have set the weights: for each entity
// whose weights changed it adds the weighted offsets to the mesh's bind-pose vertices on the CPU
// and publishes them as a runtime mesh ("morph:<entity>…", `World.runtimeMeshes`) updated in place
// with only the span of vertices the targets move (`RuntimeMeshes.updateVertices(_:key:changed:)`;
// renderers copy that span into the vertex buffer, skinned or not). The entity draws that mesh
// instead of its own (`BlendShapes.morphedMesh`, not saved); a skinned mesh stays skinned, so the
// shapes apply before skinning. Edit mode (no systems) draws the mesh at rest.

/// Weighs the morph targets of its entity's mesh (see the notes at the top of BlendShapes.swift).
public struct BlendShapes: Component, Codable, Equatable, Sendable {
    public static let componentName = "BlendShapes"
    public static var fieldHints: [String: FieldHints] {
        ["weights": FieldHints(tooltip: "Morph target weights by name (usually 0 to 1); targets not listed use the mesh's default weight"),
         "names": FieldHints(readOnly: true, tooltip: "The mesh's morph targets (filled in while the game runs)")]
    }

    /// Weights by morph target name, set by code, the inspector and animation clips. Targets not
    /// listed use their default weight (glTF `mesh.weights`).
    public var weights: [String: Float]
    /// Weights a `Face` adds on top (its expression, blinks and visemes); set by the face system
    /// every frame, not saved.
    public var faceWeights: [String: Float] = [:]
    /// The mesh's morph target names (set by `BlendShapeSystem`; not saved).
    public var names: [String] = []
    /// The runtime mesh the entity draws while its shapes are applied (set by `BlendShapeSystem`; not saved).
    public var morphedMesh: String = ""

    public init(weights: [String: Float] = [:]) {
        self.weights = weights
    }

    /// Every target at its default weight (none listed when all are zero).
    public init(defaults targets: [MorphTarget]) {
        var weights: [String: Float] = [:]
        for target in targets where target.defaultWeight != 0 { weights[target.name] = target.defaultWeight }
        self.init(weights: weights)
    }

    /// The weight of `name` with the face's share: what `BlendShapeSystem` applies.
    public func weight(_ name: String, default value: Float = 0) -> Float {
        (weights[name] ?? value) + (faceWeights[name] ?? 0)
    }

    private enum CodingKeys: String, CodingKey { case weights }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(weights: try c.decodeIfPresent([String: Float].self, forKey: .weights) ?? [:])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(weights, forKey: .weights)
    }
}

/// Applies every `BlendShapes` of a world (see the notes at the top of BlendShapes.swift).
@MainActor
public final class BlendShapeSystem {
    public static let systemName = "blendShapes"

    final class Instance {
        let source: String
        let base: MeshGeometry
        let targets: [MorphTarget]
        let meshKey: String
        var vertices: [MeshVertex]
        var weights: [Float]?
        var frame = 0
        var published = false

        init(source: String, base: MeshGeometry, targets: [MorphTarget], meshKey: String) {
            self.source = source
            self.base = base
            self.targets = targets
            self.meshKey = meshKey
            vertices = base.vertices
        }
    }

    /// Resolves a `MeshRenderer` mesh key to its geometry (runtime meshes are tried first).
    public var meshes: (String) -> MeshGeometry?
    /// Entities whose shapes were applied in the last update, and how many vertices were copied.
    public private(set) var appliedCount = 0
    public private(set) var uploadedVertices = 0

    private var instances: [Entity: Instance] = [:]
    private var frame = 0
    private let serial: Int
    private static var serials = 0

    public init(meshes: @escaping (String) -> MeshGeometry? = { _ in nil }) {
        self.meshes = meshes
        Self.serials += 1
        serial = Self.serials
    }

    /// The weights applied to `entity`'s mesh in the last update, by target (nil when none were).
    public func appliedWeights(of entity: Entity) -> [String: Float]? {
        guard let instance = instances[entity], let weights = instance.weights else { return nil }
        return Dictionary(zip(instance.targets.map(\.name), weights), uniquingKeysWith: { a, _ in a })
    }

    /// The vertices `entity` draws (its mesh with the shapes applied), nil before the first update.
    public func vertices(of entity: Entity) -> [MeshVertex]? { instances[entity]?.vertices }

    /// Applies the weights of every `BlendShapes` whose mesh has morph targets.
    public func update(_ world: World) {
        frame += 1
        appliedCount = 0
        uploadedVertices = 0
        let runtime = world.runtimeMeshes
        var changes: [(Entity, BlendShapes)] = []
        world.query(BlendShapes.self, MeshRenderer.self) { entity, shapes, renderer in
            let key = renderer.mesh.key
            var instance = instances[entity]
            if instance?.source != key {
                if let old = instance { runtime.remove(old.meshKey) }
                instances[entity] = nil
                instance = nil
                guard !key.hasPrefix("morph:"), let geometry = runtime.mesh(key) ?? meshes(key),
                      let targets = geometry.morphTargets?.filter({ $0.isValid(vertexCount: geometry.vertices.count) }),
                      !targets.isEmpty else { return }
                // Tangents first: renderers generate missing ones only when a mesh is registered.
                var base = geometry.withTangents()
                base.morphTargets = nil
                let fresh = Instance(source: key, base: base, targets: targets,
                                     meshKey: "morph:\(entity.index).\(entity.generation)#\(serial)")
                instances[entity] = fresh
                instance = fresh
            }
            guard let instance else { return }
            instance.frame = frame
            let weights = instance.targets.map { shapes.weight($0.name, default: $0.defaultWeight) }
            if !instance.published {
                MorphBlender.apply(base: instance.base.vertices, targets: instance.targets, weights: weights, previous: nil,
                                   into: &instance.vertices)
                var geometry = instance.base
                geometry.vertices = instance.vertices
                runtime.setMesh(geometry, key: instance.meshKey)
                instance.published = true
                instance.weights = weights
                appliedCount += 1
                uploadedVertices += geometry.vertices.count
            } else if weights != instance.weights {
                let changed = MorphBlender.apply(base: instance.base.vertices, targets: instance.targets, weights: weights,
                                                 previous: instance.weights, into: &instance.vertices)
                instance.weights = weights
                if let changed, runtime.updateVertices(instance.vertices, key: instance.meshKey, changed: changed) {
                    appliedCount += 1
                    uploadedVertices += changed.count
                }
            }
            let names = instance.targets.map(\.name)
            if shapes.morphedMesh != instance.meshKey || shapes.names != names {
                var shapes = shapes
                shapes.morphedMesh = instance.meshKey
                shapes.names = names
                changes.append((entity, shapes))
            }
        }
        for (entity, shapes) in changes { world.add(shapes, to: entity) }
        // Forget entities that lost their shapes (or their mesh).
        for (entity, instance) in instances where instance.frame != frame {
            runtime.remove(instance.meshKey)
            instances[entity] = nil
            if var shapes = world.get(BlendShapes.self, for: entity), !shapes.morphedMesh.isEmpty {
                shapes.morphedMesh = ""
                world.add(shapes, to: entity)
            }
        }
    }

    /// Forgets every entity (their meshes too).
    public func removeAll(from world: World) {
        for (entity, instance) in instances {
            world.runtimeMeshes.remove(instance.meshKey)
            if var shapes = world.get(BlendShapes.self, for: entity) {
                shapes.morphedMesh = ""
                world.add(shapes, to: entity)
            }
        }
        instances = [:]
    }
}

extension World {
    /// Adds the system that applies `BlendShapes` (see the notes at the top of BlendShapes.swift),
    /// in `.renderPrep`, reading asset meshes from `assets`. Calling it again replaces the previous one.
    @discardableResult
    public func addBlendShapes(assets: @escaping @MainActor () -> AssetDatabase?) -> BlendShapeSystem {
        ComponentRegistry.register(BlendShapes.self)
        let system = BlendShapeSystem(meshes: { key in
            guard let reference = AssetReference(key) else { return nil }
            return assets()?.mesh(reference)
        })
        removeSystem(named: BlendShapeSystem.systemName)
        addSystem(BlendShapeSystem.systemName, stage: .renderPrep) { world in
            guard world.existingStore(BlendShapes.self) != nil else { return }
            system.update(world)
        }
        return system
    }

    /// The `BlendShapes` of `entity` and its descendants, depth first.
    public func blendShapeEntities(under entity: Entity) -> [Entity] {
        var result: [Entity] = []
        var stack = [entity]
        while let next = stack.popLast() {
            if has(BlendShapes.self, for: next) { result.append(next) }
            stack += children(of: next).reversed()
        }
        return result
    }
}
