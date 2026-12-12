// World state hashes for desync checks (Roadmap 10C): a 64-bit hash of every entity's serialized
// components, bit for bit (floats as their bit patterns), through their `Codable` encoding. Keyed
// containers combine their entries in any order (a `[String: …]` dictionary encodes in its own
// per-process order), unkeyed ones in sequence. Two worlds with the same hash are, for practical
// purposes, the same simulation state; `stateHashItems` gives one hash per entity and component,
// so two peers' lists show which ones differ.
import EngineCore

/// One entity's component in `World.stateHashItems()`: "$parent" is the parent link, and the
/// world's own state (`random`) is entity `Entity.invalid`, component "$random".
public struct StateHashItem: Hashable, Codable, Sendable {
    public var entity: Entity
    public var component: String
    public var hash: UInt64

    public init(entity: Entity, component: String, hash: UInt64) {
        self.entity = entity
        self.component = component
        self.hash = hash
    }
}

extension World {
    /// The hash of the simulation state: every live entity (handle), its parent and its components
    /// (those `includes` accepts; by default every serialized one, which leaves out derived data
    /// such as `GlobalTransform`), and `random`. Equal states give equal hashes on any machine.
    public func stateHash(includes: ((any Component.Type) -> Bool)? = nil) -> UInt64 {
        var h = StateHasher.offset
        for item in stateHashItems(includes: includes) {
            StateHasher.mix(&h, UInt64(item.entity.index) | UInt64(item.entity.generation) << 32)
            StateHasher.mix(&h, StateHasher.hash(string: item.component))
            StateHasher.mix(&h, item.hash)
        }
        return h
    }

    /// `stateHash` as a hash per entity and component, in entity then component-name order.
    public func stateHashItems(includes: ((any Component.Type) -> Bool)? = nil) -> [StateHashItem] {
        let include = includes ?? { $0.isSerialized }
        let order = storeOrder.enumerated()
            .filter { include($0.element.componentType) }
            .sorted { $0.element.componentType.componentName < $1.element.componentType.componentName }
            .map(\.element)
        var items: [StateHashItem] = [StateHashItem(entity: .invalid, component: "$random", hash: StateHasher.hash(random.state))]
        for slot in alive.indices where alive[slot] {
            let entity = Entity(index: UInt32(slot), generation: generations[slot])
            if let parent = parents[slot] {
                items.append(StateHashItem(entity: entity, component: "$parent",
                                           hash: StateHasher.hash(UInt64(parent.index) | UInt64(parent.generation) << 32)))
            }
            for store in order {
                guard let component = store.component(of: entity) else { continue }
                items.append(StateHashItem(entity: entity, component: store.componentType.componentName,
                                           hash: StateHasher.hash(of: component)))
            }
        }
        return items
    }
}

/// FNV-style mixing plus a hashing `Encoder` (no bytes are built).
public enum StateHasher {
    static let offset: UInt64 = 0xCBF2_9CE4_8422_2325

    @inline(__always)
    static func mix(_ h: inout UInt64, _ value: UInt64) {
        h = (h ^ value) &* 0x0000_0100_0000_01B3
        h ^= h >> 29
    }

    static func hash(_ value: UInt64) -> UInt64 {
        var h = offset
        mix(&h, value)
        return h
    }

    static func hash(string: String) -> UInt64 {
        var h = offset
        for byte in string.utf8 { h = (h ^ UInt64(byte)) &* 0x0000_0100_0000_01B3 }
        return h
    }

    /// The hash of `value`'s encoding (see the notes at the top of WorldStateHash.swift).
    public static func hash(of value: any Encodable) -> UInt64 {
        let node = HashNode()
        do {
            try value.encode(to: HashEncoder(node: node))
        } catch {
            return hash(string: "unencodable \(type(of: value))")
        }
        return node.finish()
    }
}

/// A value being hashed: a scalar, a keyed container (entries combined in any order) or an
/// unkeyed one (in order).
final class HashNode {
    enum Kind { case empty, scalar, keyed, unkeyed }
    var kind = Kind.empty
    var value: UInt64 = StateHasher.offset
    /// Keyed: the sum of the entries' hashes. Children: nested containers, finished last.
    var children: [(key: UInt64?, node: HashNode)] = []

    func setScalar(_ bits: UInt64, tag: UInt64) {
        kind = .scalar
        value = StateHasher.offset
        StateHasher.mix(&value, tag)
        StateHasher.mix(&value, bits)
    }

    func add(key: UInt64?, _ hash: UInt64) {
        if let key {
            kind = .keyed
            var entry = StateHasher.offset
            StateHasher.mix(&entry, key)
            StateHasher.mix(&entry, hash)
            value = value &+ entry
        } else {
            kind = .unkeyed
            StateHasher.mix(&value, hash)
        }
    }

    func finish() -> UInt64 {
        // Nested containers were added as placeholders: fold them in now, in the order they came.
        let nested = children
        children = []
        for (key, node) in nested { add(key: key, node.finish()) }
        var h = StateHasher.offset
        StateHasher.mix(&h, kind == .keyed ? 1 : kind == .unkeyed ? 2 : kind == .scalar ? 3 : 0)
        StateHasher.mix(&h, value)
        return h
    }
}

struct HashEncoder: Encoder {
    let node: HashNode
    var codingPath: [any CodingKey] = []
    var userInfo: [CodingUserInfoKey: Any] { [:] }

    func container<Key: CodingKey>(keyedBy type: Key.Type) -> KeyedEncodingContainer<Key> {
        node.kind = .keyed
        return KeyedEncodingContainer(HashKeyed<Key>(node: node))
    }

    func unkeyedContainer() -> any UnkeyedEncodingContainer {
        node.kind = .unkeyed
        return HashUnkeyed(node: node)
    }

    func singleValueContainer() -> any SingleValueEncodingContainer { HashSingle(node: node) }
}

/// Hashes one value as a child of `node` (under `key`, or in sequence).
private func hashValue(_ value: any Encodable) throws -> UInt64 {
    switch value {
    case let v as Float: return scalarHash(UInt64(v.bitPattern), 4)
    case let v as Double: return scalarHash(v.bitPattern, 5)
    case let v as Int: return scalarHash(UInt64(bitPattern: Int64(v)), 6)
    case let v as UInt32: return scalarHash(UInt64(v), 7)
    case let v as Bool: return scalarHash(v ? 1 : 0, 8)
    case let v as String: return scalarHash(StateHasher.hash(string: v), 9)
    default:
        let child = HashNode()
        try value.encode(to: HashEncoder(node: child))
        return child.finish()
    }
}

private func scalarHash(_ bits: UInt64, _ tag: UInt64) -> UInt64 {
    let node = HashNode()
    node.setScalar(bits, tag: tag)
    return node.finish()
}

private func keyHash(_ key: any CodingKey) -> UInt64 {
    key.intValue.map { UInt64(bitPattern: Int64($0)) ^ 0x5A5A } ?? StateHasher.hash(string: key.stringValue)
}

private struct HashKeyed<Key: CodingKey>: KeyedEncodingContainerProtocol {
    let node: HashNode
    var codingPath: [any CodingKey] { [] }

    mutating func encodeNil(forKey key: Key) throws { node.add(key: keyHash(key), scalarHash(0, 0)) }
    mutating func encode<T: Encodable>(_ value: T, forKey key: Key) throws { node.add(key: keyHash(key), try hashValue(value)) }
    // Optionals: absent and nil hash alike (synthesized code skips nil with encodeIfPresent).
    mutating func encodeIfPresent<T: Encodable>(_ value: T?, forKey key: Key) throws {
        if let value { try encode(value, forKey: key) }
    }

    mutating func nestedContainer<NestedKey: CodingKey>(keyedBy keyType: NestedKey.Type, forKey key: Key) -> KeyedEncodingContainer<NestedKey> {
        let child = HashNode()
        node.kind = .keyed
        node.children.append((keyHash(key), child))
        child.kind = .keyed
        return KeyedEncodingContainer(HashKeyed<NestedKey>(node: child))
    }

    mutating func nestedUnkeyedContainer(forKey key: Key) -> any UnkeyedEncodingContainer {
        let child = HashNode()
        node.kind = .keyed
        node.children.append((keyHash(key), child))
        child.kind = .unkeyed
        return HashUnkeyed(node: child)
    }

    mutating func superEncoder() -> any Encoder { superEncoder(forKey: Key(stringValue: "super")!) }

    mutating func superEncoder(forKey key: Key) -> any Encoder {
        let child = HashNode()
        node.kind = .keyed
        node.children.append((keyHash(key), child))
        return HashEncoder(node: child)
    }
}

private struct HashUnkeyed: UnkeyedEncodingContainer {
    let node: HashNode
    var codingPath: [any CodingKey] { [] }
    var count = 0

    mutating func encodeNil() throws {
        count += 1
        node.add(key: nil, scalarHash(0, 0))
    }

    mutating func encode<T: Encodable>(_ value: T) throws {
        count += 1
        node.add(key: nil, try hashValue(value))
    }

    mutating func nestedContainer<NestedKey: CodingKey>(keyedBy keyType: NestedKey.Type) -> KeyedEncodingContainer<NestedKey> {
        count += 1
        let child = HashNode()
        child.kind = .keyed
        appendNested(child)
        return KeyedEncodingContainer(HashKeyed<NestedKey>(node: child))
    }

    mutating func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer {
        count += 1
        let child = HashNode()
        child.kind = .unkeyed
        appendNested(child)
        return HashUnkeyed(node: child)
    }

    mutating func superEncoder() -> any Encoder {
        count += 1
        let child = HashNode()
        appendNested(child)
        return HashEncoder(node: child)
    }

    /// A nested container in a sequence: folded in at `finish`, so the sequence's order is kept
    /// only among nested containers. Hash every element through `encode` where order matters.
    private func appendNested(_ child: HashNode) {
        node.kind = .unkeyed
        node.children.append((nil, child))
    }
}

private struct HashSingle: SingleValueEncodingContainer {
    let node: HashNode
    var codingPath: [any CodingKey] { [] }

    mutating func encodeNil() throws { node.setScalar(0, tag: 0) }
    mutating func encode(_ value: Bool) throws { node.setScalar(value ? 1 : 0, tag: 8) }
    mutating func encode(_ value: String) throws { node.setScalar(StateHasher.hash(string: value), tag: 9) }
    mutating func encode(_ value: Double) throws { node.setScalar(value.bitPattern, tag: 5) }
    mutating func encode(_ value: Float) throws { node.setScalar(UInt64(value.bitPattern), tag: 4) }
    mutating func encode(_ value: Int) throws { node.setScalar(UInt64(bitPattern: Int64(value)), tag: 6) }
    mutating func encode(_ value: Int8) throws { node.setScalar(UInt64(bitPattern: Int64(value)), tag: 6) }
    mutating func encode(_ value: Int16) throws { node.setScalar(UInt64(bitPattern: Int64(value)), tag: 6) }
    mutating func encode(_ value: Int32) throws { node.setScalar(UInt64(bitPattern: Int64(value)), tag: 6) }
    mutating func encode(_ value: Int64) throws { node.setScalar(UInt64(bitPattern: value), tag: 6) }
    mutating func encode(_ value: UInt) throws { node.setScalar(UInt64(value), tag: 7) }
    mutating func encode(_ value: UInt8) throws { node.setScalar(UInt64(value), tag: 7) }
    mutating func encode(_ value: UInt16) throws { node.setScalar(UInt64(value), tag: 7) }
    mutating func encode(_ value: UInt32) throws { node.setScalar(UInt64(value), tag: 7) }
    mutating func encode(_ value: UInt64) throws { node.setScalar(value, tag: 7) }
    mutating func encode<T: Encodable>(_ value: T) throws {
        let hash = try hashValue(value)
        node.setScalar(hash, tag: 10)
    }
}

extension Entity {
    /// The handle with slot `index` and `generation`. Peers of a deterministic match spawn the same
    /// entities in the same order, so a handle one peer sends (a desync report's) names the same
    /// entity in another's world; elsewhere, get handles from the world.
    public static func handle(index: UInt32, generation: UInt32) -> Entity {
        Entity(index: index, generation: generation)
    }
}
