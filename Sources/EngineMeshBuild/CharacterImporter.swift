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
import EngineGameplay
import EngineAssets

/// Imports `.character` files (a `CharacterBuild` as JSON):
/// - `mesh/body <region>` and `material/body <region>`: the skinned body, one mesh per color region;
/// - `mesh/<attachment> <part>` and `material/<attachment> <part>`: each attachment's mesh build parts;
/// - `animation/<name>`: the template's stock clips (`AnimationClip`s targeting the bones in order);
/// - the main `prefab/<file name>`: a root named after the file with an `Animator`, the bone
///   hierarchy (attachments under their bones) and the body meshes, each with a `Skin` bound to
///   the bones; the meshes of the face carry the face rig's blend shapes (`BlendShapes`,
///   CharacterFaceRig.swift) and the root a `Face` whose speaker id is the file's name.
///
/// The prefab is a scene-file prefab (like a `.prefab` file), since the `Animator` is a component
/// node trees can't hold: it needs `Skin` and `Animator` registered with `ComponentRegistry`
/// (`SkeletalAnimation.registerComponents()`; the editor and game players do). Entities get
/// stable uids from their name paths, so placed copies keep their overrides across edits.
///
/// The `Animator` has one state per clip (named after it, looping for idle, walk and run), plus a
/// `locomotion` 1D blend of idle, walk and run on the float parameter `speed` (meters per second),
/// starting in `defaultClip`. Triggers `jump`, `attack` and `die` play those clips from any state;
/// jump and attack then return to locomotion. With `ik`, the Animator gets the IK nodes
/// (`CharacterRig.ikNodes`); with an enabled `ragdoll`, the root gets a `Ragdoll`. With `combat`, the
/// root gets a `Health`, the bones `Hurtbox`es and the Animator hitbox tracks (CharacterCombat.swift). Its clip handles are the clips' reference text
/// ("asset:<id>#animation/walk"), which `World.addSceneAnimationSystem` loads from the asset database.
public struct CharacterImporter: AssetImporter {
    public init() {}

    public var name: String { BuiltInImporterName.character }
    public var fileExtensions: [String] { ["character"] }
    /// 6: the face rig (morph targets on the body meshes, `BlendShapes` on them and a `Face` on the root).
    /// 7: the project style (Roadmap 9C) on the character and its attachments.
    public var version: Int { 7 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        var build: CharacterBuild
        do { build = try AssetJSON.decoder().decode(CharacterBuild.self, from: context.data()) } catch {
            throw AssetError.unreadable("not a character: \(error)")
        }
        context.applyProjectStyle(to: &build)
        for problem in build.problems { context.warn(problem) }
        let stem = context.assetPath.pathLastComponent.pathDeletingExtension
        let rig = build.rig
        var asset = ImportedAsset()
        var namer = SubAssetNamer()
        var scene = CharacterScene()

        // Root first: its Animator is filled in once the bones have ids.
        let root = scene.add(name: stem, transform: Transform(), parent: nil, path: stem)

        // Bones (depth first) with their attachments.
        var boneIDs = [Int](repeating: 0, count: rig.bones.count)
        var children: [Int: [Int]] = [:]
        for (i, bone) in rig.bones.enumerated() where bone.parent != nil { children[bone.parent!, default: []].append(i) }
        var attachmentsByBone: [Int: [CharacterAttachment]] = [:]
        for attachment in build.attachments {
            attachmentsByBone[rig.index(of: attachment.bone) ?? 0, default: []].append(attachment)
        }
        func addBone(_ i: Int, parent: Int, path: String) {
            let bone = rig.bones[i]
            let bonePath = path + "/" + bone.name
            let id = scene.add(name: bone.name, transform: Transform(position: bone.offset), parent: parent, path: bonePath)
            boneIDs[i] = id
            for child in children[i] ?? [] { addBone(child, parent: id, path: bonePath) }
            for attachment in attachmentsByBone[i] ?? [] {
                addAttachment(attachment, parent: id, path: bonePath, &context, &asset, &namer, &scene)
            }
        }
        addBone(0, parent: root, path: stem)

        // The skinned body.
        let skin: JSONValue = .object([
            "joints": .array(boneIDs.map { CharacterScene.entity($0) }),
            "inverseBindMatrices": try AssetJSON.value(rig.inverseBindMatrices),
        ])
        // One mesh and material per body part: "body <part>" (the realistic human's skin, lips,
        // nails, body, legs, accent, shoe.sole, eye.sclera, eye.iris, eye.pupil, eye.cornea; other
        // rigs' parts are their regions).
        let bodyParts = rig.bodyParts(segments: build.segments, smooth: build.smooth)
        var hasFace = false
        for region in build.grooms.keys.sorted() where CharacterRegion(rawValue: region).map({ r in !bodyParts.contains { $0.region == r } }) ?? false {
            context.warn("grooms: the \(build.template.rawValue) template has no '\(region)' region")
        }
        for part in bodyParts {
            let label = "body \(part.name)"
            let meshID = namer.id(kind: "mesh", name: label, index: 0)
            asset.add(meshID, name: label, .mesh(part.geometry))
            let materialID = namer.id(kind: "material", name: label, index: 0)
            asset.add(materialID, name: label, .material(part.look.material(region: build.color(part.region))))
            let renderer = MeshRenderer(mesh: MeshHandle(context.reference(meshID)), material: MaterialHandle(context.reference(materialID)))
            var components: [String: JSONValue] = ["MeshRenderer": try AssetJSON.value(renderer), "Skin": skin]
            // The face rig's shapes (CharacterFaceRig.swift), weighed by the root's `Face`.
            if part.geometry.morphTargets?.isEmpty == false {
                components[BlendShapes.componentName] = try AssetJSON.value(BlendShapes())
                hasFace = true
            }
            // Fur on the region (its main part): skinned with it (GroomBuild.swift).
            if part.name == part.region.rawValue, let value = build.grooms[part.region.rawValue],
               let groom = Self.groom(value, owner: "grooms[\(part.region.rawValue)]", &context) {
                components[GroomRenderer.componentName] = try AssetJSON.value(GroomRenderer(groom: groom.material))
            }
            let name = part.name == part.region.rawValue ? part.name.capitalized : part.name
            scene.add(name: "Body \(name)", transform: Transform(), parent: root, path: stem + "/" + label, components: components)
        }

        // Cloth garments (Roadmap 6A): fitted sheets skinned to a bone, simulated by a `Cloth`.
        for name in build.cloth.keys.sorted() {
            addCloth(name: name, value: build.cloth[name]!, rig: rig, boneIDs: boneIDs, skin: skin, root: root, stem: stem,
                     &context, &asset, &namer, &scene)
        }

        // Clips and the Animator.
        var clipKeys: [String: String] = [:]
        for clip in CharacterClips.clips(build.stockClipNames, rig: rig) {
            let id = namer.id(kind: "animation", name: clip.name, index: 0)
            asset.add(id, name: clip.name, .animation(clip))
            clipKeys[clip.name] = context.reference(id).description
        }
        var externalNames = Set<String>()
        for external in build.externalClips where !external.name.isEmpty && externalNames.insert(external.name).inserted {
            guard var clip = Self.externalClip(external, rig: rig, &context) else { continue }
            clip.name = external.name
            let id = namer.id(kind: "animation", name: external.name, index: 0)
            asset.add(id, name: external.name, .animation(clip))
            clipKeys[external.name] = context.reference(id).description
        }
        var animator = Self.animator(build: build, rig: rig, clipKeys: clipKeys)
        if let ik = build.ik {
            let nodes = rig.ikNodes(ik)
            if !nodes.isEmpty { animator.ik = nodes }
        }
        if let combat = build.combat {
            let tracks = rig.hitboxes(combat)
            if !tracks.isEmpty { animator.hitboxes = tracks }
            scene.records[root].components[Health.componentName] = try AssetJSON.value(combat.healthComponent)
            for hurtbox in rig.hurtboxes(combat) {
                guard let i = rig.index(of: hurtbox.bone) else { continue }
                scene.records[boneIDs[i]].components[Hurtbox.componentName] = try AssetJSON.value(hurtbox.hurtbox)
            }
        }
        scene.records[root].components["Animator"] = try Self.animatorJSON(animator, targets: boneIDs)
        if hasFace {
            // Expressions, blinks and lip sync (Face.swift); the speaker id is the file's name.
            scene.records[root].components[Face.componentName] = try AssetJSON.value(Face(speaker: stem))
        }
        if let ragdoll = build.ragdoll, ragdoll.enabled {
            scene.records[root].components["Ragdoll"] = try AssetJSON.value(rig.ragdoll(ragdoll))
        }

        let prefabID = namer.id(kind: "prefab", name: stem, index: 0)
        asset.add(prefabID, name: stem, .prefab(PrefabAsset(scene: try scene.data())))
        asset.main = prefabID
        return asset
    }

    // MARK: Attachments

    private func addAttachment(_ attachment: CharacterAttachment, parent: Int, path: String, _ context: inout ImportContext,
                               _ asset: inout ImportedAsset, _ namer: inout SubAssetNamer, _ scene: inout CharacterScene) {
        let nodePath = path + "/" + attachment.name
        let node = scene.add(name: attachment.name, transform: attachment.transform, parent: parent, path: nodePath)
        guard let (path, file) = Self.meshBuild(attachment.asset, owner: attachment.name, &context) else { return }
        // Mirror / repeat copies are parts too; partColors can name them or their source. Included
        // builds are read as dependencies, so editing one reimports the character (MeshBuildInclude.swift).
        let expansion = file.expansion(in: context, path: path)
        for warning in expansion.includeWarnings { context.warn("attachment '\(attachment.name)': \(warning)") }
        let sculpting = expansion.build.gatheringSculpts(sources: expansion.sources)  // a sculpt's children are in its mesh
        let pieces = sculpting.splittingLooks()  // a sculpt with several looks has a part per look
        let build = pieces.build
        // Each part's transform relative to the model's root (part hierarchies flattened).
        var firstIndex: [String: Int] = [:]
        for (i, part) in build.parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        func world(_ i: Int, _ depth: Int = 0) -> Mat4 {
            let part = build.parts[i]
            let local = part.transform.matrix
            guard depth < build.parts.count, !part.parent.isEmpty, let p = firstIndex[part.parent], p != i else { return local }
            return world(p, depth + 1) * local
        }
        var drew = false
        let groom = attachment.groom.flatMap { Self.groom($0, owner: "attachment '\(attachment.name)'", &context) }
        if let groom, !groom.build.mask.parts.isEmpty,
           !build.parts.contains(where: { groom.build.mask.parts.contains($0.name) }) {
            context.warn("attachment '\(attachment.name)': the groom's mask.parts names no part of '\(attachment.asset)': the mask covers nothing")
        }
        for (i, part) in build.parts.enumerated() where !sculpting.sculpted.contains(i) {
            guard let geometry = pieces.geometry(i), !geometry.indices.isEmpty else { continue }
            let label = "\(attachment.name) \(part.name)"
            let meshID = namer.id(kind: "mesh", name: label, index: i)
            asset.add(meshID, name: label, .mesh(geometry))
            var material: AssetReference?
            let materialPath = part.material.trimmingCharacters(in: .whitespaces)
            // A sculpt's look part is recolored with its sculpt.
            let owner = pieces.pieceOf[i] ?? i
            let recolor = attachment.color(ofPart: build.parts[owner].name, source: expansion.sources[owner])
            if recolor == nil, !materialPath.isEmpty {
                material = Self.reference(materialPath, kind: "material", &context)
                if material == nil { context.warn("attachment '\(attachment.name)', part '\(part.name)': no material '\(materialPath)'") }
            }
            if material == nil {
                var look = part
                if let recolor { look.color = recolor }
                let texture = part.texture.isEmpty ? nil : Self.reference(part.texture, kind: "texture", &context)
                let materialID = namer.id(kind: "material", name: label, index: i)
                asset.add(materialID, name: label, .material(MeshBuildImporter.material(for: look, texture: texture)))
                material = context.reference(materialID)
            }
            let renderer = MeshRenderer(mesh: MeshHandle(context.reference(meshID)), material: material.map { MaterialHandle($0) } ?? .default)
            var components: [String: JSONValue] = ["MeshRenderer": (try? AssetJSON.value(renderer)) ?? .null]
            // Fur: the part's own groom, else the attachment's where its mask.parts allows.
            let source = build.parts[owner].name
            var fur = part.groom.flatMap { Self.groom($0, owner: "attachment '\(attachment.name)', part '\(part.name)'", &context) }
            if fur == nil, let groom, groom.build.mask.parts.isEmpty || groom.build.mask.parts.contains(where: { $0 == part.name || $0 == source }) {
                fur = groom
            }
            if let fur { components[GroomRenderer.componentName] = (try? AssetJSON.value(GroomRenderer(groom: fur.material))) ?? .null }
            scene.add(name: part.name, transform: Transform(matrix: world(i)), parent: node, path: nodePath + "/" + part.name + "#\(i)",
                      components: components)
            drew = true
        }
        if !drew { context.warn("attachment '\(attachment.name)': '\(attachment.asset)' has no shapes") }
        let parts = Set(build.parts.map(\.name))
        for part in attachment.partColors.keys.sorted() where !parts.contains(part) {
            context.warn("attachment '\(attachment.name)': partColors names no part '\(part)' in '\(attachment.asset)'")
        }
    }

    /// One `cloth` garment: its sheet fitted to the rig (`CharacterRig.clothFit`), skinned to the
    /// fit's bone, with the `.cloth` file's material and a `Cloth` whose colliders ride the bones.
    private func addCloth(name: String, value: String, rig: CharacterRig, boneIDs: [Int], skin: JSONValue, root: Int, stem: String,
                          _ context: inout ImportContext, _ asset: inout ImportedAsset, _ namer: inout SubAssetNamer,
                          _ scene: inout CharacterScene) {
        let owner = "cloth[\(name)]"
        let value = value.trimmingCharacters(in: .whitespaces)
        var path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
        if value.hasPrefix(AssetReference.scheme), let reference = AssetReference(value),
           let found = context.assetsByPath.first(where: { $0.value == reference.asset })?.key {
            path = found
        }
        let depth = context.assetPath.split(separator: "/").count - 1
        guard let id = context.assetsByPath[path], path.lowercased().hasSuffix(".cloth"),
              let data = try? context.readDependency(relativePath: String(repeating: "../", count: depth) + path),
              let profile = try? ClothProfile.decode(data) else {
            context.warn("\(owner): '\(value)' isn't a readable .cloth file")
            return
        }
        guard var fit = rig.clothFit(profile) else {
            context.warn("\(owner): shape 'mesh' simulates an existing mesh; a character needs a cape, skirt or panel")
            return
        }
        if !profile.bone.isEmpty && rig.index(of: profile.bone) == nil {
            context.warn("\(owner): the \(rig.template.rawValue) template has no bone '\(profile.bone)'; using '\(rig.bones[fit.bone].name)'")
        }
        var sized = profile
        sized.size = fit.size
        guard var sheet = ClothGarment.mesh(sized, skinJoint: UInt16(fit.bone)) else { return }
        for v in sheet.vertices.indices {
            let p = fit.placement * Vec4(sheet.vertices[v].position, 1)
            sheet.vertices[v].position = Vec3(p.x, p.y, p.z)
        }
        let label = "cloth \(name)"
        let meshID = namer.id(kind: "mesh", name: label, index: 0)
        asset.add(meshID, name: label, .mesh(sheet))
        let renderer = MeshRenderer(mesh: MeshHandle(context.reference(meshID)),
                                    material: MaterialHandle(AssetReference(id, subAsset: ClothResolver.materialSubAsset)))
        if !profile.collide { fit.colliders = [] }
        var cloth = Cloth(cloth: AssetReference(id).description, collidesWithCharacters: true)
        cloth.colliders = fit.colliders.map { ClothBodyCollider(center: $0.center, radius: $0.radius, end: $0.end) }
        var clothJSON = (try? AssetJSON.value(cloth)) ?? .null
        // Each collider rides its bone's entity.
        if case .object(var object) = clothJSON, case .array(var list)? = object["colliders"] {
            for (i, collider) in fit.colliders.enumerated() where i < list.count {
                if case .object(var entry) = list[i] {
                    entry["entity"] = CharacterScene.entity(boneIDs[collider.bone])
                    list[i] = .object(entry)
                }
            }
            object["colliders"] = .array(list)
            clothJSON = .object(object)
        }
        let components: [String: JSONValue] = ["MeshRenderer": (try? AssetJSON.value(renderer)) ?? .null, "Skin": skin,
                                               Cloth.componentName: clothJSON]
        _ = scene.add(name: "Cloth \(name.capitalized)", transform: Transform(), parent: root, path: stem + "/" + label, components: components)
    }

    /// The `.groom` `value` names (a path under `Assets/` or "asset:<id>"), read as a dependency (for
    /// its mask parts) with its fur material; nil (warned) when it isn't one.
    static func groom(_ value: String, owner: String, _ context: inout ImportContext) -> (material: MaterialHandle, build: GroomBuild)? {
        let value = value.trimmingCharacters(in: .whitespaces)
        guard !value.isEmpty else { return nil }
        var path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
        if value.hasPrefix(AssetReference.scheme), let reference = AssetReference(value),
           let found = context.assetsByPath.first(where: { $0.value == reference.asset })?.key {
            path = found
        }
        let depth = context.assetPath.split(separator: "/").count - 1
        guard let id = context.assetsByPath[path], path.lowercased().hasSuffix(".groom"),
              let data = try? context.readDependency(relativePath: String(repeating: "../", count: depth) + path),
              let build = try? AssetJSON.decoder().decode(GroomBuild.self, from: data) else {
            context.warn("\(owner): '\(value)' isn't a readable .groom file")
            return nil
        }
        return (GroomRenderer.material(ofGroom: id), build)
    }

    /// The asset `value` names: "asset:<id>[#object]" or a path under `Assets/`; a file gets `kind` as its object.
    static func reference(_ value: String, kind: String, _ context: inout ImportContext) -> AssetReference? {
        let value = value.trimmingCharacters(in: .whitespaces)
        if value.hasPrefix(AssetReference.scheme), let reference = AssetReference(value) {
            return reference.subAsset == nil ? AssetReference(reference.asset, subAsset: kind) : reference
        }
        let path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
        return (context.assetsByPath[path] ?? context.asset(atRelativePath: path)).map { AssetReference($0, subAsset: kind) }
    }

    /// The mesh build an attachment names (read as a dependency, so editing it reimports the character).
    static func meshBuild(_ value: String, owner: String, _ context: inout ImportContext) -> (path: String, build: MeshBuild)? {
        let value = value.trimmingCharacters(in: .whitespaces)
        guard !value.isEmpty else { return nil }
        var path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
        if value.hasPrefix(AssetReference.scheme), let reference = AssetReference(value) {
            guard let found = context.assetsByPath.first(where: { $0.value == reference.asset })?.key else {
                context.warn("attachment '\(owner)': no asset '\(value)'")
                return nil
            }
            path = found
        }
        guard context.assetsByPath[path] != nil else {
            context.warn("attachment '\(owner)': no asset '\(value)'")
            return nil
        }
        let depth = context.assetPath.split(separator: "/").count - 1
        guard path.lowercased().hasSuffix(".meshbuild"),
              let data = try? context.readDependency(relativePath: String(repeating: "../", count: depth) + path),
              var build = try? AssetJSON.decoder().decode(MeshBuild.self, from: data) else {
            context.warn("attachment '\(owner)': '\(value)' isn't a readable .meshbuild")
            return nil
        }
        context.applyProjectStyle(to: &build, path: path)  // as its own import styles it (Roadmap 9C)
        return (path, build)
    }

    // MARK: External clips

    /// `external`'s source clip on `rig` by plain name match (see `CharacterExternalClip`), read
    /// as a dependency so editing the source reimports the character; nil (warned) when it
    /// can't be read or no channel matches a bone.
    static func externalClip(_ external: CharacterExternalClip, rig: CharacterRig, _ context: inout ImportContext) -> AnimationClip? {
        let label = "clip '\(external.name)'"
        guard let reference = external.reference, let subAsset = reference.subAsset else {
            context.warn("\(label): '\(external.clip)' isn't an animation reference (asset:<id>#animation/<name>)")
            return nil
        }
        guard let path = context.assetsByPath.first(where: { $0.value == reference.asset })?.key else {
            context.warn("\(label): no asset '\(reference.asset)'")
            return nil
        }
        let up = String(repeating: "../", count: context.assetPath.split(separator: "/").count - 1)
        let folder = path.pathDeletingLastComponent
        let reader = context
        // The source clip, and the name of each target it drives.
        let source: AnimationClip?, sourceSkeleton: AnimationSkeleton
        var keepsTranslation = false
        switch path.pathFileExtension.lowercased() {
        case "gltf", "glb":
            guard let data = try? reader.readDependency(relativePath: up + path),
                  let model = try? GLTFReader.read(data: data, loadResource: { uri in
                      try reader.readDependency(relativePath: up + (folder.isEmpty ? uri : folder + "/" + uri))
                  }) else {
                context.warn("\(label): '\(path)' isn't a readable glTF file")
                return nil
            }
            // The glTF importer's ids: `animation/<name>`, or the index when unnamed.
            var namer = SubAssetNamer()
            source = model.animations.enumerated().first { namer.id(kind: "animation", name: $0.element.name, index: $0.offset) == subAsset }?.element
            sourceSkeleton = AnimationSkeleton(model: model)
        case "character":
            guard let data = try? reader.readDependency(relativePath: up + path),
                  let other = try? AssetJSON.decoder().decode(CharacterBuild.self, from: data) else {
                context.warn("\(label): '\(path)' isn't a readable character")
                return nil
            }
            let otherRig = other.rig
            source = CharacterClips.clip(String(subAsset.dropFirst("animation/".count)), rig: otherRig)
            sourceSkeleton = otherRig.animationSkeleton
            // The same skeleton: its root moves (a jump's rise) fit too.
            keepsTranslation = other.template == rig.template
        default:
            context.warn("\(label): '\(path)' has no animations a character can use (glTF, GLB or .character)")
            return nil
        }
        guard let source else {
            context.warn("\(label): '\(path)' has no '\(subAsset)'")
            return nil
        }
        // Retargeted onto the rig (AnimationRetarget.swift): bones paired by `boneMap`, then by name,
        // with rotations corrected for differing rest poses (both rigs should rest alike, e.g. T-pose).
        let target = rig.animationSkeleton
        let options = AnimationRetargetOptions(boneMap: external.boneMap, translation: keepsTranslation ? .root : .none)
        let map = AnimationRetargetMap(source: sourceSkeleton, target: target, options: options)
        let animated = Set(source.channels.compactMap { sourceSkeleton.bones.indices.contains($0.target) ? sourceSkeleton.bones[$0.target].name : nil })
        let unmatched = map.unmatchedSources.filter(animated.contains)
        guard map.matchedCount > 0 else {
            context.warn("\(label): none of the animated nodes in '\(path)' is named like a bone of the \(rig.template.rawValue) "
                         + "template (map them with boneMap): \(unmatched.sorted().prefix(12).joined(separator: ", "))")
            return nil
        }
        if !unmatched.isEmpty {
            context.warn("\(label): \(unmatched.count) animated node(s) match no bone and were dropped: "
                         + unmatched.sorted().prefix(12).joined(separator: ", "))
        }
        var clip = source.retargeted(from: sourceSkeleton, to: target, options: options)
        clip.name = external.name
        return clip
    }

    // MARK: Animator

    /// Walking and running speeds (meters per second) the locomotion blend places walk and run at.
    public static func locomotionSpeeds(_ rig: CharacterRig) -> (walk: Float, run: Float) {
        let legs = rig.proportions.legs * rig.proportions.height
        switch rig.template {
        case .humanoid: return (1.4 * legs, 3.6 * legs)
        case .quadruped: return (1.2 * legs, 4.5 * legs)
        case .bird: return (0.6 * legs, 1.8 * legs)
        case .blob: return (1.0 * rig.proportions.height, 2.4 * rig.proportions.height)
        }
    }

    /// The character's `Animator` (targets left empty: the prefab names them by file id, see
    /// `animatorJSON`).
    public static func animator(build: CharacterBuild, rig: CharacterRig, clipKeys: [String: String]) -> Animator {
        var states: [AnimationState] = []
        let names = build.clipNames
        for name in names {
            guard let key = clipKeys[name] else { continue }
            states.append(AnimationState(name, .clip(AnimationClipHandle(key)), loops: build.loops(name)))
        }
        let speeds = locomotionSpeeds(rig)
        var entries: [BlendSpaceEntry] = []
        for (name, position) in [("idle", Float(0)), ("walk", speeds.walk), ("run", speeds.run)] {
            if let key = clipKeys[name] { entries.append(BlendSpaceEntry(clip: AnimationClipHandle(key), position: position)) }
        }
        let hasLocomotion = entries.count >= 2
        if hasLocomotion { states.append(AnimationState("locomotion", .blend1D(parameter: "speed", entries: entries))) }
        let initial = names.contains(build.defaultClip) ? build.defaultClip : names.first
        var transitions: [AnimationTransition] = []
        var parameters: [String: AnimationParameter] = [:]
        if hasLocomotion { parameters["speed"] = .float(0) }
        for trigger in ["jump", "attack", "die"] where clipKeys[trigger] != nil {
            transitions.append(AnimationTransition(from: nil, to: trigger, conditions: [AnimationCondition(trigger, .triggered)],
                                                   duration: 0.12, canTransitionToSelf: true))
            parameters[trigger] = .trigger(false)
        }
        let back = hasLocomotion ? "locomotion" : initial
        for from in ["jump", "attack"] where clipKeys[from] != nil {
            if let back, back != from {
                transitions.append(AnimationTransition(from: from, to: back, exitTime: 1, duration: 0.2, canTransitionToSelf: false))
            }
        }
        return Animator(targets: [], restPose: rig.restPose,
                        stateMachine: AnimationStateMachine(states: states, transitions: transitions, initialState: initial),
                        parameters: parameters)
    }

    /// The `Animator` as scene-file JSON: `Animator`'s own encoding, with `targets` naming the
    /// bone entities by file id (`{"$entity": id}`), which only a scene encoder can write.
    static func animatorJSON(_ animator: Animator, targets: [Int]) throws -> JSONValue {
        guard case .object(var fields) = try AssetJSON.value(animator), fields["targets"] != nil else {
            throw AssetError.unreadable("Animator no longer encodes as an object with targets")
        }
        fields["targets"] = .array(targets.map { CharacterScene.entity($0) })
        return .object(fields)
    }
}

/// A scene file written by hand (the importer can't use a `World`: imports run off the main
/// thread). Entities are added parents first; ids count up from 0 as the format requires.
struct CharacterScene {
    struct Record {
        var parent: Int?
        var uid: EntityID
        var components: [String: JSONValue]
    }

    var records: [Record] = []

    /// Adds an entity with a `Name` and `Transform` and returns its file id. `path` (unique)
    /// seeds its uid.
    @discardableResult
    mutating func add(name: String, transform: Transform, parent: Int?, path: String, components: [String: JSONValue] = [:]) -> Int {
        var all = components
        all["Name"] = (try? AssetJSON.value(Name(name))) ?? .null
        all["Transform"] = (try? AssetJSON.value(transform)) ?? .null
        records.append(Record(parent: parent, uid: Self.uid(path), components: all))
        return records.count - 1
    }

    /// A reference to the entity with file id `id`.
    static func entity(_ id: Int) -> JSONValue { .object(["$entity": .int(Int64(id))]) }

    /// A stable uid from a name path (two FNV-1a hashes).
    static func uid(_ path: String) -> EntityID {
        func fnv(_ seed: UInt64) -> UInt64 {
            var h = seed
            for b in path.utf8 { h = (h ^ UInt64(b)) &* 0x100_0000_01b3 }
            return h == 0 ? 1 : h
        }
        return EntityID(high: fnv(0xcbf2_9ce4_8422_2325), low: fnv(0x8422_2325_cbf2_9ce4))
    }

    func data() throws -> Data {
        var entities: [JSONValue] = []
        for (id, record) in records.enumerated() {
            var fields: [String: JSONValue] = ["id": .int(Int64(id)), "uid": .string(record.uid.description),
                                               "components": .object(record.components)]
            if let parent = record.parent { fields["parent"] = .int(Int64(parent)) }
            entities.append(.object(fields))
        }
        let file: JSONValue = .object(["format": .string(SceneFile.format), "version": .int(Int64(SceneFile.currentVersion)),
                                       "entities": .array(entities)])
        return try AssetJSON.encode(file)
    }
}
