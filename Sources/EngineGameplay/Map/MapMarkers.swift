#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The markers a minimap or world map shows for a player (ACRO_NEEDS 30). Pure world queries, so
// they work offline, on a server and on a client (whose world mirrors what is replicated to it:
// entities beyond its relevance aren't there, so neither are their markers).

/// The kinds of map markers (`MapMarker.kind`, the minimap's `filter` tokens).
public enum MapMarkerKind {
    public static let party = "party"
    public static let questGiver = "questGiver"
    public static let questTurnIn = "questTurnIn"
    public static let questArea = "questArea"
    public static let vendor = "vendor"
    public static let flightMaster = "flightMaster"
    public static let innkeeper = "innkeeper"
    public static let trainer = "trainer"
    public static let gathering = "gathering"
    public static let mob = "mob"
    public static let poi = "poi"
    public static let label = "label"
    public static let ping = "ping"
    /// Every kind a map shows by default (mobs are opt-in).
    public static let defaults: Set<String> = [party, questGiver, questTurnIn, questArea, vendor, flightMaster, innkeeper, trainer,
                                               gathering, poi, ping]
    public static let all: [String] = [party, questGiver, questTurnIn, questArea, vendor, flightMaster, innkeeper, trainer, gathering,
                                       mob, poi, label, ping]

    /// The kinds a filter text names ("" or "all": the defaults; "all+mobs" / "mob" add mobs; "-vendor" removes).
    public static func parse(_ filter: String) -> Set<String> {
        var kinds = defaults
        let tokens = filter.split(whereSeparator: { $0 == "," || $0 == " " }).map(String.init)
        let positive = tokens.filter { !$0.hasPrefix("-") && $0 != "all" && $0 != "default" && $0 != "all+mobs" }
        if !positive.isEmpty { kinds = Set(positive.map(normalize)) }
        if tokens.contains("all+mobs") { kinds.insert(mob) }
        for token in tokens where token.hasPrefix("-") { kinds.remove(normalize(String(token.dropFirst()))) }
        return kinds
    }

    static func normalize(_ token: String) -> String {
        switch token.lowercased() {
        case "mobs": mob
        case "quest", "quests": questGiver
        case "flight", "flightmasters", "taxi": flightMaster
        case "vendors": vendor
        case "gather", "nodes": gathering
        case "questgiver": questGiver
        case "questturnin": questTurnIn
        case "questarea", "areas": questArea
        case "flightmaster": flightMaster
        default: token
        }
    }
}

/// One marker on a map.
public struct MapMarker: Equatable, Sendable {
    public var entity: Entity?
    /// A `MapMarkerKind` (or a `MapIcon.kind`).
    public var kind: String
    /// World position.
    public var position: Vec3
    /// Hover text.
    public var label: String
    /// Quest markers: "available" (!), "ready" (?), "active" (gray ?); a party member: "dead" when dead.
    public var state: String
    /// "#RRGGBB" (empty: the kind's color).
    public var color: String
    /// Kept on the minimap's rim when out of range.
    public var tracked: Bool
    /// A quest area's radius (meters).
    public var radius: Float
    /// The quest of a quest marker.
    public var quest: String

    public init(entity: Entity? = nil, kind: String, position: Vec3, label: String = "", state: String = "", color: String = "",
                tracked: Bool = false, radius: Float = 0, quest: String = "") {
        self.entity = entity
        self.kind = kind
        self.position = position
        self.label = label
        self.state = state
        self.color = color
        self.tracked = tracked
        self.radius = radius
        self.quest = quest
    }
}

/// What `mapMarkers` gathers.
public struct MapMarkerOptions: Equatable, Sendable {
    /// Kinds to include (`MapMarkerKind`).
    public var kinds: Set<String>
    /// Only markers within this many meters of the player (nil: all; quest areas and tracked markers are always kept).
    public var range: Float?
    /// For the world map (`MapIcon.worldMap`) instead of the minimap (`MapIcon.minimap`).
    public var worldMap: Bool
    /// Show "active" turn-ins (gray ?) too, not only "ready" ones.
    public var activeTurnIns: Bool

    public init(kinds: Set<String> = MapMarkerKind.defaults, range: Float? = nil, worldMap: Bool = false, activeTurnIns: Bool = true) {
        self.kinds = kinds
        self.range = range
        self.worldMap = worldMap
        self.activeTurnIns = activeTurnIns
    }
}

extension World {
    /// The markers `player`'s map shows: party members, quest givers with quests it can take
    /// ("available"), turn-in NPCs of quests in its log ("ready" / "active"), the areas of its
    /// unfinished objectives, vendors, flight masters, innkeepers, trainers, gathering nodes,
    /// mobs and `MapIcon`s, each filtered by `options` and the player's phase.
    /// `party`: the members' entities; nil (the default) reads the player's social group (members
    /// beyond relevance or on other zone servers from their group frames), else its loot group.
    public func mapMarkers(for player: Entity, options: MapMarkerOptions = MapMarkerOptions(), party: [Entity]? = nil) -> [MapMarker] {
        let here = abilityPosition(player)
        let kinds = options.kinds
        var out: [MapMarker] = []
        var placed: Set<Entity> = []
        func inRange(_ p: Vec3) -> Bool {
            guard let range = options.range else { return true }
            let dx = p.x - here.x, dz = p.z - here.z
            return dx * dx + dz * dz <= range * range
        }
        func name(_ entity: Entity) -> String { get(Name.self, for: entity)?.value ?? "" }

        // Party members (always tracked: they stay on the rim).
        if kinds.contains(MapMarkerKind.party) {
            let members: [MapMarker] = party.map { list in
                list.filter { $0 != player && isAlive($0) }.map { member in
                    MapMarker(entity: member, kind: MapMarkerKind.party, position: abilityPosition(member), label: name(member),
                              state: (get(Health.self, for: member)?.current ?? 1) <= 0 ? "dead" : "", tracked: true)
                }
            } ?? mapPartyMarkers(for: player)
            for m in members {
                out.append(m)
                if let e = m.entity { placed.insert(e) }
            }
        }

        // Quest givers and turn-ins, by the player's quest states.
        let wantsGivers = kinds.contains(MapMarkerKind.questGiver), wantsTurnIns = kinds.contains(MapMarkerKind.questTurnIn)
        let wantsAreas = kinds.contains(MapMarkerKind.questArea)
        if (wantsGivers || wantsTurnIns || wantsAreas), let owner = questOwner(of: player) {
            let record = questRecord(owner)
            var npcState: [Entity: (state: String, quests: [String])] = [:]
            func mark(_ npc: Entity, _ state: String, _ quest: String) {
                // ready beats available beats active.
                let rank = ["active": 0, "available": 1, "ready": 2]
                if let current = npcState[npc], (rank[current.state] ?? 0) > (rank[state] ?? 0) {
                    npcState[npc]!.quests.append(quest)
                    return
                }
                npcState[npc] = (state, (npcState[npc]?.quests ?? []) + [quest])
            }
            if wantsTurnIns || wantsAreas {
                for progress in record.log {
                    guard let quest = quests.definition(progress.quest) else { continue }
                    if wantsTurnIns {
                        let ready = progress.status == .ready
                        if ready || (options.activeTurnIns && progress.status == .active) {
                            for npc in questEntities(quest.turnInNPC) where isVisible(npc, toPlayer: player) { mark(npc, ready ? "ready" : "active", quest.id) }
                        }
                    }
                    if wantsAreas, progress.status == .active {
                        for area in questAreas(quest, progress: progress, player: player) { out.append(area) }
                    }
                }
            }
            if wantsGivers {
                for id in quests.ids where record.progress(of: id) == nil {
                    guard let quest = quests.definition(id), !quest.giver.isEmpty, questStatus(id, for: player) == .available else { continue }
                    for npc in questEntities(quest.giver) where isVisible(npc, toPlayer: player) { mark(npc, "available", id) }
                }
            }
            for (npc, entry) in npcState.sorted(by: { $0.key.index < $1.key.index }) {
                let kind = entry.state == "available" ? MapMarkerKind.questGiver : MapMarkerKind.questTurnIn
                guard kinds.contains(kind) else { continue }
                let titles = entry.quests.compactMap { quests.definition($0)?.displayTitle }
                out.append(MapMarker(entity: npc, kind: kind, position: abilityPosition(npc), label: ([name(npc)] + titles).filter { !$0.isEmpty }.joined(separator: "\n"),
                                     state: entry.state, quest: entry.quests.first ?? ""))
                placed.insert(npc)
            }
        }

        // Map icons, then what entities are by their components and tags.
        var others: [(Entity, String, MapIcon?)] = []
        query(MapIcon.self) { entity, icon in others.append((entity, icon.kind, icon)) }
        query(Vendor.self) { entity, _ in others.append((entity, MapMarkerKind.vendor, nil)) }
        query(Tags.self) { entity, tags in
            for tag in tags.tags {
                switch tag.lowercased() {
                case "flightmaster", "taxi", "flight master": others.append((entity, MapMarkerKind.flightMaster, nil))
                case "vendor": others.append((entity, MapMarkerKind.vendor, nil))
                case "innkeeper", "inn": others.append((entity, MapMarkerKind.innkeeper, nil))
                case "trainer": others.append((entity, MapMarkerKind.trainer, nil))
                case "gather", "herb", "ore", "node", "gathering": others.append((entity, MapMarkerKind.gathering, nil))
                default: break
                }
            }
        }
        if kinds.contains(MapMarkerKind.mob) {
            query(MobBehavior.self) { entity, _ in others.append((entity, MapMarkerKind.mob, nil)) }
        }
        var seen = placed
        for (entity, rawKind, icon) in others {
            if let icon {
                if icon.kind == "hidden" || (options.worldMap ? !icon.worldMap : !icon.minimap) { seen.insert(entity); continue }
            } else if has(MapIcon.self, for: entity) { continue }  // its MapIcon decides
            guard !seen.contains(entity) else { continue }
            let kind = rawKind == "auto" ? autoMapKind(entity) : rawKind
            guard kinds.contains(kind) || (icon != nil && !MapMarkerKind.all.contains(kind) && kinds.contains(MapMarkerKind.poi)) else { continue }
            if kind == MapMarkerKind.mob, (get(Health.self, for: entity)?.current ?? 1) <= 0 { continue }
            guard isVisible(entity, toPlayer: player) else { continue }
            let p = abilityPosition(entity)
            let tracked = icon?.track ?? false
            guard tracked || inRange(p) else { continue }
            seen.insert(entity)
            let label = icon.map { $0.label.isEmpty ? name(entity) : $0.label } ?? name(entity)
            out.append(MapMarker(entity: entity, kind: kind, position: p, label: label, color: icon?.color ?? "", tracked: tracked))
        }
        return out.filter { $0.kind == MapMarkerKind.questArea || $0.tracked || inRange($0.position) }
    }

    /// `player`'s party on the map from its social group (ACRO_NEEDS 18): each other member at its
    /// entity when this world has it (live), else at the position its zone server last sent in its
    /// group frame (`GroupMemberStatus`: members beyond relevance or on other zone servers), so
    /// they stay on the maps. Offline members and members that never sent a position are left out.
    /// Without a social group, the loot group's members in this world. Tracked (rim arrows).
    public func mapPartyMarkers(for player: Entity) -> [MapMarker] {
        guard let owner = get(Inventory.self, for: player)?.owner, !owner.isEmpty else { return [] }
        if let view = social.groupView(for: owner) {
            let localZone = maps.zone(at: mapPosition(of: player))?.name ?? ""
            var out: [MapMarker] = []
            for (member, status) in zip(view.group.members, view.statuses) where member.owner != owner && member.online && status.online {
                var entity: Entity?
                if status.node == social.localNode, let id = status.entity, let e = self.entity(for: id), isAlive(e) { entity = e }
                if entity == nil, let e = social.characters[member.owner], isAlive(e) { entity = e }
                if entity == nil, let e = self.entity(ofOwner: member.owner), isAlive(e) { entity = e }
                let position: Vec3
                if let entity { position = abilityPosition(entity) } else {
                    guard status.position.count == 3, status.position != [0, 0, 0] || !status.zone.isEmpty else { continue }
                    position = Vec3(status.position[0], status.position[1], status.position[2])
                }
                let dead = entity.map { (get(Health.self, for: $0)?.current ?? 1) <= 0 } ?? status.dead
                let name = status.name.isEmpty ? member.name : status.name
                let zoneName = maps.zone(at: Vec2(position.x, position.z))?.name ?? status.zone
                let label = zoneName.isEmpty || zoneName == localZone ? name : "\(name)\n\(zoneName)"
                out.append(MapMarker(entity: entity, kind: MapMarkerKind.party, position: position, label: label, state: dead ? "dead" : "",
                                     tracked: true))
            }
            return out
        }
        guard let group = lootGroup(of: owner) else { return [] }
        return group.members.filter { $0 != owner }.compactMap { entity(ofOwner: $0) }.filter { isAlive($0) }.map { member in
            MapMarker(entity: member, kind: MapMarkerKind.party, position: abilityPosition(member), label: get(Name.self, for: member)?.value ?? "",
                      state: (get(Health.self, for: member)?.current ?? 1) <= 0 ? "dead" : "", tracked: true)
        }
    }

    /// What an entity with `MapIcon.kind` "auto" is by its components and tags.
    func autoMapKind(_ entity: Entity) -> String {
        if has(Vendor.self, for: entity) { return MapMarkerKind.vendor }
        if let tags = get(Tags.self, for: entity) {
            let lower = Set(tags.tags.map { $0.lowercased() })
            if !lower.isDisjoint(with: ["flightmaster", "taxi"]) { return MapMarkerKind.flightMaster }
            if !lower.isDisjoint(with: ["gather", "herb", "ore", "node"]) { return MapMarkerKind.gathering }
        }
        if has(MobBehavior.self, for: entity) { return MapMarkerKind.mob }
        return MapMarkerKind.poi
    }

    /// Where `player` should go for an unfinished objective of `quest`: the objective's area
    /// entity or position, else the creatures, nodes or NPCs it names (their middle, wide enough to
    /// hold them), as "questArea" markers.
    func questAreas(_ quest: QuestDefinition, progress: QuestProgress, player: Entity) -> [MapMarker] {
        var out: [MapMarker] = []
        for (k, objective) in quest.objectives.enumerated() {
            guard progress.count(k) < objective.count else { continue }
            let text = objective.label
            var points: [Vec3] = []
            var radius: Float = max(objective.radius, 5)
            if let position = objective.position { points = [position] }
            if !objective.area.isEmpty { points += questEntities(objective.area).filter { isVisible($0, toPlayer: player) }.map(abilityPosition) }
            if points.isEmpty, !objective.target.isEmpty, [.kill, .gather, .interact, .escort, .deliver].contains(objective.type) {
                points = questEntities(objective.target).filter { isVisible($0, toPlayer: player) }.map(abilityPosition)
                // Spawners of the creature.
                var spawners: [(Vec3, Float)] = []
                query(Spawner.self) { entity, _ in
                    guard let def = self.spawnerDefinition(entity) else { return }
                    let stem = def.prefab.split(separator: "/").last.map { String($0.split(separator: ".").first ?? "") } ?? def.prefab
                    let target = objective.target.lowercased()
                    if def.prefab.lowercased() == target || stem.lowercased() == target {
                        spawners.append((self.abilityPosition(entity), def.radius))
                    }
                }
                for (p, r) in spawners {
                    points.append(p)
                    radius = max(radius, r)
                }
                radius = max(radius, 12)
            }
            guard !points.isEmpty else { continue }
            let center = points.reduce(Vec3.zero, +) / Float(points.count)
            for p in points {
                let dx = p.x - center.x, dz = p.z - center.z
                radius = max(radius, (dx * dx + dz * dz).squareRoot() + 6)
            }
            out.append(MapMarker(kind: MapMarkerKind.questArea, position: center, label: "\(quest.displayTitle)\n\(text)", state: "active",
                                 radius: radius, quest: quest.id))
        }
        return out
    }
}
