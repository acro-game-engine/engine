#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Scene files decoded off the main actor and added to a world a few entities at a time: what
// world streaming (WorldStreamer.swift) does with a cell's content, so neither decoding nor
// spawning a cell holds up a frame.
//
// ```swift
// let types = ComponentRegistry.snapshot()              // main actor
// let prepared = try PreparedScene(data, types: types)  // any thread
// var cursor = 0                                        // main actor, once per frame:
// cursor += world.instantiate(prepared, from: cursor, limit: 64, under: cellRoot)
// ```
//
// A file whose components hold entity handles (`{"$entity": id}`) or `EntityRef`s (`"$ref"`)
// can't be decoded ahead: both are bound to the entities and ids the load will create, which
// depend on the world at that moment. Such a file is kept as bytes and loaded whole by
// `World.load` the first time `instantiate` reaches it (`needsWholeLoad`). Parent links are
// structural (not component data), so hierarchies prepare fine.

/// The component types a scene decodes with, copied from `ComponentRegistry` on the main actor
/// so decoding can run on any thread.
public struct ComponentTypeTable: @unchecked Sendable {
    let types: [String: any Component.Type]
    /// Default values by name (`ComponentRegistry.setDefault`), for fields a file lacks.
    var defaults: [String: () -> any Component] = [:]

    /// The names it knows.
    public var names: [String] { types.keys.sorted() }
}

extension ComponentRegistry {
    /// The registered types right now, for decoding on another thread (`PreparedScene`).
    public static func snapshot() -> ComponentTypeTable {
        ComponentTypeTable(types: Dictionary(uniqueKeysWithValues: names.map { ($0, type(named: $0)!) }), defaults: defaultMakers)
    }
}

/// A scene file decoded ahead (on any thread) and added to a world later, in slices
/// (`World.instantiate(_:from:limit:under:)`). See the notes at the top of this file.
public struct PreparedScene: @unchecked Sendable {
    /// The entities in file order, components decoded; empty when `needsWholeLoad`.
    let records: [SceneFile.EntityRecord]
    /// The file, when it has to be loaded in one piece on the main actor.
    let wholeFile: Data?
    /// How many entities it adds.
    public let entityCount: Int
    /// The file's name or path, for messages.
    public var name: String

    /// Whether `instantiate` loads the whole file in one call (it holds entity references).
    public var needsWholeLoad: Bool { wholeFile != nil }

    /// Decodes the scene file `data` with `types`. Throws what `World.load` would (not a scene
    /// file, a newer version, a bad component). Runs on any thread.
    public init(_ data: Data, types: ComponentTypeTable, name: String = "") throws {
        self.name = name
        if data.range(of: Data("\"\(Entity.codingKey)\"".utf8)) != nil || data.range(of: Data("\"\(EntityRef.codingKey)\"".utf8)) != nil {
            // Entity handles and references are bound at load time: count the entities and keep the bytes.
            let header = try SceneCoder.decoder().decode(SceneUIDs.self, from: data)
            records = []
            wholeFile = data
            entityCount = header.entities.count
            return
        }
        let context = SceneDecodingContext(registry: types.types)
        context.defaults = types.defaults
        let decoder = SceneCoder.decoder()
        decoder.userInfo[.sceneDecoding] = context
        let file = try decoder.decode(SceneFile.self, from: data)
        records = file.entities
        wholeFile = nil
        entityCount = file.entities.count
    }

    /// A scene built in code (tests, generated content): `entities` in file order, each with
    /// its parent's index (nil: a root of the scene) and its components.
    public init(name: String = "", entities: [(parent: Int?, components: [any Component])]) {
        self.name = name
        var records: [SceneFile.EntityRecord] = []
        records.reserveCapacity(entities.count)
        for (index, entity) in entities.enumerated() {
            precondition(entity.parent.map { $0 >= 0 && $0 < index } ?? true, "PreparedScene: a parent must come before its children")
            var components: [String: SceneFile.ComponentValue] = [:]
            for component in entity.components { components[type(of: component).componentName] = .typed(component) }
            records.append(SceneFile.EntityRecord(id: index, parent: entity.parent, uid: nil, components: components))
        }
        self.records = records
        wholeFile = nil
        entityCount = records.count
    }

    /// The scene as a scene file (what `World.save` would write for the same entities, uids
    /// aside). Any thread. A scene that `needsWholeLoad` returns its file.
    public func fileData() throws -> Data {
        if let wholeFile { return wholeFile }
        let encoder = SceneCoder.encoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        encoder.userInfo[.sceneEncoding] = SceneEncodingContext(ids: [:])
        return Data(SceneCoder.collapsingNumericArrays(try encoder.encode(SceneFile(entities: records))))
    }
}

extension World {
    /// Adds entities `start ..< start + limit` of `scene` (fewer at the end), in file order, and
    /// returns how many it added. Roots of the scene become children of `parent` (or roots of
    /// the world); later slices find the parents earlier slices made through `spawned`, which
    /// holds every entity added so far (pass the same array each call). Ids follow
    /// `.keepUnique`. A scene that `needsWholeLoad` is loaded completely by the first call.
    /// Transforms aren't propagated (the next `update` does it). Can't run inside a query.
    @discardableResult
    public func instantiate(_ scene: PreparedScene, from start: Int, limit: Int, under parent: Entity? = nil,
                            spawned: inout [Entity]) throws -> Int {
        precondition(!isIterating, "instantiate(_:from:limit:) can't run inside a query")
        guard start < scene.entityCount, limit > 0 else { return 0 }
        if let data = scene.wholeFile {
            guard start == 0 else { return 0 }
            spawned = try load(data, under: parent)
            // `load` returns only the roots; the count is what matters to callers.
            return scene.entityCount
        }
        let end = min(start + limit, scene.entityCount)
        let slice = scene.records[start..<end]
        let ids = planIDs(slice.map(\.uid), policy: .keepUnique)
        var unresolvedNames: Set<String> = []
        for (record, id) in zip(slice, ids) {
            let entity = spawnEntity()
            if let id { setEntityID(id, for: entity) }
            spawned.append(entity)
            var unresolved: [String: JSONValue] = [:]
            for (name, value) in record.components {
                switch value {
                case .typed(let component): add(component, to: entity)
                case .raw(let raw): unresolved[name] = raw
                }
            }
            if !unresolved.isEmpty {
                add(UnresolvedComponents(components: unresolved), to: entity)
                unresolvedNames.formUnion(unresolved.keys)
            }
            if let p = record.parent {
                if p < spawned.count { setParent(entity, to: spawned[p]) }
            } else if let parent {
                setParent(entity, to: parent)
            }
        }
        if !unresolvedNames.isEmpty {
            print("Scene \(scene.name): unknown components \(unresolvedNames.sorted().joined(separator: ", ")) kept as UnresolvedComponents")
        }
        return end - start
    }
}
