// The networking marker component. It lives with the scene code because `ComponentRegistry`
// registers it up front (so scenes can name it before networking runs); replication itself
// is in Net/.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// Marks an entity for replication and names the components sent (by `componentName`).
/// Transforms replicate as local transforms; the parent link is always sent (see Net/Replication.swift).
public struct Replicated: Component, Equatable, Sendable {
    public static let componentName = "Replicated"
    public var components: [String]
    /// How often it is sent relative to others when a snapshot can't carry every change (see
    /// `NetServer.bandwidthLimit`): it gains this much priority per snapshot it waits.
    public var priority: Float
    /// Quantized (about 14 bytes) or exact (41 bytes; for entities a client predicts).
    public var transform: NetTransformEncoding
    /// Interest management (`NetServer.relevance`, docs/Networking.md "Interest management"):
    /// how far from a client's viewpoint this entity is sent (meters); nil uses the server's
    /// radius (100 m by default). Bigger for large bosses, siege objects, landmarks.
    public var relevanceRadius: Float?
    /// Sent to every client wherever it is (zone-wide objects, world bosses, weather).
    public var alwaysRelevant: Bool

    public init(components: [String] = [Transform.componentName], priority: Float = 1, transform: NetTransformEncoding = .quantized,
                relevanceRadius: Float? = nil, alwaysRelevant: Bool = false) {
        self.components = components
        self.priority = priority
        self.transform = transform
        self.relevanceRadius = relevanceRadius
        self.alwaysRelevant = alwaysRelevant
    }

    private enum CodingKeys: String, CodingKey { case components, priority, transform, relevanceRadius, alwaysRelevant }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        components = try c.decode([String].self, forKey: .components)
        priority = try c.decodeIfPresent(Float.self, forKey: .priority) ?? 1
        transform = try c.decodeIfPresent(NetTransformEncoding.self, forKey: .transform) ?? .quantized
        relevanceRadius = try c.decodeIfPresent(Float.self, forKey: .relevanceRadius)
        alwaysRelevant = try c.decodeIfPresent(Bool.self, forKey: .alwaysRelevant) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(components, forKey: .components)
        try c.encode(priority, forKey: .priority)
        try c.encode(transform, forKey: .transform)
        // Only when set, so scene files without interest management stay as they were.
        try c.encodeIfPresent(relevanceRadius, forKey: .relevanceRadius)
        if alwaysRelevant { try c.encode(alwaysRelevant, forKey: .alwaysRelevant) }
    }
}

/// How a replicated entity's `Transform` is sent.
public enum NetTransformEncoding: String, Codable, Sendable {
    /// Position in 1/1024 m steps (zigzag varints), rotation as smallest-three in 32 bits
    /// (within 0.2 degrees), scale omitted when one: 12-14 bytes for an unscaled entity within
    /// 500 m of the origin, and a delta of the changed fields against the client's baseline in
    /// snapshots (2-8 bytes for something moving and turning).
    case quantized
    /// 41 bytes, bit-exact (what client-side prediction reconciles from).
    case exact
}

/// Who a replicated component is meant for. `NetServer` sends `.owner` components only to the
/// client that owns the entity (its player entity, `NetServer.players`, or `NetServer.owners`);
/// every other client gets the entity without them (the public subset, e.g. `VisibleStats`).
public enum ReplicationAudience: String, Codable, Sendable {
    /// Any client may see it (health bars, nameplates).
    case everyone
    /// Only the owning client should receive it (a player's full stat sheet and modifiers).
    case owner
}

/// A component type that says who it is for when replicated (see `ReplicationAudience`).
/// Types that don't conform are for everyone.
public protocol ReplicationScoped: Component {
    static var replicationAudience: ReplicationAudience { get }
}

extension Replicated {
    /// The audience of the component registered as `name` (`.everyone` unless its type is
    /// `ReplicationScoped`).
    @MainActor
    public static func audience(ofComponent name: String) -> ReplicationAudience {
        (ComponentRegistry.type(named: name) as? any ReplicationScoped.Type)?.replicationAudience ?? .everyone
    }
}
