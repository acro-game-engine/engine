/// What a system reads and writes, so the staged scheduler can run systems that don't conflict
/// at the same time (`World.addSystem(_:stage:access:before:after:_:)`, Roadmap 7A).
///
/// ```swift
/// world.addSystem("spin", access: SystemAccess(reads: [.component(Spin.self)], writes: [.component(Transform.self)])) { world in
///     world.queryMutating(Transform.self, Spin.self) { _, transform, spin in … }
/// }
/// ```
///
/// Two systems conflict when one writes something the other reads or writes. Within a stage the
/// scheduler puts each declared system in the first *level* after every earlier system it
/// conflicts with; a level's systems run in parallel on the world's `jobs`, and levels run in
/// order, so systems that conflict keep their registration order. A system without a
/// declaration conflicts with everything: it runs alone, where it was registered, as before.
///
/// A declaration is a promise. The system must touch only what it lists, through the world's
/// component API (`get`, `has`, `query`, `queryMutating`, `modify`, `add` of a component the
/// entity has), plus its own captured state. While a level has more than one system:
/// - Structural changes (`despawn`, `remove`, `add` of a new component, `afterQueries`) are
///   deferred to the end of the level and applied in the systems' registration order, so the
///   system doesn't see them itself until then.
/// - `spawn`, `setParent`, creating an `EntityID` (`ensureID` of an entity without one) and
///   anything else that changes the entity table stop the program (precondition): leave such
///   systems undeclared.
/// - Shared state outside components (a gameplay state object, the unit grid, an event log, a
///   random generator) must be listed as a named resource (`.named("mobs")`), written by at most
///   one system of a level at a time.
///
/// Declared systems give the same results for any thread count: a level's systems don't
/// conflict, so any interleaving matches running them in registration order.
public struct SystemAccess: Sendable, Hashable, CustomStringConvertible {
    /// What the system reads (and doesn't write).
    public var reads: Set<SystemResource>
    /// What the system writes (and may read).
    public var writes: Set<SystemResource>

    public init(reads: Set<SystemResource> = [], writes: Set<SystemResource> = []) {
        self.reads = reads.subtracting(writes)
        self.writes = writes
    }

    /// Reads `reads` and writes `writes` (component types only).
    public static func components(reads: [any Component.Type] = [], writes: [any Component.Type] = []) -> SystemAccess {
        SystemAccess(reads: Set(reads.map { SystemResource.component($0) }), writes: Set(writes.map { SystemResource.component($0) }))
    }

    /// Whether running the two systems at once could change what either sees.
    public func conflicts(with other: SystemAccess) -> Bool {
        !writes.isDisjoint(with: other.writes) || !writes.isDisjoint(with: other.reads) || !reads.isDisjoint(with: other.writes)
    }

    public var description: String {
        let r = reads.map(\.description).sorted(), w = writes.map(\.description).sorted()
        return "reads [\(r.joined(separator: ", "))] writes [\(w.joined(separator: ", "))]"
    }
}

/// Something a system reads or writes: a component type, or named state outside components.
// @unchecked: a metatype is immutable; `any Component.Type` just isn't declared Sendable.
public struct SystemResource: @unchecked Sendable, Hashable, CustomStringConvertible {
    private enum Key: Hashable, Sendable {
        case component(ObjectIdentifier)
        case named(String)
    }

    private let key: Key
    /// The component type, for `.component` (the scheduler creates its store before a level runs).
    public let componentType: (any Component.Type)?
    /// The component's name, or the resource's.
    public let description: String

    /// Entities' `C` components.
    public static func component<C: Component>(_ type: C.Type) -> SystemResource {
        SystemResource(key: .component(ObjectIdentifier(type)), componentType: type, description: type.componentName)
    }

    /// Entities' components of `type`.
    public static func component(_ type: any Component.Type) -> SystemResource {
        SystemResource(key: .component(ObjectIdentifier(type)), componentType: type, description: type.componentName)
    }

    /// State outside components, by name: a gameplay state object ("mobs", "quests"), a service, a log.
    public static func named(_ name: String) -> SystemResource {
        SystemResource(key: .named(name), componentType: nil, description: name)
    }

    /// The transform hierarchy as `worldMatrix(of:)`, `parent(of:)` and `children(of:)` read it.
    /// Systems may read it (it doesn't change during a level); nothing declared may write it.
    public static let hierarchy = SystemResource.named("hierarchy")

    public static func == (a: SystemResource, b: SystemResource) -> Bool { a.key == b.key }
    public func hash(into hasher: inout Hasher) { hasher.combine(key) }
}
