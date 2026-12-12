#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineNet
import EngineScene
import EngineUI
import EngineViewport
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineRendering

/// Answers the standard keybind actions of the game UI layer's keymap (`GameUILayer.keybinds`)
/// each frame (ACRO_NEEDS 29):
/// - targeting: `targetNearestEnemy` / `targetPreviousEnemy` (tab-targeting from the camera),
///   `targetSelf`, `targetParty1`…`4`, `focusTarget` (the target becomes the focus),
///   `targetFocus`, `targetLastTarget`;
/// - windows the gameplay HUD has: `toggleBags`, `toggleCharacter`, `toggleQuestLog`, `toggleSpellbook`,
///   `toggleMap` (the world map, ACRO_NEEDS 30);
/// - `toggleUI` hides and shows every layout on the layer; `gameMenu` closes the top HUD
///   window, else clears the target, else opens the pause menu (`GameMenuSettings.pauseMenuOnGameMenu`;
///   off: the settings screen).
///
/// Action bar buttons are cast by the gameplay HUD. Everything else (movement, chat,
/// camera, screenshot…) is the game's: `onAction` reports every action pressed, handled or not.
@MainActor
public final class GameKeybindActions {
    private weak var layer: GameUILayer?
    /// Every action pressed this frame, after the built-in handling (`handled`: this class acted on it).
    public var onAction: ((_ action: String, _ handled: Bool) -> Void)?
    /// The layouts are hidden by `toggleUI`.
    public private(set) var isInterfaceHidden = false
    private var lastTarget: Entity?
    private var currentTarget: Entity?

    init(layer: GameUILayer) {
        self.layer = layer
    }

    /// Acts on this frame's presses (the layer calls it after updating the keymap).
    public func update() {
        guard let layer else { return }
        let keybinds = layer.keybinds
        // While a settings screen is open (the menu context), gameplay actions don't fire anyway.
        trackTarget(layer)
        for action in keybinds.actionsPressed.sorted() {
            let handled = handle(action, layer: layer)
            onAction?(action, handled)
        }
    }

    private func trackTarget(_ layer: GameUILayer) {
        guard let hud = layer.gameplayHUD, let player = hud.resolvedPlayer else { return }
        let now = hud.world.target(of: player)
        if now != currentTarget {
            if currentTarget != nil { lastTarget = currentTarget }
            currentTarget = now
        }
    }

    /// Does what `action` means; false when it isn't a built-in one (or can't run now).
    @discardableResult
    public func handle(_ action: String, layer: GameUILayer) -> Bool {
        let hud = layer.gameplayHUD
        switch action {
        case "toggleBags": hud?.toggleWindow("bags")
        case "toggleCharacter": hud?.toggleWindow("character")
        case "toggleQuestLog": hud?.toggleWindow("questLog")
        case "toggleSpellbook": hud?.toggleWindow("spellbook")
        case "toggleMap": hud?.toggleWindow("map")
        case "toggleUI":
            isInterfaceHidden.toggle()
            for view in layer.views where view !== layer.keybindSettings?.view && view !== layer.settingsScreen?.view {
                view.isHidden = isInterfaceHidden
            }
        case "gameMenu":
            if let hud, let open = ["loot", "vendor", "map", "bags", "character", "questLog", "spellbook", "combatLog"].first(where: hud.isOpen) {
                hud.closeWindow(open)
            } else if let hud, let player = hud.resolvedPlayer, hud.world.target(of: player) != nil {
                setTarget(nil, hud: hud, player: player)
            } else if layer.menus.pauseMenuOnGameMenu {
                layer.showPauseMenu()
            } else {
                layer.showSettings()
            }
        default:
            guard let hud, let player = hud.resolvedPlayer else { return false }
            return target(action, hud: hud, player: player)
        }
        return hud != nil || action == "toggleUI" || action == "gameMenu"
    }

    private func target(_ action: String, hud: GameplayHUD, player: Entity) -> Bool {
        let world = hud.world
        switch action {
        case "targetSelf":
            setTarget(player, hud: hud, player: player)
        case "targetParty1", "targetParty2", "targetParty3", "targetParty4":
            let index = Int(action.dropFirst("targetParty".count)).map { $0 - 1 } ?? 0
            let party = hud.values["party"]?.arrayItems ?? []
            guard party.indices.contains(index), case .entity(let unit)? = party[index]["entity"] else { return true }
            setTarget(unit, hud: hud, player: player)
        case "focusTarget":
            let target = world.target(of: player)
            if let targets = hud.client?.targets { _ = targets.setTarget(target, focus: true) } else { world.setTarget(target, for: player, focus: true) }
        case "targetFocus":
            guard let focus = world.focusTarget(of: player) else { return true }
            setTarget(focus, hud: hud, player: player)
        case "targetLastTarget":
            guard let last = lastTarget, world.isAlive(last) else { return true }
            setTarget(last, hud: hud, player: player)
        case "targetNearestEnemy", "targetPreviousEnemy":
            guard let camera = hud.camera ?? firstCamera(world) else { return true }
            let view = world.cameraEyeAndForward(camera)
            if action == "targetNearestEnemy" {
                if let targets = hud.client?.targets { targets.tab(eye: view.eye, forward: view.forward) }
                else { world.tabTarget(for: player, eye: view.eye, forward: view.forward) }
            } else {
                // Back through the candidates (best first), from the current target.
                let candidates = world.tabTargetCandidates(for: player, eye: view.eye, forward: view.forward).map(\.unit)
                guard !candidates.isEmpty else { return true }
                let current = world.target(of: player).flatMap { candidates.firstIndex(of: $0) } ?? 0
                setTarget(candidates[(current + candidates.count - 1) % candidates.count], hud: hud, player: player)
            }
        default:
            return false
        }
        return true
    }

    private func setTarget(_ unit: Entity?, hud: GameplayHUD, player: Entity) {
        if let targets = hud.client?.targets { _ = targets.setTarget(unit, focus: false) } else { hud.world.setTarget(unit, for: player) }
    }

    private func firstCamera(_ world: World) -> Entity? {
        var found: Entity?
        world.query(Camera.self) { entity, _ in if found == nil { found = entity } }
        return found
    }
}
