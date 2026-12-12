#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The settings presets of the UI / HUD Builder (Roadmap 5C, ACRO_NEEDS 29): "settings" (UI scale,
// audio volumes, graphics quality, mouse sensitivity, invert Y, click-to-move, subtitles and a
// Key Bindings button) and "keybinds" (the keybind screen). `GameSettingsScreen` and
// `KeybindSettings` (Engine) fill their values and answer their events; the samples here are
// what they write, so the UI tab previews the real screens.
//
// Keybind screen values: `keybinds.rows` (the `keybindList` rows: {header} or {id, name,
// slot1, slot2, slot1Conflict, slot2Conflict, listening, listenText}; `id` is the action), `keybinds.categories`
// ({category, name, selected, conflicts}), `keybinds.gamepad` (the gamepad tab is showing),
// `keybinds.slot1Title` / `slot2Title`, `keybinds.search`, `keybinds.status` (conflicts),
// `keybinds.capturing`, `keybinds.listenAction`, `keybinds.listenSeconds`, `keybinds.conflict`,
// `keybinds.conflictText`, `keybinds.clickToMove`.
// Its events: `keybind` and `keybindCategory` (the lists), `keybinds.keyboard`,
// `keybinds.gamepad`, `keybinds.resetAll`, `keybinds.resetAction`, `keybinds.unbind`,
// `keybinds.close`, `keybinds.conflictUnbind`, `keybinds.conflictSwap`, `keybinds.conflictCancel`,
// `keybinds.clickToMove`.

/// Rows of the keybind screen, from a keymap (shared by the preset's samples and `KeybindSettings`).
public enum UIBuildKeybinds {
    /// The category id that lists every action.
    public static let allCategory = "all"

    /// The `keybindList` rows for `map`: actions of `category` ("all": every category, with a
    /// header per category) whose name, keywords, category or binding text contain every word
    /// of `search`, showing the keyboard pair or the gamepad pair.
    public static func rows(_ map: KeybindMap, category: String = allCategory, search: String = "", gamepad: Bool = false,
                            style: KeybindGlyphStyle = .xbox, listening: KeybindRef? = nil) -> [JSONValue] {
        let conflicted = Set(map.conflicts.flatMap(\.refs))
        let slots = KeybindSlot.slots(gamepad: gamepad)
        let words = search.lowercased().split(separator: " ").map(String.init)
        var rows: [JSONValue] = []
        for group in groups(map) where category == allCategory || group.id == category {
            var groupRows: [JSONValue] = []
            for action in group.actions {
                let texts = slots.map { action[$0].map { KeybindNames.long($0, style: style) } ?? "" }
                if !words.isEmpty {
                    let haystack = ([action.name, action.id, action.keywords, group.name] + texts).joined(separator: " ").lowercased()
                    guard words.allSatisfy(haystack.contains) else { continue }
                }
                var fields: [String: JSONValue] = [
                    "id": .string(action.id), "name": .string(action.name), "category": .string(group.id),
                    "slot1": .string(texts[0]), "slot2": .string(texts[1]),
                ]
                for (k, slot) in slots.enumerated() where conflicted.contains(KeybindRef(action.id, slot)) {
                    fields["slot\(k + 1)Conflict"] = .bool(true)
                }
                if let listening, listening.action == action.id, let column = slots.firstIndex(of: listening.slot) {
                    fields["listening"] = .int(Int64(column + 1))
                    fields["listenText"] = .string("Press a key…")
                }
                groupRows.append(.object(fields))
            }
            if groupRows.isEmpty { continue }
            if category == allCategory { rows.append(.object(["header": .string(group.name)])) }
            rows += groupRows
        }
        return rows
    }

    /// The category rows: "All" then each category with actions, `selected` marked, with its conflict count.
    public static func categories(_ map: KeybindMap, selected: String = allCategory) -> [JSONValue] {
        let conflicted = Set(map.conflicts.flatMap(\.refs).map(\.action))
        var rows: [JSONValue] = [.object(["category": .string(allCategory), "name": .string("All"),
                                          "selected": .bool(selected == allCategory), "conflicts": .int(Int64(conflicted.count))])]
        for group in groups(map) {
            let count = group.actions.filter { conflicted.contains($0.id) }.count
            rows.append(.object(["category": .string(group.id), "name": .string(group.name), "selected": .bool(selected == group.id),
                                 "conflicts": .int(Int64(count))]))
        }
        return rows
    }

    /// The actions by category, in the map's category order (actions in unknown categories last, under "Other").
    public static func groups(_ map: KeybindMap) -> [(id: String, name: String, actions: [KeybindAction])] {
        var result: [(id: String, name: String, actions: [KeybindAction])] = []
        for category in map.categories {
            let actions = map.actions.filter { $0.category == category.id }
            if !actions.isEmpty { result.append((category.id, category.name, actions)) }
        }
        let known = Set(map.categories.map(\.id))
        let other = map.actions.filter { !known.contains($0.category) }
        if !other.isEmpty { result.append(("other", "Other", other)) }
        return result
    }

    /// "B is bound to both Bags and Jump" lines for the screen's warning (nil: no conflicts).
    public static func status(_ map: KeybindMap, gamepad: Bool, style: KeybindGlyphStyle = .xbox) -> String? {
        let conflicts = map.conflicts.filter { $0.keybind.isGamepad == gamepad }
        guard let first = conflicts.first else { return nil }
        let names = first.refs.map { map.action($0.action)?.name ?? $0.action }
        let more = conflicts.count > 1 ? " (+\(conflicts.count - 1) more)" : ""
        return "Conflict: \(KeybindNames.long(first.keybind, style: style)) is bound to \(names.joined(separator: " and "))\(more)"
    }

    /// Every value the keybind screen reads, for `map` in a state (the preset's samples and `KeybindSettings`).
    public static func values(_ map: KeybindMap, category: String = allCategory, search: String = "", gamepad: Bool = false,
                              style: KeybindGlyphStyle = .xbox, listening: KeybindRef? = nil) -> [String: JSONValue] {
        [
            "keybinds.rows": .array(rows(map, category: category, search: search, gamepad: gamepad, style: style, listening: listening)),
            "keybinds.categories": .array(categories(map, selected: category)),
            "keybinds.gamepad": .bool(gamepad),
            "keybinds.slot1Title": .string(gamepad ? "Gamepad" : "Primary"),
            "keybinds.slot2Title": .string(gamepad ? "Gamepad (alt)" : "Secondary"),
            "keybinds.status": .string(status(map, gamepad: gamepad, style: style) ?? ""),
            "keybinds.clickToMove": .bool(map.clickToMove),
        ]
    }
}

private func s(_ text: String) -> JSONValue { .string(text) }

extension UIBuild {
    /// The settings presets: the general settings screen and the keybind screen.
    public static let settingsPresetNames = ["settings", "keybinds"]

    static func settingsPreset(_ name: String) -> UIBuild? {
        switch name {
        case "settings": settings
        case "keybinds": keybinds
        default: nil
        }
    }

    /// The keybind screen: category list on the left, the actions with their two bindings on
    /// the right (Keyboard & Mouse / Gamepad tabs), search, conflict warnings, Reset / Unbind,
    /// click-to-move, and the "Press a key" and conflict prompts. Mouse, keyboard and gamepad
    /// (D-pad moves, A rebinds, the shoulders switch tabs) all work.
    public static var keybinds: UIBuild {
        var values = UIBuildKeybinds.values(.mmo, listening: nil)
        values["keybinds.search"] = s("")
        values["keybinds.capturing"] = .bool(false)
        values["keybinds.listenAction"] = s("Jump (Primary)")
        values["keybinds.listenSeconds"] = s("6")
        values["keybinds.conflict"] = .bool(false)
        values["keybinds.conflictText"] = s("B is already bound to Bags.")
        let window = "keybindsWindow"
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15), focus: "keybindList",
                            values: values, widgets: [
            UIBuildWidget(id: "keybindsDim", type: .panel, anchor: .fill, background: "#000000B3"),
            UIBuildWidget(id: window, type: .panel, anchor: .center, width: 960, height: 620, padding: 18, background: "#11141BF7",
                          borderColor: "panelBorder", cornerRadius: 12),
            UIBuildWidget(id: "keybindsTitle", type: .label, parent: window, anchor: .topLeft, text: "Key Bindings", fontSize: 22),
            UIBuildWidget(id: "keybindsTabs", type: .hstack, parent: window, anchor: .topLeft, offset: Vec2(0, 44), spacing: 6),
            UIBuildWidget(id: "keybindsTabKeyboard", type: .button, parent: "keybindsTabs", text: "Keyboard & Mouse", primary: true,
                          event: "keybinds.keyboard", visibleWhen: "!keybinds.gamepad"),
            UIBuildWidget(id: "keybindsTabKeyboardOff", type: .button, parent: "keybindsTabs", text: "Keyboard & Mouse",
                          event: "keybinds.keyboard", visibleWhen: "keybinds.gamepad"),
            UIBuildWidget(id: "keybindsTabGamepad", type: .button, parent: "keybindsTabs", text: "Gamepad", primary: true,
                          event: "keybinds.gamepad", visibleWhen: "keybinds.gamepad"),
            UIBuildWidget(id: "keybindsTabGamepadOff", type: .button, parent: "keybindsTabs", text: "Gamepad",
                          event: "keybinds.gamepad", visibleWhen: "!keybinds.gamepad"),
            UIBuildWidget(id: "keybindsSearch", type: .textField, parent: window, anchor: .topRight, offset: Vec2(0, 44), width: 280,
                          bind: "keybinds.search", placeholder: "Search actions or keys"),
            UIBuildWidget(id: "keybindCategories", type: .keybindList, parent: window, anchor: .topLeft, offset: Vec2(0, 92),
                          width: 196, height: 420, background: "#00000033", cornerRadius: 6, event: "keybindCategory",
                          bind: "keybinds.categories", cellSize: 32),
            UIBuildWidget(id: "keybindList", type: .keybindList, parent: window, anchor: .topLeft, offset: Vec2(212, 92), width: 712,
                          height: 420, event: "keybind", bind: "keybinds.rows", cellSize: 32, tableColumns: [
                            UIBuildColumn(key: "name", title: "Action"),
                            UIBuildColumn(key: "slot1", title: "{keybinds.slot1Title}", width: 190, align: .center),
                            UIBuildColumn(key: "slot2", title: "{keybinds.slot2Title}", width: 190, align: .center),
                          ]),
            UIBuildWidget(id: "keybindsStatus", type: .label, parent: window, anchor: .bottomLeft, offset: Vec2(0, 46),
                          text: "{keybinds.status}", color: "warning", visibleWhen: "keybinds.status"),
            UIBuildWidget(id: "keybindsHint", type: .label, parent: window, anchor: .bottomLeft, offset: Vec2(0, 46),
                          text: "Click or press Enter (A) to change a binding. Right-click, Delete or X (gamepad) clears it.",
                          fontSize: 12, color: "secondaryText", visibleWhen: "!keybinds.status"),
            UIBuildWidget(id: "keybindsClickToMove", type: .toggle, parent: window, anchor: .bottomLeft, text: "Click to move",
                          event: "keybinds.clickToMove", bind: "keybinds.clickToMove", toggleStyle: .switch),
            UIBuildWidget(id: "keybindsFooter", type: .hstack, parent: window, anchor: .bottomRight, spacing: 8),
            UIBuildWidget(id: "keybindsResetAll", type: .button, parent: "keybindsFooter", text: "Reset All", event: "keybinds.resetAll"),
            UIBuildWidget(id: "keybindsResetAction", type: .button, parent: "keybindsFooter", text: "Reset Action",
                          event: "keybinds.resetAction"),
            UIBuildWidget(id: "keybindsUnbind", type: .button, parent: "keybindsFooter", text: "Unbind", event: "keybinds.unbind"),
            UIBuildWidget(id: "keybindsDone", type: .button, parent: "keybindsFooter", text: "Done", primary: true, event: "keybinds.close"),
            // "Press a key" prompt: blocks clicks while a rebind waits.
            UIBuildWidget(id: "keybindsListenDim", type: .panel, anchor: .fill, background: "#000000B3", visibleWhen: "keybinds.capturing"),
            UIBuildWidget(id: "keybindsListen", type: .vstack, parent: "keybindsListenDim", anchor: .center, width: 440, padding: 20,
                          spacing: 8, align: .center, background: "#0B0F18FF", borderColor: "accent", cornerRadius: 12),
            UIBuildWidget(id: "keybindsListenTitle", type: .label, parent: "keybindsListen", text: "Press a key or button for",
                          textAlign: .center),
            UIBuildWidget(id: "keybindsListenAction", type: .label, parent: "keybindsListen", text: "{keybinds.listenAction}",
                          fontSize: 20, color: "accent", textAlign: .center),
            UIBuildWidget(id: "keybindsListenHint", type: .label, parent: "keybindsListen",
                          text: "Esc (or Menu) cancels · {keybinds.listenSeconds}s", fontSize: 12, color: "secondaryText", textAlign: .center),
            // Conflict prompt.
            UIBuildWidget(id: "keybindsConflictDim", type: .panel, anchor: .fill, background: "#000000B3", visibleWhen: "keybinds.conflict"),
            UIBuildWidget(id: "keybindsConflict", type: .vstack, parent: "keybindsConflictDim", anchor: .center, width: 480, padding: 20,
                          spacing: 14, background: "#161A23FF", borderColor: "warning", cornerRadius: 12),
            UIBuildWidget(id: "keybindsConflictText", type: .label, parent: "keybindsConflict", width: 440, text: "{keybinds.conflictText}",
                          wrap: true),
            UIBuildWidget(id: "keybindsConflictButtons", type: .hstack, parent: "keybindsConflict", spacing: 8, justify: .end),
            UIBuildWidget(id: "keybindsConflictUnbind", type: .button, parent: "keybindsConflictButtons", text: "Unbind Other",
                          primary: true, event: "keybinds.conflictUnbind"),
            UIBuildWidget(id: "keybindsConflictSwap", type: .button, parent: "keybindsConflictButtons", text: "Swap",
                          event: "keybinds.conflictSwap"),
            UIBuildWidget(id: "keybindsConflictCancel", type: .button, parent: "keybindsConflictButtons", text: "Cancel",
                          event: "keybinds.conflictCancel"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    /// The general settings screen (Roadmap 5C basics): interface scale, audio volumes,
    /// graphics quality, mouse sensitivity, invert Y, click-to-move, subtitles, a Key
    /// Bindings button that opens the keybind screen, and Graphics…, Audio… and
    /// Accessibility… buttons that open the settings pages (UIBuildMenus.swift).
    public static var settings: UIBuild {
        let window = "settingsWindow"
        // Two columns: interface and audio on the left; graphics, controls and accessibility on the right.
        func section(_ id: String, _ parent: String, _ title: String) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .label, parent: parent, text: title, fontSize: 15, color: "accent")
        }
        func row(_ id: String, _ parent: String) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .hstack, parent: parent, spacing: 12)
        }
        func name(_ id: String, _ parent: String, _ text: String) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .label, parent: parent, width: 168, text: text)
        }
        func slider(_ id: String, _ parent: String, bind: String, min: Float, max: Float, step: Float, value: Float) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .slider, parent: parent, width: 168, value: value, max: max, event: "settings.changed", bind: bind,
                          min: min, step: step)
        }
        func amount(_ id: String, _ parent: String, _ key: String) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .label, parent: parent, width: 64, text: "{\(key)}", color: "secondaryText", textAlign: .right)
        }
        func toggle(_ id: String, _ parent: String, _ text: String, bind: String) -> UIBuildWidget {
            UIBuildWidget(id: id, type: .toggle, parent: parent, text: text, event: "settings.changed", bind: bind, toggleStyle: .switch)
        }
        let left = "settingsLeft", right = "settingsRight"
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15), focus: "settingsUIScale",
                            values: [
            "uiScale": .double(1), "settings.uiScaleText": s("100%"),
            "settings.masterVolume": .double(1), "settings.musicVolume": .double(0.8), "settings.effectsVolume": .double(1),
            "settings.voiceVolume": .double(1), "settings.masterText": s("100%"), "settings.musicText": s("80%"),
            "settings.effectsText": s("100%"), "settings.voiceText": s("100%"),
            "settings.quality": .double(2), "settings.qualityName": s("High"),
            "settings.mouseSensitivity": .double(1), "settings.mouseSensitivityText": s("1.0×"),
            "settings.invertY": .bool(false), "settings.clickToMove": .bool(false), "settings.subtitles": .bool(true),
        ], widgets: [
            UIBuildWidget(id: "settingsDim", type: .panel, anchor: .fill, background: "#000000B3"),
            UIBuildWidget(id: window, type: .panel, anchor: .center, width: 940, height: 540, padding: 20, background: "#11141BF7",
                          borderColor: "panelBorder", cornerRadius: 12),
            UIBuildWidget(id: "settingsTitle", type: .label, parent: window, anchor: .topLeft, text: "Settings", fontSize: 22),
            UIBuildWidget(id: left, type: .vstack, parent: window, anchor: .topLeft, offset: Vec2(0, 48), width: 430, spacing: 8, align: .start),
            UIBuildWidget(id: right, type: .vstack, parent: window, anchor: .topRight, offset: Vec2(0, 48), width: 430, spacing: 8, align: .start),
            section("settingsInterface", left, "Interface"),
            row("settingsUIScaleRow", left), name("settingsUIScaleName", "settingsUIScaleRow", "UI scale"),
            slider("settingsUIScale", "settingsUIScaleRow", bind: "uiScale", min: 0.5, max: 2, step: 0.05, value: 1),
            amount("settingsUIScaleText", "settingsUIScaleRow", "settings.uiScaleText"),
            section("settingsAudio", left, "Audio"),
            row("settingsMasterRow", left), name("settingsMasterName", "settingsMasterRow", "Master volume"),
            slider("settingsMaster", "settingsMasterRow", bind: "settings.masterVolume", min: 0, max: 1, step: 0.05, value: 1),
            amount("settingsMasterText", "settingsMasterRow", "settings.masterText"),
            row("settingsMusicRow", left), name("settingsMusicName", "settingsMusicRow", "Music"),
            slider("settingsMusic", "settingsMusicRow", bind: "settings.musicVolume", min: 0, max: 1, step: 0.05, value: 0.8),
            amount("settingsMusicText", "settingsMusicRow", "settings.musicText"),
            row("settingsEffectsRow", left), name("settingsEffectsName", "settingsEffectsRow", "Sound effects"),
            slider("settingsEffects", "settingsEffectsRow", bind: "settings.effectsVolume", min: 0, max: 1, step: 0.05, value: 1),
            amount("settingsEffectsText", "settingsEffectsRow", "settings.effectsText"),
            row("settingsVoiceRow", left), name("settingsVoiceName", "settingsVoiceRow", "Voice"),
            slider("settingsVoice", "settingsVoiceRow", bind: "settings.voiceVolume", min: 0, max: 1, step: 0.05, value: 1),
            amount("settingsVoiceText", "settingsVoiceRow", "settings.voiceText"),
            section("settingsGraphics", right, "Graphics"),
            row("settingsQualityRow", right), name("settingsQualityName", "settingsQualityRow", "Quality"),
            slider("settingsQuality", "settingsQualityRow", bind: "settings.quality", min: 0, max: 3, step: 1, value: 2),
            amount("settingsQualityText", "settingsQualityRow", "settings.qualityName"),
            section("settingsControls", right, "Controls"),
            row("settingsMouseRow", right), name("settingsMouseName", "settingsMouseRow", "Mouse sensitivity"),
            slider("settingsMouse", "settingsMouseRow", bind: "settings.mouseSensitivity", min: 0.1, max: 3, step: 0.1, value: 1),
            amount("settingsMouseText", "settingsMouseRow", "settings.mouseSensitivityText"),
            toggle("settingsInvertY", right, "Invert Y", bind: "settings.invertY"),
            toggle("settingsClickToMove", right, "Click to move", bind: "settings.clickToMove"),
            UIBuildWidget(id: "settingsKeybinds", type: .button, parent: right, text: "Key Bindings…", event: "settings.keybinds"),
            section("settingsAccessibility", left, "Accessibility"),
            toggle("settingsSubtitles", left, "Subtitles", bind: "settings.subtitles"),
            // The settings pages (UIBuildMenus.swift).
            UIBuildWidget(id: "settingsPages", type: .hstack, parent: window, anchor: .bottomLeft, spacing: 8),
            UIBuildWidget(id: "settingsGraphicsPage", type: .button, parent: "settingsPages", text: "Graphics…", event: "settings.graphics"),
            UIBuildWidget(id: "settingsAudioPage", type: .button, parent: "settingsPages", text: "Audio…", event: "settings.audio"),
            UIBuildWidget(id: "settingsAccessibilityPage", type: .button, parent: "settingsPages", text: "Accessibility…",
                          event: "settings.accessibility"),
            UIBuildWidget(id: "settingsFooter", type: .hstack, parent: window, anchor: .bottomRight, spacing: 8),
            UIBuildWidget(id: "settingsReset", type: .button, parent: "settingsFooter", text: "Reset to Defaults", event: "settings.reset"),
            UIBuildWidget(id: "settingsDone", type: .button, parent: "settingsFooter", text: "Done", primary: true, event: "settings.close"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }
}
