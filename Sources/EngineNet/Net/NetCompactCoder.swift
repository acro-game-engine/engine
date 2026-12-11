// Typed gameplay messages (ACRO_NEEDS item 5): a positional binary format for Codable values,
// the default encoding of `NetMessage`s.
//
// Unlike `NetBinaryEncoder` (self-describing: a tag per value, keys spelled out), nothing but the
// values is written, in the order `encode(to:)` writes them, and read back in the order
// `init(from:)` asks for them. Compiler-synthesized Codable does both in declaration order, so a
// message struct costs about what its fields do:
//
// - Bool, UInt8 and Int8: one byte; other integers LEB128 varints (signed ones zigzagged);
//   Float / Double their raw 4 / 8 bytes; String a varint length and UTF-8.
// - Optional: a presence byte (0 / 1), then the value.
// - Arrays (any unkeyed container): a varint count, then the elements.
// - Structs (keyed containers): the fields, back to back; no keys, no count.
// - Nested keyed / unkeyed containers asked for by key (`nestedContainer(keyedBy:forKey:)`,
//   which is how synthesized enums with associated values encode their case) write the key's
//   name first, so `allKeys` can tell the case.
//
// The price: a custom `init(from:)` must read the fields in the order `encode(to:)` wrote them,
// and `contains(_:)` always answers true. Types that need key lookup (decoding keys in another
// order, skipping keys, migrating old layouts) set `netEncoding` to `.keyed`, which uses the
// self-describing `NetBinaryEncoder`. Malformed input throws, never traps; nesting is limited
// to `NetCompactDecoder.maxDepth`.
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

/// Encodes `Encodable` values in the compact positional format `NetCompactDecoder` reads.
public struct NetCompactEncoder {
    public var userInfo: [CodingUserInfoKey: Any] = [:]

    public init() {}

    public func encode<T: Encodable>(_ value: T) throws -> [UInt8] {
        let root = CompactNode()
        try CompactNode.encode(value, into: root, codingPath: [], userInfo: userInfo)
        var w = ByteWriter()
        root.write(to: &w)
        return w.data
    }
}

/// Decodes what `NetCompactEncoder` wrote. Malformed input throws (`NetError.malformed` or a
/// `DecodingError`), never traps.
public struct NetCompactDecoder {
    public static let maxDepth = 64
    public var userInfo: [CodingUserInfoKey: Any] = [:]

    public init() {}

    public func decode<T: Decodable>(_ type: T.Type, from bytes: [UInt8]) throws -> T {
        let input = CompactInput(ByteReader(bytes))
        let value = try CompactDecoding.decode(T.self, input: input, codingPath: [], userInfo: userInfo)
        guard input.reader.isAtEnd else { throw NetError.malformed("trailing bytes") }
        return value
    }
}

/// `Optional`, recognized by its metatype (casting an optional *value* would unwrap it).
protocol NetCompactOptionalMarker {}
extension Optional: NetCompactOptionalMarker {}

/// `Dictionary`, written as a count and key / value pairs: its own Codable conformance uses a
/// keyed container for String and Int keys and enumerates `allKeys` to decode, which a
/// positional format can't answer.
protocol NetCompactDictionary {
    func netEncodePairs(into node: CompactNode, codingPath: [any CodingKey], userInfo: [CodingUserInfoKey: Any]) throws
    static func netDecodePairs(input: CompactInput, codingPath: [any CodingKey], userInfo: [CodingUserInfoKey: Any]) throws -> Self
}

extension Dictionary: NetCompactDictionary where Key: Codable, Value: Codable {
    func netEncodePairs(into node: CompactNode, codingPath: [any CodingKey], userInfo: [CodingUserInfoKey: Any]) throws {
        node.isArray = true
        node.count = count
        for (key, value) in self {
            try CompactNode.encode(key, into: node, codingPath: codingPath, userInfo: userInfo)
            try CompactNode.encode(value, into: node, codingPath: codingPath, userInfo: userInfo)
        }
    }

    static func netDecodePairs(input: CompactInput, codingPath: [any CodingKey], userInfo: [CodingUserInfoKey: Any]) throws -> Self {
        let count = try input.reader.varint(max: input.reader.remaining + 4096)
        var result: Self = [:]
        for _ in 0..<count {
            let key = try CompactDecoding.decode(Key.self, input: input, codingPath: codingPath, userInfo: userInfo)
            result[key] = try CompactDecoding.decode(Value.self, input: input, codingPath: codingPath, userInfo: userInfo)
        }
        return result
    }
}

// MARK: Encoding

/// One value being encoded: bytes and child values (kept as nodes so a container can be filled
/// after later siblings were added, and arrays can be prefixed with their count).
final class CompactNode {
    enum Part {
        case bytes([UInt8])
        case node(CompactNode)
    }
    var parts: [Part] = []
    var pending = ByteWriter()
    /// An unkeyed container: written as a count, then the elements.
    var isArray = false
    var count = 0

    func appendNode(_ node: CompactNode) {
        if !pending.data.isEmpty {
            parts.append(.bytes(pending.data))
            pending.data = []
        }
        parts.append(.node(node))
    }

    func write(to w: inout ByteWriter) {
        if isArray { w.varint(count) }
        for part in parts {
            switch part {
            case .bytes(let b): w.bytes(b)
            case .node(let n): n.write(to: &w)
            }
        }
        w.bytes(pending.data)
    }

    /// Writes `value` at the end of `node`: primitives as bytes, anything else as a child node
    /// filled by its own `encode(to:)`.
    static func encode<T: Encodable>(_ value: T, into node: CompactNode, codingPath: [any CodingKey],
                                     userInfo: [CodingUserInfoKey: Any]) throws {
        // (Optionals first: casting `Int?.some(1)` `as Int` would unwrap it and lose the presence byte.)
        let optional = T.self is NetCompactOptionalMarker.Type
        if !optional, writePrimitive(value, &node.pending) { return }
        let child = CompactNode()
        node.appendNode(child)
        if let dictionary = value as? NetCompactDictionary {
            try dictionary.netEncodePairs(into: child, codingPath: codingPath, userInfo: userInfo)
            return
        }
        try value.encode(to: CompactEncoder(node: child, codingPath: codingPath, userInfo: userInfo, optional: optional))
    }

    static func writePrimitive<T>(_ value: T, _ w: inout ByteWriter) -> Bool {
        switch value {
        case let v as Bool: w.u8(v ? 1 : 0)
        case let v as String: w.string(v)
        case let v as Float: w.f32(v)
        case let v as Double: w.f64(v)
        case let v as Int: w.varint64(zigzagEncode(Int64(v)))
        case let v as Int8: w.u8(UInt8(bitPattern: v))
        case let v as Int16: w.varint64(zigzagEncode(Int64(v)))
        case let v as Int32: w.varint64(zigzagEncode(Int64(v)))
        case let v as Int64: w.varint64(zigzagEncode(v))
        case let v as UInt: w.varint64(UInt64(v))
        case let v as UInt8: w.u8(v)
        case let v as UInt16: w.varint64(UInt64(v))
        case let v as UInt32: w.varint64(UInt64(v))
        case let v as UInt64: w.varint64(v)
        default: return false
        }
        return true
    }
}

private struct CompactEncoder: Encoder {
    let node: CompactNode
    var codingPath: [any CodingKey]
    let userInfo: [CodingUserInfoKey: Any]
    /// This node holds an `Optional`: its single value container writes the presence byte.
    var optional = false

    func container<Key: CodingKey>(keyedBy type: Key.Type) -> KeyedEncodingContainer<Key> {
        KeyedEncodingContainer(Keyed<Key>(node: node, codingPath: codingPath, userInfo: userInfo))
    }

    func unkeyedContainer() -> any UnkeyedEncodingContainer {
        node.isArray = true
        return Unkeyed(node: node, codingPath: codingPath, userInfo: userInfo)
    }

    func singleValueContainer() -> any SingleValueEncodingContainer {
        Single(node: node, codingPath: codingPath, userInfo: userInfo, optional: optional)
    }

    struct Keyed<Key: CodingKey>: KeyedEncodingContainerProtocol {
        let node: CompactNode
        var codingPath: [any CodingKey]
        let userInfo: [CodingUserInfoKey: Any]

        mutating func encodeNil(forKey key: Key) throws { node.pending.u8(0) }
        mutating func encode<T: Encodable>(_ value: T, forKey key: Key) throws {
            try CompactNode.encode(value, into: node, codingPath: codingPath + [key], userInfo: userInfo)
        }
        private func present<T: Encodable>(_ value: T?, _ key: Key) throws {
            guard let value else {
                node.pending.u8(0)
                return
            }
            node.pending.u8(1)
            try CompactNode.encode(value, into: node, codingPath: codingPath + [key], userInfo: userInfo)
        }
        // Every overload: the defaults skip nil, which a positional format can't.
        mutating func encodeIfPresent(_ value: Bool?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: String?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Double?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Float?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Int?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Int8?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Int16?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Int32?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: Int64?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: UInt?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: UInt8?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: UInt16?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: UInt32?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent(_ value: UInt64?, forKey key: Key) throws { try present(value, key) }
        mutating func encodeIfPresent<T: Encodable>(_ value: T?, forKey key: Key) throws { try present(value, key) }

        private func named(_ key: Key) -> CompactNode {
            node.pending.string(key.stringValue)
            let child = CompactNode()
            node.appendNode(child)
            return child
        }
        mutating func nestedContainer<NestedKey: CodingKey>(keyedBy keyType: NestedKey.Type, forKey key: Key) -> KeyedEncodingContainer<NestedKey> {
            CompactEncoder(node: named(key), codingPath: codingPath + [key], userInfo: userInfo).container(keyedBy: keyType)
        }
        mutating func nestedUnkeyedContainer(forKey key: Key) -> any UnkeyedEncodingContainer {
            CompactEncoder(node: named(key), codingPath: codingPath + [key], userInfo: userInfo).unkeyedContainer()
        }
        mutating func superEncoder() -> any Encoder { CompactEncoder(node: child(), codingPath: codingPath, userInfo: userInfo) }
        mutating func superEncoder(forKey key: Key) -> any Encoder { CompactEncoder(node: child(), codingPath: codingPath + [key], userInfo: userInfo) }
        private func child() -> CompactNode {
            let child = CompactNode()
            node.appendNode(child)
            return child
        }
    }

    struct Unkeyed: UnkeyedEncodingContainer {
        let node: CompactNode
        var codingPath: [any CodingKey]
        let userInfo: [CodingUserInfoKey: Any]
        var count: Int { node.count }

        private func child() -> CompactNode {
            node.count += 1
            let child = CompactNode()
            node.appendNode(child)
            return child
        }
        mutating func encodeNil() throws {
            node.count += 1
            node.pending.u8(0)
        }
        mutating func encode<T: Encodable>(_ value: T) throws {
            node.count += 1
            try CompactNode.encode(value, into: node, codingPath: codingPath, userInfo: userInfo)
        }
        mutating func nestedContainer<NestedKey: CodingKey>(keyedBy keyType: NestedKey.Type) -> KeyedEncodingContainer<NestedKey> {
            CompactEncoder(node: child(), codingPath: codingPath, userInfo: userInfo).container(keyedBy: keyType)
        }
        mutating func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer {
            CompactEncoder(node: child(), codingPath: codingPath, userInfo: userInfo).unkeyedContainer()
        }
        mutating func superEncoder() -> any Encoder { CompactEncoder(node: child(), codingPath: codingPath, userInfo: userInfo) }
    }

    struct Single: SingleValueEncodingContainer {
        let node: CompactNode
        var codingPath: [any CodingKey]
        let userInfo: [CodingUserInfoKey: Any]
        let optional: Bool
        mutating func encodeNil() throws { node.pending.u8(0) }
        mutating func encode<T: Encodable>(_ value: T) throws {
            if optional { node.pending.u8(1) }
            try CompactNode.encode(value, into: node, codingPath: codingPath, userInfo: userInfo)
        }
    }
}

// MARK: Decoding

final class CompactInput {
    var reader: ByteReader
    var depth = 0
    /// Set by a non-throwing read that found garbage (`decodeNil` of an Optional).
    var failure: String?
    init(_ reader: ByteReader) { self.reader = reader }

    /// Reads a presence byte (0: absent, 1: present).
    func presence() throws -> Bool {
        switch try reader.u8() {
        case 0: return false
        case 1: return true
        default: throw NetError.malformed("presence byte")
        }
    }

    /// `decodeNil` without a throw: a 0 is consumed (nil), a 1 consumed (a value follows),
    /// anything else left alone.
    func peekNil() -> Bool {
        guard reader.offset < reader.data.count else { return false }
        switch reader.data[reader.offset] {
        case 0:
            reader.offset += 1
            return true
        case 1:
            reader.offset += 1
            return false
        default: return false
        }
    }
}

enum CompactDecoding {
    static func decode<T: Decodable>(_ type: T.Type, input: CompactInput, codingPath: [any CodingKey],
                                     userInfo: [CodingUserInfoKey: Any]) throws -> T {
        var r = input.reader
        defer { input.reader = r }
        switch type {
        case is Bool.Type:
            switch try r.u8() {
            case 0: return false as! T
            case 1: return true as! T
            default: throw NetError.malformed("bool")
            }
        case is String.Type: return try r.string(maxLength: 1 << 20) as! T
        case is Float.Type: return try r.f32() as! T
        case is Double.Type: return try r.f64() as! T
        case is Int.Type: return try signed(&r, Int.self) as! T
        case is Int8.Type: return Int8(bitPattern: try r.u8()) as! T
        case is Int16.Type: return try signed(&r, Int16.self) as! T
        case is Int32.Type: return try signed(&r, Int32.self) as! T
        case is Int64.Type: return try signed(&r, Int64.self) as! T
        case is UInt.Type: return try unsigned(&r, UInt.self) as! T
        case is UInt8.Type: return try r.u8() as! T
        case is UInt16.Type: return try unsigned(&r, UInt16.self) as! T
        case is UInt32.Type: return try unsigned(&r, UInt32.self) as! T
        case is UInt64.Type: return try r.varint64() as! T
        default:
            input.reader = r
            guard input.depth < NetCompactDecoder.maxDepth else { throw NetError.malformed("nesting") }
            input.depth += 1
            defer { input.depth -= 1 }
            if let dictionary = T.self as? NetCompactDictionary.Type {
                let value = try dictionary.netDecodePairs(input: input, codingPath: codingPath, userInfo: userInfo) as! T
                r = input.reader
                return value
            }
            let optional = T.self is NetCompactOptionalMarker.Type
            let value = try T(from: CompactDecoder(input: input, codingPath: codingPath, userInfo: userInfo, optional: optional))
            if let failure = input.failure { throw NetError.malformed(failure) }
            r = input.reader
            return value
        }
    }

    static func signed<I: FixedWidthInteger>(_ r: inout ByteReader, _: I.Type) throws -> I {
        guard let v = I(exactly: zigzagDecode(try r.varint64())) else { throw NetError.malformed("integer out of range") }
        return v
    }

    static func unsigned<I: FixedWidthInteger>(_ r: inout ByteReader, _: I.Type) throws -> I {
        guard let v = I(exactly: try r.varint64()) else { throw NetError.malformed("integer out of range") }
        return v
    }
}

private struct CompactDecoder: Decoder {
    let input: CompactInput
    var codingPath: [any CodingKey]
    let userInfo: [CodingUserInfoKey: Any]
    var optional = false

    func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
        KeyedDecodingContainer(Keyed<Key>(input: input, codingPath: codingPath, userInfo: userInfo))
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        // Every element is at least a byte, except empty values (bounded to keep loops short).
        let count = try input.reader.varint(max: input.reader.remaining + 4096)
        return Unkeyed(input: input, codingPath: codingPath, userInfo: userInfo, count: count)
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer { self }

    struct Keyed<Key: CodingKey>: KeyedDecodingContainerProtocol {
        let input: CompactInput
        var codingPath: [any CodingKey]
        let userInfo: [CodingUserInfoKey: Any]

        /// Only known where a name was written (a nested container asked for by key, as
        /// synthesized enums do): that name.
        var allKeys: [Key] {
            var r = input.reader
            guard let name = try? r.string(maxLength: 1024), let key = Key(stringValue: name) else { return [] }
            return [key]
        }
        func contains(_ key: Key) -> Bool { true }

        func decodeNil(forKey key: Key) throws -> Bool { input.peekNil() }
        func decode<T: Decodable>(_ type: T.Type, forKey key: Key) throws -> T {
            try CompactDecoding.decode(type, input: input, codingPath: codingPath + [key], userInfo: userInfo)
        }
        private func present<T: Decodable>(_ type: T.Type, _ key: Key) throws -> T? {
            guard try input.presence() else { return nil }
            return try decode(type, forKey: key)
        }
        func decodeIfPresent(_ type: Bool.Type, forKey key: Key) throws -> Bool? { try present(type, key) }
        func decodeIfPresent(_ type: String.Type, forKey key: Key) throws -> String? { try present(type, key) }
        func decodeIfPresent(_ type: Double.Type, forKey key: Key) throws -> Double? { try present(type, key) }
        func decodeIfPresent(_ type: Float.Type, forKey key: Key) throws -> Float? { try present(type, key) }
        func decodeIfPresent(_ type: Int.Type, forKey key: Key) throws -> Int? { try present(type, key) }
        func decodeIfPresent(_ type: Int8.Type, forKey key: Key) throws -> Int8? { try present(type, key) }
        func decodeIfPresent(_ type: Int16.Type, forKey key: Key) throws -> Int16? { try present(type, key) }
        func decodeIfPresent(_ type: Int32.Type, forKey key: Key) throws -> Int32? { try present(type, key) }
        func decodeIfPresent(_ type: Int64.Type, forKey key: Key) throws -> Int64? { try present(type, key) }
        func decodeIfPresent(_ type: UInt.Type, forKey key: Key) throws -> UInt? { try present(type, key) }
        func decodeIfPresent(_ type: UInt8.Type, forKey key: Key) throws -> UInt8? { try present(type, key) }
        func decodeIfPresent(_ type: UInt16.Type, forKey key: Key) throws -> UInt16? { try present(type, key) }
        func decodeIfPresent(_ type: UInt32.Type, forKey key: Key) throws -> UInt32? { try present(type, key) }
        func decodeIfPresent(_ type: UInt64.Type, forKey key: Key) throws -> UInt64? { try present(type, key) }
        func decodeIfPresent<T: Decodable>(_ type: T.Type, forKey key: Key) throws -> T? { try present(type, key) }

        private func named(_ key: Key) throws -> CompactDecoder {
            let name = try input.reader.string(maxLength: 1024)
            guard name == key.stringValue else { throw NetError.malformed("expected '\(key.stringValue)', found '\(name)'") }
            guard input.depth < NetCompactDecoder.maxDepth else { throw NetError.malformed("nesting") }
            return CompactDecoder(input: input, codingPath: codingPath + [key], userInfo: userInfo)
        }
        func nestedContainer<NestedKey: CodingKey>(keyedBy type: NestedKey.Type, forKey key: Key) throws -> KeyedDecodingContainer<NestedKey> {
            try named(key).container(keyedBy: type)
        }
        func nestedUnkeyedContainer(forKey key: Key) throws -> any UnkeyedDecodingContainer {
            try named(key).unkeyedContainer()
        }
        func superDecoder() throws -> any Decoder { CompactDecoder(input: input, codingPath: codingPath, userInfo: userInfo) }
        func superDecoder(forKey key: Key) throws -> any Decoder { CompactDecoder(input: input, codingPath: codingPath + [key], userInfo: userInfo) }
    }

    struct Unkeyed: UnkeyedDecodingContainer {
        let input: CompactInput
        var codingPath: [any CodingKey]
        let userInfo: [CodingUserInfoKey: Any]
        let total: Int
        var currentIndex = 0
        var count: Int? { total }
        var isAtEnd: Bool { currentIndex >= total }

        init(input: CompactInput, codingPath: [any CodingKey], userInfo: [CodingUserInfoKey: Any], count: Int) {
            self.input = input
            self.codingPath = codingPath
            self.userInfo = userInfo
            total = count
        }

        private mutating func advance() throws {
            guard !isAtEnd else {
                throw DecodingError.valueNotFound(Any.self, .init(codingPath: codingPath, debugDescription: "unkeyed container is at its end"))
            }
            currentIndex += 1
        }
        mutating func decodeNil() throws -> Bool {
            guard !isAtEnd else { return false }
            let isNil = input.peekNil()
            if isNil { currentIndex += 1 }
            return isNil
        }
        mutating func decode<T: Decodable>(_ type: T.Type) throws -> T {
            try advance()
            return try CompactDecoding.decode(type, input: input, codingPath: codingPath, userInfo: userInfo)
        }
        mutating func nestedContainer<NestedKey: CodingKey>(keyedBy type: NestedKey.Type) throws -> KeyedDecodingContainer<NestedKey> {
            try advance()
            return try CompactDecoder(input: input, codingPath: codingPath, userInfo: userInfo).container(keyedBy: type)
        }
        mutating func nestedUnkeyedContainer() throws -> any UnkeyedDecodingContainer {
            try advance()
            return try CompactDecoder(input: input, codingPath: codingPath, userInfo: userInfo).unkeyedContainer()
        }
        mutating func superDecoder() throws -> any Decoder {
            try advance()
            return CompactDecoder(input: input, codingPath: codingPath, userInfo: userInfo)
        }
    }
}

extension CompactDecoder: SingleValueDecodingContainer {
    func decodeNil() -> Bool {
        guard optional else { return false }
        // An Optional's presence byte; anything but 0 / 1 is malformed (reported by the
        // caller of `T(from:)`, since this can't throw).
        guard let byte = try? input.reader.u8(), byte <= 1 else {
            input.failure = "presence byte"
            return true
        }
        return byte == 0
    }
    func decode<T: Decodable>(_ type: T.Type) throws -> T {
        try CompactDecoding.decode(type, input: input, codingPath: codingPath, userInfo: userInfo)
    }
}
