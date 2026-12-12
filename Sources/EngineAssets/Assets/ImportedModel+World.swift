#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

/// The mesh and material handles an `ImportedModel`'s primitives draw with, e.g. from
/// `ImportedModel.register(with:keyPrefix:textures:)` or an asset database.
public struct ModelHandles: Sendable {
    /// `meshes[m][p]` draws primitive `p` of mesh `m`; nil leaves that primitive out.
    public var meshes: [[MeshHandle?]]
    /// One per material of the model.
    public var materials: [MaterialHandle]
    /// For primitives without a material.
    public var defaultMaterial: MaterialHandle

    public init(meshes: [[MeshHandle?]], materials: [MaterialHandle], defaultMaterial: MaterialHandle = .default) {
        self.meshes = meshes
        self.materials = materials
        self.defaultMaterial = defaultMaterial
    }
}

/// The entities `ImportedModel.instantiate` spawned.
public struct InstantiatedModel {
    /// One entity per root node of the scene, in order.
    public var roots: [Entity]
    /// The entity of each node that was instantiated, by node index.
    public var nodes: [Int: Entity]
    /// Every entity with a `MeshRenderer`: a node's own entity for single-primitive meshes, a
    /// child per primitive for meshes with several.
    public var renderers: [Entity]
}

@MainActor
extension ImportedModel {
    /// Spawns the selected scene's node tree into `world`, under `parent` if given.
    ///
    /// Every node becomes an entity with a `Transform` (its local TRS), a `Name` (the node's
    /// name, or "Node <i>") and the same parent-child structure. A node whose mesh has one
    /// primitive gets the `MeshRenderer` itself; for a mesh with several primitives, each one
    /// becomes a child entity named "<mesh> [<i>]" with an identity `Transform` and its own
    /// `MeshRenderer`, because a `MeshRenderer` draws one mesh with one material. The renderers
    /// of a node with a skin also get a `Skin` naming the joints' entities (joints outside the
    /// instantiated scene are `Entity.invalid` and stay in the bind pose). Renderers of meshes with
    /// morph targets get a `BlendShapes` at the file's default weights.
    ///
    /// `mesh(meshIndex, primitiveIndex)` and `material(materialIndex)` supply the handles
    /// (`material(nil)` for primitives without a material); a nil mesh handle skips the primitive.
    @discardableResult
    public func instantiate(in world: World, under parent: Entity? = nil,
                            mesh: (_ mesh: Int, _ primitive: Int) -> MeshHandle?,
                            material: (_ material: Int?) -> MaterialHandle) -> InstantiatedModel {
        var result = InstantiatedModel(roots: [], nodes: [:], renderers: [])
        var skinned: [(entity: Entity, skin: Int)] = []
        // Depth first with an explicit stack, children in file order.
        var stack: [(node: Int, parent: Entity?)] = roots.reversed().map { ($0, parent) }
        while let (index, parentEntity) = stack.popLast() {
            let node = nodes[index]
            let entity = world.spawn(node.transform, Name(node.name ?? "Node \(index)"))
            if let parentEntity { world.setParent(entity, to: parentEntity) }
            if parentEntity == parent { result.roots.append(entity) }
            result.nodes[index] = entity
            if let meshIndex = node.mesh {
                let imported = meshes[meshIndex]
                let single = imported.primitives.count == 1
                for (p, primitive) in imported.primitives.enumerated() {
                    guard let handle = mesh(meshIndex, p) else { continue }
                    let renderer = MeshRenderer(mesh: handle, material: material(primitive.material))
                    if single {
                        world.add(renderer, to: entity)
                        result.renderers.append(entity)
                    } else {
                        let child = world.spawn(Transform(), Name("\(imported.name ?? "Mesh \(meshIndex)") [\(p)]"), renderer)
                        world.setParent(child, to: entity)
                        result.renderers.append(child)
                    }
                    if let skin = node.skin, primitive.geometry.skin != nil { skinned.append((result.renderers.last!, skin)) }
                    if primitive.geometry.morphTargets?.isEmpty == false {
                        // Blend shapes at the file's default weights (animations and faces change them).
                        world.add(BlendShapes(defaults: primitive.geometry.morphTargets!), to: result.renderers.last!)
                    }
                }
            }
            stack += node.children.reversed().map { ($0, entity) }
        }
        // Joints may come after the meshes they pose, so skins are bound once every node exists.
        for (entity, skin) in skinned {
            world.add(Skin(joints: skins[skin].joints.map { result.nodes[$0] ?? .invalid },
                           inverseBindMatrices: skins[skin].inverseBindMatrices), to: entity)
        }
        return result
    }

    /// Registers every animation with `library` under "<keyPrefix>/<name>" (the clip's name,
    /// or its index when names repeat) and returns their handles in file order. Channel
    /// targets are node indices: drive them with `animationTargets(of:)`.
    @discardableResult
    public func registerAnimations(in library: AnimationLibrary, keyPrefix: String) -> [AnimationClipHandle] {
        var used = Set<String>()
        return animations.enumerated().map { i, clip in
            var key = "\(keyPrefix)/\(clip.name)"
            if !used.insert(key).inserted { key = "\(keyPrefix)/\(i)" }
            return library.register(clip, key: key)
        }
    }

    /// The `Animator` targets for an instance of this model: the entity of every node by node
    /// index (`Entity.invalid` for nodes that weren't instantiated) and the nodes' file
    /// transforms as the rest pose.
    public func animationTargets(of instance: InstantiatedModel) -> (targets: [Entity], restPose: [Transform]) {
        (nodes.indices.map { instance.nodes[$0] ?? .invalid }, nodes.map(\.transform))
    }

    /// `instantiate(in:under:mesh:material:)` with handles from `handles`.
    @discardableResult
    public func instantiate(in world: World, under parent: Entity? = nil, handles: ModelHandles) -> InstantiatedModel {
        instantiate(in: world, under: parent,
                    mesh: { m, p in handles.meshes[safe: m]?[safe: p] ?? nil },
                    material: { $0.flatMap { handles.materials[safe: $0] } ?? handles.defaultMaterial })
    }

    /// Decodes each texture's image with `decoder` and uploads it: `.rgba8Srgb` for color
    /// textures, `.rgba8Unorm` for data, with mipmaps when the sampler uses them. Textures
    /// whose image is missing or fails to decode are nil, with a message in `failures`.
    ///
    /// With `compression`, each texture is block-compressed by role first (`TextureCodec`, at
    /// `quality`; normal maps in two channels under `auto`, `bc5` and `astcRG`, see
    /// `TextureCompression.format(srgb:normalMap:)`) and uploaded with
    /// `makeTexture(compressedLevels:format:)`. That encodes on every call: the asset pipeline
    /// (`GLTFImporter.Settings.compression`) caches encodings instead.
    public func makeTextures(device: RenderDevice, compression: TextureCompression = .none,
                             quality: TextureCompressionQuality = .normal, decoder: (Data, String?) throws -> Image)
        -> (textures: [GPUTexture?], failures: [String]) {
        var decoded: [Int: Image] = [:]
        var encoded: [String: [TextureMipLevel]] = [:]
        var failures: [String] = []
        let result: [GPUTexture?] = textures.enumerated().map { i, texture in
            guard let imageIndex = texture.image else { return nil }
            do {
                let image: Image
                if let cached = decoded[imageIndex] {
                    image = cached
                } else {
                    let source = images[imageIndex]
                    image = try decoder(source.data, source.mimeType)
                    decoded[imageIndex] = image
                }
                let srgb = texture.colorSpace == .sRGB, mipmaps = texture.sampler.usesMipmaps
                if let format = compression.format(srgb: srgb, normalMap: texture.slots == [.normal]) {
                    let key = "\(imageIndex) \(format) \(mipmaps)"
                    let levels = try encoded[key] ?? TextureCodec.encode(
                        format.isTwoChannel ? TextureCodec.normalized(normalMap: image) : image,
                        format: format, mipmaps: mipmaps, quality: quality)
                    encoded[key] = levels
                    return try device.makeTexture(compressedLevels: levels, format: format)
                }
                return try device.makeTexture(
                    pixels: image.pixels, width: image.width, height: image.height,
                    format: srgb ? .rgba8Srgb : .rgba8Unorm, generateMipmaps: mipmaps)
            } catch {
                failures.append("Texture \(i) (image \(imageIndex)): \(error)")
                return nil
            }
        }
        return (result, failures)
    }
}

fileprivate extension Array {
    subscript(safe index: Int) -> Element? { indices.contains(index) ? self[index] : nil }
}
