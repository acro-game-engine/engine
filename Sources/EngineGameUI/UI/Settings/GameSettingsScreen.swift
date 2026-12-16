#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EngineScene
import EngineUI
import EngineViewport
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineRendering
import EngineNet

/// The player's general settings (Roadmap 5C), saved with `SettingsStore<GameSettings>`. The
/// game UI layer applies them from the moment its `settingsStore` is set and after every change
/// (`GameUILayer.applySettings`): the UI scale and high-contrast theme on every layout, the
/// audio volumes, click-to-move, subtitles and captions, the colorblind filter and brightness
/// (`PlayerDisplaySettings.current`), and through the host's `GameUILayer.applyGraphics` the
/// quality, render scale and vsync. The game reads the rest (mouse sensitivity, invert Y).
/// Hold-or-toggle, timing and one-handed layouts are the keymap's (saved with the keybinds).
public struct GameSettings: Settings, Sendable {
    /// The HUD's `uiScale` (0.5–2).
    public var uiScale: Float = 1
    public var masterVolume: Float = 1
    public var musicVolume: Float = 0.8
    public var effectsVolume: Float = 1
    public var voiceVolume: Float = 1
    /// 0 Low … 3 Ultra (`qualityNames`): `RenderQuality` in hosts that apply graphics.
    /// Starts at `defaultQuality`.
    public var quality: Int = GameSettings.defaultQuality
    /// The share of the window's pixels the scene renders at (0.5–1; the upscaler fills the rest).
    /// Starts at `defaultRenderScale`.
    public var renderScale: Float = GameSettings.defaultRenderScale
    #if os(iOS) || os(Android)
    /// Phones: Low, aiming at the screen's full rate (120 Hz where it has it). On an Adreno 710
    /// (Snapdragon 6 Gen 1, 2400x1080) High at full resolution took 31 ms of GPU a frame.
    public static let defaultQuality = 0
    /// Phones: 75%, the most dynamic resolution renders at; it goes lower while the GPU can't
    /// keep up with the screen (`EngineConfig.dynamicResolution`).
    public static let defaultRenderScale: Float = 0.75
    #else
    public static let defaultQuality = 2
    public static let defaultRenderScale: Float = 1
    #endif
    public var vsync = true
    /// Exposure offset in EV (−1…1).
    public var brightness: Float = 0
    public var mouseSensitivity: Float = 1
    public var invertY = false
    /// Mirrors the keymap's `clickToMove`.
    public var clickToMove = false
    /// Subtitles of timelines and subtitle conversations.
    public var subtitles = true
    /// Captions for sound effects (`.sfx` captions and tags).
    public var captions = false
    /// Subtitle text size factor (0.75–2).
    public var subtitleSize: Float = 1
    /// Opacity of the box behind subtitles (0–1).
    public var subtitleBackground: Float = 0.55
    /// Speaker names in their dialogue colors.
    public var speakerColors = true
    /// How long subtitle conversation lines stay (1–3×).
    public var subtitleDuration: Float = 1
    /// Colorblind correction of the final image.
    public var colorblind: ColorblindMode = .none
    public var colorblindStrength: Float = 1
    /// The high-contrast UI theme on every layout.
    public var highContrast = false

    public init() {}

    public static let qualityNames = ["Low", "Medium", "High", "Ultra"]

    /// The setting names (the file's keys), for tools.
    public static var fieldNames: [String] { Mirror(reflecting: GameSettings()).children.compactMap(\.label) }

    /// Every value in the range the screens allow (volumes 0…1, quality 0…3, render scale 0.5…1…).
    public var clamped: GameSettings {
        func unit(_ x: Float) -> Float { x.isFinite ? min(max(x, 0), 1) : 1 }
        func clamp(_ x: Float, _ lo: Float, _ hi: Float, _ fallback: Float) -> Float { x.isFinite ? min(max(x, lo), hi) : fallback }
        var s = self
        s.uiScale = clamp(uiScale, 0.5, 2, 1)
        s.masterVolume = unit(masterVolume)
        s.musicVolume = unit(musicVolume)
        s.effectsVolume = unit(effectsVolume)
        s.voiceVolume = unit(voiceVolume)
        s.quality = min(max(quality, 0), Self.qualityNames.count - 1)
        s.renderScale = clamp(renderScale, 0.5, 1, 1)
        s.brightness = clamp(brightness, -1, 1, 0)
        s.mouseSensitivity = clamp(mouseSensitivity, 0.1, 3, 1)
        s.subtitleSize = clamp(subtitleSize, 0.75, 2, 1)
        s.subtitleBackground = unit(subtitleBackground)
        s.subtitleDuration = clamp(subtitleDuration, 1, 3, 1)
        s.colorblindStrength = unit(colorblindStrength)
        return s
    }

    /// The subtitle look these settings ask for.
    public var subtitleStyle: SubtitleStyle {
        SubtitleStyle(size: min(max(subtitleSize, 0.5), 3), background: min(max(subtitleBackground, 0), 1), speakerColors: speakerColors)
    }

    /// The display choices these settings ask for.
    public var display: PlayerDisplaySettings {
        PlayerDisplaySettings(colorVision: ColorVisionFilter(colorblind, strength: min(max(colorblindStrength, 0), 1)),
                              brightness: min(max(brightness, -1), 1))
    }
}

/// Runs the settings screens: the `settings` preset and its pages `graphicsSettings`,
/// `audioSettings` and `accessibility` (UIBuildMenus.swift lists their keys and events). Writes
/// their values, applies changes as the player makes them (through the layer), saves them, opens
/// the pages and the keybind screen from their buttons.
@MainActor
public final class GameSettingsScreen {
    public let view: UIBuildView
    /// Which screen it is: "settings", "graphicsSettings", "audioSettings" or "accessibility".
    public let page: String
    public private(set) var settings: GameSettings
    /// Called after every change (apply what the game owns here: sensitivity, invert Y).
    public var onChange: ((GameSettings) -> Void)?
    /// Called when the player closes the screen (Done, Back, Esc).
    public var onClose: (() -> Void)?
    private weak var layer: GameUILayer?
    private let store: SettingsStore<GameSettings>?
    private weak var audio: AudioSystem?
    private var closed = false

    public init(view: UIBuildView, layer: GameUILayer?, store: SettingsStore<GameSettings>?, audio: AudioSystem? = nil,
                page: String = "settings") {
        self.view = view
        self.layer = layer
        self.store = store
        self.audio = audio
        self.page = page
        settings = layer?.settings ?? store?.load() ?? GameSettings()
        if let layer { settings.clickToMove = layer.keybinds.map.clickToMove }
        let previous = view.onEvent
        view.onEvent = { [weak self] event in
            previous?(event)
            self?.handle(event)
        }
        refresh()
        apply()
    }

    /// Per frame: Esc / B close it (when the keybind screen isn't open above it).
    public func update() {
        guard !closed, let layer, layer.keybindSettings == nil, layer.keybinds.wasPressed("ui.close") else { return }
        close()
    }

    public func close() {
        guard !closed else { return }
        closed = true
        save()
        onClose?()
    }

    private func save() {
        store?.values = settings
        try? store?.save()
    }

    private static func percent(_ value: Float) -> String { "\(Int((value * 100).rounded()))%" }
    private static func times(_ value: Float) -> String { String(format: "%.1f×", value) }

    /// Writes the settings (and the keymap's accessibility options) to the screen's values.
    public func refresh() {
        let s = settings
        var values: [String: JSONValue] = [
            "uiScale": .double(Double(s.uiScale)), "settings.uiScaleText": .string(Self.percent(s.uiScale)),
            "settings.masterVolume": .double(Double(s.masterVolume)), "settings.masterText": .string(Self.percent(s.masterVolume)),
            "settings.musicVolume": .double(Double(s.musicVolume)), "settings.musicText": .string(Self.percent(s.musicVolume)),
            "settings.effectsVolume": .double(Double(s.effectsVolume)), "settings.effectsText": .string(Self.percent(s.effectsVolume)),
            "settings.voiceVolume": .double(Double(s.voiceVolume)), "settings.voiceText": .string(Self.percent(s.voiceVolume)),
            "settings.quality": .int(Int64(s.quality)),
            "settings.qualityName": .string(GameSettings.qualityNames[min(max(s.quality, 0), GameSettings.qualityNames.count - 1)]),
            "settings.renderScale": .double(Double(s.renderScale)), "settings.renderScaleText": .string(Self.percent(s.renderScale)),
            "settings.vsync": .bool(s.vsync),
            "settings.brightness": .double(Double(s.brightness)), "settings.brightnessText": .string(String(format: "%+.1f", s.brightness)),
            "settings.mouseSensitivity": .double(Double(s.mouseSensitivity)),
            "settings.mouseSensitivityText": .string(Self.times(s.mouseSensitivity)),
            "settings.invertY": .bool(s.invertY), "settings.clickToMove": .bool(s.clickToMove), "settings.subtitles": .bool(s.subtitles),
            "settings.captions": .bool(s.captions),
            "settings.subtitleSize": .double(Double(s.subtitleSize)), "settings.subtitleSizeText": .string(Self.percent(s.subtitleSize)),
            "settings.subtitleBackground": .double(Double(s.subtitleBackground)),
            "settings.subtitleBackgroundText": .string(Self.percent(s.subtitleBackground)),
            "settings.speakerColors": .bool(s.speakerColors),
            "settings.subtitleDuration": .double(Double(s.subtitleDuration)), "settings.subtitleDurationText": .string(Self.times(s.subtitleDuration)),
            "settings.colorblind": .int(Int64(ColorblindMode.allCases.firstIndex(of: s.colorblind) ?? 0)),
            "settings.colorblindName": .string(s.colorblind.displayName),
            "settings.colorblindStrength": .double(Double(s.colorblindStrength)),
            "settings.colorblindStrengthText": .string(Self.percent(s.colorblindStrength)),
            "settings.highContrast": .bool(s.highContrast),
            "settings.open": .bool(true),
        ]
        if let keybinds = layer?.keybinds {
            let map = keybinds.map
            values["settings.layout"] = .int(Int64(KeybindLayout.allCases.firstIndex(of: map.layout) ?? 0))
            values["settings.layoutName"] = .string(map.layout.displayName)
            values["settings.holdTime"] = .double(map.timing.holdTime)
            values["settings.holdTimeText"] = .string(String(format: "%.2f s", map.timing.holdTime))
            values["settings.doubleTapTime"] = .double(map.timing.doubleTapTime)
            values["settings.doubleTapTimeText"] = .string(String(format: "%.2f s", map.timing.doubleTapTime))
            values["settings.reactionScale"] = .double(map.timing.reactionScale)
            values["settings.reactionScaleText"] = .string(String(format: "%.1f×", map.timing.reactionScale))
            values["settings.holdToggleRows"] = .array(UIBuildMenus.holdToggleRows(map))
        }
        view.set(values)
    }

    private func handle(_ event: UIBuildEvent) {
        guard !closed else { return }
        switch event.name {
        case "settings.changed":
            guard let key = event.key, let value = event.value else { return }
            set(key, value)
        case "settings.holdToggle":
            // A row of the hold-or-toggle list (any click, Enter or A) flips that action.
            guard let id = event.value?.text("category"), !id.isEmpty, let keybinds = layer?.keybinds,
                  let action = keybinds.map.action(id), let mode = action.pressMode else { return }
            keybinds.setPressMode(mode == .hold ? .toggle : .hold, for: id)
            refresh()
        case "settings.keybinds": layer?.showKeybinds()
        case "settings.graphics": layer?.showSettings(page: "graphicsSettings")
        case "settings.audio": layer?.showSettings(page: "audioSettings")
        case "settings.accessibility": layer?.showSettings(page: "accessibility")
        case "settings.reset":
            settings = GameSettings()
            if page == "accessibility" || page == "settings", let keybinds = layer?.keybinds {
                // The keymap's accessibility options go back too (bindings stay: Reset All on the keybind screen does those).
                keybinds.timing = .standard
                for action in keybinds.map.holdOrToggleActions {
                    if let original = keybinds.defaults.action(action.id)?.pressMode { keybinds.setPressMode(original, for: action.id) }
                }
                if keybinds.map.layout != .standard { keybinds.applyLayout(.standard) }
            }
            apply()
            refresh()
            save()
            onChange?(settings)
        case "settings.close", "settings.back": close()
        default: break
        }
    }

    /// Changes one setting by its value key (as the screens' inputs do) and applies it.
    public func set(_ key: String, _ value: JSONValue) {
        let number = Float(UIBuild.number(value) ?? 0)
        switch key {
        case "uiScale": settings.uiScale = min(max(number, 0.5), 2)
        case "settings.masterVolume": settings.masterVolume = number
        case "settings.musicVolume": settings.musicVolume = number
        case "settings.effectsVolume": settings.effectsVolume = number
        case "settings.voiceVolume": settings.voiceVolume = number
        case "settings.quality": settings.quality = min(max(Int(number.rounded()), 0), GameSettings.qualityNames.count - 1)
        case "settings.renderScale": settings.renderScale = min(max(number, 0.5), 1)
        case "settings.vsync": settings.vsync = UIBuild.truthy(value)
        case "settings.brightness": settings.brightness = min(max(number, -1), 1)
        case "settings.mouseSensitivity": settings.mouseSensitivity = number
        case "settings.invertY": settings.invertY = UIBuild.truthy(value)
        case "settings.clickToMove": settings.clickToMove = UIBuild.truthy(value)
        case "settings.subtitles": settings.subtitles = UIBuild.truthy(value)
        case "settings.captions": settings.captions = UIBuild.truthy(value)
        case "settings.subtitleSize": settings.subtitleSize = min(max(number, 0.75), 2)
        case "settings.subtitleBackground": settings.subtitleBackground = min(max(number, 0), 1)
        case "settings.speakerColors": settings.speakerColors = UIBuild.truthy(value)
        case "settings.subtitleDuration": settings.subtitleDuration = min(max(number, 1), 3)
        case "settings.colorblind":
            let modes = ColorblindMode.allCases
            if case .string(let name) = value, let mode = ColorblindMode(rawValue: name) {
                settings.colorblind = mode
            } else {
                settings.colorblind = modes[min(max(Int(number.rounded()), 0), modes.count - 1)]
            }
        case "settings.colorblindStrength": settings.colorblindStrength = min(max(number, 0), 1)
        case "settings.highContrast": settings.highContrast = UIBuild.truthy(value)
        // The keymap's options (saved with the keybinds, not here).
        case "settings.layout":
            let layouts = KeybindLayout.allCases
            var layout = layouts[min(max(Int(number.rounded()), 0), layouts.count - 1)]
            if case .string(let name) = value, let named = KeybindLayout(rawValue: name) { layout = named }
            if layer?.keybinds.map.layout != layout { layer?.keybinds.applyLayout(layout) }
            refresh()
            return
        case "settings.holdTime", "settings.doubleTapTime", "settings.reactionScale":
            guard let keybinds = layer?.keybinds else { return }
            var timing = keybinds.timing
            switch key {
            case "settings.holdTime": timing.holdTime = Double(number)
            case "settings.doubleTapTime": timing.doubleTapTime = Double(number)
            default: timing.reactionScale = Double(number)
            }
            keybinds.timing = timing
            refresh()
            return
        default: return
        }
        apply()
        refresh()
        save()
        onChange?(settings)
    }

    /// Applies the settings: through the layer (everything it can), else the audio alone.
    private func apply() {
        if let layer {
            layer.applySettings(settings)
            if let audio, audio !== layer.audio { GameUILayer.applyAudio(settings, to: audio) }
        } else if let audio {
            GameUILayer.applyAudio(settings, to: audio)
        }
    }
}
