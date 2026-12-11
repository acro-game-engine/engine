#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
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
import EngineNet

/// Runs the keybind screen (the `keybinds` preset, ACRO_NEEDS 29) over a `Keybinds`: fills its
/// values (UIBuildSettings.swift lists them) and answers its events. Picking a binding listens
/// for the next input ("Press a key…", Esc or Menu cancels, a timeout gives up); a binding used
/// elsewhere in the same context asks Unbind Other / Swap / Cancel. Right-click, Delete or the
/// gamepad's X clears a binding. Categories, search (action names, keywords and key names),
/// the Keyboard & Mouse / Gamepad tabs (or the shoulders), Reset All, Reset Action, Unbind and
/// click-to-move work the same with mouse, keyboard and gamepad.
///
/// ```swift
/// let screen = world.gameUI!.showKeybinds()      // the usual way: on the game UI layer
/// let screen = KeybindSettings(keybinds: keybinds, view: UIBuildView(UIBuild.keybinds))  // any view
/// ```
@MainActor
public final class KeybindSettings {
    public let keybinds: Keybinds
    public let view: UIBuildView
    /// Called when the player closes the screen (Done, Esc, B).
    public var onClose: (() -> Void)?
    /// Input for the gamepad's X (clear the focused binding); the game UI layer sets it.
    public var input: Input?
    /// The category shown ("all": every category with headers).
    public private(set) var category = UIBuildKeybinds.allCategory
    /// The gamepad tab is showing.
    public private(set) var gamepad = false
    public private(set) var search = ""
    /// The last thing that happened ("Jump: Space", "Cancelled"), shown under the list when there's no conflict.
    public private(set) var message = ""
    private var listenSeconds = -1
    private var closed = false

    public init(keybinds: Keybinds, view: UIBuildView) {
        self.keybinds = keybinds
        self.view = view
        let previous = view.onEvent
        view.onEvent = { [weak self] event in
            previous?(event)
            self?.handle(event)
        }
        gamepad = keybinds.lastDevice == .gamepad
        view.set("keybinds.search", .string(""))
        refresh()
    }

    /// The list widget (the `keybindList` id).
    var list: HUDKeybindList? { view.widget("keybindList") as? HUDKeybindList }

    /// Per frame: follows the search field, counts down a rebind, and takes the gamepad's X.
    public func update() {
        guard !closed else { return }
        let typed = view.value("keybinds.search").map(UIBuild.display) ?? ""
        if typed != search {
            search = typed
            refresh()
        }
        if let state = keybinds.listening, state.conflict == nil {
            let seconds = Int(state.remaining.rounded(.up))
            if seconds != listenSeconds {
                listenSeconds = seconds
                view.set("keybinds.listenSeconds", .string("\(seconds)"))
            }
        }
        if keybinds.listening == nil, let input, let list, list.isFocused,
           input.gamepads.contains(where: { $0.wasPressed(.west) }), !list.focusedAction.isEmpty {
            clear(list.focusedAction, column: list.focusColumn)
        }
        if keybinds.listening == nil, keybinds.wasPressed("ui.close") { close() }
    }

    /// Closes the screen (a rebind in progress is cancelled).
    public func close() {
        guard !closed else { return }
        keybinds.cancelListening()
        closed = true
        onClose?()
    }

    private func slot(_ column: Int) -> KeybindSlot {
        KeybindSlot.slots(gamepad: gamepad)[min(max(column, 1), 2) - 1]
    }

    /// Writes every value the screen reads.
    public func refresh() {
        var values = UIBuildKeybinds.values(keybinds.map, category: category, search: search, gamepad: gamepad,
                                            style: keybinds.currentGlyphStyle, listening: keybinds.listening?.ref)
        let listening = keybinds.listening
        values["keybinds.capturing"] = .bool(listening != nil && listening?.conflict == nil)
        values["keybinds.conflict"] = .bool(listening?.conflict != nil)
        if let listening {
            let name = keybinds.map.action(listening.ref.action)?.name ?? listening.ref.action
            values["keybinds.listenAction"] = .string("\(name) (\(listening.ref.slot.title))")
            listenSeconds = Int(listening.remaining.rounded(.up))
            values["keybinds.listenSeconds"] = .string("\(listenSeconds)")
            if let conflict = listening.conflict {
                let others = conflict.others.map { keybinds.map.action($0.action)?.name ?? $0.action }.joined(separator: " and ")
                let current = keybinds.map.binding(listening.ref).map { KeybindNames.long($0, style: keybinds.currentGlyphStyle) }
                let swapText = current.map { "Swap gives \(others) \($0)." } ?? "Swap leaves \(others) unbound."
                values["keybinds.conflictText"] = .string("\(KeybindNames.long(conflict.keybind, style: keybinds.currentGlyphStyle)) is already bound to \(others). Unbind Other takes it from \(others); \(swapText)")
            }
        }
        if values["keybinds.status"].map(UIBuild.display)?.isEmpty ?? true, !message.isEmpty {
            values["keybinds.status"] = .string(message)
        }
        view.set(values)
    }

    // MARK: Events

    private func handle(_ event: UIBuildEvent) {
        guard !closed else { return }
        let value = event.value ?? .null
        switch event.name {
        case "keybind":
            let action = value.text("id"), column = Int(value.number("column") ?? 1)
            switch eventKind(value) {
            case "bind": listen(action, column: column)
            case "clear": clear(action, column: column)
            case "tab": switchTab()
            default: break
            }
        case "keybindCategory":
            if eventKind(value) == "tab" {
                switchTab()
            } else if eventKind(value) == UIBuildHUD.use {
                category = value.text("category")
                refresh()
            }
        case "keybinds.keyboard": setGamepad(false)
        case "keybinds.gamepad": setGamepad(true)
        case "keybinds.resetAll":
            keybinds.reset()
            message = "Every binding is back to its default."
            refresh()
        case "keybinds.resetAction":
            guard let action = list?.focusedAction, !action.isEmpty else { return }
            keybinds.reset(action)
            message = "\(keybinds.map.action(action)?.name ?? action) is back to its default."
            refresh()
        case "keybinds.unbind":
            guard let list, !list.focusedAction.isEmpty else { return }
            clear(list.focusedAction, column: list.focusColumn)
        case "keybinds.close": close()
        case "keybinds.conflictUnbind": keybinds.resolveConflict(.unbindOther)
        case "keybinds.conflictSwap": keybinds.resolveConflict(.swap)
        case "keybinds.conflictCancel": keybinds.resolveConflict(.cancel)
        case "keybinds.clickToMove":
            var map = keybinds.map
            map.clickToMove = UIBuild.truthy(value)
            keybinds.map = map
            refresh()
        default: break
        }
    }

    /// A list event's kind: `bind`, `clear`, `use`, `tab` (its `action` field; the row's action id is `id`).
    private func eventKind(_ value: JSONValue) -> String { value.text("action") }

    private func setGamepad(_ on: Bool) {
        guard gamepad != on else { return }
        gamepad = on
        refresh()
    }

    private func switchTab() { setGamepad(!gamepad) }

    /// Clears `action`'s binding in `column` (1 or 2) of the tab showing.
    public func clear(_ action: String, column: Int) {
        let ref = KeybindRef(action, slot(column))
        keybinds.assign(nil, to: ref)
        message = "\(keybinds.map.action(action)?.name ?? action): \(ref.slot.title.lowercased()) binding cleared."
        refresh()
    }

    /// Starts rebinding `action`'s binding in `column` (1 or 2) of the tab showing.
    public func listen(_ action: String, column: Int) {
        let ref = KeybindRef(action, slot(column))
        keybinds.listen(action, slot: ref.slot) { [weak self] result in self?.finished(result) }
        refresh()
    }

    private func finished(_ result: KeybindListenResult) {
        let style = keybinds.currentGlyphStyle
        switch result {
        case .bound(let ref, let keybind, let changes):
            let name = keybinds.map.action(ref.action)?.name ?? ref.action
            let lost = changes.dropFirst().map { keybinds.map.action($0.ref.action)?.name ?? $0.ref.action }
            message = "\(name): \(KeybindNames.long(keybind, style: style))" + (lost.isEmpty ? "" : " (changed \(lost.joined(separator: ", ")))")
        case .conflict:
            refresh()
            if let button = view.widget("keybindsConflictUnbind") { view.context?.focus(button, visible: true) }
            return
        case .cancelled: message = "Cancelled."
        case .timedOut: message = "No key was pressed."
        case .rejected(_, let keybind, let reason):
            message = "\(KeybindNames.long(keybind, style: style)) can't be bound here: \(reason)."
        }
        refresh()
        if let list { view.context?.focus(list, visible: true) }
    }
}
