#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Item tables: the item definitions of inventories (EngineScene/Gameplay/Items) as a data table,
// edited in the Data Table tab and with the `table.*` tools like any other. A table is an item
// table when it has a number column `stackSize` and a column `slot`; each row is an item named by
// its id:
//
// | id          | name         | icon             | quality  | stackSize | slot     | stats                          | useAbility | bind   | unique | durability | sellPrice | level | classes | visual |
// |-------------|--------------|------------------|----------|-----------|----------|--------------------------------|------------|--------|--------|------------|-----------|-------|---------|--------|
// | copperSword | Copper Sword | Icons/sword.png  | common   | 1         | mainHand | strength +3, attackPower +5    |            | equip  |        | 50         | 12        | 1     |         | Models/Sword.meshbuild |
// | potion      | Potion       | Icons/potion.png | common   | 20        | none     |                                | Spells/Heal.ability |  |  |      | 5         |       |         |        |
//
// Every column but `stackSize` and `slot` is optional. `stats` is text (`strength +10, critChance
// +5%, armor x1.1, speed =7`), `classes` a comma-separated list, `requires` a stat formula
// (`strength >= 20`). Problems are warnings at import, in the tab's problem list and in `table.*`
// / `item.*` results: unknown slots, binds or qualities, stats that don't parse, items whose use
// ability, icon or visual doesn't exist (or isn't an `.ability` / `.meshbuild`), stacking
// equipment, bags without slots, a `weapon` that isn't a `.weapon` file (Roadmap 6B: equipped in a
// hand or ranged slot, the wielder fires it).

extension DataTable {
    /// Whether this is an item table: it has a number column `stackSize` and a column `slot`.
    public var isItemTable: Bool { column("stackSize")?.type == .number && column("slot") != nil }

    private func itemText(_ row: DataTableRow, _ name: String) -> String {
        guard let c = column(name), row.values[name] != nil || c.defaultValue != nil else { return "" }
        let v = value(of: row, c)
        return DataTableValues.string(v) ?? DataTableValues.number(v).map { DataTableValues.format($0) } ?? ""
    }

    private func itemNumber(_ row: DataTableRow, _ name: String, _ fallback: Double = 0) -> Double {
        guard let c = column(name), c.type == .number else { return fallback }
        if row.values[name] == nil, c.defaultValue == nil { return fallback }
        return DataTableValues.number(value(of: row, c)) ?? fallback
    }

    private func itemBool(_ row: DataTableRow, _ name: String, _ fallback: Bool) -> Bool {
        guard let c = column(name) else { return fallback }
        if row.values[name] == nil, c.defaultValue == nil { return fallback }
        return DataTableValues.bool(value(of: row, c)) ?? fallback
    }

    private static func slot(_ text: String) -> ItemSlot? { text.isEmpty || text == "none" ? ItemSlot.none : ItemSlot(rawValue: text) }
    private static func bind(_ text: String) -> ItemBind? { text.isEmpty || text == "none" ? ItemBind.none : ItemBind(rawValue: text) }

    /// The item definitions its rows make.
    public var itemDefinitions: [ItemDefinition] {
        rows.map { row in
            ItemDefinition(id: row.id, name: itemText(row, "name"), description: itemText(row, "description"), icon: itemText(row, "icon"),
                           quality: ItemQuality(rawValue: itemText(row, "quality")) ?? .common,
                           stackSize: Int(itemNumber(row, "stackSize", 1)), slot: Self.slot(itemText(row, "slot")) ?? .none,
                           stats: ItemStat.parseList(itemText(row, "stats")).stats, useAbility: itemText(row, "useAbility"),
                           consumeOnUse: itemBool(row, "consumeOnUse", true), bind: Self.bind(itemText(row, "bind")) ?? .none,
                           unique: itemBool(row, "unique", false), durability: Int(itemNumber(row, "durability")),
                           sellPrice: Int(itemNumber(row, "sellPrice")), level: Int(itemNumber(row, "level")),
                           classes: itemText(row, "classes").split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty },
                           requires: itemText(row, "requires"), bagSlots: Int(itemNumber(row, "bagSlots")),
                           visual: itemText(row, "visual"), bone: itemText(row, "bone"), weight: itemNumber(row, "weight"),
                           weapon: itemText(row, "weapon"))
            .with(look: itemLook(row).look)
        }
    }

    /// The equipment look of a row from the columns `covers`, `shell`, `finish`, `hidesHair`,
    /// `dye`, `visuals` and `sheath`, and what didn't parse.
    func itemLook(_ row: DataTableRow) -> (look: ItemLook, problems: [(column: String, message: String)]) {
        var problems: [(String, String)] = []
        var look = ItemLook()
        let covers = BodyRegion.parse(itemText(row, "covers"))
        look.covers = covers.regions
        for name in covers.unknown {
            problems.append(("covers", "'\(name)' isn't a body region (\(BodyRegion.allCases.map(\.rawValue).joined(separator: ", ")), arms, legs)"))
        }
        look.shell = Float(itemNumber(row, "shell"))
        let finish = itemText(row, "finish")
        if !finish.isEmpty {
            if let f = ItemFinish(rawValue: finish) { look.finish = f } else {
                problems.append(("finish", "finish '\(finish)' isn't one of \(ItemFinish.allCases.map(\.rawValue).joined(separator: ", "))"))
            }
        }
        if column("hidesHair") != nil, row.values["hidesHair"] != nil { look.hidesHair = itemBool(row, "hidesHair", false) }
        let dye = ItemDyeChannel.parseList(itemText(row, "dye"))
        look.dye = dye.channels
        for p in dye.problems { problems.append(("dye", p)) }
        for raw in itemText(row, "visuals").split(whereSeparator: { $0 == "," || $0 == ";" }) {
            let entry = raw.trimmingCharacters(in: .whitespaces)
            guard !entry.isEmpty else { continue }
            let pieces = entry.split(separator: "=", maxSplits: 1).map { $0.trimmingCharacters(in: .whitespaces) }
            if pieces.count == 2, !pieces[0].isEmpty, !pieces[1].isEmpty { look.visuals[pieces[0].lowercased()] = pieces[1] } else {
                problems.append(("visuals", "'\(entry)' isn't race=path (dwarf=Items/HelmDwarf.meshbuild, orc/1=…)"))
            }
        }
        let sheath = itemText(row, "sheath")
        if !sheath.isEmpty {
            if let s = ItemSheath(rawValue: sheath) { look.sheath = s } else {
                problems.append(("sheath", "sheath '\(sheath)' isn't none, back or hip"))
            }
        }
        return (look, problems)
    }

    /// The table as an `ItemCatalog` (with its item problems).
    public var itemCatalog: ItemCatalog {
        ItemCatalog(itemDefinitions, problems: itemTableIssues().map(\.description))
    }

    /// Problems only an item table has. `assetExists` checks references in columns that aren't
    /// asset columns (asset columns are checked by `validate`).
    public func itemTableIssues(assetExists: ((String) -> Bool)? = nil) -> [DataTableIssue] {
        var issues: [DataTableIssue] = []
        let definitions = itemDefinitions
        for (row, d) in zip(rows, definitions) {
            func issue(_ column: String?, _ message: String) { issues.append(DataTableIssue(row: row.id, column: column, message)) }
            let slotText = itemText(row, "slot")
            if Self.slot(slotText) == nil {
                issue("slot", "slot '\(slotText)' isn't one of \(ItemSlot.allCases.map { $0 == .none ? "none" : $0.rawValue }.joined(separator: ", "))")
            }
            let bindText = itemText(row, "bind")
            if Self.bind(bindText) == nil { issue("bind", "bind is none, pickup, equip or use, not '\(bindText)'") }
            let quality = itemText(row, "quality")
            if !quality.isEmpty, ItemQuality(rawValue: quality) == nil {
                issue("quality", "quality '\(quality)' isn't one of \(ItemQuality.allCases.map(\.rawValue).joined(separator: ", "))")
            }
            for problem in ItemStat.parseList(itemText(row, "stats")).problems { issue("stats", problem) }
            for problem in d.problems { issue(nil, problem) }
            if !d.useAbility.isEmpty, !d.useAbility.hasPrefix(AssetReference.scheme), !d.useAbility.lowercased().hasSuffix(".ability") {
                issue("useAbility", "'\(d.useAbility)' isn't an .ability file")
            }
            if !d.visual.isEmpty, !d.visual.hasPrefix(AssetReference.scheme), !d.visual.lowercased().hasSuffix(".meshbuild") {
                issue("visual", "'\(d.visual)' isn't a .meshbuild (equipment visuals are Mesh Builder models attached to a bone)")
            }
            if !d.weapon.isEmpty, !d.weapon.hasPrefix(AssetReference.scheme), !d.weapon.lowercased().hasSuffix(".weapon") {
                issue("weapon", "'\(d.weapon)' isn't a .weapon file")
            }
            for problem in itemLook(row).problems { issue(problem.column, problem.message) }
            if let assetExists {
                for name in ["icon", "useAbility", "visual", "weapon"] where column(name)?.type != .asset {
                    let value = itemText(row, name)
                    if !value.isEmpty, !assetExists(value) { issue(name, "no asset '\(value)'") }
                }
                for (key, path) in d.look.visuals.sorted(by: { $0.key < $1.key }) where !assetExists(path) {
                    issue("visuals", "\(key): no asset '\(path)'")
                }
            }
        }
        return issues
    }

    /// A starter item table: weapons, armor, a bag, a potion, trade goods, to copy and change
    /// (`item.newTable`).
    public static var starterItemTable: DataTable {
        let columns = [
            DataTableColumn(name: "name", type: .text),
            DataTableColumn(name: "description", type: .text),
            DataTableColumn(name: "icon", type: .asset),
            DataTableColumn(name: "quality", type: .choice, defaultValue: .string("common"), options: ItemQuality.allCases.map(\.rawValue)),
            DataTableColumn(name: "stackSize", type: .number, defaultValue: .int(1), min: 1),
            DataTableColumn(name: "slot", type: .choice, defaultValue: .string("none"), options: ItemSlot.allCases.map { $0 == .none ? "none" : $0.rawValue }),
            DataTableColumn(name: "stats", type: .text),
            DataTableColumn(name: "useAbility", type: .asset),
            DataTableColumn(name: "consumeOnUse", type: .bool, defaultValue: .bool(true)),
            DataTableColumn(name: "bind", type: .choice, defaultValue: .string("none"), options: ["none", "pickup", "equip", "use"]),
            DataTableColumn(name: "unique", type: .bool),
            DataTableColumn(name: "durability", type: .number, min: 0),
            DataTableColumn(name: "sellPrice", type: .number, min: 0),
            DataTableColumn(name: "weight", type: .number, min: 0),
            DataTableColumn(name: "level", type: .number, min: 0),
            DataTableColumn(name: "classes", type: .text),
            DataTableColumn(name: "requires", type: .text),
            DataTableColumn(name: "bagSlots", type: .number, min: 0, max: Double(Inventory.maxContainerSize)),
            DataTableColumn(name: "visual", type: .asset),
            DataTableColumn(name: "bone", type: .text),
            DataTableColumn(name: "covers", type: .text),
            DataTableColumn(name: "shell", type: .number, min: 0, max: Double(ItemLook.maxShell)),
            DataTableColumn(name: "finish", type: .choice, defaultValue: .string("cloth"), options: ItemFinish.allCases.map(\.rawValue)),
            DataTableColumn(name: "hidesHair", type: .bool),
            DataTableColumn(name: "dye", type: .text),
            DataTableColumn(name: "visuals", type: .text),
            DataTableColumn(name: "sheath", type: .text),
            DataTableColumn(name: "weapon", type: .asset),
        ]
        func row(_ id: String, _ values: [String: Any]) -> DataTableRow {
            DataTableRow(id: id, values: values.compactMapValues { value -> JSONValue? in
                switch value {
                case let v as String: .string(v)
                case let v as Bool: .bool(v)
                case let v as Int: .int(Int64(v))
                case let v as Double: .double(v)
                default: nil
                }
            })
        }
        return DataTable(columns: columns, rows: [
            row("copperSword", ["name": "Copper Sword", "slot": "oneHand", "stats": "strength +3, attackPower +5", "bind": "equip",
                                "durability": 50, "sellPrice": 12, "weight": 3, "description": "A plain, sturdy blade."]),
            row("greatAxe", ["name": "Woodsman's Great Axe", "quality": "uncommon", "slot": "twoHand", "stats": "strength +8, attackPower +12, critChance +1%",
                             "bind": "equip", "durability": 85, "sellPrice": 64, "weight": 8, "level": 10, "requires": "strength >= 15", "sheath": "back"]),
            row("buckler", ["name": "Oak Buckler", "slot": "offHand", "stats": "armor +20", "durability": 40, "sellPrice": 8, "weight": 4]),
            row("leatherCap", ["name": "Leather Cap", "slot": "head", "stats": "armor +6, stamina +1", "durability": 30, "sellPrice": 4, "weight": 1,
                               "finish": "leather", "dye": "primary #6b4a2e"]),
            row("apprenticeRobe", ["name": "Apprentice Robe", "slot": "chest", "stats": "intellect +4, maxMana +10%", "classes": "mage, priest",
                                   "durability": 45, "sellPrice": 9, "weight": 2, "covers": "torso, arms, thighs", "shell": 0.012,
                                   "dye": "primary #3f3a7a, trim #d4af37"]),
            row("signetRing", ["name": "Signet of the Vale", "quality": "rare", "slot": "finger", "stats": "stamina +5, critRating +12",
                               "unique": true, "bind": "pickup", "sellPrice": 150]),
            row("smallBag", ["name": "Small Pouch", "slot": "bag", "bagSlots": 6, "sellPrice": 3, "weight": 0.5]),
            row("travelersPack", ["name": "Traveler's Pack", "quality": "uncommon", "slot": "bag", "bagSlots": 12, "sellPrice": 30, "weight": 1]),
            row("healingPotion", ["name": "Minor Healing Potion", "stackSize": 20, "sellPrice": 2, "weight": 0.2,
                                  "description": "Point useAbility at a heal .ability to make it drinkable."]),
            row("linenCloth", ["name": "Linen Cloth", "stackSize": 200, "sellPrice": 1, "weight": 0.1]),
            row("wolfPelt", ["name": "Wolf Pelt", "quality": "poor", "stackSize": 20, "sellPrice": 3, "weight": 0.5]),
            // Crafting materials (the starter recipe table's inputs).
            row("copperOre", ["name": "Copper Ore", "stackSize": 20, "sellPrice": 1, "weight": 1]),
            row("copperBar", ["name": "Copper Bar", "stackSize": 20, "sellPrice": 2, "weight": 1]),
            row("leatherStrip", ["name": "Leather Strip", "stackSize": 50, "sellPrice": 1, "weight": 0.2]),
            row("peacebloom", ["name": "Peacebloom", "stackSize": 20, "sellPrice": 1, "weight": 0.1]),
            row("emptyVial", ["name": "Empty Vial", "stackSize": 20, "sellPrice": 1, "weight": 0.1]),
        ])
    }
}

extension AssetDatabase {
    /// The item catalog of the item table at `path` (nil when it isn't a readable `.table`).
    public func itemCatalog(path: String) -> ItemCatalog? { dataTable(path: path).map { $0.table.itemCatalog } }

    /// Problems with an item table, with icons, use abilities and visuals checked against the project.
    public func itemTableIssues(_ table: DataTable) -> [DataTableIssue] {
        table.itemTableIssues(assetExists: { [unowned self] in assetID(forTableValue: $0) != nil })
    }
}

extension World {
    /// Makes this world's inventories read their item tables and recipe tables from `assets` (cached per table
    /// until the file is reimported, so edits apply while playing) and show equipped items'
    /// `.meshbuild` visuals on the character's bones. `addGameplay` calls it.
    public func useItemTables(from assets: @escaping () -> AssetDatabase?) {
        final class Cache {
            var catalogs: [String: (reader: DataTableReader, catalog: ItemCatalog)] = [:]
            var recipes: [String: (reader: DataTableReader, catalog: RecipeCatalog)] = [:]
        }
        let cache = Cache()
        items.catalogLoader = { path in
            guard let reader = assets()?.dataTable(path: path) else { return nil }
            if let hit = cache.catalogs[path], hit.reader === reader { return hit.catalog }
            let catalog = reader.table.itemCatalog
            cache.catalogs[path] = (reader, catalog)
            return catalog
        }
        // Recipe tables (crafting) the same way.
        crafting.recipeLoader = { path in
            guard let reader = assets()?.dataTable(path: path) else { return nil }
            if let hit = cache.recipes[path], hit.reader === reader { return hit.catalog }
            let catalog = reader.table.recipeCatalog
            cache.recipes[path] = (reader, catalog)
            return catalog
        }
        items.attachVisual = { world, character, visual in
            guard let database = assets() else { return nil }
            return world.attachPrefabEquipment(visual, to: character, assets: database)
        }
    }

    /// Equipment on a character without a `CharacterAppearance` (a placed `.character` prefab):
    /// spawns the `.meshbuild` of `visual` under the bone it names (an entity named like the bone
    /// among `character`'s descendants, else the character itself) and tints its parts by dye
    /// channel (a part whose name starts with a channel's name). It can't hide body regions:
    /// characters built from an appearance get covered regions, skinned shells and sheathed
    /// weapons from the "appearance" system instead (Engine/Gameplay/CharacterAppearanceSystem.swift).
    /// Returns the new entity.
    @discardableResult
    public func attachPrefabEquipment(_ visual: EquippedVisual, to character: Entity, assets: AssetDatabase) -> Entity? {
        guard !visual.visual.isEmpty, let made = try? spawnPrefab(visual.visual, assets: assets) else { return nil }
        let bone = visual.bone.isEmpty ? nil : descendant(of: character, named: visual.bone)
        setParent(made, to: bone ?? character)
        modify(Transform.self, for: made) { $0 = Transform() }
        modify(Name.self, for: made) { $0 = Name("Equipped \(visual.slot)") }
        if !visual.look.dye.isEmpty {
            var queue = [made]
            while let e = queue.popLast() {
                queue += children(of: e)
                guard has(MeshRenderer.self, for: e), let name = get(Name.self, for: e)?.value.lowercased(),
                      let channel = visual.look.dye.first(where: { name.hasPrefix($0.name.lowercased()) }) else { continue }
                modify(MeshRenderer.self, for: e) { $0.tint = channel.color }
            }
        }
        return made
    }

    /// The first entity under `root` (breadth first) whose `Name` is `name`.
    public func descendant(of root: Entity, named name: String) -> Entity? {
        var queue = children(of: root)
        var i = 0
        while i < queue.count {
            let e = queue[i]
            if get(Name.self, for: e)?.value == name { return e }
            queue += children(of: e)
            i += 1
        }
        return nil
    }
}
