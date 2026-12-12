#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// The networked gameplay services as one bundle per side, so hosts don't wire six servers by
// hand. A dedicated server (`DedicatedServer`, the exported `GameServer`), editor network play
// and every client host (`GameRunner --connect`, `NetPlayerGame`, editor clients) make one:
//
// - `NetGameplayServer(messages:world:stores:configuration:)` makes the authoritative servers
//   the configuration asks for (all by default: `NetAbilityServer`, `NetTargetServer`,
//   `NetInventoryServer`, `NetLootServer`, `NetVendorServer`, `NetQuestServer`, the item ones
//   chained to the inventory server so replies find the bags already updated), puts the stores
//   on the world, and tells each client which entity is its player (`NetPlayerAssignment`, from
//   `messages.players`). Call `update()` once per tick after `messages.update`.
// - `NetGameplayClient(messages:world:configuration:)` makes the matching clients, learns its
//   player from `NetPlayerAssignment` (the entity appears once a snapshot brings it) and points
//   every client at it. Call `update()` once per frame after `messages.update`.
//
// Handlers are registered on `messages`, so a module's own handlers (its `netMessages` hook)
// stay next to them; a message type registered twice keeps the last handler.

/// Which gameplay services a `NetGameplayServer` / `NetGameplayClient` runs.
public struct NetGameplayServices: OptionSet, Sendable, Hashable, Codable {
    public let rawValue: UInt16
    public init(rawValue: UInt16) { self.rawValue = rawValue }

    public static let abilities = NetGameplayServices(rawValue: 1 << 0)
    public static let targeting = NetGameplayServices(rawValue: 1 << 1)
    public static let inventory = NetGameplayServices(rawValue: 1 << 2)
    public static let loot = NetGameplayServices(rawValue: 1 << 3)
    public static let vendors = NetGameplayServices(rawValue: 1 << 4)
    public static let quests = NetGameplayServices(rawValue: 1 << 5)
    /// Chat, friends, groups, guilds, channels, mail (ACRO_NEEDS 18).
    public static let social = NetGameplayServices(rawValue: 1 << 6)
    /// The world's clock: the server's `TimeOfDay` sent to every client (ACRO_NEEDS 23, TimeOfDayNet.swift).
    public static let timeOfDay = NetGameplayServices(rawValue: 1 << 7)
    /// Each zone's weather: the server's schedule and GM overrides sent to every client (ACRO_NEEDS 25, WeatherNet.swift).
    public static let weather = NetGameplayServices(rawValue: 1 << 8)
    /// Server-authoritative shots with client prediction and lag-compensated hitscan (Roadmap 6B, WeaponNet.swift).
    public static let weapons = NetGameplayServices(rawValue: 1 << 9)
    public static let all: NetGameplayServices = [.abilities, .targeting, .inventory, .loot, .vendors, .quests, .social, .timeOfDay, .weather, .weapons]

    /// The services by name ("abilities", "targeting", "inventory", "loot", "vendors", "quests", "social").
    public static let names: [(String, NetGameplayServices)] = [
        ("abilities", .abilities), ("targeting", .targeting), ("inventory", .inventory), ("loot", .loot), ("vendors", .vendors), ("quests", .quests),
        ("social", .social), ("timeOfDay", .timeOfDay), ("weather", .weather), ("weapons", .weapons),
    ]

    /// The names of the services in this set.
    public var serviceNames: [String] { Self.names.filter { contains($0.1) }.map(\.0) }
}

/// Server → one client: the entity that is its player (`NetServerMessages.players`), or none.
/// `NetGameplayServer` sends it when a client is verified and whenever the entity changes.
public struct NetPlayerAssignment: NetMessage, Equatable {
    public var entity: EntityID?
    public init(entity: EntityID?) { self.entity = entity }
}

/// Where a `NetGameplayServer` keeps inventories and quest records. Nil leaves the world's store
/// as it is (`world.items.store`, `world.quests.store`; nil there too: memory only).
@MainActor
public struct NetGameplayStores {
    public var inventory: (any InventoryStore)?
    public var quests: (any QuestStore)?
    /// Mail, guild banks, guilds, friends, channels (nil: the inventory store when it is a
    /// `SocialStore`, so mail and bank items move in one transaction, else memory).
    public var social: (any SocialStore)?

    public init(inventory: (any InventoryStore)? = nil, quests: (any QuestStore)? = nil, social: (any SocialStore)? = nil) {
        self.inventory = inventory
        self.quests = quests
        self.social = social
    }

    /// Fresh in-memory stores (a server without persistence, editor network play, tests): one
    /// `MemoryGameStore` for all of them, with transactions.
    public static func memory() -> NetGameplayStores {
        let store = MemoryGameStore()
        return NetGameplayStores(inventory: store, quests: store, social: store)
    }

    /// Stores in save game slots `<slot>.inventories` and `<slot>.quests` of `saves` (a dedicated
    /// server's `--save-slot`, under its user data folder). Throws for a damaged slot.
    public static func saveGames(_ saves: SaveGames, slot: String) throws -> NetGameplayStores {
        NetGameplayStores(inventory: try SaveGameInventoryStore(saves: saves, slot: "\(slot).inventories"),
                          quests: try SaveGameQuestStore(saves: saves, slot: "\(slot).quests"),
                          social: try SaveGameSocialStore(saves: saves, slot: "\(slot).social"))
    }
}

/// Per-client message rate limits of each service (the servers' own defaults).
public struct NetGameplayRateLimits: Sendable, Equatable {
    public var abilities = NetRateLimit(perSecond: 10, burst: 20)
    public var targeting = NetRateLimit(perSecond: 10, burst: 20)
    public var inventory = NetRateLimit(perSecond: 20, burst: 40)
    public var loot = NetRateLimit(perSecond: 20, burst: 40)
    public var vendors = NetRateLimit(perSecond: 20, burst: 40)
    public var quests = NetRateLimit(perSecond: 10, burst: 20)
    /// Network requests per second (chat has the hub's own limit on top: `SocialSettings.chatPerSecond`).
    public var social = NetRateLimit(perSecond: 10, burst: 20)
    /// Shots and reloads (an automatic weapon sends one request per shot).
    public var weapons = NetRateLimit(perSecond: 40, burst: 60)
    public init() {}

    /// No limits (tests, editor network play).
    public static var unlimited: NetGameplayRateLimits {
        var limits = NetGameplayRateLimits()
        limits.abilities = .unlimited
        limits.targeting = .unlimited
        limits.inventory = .unlimited
        limits.loot = .unlimited
        limits.vendors = .unlimited
        limits.quests = .unlimited
        limits.social = .unlimited
        limits.weapons = .unlimited
        return limits
    }
}

// MARK: Server

/// The authoritative gameplay servers of one world, made and updated together.
@MainActor
public final class NetGameplayServer {
    /// What a host makes (a game module changes it with `GameModule.netGameplay`, ABI 1.7).
    public struct Configuration {
        /// The services to run; empty: the host makes no `NetGameplayServer` at all.
        public var services = NetGameplayServices.all
        public var rateLimits = NetGameplayRateLimits()
        /// Stores to use instead of the host's defaults (nil: the host's; a dedicated server's
        /// are save game slots under `--save-slot`, else memory).
        public var inventoryStore: (any InventoryStore)?
        public var questStore: (any QuestStore)?
        public var socialStore: (any SocialStore)?
        /// The social bus to join (another server's hub on it owns the social state: several zone
        /// servers in one process now, across processes with item 16). Nil: this server makes its
        /// own hub on an in-process bus.
        public var socialBus: (any SocialBus)?
        /// This server's address on the social bus.
        public var socialNode = "zone"
        public var socialSettings = SocialSettings()
        /// Give each player entity (a dedicated server's `--avatars` characters) the components
        /// the services need when it lacks them: `Inventory` (owner from the connection),
        /// `Attributes`, `Caster`, `Target` and `Health` (team "players").
        public var preparesPlayers = true
        /// The starting kit of a new player (no stored inventory), as `preparePlayer` adds it.
        public var playerInventory = Inventory(backpackSize: 16, bagSlotCount: 0)
        public var playerHealth = Health(max: 100, team: "players")
        /// Runs after the servers exist (hook their `onResult`s, tweak settings).
        public var didCreate: (@MainActor (NetGameplayServer) -> Void)?

        public init() {}
    }

    public let messages: NetServerMessages
    public let world: World
    public let configuration: Configuration
    public let abilities: NetAbilityServer?
    public let targets: NetTargetServer?
    public let inventory: NetInventoryServer?
    public let loot: NetLootServer?
    public let vendors: NetVendorServer?
    public let quests: NetQuestServer?
    public let social: NetSocialServer?
    /// Sends the world's clock (nil without the `.timeOfDay` service).
    public let timeOfDay: NetTimeOfDayServer?
    /// Sends each zone's weather (nil without the `.weather` service).
    public let weather: NetWeatherServer?
    /// Resolves shots with lag compensation (nil without the `.weapons` service).
    public let weapons: NetWeaponServer?
    /// The social hub this server made (nil when it joined another's bus, or runs no social service).
    public var socialHub: SocialHub? { social == nil ? nil : world.social.hub }
    /// The services running.
    public var services: NetGameplayServices { configuration.services }

    private var assigned: [NetClientID: EntityID?] = [:]
    /// Clients whose player assignment isn't sent while they are in here: a player being handed
    /// to another zone server (ACRO_NEEDS 16) keeps the assignment it has until it switches.
    public var heldAssignments: Set<NetClientID> = []

    /// Makes the configured servers on `messages` for `world` and puts `stores` on the world
    /// (the configuration's stores win over `stores`; nil keeps the world's).
    public init(messages: NetServerMessages, world: World, stores: NetGameplayStores = NetGameplayStores(),
                configuration: Configuration = Configuration()) {
        self.messages = messages
        self.world = world
        self.configuration = configuration
        GameplayComponents.register()
        let services = configuration.services
        let limits = configuration.rateLimits
        if let store = configuration.inventoryStore ?? stores.inventory { world.items.store = store }
        if let store = configuration.questStore ?? stores.quests { world.quests.store = store }
        abilities = services.contains(.abilities) ? NetAbilityServer(messages: messages, world: world, rateLimit: limits.abilities) : nil
        targets = services.contains(.targeting) ? NetTargetServer(messages: messages, world: world, rateLimit: limits.targeting) : nil
        let inventory = services.contains(.inventory) ? NetInventoryServer(messages: messages, world: world, rateLimit: limits.inventory) : nil
        self.inventory = inventory
        loot = services.contains(.loot) ? NetLootServer(messages: messages, world: world, inventory: inventory, rateLimit: limits.loot) : nil
        vendors = services.contains(.vendors) ? NetVendorServer(messages: messages, world: world, inventory: inventory, rateLimit: limits.vendors) : nil
        quests = services.contains(.quests) ? NetQuestServer(messages: messages, world: world, inventory: inventory, rateLimit: limits.quests) : nil
        if services.contains(.social) {
            let node = world.social
            node.settings = configuration.socialSettings
            if let store = configuration.socialStore ?? stores.social { node.store = store }
            if let bus = configuration.socialBus {
                node.connect(bus: bus, id: configuration.socialNode)
            } else {
                let hub = node.startLocalHub(id: configuration.socialNode)
                hub.understands = Self.languageRule(world)
            }
            let server = NetSocialServer(messages: messages, world: world, inventory: inventory, rateLimit: limits.social)
            // A connect token from the account service names the character.
            server.characterName = { [unowned messages] client in
                messages.server.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData)?.characterName }
            }
            social = server
        } else {
            social = nil
        }
        timeOfDay = services.contains(.timeOfDay) ? NetTimeOfDayServer(messages: messages, world: world) : nil
        weather = services.contains(.weather) ? NetWeatherServer(messages: messages, world: world) : nil
        weapons = services.contains(.weapons) ? NetWeaponServer(messages: messages, world: world, rateLimit: limits.weapons) : nil
        configuration.didCreate?(self)
    }

    /// Sends what changed since the last call: player assignments, cast bars, auras and the
    /// combat log, threat and combat state, inventories, loot and vendor windows, quest logs.
    /// Call once per tick after `messages.update` (and after `world.update`).
    public func update() {
        sendAssignments()
        abilities?.update()
        targets?.update()
        inventory?.update()
        loot?.update()
        vendors?.update()
        quests?.update()
        social?.update()
        timeOfDay?.update(time: Double(monotonicNanoseconds()) * 1e-9)
        weather?.update(time: Double(monotonicNanoseconds()) * 1e-9)
        weapons?.update()
    }

    /// Faction languages from the world's faction table: friendly factions understand each other
    /// (`SocialHub.understands`); without a table, the same faction (or none) does.
    public static func languageRule(_ world: World) -> (String, String) -> Bool {
        { [weak world] listener, speaker in
            if listener == speaker || listener.isEmpty || speaker.isEmpty { return true }
            guard let table = world?.targeting.factionTable(), let reaction = table.reaction(listener, speaker) else { return false }
            return reaction == .friendly
        }
    }

    /// Tells each verified client its player entity when it changed (or it just connected).
    private func sendAssignments() {
        let verified = Set(messages.verifiedClients)
        for client in assigned.keys where !verified.contains(client) { assigned[client] = nil }
        for client in verified.sorted() where !heldAssignments.contains(client) {
            let entity = messages.players[client].flatMap { world.isAlive($0) ? world.ensureID(of: $0) : nil }
            if let last = assigned[client], last == entity { continue }
            if messages.send(NetPlayerAssignment(entity: entity), to: client) { assigned[client] = entity }
        }
    }

    /// Gives `player` what the services need when it lacks it (see `Configuration.preparesPlayers`):
    /// an `Inventory` owned by `owner` (the stored one when the store has it), `Attributes`,
    /// `Caster`, `Target` and `Health`. An existing inventory without an owner gets `owner`.
    public func preparePlayer(_ player: Entity, owner: String) {
        guard configuration.preparesPlayers, world.isAlive(player) else { return }
        if var inventory = world.get(Inventory.self, for: player) {
            if inventory.owner.isEmpty, !owner.isEmpty {
                inventory.owner = owner
                world.add(inventory, to: player)
            }
        } else {
            var inventory = configuration.playerInventory
            inventory.owner = owner
            world.add(inventory, to: player)
        }
        if !world.has(Attributes.self, for: player) { world.add(Attributes(), to: player) }
        if !world.has(Caster.self, for: player) { world.add(Caster(player: true), to: player) }
        if !world.has(Target.self, for: player) { world.add(Target(), to: player) }
        if !world.has(Health.self, for: player) { world.add(configuration.playerHealth, to: player) }
        _ = try? world.loadInventory(for: player)
    }

    /// Forgets what a player that left had loaded (its quest record reloads from the store next time).
    public func playerLeft(_ player: Entity?) {
        guard let player, let owner = world.get(Inventory.self, for: player)?.owner, !owner.isEmpty else { return }
        world.quests.unload(owner)
        world.social.logout(owner)
    }

    /// The owner name a connection's player gets: `player-<token client id>` with a connect
    /// token (stable across reconnects), else `client-<connection number>`.
    public nonisolated static func ownerName(client: NetClientID, tokenClientID: UInt64?) -> String {
        tokenClientID.map { "player-\($0)" } ?? "client-\(client.value)"
    }

    /// The owner name for a connection with `token`: the character's owner key when the token
    /// came from the account service (`NetTokenIdentity` in its user data, docs/Accounts.md), so
    /// the character's record, inventory and quests load; else `ownerName(client:tokenClientID:)`.
    public nonisolated static func ownerName(client: NetClientID, token: NetConnectTokenContents?) -> String {
        if let token, let identity = NetTokenIdentity(userData: token.userData) { return identity.ownerKey }
        return ownerName(client: client, tokenClientID: token?.clientID)
    }
}

// MARK: Client

/// The gameplay clients of one client world, made and updated together; they act for the
/// player the server assigns (`NetPlayerAssignment`).
@MainActor
public final class NetGameplayClient {
    public struct Configuration {
        /// The services to run (match the server's); empty: the host makes none.
        public var services = NetGameplayServices.all
        /// Check casts against the client world before sending (`NetAbilityClient.checksLocally`).
        /// Off by default: a client world rarely has the server's abilities, stats and caster
        /// components on its replicas, and the server checks every cast anyway.
        public var checksCastsLocally = false
        /// Runs after the clients exist.
        public var didCreate: (@MainActor (NetGameplayClient) -> Void)?
        public init() {}
    }

    public let messages: NetClientMessages
    public let world: World
    public let configuration: Configuration
    public let abilities: NetAbilityClient?
    public let targets: NetTargetClient?
    public let inventory: NetInventoryClient?
    public let loot: NetLootClient?
    public let vendors: NetVendorClient?
    public let quests: NetQuestClient?
    public let social: NetSocialClient?
    /// Follows the server's clock (nil without the `.timeOfDay` service).
    public let timeOfDay: NetTimeOfDayClient?
    /// Follows the server's zone weather (nil without the `.weather` service).
    public let weather: NetWeatherClient?
    /// Predicts the local player's shots and shows everyone's (nil without the `.weapons` service).
    public let weapons: NetWeaponClient?

    /// The player entity the server assigned (nil: none yet).
    public private(set) var playerID: EntityID?
    /// That entity in the client world, once a snapshot brought it.
    public private(set) var player: Entity?
    /// Called when `player` changes.
    public var onPlayer: ((Entity?) -> Void)?

    public init(messages: NetClientMessages, world: World, configuration: Configuration = Configuration()) {
        self.messages = messages
        self.world = world
        self.configuration = configuration
        GameplayComponents.register()
        let services = configuration.services
        abilities = services.contains(.abilities) ? NetAbilityClient(messages: messages, world: world) : nil
        abilities?.checksLocally = configuration.checksCastsLocally
        targets = services.contains(.targeting) ? NetTargetClient(messages: messages, world: world) : nil
        inventory = services.contains(.inventory) ? NetInventoryClient(messages: messages, world: world) : nil
        loot = services.contains(.loot) ? NetLootClient(messages: messages, world: world) : nil
        vendors = services.contains(.vendors) ? NetVendorClient(messages: messages, world: world) : nil
        quests = services.contains(.quests) ? NetQuestClient(messages: messages, world: world) : nil
        social = services.contains(.social) ? NetSocialClient(messages: messages, world: world) : nil
        timeOfDay = services.contains(.timeOfDay) ? NetTimeOfDayClient(messages: messages, world: world) : nil
        weather = services.contains(.weather) ? NetWeatherClient(messages: messages, world: world) : nil
        weapons = services.contains(.weapons) ? NetWeaponClient(messages: messages, world: world) : nil
        messages.on(NetPlayerAssignment.self) { [unowned self] assignment in
            playerID = assignment.entity
            resolvePlayer()
        }
        configuration.didCreate?(self)
    }

    /// Sets the player by hand (a host that knows it another way); the server's next
    /// assignment replaces it.
    public func setPlayer(_ id: EntityID?) {
        playerID = id
        resolvePlayer()
    }

    /// Finds the player in the world (it may arrive in a later snapshot) and keeps the target
    /// client's predictions. Call once per frame after `messages.update`.
    public func update() {
        resolvePlayer()
        targets?.update()
        timeOfDay?.update()
        weapons?.update()
    }

    private func resolvePlayer() {
        let entity = playerID.flatMap { world.entity(for: $0) }
        guard entity != player else { return }
        player = entity
        abilities?.player = entity
        targets?.player = entity
        inventory?.player = entity
        weapons?.player = entity
        onPlayer?(entity)
    }
}
