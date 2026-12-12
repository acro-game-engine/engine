#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The menu kit presets of the UI / HUD Builder (Roadmap 5C): "mainMenu", "pauseMenu",
// "saveSlots", and the settings pages "graphicsSettings", "audioSettings" and "accessibility"
// (the "settings" screen opens them). `GameMenus` and `GameSettingsScreen` (Engine) fill their
// values and answer their events; the samples here are what they write, so the UI tab previews
// the real screens. Panels use the theme's colors (`panel`, `panelBorder`, `accent`), so the
// project's UI style (`ProjectRuntimeSettings.ui`) and the high-contrast theme restyle them.
//
// Menu values: `menu.title`, `menu.version`, `menu.canContinue`, `menu.hasSaves`, `menu.canSave`,
// `menu.canQuit`, `menu.hasMainMenu`, `menu.status`. Events: `menu.continue`, `menu.newGame`,
// `menu.load`, `menu.save`, `menu.settings`, `menu.resume`, `menu.mainMenu`, `menu.quit`.
//
// Save slot values: `saves.rows` (the `keybindList` rows {category: slot, name, selected}),
// `saves.title`, `saves.saving` (the save screen, else load), `saves.selected`, `saves.detail`,
// `saves.status`, `saves.dialog` (a confirm / name prompt for the `dialog` widget). Events:
// `saves.select` (the list), `saves.new`, `saves.save`, `saves.load`, `saves.delete`,
// `saves.dialogAnswer` (the dialog), `saves.back`.
//
// Settings page values: those of the settings screen (UIBuildSettings.swift) plus
// `settings.renderScale`, `settings.vsync`, `settings.brightness`, `settings.captions`,
// `settings.subtitleSize`, `settings.subtitleBackground`, `settings.speakerColors`,
// `settings.subtitleDuration`, `settings.colorblind` (0 off, 1 protanopia, 2 deuteranopia,
// 3 tritanopia) with `settings.colorblindName`, `settings.colorblindStrength`,
// `settings.highContrast`, and the keymap's `settings.layout` (0 standard, 1 one-handed left,
// 2 right) with `settings.layoutName`, `settings.holdTime`, `settings.doubleTapTime`,
// `settings.reactionScale` and `settings.holdToggleRows`; each number has a `…Text`. Events:
// `settings.changed` (every input), `settings.holdToggle` (the hold-or-toggle list),
// `settings.graphics`, `settings.audio`, `settings.accessibility`, `settings.keybinds`,
// `settings.reset`, `settings.back`, `settings.close`.

/// Rows and helpers shared by the menu presets and the screens that run them.
public enum UIBuildMenus {
    /// The hold-or-toggle list's rows (`keybindList` category rows: {category: action, name, selected: toggle}).
    public static func holdToggleRows(_ map: KeybindMap) -> [JSONValue] {
        map.holdOrToggleActions.map { action in
            let mode = action.pressMode ?? .hold
            return .object(["category": .string(action.id), "name": .string("\(action.name): \(mode.displayName)"),
                            "selected": .bool(mode == .toggle)])
        }
    }

    /// "1h 05m" / "12m 30s".
    public static func playtime(_ seconds: Double) -> String {
        let total = Int(max(seconds, 0))
        let (h, m, s) = (total / 3600, (total % 3600) / 60, total % 60)
        return h > 0 ? String(format: "%dh %02dm", h, m) : String(format: "%dm %02ds", m, s)
    }
}

private func s(_ text: String) -> JSONValue { .string(text) }

/// A project's UI style (`ProjectRuntimeSettings.ui`, Roadmap 5C): the theme, theme colors and
/// text size the engine's menus and settings screens use, and that the menu presets start with
/// in the editor (`uiLayout.new`). Every key is optional.
public struct UIBuildStyle: Equatable, Sendable, Codable {
    /// A base theme (`UIBuild.themeNames`).
    public var theme: String?
    /// Theme colors by name (`UIBuild.themeColorNames`): "#RRGGBB[AA]".
    public var colors: [String: String]?
    /// Body text size in points.
    public var fontSize: Float?

    public init(theme: String? = nil, colors: [String: String]? = nil, fontSize: Float? = nil) {
        self.theme = theme
        self.colors = colors
        self.fontSize = fontSize
    }

    public var isEmpty: Bool { theme == nil && (colors ?? [:]).isEmpty && fontSize == nil }
}

extension UIBuild {
    /// This layout in `style`: its theme, the style's colors for every color the layout doesn't
    /// set itself, and its text size when the layout has none. Unchanged for nil.
    public func styled(_ style: UIBuildStyle?) -> UIBuild {
        guard let style, !style.isEmpty else { return self }
        var build = self
        if let theme = style.theme, UIBuild.themeNames.contains(theme) { build.theme = theme }
        for (name, color) in style.colors ?? [:] where build.colors[name] == nil { build.colors[name] = color }
        if build.fontSize == 0, let size = style.fontSize { build.fontSize = size }
        return build
    }
}

extension UIBuild {
    /// The menu kit presets.
    public static let menuPresetNames = ["mainMenu", "pauseMenu", "saveSlots", "graphicsSettings", "audioSettings", "accessibility"]

    static func menuPreset(_ name: String) -> UIBuild? {
        switch name {
        case "mainMenu": mainMenu
        case "pauseMenu": pauseMenu
        case "saveSlots": saveSlots
        case "graphicsSettings": graphicsSettings
        case "audioSettings": audioSettings
        case "accessibility": accessibilitySettings
        default: nil
        }
    }

    /// The menus' sample values.
    static var menuSampleValues: [String: JSONValue] {
        ["menu.title": s("My Game"), "menu.version": s("v1.0"), "menu.canContinue": .bool(true), "menu.hasSaves": .bool(true),
         "menu.canSave": .bool(true), "menu.canQuit": .bool(true), "menu.hasMainMenu": .bool(true), "menu.status": s("")]
    }

    private static func menuButton(_ id: String, _ parent: String, _ text: String, event: String, primary: Bool = false,
                                   visibleWhen: String = "") -> UIBuildWidget {
        UIBuildWidget(id: id, type: .button, parent: parent, text: text, primary: primary, event: event, visibleWhen: visibleWhen)
    }

    /// A title screen: the game's name over the scene, and Continue (the newest save), New Game,
    /// Load Game, Settings and Quit. Continue and Load show only when there are saves; Quit only
    /// where the game can quit (not in a browser).
    public static var mainMenu: UIBuild {
        let column = "mainMenuButtons"
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.3),
                            hide: UIBuildTransition(kind: .fade, duration: 0.2),
                            navigation: ["mainMenuContinue", "mainMenuNewGame", "mainMenuLoad", "mainMenuSettings", "mainMenuQuit"],
                            values: menuSampleValues, widgets: [
            UIBuildWidget(id: "mainMenuBackdrop", type: .panel, anchor: .fill, background: "#00000059"),
            UIBuildWidget(id: "mainMenuTitle", type: .label, anchor: .top, offset: Vec2(0, 120), text: "{menu.title}", fontSize: 60,
                          textAlign: .center, shadow: true),
            UIBuildWidget(id: column, type: .vstack, anchor: .center, offset: Vec2(0, 70), width: 340, padding: 22, spacing: 12,
                          align: .stretch, background: "panel", borderColor: "panelBorder", cornerRadius: 14),
            menuButton("mainMenuContinue", column, "Continue", event: "menu.continue", primary: true, visibleWhen: "menu.canContinue"),
            menuButton("mainMenuNewGame", column, "New Game", event: "menu.newGame"),
            menuButton("mainMenuLoad", column, "Load Game", event: "menu.load", visibleWhen: "menu.hasSaves"),
            menuButton("mainMenuSettings", column, "Settings", event: "menu.settings"),
            menuButton("mainMenuQuit", column, "Quit", event: "menu.quit", visibleWhen: "menu.canQuit"),
            UIBuildWidget(id: "mainMenuStatus", type: .label, anchor: .bottom, offset: Vec2(0, 60), text: "{menu.status}", color: "warning",
                          textAlign: .center, visibleWhen: "menu.status"),
            UIBuildWidget(id: "mainMenuVersion", type: .label, anchor: .bottomRight, offset: Vec2(24, 18), text: "{menu.version}",
                          fontSize: 13, color: "secondaryText", shadow: true),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    /// The pause menu over the game: Resume, Save Game, Load Game, Settings, Main Menu and Quit.
    public static var pauseMenu: UIBuild {
        let window = "pauseMenuWindow"
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15),
                            hide: UIBuildTransition(kind: .fade, duration: 0.12),
                            navigation: ["pauseResume", "pauseSave", "pauseLoad", "pauseSettings", "pauseMainMenu", "pauseQuit"],
                            values: menuSampleValues, widgets: [
            UIBuildWidget(id: "pauseDim", type: .panel, anchor: .fill, background: "#000000A6"),
            UIBuildWidget(id: window, type: .vstack, anchor: .center, width: 340, padding: 22, spacing: 10, align: .stretch,
                          background: "panel", borderColor: "panelBorder", cornerRadius: 14),
            UIBuildWidget(id: "pauseTitle", type: .label, parent: window, text: "Paused", fontSize: 28, textAlign: .center),
            menuButton("pauseResume", window, "Resume", event: "menu.resume", primary: true),
            menuButton("pauseSave", window, "Save Game", event: "menu.save", visibleWhen: "menu.canSave"),
            menuButton("pauseLoad", window, "Load Game", event: "menu.load", visibleWhen: "menu.hasSaves"),
            menuButton("pauseSettings", window, "Settings", event: "menu.settings"),
            menuButton("pauseMainMenu", window, "Main Menu", event: "menu.mainMenu", visibleWhen: "menu.hasMainMenu"),
            menuButton("pauseQuit", window, "Quit", event: "menu.quit", visibleWhen: "menu.canQuit"),
            UIBuildWidget(id: "pauseStatus", type: .label, parent: window, text: "{menu.status}", fontSize: 14, color: "secondaryText",
                          textAlign: .center, visibleWhen: "menu.status"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    /// The save / load screen: the slots newest first (name, scene, date, play time; damaged ones
    /// marked), with New Save and Save (saving), Load (loading), Delete (asks first) and Back.
    /// Clicking a slot (or Enter / A) selects it; again saves or loads it.
    public static var saveSlots: UIBuild {
        let window = "saveSlotsWindow"
        let rows: [JSONValue] = [
            .object(["category": s("quick"), "name": s("quick — Level 2 · 2026-12-12 14:30 · 1h 12m"), "selected": .bool(true)]),
            .object(["category": s("slot2"), "name": s("slot2 — Town · 2026-12-11 21:05 · 58m 10s"), "selected": .bool(false)]),
            .object(["category": s("slot1"), "name": s("slot1 — Level 1 · 2026-12-10 19:42 · 12m 03s"), "selected": .bool(false)]),
        ]
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15),
                            focus: "saveSlotList", values: [
            "saves.rows": .array(rows), "saves.title": s("Load Game"), "saves.saving": .bool(false), "saves.selected": s("quick"),
            "saves.detail": s("Saved 2026-12-12 14:30 in Level 2 · played 1h 12m"), "saves.status": s(""), "saves.dialog": .null,
        ], widgets: [
            UIBuildWidget(id: "saveSlotsDim", type: .panel, anchor: .fill, background: "#000000B3"),
            UIBuildWidget(id: window, type: .panel, anchor: .center, width: 780, height: 540, padding: 20, background: "panel",
                          borderColor: "panelBorder", cornerRadius: 12),
            UIBuildWidget(id: "saveSlotsTitle", type: .label, parent: window, anchor: .topLeft, text: "{saves.title}", fontSize: 24),
            UIBuildWidget(id: "saveSlotList", type: .keybindList, parent: window, anchor: .topLeft, offset: Vec2(0, 48), width: 740,
                          height: 330, background: "#00000033", cornerRadius: 6, event: "saves.select", bind: "saves.rows", cellSize: 40),
            UIBuildWidget(id: "saveSlotsDetail", type: .label, parent: window, anchor: .bottomLeft, offset: Vec2(0, 84),
                          text: "{saves.detail}", fontSize: 14, color: "secondaryText"),
            UIBuildWidget(id: "saveSlotsStatus", type: .label, parent: window, anchor: .bottomLeft, offset: Vec2(0, 56),
                          text: "{saves.status}", fontSize: 14, color: "warning", visibleWhen: "saves.status"),
            UIBuildWidget(id: "saveSlotsFooter", type: .hstack, parent: window, anchor: .bottomRight, spacing: 8),
            menuButton("saveSlotsNew", "saveSlotsFooter", "New Save", event: "saves.new", visibleWhen: "saves.saving"),
            menuButton("saveSlotsSave", "saveSlotsFooter", "Save", event: "saves.save", primary: true, visibleWhen: "saves.saving"),
            menuButton("saveSlotsLoad", "saveSlotsFooter", "Load", event: "saves.load", primary: true, visibleWhen: "!saves.saving"),
            menuButton("saveSlotsDelete", "saveSlotsFooter", "Delete", event: "saves.delete"),
            menuButton("saveSlotsBack", "saveSlotsFooter", "Back", event: "saves.back"),
            UIBuildWidget(id: "saveSlotsDialog", type: .dialog, anchor: .fill, event: "saves.dialogAnswer", bind: "saves.dialog",
                          visibleWhen: "saves.dialog"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    // MARK: Settings pages

    /// The settings pages' sample values (what `GameSettingsScreen` writes for the defaults).
    static var settingsPageValues: [String: JSONValue] {
        var values = UIBuild.settings.values
        values.merge([
            "settings.renderScale": .double(1), "settings.renderScaleText": s("100%"), "settings.vsync": .bool(true),
            "settings.brightness": .double(0), "settings.brightnessText": s("+0.0"), "settings.captions": .bool(false),
            "settings.subtitleSize": .double(1), "settings.subtitleSizeText": s("100%"),
            "settings.subtitleBackground": .double(0.55), "settings.subtitleBackgroundText": s("55%"),
            "settings.speakerColors": .bool(true), "settings.subtitleDuration": .double(1), "settings.subtitleDurationText": s("1.0×"),
            "settings.colorblind": .double(0), "settings.colorblindName": s("Off"), "settings.colorblindStrength": .double(1),
            "settings.colorblindStrengthText": s("100%"), "settings.highContrast": .bool(false),
            "settings.layout": .double(0), "settings.layoutName": s("Standard"), "settings.holdTime": .double(0.5),
            "settings.holdTimeText": s("0.50 s"), "settings.doubleTapTime": .double(0.3), "settings.doubleTapTimeText": s("0.30 s"),
            "settings.reactionScale": .double(1), "settings.reactionScaleText": s("1.0×"),
            "settings.holdToggleRows": .array(UIBuildMenus.holdToggleRows(.mmo)),
        ]) { _, new in new }
        return values
    }

    /// One settings page: a window with a title, two columns, Reset and Back.
    private struct SettingsPage {
        let prefix: String
        var widgets: [UIBuildWidget] = []
        var left: String { prefix + "Left" }
        var right: String { prefix + "Right" }

        init(prefix: String, title: String) {
            self.prefix = prefix
            let window = prefix + "Window"
            widgets = [
                UIBuildWidget(id: prefix + "Dim", type: .panel, anchor: .fill, background: "#000000B3"),
                UIBuildWidget(id: window, type: .panel, anchor: .center, width: 960, height: 580, padding: 20, background: "panel",
                              borderColor: "panelBorder", cornerRadius: 12),
                UIBuildWidget(id: prefix + "Title", type: .label, parent: window, anchor: .topLeft, text: title, fontSize: 22),
                UIBuildWidget(id: prefix + "Left", type: .vstack, parent: window, anchor: .topLeft, offset: Vec2(0, 48), width: 440,
                              spacing: 8, align: .start),
                UIBuildWidget(id: prefix + "Right", type: .vstack, parent: window, anchor: .topRight, offset: Vec2(0, 48), width: 440,
                              spacing: 8, align: .start),
                UIBuildWidget(id: prefix + "Footer", type: .hstack, parent: window, anchor: .bottomRight, spacing: 8),
                UIBuildWidget(id: prefix + "Reset", type: .button, parent: prefix + "Footer", text: "Reset to Defaults", event: "settings.reset"),
                UIBuildWidget(id: prefix + "Back", type: .button, parent: prefix + "Footer", text: "Back", primary: true, event: "settings.back"),
            ]
        }

        mutating func section(_ id: String, _ column: String, _ title: String) {
            widgets.append(UIBuildWidget(id: prefix + id, type: .label, parent: column, text: title, fontSize: 15, color: "accent"))
        }

        mutating func slider(_ id: String, _ column: String, _ name: String, bind: String, min: Float, max: Float, step: Float, value: Float,
                             textKey: String? = nil) {
            let row = prefix + id + "Row"
            widgets.append(UIBuildWidget(id: row, type: .hstack, parent: column, spacing: 12))
            widgets.append(UIBuildWidget(id: prefix + id + "Name", type: .label, parent: row, width: 178, text: name))
            widgets.append(UIBuildWidget(id: prefix + id, type: .slider, parent: row, width: 170, value: value, max: max,
                                         event: "settings.changed", bind: bind, min: min, step: step))
            widgets.append(UIBuildWidget(id: prefix + id + "Text", type: .label, parent: row, width: 74, text: "{\(textKey ?? bind + "Text")}",
                                         color: "secondaryText", textAlign: .right))
        }

        /// A slider whose text is a name (`nameKey`) rather than `<bind>Text`.
        mutating func choice(_ id: String, _ column: String, _ name: String, bind: String, nameKey: String, count: Int) {
            let row = prefix + id + "Row"
            widgets.append(UIBuildWidget(id: row, type: .hstack, parent: column, spacing: 12))
            widgets.append(UIBuildWidget(id: prefix + id + "Name", type: .label, parent: row, width: 178, text: name))
            widgets.append(UIBuildWidget(id: prefix + id, type: .slider, parent: row, width: 110, value: 0, max: Float(count - 1),
                                         event: "settings.changed", bind: bind, min: 0, step: 1))
            widgets.append(UIBuildWidget(id: prefix + id + "Text", type: .label, parent: row, width: 134, text: "{\(nameKey)}",
                                         color: "secondaryText", textAlign: .right))
        }

        mutating func toggle(_ id: String, _ column: String, _ text: String, bind: String) {
            widgets.append(UIBuildWidget(id: prefix + id, type: .toggle, parent: column, text: text, event: "settings.changed", bind: bind,
                                         toggleStyle: .switch))
        }

        func build(focus: String) -> UIBuild {
            var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15),
                                focus: prefix + focus, values: UIBuild.settingsPageValues, widgets: widgets)
            build.size = Vec2(1280, 720)
            return build
        }
    }

    /// Graphics: quality, render scale, vsync, brightness and the colorblind filter.
    public static var graphicsSettings: UIBuild {
        var page = SettingsPage(prefix: "graphics", title: "Graphics")
        page.section("Display", page.left, "Display")
        page.choice("Quality", page.left, "Quality", bind: "settings.quality", nameKey: "settings.qualityName", count: 4)
        page.slider("RenderScale", page.left, "Render scale", bind: "settings.renderScale", min: 0.5, max: 1, step: 0.05, value: 1)
        page.toggle("VSync", page.left, "VSync", bind: "settings.vsync")
        page.slider("Brightness", page.left, "Brightness", bind: "settings.brightness", min: -1, max: 1, step: 0.1, value: 0)
        page.section("Color", page.right, "Color")
        page.choice("Colorblind", page.right, "Colorblind filter", bind: "settings.colorblind", nameKey: "settings.colorblindName",
                    count: ColorblindMode.allCases.count)
        page.slider("ColorblindStrength", page.right, "Filter strength", bind: "settings.colorblindStrength", min: 0, max: 1, step: 0.05,
                    value: 1)
        page.toggle("HighContrast", page.right, "High-contrast interface", bind: "settings.highContrast")
        return page.build(focus: "Quality")
    }

    /// Audio: the four volumes, subtitles and captions.
    public static var audioSettings: UIBuild {
        var page = SettingsPage(prefix: "audio", title: "Audio")
        page.section("Volume", page.left, "Volume")
        page.slider("Master", page.left, "Master volume", bind: "settings.masterVolume", min: 0, max: 1, step: 0.05, value: 1, textKey: "settings.masterText")
        page.slider("Music", page.left, "Music", bind: "settings.musicVolume", min: 0, max: 1, step: 0.05, value: 0.8, textKey: "settings.musicText")
        page.slider("Effects", page.left, "Sound effects", bind: "settings.effectsVolume", min: 0, max: 1, step: 0.05, value: 1, textKey: "settings.effectsText")
        page.slider("Voice", page.left, "Voice", bind: "settings.voiceVolume", min: 0, max: 1, step: 0.05, value: 1, textKey: "settings.voiceText")
        page.section("Text", page.right, "Subtitles and captions")
        page.toggle("Subtitles", page.right, "Subtitles", bind: "settings.subtitles")
        page.toggle("Captions", page.right, "Captions for sound effects", bind: "settings.captions")
        return page.build(focus: "Master")
    }

    /// Accessibility: subtitle size, background, speaker colors and duration; captions; the
    /// colorblind filter and high-contrast theme; one-handed layouts, timing and hold-or-toggle actions.
    public static var accessibilitySettings: UIBuild {
        var page = SettingsPage(prefix: "access", title: "Accessibility")
        page.section("SubtitlesSection", page.left, "Subtitles")
        page.toggle("Subtitles", page.left, "Subtitles", bind: "settings.subtitles")
        page.slider("SubtitleSize", page.left, "Text size", bind: "settings.subtitleSize", min: 0.75, max: 2, step: 0.05, value: 1)
        page.slider("SubtitleBackground", page.left, "Background", bind: "settings.subtitleBackground", min: 0, max: 1, step: 0.05,
                    value: 0.55)
        page.toggle("SpeakerColors", page.left, "Speaker colors", bind: "settings.speakerColors")
        page.slider("SubtitleDuration", page.left, "Line duration", bind: "settings.subtitleDuration", min: 1, max: 3, step: 0.1, value: 1)
        page.toggle("Captions", page.left, "Captions for sound effects", bind: "settings.captions")
        page.section("VisionSection", page.left, "Vision")
        page.choice("Colorblind", page.left, "Colorblind filter", bind: "settings.colorblind", nameKey: "settings.colorblindName",
                    count: ColorblindMode.allCases.count)
        page.toggle("HighContrast", page.left, "High-contrast interface", bind: "settings.highContrast")
        page.section("ControlsSection", page.right, "Controls")
        page.choice("Layout", page.right, "Key layout", bind: "settings.layout", nameKey: "settings.layoutName",
                    count: KeybindLayout.allCases.count)
        page.slider("HoldTime", page.right, "Long-press time", bind: "settings.holdTime", min: 0.15, max: 3, step: 0.05, value: 0.5)
        page.slider("DoubleTap", page.right, "Double-tap window", bind: "settings.doubleTapTime", min: 0.1, max: 1.5, step: 0.05, value: 0.3)
        page.slider("Reaction", page.right, "Timed prompts", bind: "settings.reactionScale", min: 1, max: 4, step: 0.1, value: 1)
        page.widgets.append(UIBuildWidget(id: "accessHoldToggleTitle", type: .label, parent: page.right,
                                          text: "Hold or toggle (click to switch)", fontSize: 14, color: "secondaryText"))
        page.widgets.append(UIBuildWidget(id: "accessHoldToggle", type: .keybindList, parent: page.right, width: 440, height: 150,
                                          background: "#00000033", cornerRadius: 6, event: "settings.holdToggle",
                                          bind: "settings.holdToggleRows", cellSize: 30))
        return page.build(focus: "Subtitles")
    }
}
