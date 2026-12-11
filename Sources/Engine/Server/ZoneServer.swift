#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineAssets
import EngineCore
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// A dedicated server's zone role in a multi-zone world (ACRO_NEEDS 16; docs/Server.md
// "Multi-zone worlds"): `--world world.json --zone <id>` makes the server own one region of the
// map. It
//
// - culls the scene's units and spawners outside its region at start (their owner simulates them);
// - keeps a **link** to each neighbor (a `NetClient` into its own world over the neighbor's game
//   port, with a link token sealed with the shared key): the neighbor sends the entities it owns
//   within `overlap` of this region, applied here read-only as `ZoneMirror`s with the neighbor's
//   `EntityID`s, so players near the border see across it. Handoff messages go over the same link;
// - claims each arriving character in the store's presence rows (`ZonePresenceStore`) or sends
//   the client where it belongs (`ZoneRedirect`);
// - offers players near a border a standby token for the neighbor (`ZoneStandbyOffer`), and hands
//   a player over once it is `handoffMargin` inside the neighbor's region:
//     1. source: one store transaction saves the character (`characterSave`) and sets its
//        presence `transferring` to the target with the in-flight state (`ZoneTransferState`:
//        auras, cooldowns, the cast or channel, threat, combat), then freezes the avatar and
//        sends `prepare` over the link;
//     2. target: compare-and-set presence `transferring → active` here (the commit point), turns
//        its mirror of the player into the real avatar (same `EntityID`), loads the record,
//        restores the in-flight state, tells the client on its standby connection to switch
//        (`ZoneControl.switchNow`) and the source `accepted`;
//     3. source: on `accepted` it turns its avatar into a mirror (the link updates it from now on);
//        on `refused`, a timeout or a lost link it asks the store: active on the target → done;
//        still transferring → compare-and-set back to active here (abort) and unfreeze; released
//        (offline) → claim it back.
//   The presence row's epoch makes every step a compare-and-set, so whichever server dies when,
//   the character is active on at most one server and its saved state is the transaction's.

/// The zone role of a `DedicatedServer` (see the notes above).
@MainActor
public final class ZoneServer {
    public let config: ZoneWorldConfig
    public let zone: ZoneDefinition
    public unowned let server: DedicatedServer
    public let neighbors: [ZoneDefinition]
    /// The social bus node name of this zone ("zone-<id>").
    public var socialNode: String { Self.socialNode(zone.id) }
    public static func socialNode(_ zone: String) -> String { "zone-\(zone)" }

    /// Opens the cross-process social bus for a zone server (`EngineDB.install` sets it: Postgres
    /// LISTEN/NOTIFY on the gameplay database).
    public static var socialBusOpener: (@MainActor (_ databaseURL: String, _ node: String, _ log: ServerLog) throws -> any SocialBus)?

    /// Opens the transport of a link to `zone` (default: UDP to its host and port).
    public var linkTransport: (ZoneDefinition) throws -> (any NetTransport, PeerID) = { zone in try zone.linkAddress.clientTransport() }
    /// Seconds a handoff waits for the target's answer before asking the store.
    public var handoffTimeout: Double = 3
    /// Seconds a committed incoming handoff waits for its client before the character is logged out.
    public var arrivalTimeout: Double = 15
    /// Offers of a standby token start this close to a neighbor's region (meters).
    public var offerDistance: Float
    /// Without a standby connection, a player this long over the border is handed over anyway
    /// (its client then gets a `ZoneRedirect`: a short load).
    public var standbyGrace: Double = 3

    public struct Stats: Codable, Equatable, Sendable {
        public var handoffsOut = 0
        public var handoffsIn = 0
        public var aborted = 0
        public var refused = 0
        public var redirects = 0
        public var claims = 0
        public var claimConflicts = 0
        public var standbyOffers = 0
        public var linkConnects = 0
        public var culled = 0
        /// Players sent into instances (ACRO_NEEDS 17).
        public var instanceTransfers = 0
        /// Milliseconds from prepare to accepted (source side), last and worst.
        public var lastHandoffMs: Double = 0
        public var worstHandoffMs: Double = 0
    }
    public private(set) var stats = Stats()

    private let store: (any ZonePresenceStore & GameplayTransactionStore)?
    private let issuer: NetConnectTokenIssuer?
    private var log: ServerLog { server.log }
    private var world: World { server.world }
    private var net: NetServer { server.net }

    @MainActor private final class Link {
        let zone: ZoneDefinition
        var client: NetClient?
        var messages: NetClientMessages?
        var helloSent = false
        var nextAttempt: Double = 0
        init(zone: ZoneDefinition) { self.zone = zone }
        var isUp: Bool { messages?.isVerified ?? false }
    }
    private var links: [String: Link] = [:]
    /// Neighbors' link connections to this server: client → zone.
    private var linkClients: [NetClientID: String] = [:]
    /// What each link client gets (owned entities within overlap of its zone).
    private var linkViews: [NetClientID: Set<Entity>] = [:]
    /// Entities that came with the scene (both servers have them: never mirrored), units excepted.
    private var sceneEntities: Set<EntityID> = []

    /// Players here: client → owner.
    private var players: [NetClientID: String] = [:]
    /// Standby connections (the player is still on a neighbor): client → owner.
    private var standbys: [NetClientID: String] = [:]
    private var standbyReadySent: Set<NetClientID> = []
    /// A neighbor said where its player's mirror is: owner → entity id.
    private var expected: [String: EntityID] = [:]
    /// Owners whose standby on the neighbor is up (from `standbyReady`), with when.
    private var standbyReady: [String: Double] = [:]
    /// Standby offers sent: client → (zone, time).
    private var offers: [NetClientID: (zone: String, time: Double)] = [:]
    /// No new handoff attempt for an owner before this (after an abort).
    private var holdUntil: [String: Double] = [:]
    /// When a player was first seen over the border without a standby: owner → time.
    private var overBorderSince: [String: Double] = [:]

    private struct Outgoing {
        var client: NetClientID
        var avatar: Entity
        var owner: String
        var target: String
        var epoch: UInt64
        var started: Double
        var transfer: ZoneTransferState
        var clientGone = false
        var retryAt: Double = 0
    }
    /// Handoffs out, by owner.
    private var outgoing: [String: Outgoing] = [:]

    // Instances (ACRO_NEEDS 17): tickets the director sent for players here, where instances are,
    // and portal requests (edge-triggered, repeated every 15 s while standing in one).
    private var instanceTickets: [String: InstanceTicket] = [:]
    private var knownInstances: [String: [String]] = [:]
    private var portalRequests: [String: (map: String, time: Double)] = [:]

    private struct Incoming {
        var entity: Entity
        var transfer: ZoneTransferState
        var epoch: UInt64
        var deadline: Double
        var from: String
    }
    /// Committed handoffs in waiting for their client, by owner.
    private var incoming: [String: Incoming] = [:]
    private var time: Double { server.time }

    init(config: ZoneWorldConfig, zone: ZoneDefinition, server: DedicatedServer, tokenKey: NetKey?) {
        self.config = config
        self.zone = zone
        self.server = server
        neighbors = config.neighbors(of: zone.id)
        offerDistance = min(config.overlap, 50)
        store = server.world.characters.store as? (any ZonePresenceStore & GameplayTransactionStore)
        issuer = tokenKey.map { NetConnectTokenIssuer(key: $0, protocolID: server.options.tokenProtocolID) }
        for neighbor in neighbors { links[neighbor.id] = Link(zone: neighbor) }
        server.world.social.eventListeners.append { [weak self] owner, event in
            guard let self, case .instance(.transfer(let ticket)) = event else { return }
            instanceTickets[owner] = ticket
            knownInstances[ticket.instance] = ticket.addresses
        }
        let previous = server.net.isVisible
        server.net.isVisible = { [unowned self] client, entity in
            if let view = linkViews[client] { return view.contains(entity) }
            return previous?(client, entity) ?? true
        }
    }

    /// What's wrong with running as this zone (nil: nothing).
    var problem: String? {
        if store == nil { return "a zone server needs a store with zone presence (--database, or a MemoryGameStore in tests)" }
        if issuer == nil { return "a zone server needs the token key (ACRO_TOKEN_KEY or --token-key): tokens carry players across zone servers" }
        return nil
    }

    // MARK: Start

    /// Culls the scene's units and spawners outside this region, remembers the scene's entities
    /// and releases presence rows a previous run of this zone left (it has no players yet).
    public func start() {
        var cull: [Entity] = []
        world.query(Transform.self) { entity, _ in
            guard world.has(Health.self, for: entity) || world.has(Spawner.self, for: entity) else { return }
            let p = Transform(matrix: world.worldMatrix(of: entity)).position
            if !zone.contains(x: p.x, z: p.z) { cull.append(entity) }
        }
        for entity in cull { world.despawn(entity) }
        stats.culled = cull.count
        world.query(Replicated.self) { entity, _ in
            if !world.has(Health.self, for: entity), let id = world.ensureID(of: entity) { sceneEntities.insert(id) }
        }
        if let store {
            do {
                let released = try store.releasePresences(zone: zone.id, reason: "zone start")
                if !released.isEmpty { log.info("zone.released", ["zone": .string(zone.id), "characters": .int(released.count)]) }
            } catch {
                log.error("zone.releaseFailed", ["error": .string("\(error)")])
            }
        }
        log.info("zone.started", ["zone": .string(zone.id), "neighbors": .string(neighbors.map(\.id).joined(separator: ",")),
                                  "culled": .int(cull.count), "overlap": .double(Double(config.overlap))])
    }

    // MARK: Connections

    /// A client passed the version check. Returns true when the zone took care of it (a link, a
    /// standby, a redirect, or a player it attached itself); false: attach a fresh avatar.
    func connected(_ client: NetClientID) {
        guard let token = net.connectToken(of: client) else {
            refuse(client, "no connect token")
            return
        }
        if let linkZone = ZoneLinkIdentity.zone(userData: token.userData) {
            guard links[linkZone] != nil || config.zone(id: linkZone) != nil else {
                refuse(client, "unknown zone link \(linkZone)")
                return
            }
            linkClients[client] = linkZone
            linkViews[client] = []
            log.info("zone.linkIn", ["zone": .string(linkZone), "client": .int(Int(client.value))])
            return
        }
        let owner = NetGameplayServer.ownerName(client: client, token: token)
        admit(client, owner: owner, standbyFrom: ZoneTokenMark.standbySource(token.userData))
    }

    /// Where `owner` goes: its presence row decides. `standbyFrom`: the client came with a standby
    /// token a neighbor issued (it stays connected there until the handoff).
    private func admit(_ client: NetClientID, owner: String, standbyFrom: String?) {
        guard let store else { return }
        let row: ZonePresence?
        do { row = try store.loadPresence(owner: owner) } catch {
            refuse(client, "the store is down: \(error)")
            return
        }
        switch row {
        case .some(let r) where r.state == .active && r.zone == zone.id:
            attach(client, owner: owner, epoch: r.epoch)
        case .some(let r) where InstanceNames.instance(ofZone: r.state == .active ? r.zone : r.target) != nil && !(r.state == .transferring && r.target == zone.id):
            // In an instance (or on its way into one): there.
            let target = r.state == .active ? r.zone : r.target
            if let id = InstanceNames.instance(ofZone: target), let addresses = knownInstances[id] {
                redirect(client, zone: target, addresses: addresses, reason: "the character is in \(id)")
            } else {
                refuse(client, "the character is in \(target); reconnect through the world service")
            }
        case .some(let r) where r.state == .active:
            // Owned by another zone: a standby (it's near our border) or a client at the wrong server.
            if standbyFrom != nil {
                standby(client, owner: owner)
            } else if let other = config.zone(id: r.zone) {
                redirect(client, to: other, reason: "the character is on \(r.zone)")
            } else {
                refuse(client, "the character is on an unknown zone \(r.zone)")
            }
        case .some(let r) where r.state == .transferring && r.target == zone.id:
            // Its handoff to us is waiting: commit it (the source may be gone) or use the one in flight.
            if incoming[owner] == nil, !commitIncoming(owner: owner, row: r, entityID: expected[owner], from: r.zone) {
                refuse(client, "the handoff of \(owner) moved on")
                return
            }
            attach(client, owner: owner, epoch: r.epoch + 1)
        case .some(let r) where r.state == .transferring:
            if r.zone == zone.id || r.target != zone.id, let target = config.zone(id: r.target) {
                if standbyFrom != nil {
                    standby(client, owner: owner)
                } else {
                    redirect(client, to: target, reason: "the character is moving to \(r.target)")
                }
            } else {
                refuse(client, "the character is between zones")
            }
        default:
            // Offline (or new): it belongs where it was saved (back outside, when it was saved in an instance).
            returnFromInstance(owner)
            if let record = try? world.characters.store?.loadCharacter(owner: owner), record.position.count == 3 {
                let home = config.zone(at: record.position[0], record.position[2])
                if home.id != zone.id {
                    redirect(client, to: home, reason: "the character was saved in \(home.id)")
                    return
                }
            }
            let next = ZonePresence(owner: owner, zone: zone.id, state: .active, epoch: (row?.epoch ?? 0) + 1)
            do {
                try store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: next, expectedEpoch: row?.epoch ?? 0, reason: "login")]))
                stats.claims += 1
                attach(client, owner: owner, epoch: next.epoch)
            } catch {
                stats.claimConflicts += 1
                refuse(client, "claiming \(owner) failed: \(error)")
            }
        }
    }

    /// Puts `owner` in the world for `client`: the committed incoming handoff's entity, or a fresh avatar.
    private func attach(_ client: NetClientID, owner: String, epoch: UInt64) {
        if let arriving = incoming.removeValue(forKey: owner) {
            arrive(client, owner: owner, arriving: arriving)
            return
        }
        server.attachPlayer(client, avatar: nil)
        players[client] = owner
        log.info("zone.login", ["owner": .string(owner), "client": .int(Int(client.value)), "epoch": .int(Int(epoch))])
    }

    private func arrive(_ client: NetClientID, owner: String, arriving: Incoming) {
        let entity = arriving.entity
        net.send(message: ZoneControl.switchNow(zone: zone.id, epoch: arriving.epoch).encoded(), to: client)
        standbys[client] = nil
        standbyReadySent.remove(client)
        net.viewpoints[client] = nil
        server.attachPlayer(client, avatar: entity)
        let dropped = world.applyZoneTransfer(arriving.transfer, to: entity)
        server.gameplay?.abilities?.adoptCast(of: entity)
        if let id = world.id(of: entity) { server.gameplay?.abilities?.catchUp(client: client, units: [id]) }
        players[client] = owner
        net.flush(client)
        stats.handoffsIn += 1
        var fields: [(String, ServerLogValue)] = [("owner", .string(owner)), ("from", .string(arriving.from)), ("client", .int(Int(client.value))),
                                                  ("epoch", .int(Int(arriving.epoch))), ("cast", .bool(world.castState(of: entity) != nil)),
                                                  ("auras", .int(world.auras(on: entity).count))]
        if !dropped.isEmpty { fields.append(("dropped", .string(dropped.joined(separator: "; ")))) }
        log.log(.info, "zone.handoff.arrived", fields)
    }

    private func standby(_ client: NetClientID, owner: String) {
        standbys[client] = owner
        net.viewpoints[client] = mirrorPosition(owner) ?? centre
        log.info("zone.standby", ["owner": .string(owner), "client": .int(Int(client.value))])
    }

    private var centre: Vec3 {
        let r = zone.rects[0]
        return Vec3((r.minX + r.maxX) / 2, 0, (r.minZ + r.maxZ) / 2)
    }

    private func mirrorPosition(_ owner: String) -> Vec3? {
        if let id = expected[owner], let entity = world.entity(for: id) { return world.get(Transform.self, for: entity)?.position }
        // Not told yet: the mirror with the character's name.
        guard let client = standbys.first(where: { $0.value == owner })?.key, let token = net.connectToken(of: client),
              let name = NetTokenIdentity(userData: token.userData)?.characterName else { return nil }
        var found: Vec3?
        world.query(ZoneMirror.self, Name.self, Transform.self) { _, _, n, t in if n.value == name { found = t.position } }
        return found
    }

    private func refuse(_ client: NetClientID, _ reason: String) {
        log.warning("zone.refused", ["client": .int(Int(client.value)), "reason": .string(reason)])
        net.disconnect(client, close: .kicked)
    }

    private func redirect(_ client: NetClientID, to target: ZoneDefinition, reason: String) {
        guard let token = net.connectToken(of: client), let issued = issue(for: target, like: token) else {
            refuse(client, reason)
            return
        }
        stats.redirects += 1
        server.messages.send(ZoneRedirect(zone: target.id, addresses: target.addresses, token: issued.encoded(), reason: reason), to: client)
        log.info("zone.redirect", ["client": .int(Int(client.value)), "to": .string(target.id), "reason": .string(reason)])
        // It reconnects there; drop this connection once the redirect went out.
        pendingKicks[client] = time + 2
    }
    private var pendingKicks: [NetClientID: Double] = [:]

    private func redirect(_ client: NetClientID, zone target: String, addresses: [String], reason: String) {
        guard let token = net.connectToken(of: client),
              let issued = try? issuer?.issue(clientID: token.clientID, serverAddresses: addresses, userData: ZoneTokenMark.plain(token.userData), validFor: 60) else {
            refuse(client, reason)
            return
        }
        stats.redirects += 1
        server.messages.send(ZoneRedirect(zone: target, addresses: addresses, token: issued.encoded(), reason: reason), to: client)
        log.info("zone.redirect", ["client": .int(Int(client.value)), "to": .string(target), "reason": .string(reason)])
        pendingKicks[client] = time + 2
    }

    /// A character saved inside an instance (it logged out there, or the instance host died): its
    /// record goes back to where it entered from (`instance.return`), or this zone's center.
    private func returnFromInstance(_ owner: String) {
        guard let store, let record = try? world.characters.store?.loadCharacter(owner: owner),
              InstanceNames.instance(ofZone: record.scene) != nil else { return }
        let records = world.characters.records ?? (store as? any GameRecordStore)
        let back = (try? records?.loadRecord(kind: InstanceRecordKind.returnTo, key: owner)).flatMap { $0 }
            .flatMap { try? JSONDecoder().decode(InstanceReturn.self, from: $0) }
        var fixed = record
        fixed.revision = record.revision + 1
        fixed.scene = back?.scene ?? ""
        fixed.position = back?.position ?? [centre.x, 0.05, centre.z]
        if let rotation = back?.rotation, rotation.count == 4 { fixed.rotation = rotation }
        let transaction = GameplayTransaction(characters: [CharacterCommit(record: fixed, expectedRevision: record.revision, reason: "out of an instance")],
                                              records: [GameRecordCommit(kind: InstanceRecordKind.returnTo, key: owner, data: nil)])
        do {
            try store.commit(transaction)
            log.info("zone.instanceReturn", ["owner": .string(owner), "from": .string(record.scene), "to": .string(back?.zone ?? zone.id)])
        } catch {
            log.warning("zone.instanceReturnFailed", ["owner": .string(owner), "error": .string("\(error)")])
        }
    }

    /// A token like `token` (same client id and identity) for `target`; `standby` marks it a standby's.
    private func issue(for target: ZoneDefinition, like token: NetConnectTokenContents, standby: Bool = false, validFor: UInt64 = 60) -> NetConnectToken? {
        let plain = ZoneTokenMark.plain(token.userData)
        return try? issuer?.issue(clientID: token.clientID, serverAddresses: target.addresses,
                                  userData: standby ? ZoneTokenMark.standby(plain, from: zone.id) : plain, validFor: validFor)
    }

    /// A client left. Returns true when the zone dealt with it (DedicatedServer then skips its own logout).
    func disconnected(_ client: NetClientID) -> Bool {
        pendingKicks[client] = nil
        offers[client] = nil
        if let zone = linkClients.removeValue(forKey: client) {
            linkViews[client] = nil
            net.relevantTo[client] = nil
            log.info("zone.linkInLost", ["zone": .string(zone)])
            return true
        }
        if standbys.removeValue(forKey: client) != nil {
            standbyReadySent.remove(client)
            net.viewpoints[client] = nil
            return true
        }
        guard let owner = players.removeValue(forKey: client) else { return false }
        if var out = outgoing[owner] {
            // Mid-handoff (it may have switched already): the handoff's outcome decides.
            out.clientGone = true
            outgoing[owner] = out
            return true
        }
        // A plain logout: DedicatedServer saves it; then the presence goes offline.
        server.clientLeft(client, reason: "disconnected")
        setOffline(owner)
        return true
    }

    private func setOffline(_ owner: String) {
        guard let store, let row = try? store.loadPresence(owner: owner), row.state == .active, row.zone == zone.id else { return }
        try? store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(zone: "", state: .offline), expectedEpoch: row.epoch,
                                                                            reason: "logout")]))
    }

    /// A raw zone control message from a client: only links send them (`prepare`; with epoch 0,
    /// "my player `owner` is near you, its mirror is `entity`, a standby may come"; `standbyReady`).
    func receive(_ control: ZoneControl, from client: NetClientID) {
        guard let linkZone = linkClients[client] else { return }
        switch control {
        case .prepare(let owner, let epoch, let entity):
            handlePrepare(owner: owner, epoch: epoch, entity: entity, from: linkZone, client: client)
        case .standbyReady(let owner):
            standbyReady[owner] = time
        default:
            break
        }
    }

    // MARK: Tick

    func update() {
        updateLinks()
        updateLinkViews()
        for (client, owner) in standbys {
            if let p = mirrorPosition(owner) { net.viewpoints[client] = p }
            if !standbyReadySent.contains(client), server.messages.isVerified(client) {
                // Tell the player's current zone (over our link to it) that the standby is up.
                if let row = try? store?.loadPresence(owner: owner), let link = links[row.zone], link.isUp {
                    link.client?.send(message: ZoneControl.standbyReady(owner: owner).encoded())
                    standbyReadySent.insert(client)
                }
            }
        }
        for (client, owner) in players where outgoing[owner] == nil { checkBorder(client, owner: owner) }
        updateInstanceTravel()
        for owner in Array(outgoing.keys) { checkOutgoing(owner) }
        for (owner, arriving) in incoming where time > arriving.deadline {
            // Committed here, but its client never came: log it out (the record is the source's save).
            incoming[owner] = nil
            if world.isAlive(arriving.entity) { world.despawn(arriving.entity) }
            setOffline(owner)
            log.warning("zone.handoff.noArrival", ["owner": .string(owner)])
        }
        for (client, at) in pendingKicks where time >= at {
            pendingKicks[client] = nil
            net.disconnect(client, close: .kicked)
        }
    }

    private func updateLinks() {
        for link in links.values {
            if let client = link.client, case .disconnected = client.state {
                dropMirrors(of: link.zone.id)
                link.client = nil
                link.messages = nil
                link.nextAttempt = time + 1
                log.warning("zone.linkLost", ["zone": .string(link.zone.id)])
                // Handoffs to it can't finish: ask the store now.
                for (owner, out) in outgoing where out.target == link.zone.id { outgoing[owner]?.retryAt = 0 }
            }
            if link.client == nil, time >= link.nextAttempt {
                link.nextAttempt = time + 1
                connect(link)
            }
            guard let client = link.client, let messages = link.messages else { continue }
            client.update(dt: 1 / server.options.tickRate)
            for event in messages.update() {
                switch event {
                case .connected:
                    stats.linkConnects += 1
                    log.info("zone.linkUp", ["zone": .string(link.zone.id)])
                case .message(let bytes):
                    if let control = ZoneControl(decoding: bytes) { receiveOnLink(control, from: link.zone.id) }
                case .disconnected:
                    break
                }
            }
        }
    }

    private func connect(_ link: Link) {
        guard let issuer else { return }
        do {
            let (transport, peer) = try linkTransport(link.zone)
            let identity = ZoneLinkIdentity.identity(zone: zone.id)
            let token = try issuer.issue(clientID: identity.accountID, serverAddresses: link.zone.addresses, userData: identity.encoded(), validFor: 120)
            let client = NetClient(world: world, transport: transport, server: peer, security: .connectToken(token))
            client.interpolationDelay = 0.075
            client.despawnsUnmatchedEntities = false
            client.ignoredComponents = [CharacterController.componentName, "RigidBody"]
            client.acceptsEntity = { [unowned self] id in
                guard let entity = world.entity(for: id) else { return true }
                return world.get(ZoneMirror.self, for: entity)?.zone == link.zone.id
            }
            let zoneID = link.zone.id
            client.didApply = { [unowned self] entity, _, fresh, components in
                guard fresh else { return }
                if !world.has(ZoneMirror.self, for: entity) { world.add(ZoneMirror(zone: zoneID), to: entity) }
                if !world.has(Replicated.self, for: entity) {
                    let names = components.keys.filter { $0 != NetHierarchy.parentKey && !client.ignoredComponents.contains($0) }.sorted()
                    world.add(Replicated(components: names, transform: .exact), to: entity)
                }
            }
            let messages = NetClientMessages(client: client, protocolVersion: server.messages.protocolVersion)
            messages.onProblem = { _ in }
            link.client = client
            link.messages = messages
        } catch {
            log.warning("zone.linkFailed", ["zone": .string(link.zone.id), "error": .string("\(error)")])
        }
    }

    /// Mirrors of a neighbor whose link went down are stale: they go.
    private func dropMirrors(of zoneID: String) {
        var gone: [Entity] = []
        world.query(ZoneMirror.self) { entity, mirror in if mirror.zone == zoneID { gone.append(entity) } }
        for entity in gone where world.isAlive(entity) { world.despawn(entity) }
    }

    /// Each neighbor's link gets the entities this zone owns within `overlap` of its region.
    private func updateLinkViews() {
        guard !linkClients.isEmpty else { return }
        var candidates: [(Entity, Vec3)] = []
        world.query(Replicated.self, Transform.self) { entity, _, _ in
            guard !world.has(ZoneMirror.self, for: entity) else { return }
            if let id = world.id(of: entity), sceneEntities.contains(id) { return }
            candidates.append((entity, Transform(matrix: world.worldMatrix(of: entity)).position))
        }
        for (client, zoneID) in linkClients {
            guard let neighbor = config.zone(id: zoneID) else { continue }
            var view: Set<Entity> = []
            for (entity, p) in candidates where neighbor.distance(x: p.x, z: p.z) <= config.overlap { view.insert(entity) }
            linkViews[client] = view
            net.relevantTo[client] = view
        }
    }

    // MARK: Instances (ACRO_NEEDS 17)

    private func updateInstanceTravel() {
        // Tickets: the director said go.
        for (owner, ticket) in instanceTickets.sorted(by: { $0.key < $1.key }) {
            instanceTickets[owner] = nil
            guard let client = players.first(where: { $0.value == owner })?.key, outgoing[owner] == nil, let avatar = server.avatars[client] else { continue }
            enterInstance(client, owner: owner, avatar: avatar, ticket: ticket)
        }
        // Portals: walking into one asks the director (once on entering it, again every 15 s while in it).
        for (client, owner) in players where outgoing[owner] == nil {
            guard let avatar = server.avatars[client], let p = world.get(Transform.self, for: avatar)?.position,
                  world.get(Health.self, for: avatar)?.dead != true else { continue }
            guard let (_, portal) = world.instancePortals(near: p, exit: false).first, !portal.map.isEmpty else {
                portalRequests[owner] = nil
                continue
            }
            if let last = portalRequests[owner], last.map == portal.map, time - last.time < 15 { continue }
            portalRequests[owner] = (portal.map, time)
            world.social.request(.instanceEnter, as: owner, text: portal.map, value: portal.bringsGroup ? 0 : 1)
            log.info("zone.portal", ["owner": .string(owner), "map": .string(portal.map)])
        }
    }

    /// Hands `owner` to the instance of `ticket`: one transaction saves it, records where it
    /// returns to and sets its presence `transferring` to the instance; the client is redirected.
    private func enterInstance(_ client: NetClientID, owner: String, avatar: Entity, ticket: InstanceTicket) {
        guard let store, let issuer, let row = try? store.loadPresence(owner: owner), row.state == .active, row.zone == zone.id,
              let token = net.connectToken(of: client), !ticket.addresses.isEmpty else {
            log.warning("zone.instance.refused", ["owner": .string(owner), "instance": .string(ticket.instance)])
            return
        }
        let target = InstanceNames.zone(ticket.instance)
        // Back outside the portal it walked into, not in it.
        var position = world.get(Transform.self, for: avatar)?.position ?? centre
        if let (portal, settings) = world.instancePortals(near: position, exit: false).first {
            let c = Transform(matrix: world.worldMatrix(of: portal)).position
            var away = Vec3(position.x - c.x, 0, position.z - c.z)
            let d = (away.x * away.x + away.z * away.z).squareRoot()
            away = d > 0.01 ? away * (1 / d) : Vec3(0, 0, 1)
            position = Vec3(c.x, position.y, c.z) + away * (settings.radius + 2)
        }
        let rotation = world.get(Transform.self, for: avatar)?.rotation ?? Quat.identity
        let back = InstanceReturn(zone: zone.id, scene: world.characters.scene, position: [position.x, position.y, position.z],
                                  rotation: [rotation.vector.x, rotation.vector.y, rotation.vector.z, rotation.vector.w], instance: ticket.instance)
        let transfer = world.captureZoneTransfer(of: avatar)
        var transaction = GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(state: .transferring, target: target, transfer: try? JSONEncoder().encode(transfer)),
                                                                            expectedEpoch: row.epoch, reason: "enter \(ticket.instance)")])
        let save = world.characterSave(of: avatar, reason: "instance")
        if let save {
            transaction.characters = [save.commit]
            transaction.records = save.records
        }
        if let commit = try? GameRecordCommit(kind: InstanceRecordKind.returnTo, key: owner, value: back) { transaction.records.append(commit) }
        do { try store.commit(transaction) } catch {
            log.error("zone.instance.failed", ["owner": .string(owner), "instance": .string(ticket.instance), "error": .string("\(error)")])
            return
        }
        save?.stored()
        server.gameplay?.social?.handOff(client)
        world.forgetCharacter(avatar)
        server.gameplay?.playerLeft(avatar)
        server.releaseAvatar(of: client)
        if world.isAlive(avatar) { world.despawn(avatar) }
        players[client] = nil
        portalRequests[owner] = nil
        if let issued = try? issuer.issue(clientID: token.clientID, serverAddresses: ticket.addresses, userData: ZoneTokenMark.plain(token.userData), validFor: 60) {
            server.messages.send(ZoneRedirect(zone: target, addresses: ticket.addresses, token: issued.encoded(), reason: ticket.reason), to: client)
            net.flush(client)
        }
        pendingKicks[client] = time + 5
        stats.instanceTransfers += 1
        log.info("zone.instance.enter", ["owner": .string(owner), "instance": .string(ticket.instance), "map": .string(ticket.map),
                                         "team": .int(ticket.team), "reason": .string(ticket.reason)])
    }

    // MARK: Handoff out

    private func checkBorder(_ client: NetClientID, owner: String) {
        guard let avatar = server.avatars[client], let position = world.get(Transform.self, for: avatar)?.position else { return }
        // Standby offers near a neighbor (resent every 10 s while near).
        for neighbor in neighbors where neighbor.distance(x: position.x, z: position.z) <= offerDistance {
            if let last = offers[client], last.zone == neighbor.id, time - last.time < 10 { continue }
            offer(client, owner: owner, avatar: avatar, to: neighbor)
        }
        guard !zone.contains(x: position.x, z: position.z) else {
            overBorderSince[owner] = nil
            return
        }
        if let hold = holdUntil[owner], time < hold { return }
        let target = config.zone(at: position)
        guard target.id != zone.id, zone.distance(x: position.x, z: position.z) >= config.handoffMargin,
              let link = links[target.id], link.isUp else { return }
        if standbyReady[owner] == nil {
            let since = overBorderSince[owner] ?? time
            overBorderSince[owner] = since
            guard time - since >= standbyGrace else { return }
        }
        beginHandoff(client, owner: owner, avatar: avatar, to: target)
    }

    private func offer(_ client: NetClientID, owner: String, avatar: Entity, to neighbor: ZoneDefinition) {
        guard let token = net.connectToken(of: client), let issued = issue(for: neighbor, like: token, standby: true), let id = world.ensureID(of: avatar) else { return }
        offers[client] = (neighbor.id, time)
        if let link = links[neighbor.id], link.isUp {
            link.client?.send(message: ZoneControl.prepare(owner: owner, epoch: 0, entity: id).encoded())  // epoch 0: "expect it"
        }
        server.messages.send(ZoneStandbyOffer(zone: neighbor.id, addresses: neighbor.addresses, token: issued.encoded()), to: client)
        stats.standbyOffers += 1
    }

    private func beginHandoff(_ client: NetClientID, owner: String, avatar: Entity, to target: ZoneDefinition) {
        guard let store, let row = try? store.loadPresence(owner: owner), row.state == .active, row.zone == zone.id,
              let id = world.ensureID(of: avatar) else { return }
        let transfer = world.captureZoneTransfer(of: avatar)
        let encoded = try? JSONEncoder().encode(transfer)
        let next = row.next(state: .transferring, target: target.id, transfer: encoded)
        var transaction = GameplayTransaction(presence: [ZonePresenceCommit(presence: next, expectedEpoch: row.epoch, reason: "handoff to \(target.id)")])
        let save = world.characterSave(of: avatar, reason: "handoff")
        if let save {
            transaction.characters = [save.commit]
            transaction.records = save.records
        }
        do {
            try store.commit(transaction)
        } catch {
            log.error("zone.handoff.prepareFailed", ["owner": .string(owner), "to": .string(target.id), "error": .string("\(error)")])
            overBorderSince[owner] = time  // try again after the grace
            return
        }
        save?.stored()
        // Freeze: no inputs, no requests, no simulation of its in-flight state here.
        server.gameplay?.social?.handOff(client)
        server.gameplay?.heldAssignments.insert(client)
        server.freeze(client)
        world.forgetUnitState(avatar)
        outgoing[owner] = Outgoing(client: client, avatar: avatar, owner: owner, target: target.id, epoch: next.epoch, started: Self.now(),
                                   transfer: transfer, retryAt: time + handoffTimeout)
        links[target.id]?.client?.send(message: ZoneControl.prepare(owner: owner, epoch: next.epoch, entity: id).encoded())
        links[target.id]?.client?.flush()  // now, not with the next tick's packet
        log.info("zone.handoff.prepared", ["owner": .string(owner), "to": .string(target.id), "epoch": .int(Int(next.epoch)),
                                           "cast": .bool(transfer.cast != nil), "auras": .int(transfer.auras.count)])
    }

    private func receiveOnLink(_ control: ZoneControl, from zoneID: String) {
        switch control {
        case .accepted(let owner, let epoch):
            guard let out = outgoing[owner], out.epoch == epoch else { return }
            finishOutgoing(owner)
        case .refused(let owner, let epoch, let reason):
            guard outgoing[owner]?.epoch == epoch else { return }
            stats.refused += 1
            log.warning("zone.handoff.refused", ["owner": .string(owner), "by": .string(zoneID), "reason": .string(reason)])
            resolve(owner)
        case .standbyReady(let owner):
            standbyReady[owner] = time
        default:
            break
        }
    }

    private func checkOutgoing(_ owner: String) {
        guard let out = outgoing[owner], time >= out.retryAt else { return }
        resolve(owner)
    }

    /// No answer (or a refusal): the store says what happened.
    private func resolve(_ owner: String) {
        guard let store, var out = outgoing[owner] else { return }
        let row: ZonePresence?
        do { row = try store.loadPresence(owner: owner) } catch {
            out.retryAt = time + 1
            outgoing[owner] = out
            return
        }
        guard let row else { return }
        if row.state == .active && row.zone == out.target {
            finishOutgoing(owner)
            return
        }
        var claim: ZonePresenceCommit?
        if row.state == .transferring && row.epoch == out.epoch {
            claim = ZonePresenceCommit(presence: row.next(zone: zone.id, state: .active), expectedEpoch: row.epoch, reason: "handoff aborted")
        } else if row.state == .offline {
            claim = ZonePresenceCommit(presence: row.next(zone: zone.id, state: .active), expectedEpoch: row.epoch, reason: "reclaimed")
        } else if row.state == .active && row.zone == zone.id {
            claim = nil
        } else {
            // Another server has it (or it's moving elsewhere): ours is stale.
            finishOutgoing(owner)
            return
        }
        if let claim {
            do { try store.commit(GameplayTransaction(presence: [claim])) } catch {
                out.retryAt = time + 0.5
                outgoing[owner] = out
                return
            }
        }
        abortOutgoing(owner)
    }

    private func finishOutgoing(_ owner: String) {
        guard let out = outgoing.removeValue(forKey: owner) else { return }
        let ms = (Self.now() - out.started) * 1000
        stats.handoffsOut += 1
        stats.lastHandoffMs = ms
        stats.worstHandoffMs = max(stats.worstHandoffMs, ms)
        world.forgetCharacter(out.avatar)
        server.releaseAvatar(of: out.client)
        server.gameplay?.heldAssignments.remove(out.client)
        if world.isAlive(out.avatar) { convertToMirror(out.avatar, zone: out.target) }
        let hadStandby = standbyReady.removeValue(forKey: owner) != nil
        overBorderSince[owner] = nil
        if !out.clientGone {
            players[out.client] = nil
            // A client without a standby gets a redirect; one with one switched already.
            if !hadStandby, let target = config.zone(id: out.target), let token = net.connectToken(of: out.client),
               let issued = issue(for: target, like: token) {
                server.messages.send(ZoneRedirect(zone: target.id, addresses: target.addresses, token: issued.encoded(), reason: "handoff"), to: out.client)
            }
            pendingKicks[out.client] = time + 5
        }
        log.info("zone.handoff.accepted", ["owner": .string(owner), "to": .string(out.target), "epoch": .int(Int(out.epoch)), "ms": .double(ms)])
    }

    private func abortOutgoing(_ owner: String) {
        guard let out = outgoing.removeValue(forKey: owner) else { return }
        stats.aborted += 1
        overBorderSince[owner] = time
        holdUntil[owner] = time + 5
        server.gameplay?.heldAssignments.remove(out.client)
        if out.clientGone {
            // It left meanwhile: a normal logout.
            server.unfreeze(out.client)
            if world.isAlive(out.avatar) { world.applyZoneTransfer(out.transfer, to: out.avatar) }
            server.clientLeft(out.client, reason: "disconnected during a handoff")
            setOffline(owner)
        } else {
            server.unfreeze(out.client)
            if world.isAlive(out.avatar) { world.applyZoneTransfer(out.transfer, to: out.avatar) }
            server.gameplay?.abilities?.adoptCast(of: out.avatar)
            players[out.client] = owner
        }
        log.warning("zone.handoff.aborted", ["owner": .string(owner), "to": .string(out.target), "clientGone": .bool(out.clientGone)])
    }

    /// Our avatar of a player that moved to `zone`: strip it to what replicates and mark it a
    /// mirror (the link from `zone` updates it from now on, without a despawn here).
    private func convertToMirror(_ entity: Entity, zone: String) {
        world.forgetUnitState(entity)
        let keep = Set((world.get(Replicated.self, for: entity)?.components ?? []) + [Replicated.componentName, Transform.componentName])
        for component in world.components(of: entity) where !keep.contains(type(of: component).componentName) {
            func remove<C: Component>(_ value: C) { world.remove(C.self, from: entity) }
            remove(component)
        }
        world.remove(CharacterController.self, from: entity)
        world.add(ZoneMirror(zone: zone), to: entity)
    }

    // MARK: Handoff in

    private func handlePrepare(owner: String, epoch: UInt64, entity: EntityID, from source: String, client: NetClientID) {
        if epoch == 0 {
            // Not a handoff yet: the source says where the player's mirror is (its standby will come).
            expected[owner] = entity
            return
        }
        expected[owner] = entity
        guard let store, let row = try? store.loadPresence(owner: owner) else {
            net.send(message: ZoneControl.refused(owner: owner, epoch: epoch, reason: "store unavailable").encoded(), to: client)
            return
        }
        if row.state == .active, row.zone == zone.id, row.epoch == epoch + 1, incoming[owner] != nil || players.values.contains(owner) {
            net.send(message: ZoneControl.accepted(owner: owner, epoch: epoch).encoded(), to: client)  // a repeat
            return
        }
        guard row.state == .transferring, row.target == zone.id, row.epoch == epoch, commitIncoming(owner: owner, row: row, entityID: entity, from: source) else {
            net.send(message: ZoneControl.refused(owner: owner, epoch: epoch, reason: "presence is \(row.state.rawValue) on \(row.zone) at \(row.epoch)").encoded(),
                     to: client)
            return
        }
        net.send(message: ZoneControl.accepted(owner: owner, epoch: epoch).encoded(), to: client)
        net.flush(client)
        if let standbyClient = standbys.first(where: { $0.value == owner })?.key, server.messages.isVerified(standbyClient),
           let arriving = incoming.removeValue(forKey: owner) {
            arrive(standbyClient, owner: owner, arriving: arriving)
        }
    }

    /// The commit point: presence `transferring → active` here. Makes the avatar (the mirror,
    /// promoted, or a fresh entity with the player's id) and keeps it for its client.
    private func commitIncoming(owner: String, row: ZonePresence, entityID: EntityID?, from source: String) -> Bool {
        guard let store else { return false }
        let next = row.next(zone: zone.id, state: .active)
        do {
            try store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: next, expectedEpoch: row.epoch, reason: "handoff from \(source)")]))
        } catch {
            log.warning("zone.handoff.commitFailed", ["owner": .string(owner), "error": .string("\(error)")])
            return false
        }
        let transfer = row.transfer.flatMap { try? JSONDecoder().decode(ZoneTransferState.self, from: $0) } ?? ZoneTransferState()
        var entity: Entity
        if let entityID, let mirror = world.entity(for: entityID) {
            entity = mirror
            world.remove(ZoneMirror.self, from: entity)
        } else {
            entity = world.spawn(Transform())
            if let entityID { world.setEntityID(entityID, for: entity) }
        }
        incoming[owner] = Incoming(entity: entity, transfer: transfer, epoch: next.epoch, deadline: time + arrivalTimeout, from: source)
        log.info("zone.handoff.committed", ["owner": .string(owner), "from": .string(source), "epoch": .int(Int(next.epoch))])
        return true
    }

    // MARK: Health

    public struct Status: Codable, Equatable, Sendable {
        public var zone: String
        public var players: Int
        /// The characters simulated here now (not those frozen in a handoff out).
        public var owners: [String]
        /// Characters frozen here while their handoff out is in flight.
        public var handingOff: [String]
        public var standbys: Int
        public var mirrors: Int
        public var links: [String: Bool]
        public var linksIn: [String]
        public var handoffsInFlight: Int
        public var arrivalsWaiting: Int
        public var stats: Stats
    }

    public func health() -> Status {
        Status(zone: zone.id, players: players.count, owners: activeOwners, handingOff: outgoing.keys.sorted(), standbys: standbys.count, mirrors: world.count(of: ZoneMirror.self),
               links: links.mapValues(\.isUp), linksIn: linkClients.values.sorted(), handoffsInFlight: outgoing.count, arrivalsWaiting: incoming.count,
               stats: stats)
    }

    /// Owners simulated here now (not frozen in a handoff).
    public var activeOwners: [String] { players.values.filter { outgoing[$0] == nil }.sorted() }

    static func now() -> Double { Date().timeIntervalSince1970 }
}
#endif
