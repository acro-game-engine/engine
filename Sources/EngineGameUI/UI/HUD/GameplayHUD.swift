#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineNet
import EngineRendering
import EngineScene
import EngineGameplay
import EngineUI
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio

// The gameplay HUD (ACRO_NEEDS 27): fills the MMO HUD value keys (UIBuildHUD.swift) from a
// world every frame and answers the HUD widgets' events. The same code runs offline (the
// world is the authority: casts and inventory changes go through the World API) and on a
// network client (the world mirrors the server through `NetGameplayClient`: casts, targets,
// inventory, loot, vendor and quest actions go out as its typed requests).
//
// ```swift
// let hud = GameplayHUD(world: world)                // finds the player, or set hud.player
// hud.attach(world.gameUI!)                           // every layout on the layer reads the keys
// hud.update()                                        // each frame (the game UI layer does it)
// hud.setActionBar(1, ["Spells/FrostBolt.ability", "Spells/Blink.ability"])
// hud.confirm("Destroy Great Axe?", text: "It will be gone for good.") { ok in … }
// ```
//
// Hosts don't need code: the game UI layer makes one as soon as a layout on it uses a HUD
// widget (`GameUILayer.gameplayHUD`), and the networked hosts (GameRunner `--connect`,
// `NetPlayerGame`, editor network play) register their `NetGameplayClient` for the world
// (`GameplayHUD.register(_:for:)`).

/// What an action bar slot holds.
public struct GameplayHUDSlot: Codable, Equatable, Sendable {
    /// An ability key (an `.ability` path or a registered key).
    public var ability: String
    /// An item id (the slot uses the first one in the bags).
    public var item: String

    public init(ability: String = "", item: String = "") {
        self.ability = ability
        self.item = item
    }

    public var isEmpty: Bool { ability.isEmpty && item.isEmpty }
}

/// Fills the MMO HUD keys from a world and acts on the HUD's events. See GameplayHUD.swift.
@MainActor
public final class GameplayHUD {
    public let world: World
    /// The network client of this world, when it is one (casts and requests go through it).
    public var client: NetGameplayClient? {
        get { explicitClient ?? Self.registered[ObjectIdentifier(world)]?.client }
        set { explicitClient = newValue }
    }
    private var explicitClient: NetGameplayClient?
    /// The player (nil: the network client's player, else the first `Caster` with `player`).
    public var player: Entity?
    /// The camera nameplates project with (nil: the first entity with a `Camera`).
    public var camera: Entity?
    /// Input for hosts that drive the HUD without a game UI layer (kept for them; key presses
    /// reach the bars through `keybinds`).
    public var input: Input?
    /// The keymap the action bars follow (ACRO_NEEDS 29): each slot's label is its action's
    /// binding (`actionBar1.slot1` … `actionBar5.slot12`; "1", "S1", "C-2", "LB+X"), and
    /// pressing it casts the slot. The game UI layer hands over its `keybinds`; nil: no labels
    /// from bindings (a layout's `keybinds` text shows) and only clicks cast.
    public var keybinds: Keybinds?
    /// The minimap and world map values, pings and the live top-down view (GameplayHUD+Map.swift).
    public let map = GameplayHUDMap()
    /// The screen size in points nameplates are projected to (the attached layer's size when it has one).
    public var screenSize = Vec2(1280, 720)

    /// Units farther than this (meters from the camera) get no nameplate.
    public var nameplateRange: Float = 45
    /// The most nameplates shown (the nearest).
    public var maxNameplates = 60
    /// Show nameplates for friendly units too.
    public var friendlyNameplates = true
    /// Combat log lines kept for the log window.
    public var combatLogLines = 300
    /// Seconds an error ("Not enough mana") stays on screen.
    public var errorDuration: Double = 2.5
    /// The player's UI scale (writes the `uiScale` value every layout reads).
    public var uiScale: Float = 1 { didSet { forceKeys.insert("uiScale") } }
    /// Layout files the window buttons open, by window ("bags", "character", "questLog",
    /// "vendor", "loot", "combatLog", "spellbook", "crafting"); missing ones use the built-in presets.
    public var windowLayouts: [String: String] = [:]
    /// Chat lines kept for the chat box (ACRO_NEEDS 28).
    public var chatLines = 500
    /// The client-side profanity filter for chat (a display option, off by default: nil).
    public var profanityFilter: ChatProfanityFilter? { didSet { chatRows.removeAll(); lastChatID = 0 } }

    // Chat (GameplayHUDChat.swift).
    var chatRows: [JSONValue] = []
    var lastChatID: UInt64 = 0
    var chatRequests: [UInt32] = []

    /// Action bars 1…5, 12 slots each.
    public private(set) var actionBars: [[GameplayHUDSlot]] = Array(repeating: Array(repeating: GameplayHUDSlot(), count: 12),
                                                                     count: UIBuildHUD.actionBarCount)
    /// Called for every event the HUD didn't handle itself (the game's own buttons).
    public var onEvent: ((UIBuildEvent) -> Void)?
    /// The values written by the last `update` (tests, tools).
    public private(set) var values: [String: JSONValue] = [:]
    /// Seconds the last `update` took (the nameplate pass included).
    public private(set) var lastUpdateSeconds: Double = 0
    /// Nameplates written by the last `update` and units considered.
    public private(set) var nameplateStats = (shown: 0, candidates: 0)

    private weak var layer: GameUILayer?
    private var views: [WeakView] = []
    private struct WeakView { weak var view: UIBuildView? }
    private var listener: GameUIListener?
    private var seededBars = false
    private var lastLogSequence = 0
    private var logRows: [JSONValue] = []
    private var combatTextRows: [(time: Double, row: JSONValue)] = []
    private var castEnds: [Entity: (state: String, name: String, until: Double)] = [:]
    private var lastCasts: [Entity: (id: Int, elapsed: Float)] = [:]
    private var pushbacks: [Entity: Double] = [:]
    private var error: (text: String, until: Double)?
    private var dialog: (id: String, value: JSONValue, answer: (Bool, String) -> Void)?
    private var nextDialog = 1
    private var selectedQuest = ""
    private var logFilter = ""
    private var lootCorpse: Entity?
    private var vendorEntity: Entity?
    private var craftingStation: Entity?
    private var rollSeen: [UInt32: Double] = [:]
    private var rollChoices: [UInt32: String] = [:]
    private var windows: [String: UIBuildView] = [:]
    private var forceKeys: Set<String> = []
    private var clock: Double = 0
    private var lastWorldTime: Double = 0

    private static var registered: [ObjectIdentifier: WeakClient] = [:]
    private struct WeakClient { weak var world: World?; weak var client: NetGameplayClient? }

    public init(world: World, client: NetGameplayClient? = nil) {
        self.world = world
        explicitClient = client
    }

    /// Tells every gameplay HUD of `world` that it is a network client's (hosts call it once they make the client).
    public static func register(_ client: NetGameplayClient?, for world: World) {
        registered = registered.filter { $0.value.world != nil }
        registered[ObjectIdentifier(world)] = WeakClient(world: world, client: client)
        // A client's world reads its player's discovered map areas from the server (owner-only).
        if client != nil { world.maps.isAuthority = false }
    }

    // MARK: Attaching

    /// Writes the keys to every layout on `layer` and handles their events (and opens windows on it).
    public func attach(_ layer: GameUILayer) {
        if let old = self.layer, let listener { old.removeListener(listener) }
        self.layer = layer
        listener = layer.onEvent { [weak self] event, _ in self?.handle(event) }
    }

    /// Stops writing to the layer (its listener goes; windows it opened close).
    public func detach() {
        for name in Array(windows.keys) { closeWindow(name) }
        if let layer, let listener { layer.removeListener(listener) }
        listener = nil
        layer = nil
    }

    /// Writes the keys to `view` and handles its events (a layout shown without the game UI layer).
    public func attach(_ view: UIBuildView) {
        views.append(WeakView(view: view))
        let previous = view.onEvent
        view.onEvent = { [weak self] event in
            previous?(event)
            self?.handle(event)
        }
    }

    /// Every layout the HUD writes to.
    var targets: [UIBuildView] {
        (layer?.views ?? []) + views.compactMap(\.view)
    }

    /// The value keys (top-level) the attached layouts read.
    private var wantedKeys: Set<String> {
        var keys = Set<String>()
        for view in targets {
            for w in view.build.widgets {
                for key in w.valueKeys { keys.insert(String(key.split(separator: ".").first ?? "")) }
            }
        }
        return keys
    }

    // MARK: Player

    /// The player the HUD shows: `player`, else the network client's, else the first `Caster` with `player`.
    public var resolvedPlayer: Entity? {
        if let player, world.isAlive(player) { return player }
        if let client, let entity = client.player, world.isAlive(entity) { return entity }
        var found: Entity?
        world.query(Caster.self) { entity, caster in
            if found == nil, caster.player { found = entity }
        }
        return found
    }

    var owner: String { resolvedPlayer.flatMap { world.get(Inventory.self, for: $0)?.owner } ?? "" }

    // MARK: Update

    /// Computes every key the attached layouts read and writes them. Call once per frame after
    /// the world's update (the game UI layer calls it for the HUD it made).
    public func update(dt: Double? = nil) {
        let started = Date()
        // The world's clock when it runs (timers line up with it), else the time handed in.
        if world.time.elapsed > lastWorldTime {
            clock += world.time.elapsed - lastWorldTime
            lastWorldTime = world.time.elapsed
        } else {
            clock += max(dt ?? 0, 0)
        }
        if let layer, layer.container.frame.width > 0 { screenSize = Vec2(layer.container.frame.width, layer.container.frame.height) }
        else if let view = views.first?.view, view.frame.width > 0 { screenSize = Vec2(view.frame.width, view.frame.height) }
        let wanted = wantedKeys
        var next = compute(wanted: wanted)
        // The UI scale is written once when set, so a settings slider bound to `uiScale` can change it too.
        if forceKeys.remove("uiScale") != nil { next["uiScale"] = .double(Double(uiScale)) }
        values = next
        if let layer { layer.set(next) }
        for view in views.compactMap(\.view) { view.set(next) }
        handleKeys()
        lastUpdateSeconds = Date().timeIntervalSince(started)
    }

    /// The keys for this frame (only those in `wanted`; all when nil).
    public func compute(wanted: Set<String>? = nil) -> [String: JSONValue] {
        func wants(_ key: String) -> Bool { wanted?.contains(key) ?? true }
        var out: [String: JSONValue] = [:]
        let player = resolvedPlayer
        readLog(player: player)
        trackCasts()
        if let player {
            seedBarsIfNeeded(player)
            if wants("player") { out["player"] = unit(player, player: player) }
            let target = world.target(of: player)
            out["hasTarget"] = .bool(target != nil)
            if wants("target") { out["target"] = target.map { unit($0, player: player) } ?? .object(["exists": .bool(false)]) }
            if wants("targetTarget") {
                out["targetTarget"] = world.targetOfTarget(of: player).map { unit($0, player: player) } ?? .object(["exists": .bool(false)])
            }
            if wants("focus") { out["focus"] = world.focusTarget(of: player).map { unit($0, player: player) } ?? .object(["exists": .bool(false)]) }
            if wants("pet") { out["pet"] = world.pets(of: player).first.map { unit($0, player: player) } ?? .object(["exists": .bool(false)]) }
            out["inCombat"] = .bool(world.isInCombat(player))
            if let owner = world.get(Inventory.self, for: player)?.owner, !owner.isEmpty, let social = world.social.groupView(for: owner) {
                // The social group (ACRO_NEEDS 18): members' frames from their zone servers, the
                // replicated entity when this world has it.
                let raid = social.group.raid || social.group.members.count > 5
                out["inParty"] = .bool(!raid)
                out["inRaid"] = .bool(raid)
                let members = zip(social.group.members, social.statuses).map { member, status in
                    groupUnit(member, status, leader: social.group.leader == member.owner, player: player, isPlayer: member.owner == owner)
                }
                let others = zip(social.group.members, members).filter { $0.0.owner != owner }.map(\.1)
                if wants("party") { out["party"] = .array(raid ? [] : others) }
                if wants("raid") {
                    let order = zip(social.group.members, members).sorted { ($0.0.subgroup, $0.0.name) < ($1.0.subgroup, $1.0.name) }.map(\.1)
                    out["raid"] = .array(raid ? Array(order.prefix(40)) : [])
                }
            } else {
                let group = groupMembers(player)
                let raid = group.count > 5
                out["inParty"] = .bool(group.count > 1 && !raid)
                out["inRaid"] = .bool(raid)
                if wants("party") { out["party"] = .array(raid ? [] : group.dropFirst().map { unit($0, player: player) }) }
                if wants("raid") { out["raid"] = .array(raid ? group.prefix(40).map { unit($0, player: player) } : []) }
            }
            for bar in 1...UIBuildHUD.actionBarCount where wants(UIBuildHUD.actionBar(bar)) {
                out[UIBuildHUD.actionBar(bar)] = .array(actionBars[bar - 1].enumerated().map { index, entry in
                    withKeybind(slot(entry, player: player), bar: bar, index: index)
                })
            }
            if wants("spellbook") { out["spellbook"] = spellbook(player) }
            if let inventory = world.get(Inventory.self, for: player) {
                if wants("bags") { out["bags"] = bags(inventory, player: player) }
                if wants("equipment") { out["equipment"] = equipment(inventory, player: player) }
                out["money"] = .int(Int64(inventory.money))
                out["moneyText"] = .string(UIBuildHUD.moneyText(inventory.money))
                // Weight and other currencies (Roadmap 5B).
                let weight = world.inventoryWeight(of: player), limit = world.weightLimit(of: player, inventory)
                out["weight"] = .double(weight)
                out["maxWeight"] = .double(limit)
                out["weightText"] = .string(weight == 0 && limit == 0 ? "" : limit > 0 ? "\(Self.weightText(weight)) / \(Self.weightText(limit))" : Self.weightText(weight))
                let currencies = inventory.currencies.sorted { $0.key < $1.key }
                out["currencies"] = .array(currencies.map { name, amount in
                    .object(["currency": .string(name), "name": .string(Self.currencyName(name)), "amount": .int(Int64(amount)),
                             "text": .string("\(Self.currencyName(name)) \(amount)")])
                })
                out["currencyText"] = .string(currencies.map { "\(Self.currencyName($0.key)) \($0.value)" }.joined(separator: "  ·  "))
            }
            if wants("crafting") { out["crafting"] = craftingValue(player) }
            if wants("stats") { out["stats"] = stats(player) }
            if wants("loot") { out["loot"] = loot(player) }
            if wants("rolls") { out["rolls"] = rolls(player) }
            if wants("vendor") { out["vendor"] = vendor(player) }
            if wants("quests") || wants("questTracker") || wants("questSelected") {
                let (quests, tracker, selected) = questValues()
                out["quests"] = quests
                out["questTracker"] = tracker
                out["questSelected"] = selected
            }
        }
        if wants("nameplates") { out["nameplates"] = nameplates(player: player) } else { nameplateStats = (0, 0) }
        if wants("minimap") || wants("worldMap") {
            map.write(into: &out, hud: self, player: player, minimap: wants("minimap"), worldMap: wants("worldMap"), time: clock)
        }
        if wants("combatLog") { out["combatLog"] = .array(logRows) }
        if wants("chat") || wants("chatNames") || wants("chatChannels") { chatValues(&out, player: player) }
        if wants("combatText") {
            combatTextRows.removeAll { clock - $0.time > HUDCombatText.lifetime * 1.5 }
            out["combatText"] = .array(combatTextRows.map(\.row))
        }
        out["combatLogFilter"] = .string(logFilter)
        if let error, clock < error.until { out["errorText"] = .string(error.text) } else { out["errorText"] = .string("") }
        out["dialog"] = dialog?.value ?? .null
        return out
    }

    // MARK: Units

    /// A unit's values (see UIBuildHUD.swift).
    public func unit(_ entity: Entity, player: Entity?) -> JSONValue {
        let unitEntity = world.damageable(entity) ?? entity
        var fields: [String: JSONValue] = ["exists": .bool(true), "entity": .entity(entity)]
        fields["name"] = .string(world.get(Name.self, for: entity)?.value ?? world.get(Name.self, for: unitEntity)?.value ?? "")
        let health = world.get(Health.self, for: unitEntity)
        fields["health"] = .double(Double(health?.current ?? 0))
        fields["healthMax"] = .double(Double(health?.max ?? 0))
        fields["dead"] = .bool(health?.dead ?? false)
        if let level = world.stat("level", of: entity) ?? world.get(VisibleStats.self, for: entity)?.values["level"] {
            fields["level"] = .int(Int64(level))
        }
        // Power: the first pool that isn't health (the owner sees Attributes, others VisibleStats).
        if let pool = world.get(Attributes.self, for: entity)?.pools.first {
            fields["power"] = .double(Double(pool.current))
            fields["powerMax"] = .double(Double(pool.max))
            fields["powerType"] = .string(pool.name)
        } else if let visible = world.get(VisibleStats.self, for: entity), let (name, pool) = visible.pools.sorted(by: { $0.key < $1.key }).first {
            fields["power"] = .double(Double(pool.current))
            fields["powerMax"] = .double(Double(pool.max))
            fields["powerType"] = .string(name)
        }
        fields["inCombat"] = .bool(world.isInCombat(entity))
        fields["isPlayer"] = .bool(world.get(Caster.self, for: entity)?.player ?? (entity == player))
        if let player {
            fields["reaction"] = .string(entity == player ? "friendly" : world.reaction(player, entity).rawValue)
            fields["targeted"] = .bool(world.target(of: player) == entity && entity != player)
            // Threat: how this NPC regards the player (status 0…3 and percent of the top).
            let list = world.threatList(of: entity)
            if let top = list.first, let mine = list.first(where: { $0.unit == player }) {
                let percent = top.threat > 0 ? Double(mine.threat / top.threat * 100) : 0
                fields["threatPercent"] = .double(percent)
                fields["threat"] = .int(world.threatVictim(of: entity) == player ? 3 : percent >= 80 ? 2 : 1)
            } else if world.threatVictim(of: entity) == player {
                fields["threat"] = .int(3)
            } else {
                fields["threat"] = .int(0)
            }
        }
        if let cast = castValue(entity) { fields["cast"] = cast }
        fields["auras"] = .array(world.auras(on: entity).map { aura($0, player: player) })
        return .object(fields)
    }

    private func aura(_ aura: AuraInstance, player: Entity?) -> JSONValue {
        let definition = aura.definition
        var tooltip: [JSONValue] = [HUDTooltipLine(aura.name, color: aura.harmful ? "#FF6A5A" : "#7FD4FF").json]
        if !definition.dispelType.isEmpty { tooltip.append(HUDTooltipLine(definition.dispelType.capitalized, color: "#B0B6C8").json) }
        if let control = definition.crowdControl { tooltip.append(HUDTooltipLine(control.rawValue.capitalized, color: "#FFD27F").json) }
        for modifier in definition.modifiers {
            tooltip.append(HUDTooltipLine(ItemStat(modifier.stat, modifier.value * Float(max(aura.stacks, 1)), kind: modifier.kind).text,
                                          color: "#1EFF00").json)
        }
        if aura.duration > 0 { tooltip.append(HUDTooltipLine("\(HUDFormat.time(Double(aura.remaining))) remaining", color: "#FFD966").json) }
        return .object([
            "key": .string(aura.key), "name": .string(aura.name), "icon": .string(definition.icon),
            "remaining": .double(Double(aura.remaining)), "duration": .double(Double(aura.duration)), "stacks": .int(Int64(aura.stacks)),
            "harmful": .bool(aura.harmful), "dispelType": .string(definition.dispelType), "mine": .bool(aura.caster != nil && aura.caster == player),
            "tooltip": .array(tooltip),
        ])
    }

    /// A unit's cast bar, or the moment after a cast stopped (interrupted / failed / done).
    private func castValue(_ entity: Entity) -> JSONValue? {
        if let cast = world.castState(of: entity) {
            var fields: [String: JSONValue] = [
                "id": .int(Int64(cast.id)), "name": .string(cast.name.isEmpty ? (world.abilities.ability(cast.ability)?.name ?? cast.ability) : cast.name),
                "ability": .string(cast.ability), "progress": .double(Double(cast.progress)), "remaining": .double(Double(cast.remaining)),
                "duration": .double(Double(cast.duration)), "channeled": .bool(cast.channeled), "interruptible": .bool(cast.interruptible),
                "state": .string("casting"),
            ]
            if let until = pushbacks[entity], clock < until { fields["pushback"] = .bool(true) }
            return .object(fields)
        }
        if let ended = castEnds[entity], clock < ended.until {
            return .object(["name": .string(ended.name), "state": .string(ended.state), "progress": .double(1)])
        }
        return nil
    }

    /// Notices pushback (a cast's elapsed time going back).
    private func trackCasts() {
        var seen: [Entity: (Int, Float)] = [:]
        for (entity, timers) in world.abilities.timers {
            guard let cast = timers.cast else { continue }
            if let last = lastCasts[entity], last.id == cast.id, cast.elapsed < last.elapsed - 0.01, !cast.channeled {
                pushbacks[entity] = clock + 0.3
            }
            seen[entity] = (cast.id, cast.elapsed)
        }
        lastCasts = seen.mapValues { (id: $0.0, elapsed: $0.1) }
        castEnds = castEnds.filter { clock < $0.value.until }
    }

    /// A group member's frame: the entity's unit when this world has it (on the member's zone
    /// server, replicated), else the frame its zone server sent (`GroupMemberStatus`).
    private func groupUnit(_ member: SocialGroupMember, _ status: GroupMemberStatus, leader: Bool, player: Entity, isPlayer: Bool) -> JSONValue {
        var value: JSONValue
        if isPlayer {
            value = unit(player, player: player)
        } else if status.node == world.social.localNode, let id = status.entity, let entity = world.entity(for: id),
                  world.get(Name.self, for: entity)?.value ?? status.name == status.name {
            value = unit(entity, player: player)
        } else {
            var fields: [String: JSONValue] = ["exists": .bool(true), "name": .string(status.name.isEmpty ? member.name : status.name),
                                               "health": .double(Double(status.health)), "healthMax": .double(Double(status.healthMax)),
                                               "dead": .bool(status.dead), "isPlayer": .bool(true), "reaction": .string("friendly"),
                                               "inCombat": .bool(false), "targeted": .bool(false), "threat": .int(0), "auras": .array([])]
            if status.level > 0 { fields["level"] = .int(Int64(status.level)) }
            if status.powerMax > 0 {
                fields["power"] = .double(Double(status.power))
                fields["powerMax"] = .double(Double(status.powerMax))
                fields["powerType"] = .string(status.powerType)
            }
            value = .object(fields)
        }
        guard case .object(var fields) = value else { return value }
        fields["isPlayer"] = .bool(true)
        fields["online"] = .bool(member.online)
        fields["subgroup"] = .int(Int64(member.subgroup))
        fields["leader"] = .bool(leader)
        fields["assistant"] = .bool(member.assistant)
        fields["zone"] = .string(status.zone)
        return .object(fields)
    }

    func groupMembers(_ player: Entity) -> [Entity] {
        guard let owner = world.get(Inventory.self, for: player)?.owner, !owner.isEmpty, let group = world.lootGroup(of: owner) else { return [] }
        var byOwner: [String: Entity] = [:]
        world.query(Inventory.self) { entity, inventory in
            if group.members.contains(inventory.owner), byOwner[inventory.owner] == nil { byOwner[inventory.owner] = entity }
        }
        // The player first, then the group's order.
        let others = group.members.filter { $0 != owner }.compactMap { byOwner[$0] }
        return [player] + others
    }

    // MARK: Combat log, combat text, errors

    private func readLog(player: Entity?) {
        let entries = world.abilities.entries(after: lastLogSequence)
        guard !entries.isEmpty else { return }
        for entry in entries {
            lastLogSequence = entry.sequence
            let category: String = switch entry.kind {
            case .damage, .periodicDamage, .miss, .death: "damage"
            case .heal, .periodicHeal: "heal"
            case .auraApplied, .auraRefreshed, .auraRemoved, .auraExpired, .auraDispelled, .auraImmune: "aura"
            case .castStart, .castSuccess, .castFailed, .castInterrupted, .castCancelled, .channelTick, .interrupt: "cast"
            default: "other"
            }
            let mine = player != nil && (entry.source == player || entry.target == player)
            let logText = world.combatLogText(entry)
            logRows.append(.object(["sequence": .int(Int64(entry.sequence)), "text": .string(logText),
                                    "kind": .string(entry.kind.rawValue), "category": .string(category), "mine": .bool(mine),
                                    "spans": combatLogSpans(entry, text: logText, category: category, player: player)]))
            // Cast bar feedback.
            if let source = entry.source {
                switch entry.kind {
                case .castInterrupted: castEnds[source] = ("interrupted", entry.name, clock + 1)
                case .castFailed where entry.reason != "": castEnds[source] = ("failed", entry.name, clock + 0.6)
                default: break
                }
            }
            if entry.kind == .castFailed, entry.source == player, let failure = CastFailure(rawValue: entry.reason) {
                showError(failure.message)
            }
            // Floating combat text: what the player did and what happened to it.
            guard let player, entry.source == player || entry.target == player else { continue }
            let onPlayer = entry.target == player && entry.source != player
            let crit = entry.reason == "crit" || entry.reason == "critical"
            var text = ""
            var kind = "damage"
            switch entry.kind {
            case .damage, .periodicDamage: text = HUDFormat.amount(Double(entry.amount)) + (crit ? "!" : "")
            case .heal, .periodicHeal:
                text = "+" + HUDFormat.amount(Double(entry.amount))
                kind = "heal"
            case .miss:
                text = entry.reason.isEmpty ? "Miss" : entry.reason.capitalized
                kind = "miss"
            default: continue
            }
            if entry.kind == .heal || entry.kind == .periodicHeal, entry.target != player { /* healing others shows over the target side */ }
            combatTextRows.append((clock, .object(["id": .int(Int64(entry.sequence)), "text": .string(text), "kind": .string(kind),
                                                   "crit": .bool(crit), "target": .string(onPlayer || (kind == "heal" && entry.target == player) ? "player" : "target")])))
        }
        if logRows.count > combatLogLines { logRows.removeFirst(logRows.count - combatLogLines) }
        if combatTextRows.count > 40 { combatTextRows.removeFirst(combatTextRows.count - 40) }
    }

    /// Shows `text` in the `errorText` value for `errorDuration` seconds.
    public func showError(_ text: String) {
        guard !text.isEmpty else { return }
        error = (text, clock + errorDuration)
    }

    // MARK: Action bars

    /// Puts abilities (and items, as "item:<id>") on bar `number` (1…5) from slot 1.
    public func setActionBar(_ number: Int, _ keys: [String]) {
        guard (1...UIBuildHUD.actionBarCount).contains(number) else { return }
        var bar = Array(repeating: GameplayHUDSlot(), count: 12)
        for (k, key) in keys.prefix(12).enumerated() {
            bar[k] = key.hasPrefix("item:") ? GameplayHUDSlot(item: String(key.dropFirst(5))) : GameplayHUDSlot(ability: key)
        }
        actionBars[number - 1] = bar
        seededBars = true
    }

    /// Puts `slot` at bar `number` (1…5), slot `index` (0…11).
    public func setSlot(bar number: Int, _ index: Int, _ slot: GameplayHUDSlot) {
        guard (1...UIBuildHUD.actionBarCount).contains(number), (0..<12).contains(index) else { return }
        actionBars[number - 1][index] = slot
        seededBars = true
    }

    /// Fills empty bars once: the player's known abilities, else the layout's sample slots that name loadable abilities.
    private func seedBarsIfNeeded(_ player: Entity) {
        guard !seededBars else { return }
        if let caster = world.get(Caster.self, for: player), !caster.abilities.isEmpty {
            setActionBar(1, caster.abilities.map(\.ability))
            return
        }
        for view in targets {
            for bar in 1...UIBuildHUD.actionBarCount {
                guard let sample = view.build.values[UIBuildHUD.actionBar(bar)]?.arrayItems else { continue }
                let keys = sample.map { slot -> String in
                    let ability = slot.text("ability")
                    if !ability.isEmpty, world.abilities.ability(ability) != nil { return ability }
                    let item = slot.text("item")
                    return item.isEmpty ? "" : "item:" + item
                }
                if keys.contains(where: { !$0.isEmpty }) {
                    actionBars[bar - 1] = keys.prefix(12).map { $0.hasPrefix("item:") ? GameplayHUDSlot(item: String($0.dropFirst(5))) : GameplayHUDSlot(ability: $0) }
                        + Array(repeating: GameplayHUDSlot(), count: max(0, 12 - keys.count))
                    seededBars = true
                }
            }
        }
    }

    private func slot(_ slot: GameplayHUDSlot, player: Entity) -> JSONValue {
        guard !slot.isEmpty else { return .object([:]) }
        if !slot.item.isEmpty {
            let inventory = world.get(Inventory.self, for: player)
            let definition = world.items.definition(slot.item, table: inventory?.table ?? "")
            let count = inventory.map { count(of: slot.item, in: $0) } ?? 0
            var fields: [String: JSONValue] = ["item": .string(slot.item), "name": .string(definition?.name ?? slot.item),
                                               "icon": .string(definition?.icon ?? ""), "count": .int(Int64(count)),
                                               "usable": .bool(count > 0), "quality": .string(definition?.quality.rawValue ?? "")]
            if let definition { fields["tooltip"] = itemTooltip(definition, instance: nil, player: player) }
            if let use = definition?.useAbility, !use.isEmpty { addCooldown(&fields, ability: use, player: player) }
            return .object(fields)
        }
        let key = slot.ability
        let definition = world.abilities.ability(key)
        var fields: [String: JSONValue] = ["ability": .string(key), "name": .string(definition?.name ?? key),
                                           "icon": .string(definition?.icon ?? "")]
        addCooldown(&fields, ability: key, player: player)
        let charges = world.charges(of: key, for: player)
        if charges.max > 1 {
            fields["charges"] = .int(Int64(charges.current))
            fields["maxCharges"] = .int(Int64(charges.max))
        }
        // Usable: why a cast would fail now (cooldowns and casting don't count; they have their own look).
        let target = world.target(of: player)
        if let (failure, _) = world.castFailure(key, by: player, target: target) {
            switch failure {
            case .notEnoughResource: fields["enoughResource"] = .bool(false)
            case .outOfRange, .tooClose, .lineOfSight: fields["inRange"] = .bool(false)
            case .onCooldown, .onGlobalCooldown, .noCharges, .alreadyCasting, .noTarget, .targetDead, .invalidTarget: break
            default: fields["usable"] = .bool(false)
            }
        }
        if let cast = world.castState(of: player), cast.ability == key { fields["active"] = .bool(true) }
        if let definition { fields["tooltip"] = abilityTooltip(definition, key: key, player: player) }
        return .object(fields)
    }

    private func addCooldown(_ fields: inout [String: JSONValue], ability key: String, player: Entity) {
        let timers = world.abilities.timers[player]
        let remaining = world.cooldownRemaining(key, of: player)
        if remaining > 0 {
            fields["cooldown"] = .double(Double(remaining))
            fields["cooldownDuration"] = .double(Double(max(timers?.cooldownDurations[key] ?? world.abilities.ability(key)?.cooldown ?? remaining, remaining)))
        }
        let category = world.abilities.ability(key)?.gcdCategory ?? "global"
        if !category.isEmpty, category != "none", let gcd = timers?.gcd[category], gcd > 0 {
            fields["gcd"] = .double(Double(gcd))
            fields["gcdDuration"] = .double(Double(max(timers?.gcdDurations[category] ?? 1.5, gcd)))
        }
    }

    /// Casts what is in bar `number` (1…5), slot `index`, as if pressed. Returns the failure message ("" when it went).
    @discardableResult
    public func pressSlot(bar number: Int, _ index: Int) -> String {
        guard (1...UIBuildHUD.actionBarCount).contains(number), (0..<12).contains(index), let player = resolvedPlayer else { return "no player" }
        let slot = actionBars[number - 1][index]
        if !slot.item.isEmpty { return useItem(named: slot.item, player: player) }
        guard !slot.ability.isEmpty else { return "" }
        return cast(slot.ability, player: player)
    }

    /// Casts `ability` at the player's target (through the network client when there is one).
    @discardableResult
    public func cast(_ ability: String, player: Entity) -> String {
        let target = world.target(of: player)
        let result = client?.abilities.map { $0.cast(ability, target: target) } ?? world.cast(ability, by: player, target: target)
        if let failure = result.failure {
            showError(failure.message)
            return failure.message
        }
        return ""
    }

    /// A slot's value with its `keybind` label from the keymap (an empty slot shows its key too).
    private func withKeybind(_ value: JSONValue, bar: Int, index: Int) -> JSONValue {
        guard let keybinds, case .object(var fields) = value else { return value }
        fields["keybind"] = .string(keybinds.label(KeybindMap.actionBarAction(bar: bar, slot: index + 1)))
        return .object(fields)
    }

    /// Casts the slots whose keybind actions were pressed this frame (`keybinds` updates first).
    private func handleKeys() {
        checkChatReplies()
        guard let keybinds else { return }
        handleChatKeys(keybinds)
        guard resolvedPlayer != nil else { return }
        for id in keybinds.actionsPressed.sorted() {
            guard let (bar, slot) = Self.actionBarSlot(id) else { continue }
            pressSlot(bar: bar, slot - 1)
        }
    }

    /// The bar (1…5) and slot (1…12) of an action bar keybind action ("actionBar2.slot7").
    static func actionBarSlot(_ action: String) -> (bar: Int, slot: Int)? {
        guard action.hasPrefix("actionBar"), let dot = action.firstIndex(of: ".") else { return nil }
        let bar = Int(action[action.index(action.startIndex, offsetBy: 9)..<dot])
        let rest = action[action.index(after: dot)...]
        guard let bar, rest.hasPrefix("slot"), let slot = Int(rest.dropFirst(4)),
              (1...UIBuildHUD.actionBarCount).contains(bar), (1...12).contains(slot) else { return nil }
        return (bar, slot)
    }

    private func spellbook(_ player: Entity) -> JSONValue {
        var keys = world.get(Caster.self, for: player)?.abilities.map { ($0.ability, $0.rank) } ?? []
        if keys.isEmpty { keys = actionBars.flatMap { $0 }.filter { !$0.ability.isEmpty }.map { ($0.ability, 1) } }
        var seen = Set<String>()
        return .array(keys.compactMap { key, rank in
            guard seen.insert(key).inserted else { return nil }
            let definition = world.abilities.ability(key)
            var fields: [String: JSONValue] = ["ability": .string(key), "name": .string(definition?.name ?? key),
                                               "icon": .string(definition?.icon ?? ""), "rank": .int(Int64(rank)), "rankText": .string("Rank \(rank)")]
            if let definition { fields["tooltip"] = abilityTooltip(definition, key: key, player: player) }
            return .object(fields)
        })
    }

    // MARK: Tooltips

    /// An ability's tooltip: name and rank, cost and range, cast time and cooldown, its
    /// description, and each effect with its formula evaluated against the player's stats.
    public func abilityTooltip(_ base: AbilityDefinition, key: String, player: Entity) -> JSONValue {
        let rank = world.get(Caster.self, for: player)?.rank(of: key) ?? 1
        let d = base.atRank(rank)
        var lines = [HUDTooltipLine(d.name.isEmpty ? key : d.name, right: rank > 1 || !base.ranks.isEmpty ? "Rank \(rank)" : "",
                                    rightColor: "#B0B6C8")]
        let cost = d.cost.map { c in c.percentOfMax ? "\(AbilityFormat.number(c.amount))% \(c.pool)" : "\(AbilityFormat.number(c.amount)) \(c.pool)" }
            .joined(separator: ", ")
        let range = d.range > 0 ? "\(AbilityFormat.number(d.range)) yd range" : ""
        if !cost.isEmpty || !range.isEmpty { lines.append(HUDTooltipLine(cost, right: range)) }
        let castText = d.channel > 0 ? "Channeled (\(AbilityFormat.number(d.channel)) sec)" : d.castTime > 0 ? "\(AbilityFormat.number(d.castTime)) sec cast" : "Instant"
        lines.append(HUDTooltipLine(castText, right: d.cooldown > 0 ? "\(HUDFormat.time(Double(d.cooldown))) cooldown" : ""))
        for effect in d.effects {
            if let text = effectText(effect, definition: d, rank: rank, player: player) { lines.append(HUDTooltipLine(text, color: "#FFD100")) }
        }
        if !d.description.isEmpty { lines.append(HUDTooltipLine(d.description, color: "#FFD100")) }
        return .array(lines.map(\.json))
    }

    /// "Deals 48 frost damage" with the effect's formula evaluated for the player now.
    private func effectText(_ effect: AbilityEffect, definition: AbilityDefinition, rank: Int, player: Entity) -> String? {
        let amount = evaluated(effect, rank: rank, player: player)
        let number = AbilityFormat.number(amount.rounded())
        let school = effect.school.isEmpty ? definition.school : effect.school
        switch effect.type {
        case .damage: return "Deals \(number) \(school) damage"
        case .heal: return "Heals for \(number)"
        case .resource: return amount >= 0 ? "Restores \(number) \(effect.pool)" : "Drains \(AbilityFormat.number(-amount.rounded())) \(effect.pool)"
        case .applyAura:
            let aura = definition.aura(effect.aura)
            return "Applies \(aura?.name ?? effect.aura)" + ((aura?.duration ?? 0) > 0 ? " for \(AbilityFormat.number(aura!.duration)) sec" : "")
        case .interrupt: return "Interrupts the target's spell"
        default: return nil
        }
    }

    private func evaluated(_ effect: AbilityEffect, rank: Int, player: Entity) -> Float {
        guard !effect.formula.isEmpty, let formula = try? StatFormula(effect.formula) else { return effect.amount }
        let attributes = world.get(Attributes.self, for: player)
        return formula.evaluate(base: effect.amount) { name in
            switch name {
            case "amount": return effect.amount
            case "rank": return Float(rank)
            case "stacks": return 1
            default: return attributes?.values[name] ?? attributes?.pool(name)?.current ?? 0
            }
        }
    }

    /// An item's tooltip: its name in its quality's color, binding, slot, stats, requirements
    /// (red when not met), use, sell price, and how it compares to what is equipped in that slot.
    public func itemTooltip(_ d: ItemDefinition, instance: ItemInstance?, player: Entity) -> JSONValue {
        var lines = [HUDTooltipLine(d.name.isEmpty ? d.id : d.name, color: UIBuildHUD.qualityColor(d.quality.rawValue))]
        if d.bind != .none { lines.append(HUDTooltipLine(instance?.boundTo.isEmpty == false ? "Soulbound" : "Binds when \(d.bind == .pickup ? "picked up" : d.bind.rawValue + "ped")")) }
        if d.unique { lines.append(HUDTooltipLine("Unique")) }
        if d.slot != .none, d.slot != .bag { lines.append(HUDTooltipLine(Self.slotName(d.slot.rawValue))) }
        if d.slot == .bag { lines.append(HUDTooltipLine("\(d.bagSlots) Slot Bag")) }
        for stat in d.stats { lines.append(HUDTooltipLine(Self.statText(stat), color: "#1EFF00")) }
        if d.durability > 0 { lines.append(HUDTooltipLine("Durability \(instance?.durability ?? d.durability) / \(d.durability)")) }
        if d.level > 1 {
            let level = Int(world.stat("level", of: player) ?? 1)
            lines.append(HUDTooltipLine("Requires Level \(d.level)", color: level < d.level ? "#FF3B30" : ""))
        }
        if !d.classes.isEmpty {
            let mine = world.get(Inventory.self, for: player)?.characterClass ?? ""
            lines.append(HUDTooltipLine("Classes: \(d.classes.map(\.capitalized).joined(separator: ", "))",
                                        color: !mine.isEmpty && !d.classes.contains(mine) ? "#FF3B30" : ""))
        }
        if !d.useAbility.isEmpty {
            let use = world.abilities.ability(d.useAbility)
            let text = use.flatMap { u in u.effects.compactMap { effectText($0, definition: u, rank: 1, player: player) }.first } ?? use?.name ?? d.useAbility
            lines.append(HUDTooltipLine("Use: \(text)", color: "#1EFF00"))
        }
        if !d.description.isEmpty { lines.append(HUDTooltipLine("\"\(d.description)\"", color: "#FFD100")) }
        if d.sellPrice > 0 { lines.append(HUDTooltipLine("Sell price: \(UIBuildHUD.moneyText(d.sellPrice))", color: "#D8D8D8")) }
        // Comparison with the equipped item.
        if d.slot != .none, d.slot != .bag, let inventory = world.get(Inventory.self, for: player) {
            let slots = d.slot.equipmentSlots(bagSlots: inventory.bagSlotCount)
            if let equipped = slots.compactMap({ inventory.equipment[$0] }).first, equipped.id != instance?.id,
               let other = world.items.definition(equipped.item, table: inventory.table) {
                lines.append(HUDTooltipLine("Compared to equipped \(other.name.isEmpty ? other.id : other.name):", color: "#B0B6C8"))
                var mine: [String: Float] = [:], theirs: [String: Float] = [:]
                for stat in d.stats where stat.kind == .add { mine[stat.stat, default: 0] += stat.value }
                for stat in other.stats where stat.kind == .add { theirs[stat.stat, default: 0] += stat.value }
                for stat in Set(mine.keys).union(theirs.keys).sorted() {
                    let change = (mine[stat] ?? 0) - (theirs[stat] ?? 0)
                    guard change != 0 else { continue }
                    lines.append(HUDTooltipLine("\(change > 0 ? "+" : "")\(AbilityFormat.number(change)) \(Self.statName(stat))",
                                                color: change > 0 ? "#1EFF00" : "#FF3B30"))
                }
            }
        }
        return .array(lines.map(\.json))
    }

    static func statName(_ stat: String) -> String {
        var words: [String] = []
        var current = ""
        for c in stat {
            if c.isUppercase, !current.isEmpty { words.append(current); current = "" }
            current.append(c)
        }
        if !current.isEmpty { words.append(current) }
        return words.map { $0.prefix(1).uppercased() + $0.dropFirst() }.joined(separator: " ")
    }

    static func statText(_ stat: ItemStat) -> String {
        let number = AbilityFormat.number(stat.value)
        switch stat.kind {
        case .add: return "\(stat.value < 0 ? "" : "+")\(number) \(statName(stat.stat))"
        case .percent: return "\(stat.value < 0 ? "" : "+")\(number)% \(statName(stat.stat))"
        case .multiply: return "\(statName(stat.stat)) x\(number)"
        case .override: return "\(statName(stat.stat)) = \(number)"
        }
    }

    static func slotName(_ slot: String) -> String {
        switch slot {
        case "oneHand": "One-Hand"
        case "twoHand": "Two-Hand"
        case "mainHand": "Main Hand"
        case "offHand": "Off Hand"
        default: statName(slot)
        }
    }

    // MARK: Items

    private func count(of item: String, in inventory: Inventory) -> Int {
        inventory.containers.reduce(0) { sum, container in sum + container.slots.reduce(0) { $0 + ($1?.item == item ? $1!.count : 0) } }
    }

    private func itemCell(_ instance: ItemInstance?, location: String, extra: [String: JSONValue] = [:], inventory: Inventory,
                          player: Entity) -> JSONValue {
        var fields = extra
        fields["location"] = .string(location)
        guard let instance else {
            fields["empty"] = .bool(true)
            return .object(fields)
        }
        let definition = world.items.definition(instance.item, table: inventory.table)
        fields["item"] = .string(instance.item)
        fields["instance"] = .int(Int64(bitPattern: instance.id))
        fields["name"] = .string(definition?.name ?? instance.item)
        fields["icon"] = .string(definition?.icon ?? "")
        fields["quality"] = .string(definition?.quality.rawValue ?? "common")
        fields["count"] = .int(Int64(instance.count))
        fields["equippable"] = .bool(definition.map { $0.slot != .none } ?? false)
        if let definition { fields["tooltip"] = itemTooltip(definition, instance: instance, player: player) }
        return .object(fields)
    }

    private func bags(_ inventory: Inventory, player: Entity) -> JSONValue {
        var cells: [JSONValue] = []
        for (c, container) in inventory.containers.enumerated() {
            for (k, instance) in container.slots.enumerated() {
                cells.append(itemCell(instance, location: "\(c):\(k)", inventory: inventory, player: player))
            }
        }
        return .array(cells)
    }

    private func equipment(_ inventory: Inventory, player: Entity) -> JSONValue {
        .array(inventory.allEquipmentSlots.map { slot in
            itemCell(inventory.equipment[slot], location: slot, extra: ["slot": .string(slot)], inventory: inventory, player: player)
        })
    }

    private func stats(_ player: Entity) -> JSONValue {
        guard let attributes = world.get(Attributes.self, for: player) else { return .array([]) }
        return .array(attributes.values.keys.sorted().map { stat in
            let display = world.statBreakdown(stat, of: player)?.display ?? Self.statName(stat)
            return .object(["stat": .string(stat), "name": .string(display.isEmpty ? Self.statName(stat) : display),
                            "value": .string(AbilityFormat.number(((attributes.values[stat] ?? 0) * 10).rounded() / 10))])
        })
    }

    // MARK: Loot, rolls, vendors

    private func loot(_ player: Entity) -> JSONValue {
        let inventory = world.get(Inventory.self, for: player)
        let table = inventory?.table ?? ""
        func row(_ index: Int, _ instance: ItemInstance, locked: Bool, personal: Bool) -> JSONValue {
            let definition = world.items.definition(instance.item, table: table)
            let name = definition?.name ?? instance.item
            var fields: [String: JSONValue] = ["index": .int(Int64(index)), "item": .string(instance.item), "name": .string(name),
                                               "label": .string(instance.count > 1 ? "\(instance.count) x \(name)" : name),
                                               "icon": .string(definition?.icon ?? ""), "quality": .string(definition?.quality.rawValue ?? "common"),
                                               "count": .int(Int64(instance.count)), "locked": .bool(locked), "personal": .bool(personal)]
            if let definition { fields["tooltip"] = itemTooltip(definition, instance: instance, player: player) }
            if locked { fields["color"] = .string("#8A8A8A") }
            return .object(fields)
        }
        if let window = client?.loot?.window, !window.closed {
            return .object(["open": .bool(true), "money": .int(Int64(window.money)), "moneyText": .string(UIBuildHUD.moneyText(window.money)),
                            "items": .array(window.items.map { row(Int($0.index), $0.item, locked: $0.locked, personal: $0.personal) })])
        }
        guard client == nil, let corpse = lootCorpse, world.isAlive(corpse), let loot = world.get(Loot.self, for: corpse) else {
            return .object(["open": .bool(false), "items": .array([])])
        }
        let view = loot.view(for: owner)
        let shared = loot.items.count
        return .object(["open": .bool(true), "money": .int(Int64(loot.money)), "moneyText": .string(UIBuildHUD.moneyText(loot.money)),
                        "items": .array(view.enumerated().map { row($0.offset, $0.element, locked: loot.locked.contains($0.element.id),
                                                                     personal: $0.offset >= shared) })])
    }

    private func rolls(_ player: Entity) -> JSONValue {
        let table = world.get(Inventory.self, for: player)?.table ?? ""
        var rows: [JSONValue] = []
        func row(_ id: UInt32, item: String, count: Int, quality: ItemQuality, remaining: Double, timeout: Double) {
            let definition = world.items.definition(item, table: table)
            var canNeed = true
            if let classes = definition?.classes, !classes.isEmpty, let mine = world.get(Inventory.self, for: player)?.characterClass {
                canNeed = classes.contains(mine)
            }
            var fields: [String: JSONValue] = ["roll": .int(Int64(id)), "item": .string(item), "name": .string(definition?.name ?? item),
                                               "icon": .string(definition?.icon ?? ""), "quality": .string(quality.rawValue), "count": .int(Int64(count)),
                                               "remaining": .double(max(remaining, 0)), "timeout": .double(timeout), "canNeed": .bool(canNeed),
                                               "choice": .string(rollChoices[id] ?? "")]
            if let definition { fields["tooltip"] = itemTooltip(definition, instance: nil, player: player) }
            rows.append(.object(fields))
        }
        if let lootClient = client?.loot {
            for (id, start) in lootClient.rolls.sorted(by: { $0.key < $1.key }) where lootClient.finished[id] == nil {
                let seen = rollSeen[id] ?? clock
                rollSeen[id] = seen
                row(id, item: start.item, count: Int(start.count), quality: start.quality, remaining: start.timeout - (clock - seen), timeout: start.timeout)
            }
        } else {
            let mine = owner
            for roll in world.loot.rolls.values.sorted(by: { $0.id < $1.id }) where roll.eligible.contains(mine) {
                if let choice = roll.choices[mine] { rollChoices[roll.id] = choice.rawValue }
                row(roll.id, item: roll.item, count: roll.count, quality: roll.quality, remaining: roll.expires - world.loot.time,
                    timeout: roll.expires - roll.started)
            }
        }
        return .array(rows)
    }

    private func vendor(_ player: Entity) -> JSONValue {
        let table = world.get(Inventory.self, for: player)?.table ?? ""
        func offerRow(index: Int, item: String, count: Int, price: Int, left: Int, currencies: [String: Int] = [:], cost: [ItemGrant] = []) -> JSONValue {
            let definition = world.items.definition(item, table: table)
            let name = definition?.name ?? item
            // Money (when any), then other currencies and cost items.
            var priceParts = price > 0 || (currencies.isEmpty && cost.isEmpty) ? [UIBuildHUD.moneyText(price)] : []
            priceParts += currencies.sorted { $0.key < $1.key }.map { "\($0.value) \(Self.currencyName($0.key))" }
            priceParts += cost.map { "\($0.count) \(world.items.definition($0.item, table: table)?.displayName ?? $0.item)" }
            var fields: [String: JSONValue] = ["index": .int(Int64(index)), "item": .string(item), "name": .string(count > 1 ? "\(count) x \(name)" : name),
                                               "icon": .string(definition?.icon ?? ""), "quality": .string(definition?.quality.rawValue ?? "common"),
                                               "price": .int(Int64(price)), "priceText": .string(priceParts.joined(separator: ", ")),
                                               "stockText": .string(left < 0 ? "" : "\(left)")]
            if let definition { fields["tooltip"] = itemTooltip(definition, instance: nil, player: player) }
            if left == 0 { fields["color"] = .string("#8A8A8A") }
            return .object(fields)
        }
        func buybackRow(_ index: Int, _ entry: VendorBuyback) -> JSONValue {
            let definition = world.items.definition(entry.item.item, table: table)
            return .object(["index": .int(Int64(index)), "item": .string(entry.item.item), "name": .string(definition?.name ?? entry.item.item),
                            "icon": .string(definition?.icon ?? ""), "quality": .string(definition?.quality.rawValue ?? "common"),
                            "priceText": .string(UIBuildHUD.moneyText(entry.price))])
        }
        if let window = client?.vendors?.window, !window.closed {
            return .object(["open": .bool(true), "name": .string(window.name), "greeting": .string(window.greeting),
                            "repairCost": .int(Int64(window.repairCost)), "repairText": .string(UIBuildHUD.moneyText(window.repairCost)),
                            "offers": .array(window.offers.map { offerRow(index: $0.index, item: $0.item.item, count: $0.item.count, price: $0.item.price, left: $0.left,
                                                                                  currencies: $0.item.currencies, cost: $0.item.cost) }),
                            "buyback": .array(window.buyback.enumerated().map { buybackRow($0.offset, $0.element) })])
        }
        guard client == nil, let vendor = vendorEntity, world.isAlive(vendor), world.get(Vendor.self, for: vendor) != nil else {
            return .object(["open": .bool(false), "offers": .array([]), "buyback": .array([])])
        }
        let repair = world.repairCost(of: player, at: vendor) ?? 0
        let file = world.get(Vendor.self, for: vendor).flatMap { world.vendors.definition($0.file) }
        return .object(["open": .bool(true), "name": .string(file?.name ?? world.abilityDisplayName(vendor)),
                        "greeting": .string(file?.greeting ?? ""), "repairCost": .int(Int64(repair)),
                        "repairText": .string(UIBuildHUD.moneyText(repair)),
                        "offers": .array(world.vendorOffers(of: vendor).map { offerRow(index: $0.index, item: $0.item.item, count: $0.item.count, price: $0.item.price, left: $0.left,
                                                                                  currencies: $0.item.currencies, cost: $0.item.cost) }),
                        "buyback": .array(world.vendorBuyback(for: player).enumerated().map { buybackRow($0.offset, $0.element) })])
    }

    // MARK: Crafting

    /// "12.5" or "60".
    static func weightText(_ value: Double) -> String {
        let tenths = (value * 10).rounded() / 10
        return tenths == tenths.rounded() ? String(Int(tenths)) : String(tenths)
    }

    /// "valeTokens" → "Vale Tokens".
    static func currencyName(_ currency: String) -> String {
        var out = ""
        for c in currency {
            if c.isUppercase, !out.isEmpty { out.append(" ") }
            out.append(out.isEmpty ? Character(c.uppercased()) : c)
        }
        return out
    }

    private func craftingValue(_ player: Entity) -> JSONValue {
        let inventory = world.get(Inventory.self, for: player)
        let table = inventory?.table ?? ""
        let station = craftingStation.flatMap { world.isAlive($0) ? $0 : nil }
        func itemsText(_ grants: [ItemGrant]) -> String {
            grants.map { "\($0.count > 1 ? "\($0.count) " : "")\(world.items.definition($0.item, table: table)?.displayName ?? $0.item)" }
                .joined(separator: ", ")
        }
        let recipes: [JSONValue] = world.recipes(for: player, at: station).map { recipe in
            var takes = recipe.inputs.isEmpty ? "" : itemsText(recipe.inputs)
            if recipe.money > 0 { takes += (takes.isEmpty ? "" : ", ") + UIBuildHUD.moneyText(recipe.money) }
            for (name, amount) in recipe.currencies.sorted(by: { $0.key < $1.key }) {
                takes += (takes.isEmpty ? "" : ", ") + "\(amount) \(Self.currencyName(name))"
            }
            // On a network client the world mirrors the server's inventory, so the check is the server's (but for jobs).
            var problem = world.craftingProblem(recipe.id, station: station, by: player)
            if problem?.failure == .busy { problem = nil }
            let icon = recipe.icon.isEmpty ? recipe.outputs.first.flatMap { world.items.definition($0.item, table: table)?.icon } ?? "" : recipe.icon
            var fields: [String: JSONValue] = ["recipe": .string(recipe.id), "name": .string(recipe.displayName), "icon": .string(icon),
                                               "category": .string(recipe.category), "inputsText": .string(takes),
                                               "outputsText": .string(itemsText(recipe.outputs)),
                                               "timeText": .string(recipe.time > 0 ? "\(AbilityFormat.number(Float(recipe.time)))s" : ""),
                                               "can": .bool(problem == nil), "reason": .string(problem?.message ?? "")]
            if problem != nil { fields["color"] = .string("#8A8A8A") }
            var tooltip: [JSONValue] = [.object(["text": .string(recipe.displayName)])]
            if !recipe.description.isEmpty { tooltip.append(.object(["text": .string(recipe.description), "color": .string("#D8D8D8")])) }
            tooltip.append(.object(["text": .string("Makes \(itemsText(recipe.outputs))")]))
            if !takes.isEmpty { tooltip.append(.object(["text": .string("Takes \(takes)"), "color": .string("#D8D8D8")])) }
            if !recipe.station.isEmpty { tooltip.append(.object(["text": .string("Requires a \(recipe.station)"), "color": .string("#D8D8D8")])) }
            if let problem { tooltip.append(.object(["text": .string(problem.message), "color": .string("#FF5A4A")])) }
            fields["tooltip"] = .array(tooltip)
            return .object(fields)
        }
        var out: [String: JSONValue] = ["open": .bool(isOpen("crafting")), "recipes": .array(recipes), "crafting": .bool(false)]
        let kind = station.flatMap { world.get(CraftingStation.self, for: $0)?.kind } ?? ""
        out["station"] = .string(kind)
        out["stationText"] = .string(kind.isEmpty ? "" : " (\(Self.currencyName(kind)))")
        var job: (recipe: String, left: Int, done: Int, progress: Double)?
        if let mirror = client?.inventory?.crafting {
            if mirror.crafting { job = (mirror.recipe, mirror.left, mirror.done, mirror.time > 0 ? min(1, mirror.elapsed / mirror.time) : 1) }
        } else if let local = world.craftingJob(of: player) {
            job = (local.recipe, local.left, local.done, local.progress)
        }
        if let job {
            let name = world.recipe(job.recipe, for: player, at: station)?.displayName ?? job.recipe
            out["crafting"] = .bool(true)
            out["recipe"] = .string(job.recipe)
            out["name"] = .string(name)
            out["progress"] = .double(job.progress)
            out["left"] = .int(Int64(job.left))
            out["done"] = .int(Int64(job.done))
            out["statusText"] = .string(job.done > 0 ? "\(name): \(job.done) done, \(job.left) to go" : "\(name): \(job.left) to go")
        }
        return .object(out)
    }

    /// Opens the crafting window (at `station`, whose kind and own recipes then apply).
    public func openCrafting(_ station: Entity? = nil) {
        craftingStation = station
        openWindow("crafting")
        openWindow("bags")
    }

    public func closeCrafting() {
        craftingStation = nil
        closeWindow("crafting")
    }

    /// Crafts `recipe` `quantity` times (0: as many as the bags allow) at the open station.
    private func craft(_ recipe: String, quantity: Int, player: Entity) {
        var times = max(1, quantity)
        if quantity == 0, let r = world.recipe(recipe, for: player, at: craftingStation), let inventory = world.get(Inventory.self, for: player) {
            times = r.inputs.map { input in
                inventory.bagItems.reduce(0) { $0 + ($1.item.item == input.item ? $1.item.count : 0) } / max(1, input.count)
            }.min() ?? 1
            times = max(1, min(times, 100))
        }
        let station = craftingStation.flatMap { world.isAlive($0) ? $0 : nil }
        if let inventory = client?.inventory {
            inventory.craft(recipe, quantity: times, station: station.flatMap { world.id(of: $0) })
        } else {
            report(world.startCrafting(recipe, quantity: times, station: station, by: player))
        }
    }

    private func cancelCraft() {
        if let inventory = client?.inventory { inventory.cancelCraft() } else if let player = resolvedPlayer { report(world.cancelCrafting(by: player)) }
    }

    // MARK: Quests

    private func questValues() -> (JSONValue, JSONValue, JSONValue) {
        let record = client?.quests?.record ?? (owner.isEmpty ? nil : world.questRecord(owner))
        guard let record else { return (.array([]), .array([]), .object([:])) }
        var rows: [JSONValue] = [], tracker: [JSONValue] = []
        var selected: JSONValue = .object([:])
        if selectedQuest.isEmpty || !record.log.contains(where: { $0.quest == selectedQuest }) { selectedQuest = record.log.first?.quest ?? "" }
        for progress in record.log {
            let definition = world.quests.definition(progress.quest)
            let title = definition?.title.isEmpty == false ? definition!.title : progress.quest
            var objectives: [String] = []
            var done = 0, total = 0
            for (k, objective) in (definition?.objectives ?? []).enumerated() {
                let have = progress.counts.indices.contains(k) ? progress.counts[k] : 0
                done += min(have, objective.count)
                total += objective.count
                let label = objective.text.isEmpty ? (objective.target.isEmpty ? objective.item : objective.target) : objective.text
                objectives.append("\(label): \(min(have, objective.count))/\(objective.count)")
            }
            let status = progress.status.rawValue
            let progressText = progress.status == .ready ? "Done" : progress.status == .failed ? "Failed" : total > 0 ? "\(done)/\(total)" : ""
            rows.append(.object(["quest": .string(progress.quest), "title": .string(title), "status": .string(status),
                                 "progress": .string(progressText), "selected": .bool(progress.quest == selectedQuest),
                                 "color": .string(progress.status == .ready ? "#7CFC00" : progress.status == .failed ? "#FF5A4A" : "")]))
            tracker.append(.object(["text": .string(title), "quest": .string(progress.quest),
                                    "color": .string(progress.status == .ready ? "#7CFC00" : "#FFD100")]))
            for line in objectives { tracker.append(.object(["text": .string("   " + line), "quest": .string(progress.quest)])) }
            if progress.quest == selectedQuest {
                selected = .object(["quest": .string(progress.quest), "title": .string(title),
                                    "description": .string(definition?.description ?? ""), "objectives": .string(objectives.joined(separator: "\n")),
                                    "status": .string(status)])
            }
        }
        return (.array(rows), .array(tracker), selected)
    }

    // MARK: Nameplates

    private func cameraEntity() -> Entity? {
        if let camera, world.isAlive(camera) { return camera }
        var found: Entity?
        world.query(Camera.self) { entity, _ in if found == nil { found = entity } }
        return found
    }

    private func nameplates(player: Entity?) -> JSONValue {
        guard let cameraEntity = cameraEntity(), screenSize.x > 0, screenSize.y > 0,
              let view = SceneView(camera: cameraEntity, in: world, aspect: screenSize.x / screenSize.y) else {
            nameplateStats = (0, 0)
            return .array([])
        }
        let projection = ViewportProjection(view, size: screenSize)
        let eye = view.eye
        let range2 = nameplateRange * nameplateRange
        let target = player.flatMap { world.target(of: $0) }
        var candidates: [(entity: Entity, point: WorldScreenPoint)] = []
        var considered = 0
        world.query(Health.self) { entity, health in
            guard entity != player else { return }
            considered += 1
            let m = world.worldMatrix(of: entity)
            let position = Vec3(m.c3.x, m.c3.y, m.c3.z)
            let d = position - eye
            guard (d * d).sum() <= range2 else { return }
            if !friendlyNameplates, let player, world.reaction(player, entity) == .friendly { return }
            let head = position + Vec3(0, (m.c1.y > 0 ? m.c1.y : 1) * 2.1, 0)
            guard let point = projection.screenPoint(of: head), point.depth > 0,
                  point.position.x > -60, point.position.x < screenSize.x + 60, point.position.y > -40, point.position.y < screenSize.y + 40 else { return }
            if health.dead, world.get(Loot.self, for: entity) == nil { return }
            candidates.append((entity, point))
        }
        // The nearest `maxNameplates`, drawn far to near.
        candidates.sort { $0.point.distance < $1.point.distance }
        if candidates.count > maxNameplates { candidates.removeLast(candidates.count - maxNameplates) }
        candidates.reverse()
        nameplateStats = (candidates.count, considered)
        return .array(candidates.map { entity, point in
            let health = world.get(Health.self, for: entity)
            let scale = WorldUIScaling.scale(distance: point.distance, reference: 12, range: 0.6...1.1)
            var fields: [String: JSONValue] = [
                "entity": .entity(entity), "x": .double(Double(point.position.x / screenSize.x)), "y": .double(Double(point.position.y / screenSize.y)),
                "name": .string(world.get(Name.self, for: entity)?.value ?? ""), "health": .double(Double(health?.current ?? 0)),
                "healthMax": .double(Double(health?.max ?? 1)), "scale": .double(Double(scale)),
                "alpha": .double(Double(entity == target ? 1 : 0.35 + 0.65 * WorldUIScaling.fade(distance: point.distance, range: (nameplateRange * 0.6)...nameplateRange))),
                "targeted": .bool(entity == target), "distance": .double(Double(point.distance)),
            ]
            if let player { fields["reaction"] = .string(world.reaction(player, entity).rawValue) }
            if let level = world.stat("level", of: entity) ?? world.get(VisibleStats.self, for: entity)?.values["level"] { fields["level"] = .int(Int64(level)) }
            if let cast = castValue(entity) { fields["cast"] = cast }
            return .object(fields)
        })
    }

    // MARK: Dialogs

    /// Shows a confirm dialog (the `dialog` value) and calls `answer` with the player's choice.
    public func confirm(_ title: String, text: String = "", confirm: String = "OK", cancel: String = "Cancel", answer: @escaping (Bool) -> Void) {
        showDialog(["title": .string(title), "text": .string(text), "confirm": .string(confirm), "cancel": .string(cancel)]) { ok, _ in answer(ok) }
    }

    /// Shows a text-input dialog and calls `answer` with the text (nil when cancelled).
    public func prompt(_ title: String, text: String = "", placeholder: String = "", initial: String = "", confirm: String = "OK",
                       answer: @escaping (String?) -> Void) {
        showDialog(["title": .string(title), "text": .string(text), "input": .bool(true), "placeholder": .string(placeholder),
                    "default": .string(initial), "confirm": .string(confirm), "cancel": .string("Cancel")]) { ok, text in answer(ok ? text : nil) }
    }

    private func showDialog(_ fields: [String: JSONValue], answer: @escaping (Bool, String) -> Void) {
        dialog?.answer(false, "")
        let id = "dialog\(nextDialog)"
        nextDialog += 1
        var fields = fields
        fields["id"] = .string(id)
        dialog = (id, .object(fields), answer)
    }

    /// The dialog shown now (nil: none).
    public var dialogValue: JSONValue? { dialog?.value }

    // MARK: Events

    /// Acts on a HUD event (the layouts' HUD widgets and the default layouts' buttons).
    public func handle(_ event: UIBuildEvent) {
        if let value = event.value, let action = value["action"].map(UIBuild.display), value["bind"] != nil {
            if handleHUD(action: action, value: value) { return }
        } else if handleButton(event.name) {
            return
        }
        onEvent?(event)
    }

    private func handleButton(_ name: String) -> Bool {
        switch name {
        case "toggleBags": toggleWindow("bags")
        case "toggleCharacter": toggleWindow("character")
        case "toggleQuestLog": toggleWindow("questLog")
        case "toggleSpellbook": toggleWindow("spellbook")
        case "toggleCombatLog": toggleWindow("combatLog")
        case "toggleMap": toggleWindow("map")
        case "closeMap": closeWindow("map")
        case "closeBags": closeWindow("bags")
        case "closeCharacter": closeWindow("character")
        case "closeQuestLog": closeWindow("questLog")
        case "closeSpellbook": closeWindow("spellbook")
        case "closeCombatLog": closeWindow("combatLog")
        case "closeLoot": closeLoot()
        case "toggleCrafting": if isOpen("crafting") { closeCrafting() } else { openCrafting(craftingStation) }
        case "closeCrafting": closeCrafting()
        case "cancelCraft": cancelCraft()
        case "closeVendor": closeVendor()
        case "sortBags":
            if let inventory = client?.inventory { inventory.sort() } else if let player = resolvedPlayer { report(world.sortInventory(of: player)) }
        case "lootMoney": takeLootMoney()
        case "repair":
            if let vendors = client?.vendors { vendors.repair() } else if let player = resolvedPlayer, let vendor = vendorEntity {
                report(world.repairAtVendor(vendor, by: player))
            }
        case "abandonQuest":
            let quest = selectedQuest
            guard !quest.isEmpty else { return true }
            let title = world.quests.definition(quest)?.title ?? quest
            confirm("Abandon \(title)?", text: "Its progress will be lost.", confirm: "Abandon") { [weak self] ok in
                guard ok, let self else { return }
                if let quests = client?.quests { quests.abandon(quest) } else if let player = resolvedPlayer { _ = world.abandonQuest(quest, by: player) }
            }
        case "shareQuest":
            if let quests = client?.quests { quests.share(selectedQuest) } else if let player = resolvedPlayer { _ = world.shareQuest(selectedQuest, by: player) }
        case "logFilterAll": logFilter = ""
        case "logFilterDamage": logFilter = "category:damage"
        case "logFilterHealing": logFilter = "category:heal"
        case "logFilterAuras": logFilter = "category:aura"
        default: return false
        }
        return true
    }

    private func report(_ result: ItemResult) {
        if let failure = result.failure { showError(result.message.isEmpty ? "\(failure)" : result.message) }
    }

    private func entity(_ value: JSONValue?) -> Entity? {
        if case .entity(let entity)? = value, world.isAlive(entity) { return entity }
        return nil
    }

    private static func location(_ value: JSONValue) -> ItemLocation? {
        ItemLocation(text: value.text("location"))
    }

    private func handleHUD(action: String, value: JSONValue) -> Bool {
        let type = value.text("type"), bind = value.text("bind")
        if type == "chatBox" { return handleChat(action: action, value: value) }
        if value.flag("shift"), action == UIBuildHUD.use, linkInChat(value) { return true }
        guard let player = resolvedPlayer else { return false }
        switch (type, action) {
        case ("actionBar", UIBuildHUD.use), ("actionBar", UIBuildHUD.alternate):
            guard let bar = Int(bind.dropFirst("actionBar".count)) else { return false }
            pressSlot(bar: bar, Int(value.number("index") ?? -1))
        case ("minimap", _), ("worldMap", _):
            return map.handle(action: action, value: value, hud: self, player: player)
        case ("unitFrame", _), ("unitGrid", _), ("nameplates", _):
            guard let unit = entity(value["entity"]) else { return true }
            if world.get(Health.self, for: unit)?.dead == true, world.get(Loot.self, for: unit) != nil, action == UIBuildHUD.alternate || type == "nameplates" {
                openLoot(unit)
            } else if action == UIBuildHUD.alternate, world.get(Vendor.self, for: unit) != nil {
                openVendor(unit)
            } else if action == UIBuildHUD.alternate, world.get(CraftingStation.self, for: unit) != nil {
                openCrafting(unit)
            } else {
                setTarget(unit, focus: false, player: player)
            }
        case (_, UIBuildHUD.drop):
            guard let from = value["from"], let to = value["to"] else { return true }
            drop(from: from, to: to, player: player)
        case (_, UIBuildHUD.dropOutside):
            guard let from = value["from"] else { return true }
            dropOutside(from, player: player)
        case ("itemGrid", UIBuildHUD.alternate):
            guard let location = Self.location(value), !value.flag("empty") else { return true }
            if vendorIsOpen, !location.isEquipment { sell(location, player: player) }
            else if location.isEquipment { unequip(location.equipment, player: player) }
            else if value.flag("equippable") { equip(location, player: player) }
            else { useItem(at: location, player: player) }
        case ("list", UIBuildHUD.use), ("list", UIBuildHUD.alternate):
            let index = Int(value.number("index") ?? -1)
            switch bind {
            case "vendor.offers": buy(index, player: player)
            case "vendor.buyback": buyBack(index, player: player)
            case "loot.items": takeLoot(index, player: player)
            case "crafting.recipes":
                // Click: one; right-click: as many as the materials allow.
                if !value.text("recipe").isEmpty { craft(value.text("recipe"), quantity: action == UIBuildHUD.alternate ? 0 : 1, player: player) }
            case "quests", "questTracker": if !value.text("quest").isEmpty { selectedQuest = value.text("quest") }
            case "spellbook": if !value.text("ability").isEmpty { cast(value.text("ability"), player: player) }
            default: return false
            }
        case ("rollFrame", UIBuildHUD.need), ("rollFrame", UIBuildHUD.greed), ("rollFrame", UIBuildHUD.pass):
            guard let id = value.number("roll").map({ UInt32($0) }), let choice = LootChoice(rawValue: action) else { return true }
            rollChoices[id] = action
            if let loot = client?.loot { loot.choose(id, choice) } else { report(world.chooseLoot(roll: id, choice, by: player)) }
        case ("dialog", UIBuildHUD.confirm), ("dialog", UIBuildHUD.cancel):
            guard let current = dialog, value.text("id") == current.id || value.text("id").isEmpty else { return true }
            dialog = nil
            current.answer(action == UIBuildHUD.confirm, value.text("text"))
        default:
            return false
        }
        return true
    }

    private func setTarget(_ unit: Entity, focus: Bool, player: Entity) {
        if let targets = client?.targets { _ = targets.setTarget(unit, focus: focus) } else { _ = world.setTarget(unit, for: player, focus: focus) }
    }

    /// Moves what was dragged (`from`, a HUD event's cell) onto `to`.
    private func drop(from: JSONValue, to: JSONValue, player: Entity) {
        let fromBind = from.text("bind"), toBind = to.text("bind")
        let toType = to.text("type")
        // Onto an action bar: put the ability or item there (a bar slot dragged swaps).
        if toType == "actionBar", let bar = Int(toBind.dropFirst("actionBar".count)) {
            let index = Int(to.number("index") ?? 0)
            let slot = GameplayHUDSlot(ability: from.text("ability"), item: from.text("ability").isEmpty ? from.text("item") : "")
            guard !slot.isEmpty else { return }
            if from.text("type") == "actionBar", let fromBar = Int(fromBind.dropFirst("actionBar".count)) {
                let previous = actionBars[bar - 1][index]
                setSlot(bar: fromBar, Int(from.number("index") ?? 0), previous)
            }
            setSlot(bar: bar, index, slot)
            return
        }
        guard let source = Self.location(from) else { return }
        if toBind.hasPrefix("vendor") {
            if !source.isEquipment { sell(source, player: player) }
            return
        }
        guard let destination = Self.location(to) else { return }
        if let inventory = client?.inventory {
            inventory.move(from: source, to: destination)
        } else {
            report(world.moveItem(from: source, to: destination, in: player))
        }
    }

    private func dropOutside(_ from: JSONValue, player: Entity) {
        let type = from.text("type")
        if type == "actionBar", let bar = Int(from.text("bind").dropFirst("actionBar".count)) {
            setSlot(bar: bar, Int(from.number("index") ?? 0), GameplayHUDSlot())
            return
        }
        guard type == "itemGrid", let location = Self.location(from) else { return }
        let name = from.text("name")
        confirm("Destroy \(name)?", text: "It will be gone for good.", confirm: "Destroy") { [weak self] ok in
            guard ok, let self else { return }
            if let inventory = client?.inventory { inventory.destroy(at: location) } else { report(world.destroyItem(at: location, in: player)) }
        }
    }

    private func equip(_ location: ItemLocation, player: Entity) {
        if let inventory = client?.inventory { inventory.equip(from: location) } else { report(world.equipItem(from: location, in: player)) }
    }

    private func unequip(_ slot: String, player: Entity) {
        if let inventory = client?.inventory { inventory.unequip(slot) } else { report(world.unequipItem(slot, in: player)) }
    }

    private func useItem(at location: ItemLocation, player: Entity) {
        let target = world.target(of: player)
        if let inventory = client?.inventory { inventory.use(at: location, target: target.flatMap { world.id(of: $0) }) }
        else { report(world.useItem(at: location, target: target, by: player)) }
    }

    @discardableResult
    private func useItem(named item: String, player: Entity) -> String {
        guard let inventory = world.get(Inventory.self, for: player) else { return "no inventory" }
        for (c, container) in inventory.containers.enumerated() {
            for (k, instance) in container.slots.enumerated() where instance?.item == item {
                useItem(at: .bag(c, k), player: player)
                return ""
            }
        }
        showError("You have none left")
        return "You have none left"
    }

    // MARK: Windows

    private var vendorIsOpen: Bool {
        if let window = client?.vendors?.window { return !window.closed }
        return vendorEntity != nil
    }

    /// Opens a window by name (see `windowLayouts`); returns its view.
    @discardableResult
    public func openWindow(_ name: String) -> UIBuildView? {
        if let view = windows[name], view.parent != nil { return view }
        guard let layer else { return nil }
        var view: UIBuildView?
        if let path = windowLayouts[name] { view = layer.show(path, order: 20) }
        if view == nil, let preset = UIBuild.mmoWindows[name].flatMap(UIBuild.preset) { view = layer.show(preset, order: 20) }
        windows[name] = view
        return view
    }

    public func closeWindow(_ name: String) {
        guard let view = windows.removeValue(forKey: name) else { return }
        layer?.hide(view)
    }

    public func toggleWindow(_ name: String) {
        if let view = windows[name], view.parent != nil { closeWindow(name) } else { openWindow(name) }
    }

    /// Whether window `name` is open.
    public func isOpen(_ name: String) -> Bool { windows[name]?.parent != nil }

    /// Opens a corpse's loot window.
    public func openLoot(_ corpse: Entity) {
        if let loot = client?.loot, let id = world.id(of: corpse) { loot.open(id) } else { lootCorpse = corpse }
        openWindow("loot")
    }

    public func closeLoot() {
        if let loot = client?.loot { loot.close() }
        lootCorpse = nil
        closeWindow("loot")
    }

    private func takeLoot(_ index: Int, player: Entity) {
        if let inventory = client?.inventory, let corpse = client?.loot?.window?.corpse {
            inventory.loot(from: corpse, index: index)
        } else if let corpse = lootCorpse {
            report(world.lootItem(from: corpse, index: index, by: player))
        }
    }

    private func takeLootMoney() {
        if let loot = client?.loot, let corpse = loot.window?.corpse { loot.takeMoney(corpse) }
        else if let player = resolvedPlayer, let corpse = lootCorpse { report(world.lootMoney(from: corpse, by: player)) }
    }

    /// Opens a vendor's window (and the bags beside it).
    public func openVendor(_ vendor: Entity) {
        if let vendors = client?.vendors, let id = world.id(of: vendor) { vendors.open(id) } else { vendorEntity = vendor }
        openWindow("vendor")
        openWindow("bags")
    }

    public func closeVendor() {
        if let vendors = client?.vendors { vendors.close() }
        vendorEntity = nil
        closeWindow("vendor")
    }

    private func buy(_ index: Int, player: Entity) {
        if let vendors = client?.vendors { vendors.buy(index) } else if let vendor = vendorEntity { report(world.buyFromVendor(vendor, index: index, by: player)) }
    }

    private func buyBack(_ index: Int, player: Entity) {
        if let vendors = client?.vendors { vendors.buyBack(index) } else if let vendor = vendorEntity { report(world.buyBack(from: vendor, index: index, by: player)) }
    }

    private func sell(_ location: ItemLocation, player: Entity) {
        if let vendors = client?.vendors { vendors.sell(at: location) } else if let vendor = vendorEntity { report(world.sellToVendor(vendor, at: location, by: player)) }
    }
}
