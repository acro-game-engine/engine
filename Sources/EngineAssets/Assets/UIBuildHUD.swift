#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// The MMO HUD kit of the UI / HUD Builder (ACRO_NEEDS 27): the value keys the gameplay HUD
// (`GameplayHUD`, Engine) writes, the shapes the HUD widgets read, checks for bad bindings and
// the default layouts ("mmoHud" and its windows).
//
// A HUD widget's `bind` names one value (a dotted path reaches inside: "target.cast",
// "loot.items"). The gameplay HUD fills these keys every frame from the world (a client's
// world mirrors the server through `NetGameplayClient`), so a layout made in the UI tab only
// has to use the names. The file's sample `values` use the same shapes, so the editor preview
// looks like the game.
//
// Units (`player`, `target`, `targetTarget`, `focus`, `pet`; each entry of `party`, `raid`):
//   {exists, id, name, level, health, healthMax, power, powerMax, powerType, dead, inCombat,
//    reaction: hostile|neutral|friendly, isPlayer, targeted, threat: 0 none … 3 tanking, threatPercent,
//    cast: {name, ability, progress, remaining, duration, channeled, interruptible,
//           state: casting|interrupted|failed|done, pushback}, auras: [aura]}
// Auras: {key, name, icon, remaining, duration, stacks, harmful, dispelType, mine, tooltip}
// Action slots (`actionBar1`…`actionBar5`): {ability | item, name, icon, keybind, cooldown,
//   cooldownDuration, gcd, gcdDuration, charges, maxCharges, count, usable, inRange,
//   enoughResource, active, tooltip}
// Items (`bags`, `equipment`, `loot.items`): {location | slot | index, item, name, icon,
//   quality, count, empty, tooltip}
// Rows of lists (`quests`, `vendor.offers`, `vendor.buyback`, `combatLog`, `spellbook`, `stats`, `currencies`,
//   `crafting.recipes`): objects whose fields the list's columns name; `combatLog` rows are {text, kind, category, mine}.
// Weight and currencies (Roadmap 5B): `weight`, `maxWeight`, `weightText` ("12.5 / 60", or just the
//   weight without a limit), `currencies` [{currency, name, amount, text}], `currencyText`.
// `crafting`: {open, station, recipes: [{recipe, name, icon, category, inputsText, outputsText,
//   timeText, can, reason}], crafting, recipe, name, progress, left, done, statusText}.
// `combatText`: [{id, text, kind: damage|heal|crit|miss|other, crit, target: player|target|other}]
// `nameplates`: [{id, x, y (0…1 of the screen), name, level, health, healthMax, reaction,
//   targeted, cast, scale, alpha}]
// `rolls`: [{roll, item, name, icon, quality, count, remaining, timeout, canNeed, choice}]
// `dialog`: {id, title, text, input, placeholder, confirm, cancel} (shown while set)
// `tooltip` (any cell): [{text, color, right, rightColor, size}] or plain strings.
//
// HUD widgets send their event (the widget's `event`, default its id) with an object value:
// {action, bind, index, …the cell's fields}; a drop sends {action: "drop", from: {…}, to: {…}}
// on the layout under the pointer. `GameplayHUD` answers them (casts, inventory moves, loot,
// vendors, rolls, dialogs); a game can listen for them too.

/// The value keys and actions of the MMO HUD kit (see UIBuildHUD.swift).
public enum UIBuildHUD {
    /// Unit objects.
    public static let unitKeys = ["player", "target", "targetTarget", "focus", "pet"]
    /// The action bars the HUD fills: `actionBar1`…`actionBar5`.
    public static let actionBarCount = 5
    public static func actionBar(_ number: Int) -> String { "actionBar\(number)" }
    /// Arrays.
    public static let listKeys = ["party", "raid", "nameplates", "spellbook", "bags", "equipment", "rolls", "quests", "questTracker",
                                  "combatLog", "combatText", "stats", "chat", "chatNames", "chatChannels", "currencies"]
    /// Objects.
    public static let objectKeys = ["loot", "vendor", "dialog", "questSelected", "minimap", "worldMap", "crafting"]
    /// Numbers, text and flags.
    public static let scalarKeys = ["money", "moneyText", "weight", "maxWeight", "weightText", "currencyText", "uiScale", "errorText", "combatLogFilter", "combatLogSearch", "inCombat",
                                    "hasTarget", "inRaid", "inParty"]

    /// Every top-level key the gameplay HUD sets.
    public static var knownKeys: [String] {
        unitKeys + (1...actionBarCount).map(actionBar) + listKeys + objectKeys + scalarKeys
    }

    /// Whether `key` (or the first part of a dotted path) is a key the gameplay HUD sets.
    public static func isKnown(_ key: String) -> Bool {
        let root = key.split(separator: ".").first.map(String.init) ?? key
        return knownKeys.contains(root)
    }

    /// What a HUD widget's bound value must be.
    public enum Shape: String, Sendable {
        case array, object, arrayOrObject
    }

    public static func shape(of type: UIBuildWidgetType) -> Shape? {
        switch type {
        case .actionBar, .unitGrid, .itemGrid, .list, .combatText, .nameplates, .rollFrame, .chatBox: .array
        case .unitFrame, .castBar, .dialog, .minimap, .worldMap: .object
        case .auraRow: .arrayOrObject
        default: nil
        }
    }

    /// A key that fits each HUD widget, for new widgets and warnings.
    public static func suggestedBind(for type: UIBuildWidgetType) -> String {
        switch type {
        case .actionBar: "actionBar1"
        case .castBar: "player.cast"
        case .unitFrame: "target"
        case .unitGrid: "party"
        case .auraRow: "player.auras"
        case .itemGrid: "bags"
        case .list: "quests"
        case .combatText: "combatText"
        case .nameplates: "nameplates"
        case .dialog: "dialog"
        case .rollFrame: "rolls"
        case .minimap: "minimap"
        case .worldMap: "worldMap"
        case .chatBox: "chat"
        default: ""
        }
    }

    /// Unit frame looks.
    public static let unitVariants = ["player", "target", "small", "party", "raid"]
    /// Aura row filters.
    public static let auraFilters = ["all", "buffs", "debuffs", "mine"]
    /// Minimap looks: north up (the arrow turns) or rotating with the player (the map turns).
    public static let minimapVariants = ["north", "rotating"]
    /// The world map's first view.
    public static let worldMapVariants = ["zone", "continent"]
    /// Chat box options (`variant`, space-separated): "timestamps" shows each line's time,
    /// "log" is read-only (no edit box: the combat log window), "noFade" never fades.
    public static let chatOptions = ["timestamps", "log", "noFade"]
    /// What a chat tab's key may name (comma-separated): chat channels, "combat" (the combat
    /// log lines) and "all" (every chat channel). An empty key is "all".
    public static var chatTabKeys: [String] { ChatChannel.allCases.map(\.rawValue) + ["combat", "all"] }
    /// The chat box's default tabs.
    public static let chatTabs = [UIBuildColumn(key: "all", title: "General"), UIBuildColumn(key: "combat", title: "Combat Log")]

    /// The color of a chat channel's lines, "#RRGGBB".
    public static func chatColor(_ channel: String) -> String {
        switch channel {
        case "say": "#FFFFFF"
        case "yell": "#FF4040"
        case "emote": "#FF9050"
        case "whisper": "#FF80FF"
        case "party": "#AAAAFF"
        case "raid": "#FF7F00"
        case "guild": "#40FF40"
        case "officer": "#40C040"
        case "zone", "trade", "custom": "#FFC0C0"
        case "system": "#FFFF00"
        default: "#E0E0E0"
        }
    }

    /// The color of a link kind ("item" takes its quality's), "#RRGGBB".
    public static func linkColor(kind: String, quality: String = "") -> String {
        switch kind {
        case "item": qualityColor(quality)
        case "quest": "#FFD100"
        case "ability": "#71D5FF"
        case "player": "#C8DCFF"
        default: "#9BD4FF"
        }
    }

    /// The color of a combat log category ("damage", "heal", "aura", "cast", "other").
    public static func combatLogColor(_ category: String) -> String {
        switch category {
        case "damage": "#FF8A70"
        case "heal": "#7CFC7C"
        case "aura": "#8FD3FF"
        case "cast": "#FFD27F"
        default: "#D8D8D8"
        }
    }

    // MARK: Actions (the `action` field of a HUD widget's event value)

    /// A left click on a slot, cell, row, frame or plate.
    public static let use = "use"
    /// A right click.
    public static let alternate = "alternate"
    /// A drag dropped on a slot, cell or row (`from`, `to`).
    public static let drop = "drop"
    /// A drag dropped where nothing takes it (`from`).
    public static let dropOutside = "dropOutside"
    /// A dialog's buttons.
    public static let confirm = "confirm"
    public static let cancel = "cancel"
    /// A roll popup's buttons.
    public static let need = "need"
    public static let greed = "greed"
    public static let pass = "pass"

    /// The name color of an item quality (poor … artifact), "#RRGGBB".
    public static func qualityColor(_ quality: String) -> String {
        switch quality {
        case "poor": "#9D9D9D"
        case "uncommon": "#1EFF00"
        case "rare": "#0070DD"
        case "epic": "#A335EE"
        case "legendary": "#FF8000"
        case "artifact": "#E6CC80"
        default: "#FFFFFF"
        }
    }

    /// "1g 23s 45c" for an amount of the smallest coin (100 copper a silver, 100 silver a gold).
    public static func moneyText(_ copper: Int) -> String {
        let gold = copper / 10_000, silver = (copper / 100) % 100, rest = copper % 100
        var parts: [String] = []
        if gold > 0 { parts.append("\(gold)g") }
        if silver > 0 || gold > 0 { parts.append("\(silver)s") }
        parts.append("\(rest)c")
        return parts.joined(separator: " ")
    }
}

extension UIBuild {
    /// Problems with a HUD widget's binding and settings.
    func hudIssues(_ w: UIBuildWidget) -> [UIBuildIssue] {
        var issues: [UIBuildIssue] = []
        let name = w.id.isEmpty ? "(no id)" : w.id
        if w.bind.isEmpty {
            issues.append(UIBuildIssue(widget: name, "no binding: bind it to a gameplay value such as '\(UIBuildHUD.suggestedBind(for: w.type))'"))
        } else {
            let sample = UIBuild.lookup(w.bind, in: values)
            if sample == nil, !UIBuildHUD.isKnown(w.bind) {
                issues.append(UIBuildIssue(widget: name, "binds '\(w.bind)', which the gameplay HUD doesn't set and the file has no sample value for"))
            }
            if let sample, sample != .null, let shape = UIBuildHUD.shape(of: w.type) {
                let isArray = if case .array = sample { true } else { false }
                let isObject = if case .object = sample { true } else { false }
                let fits = switch shape {
                case .array: isArray
                case .object: isObject
                case .arrayOrObject: isArray || isObject
                }
                if !fits {
                    let wanted = shape == .array ? "a list" : shape == .object ? "an object" : "a list or an object"
                    issues.append(UIBuildIssue(widget: name, "'\(w.bind)' should be \(wanted) for a \(w.type.rawValue)"))
                }
            }
        }
        if w.slots < 0 { issues.append(UIBuildIssue(widget: name, "slots can't be negative")) }
        if w.columns < 0 { issues.append(UIBuildIssue(widget: name, "columns can't be negative")) }
        if w.cellSize < 0 { issues.append(UIBuildIssue(widget: name, "cellSize can't be negative")) }
        if w.type == .unitFrame || w.type == .unitGrid, !w.variant.isEmpty, !UIBuildHUD.unitVariants.contains(w.variant) {
            issues.append(UIBuildIssue(widget: name, "unknown variant '\(w.variant)' (one of \(UIBuildHUD.unitVariants.joined(separator: ", ")))"))
        }
        if w.type == .minimap, !w.variant.isEmpty, !UIBuildHUD.minimapVariants.contains(w.variant) {
            issues.append(UIBuildIssue(widget: name, "unknown variant '\(w.variant)' (one of \(UIBuildHUD.minimapVariants.joined(separator: ", ")))"))
        }
        if w.type == .worldMap, !w.variant.isEmpty, !UIBuildHUD.worldMapVariants.contains(w.variant) {
            issues.append(UIBuildIssue(widget: name, "unknown variant '\(w.variant)' (one of \(UIBuildHUD.worldMapVariants.joined(separator: ", ")))"))
        }
        if w.type == .minimap || w.type == .worldMap {
            if w.mapRadius < 0 { issues.append(UIBuildIssue(widget: name, "mapRadius can't be negative")) }
            let known = Set(MapMarkerKind.all + ["all", "all+mobs", "default", "mobs", "quest", "quests", "flight", "vendors", "gather", "nodes", "areas", "taxi"])
            for token in w.filter.split(whereSeparator: { $0 == "," || $0 == " " }) {
                let bare = token.hasPrefix("-") ? String(token.dropFirst()) : String(token)
                if !known.contains(bare), !known.contains(MapMarkerKind.all.first { $0.lowercased() == bare.lowercased() } ?? "") {
                    issues.append(UIBuildIssue(widget: name, "unknown marker kind '\(bare)' in filter (\(MapMarkerKind.all.joined(separator: ", ")))"))
                }
            }
        }
        if w.type == .auraRow, !w.filter.isEmpty, !UIBuildHUD.auraFilters.contains(w.filter) {
            issues.append(UIBuildIssue(widget: name, "unknown aura filter '\(w.filter)' (one of \(UIBuildHUD.auraFilters.joined(separator: ", ")))"))
        }
        if w.type == .list {
            for (i, column) in w.tableColumns.enumerated() where column.key.isEmpty {
                issues.append(UIBuildIssue(widget: name, "column \(i + 1) has no key"))
            }
        }
        if w.type == .chatBox {
            let known = Set(UIBuildHUD.chatTabKeys)
            for (i, tab) in w.tableColumns.enumerated() {
                if tab.title.isEmpty { issues.append(UIBuildIssue(widget: name, "tab \(i + 1) has no title")) }
                for key in tab.key.split(separator: ",").map({ $0.trimmingCharacters(in: .whitespaces) }) where !known.contains(key) {
                    issues.append(UIBuildIssue(widget: name, "tab \(i + 1) shows '\(key)', which isn't a chat channel (one of \(UIBuildHUD.chatTabKeys.joined(separator: ", ")))"))
                }
            }
            for option in w.variant.split(separator: " ").map(String.init) where !UIBuildHUD.chatOptions.contains(option) {
                issues.append(UIBuildIssue(widget: name, "unknown chat option '\(option)' (any of \(UIBuildHUD.chatOptions.joined(separator: ", ")))"))
            }
            if w.maxLength > 255 {
                issues.append(UIBuildIssue(widget: name, "maxLength \(w.maxLength) is longer than the server takes (255): longer lines are refused"))
            }
            if (w.width ?? 300) < 200 || (w.height ?? 160) < 80 {
                issues.append(UIBuildIssue(widget: name, "the chat box is small (at least 200 x 80 shows a few lines and the edit box)"))
            }
        }
        return issues
    }
}

// MARK: Default layouts

private func s(_ text: String) -> JSONValue { .string(text) }
private func n(_ number: Double) -> JSONValue { .double(number) }
private func i(_ number: Int) -> JSONValue { .int(Int64(number)) }
private func b(_ flag: Bool) -> JSONValue { .bool(flag) }
private func o(_ fields: [String: JSONValue]) -> JSONValue { .object(fields) }

extension UIBuild {
    /// The MMO HUD presets: the HUD and its windows.
    public static let mmoPresetNames = ["mmoHud", "mmoBags", "mmoCharacter", "mmoQuestLog", "mmoVendor", "mmoLoot", "mmoCombatLog",
                                        "mmoSpellbook", "mmoMap", "mmoCrafting"]

    static func mmoPreset(_ name: String) -> UIBuild? {
        switch name {
        case "mmoHud": mmoHud
        case "mmoBags": mmoBags
        case "mmoCharacter": mmoCharacter
        case "mmoQuestLog": mmoQuestLog
        case "mmoVendor": mmoVendor
        case "mmoLoot": mmoLoot
        case "mmoCombatLog": mmoCombatLog
        case "mmoSpellbook": mmoSpellbook
        case "mmoMap": mmoMap
        case "mmoCrafting": mmoCrafting
        default: nil
        }
    }

    /// The window presets `GameplayHUD` opens by name (its `toggle…` events and gameplay windows).
    public static let mmoWindows = ["bags": "mmoBags", "character": "mmoCharacter", "questLog": "mmoQuestLog", "vendor": "mmoVendor",
                                    "loot": "mmoLoot", "combatLog": "mmoCombatLog", "spellbook": "mmoSpellbook", "map": "mmoMap",
                                    "crafting": "mmoCrafting"]

    /// A classic MMO HUD: player frame top left with the target and its target beside it, the
    /// minimap top right (ACRO_NEEDS 30) with the player's buffs and debuffs left of it,
    /// party (or raid) frames on the left, the quest tracker on the right, the chat slot bottom
    /// left (ACRO_NEEDS 28), two action bars bottom center with the cast bar above them, the
    /// window buttons bottom right, nameplates, floating combat text, roll popups and dialogs.
    public static var mmoHud: UIBuild {
        var build = UIBuild(theme: "game", values: MMOSamples.hudValues, widgets: [
            // World-space and floating layers first, so frames draw over them.
            UIBuildWidget(id: "nameplates", type: .nameplates, anchor: .fill, bind: "nameplates", cellSize: 120),
            UIBuildWidget(id: "combatText", type: .combatText, anchor: .fill, bind: "combatText"),
            // Unit frames.
            UIBuildWidget(id: "playerFrame", type: .unitFrame, anchor: .topLeft, width: 248, event: "unit", bind: "player",
                          variant: "player"),
            UIBuildWidget(id: "targetFrame", type: .unitFrame, anchor: .topLeft, offset: Vec2(264, 0), width: 248, event: "unit",
                          bind: "target", visibleWhen: "target.exists", variant: "target"),
            UIBuildWidget(id: "targetTargetFrame", type: .unitFrame, anchor: .topLeft, offset: Vec2(528, 0), width: 150, event: "unit",
                          bind: "targetTarget", visibleWhen: "targetTarget.exists", variant: "small"),
            UIBuildWidget(id: "targetCast", type: .castBar, anchor: .topLeft, offset: Vec2(264, 108), width: 248, height: 22,
                          bind: "target.cast", visibleWhen: "target.cast"),
            UIBuildWidget(id: "focusFrame", type: .unitFrame, anchor: .topLeft, offset: Vec2(528, 64), width: 150, event: "unit",
                          bind: "focus", visibleWhen: "focus.exists", variant: "small"),
            UIBuildWidget(id: "partyFrames", type: .unitGrid, anchor: .left, offset: Vec2(0, -10), width: 176, event: "unit", bind: "party",
                          visibleWhen: "inParty", slots: 5, columns: 1, variant: "party"),
            UIBuildWidget(id: "raidFrames", type: .unitGrid, anchor: .left, offset: Vec2(0, -10), event: "unit", bind: "raid",
                          visibleWhen: "inRaid", slots: 25, columns: 5, cellSize: 74, variant: "raid"),
            // Top right: the minimap (round: corner radius half its size), with the player's auras beside it.
            UIBuildWidget(id: "minimap", type: .minimap, anchor: .topRight, width: 180, height: 180, cornerRadius: 90, event: "minimap",
                          bind: "minimap", cellSize: 14, variant: "north", mapRadius: 90),
            UIBuildWidget(id: "playerBuffs", type: .auraRow, anchor: .topRight, offset: Vec2(196, 0), bind: "player.auras", slots: 16,
                          columns: 8, cellSize: 32, filter: "buffs"),
            UIBuildWidget(id: "playerDebuffs", type: .auraRow, anchor: .topRight, offset: Vec2(196, 92), bind: "player.auras", slots: 8,
                          columns: 8, cellSize: 36, filter: "debuffs"),
            // Right: the quest tracker.
            UIBuildWidget(id: "questTracker", type: .list, anchor: .right, offset: Vec2(0, 20), width: 250, height: 220, event: "quest",
                          bind: "questTracker", cellSize: 20, tableColumns: [UIBuildColumn(key: "text")]),
            // Bottom left: the chat box (ACRO_NEEDS 28): General, Combat Log and Whispers tabs; Enter opens its edit box.
            UIBuildWidget(id: "chat", type: .chatBox, anchor: .bottomLeft, width: 392, height: 210, background: "#0A0E1480",
                          cornerRadius: 6, event: "chat", bind: "chat", placeholder: "Type a message or /help", maxLength: 255,
                          tableColumns: UIBuildHUD.chatTabs + [UIBuildColumn(key: "whisper", title: "Whispers")]),
            // Bottom center: action bars and the player's cast bar.
            UIBuildWidget(id: "actionBar1", type: .actionBar, anchor: .bottom, event: "action", bind: "actionBar1", slots: 12, cellSize: 38,
                          keybinds: "1 2 3 4 5 6 7 8 9 0 - ="),
            UIBuildWidget(id: "actionBar2", type: .actionBar, anchor: .bottom, offset: Vec2(0, 46), event: "action", bind: "actionBar2",
                          slots: 12, cellSize: 38, keybinds: "S1 S2 S3 S4 S5 S6 S7 S8 S9 S0 S- S="),
            UIBuildWidget(id: "playerCast", type: .castBar, anchor: .bottom, offset: Vec2(0, 104), width: 280, height: 24,
                          bind: "player.cast", visibleWhen: "player.cast"),
            UIBuildWidget(id: "errorText", type: .label, anchor: .top, offset: Vec2(0, 96), color: "danger", shadow: true,
                          bind: "errorText", visibleWhen: "errorText"),
            // Bottom right: the window buttons.
            UIBuildWidget(id: "menuButtons", type: .hstack, anchor: .bottomRight, spacing: 2),
            UIBuildWidget(id: "characterButton", type: .button, parent: "menuButtons", height: 26, text: "Char", fontSize: 11, event: "toggleCharacter"),
            UIBuildWidget(id: "spellbookButton", type: .button, parent: "menuButtons", height: 26, text: "Spells", fontSize: 11, event: "toggleSpellbook"),
            UIBuildWidget(id: "bagsButton", type: .button, parent: "menuButtons", height: 26, text: "Bags", fontSize: 11, event: "toggleBags"),
            UIBuildWidget(id: "questLogButton", type: .button, parent: "menuButtons", height: 26, text: "Quests", fontSize: 11, event: "toggleQuestLog"),
            UIBuildWidget(id: "combatLogButton", type: .button, parent: "menuButtons", height: 26, text: "Log", fontSize: 11, event: "toggleCombatLog"),
            UIBuildWidget(id: "mapButton", type: .button, parent: "menuButtons", height: 26, text: "Map", fontSize: 11, event: "toggleMap"),
            // Popups.
            UIBuildWidget(id: "rolls", type: .rollFrame, anchor: .top, offset: Vec2(0, 150), event: "roll", bind: "rolls", cellSize: 40),
            UIBuildWidget(id: "dialog", type: .dialog, anchor: .fill, event: "dialog", bind: "dialog", visibleWhen: "dialog"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    /// A window: a panel with a title, a close button sending `close`, and `body` below.
    private static func window(_ id: String, title: String, anchor: UIBuildAnchor, offset: Vec2 = .zero, width: Float, height: Float,
                               close: String, body: [UIBuildWidget], values: [String: JSONValue]) -> UIBuild {
        var widgets = [
            UIBuildWidget(id: id, type: .panel, anchor: anchor, offset: offset, width: width, height: height, padding: 12,
                          background: "panel", borderColor: "panelBorder", cornerRadius: 10),
            UIBuildWidget(id: id + "Title", type: .label, parent: id, anchor: .topLeft, text: title, fontSize: 17),
            UIBuildWidget(id: id + "Close", type: .button, parent: id, anchor: .topRight, offset: Vec2(-4, -4), height: 24, text: "Close", fontSize: 12,
                          event: close),
        ]
        widgets += body.map { var w = $0; if w.parent.isEmpty { w.parent = id }; return w }
        return UIBuild(theme: "game", values: values, widgets: widgets)
    }

    /// The bags: every bag slot in a grid, the weight carried (and its limit), other currencies,
    /// money at the bottom. Drag items onto equipment, the action bar, a vendor (sells) or other
    /// slots; right-click uses or equips.
    public static var mmoBags: UIBuild {
        window("bags", title: "Bags", anchor: .bottomRight, offset: Vec2(0, 40), width: 8 * 38 + 20, height: 208, close: "closeBags", body: [
            UIBuildWidget(id: "bagGrid", type: .itemGrid, anchor: .topLeft, offset: Vec2(0, 34), event: "bag", bind: "bags", columns: 8,
                          cellSize: 34),
            UIBuildWidget(id: "weight", type: .label, anchor: .topRight, offset: Vec2(84, 4), text: "Weight {weightText}", fontSize: 12,
                          color: "secondaryText", visibleWhen: "weightText"),
            UIBuildWidget(id: "currencies", type: .label, anchor: .bottomLeft, offset: Vec2(0, 26), text: "{currencyText}", fontSize: 12,
                          color: "#9FD8FF", visibleWhen: "currencyText"),
            UIBuildWidget(id: "money", type: .label, anchor: .bottomRight, text: "{moneyText}", color: "#FFD966", shadow: true),
            UIBuildWidget(id: "sortBags", type: .button, anchor: .bottomLeft, height: 24, text: "Sort", fontSize: 12, event: "sortBags"),
        ], values: ["bags": MMOSamples.bags, "moneyText": s("12g 34s 56c"), "weightText": s("23.5 / 60"), "currencyText": s("Honor 120  ·  Vale Tokens 5")])
    }

    /// Crafting: the recipes the player knows (and the open station offers) with what they take
    /// and make; click crafts one, right-click as many as the materials allow. The craft in
    /// progress shows its recipe and progress, with Cancel.
    public static var mmoCrafting: UIBuild {
        window("crafting", title: "Crafting{crafting.stationText}", anchor: .left, offset: Vec2(200, 0), width: 460, height: 420,
               close: "closeCrafting", body: [
                UIBuildWidget(id: "recipeList", type: .list, anchor: .topLeft, offset: Vec2(0, 34), width: 436, height: 300, event: "recipe",
                              bind: "crafting.recipes", cellSize: 34, tableColumns: [
                                UIBuildColumn(key: "icon", width: 34), UIBuildColumn(key: "name", title: "Recipe"),
                                UIBuildColumn(key: "inputsText", title: "Takes", width: 170),
                                UIBuildColumn(key: "timeText", title: "Time", width: 50, align: .right),
                              ]),
                UIBuildWidget(id: "craftStatus", type: .label, anchor: .bottomLeft, offset: Vec2(0, 30), text: "{crafting.statusText}",
                              color: "accent", visibleWhen: "crafting.crafting"),
                UIBuildWidget(id: "craftProgress", type: .bar, anchor: .bottomLeft, width: 300, height: 18, max: 1, kind: .progress, bind: "crafting.progress",
                              visibleWhen: "crafting.crafting"),
                UIBuildWidget(id: "cancelCraft", type: .button, anchor: .bottomRight, height: 24, text: "Cancel", fontSize: 12, event: "cancelCraft",
                              visibleWhen: "crafting.crafting"),
               ], values: ["crafting": MMOSamples.crafting])
    }

    /// The character: equipment slots (drag from the bags to equip, out to unequip) and stats.
    public static var mmoCharacter: UIBuild {
        window("character", title: "{player.name}  Level {player.level}", anchor: .left, offset: Vec2(200, 0), width: 470, height: 430,
               close: "closeCharacter", body: [
                UIBuildWidget(id: "equipmentGrid", type: .itemGrid, anchor: .topLeft, offset: Vec2(0, 34), event: "equipment",
                              bind: "equipment", columns: 4, cellSize: 44),
                UIBuildWidget(id: "statList", type: .list, anchor: .topRight, offset: Vec2(0, 34), width: 220, height: 360, bind: "stats",
                              cellSize: 22, tableColumns: [UIBuildColumn(key: "name", title: "Stat"),
                                                           UIBuildColumn(key: "value", title: "Value", width: 70, align: .right)]),
               ], values: ["player": MMOSamples.player, "equipment": MMOSamples.equipment, "stats": MMOSamples.stats])
    }

    /// The quest log: every quest with its status and progress; the selected quest's text and
    /// Abandon / Share.
    public static var mmoQuestLog: UIBuild {
        window("questLog", title: "Quest Log", anchor: .center, width: 560, height: 420, close: "closeQuestLog", body: [
            UIBuildWidget(id: "questList", type: .list, anchor: .topLeft, offset: Vec2(0, 34), width: 300, height: 330, event: "quest",
                          bind: "quests", cellSize: 26, tableColumns: [
                            UIBuildColumn(key: "title", title: "Quest"), UIBuildColumn(key: "progress", title: "Progress", width: 80, align: .right),
                          ]),
            UIBuildWidget(id: "questDetail", type: .vstack, anchor: .topRight, offset: Vec2(0, 34), width: 220, spacing: 6, align: .start),
            UIBuildWidget(id: "questTitle", type: .label, parent: "questDetail", text: "{questSelected.title}", fontSize: 16, color: "accent"),
            UIBuildWidget(id: "questText", type: .label, parent: "questDetail", width: 220, text: "{questSelected.description}", wrap: true),
            UIBuildWidget(id: "questObjectives", type: .label, parent: "questDetail", width: 220, text: "{questSelected.objectives}",
                          color: "secondaryText", wrap: true),
            UIBuildWidget(id: "questButtons", type: .hstack, anchor: .bottomRight, spacing: 6),
            UIBuildWidget(id: "abandonQuest", type: .button, parent: "questButtons", text: "Abandon", event: "abandonQuest"),
            UIBuildWidget(id: "shareQuest", type: .button, parent: "questButtons", text: "Share", event: "shareQuest"),
        ], values: ["quests": MMOSamples.quests, "questSelected": MMOSamples.questSelected])
    }

    /// A vendor: its offers (click buys one; drop a bag item here to sell it), the buyback list and repair.
    public static var mmoVendor: UIBuild {
        window("vendor", title: "{vendor.name}", anchor: .left, offset: Vec2(200, 0), width: 400, height: 470, close: "closeVendor", body: [
            UIBuildWidget(id: "vendorGreeting", type: .label, anchor: .topLeft, offset: Vec2(0, 30), text: "{vendor.greeting}",
                          color: "secondaryText"),
            UIBuildWidget(id: "vendorOffers", type: .list, anchor: .topLeft, offset: Vec2(0, 56), width: 376, height: 240, event: "vendor",
                          bind: "vendor.offers", cellSize: 34, tableColumns: [
                            UIBuildColumn(key: "icon", width: 34), UIBuildColumn(key: "name", title: "Item"),
                            UIBuildColumn(key: "priceText", title: "Price", width: 90, align: .right),
                            UIBuildColumn(key: "stockText", title: "Stock", width: 50, align: .right),
                          ]),
            UIBuildWidget(id: "buybackLabel", type: .label, anchor: .topLeft, offset: Vec2(0, 304), text: "Buy back", color: "secondaryText"),
            UIBuildWidget(id: "vendorBuyback", type: .list, anchor: .topLeft, offset: Vec2(0, 326), width: 376, height: 80, event: "buyback",
                          bind: "vendor.buyback", cellSize: 26, tableColumns: [
                            UIBuildColumn(key: "icon", width: 26), UIBuildColumn(key: "name"),
                            UIBuildColumn(key: "priceText", width: 90, align: .right),
                          ]),
            UIBuildWidget(id: "repair", type: .button, anchor: .bottomLeft, text: "Repair ({vendor.repairText})", event: "repair",
                          visibleWhen: "vendor.repairCost"),
            UIBuildWidget(id: "vendorMoney", type: .label, anchor: .bottomRight, text: "{moneyText}", color: "#FFD966", shadow: true),
        ], values: ["vendor": MMOSamples.vendor, "moneyText": s("12g 34s 56c")])
    }

    /// A loot window: click an item to take it, Take Money for the coins.
    public static var mmoLoot: UIBuild {
        window("loot", title: "Loot", anchor: .left, offset: Vec2(420, 40), width: 260, height: 300, close: "closeLoot", body: [
            UIBuildWidget(id: "lootItems", type: .list, anchor: .topLeft, offset: Vec2(0, 32), width: 236, height: 200, event: "loot",
                          bind: "loot.items", cellSize: 40, tableColumns: [UIBuildColumn(key: "icon", width: 40), UIBuildColumn(key: "label")]),
            UIBuildWidget(id: "lootMoney", type: .button, anchor: .bottomLeft, text: "Take {loot.moneyText}", event: "lootMoney",
                          visibleWhen: "loot.money"),
        ], values: ["loot": MMOSamples.loot])
    }

    /// The combat log: every line, filtered by kind with the buttons or by text with the search field.
    public static var mmoCombatLog: UIBuild {
        window("combatLog", title: "Combat Log", anchor: .bottomLeft, offset: Vec2(0, 180), width: 420, height: 260, close: "closeCombatLog",
               body: [
                UIBuildWidget(id: "logFilters", type: .hstack, anchor: .topRight, offset: Vec2(64, -2), spacing: 3),
                UIBuildWidget(id: "logAll", type: .button, parent: "logFilters", text: "All", event: "logFilterAll"),
                UIBuildWidget(id: "logDamage", type: .button, parent: "logFilters", text: "Damage", event: "logFilterDamage"),
                UIBuildWidget(id: "logHealing", type: .button, parent: "logFilters", text: "Heals", event: "logFilterHealing"),
                UIBuildWidget(id: "logAuras", type: .button, parent: "logFilters", text: "Auras", event: "logFilterAuras"),
                UIBuildWidget(id: "logSearch", type: .textField, anchor: .bottomLeft, width: 396, bind: "combatLogSearch",
                              placeholder: "Search the log"),
                // Colored lines with ability and unit links (hover for the ability's tooltip, shift-click to link it in chat).
                UIBuildWidget(id: "logLines", type: .chatBox, anchor: .topLeft, offset: Vec2(0, 34), width: 396, height: 170, event: "logLine",
                              bind: "combatLog", cellSize: 13, filter: "{combatLogFilter} {combatLogSearch}", variant: "log noFade"),
               ], values: ["combatLog": MMOSamples.combatLog, "combatLogFilter": s(""), "combatLogSearch": s("")])
    }

    /// The world map (M): the zone the player is in, or the continent of zone maps, with fog of
    /// war, quest areas, flight routes, place names, the player and the party. Drag pans, the
    /// wheel zooms, the buttons in its corner switch zone / continent; click pings.
    public static var mmoMap: UIBuild {
        window("map", title: "{worldMap.title}", anchor: .center, width: 820, height: 600, close: "closeMap", body: [
            UIBuildWidget(id: "worldMap", type: .worldMap, anchor: .fill, offset: Vec2(0, 34), cornerRadius: 6, event: "worldMap", bind: "worldMap",
                          cellSize: 16, variant: "zone"),
        ], values: ["worldMap": MMOSamples.worldMap])
    }

    /// The spellbook: the player's abilities; drag one onto an action bar.
    public static var mmoSpellbook: UIBuild {
        window("spellbook", title: "Spellbook", anchor: .left, offset: Vec2(200, 0), width: 330, height: 400, close: "closeSpellbook",
               body: [
                UIBuildWidget(id: "spellList", type: .list, anchor: .topLeft, offset: Vec2(0, 32), width: 306, height: 340, event: "spell",
                              bind: "spellbook", cellSize: 40, tableColumns: [
                                UIBuildColumn(key: "icon", width: 40), UIBuildColumn(key: "name"),
                                UIBuildColumn(key: "rankText", width: 60, align: .right),
                              ]),
               ], values: ["spellbook": MMOSamples.spellbook])
    }
}

/// Sample values for the MMO presets' previews (the same shapes `GameplayHUD` writes).
enum MMOSamples {
    static func aura(_ name: String, remaining: Double, duration: Double, stacks: Int = 1, harmful: Bool = false, dispel: String = "")
        -> JSONValue {
        o(["key": s(name), "name": s(name), "remaining": n(remaining), "duration": n(duration), "stacks": i(stacks), "harmful": b(harmful),
           "dispelType": s(dispel), "mine": b(true),
           "tooltip": .array([o(["text": s(name), "color": s(harmful ? "#FF5A4A" : "#7FD4FF")]),
                              s("\(Int(remaining)) seconds remaining")])])
    }

    static func unit(_ name: String, level: Int, health: Double, max: Double, power: Double = 0, powerMax: Double = 0,
                     powerType: String = "mana", reaction: String = "friendly", inCombat: Bool = false, threat: Int = 0,
                     auras: [JSONValue] = [], cast: JSONValue? = nil, isPlayer: Bool = true) -> JSONValue {
        var fields: [String: JSONValue] = [
            "exists": b(true), "name": s(name), "level": i(level), "health": n(health), "healthMax": n(max), "power": n(power),
            "powerMax": n(powerMax), "powerType": s(powerType), "reaction": s(reaction), "inCombat": b(inCombat), "threat": i(threat),
            "dead": b(health <= 0), "isPlayer": b(isPlayer), "auras": .array(auras),
        ]
        if let cast { fields["cast"] = cast }
        return o(fields)
    }

    static var player: JSONValue {
        unit("Doug", level: 12, health: 812, max: 1040, power: 640, powerMax: 900, inCombat: true, auras: [
            aura("Arcane Intellect", remaining: 1440, duration: 1800), aura("Frost Armor", remaining: 912, duration: 1800),
            aura("Renew", remaining: 9, duration: 15), aura("Chilled", remaining: 3, duration: 8, harmful: true, dispel: "magic"),
        ], cast: o(["name": s("Frost Bolt"), "progress": n(0.62), "remaining": n(0.57), "duration": n(1.5), "state": s("casting"),
                    "interruptible": b(true)]))
    }

    static var hudValues: [String: JSONValue] {
        let ogreCast = o(["name": s("Ground Slam"), "progress": n(0.35), "remaining": n(1.3), "duration": n(2), "state": s("casting"),
                          "interruptible": b(true)])
        let target = unit("Ogre Brute", level: 13, health: 3100, max: 5000, reaction: "hostile", inCombat: true, threat: 3, auras: [
            aura("Corruption", remaining: 14, duration: 18, harmful: true), aura("Chilled", remaining: 5, duration: 8, stacks: 2, harmful: true),
        ], cast: ogreCast, isPlayer: false)
        let party: [JSONValue] = [
            player, unit("Brann", level: 12, health: 1310, max: 1600, power: 40, powerMax: 100, powerType: "rage", inCombat: true),
            unit("Ilsa", level: 11, health: 380, max: 820, power: 700, powerMax: 760, inCombat: true),
            unit("Tobin", level: 12, health: 0, max: 900, power: 0, powerMax: 100, powerType: "energy"),
            unit("Mara", level: 12, health: 905, max: 950, power: 300, powerMax: 820, inCombat: true),
        ]
        var slots: [JSONValue] = []
        let names = ["Frost Bolt", "Fire Blast", "Frost Nova", "Counterspell", "Blink", "Arcane Missiles", "Ice Block", "Healing Potion"]
        for (k, name) in names.enumerated() {
            var slot: [String: JSONValue] = ["ability": s(name), "name": s(name), "usable": b(true), "inRange": b(true),
                                             "enoughResource": b(true), "gcd": n(0.6), "gcdDuration": n(1.5)]
            if k == 1 { slot["cooldown"] = n(5.2); slot["cooldownDuration"] = n(8) }
            if k == 2 { slot["cooldown"] = n(17); slot["cooldownDuration"] = n(25) }
            if k == 4 { slot["charges"] = i(1); slot["maxCharges"] = i(2) }
            if k == 5 { slot["inRange"] = b(false) }
            if k == 6 { slot["enoughResource"] = b(false) }
            if k == 7 { slot["item"] = s("healingPotion"); slot["count"] = i(4); slot["ability"] = nil }
            slots.append(o(slot))
        }
        return [
            "player": player, "target": target, "targetTarget": unit("Doug", level: 12, health: 812, max: 1040),
            "party": .array(party), "inParty": b(true), "actionBar1": .array(slots), "actionBar2": .array([]),
            "questTracker": .array([o(["text": s("Wolf Cull")]), o(["text": s("  Wolves slain: 3/5")]),
                                    o(["text": s("Pelts for Ilsa")]), o(["text": s("  Wolf pelt: 1/4")])]),
            "combatText": .array([]), "nameplates": .array([]), "rolls": .array([]), "moneyText": s("12g 34s 56c"),
            "chat": chat, "chatNames": .array(["Brann", "Ilsa", "Tobin", "Mara"].map(s)), "chatChannels": .array([s("traders")]),
            "combatLog": combatLog,
            "minimap": minimap,
        ]
    }

    static func marker(_ kind: String, _ x: Double, _ z: Double, label: String, state: String = "", tracked: Bool = false, radius: Double = 0)
        -> JSONValue {
        var fields: [String: JSONValue] = ["kind": s(kind), "x": n(x), "z": n(z), "label": s(label)]
        if !state.isEmpty { fields["state"] = s(state) }
        if tracked { fields["tracked"] = b(true) }
        if radius > 0 { fields["radius"] = n(radius) }
        return o(fields)
    }

    /// A minimap with no zone baked (the preview draws its plain backdrop) and a few markers.
    static var minimap: JSONValue {
        o(["zoneName": s("Elmsbrook Vale"), "player": o(["x": n(0), "z": n(0), "heading": n(0.6)]), "markers": minimapMarkers])
    }

    static var minimapMarkers: JSONValue {
        .array([
            marker("party", 18, -12, label: "Brann"), marker("party", 30, 22, label: "Ilsa"), marker("party", -140, 60, label: "Mara", tracked: true),
            marker("questGiver", -26, -30, label: "Ranger Ilsa\nWolf Cull", state: "available"),
            marker("questTurnIn", 40, -40, label: "Old Brann\nPelts for Ilsa", state: "ready"),
            marker("questArea", -50, 45, label: "Wolf Cull\nWolves slain", state: "active", radius: 28),
            marker("vendor", 10, 40, label: "Blacksmith"), marker("flightMaster", -55, -10, label: "Gryphon Master"),
            marker("gathering", 60, 10, label: "Copper Vein"),
        ])
    }

    static var worldMap: JSONValue {
        o(["title": s("Elmsbrook Vale"), "zone": s("Elmsbrook Vale"), "continent": s("Eastlands"), "player": o(["x": n(0), "z": n(0), "heading": n(0.6)]),
           "zones": .array([o(["name": s("Elmsbrook Vale"), "bounds": .array([n(-256), n(-256), n(256), n(256)]), "tileSize": i(256), "zooms": i(3)])]),
           "markers": minimapMarkers,
           "current": i(0)])
    }

    /// A chat line in the shape `GameplayHUD` writes.
    static func chatLine(_ id: Int, _ channel: String, sender: String = "", text: String, channelName: String = "", target: String = "",
                         echo: Bool = false, links: [JSONValue] = []) -> JSONValue {
        o(["id": i(id), "channel": s(channel), "channelName": s(channelName), "sender": s(sender), "target": s(target), "text": s(text),
           "time": n(1_764_670_000 + Double(id) * 37), "echo": b(echo), "links": .array(links)])
    }

    static func link(_ kind: String, _ id: String, _ text: String, quality: String = "", tooltip: [JSONValue] = []) -> JSONValue {
        var fields: [String: JSONValue] = ["kind": s(kind), "id": s(id), "text": s(text)]
        if !quality.isEmpty { fields["quality"] = s(quality) }
        if !tooltip.isEmpty { fields["tooltip"] = .array(tooltip) }
        return o(fields)
    }

    static var chat: JSONValue {
        let axe = link("item", "greatAxe", "[Great Axe]", quality: "epic", tooltip: [
            o(["text": s("Great Axe"), "color": s("#A335EE")]), o(["text": s("Two-Hand")]), o(["text": s("+22 Strength"), "color": s("#1EFF00")]),
        ])
        return .array([
            chatLine(1, "system", text: "Welcome to the Ember Vale. Type /help for chat commands."),
            chatLine(2, "say", sender: "Brann", text: "Pull the ogre to the bridge, I'll hold it there."),
            chatLine(3, "party", sender: "Ilsa", text: "Mana at 40%, give me a moment."),
            chatLine(4, "trade", sender: "Mara", text: "WTS [Great Axe], 5g or best offer", channelName: "Ember Vale", links: [axe]),
            chatLine(5, "whisper", sender: "Tobin", text: "Can you help with [Wolf Cull]?", links: [link("quest", "wolfCull", "[Wolf Cull]")]),
            chatLine(6, "guild", sender: "Brann", text: "Raid tonight, bring potions!", channelName: "Ember Knights"),
            chatLine(7, "system", text: "Doug rolls 87 (1-100)"),
        ])
    }

    static func item(_ name: String, quality: String, count: Int = 1, location: String) -> JSONValue {
        o(["location": s(location), "item": s(name), "name": s(name), "quality": s(quality), "count": i(count),
           "tooltip": .array([o(["text": s(name), "color": s(UIBuildHUD.qualityColor(quality))])])])
    }

    static var bags: JSONValue {
        var cells: [JSONValue] = []
        let items: [(String, String, Int)] = [("Copper Sword", "common", 1), ("Linen Cloth", "common", 12), ("Healing Potion", "common", 4),
                                               ("Wolf Pelt", "poor", 3), ("Signet Ring", "rare", 1), ("Great Axe", "epic", 1)]
        for k in 0..<16 {
            if k < items.count {
                cells.append(item(items[k].0, quality: items[k].1, count: items[k].2, location: "0:\(k)"))
            } else {
                cells.append(o(["location": s("0:\(k)"), "empty": b(true)]))
            }
        }
        return .array(cells)
    }

    static var equipment: JSONValue {
        let slots = ["head", "neck", "shoulders", "back", "chest", "shirt", "tabard", "wrists", "hands", "waist", "legs", "feet",
                     "finger1", "finger2", "trinket1", "trinket2", "mainHand", "offHand", "ranged"]
        return .array(slots.map { slot in
            if slot == "mainHand" { return item("Copper Sword", quality: "uncommon", location: slot) }
            if slot == "chest" { return item("Apprentice Robe", quality: "common", location: slot) }
            return o(["location": s(slot), "slot": s(slot), "empty": b(true)])
        })
    }

    static var stats: JSONValue {
        .array([("Strength", "14"), ("Agility", "11"), ("Stamina", "18"), ("Intellect", "31"), ("Spell Power", "48"),
                ("Critical Strike %", "6.2"), ("Armor", "210")].map { o(["name": s($0.0), "value": s($0.1)]) })
    }

    static var quests: JSONValue {
        .array([o(["quest": s("wolfCull"), "title": s("Wolf Cull"), "progress": s("3/5"), "status": s("active")]),
                o(["quest": s("peltsForIlsa"), "title": s("Pelts for Ilsa"), "progress": s("1/4"), "status": s("active")]),
                o(["quest": s("errands"), "title": s("Errands"), "progress": s("Done"), "status": s("ready")])])
    }

    static var questSelected: JSONValue {
        o(["title": s("Wolf Cull"), "description": s("Thin the pack."), "objectives": s("Wolves slain: 3/5")])
    }

    static var vendor: JSONValue {
        o(["open": b(true), "name": s("Blacksmith"), "greeting": s("Need steel?"), "repairCost": i(140), "repairText": s("1s 40c"),
           "offers": .array([
            o(["index": i(0), "item": s("copperSword"), "name": s("Copper Sword"), "quality": s("common"), "priceText": s("1s 20c"),
               "stockText": s("")]),
            o(["index": i(1), "item": s("healingPotion"), "name": s("Healing Potion"), "quality": s("common"), "priceText": s("25c"),
               "stockText": s("5")]),
            o(["index": i(2), "item": s("signetRing"), "name": s("Signet Ring"), "quality": s("rare"), "priceText": s("2s"),
               "stockText": s("1")]),
           ]), "buyback": .array([])])
    }

    static var crafting: JSONValue {
        func recipe(_ id: String, _ name: String, _ inputs: String, _ time: String, can: Bool) -> JSONValue {
            o(["recipe": s(id), "name": s(name), "inputsText": s(inputs), "outputsText": s(name), "timeText": s(time), "can": b(can),
               "color": s(can ? "" : "#8A8A8A")])
        }
        return o(["open": b(true), "station": s("anvil"), "stationText": s(" (Anvil)"), "crafting": b(true), "recipe": s("copperSword"),
                  "name": s("Copper Sword"), "progress": n(0.4), "left": i(2), "done": i(1), "statusText": s("Copper Sword: 1 done, 2 to go"),
                  "recipes": .array([recipe("smeltCopper", "Smelt Copper", "2 Copper Ore", "2s", can: true),
                                     recipe("copperSword", "Copper Sword", "3 Copper Bar, 2 Leather Strip, 10c", "5s", can: true),
                                     recipe("signetRing", "Signet of the Vale", "2 Copper Bar, 5 Vale Tokens", "8s", can: false)])])
    }

    static var loot: JSONValue {
        o(["open": b(true), "money": i(230), "moneyText": s("2s 30c"), "items": .array([
            o(["index": i(0), "item": s("wolfPelt"), "name": s("Wolf Pelt"), "label": s("2 x Wolf Pelt"), "quality": s("poor"), "count": i(2)]),
            o(["index": i(1), "item": s("greatAxe"), "name": s("Great Axe"), "label": s("Great Axe"), "quality": s("epic"), "count": i(1)]),
        ])])
    }

    static var combatLog: JSONValue {
        .array([o(["text": s("Your Frost Bolt hits Ogre Brute for 42 frost."), "kind": s("damage"), "category": s("damage")]),
                o(["text": s("Ogre Brute gains Chilled."), "kind": s("auraApplied"), "category": s("aura")]),
                o(["text": s("Ilsa's Renew heals you for 18."), "kind": s("periodicHeal"), "category": s("heal")])])
    }

    static var spellbook: JSONValue {
        .array(["Frost Bolt", "Fire Blast", "Frost Nova", "Counterspell", "Blink"].map {
            o(["ability": s($0), "name": s($0), "rankText": s("Rank 1")])
        })
    }
}
