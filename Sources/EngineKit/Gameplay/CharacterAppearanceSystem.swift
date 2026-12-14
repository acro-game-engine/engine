#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineAssets
import EngineMeshBuild
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineUI
import EngineRendering
import EngineNet

// The "appearance" system (ACRO_NEEDS 31): every entity with a `CharacterAppearance` gets a
// skinned character as a child entity named "Appearance" (its Animator, the bones, the body
// meshes and the attachments), built by `CharacterAssembler` from its race and its
// `EquipmentVisuals` (covered regions hidden, shells, helmets hiding hair, weapons in hand or
// sheathed by `drawn`). It rebuilds when either changes; bone, mesh and animation entities are
// kept, so a slider follows the pointer. Meshes go to `World.runtimeMeshes`, which renderers
// upload. Works the same on servers (headless: nothing draws), single player and networked
// clients, which see others through the replicated `CharacterAppearance` and `EquipmentVisuals`.

/// What the appearance system knows and did (`World.appearances`).
@MainActor
public final class AppearanceState {
    /// The project's assets (races, `.meshbuild` visuals, animation graphs).
    public var assets: () -> AssetDatabase? = { nil }
    /// Races used when the assets have none of that id (and with no assets).
    public var builtInRaces = RaceLibrary()
    /// Mesh builds by path made in code (equipment visuals and parts without project files).
    public var meshBuilds: [String: MeshBuild] = [:]
    /// Plays the stock clips of the characters it builds (off when another system animates them).
    public var animates = true
    /// Builds characters at all (dedicated servers turn it off: nobody looks, clients build their own).
    public var buildsCharacters = true
    /// The stock clips by name.
    public let library = AnimationLibrary()
    /// Builds so far, and the last one's seconds.
    public private(set) var builds = 0
    public private(set) var lastBuildSeconds = 0.0
    public private(set) var buildSeconds: [Double] = []

    struct Built {
        var signature: Signature
        var holder: Entity
        var bones: [Entity]
        var meshes: [String: Entity]
        var attachments: [Entity]
        var keys: Set<String>
        var prefix: String
        var summary: AppearanceSummary
    }

    struct Signature: Equatable {
        var appearance: CharacterAppearance
        var equipment: EquipmentVisuals?
        var races: Int
    }

    var built: [Entity: Built] = [:]
    var nextID = 1
    private var raceCache: (revision: Int, library: RaceLibrary)?
    var racesRevision = 0

    public init() {}

    /// Makes a mesh build known by path (code-made equipment and parts).
    public func register(meshBuild: MeshBuild, as path: String) { meshBuilds[path] = meshBuild }

    /// The races: built-in ones with the project's `.race` files over them.
    public var races: RaceLibrary {
        guard let assets = assets() else { return builtInRaces }
        if let cache = raceCache, cache.revision == assets.revision { return cache.library }
        var library = builtInRaces
        for (id, race) in assets.raceLibrary().races where RaceLibrary.builtIn[id] != race { library.races[id] = race }
        raceCache = (assets.revision, library)
        racesRevision += 1
        return library
    }

    /// What was built for `entity` (nil: nothing yet).
    public func summary(of entity: Entity) -> AppearanceSummary? { built[entity]?.summary }

    package func record(_ seconds: Double) {
        builds += 1
        lastBuildSeconds = seconds
        buildSeconds.append(seconds)
        if buildSeconds.count > 256 { buildSeconds.removeFirst() }
    }

    func meshBuild(_ path: String) -> MeshBuild? {
        if let build = meshBuilds[path] { return build }
        guard let assets = assets(), let id = assets.assetID(forTableValue: path), let data = try? assets.fileData(of: id),
              let build = try? AssetJSON.decoder().decode(MeshBuild.self, from: data) else { return nil }
        return build
    }
}

/// What the appearance system built for a character (tools and tests read it).
public struct AppearanceSummary: Equatable, Sendable {
    public var race: String
    public var appearance: CharacterAppearance
    public var meshes: [String]
    public var attachments: [String: String]
    public var hidden: [BodyRegion]
    public var hairHidden: Bool
    public var triangles: Int
    public var height: Float
    public var seconds: Double
    public var problems: [String]
}

@MainActor
enum AppearanceAttachment {
    private struct Entry {
        weak var world: World?
        let state: AppearanceState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> AppearanceState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = AppearanceState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    public static let appearanceSystemName = "appearance"

    /// The appearance system's races, registered mesh builds and what it built.
    public var appearances: AppearanceState { AppearanceAttachment.state(for: self) }

    /// Adds the "appearance" system (`.update`): builds and dresses characters with a
    /// `CharacterAppearance` from `assets`' races and mesh builds and plays their stock clips.
    /// `addGameplay` adds it; networked clients add it too (`NetPlayerGame`).
    public func addCharacterAppearances(assets: @escaping () -> AssetDatabase? = { nil }) {
        ComponentRegistry.register(CharacterAppearance.self)
        ComponentRegistry.register(EquipmentVisuals.self)
        appearances.assets = assets
        removeSystem(named: Self.appearanceSystemName)
        addSystem(Self.appearanceSystemName, stage: .update) { world in world.updateAppearances(dt: world.time.delta) }
    }

    /// Builds characters whose appearance or equipment changed and advances their animation.
    public func updateAppearances(dt: Float) {
        let state = appearances
        guard state.buildsCharacters else { return }
        var wanted: [(Entity, CharacterAppearance, EquipmentVisuals?)] = []
        query(CharacterAppearance.self) { entity, appearance in wanted.append((entity, appearance, get(EquipmentVisuals.self, for: entity))) }
        let races = state.races
        for (entity, appearance, equipment) in wanted {
            let signature = AppearanceState.Signature(appearance: appearance, equipment: equipment, races: state.racesRevision)
            if state.built[entity]?.signature == signature, isAlive(state.built[entity]!.holder) { continue }
            buildAppearance(entity, appearance, equipment, races: races, signature: signature)
        }
        let present = Set(wanted.map(\.0))
        for (entity, built) in state.built where !present.contains(entity) {
            if isAlive(built.holder) { despawnRecursive(built.holder) }
            for key in built.keys { runtimeMeshes.remove(key) }
            state.built[entity] = nil
        }
        guard state.animates else { return }
        for (_, built) in state.built {
            guard isAlive(built.holder), var animator = get(Animator.self, for: built.holder), animator.graph == nil else { continue }
            let pose = animator.update(dt: dt) { state.library.clip($0) }
            add(animator, to: built.holder)
            for i in 0..<min(pose.count, animator.targets.count) where pose.animated[i] {
                modify(Transform.self, for: animator.targets[i]) { $0 = pose.transforms[i] }
            }
        }
    }

    func despawnRecursive(_ entity: Entity) {
        for child in children(of: entity) { despawnRecursive(child) }
        despawn(entity)
    }

    /// Builds (or rebuilds) `entity`'s character now.
    @discardableResult
    public func buildAppearance(_ entity: Entity) -> AppearanceSummary? {
        guard let appearance = get(CharacterAppearance.self, for: entity) else { return nil }
        let state = appearances
        let equipment = get(EquipmentVisuals.self, for: entity)
        buildAppearance(entity, appearance, equipment, races: state.races,
                        signature: AppearanceState.Signature(appearance: appearance, equipment: equipment, races: state.racesRevision))
        return state.summary(of: entity)
    }

    private func buildAppearance(_ entity: Entity, _ appearance: CharacterAppearance, _ equipment: EquipmentVisuals?, races: RaceLibrary,
                                 signature: AppearanceState.Signature) {
        let state = appearances
        let raceID = appearance.race.lowercased()
        var problems: [String] = []
        let race: RaceDefinition
        if let found = races[raceID] { race = found } else {
            problems.append("no race '\(appearance.race)': built as human")
            race = races["human"] ?? RaceLibrary.builtIn["human"]!
        }
        // Mesh builds' `include` parts read the project's files (EngineMeshBuild/MeshBuildInclude.swift).
        let assemble = {
            CharacterAssembler.assemble(race: race, raceID: races[raceID] == nil ? "human" : raceID, appearance: appearance,
                                        equipment: equipment, meshBuild: { state.meshBuild($0) })
        }
        let assembly = state.assets().map { $0.withMeshBuildIncludes(assemble) } ?? assemble()
        let start = Date()
        var built = state.built[entity]
        if let b = built, !isAlive(b.holder) { built = nil }
        let rig = assembly.rig
        var record: AppearanceState.Built
        if let b = built {
            record = b
            for (i, bone) in rig.bones.enumerated() where i < b.bones.count { modify(Transform.self, for: b.bones[i]) { $0 = Transform(position: bone.offset) } }
        } else {
            let holder = spawn(Transform(), Name("Appearance"))
            setParent(holder, to: entity)
            var bones: [Entity] = []
            for bone in rig.bones {
                let e = spawn(Transform(position: bone.offset), Name(bone.name))
                setParent(e, to: bone.parent.map { bones[$0] } ?? holder)
                bones.append(e)
            }
            let prefix = "appearance/\(state.nextID)"
            state.nextID += 1
            record = AppearanceState.Built(signature: signature, holder: holder, bones: bones, meshes: [:], attachments: [], keys: [], prefix: prefix,
                                           summary: AppearanceSummary(race: raceID, appearance: appearance, meshes: [], attachments: [:], hidden: [],
                                                                      hairHidden: false, triangles: 0, height: 0, seconds: 0, problems: []))
        }
        let prefix = record.prefix

        // Animation: stock clips for this rig under this character's keys (the Animator keeps its state).
        let clipNames = CharacterClips.stockNames
        var clipKeys: [String: String] = [:]
        for clip in CharacterClips.clips(clipNames, rig: rig) {
            clipKeys[clip.name] = state.library.register(clip, key: "\(prefix)/clip/\(clip.name)").key
        }
        if var animator = get(Animator.self, for: record.holder) {
            animator.restPose = rig.restPose
            add(animator, to: record.holder)
        } else {
            var build = CharacterBuild(template: .humanoid, proportions: rig.proportions)
            build.style = rig.style
            var animator = CharacterImporter.animator(build: build, rig: rig, clipKeys: clipKeys)
            animator.targets = record.bones
            if !race.animationGraph.isEmpty, let assets = state.assets(), let id = assets.assetID(forTableValue: race.animationGraph) {
                animator.graph = AssetReference(id)
            }
            add(animator, to: record.holder)
        }

        // Skinned meshes: same entities and keys where the names match.
        let skin = Skin(joints: record.bones, inverseBindMatrices: rig.inverseBindMatrices)
        var keys = Set<String>()
        var meshEntities: [String: Entity] = [:]
        for mesh in assembly.meshes {
            let key = "\(prefix)/\(mesh.name)"
            keys.insert(key)
            runtimeMeshes.setMesh(mesh.geometry, key: key)
            runtimeMeshes.setMaterial(mesh.material.material(texture: nil), key: key)
            let renderer = MeshRenderer(mesh: MeshHandle(key), material: MaterialHandle(key))
            if let e = record.meshes[mesh.name], isAlive(e) {
                add(renderer, to: e)
                add(skin, to: e)
                meshEntities[mesh.name] = e
            } else {
                let e = spawn(Transform(), Name(mesh.name), renderer, skin)
                setParent(e, to: record.holder)
                meshEntities[mesh.name] = e
            }
        }
        for (name, e) in record.meshes where meshEntities[name] == nil && isAlive(e) { despawn(e) }

        // Attachments: made again.
        for e in record.attachments where isAlive(e) { despawnRecursive(e) }
        var attachments: [Entity] = []
        var attachmentBones: [String: String] = [:]
        for (a, attachment) in assembly.attachments.enumerated() {
            let boneEntity = rig.index(of: attachment.bone).map { record.bones[$0] } ?? record.holder
            attachmentBones[attachment.name] = attachment.bone
            switch attachment.content {
            case .meshes(let pieces):
                let node = spawn(attachment.transform, Name(attachment.name))
                setParent(node, to: boneEntity)
                for (i, piece) in pieces.enumerated() {
                    let key = "\(prefix)/att\(a)/\(i)"
                    keys.insert(key)
                    runtimeMeshes.setMesh(piece.geometry, key: key)
                    runtimeMeshes.setMaterial(piece.material.material(texture: nil), key: key)
                    let e = spawn(piece.transform, Name(piece.name), MeshRenderer(mesh: MeshHandle(key), material: MaterialHandle(key)))
                    setParent(e, to: node)
                }
                attachments.append(node)
            case .prefab(let path, let dye):
                guard let assets = state.assets(), let made = try? spawnPrefab(path, assets: assets) else {
                    problems.append("\(attachment.name): no mesh build '\(path)'")
                    continue
                }
                setParent(made, to: boneEntity)
                modify(Transform.self, for: made) { $0 = attachment.transform }
                modify(Name.self, for: made) { $0 = Name(attachment.name) }
                if !dye.isEmpty {
                    var queue = [made]
                    while let e = queue.popLast() {
                        queue += children(of: e)
                        guard has(MeshRenderer.self, for: e), let name = get(Name.self, for: e)?.value.lowercased(),
                              let channel = dye.first(where: { $0.name.isEmpty || name.hasPrefix($0.name.lowercased()) }) else { continue }
                        modify(MeshRenderer.self, for: e) { $0.tint = channel.color }
                    }
                }
                attachments.append(made)
            }
        }
        for key in record.keys.subtracting(keys) { runtimeMeshes.remove(key) }

        record.signature = signature
        record.meshes = meshEntities
        record.attachments = attachments
        record.keys = keys
        let seconds = assembly.seconds + Date().timeIntervalSince(start)
        record.summary = AppearanceSummary(race: raceID, appearance: assembly.appearance, meshes: assembly.meshes.map(\.name).sorted(),
                                           attachments: attachmentBones, hidden: assembly.hidden.sorted(), hairHidden: assembly.hairHidden,
                                           triangles: assembly.triangleCount, height: rig.height, seconds: seconds,
                                           problems: problems + assembly.problems)
        state.built[entity] = record
        state.record(seconds)
    }
}

extension World {
    /// Puts the appearance in a connect token from the account service (`NetTokenIdentity`) on a
    /// player's character, validated against this world's races (an unknown race is left as it
    /// is: clients build it as a human), and lists it and `EquipmentVisuals` in the character's
    /// `Replicated` components so every client builds it. The game server's default wiring
    /// (`DedicatedServer`) calls it when it spawns a player. Returns the appearance (nil: the
    /// token has none).
    @discardableResult
    public func applyTokenAppearance(_ player: Entity, token: NetConnectTokenContents?) -> CharacterAppearance? {
        guard let token else { return nil }
        return applyTokenAppearance(player, userData: token.userData)
    }

    /// `applyTokenAppearance(_:token:)` with the token's user data.
    @discardableResult
    public func applyTokenAppearance(_ player: Entity, userData: [UInt8]) -> CharacterAppearance? {
        guard let identity = NetTokenIdentity(userData: userData), !identity.appearance.isEmpty,
              var appearance = CharacterAppearance(compactBytes: identity.appearance) else { return nil }
        appearance.race = appearance.race.lowercased()
        if let race = appearances.races[appearance.race] { appearance = race.validated(appearance, id: appearance.race).appearance }
        ComponentRegistry.register(CharacterAppearance.self)
        add(appearance, to: player)
        if var replicated = get(Replicated.self, for: player) {
            for name in [CharacterAppearance.componentName, EquipmentVisuals.componentName] where !replicated.components.contains(name) {
                replicated.components.append(name)
            }
            add(replicated, to: player)
        }
        return appearance
    }
}
