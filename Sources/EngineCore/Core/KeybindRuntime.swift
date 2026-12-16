#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// How a rebind (`Keybinds.listen`) ended.
public enum KeybindListenResult: Equatable, Sendable {
    /// The input was bound; `changes` lists every binding that changed (the slot, and others
    /// that lost or swapped it).
    case bound(KeybindRef, Keybind, changes: [KeybindChange])
    /// The input is already bound in the same context: nothing changed yet. Call
    /// `Keybinds.resolveConflict(_:)` with `.unbindOther`, `.swap` or `.cancel`.
    case conflict(KeybindRef, Keybind, others: [KeybindRef])
    /// Esc (or the gamepad cancel button) was pressed.
    case cancelled
    /// Nothing was pressed within the timeout.
    case timedOut
    /// The input can't be bound here (a browser keeps it); the reason.
    case rejected(KeybindRef, Keybind, reason: String)
}

/// The state of a rebind in progress, for a "Press a key…" prompt.
public struct KeybindListenState: Equatable, Sendable {
    public var ref: KeybindRef
    /// Seconds left before it times out.
    public var remaining: Double
    /// A conflict waiting for `resolveConflict` (the prompt then asks).
    public var conflict: (keybind: Keybind, others: [KeybindRef])? { pendingConflict.map { ($0.keybind, $0.others) } }

    var timeout: Double
    var elapsed: Double = 0
    var armed = false
    var ignored = Set<InputSource>()
    /// A mouse button, pad button or trigger pressed first: it binds alone on release, or as
    /// the held part of a chord when another input goes down while it is held.
    var pending: (source: InputSource, modifiers: KeyModifiers)?
    /// A modifier key pressed alone: it binds itself when released with nothing else pressed.
    var pendingModifier: Key?
    var pendingConflict: (keybind: Keybind, others: [KeybindRef])?

    public static func == (a: KeybindListenState, b: KeybindListenState) -> Bool {
        a.ref == b.ref && a.remaining == b.remaining && a.pendingConflict?.keybind == b.pendingConflict?.keybind
    }
}

/// Which kind of device the player used last (action bar labels follow it).
public enum KeybindDevice: String, Hashable, Sendable, Codable {
    case keyboard, gamepad
}

/// A keymap at runtime: evaluates the bindings of the active contexts every frame, rebinds
/// (`listen`), labels actions for the HUD and reports changes for saving. See Keybinds.swift.
///
/// Matching: when an input goes down, the bindings it completes win in the highest active
/// context that has any; among them the most specific (most modifiers and held parts) wins,
/// so Shift+1 beats 1 while Shift is held and W still moves with Shift held when nothing is
/// bound to Shift+W. The winner stays down until one of its parts is released (letting go of
/// Shift mid-press doesn't switch actions). Chords work in either order.
@MainActor
public final class Keybinds {
    /// The project's defaults (`reset` goes back to them; overrides are saved relative to them).
    public private(set) var defaults: KeybindMap
    /// The player's map. Setting it releases every action.
    public var map: KeybindMap {
        didSet {
            rebuildIndex()
            releaseAll()
            onChange?()
        }
    }
    /// The active contexts, lowest first (default: gameplay). A higher one wins over lower ones
    /// for the same input; an exclusive one (menus) turns those below it off.
    public private(set) var activeContexts: [String] = [KeybindContext.gameplay]
    /// A button or trigger counts as down at this strength.
    public var pressThreshold: Float = 0.5
    /// Seconds `listen` waits for an input by default.
    public var listenTimeout: Double = 6
    /// Cancels listening (and can't be bound by listening). nil: only the timeout ends it.
    public var cancelKey: Key? = .escape
    /// Cancels listening from a gamepad (Menu / Options by default).
    public var cancelPadButton: GamepadButton? = .start
    /// A plain left click while listening cancels instead of binding Left Mouse (with a modifier,
    /// or as part of a chord such as Left + Right Mouse, it still binds).
    public var plainLeftClickCancels = true
    /// The gamepad button family for labels (`label`); follows the last pad that connected unless set.
    public var glyphStyle: KeybindGlyphStyle?
    /// Off: nothing fires (a text field has focus, the game is paused).
    public var isEnabled = true {
        didSet { if !isEnabled { releaseAll() } }
    }
    /// The device the player used last.
    public private(set) var lastDevice: KeybindDevice = .keyboard
    /// The rebind in progress.
    public private(set) var listening: KeybindListenState?
    /// Called after any binding changes (save the overrides here: `KeybindStore` in EngineScene).
    public var onChange: (() -> Void)?

    private var listenHandler: ((KeybindListenResult) -> Void)?
    /// Bindings by each input they include (trigger and held parts), with their action's index.
    private var byPart: [KeybindInput: [(action: Int, keybind: Keybind)]] = [:]
    private var wheelBindings: [(action: Int, keybind: Keybind)] = []
    /// Bindings that went down and are held, by action.
    private var latched: [(action: Int, keybind: Keybind)] = []
    private var down = Set<String>()
    private var pressed = Set<String>()
    private var released = Set<String>()
    private var strengths: [String: Float] = [:]
    private var sourcesDown = Set<InputSource>()
    private var padNameSeen = ""
    /// Actions whose input is down (before toggling), and toggle-mode actions switched on.
    private var rawDown = Set<String>()
    private var toggledOn = Set<String>()
    private var toggleActions = Set<String>()
    /// Seconds since `init` (advanced by `update`'s dt), for the timing queries.
    public private(set) var clock: Double = 0
    private var downSince: [String: Double] = [:]
    private var lastPress: [String: Double] = [:]
    private var nextRepeat: [String: Double] = [:]
    private var held = Set<String>()
    private var heldFired = Set<String>()
    private var doubleTapped = Set<String>()
    private var repeated = Set<String>()

    public init(defaults: KeybindMap, overrides: KeybindOverrides? = nil) {
        self.defaults = defaults
        map = overrides.map { defaults.applying($0) } ?? defaults
        rebuildIndex()
    }

    /// Replaces the defaults (the project's input asset changed), keeping the player's overrides.
    public func setDefaults(_ newDefaults: KeybindMap) {
        let overrides = self.overrides
        defaults = newDefaults
        map = newDefaults.applying(overrides)
    }

    /// The player's changes from the defaults (what to save).
    public var overrides: KeybindOverrides { map.overrides(from: defaults) }

    /// Puts everything (or one action) back to the defaults.
    public func reset(_ actionID: String? = nil) {
        var next = map
        next.reset(actionID, to: defaults)
        map = next
    }

    /// Sets a binding (nil unbinds), resolving conflicts by `resolution`. Returns the changes.
    @discardableResult
    public func assign(_ keybind: Keybind?, to ref: KeybindRef, resolution: KeybindConflictResolution = .unbindOther) -> [KeybindChange] {
        var next = map
        let changes = next.assign(keybind, to: ref, resolution: resolution)
        if !changes.isEmpty { map = next }
        return changes
    }

    // MARK: Contexts

    /// Turns `context` on (on top of the others). Turning on an exclusive context releases what is held below it.
    public func push(_ context: String) {
        activeContexts.removeAll { $0 == context }
        activeContexts.append(context)
        if map.context(context)?.exclusive == true { releaseAll() }
    }

    /// Turns `context` off.
    public func pop(_ context: String) {
        activeContexts.removeAll { $0 == context }
        latched.removeAll { !isActive(map.actions[$0.action].context) }
        toggledOn = toggledOn.filter { id in map.action(id).map { isActive($0.context) } ?? false }
    }

    /// Replaces the active contexts (lowest first).
    public func setContexts(_ contexts: [String]) {
        activeContexts = contexts
        releaseAll()
    }

    /// Whether `context`'s bindings fire now (it is active and no exclusive context is above it).
    public func isActive(_ context: String) -> Bool { liveContexts.contains(context) }

    /// Active contexts from the top down to the first exclusive one.
    private var liveContexts: [String] {
        var live: [String] = []
        for context in activeContexts.reversed() {
            live.append(context)
            if map.context(context)?.exclusive == true { break }
        }
        return live
    }

    // MARK: Queries

    /// Down now: its input is held, or (toggle mode) it was switched on.
    public func isDown(_ action: String) -> Bool { down.contains(action) }
    /// It went down this frame (every frame the wheel turns, for a wheel binding).
    public func wasPressed(_ action: String) -> Bool { pressed.contains(action) }
    public func wasReleased(_ action: String) -> Bool { released.contains(action) }
    /// Strength 0…1 (analog for triggers and sticks), or the wheel's movement in notches for a
    /// wheel binding this frame.
    public func value(_ action: String) -> Float { strengths[action] ?? 0 }
    /// Every action down now.
    public var actionsDown: Set<String> { down }
    /// Every action pressed this frame.
    public var actionsPressed: Set<String> { pressed }

    // MARK: Hold, toggle and timing (KeybindAccessibility.swift)

    /// Whether `action` is in toggle mode for this player.
    public func isToggle(_ action: String) -> Bool { toggleActions.contains(action) }

    /// Sets `action`'s mode (only actions with a `pressMode` offer the choice). Returns false otherwise.
    @discardableResult
    public func setPressMode(_ mode: KeybindPressMode, for action: String) -> Bool {
        guard let i = map.index(of: action), map.actions[i].pressMode != nil else { return false }
        guard map.actions[i].pressMode != mode else { return true }
        var next = map
        next.actions[i].pressMode = mode
        map = next
        return true
    }

    /// The player's timing.
    public var timing: KeybindTiming {
        get { map.timing }
        set {
            guard newValue.clamped != map.timing else { return }
            var next = map
            next.timing = newValue.clamped
            map = next
        }
    }

    /// Moves every binding for one hand (or back to the project's with `.standard`), starting from
    /// the defaults so switching layouts doesn't pile up; the player's other choices (hold or
    /// toggle, timing, click-to-move) stay.
    public func applyLayout(_ layout: KeybindLayout) {
        var next = defaults.arranged(for: layout)
        next.clickToMove = map.clickToMove
        next.timing = map.timing
        for (i, action) in next.actions.enumerated() where action.pressMode != nil {
            if let mode = map.action(action.id)?.pressMode { next.actions[i].pressMode = mode }
        }
        map = next
    }

    /// Seconds `action` has been down (0 when it isn't).
    public func heldTime(_ action: String) -> Double { downSince[action].map { clock - $0 } ?? 0 }

    /// It has been held for `timing.holdTime` this frame (once per press): a long press.
    public func wasHeld(_ action: String) -> Bool { held.contains(action) }

    /// It was pressed twice within `timing.doubleTapTime` (this frame is the second press).
    public func wasDoubleTapped(_ action: String) -> Bool { doubleTapped.contains(action) }

    /// It was pressed this frame or, held, repeats after `timing.repeatDelay` every
    /// `timing.repeatInterval` (menus, counters).
    public func wasRepeated(_ action: String) -> Bool { repeated.contains(action) }

    // MARK: Labels

    /// The binding the HUD shows for `action`: the first bound keyboard slot, or the first
    /// gamepad slot while the player uses a gamepad (`device`).
    public func binding(for action: String, device: KeybindDevice? = nil) -> Keybind? {
        guard let a = map.action(action) else { return nil }
        let gamepad = (device ?? lastDevice) == .gamepad
        return KeybindSlot.slots(gamepad: gamepad).lazy.compactMap { a[$0] }.first
    }

    /// The short label for `action` ("1", "S1", "C-2", "LB+X"; "" when unbound).
    public func label(_ action: String, device: KeybindDevice? = nil) -> String {
        binding(for: action, device: device).map { KeybindNames.short($0, style: currentGlyphStyle) } ?? ""
    }

    /// The glyph family in use (`glyphStyle`, else guessed from the last pad's name).
    public var currentGlyphStyle: KeybindGlyphStyle { glyphStyle ?? KeybindGlyphStyle.guess(padName: padNameSeen) }

    // MARK: Per frame

    /// Evaluates the bindings against this frame's input and advances a rebind. Call once per
    /// frame after the engine polled input.
    public func update(_ input: Input, dt: Double = 1.0 / 60) {
        pressed.removeAll(keepingCapacity: true)
        released.removeAll(keepingCapacity: true)
        held.removeAll(keepingCapacity: true)
        doubleTapped.removeAll(keepingCapacity: true)
        repeated.removeAll(keepingCapacity: true)
        clock += max(dt, 0)
        if let pad = input.gamepads.last { padNameSeen = pad.name }
        trackDevice(input)
        // Inputs down now; presses are the ones that weren't. Tracked while listening or off too,
        // so a key still held when a rebind ends (or the map changes) doesn't fire.
        var nowDown = Self.sourcesDown(input, threshold: pressThreshold)
        for source in touchSources where source.value(in: input) >= pressThreshold { nowDown.insert(source) }
        let newlyDown = nowDown.subtracting(sourcesDown)
        sourcesDown = nowDown
        if listening != nil {
            pollListening(input, dt: dt)
            releaseAll()
            return
        }
        guard isEnabled else { return }
        let live = liveContexts
        let modifiers = input.modifiers
        // Held bindings stay until a part is released or their context goes off.
        latched.removeAll { entry in
            !entry.keybind.parts.allSatisfy { nowDown.contains($0) } || !live.contains(map.actions[entry.action].context)
        }
        for source in newlyDown.sorted(by: { $0.encoded < $1.encoded }) {
            for winner in winners(completedBy: .source(source), down: nowDown, modifiers: modifiers, live: live)
            where !latched.contains(where: { $0.action == winner.action && $0.keybind == winner.keybind }) {
                latched.append(winner)
            }
        }
        var nowActions = Set<String>()
        var nextStrengths: [String: Float] = [:]
        for entry in latched {
            let id = map.actions[entry.action].id
            nowActions.insert(id)
            let strength: Float
            if case .source(let source) = entry.keybind.trigger { strength = min(abs(source.value(in: input)), 1) } else { strength = 1 }
            nextStrengths[id] = max(nextStrengths[id] ?? 0, strength)
        }
        // The wheel: a press every frame it turns that way.
        var wheelPressed = Set<String>()
        let scroll = input.scrollDelta
        if scroll != .zero {
            for direction in WheelDirection.allCases {
                let amount: Float = switch direction {
                case .up: scroll.y
                case .down: -scroll.y
                case .left: scroll.x
                case .right: -scroll.x
                }
                guard amount > 0 else { continue }
                for winner in winners(completedBy: .wheel(direction), down: nowDown, modifiers: modifiers, live: live) {
                    let id = map.actions[winner.action].id
                    wheelPressed.insert(id)
                    nextStrengths[id] = max(nextStrengths[id] ?? 0, max(amount / 16, 1))
                }
            }
        }
        // Toggle mode: a press of the input flips the action; releasing the input does nothing.
        let rawPressed = nowActions.subtracting(rawDown)
        rawDown = nowActions
        if !toggleActions.isEmpty {
            for id in rawPressed where toggleActions.contains(id) {
                if toggledOn.contains(id) { toggledOn.remove(id) } else { toggledOn.insert(id) }
            }
            nowActions.subtract(toggleActions)
            nowActions.formUnion(toggledOn)
            for id in toggledOn { nextStrengths[id] = 1 }
        }
        for id in nowActions.subtracting(down) { pressed.insert(id) }
        for id in down.subtracting(nowActions) where !wheelPressed.contains(id) { released.insert(id) }
        updateTiming(nowActions)
        // A wheel press is down for its frame only.
        for id in wheelPressed {
            pressed.insert(id)
            nowActions.insert(id)
        }
        down = nowActions
        strengths = nextStrengths
    }

    /// Long presses, double taps and repeats from the actions down after this frame.
    private func updateTiming(_ nowActions: Set<String>) {
        let timing = map.timing
        for id in pressed {
            downSince[id] = clock
            nextRepeat[id] = clock + timing.repeatDelay
            repeated.insert(id)
            if let last = lastPress[id], clock - last <= timing.doubleTapTime {
                doubleTapped.insert(id)
                lastPress[id] = nil
            } else {
                lastPress[id] = clock
            }
        }
        for id in released {
            downSince[id] = nil
            nextRepeat[id] = nil
            heldFired.remove(id)
        }
        for id in nowActions where !pressed.contains(id) {
            guard let since = downSince[id] else { continue }
            if !heldFired.contains(id), clock - since >= timing.holdTime {
                heldFired.insert(id)
                held.insert(id)
            }
            if let due = nextRepeat[id], clock >= due {
                repeated.insert(id)
                nextRepeat[id] = due + timing.repeatInterval
            }
        }
    }

    /// The bindings `part` going down completes (every other part down, modifiers held), best first.
    private func winners(completedBy part: KeybindInput, down: Set<InputSource>, modifiers: KeyModifiers, live: [String])
        -> [(action: Int, keybind: Keybind)] {
        let candidates = byPart[part] ?? []
        guard !candidates.isEmpty else { return [] }
        for context in live {
            var best: [(action: Int, keybind: Keybind)] = []
            var bestScore = Int.min
            for candidate in candidates where map.actions[candidate.action].context == context {
                let keybind = candidate.keybind
                // A modifier key binding doesn't need its own modifier "held".
                let own = keybind.parts.reduce(KeyModifiers()) { $0.union($1.ownModifier) }
                let held = modifiers.subtracting(own)
                guard keybind.modifiers.isSubset(of: held), keybind.parts.allSatisfy({ down.contains($0) }) else { continue }
                let score = keybind.modifiers.rawValue.nonzeroBitCount * 2 + keybind.held.count * 2
                    - (held.subtracting(keybind.modifiers).isEmpty ? 0 : 1)
                if score > bestScore {
                    best = [candidate]
                    bestScore = score
                } else if score == bestScore {
                    best.append(candidate)
                }
            }
            if !best.isEmpty { return best }
        }
        return []
    }

    private func rebuildIndex() {
        byPart.removeAll()
        touchSources = Array(Set(map.allBindings.flatMap { $0.keybind.parts }.filter {
            switch $0 {
            case .touch, .virtualButton: true
            default: false
            }
        })).sorted { $0.encoded < $1.encoded }
        toggleActions = Set(map.actions.filter { $0.pressMode == .toggle }.map(\.id))
        toggledOn.formIntersection(toggleActions)
        for (index, action) in map.actions.enumerated() {
            for slot in KeybindSlot.allCases {
                guard let keybind = action[slot] else { continue }
                byPart[keybind.trigger, default: []].append((index, keybind))
                for part in keybind.held { byPart[.source(part), default: []].append((index, keybind)) }
            }
        }
        KeybindPlatform.claimed = Set(map.allBindings.compactMap { binding -> String? in
            guard case .source(.key(let key)) = binding.keybind.trigger,
                  !binding.keybind.modifiers.isEmpty || key.rawValue.hasPrefix("f") && key.rawValue.count > 1 else { return nil }
            return KeybindPlatform.shortcutKey(key, binding.keybind.modifiers)
        })
    }

    private func releaseAll() {
        for id in down { released.insert(id) }
        down.removeAll()
        rawDown.removeAll()
        toggledOn.removeAll()
        downSince.removeAll()
        nextRepeat.removeAll()
        heldFired.removeAll()
        latched.removeAll()
        strengths.removeAll()
        // Inputs held now count as already down, so they don't fire when the map or context changes.
    }

    private func trackDevice(_ input: Input) {
        if input.gamepads.contains(where: { pad in
            GamepadButton.allCases.contains { pad.wasPressed($0) } || GamepadAxis.allCases.contains { abs(pad.value($0)) > 0.6 }
        }) {
            lastDevice = .gamepad
        } else if Key.allCases.contains(where: { input.wasPressed($0) }) || MouseButton.allCases.contains(where: { input.wasPressed($0) })
                    || input.mouseDelta != .zero {
            lastDevice = .keyboard
        }
    }

    // MARK: Rebinding

    /// Waits for the next input for `action`'s `slot` (keyboard and mouse for the keyboard
    /// slots, gamepad for the gamepad ones) and binds it. Whatever is held when this is called
    /// (the key or button that opened the prompt) is ignored until released. Esc (or
    /// `cancelPadButton`) cancels; after `timeout` seconds (default `listenTimeout`) it gives up.
    /// Modifiers held with a key are part of the binding; a mouse button, pad button or trigger
    /// held while another goes down makes a chord. When the input is bound elsewhere in the same
    /// context, `resolution` decides (nil: `done` gets `.conflict` and waits for
    /// `resolveConflict`). Returns false for an unknown action.
    @discardableResult
    public func listen(_ action: String, slot: KeybindSlot, timeout: Double? = nil, resolution: KeybindConflictResolution? = nil,
                       done: ((KeybindListenResult) -> Void)? = nil) -> Bool {
        guard map.action(action) != nil else { return false }
        listening = KeybindListenState(ref: KeybindRef(action, slot), remaining: timeout ?? listenTimeout, timeout: timeout ?? listenTimeout)
        autoResolution = resolution
        listenHandler = done
        releaseAll()
        return true
    }

    private var autoResolution: KeybindConflictResolution?

    /// Ends a rebind without changing anything.
    public func cancelListening() {
        guard listening != nil else { return }
        finish(.cancelled)
    }

    /// Answers a conflict a rebind is waiting on: `.unbindOther`, `.swap`, `.keepBoth`, or `.cancel`.
    public func resolveConflict(_ resolution: KeybindConflictResolution) {
        guard let state = listening, let conflict = state.pendingConflict else { return }
        if resolution == .cancel {
            finish(.cancelled)
            return
        }
        let changes = assign(conflict.keybind, to: state.ref, resolution: resolution)
        finish(.bound(state.ref, conflict.keybind, changes: changes))
    }

    private func finish(_ result: KeybindListenResult) {
        listening = nil
        let handler = listenHandler
        listenHandler = nil
        handler?(result)
    }

    private func pollListening(_ input: Input, dt: Double) {
        guard var state = listening else { return }
        defer { if listening != nil, state.ref == listening?.ref { listening = state } }
        let downNow = Self.sourcesDown(input, threshold: pressThreshold)
        if !state.armed {
            state.armed = true
            state.ignored = downNow
            sourcesListenedDown = downNow
            return
        }
        state.ignored.formIntersection(downNow)
        if state.pendingConflict != nil { return }  // waiting for resolveConflict
        state.elapsed += dt
        state.remaining = max(state.timeout - state.elapsed, 0)
        if let cancelKey, input.wasPressed(cancelKey) {
            listening = nil
            finish(.cancelled)
            return
        }
        if let cancelPadButton, input.gamepads.contains(where: { $0.wasPressed(cancelPadButton) }) {
            listening = nil
            finish(.cancelled)
            return
        }
        if state.elapsed >= state.timeout {
            listening = nil
            finish(.timedOut)
            return
        }
        let gamepad = state.ref.slot.isGamepad
        let modifiers: KeyModifiers = gamepad ? [] : input.modifiers
        var captured: Keybind?
        // Newly down inputs of the slot's device, not ignored.
        let fresh = downNow.subtracting(state.ignored).filter { source in
            guard source.isGamepad == gamepad else { return false }
            switch source {
            case .key(let key): return input.wasPressed(key) && key != cancelKey
            case .mouseButton(let button): return input.wasPressed(button)
            case .gamepadButton(let button): return button != cancelPadButton && input.gamepads.contains { $0.wasPressed(button) }
            case .gamepadAxis: return state.pending?.source != source && !(sourcesListenedDown.contains(source))
            case .touch, .virtualButton: return false
            }
        }.sorted { $0.encoded < $1.encoded }
        sourcesListenedDown = downNow
        for source in fresh {
            if case .key(let key) = source {
                if key.isModifier {
                    if state.pendingModifier == nil { state.pendingModifier = key }
                    continue
                }
                captured = Keybind(.source(source), modifiers: modifiers, held: state.pending.map { [$0.source] } ?? [])
                break
            }
            // Mouse buttons, pad buttons and axes: a second one while the first is held is a chord.
            if let pending = state.pending, downNow.contains(pending.source) {
                captured = Keybind(.source(source), modifiers: pending.modifiers.union(modifiers), held: [pending.source])
                break
            }
            state.pending = (source, modifiers)
        }
        if captured == nil, !gamepad {
            let scroll = input.scrollDelta
            let direction: WheelDirection? = scroll.y > 0 ? .up : scroll.y < 0 ? .down : scroll.x > 0 ? .left : scroll.x < 0 ? .right : nil
            if let direction { captured = Keybind(.wheel(direction), modifiers: modifiers) }
        }
        if captured == nil, let pending = state.pending, !downNow.contains(pending.source) {
            if plainLeftClickCancels, pending.source == .mouseButton(.left), pending.modifiers.isEmpty {
                // A plain click (elsewhere on the screen) ends the prompt instead of binding the left button.
                listening = nil
                finish(.cancelled)
                return
            }
            captured = Keybind(.source(pending.source), modifiers: pending.modifiers)
        }
        if captured == nil, let key = state.pendingModifier, !input.isDown(key) {
            if state.pending == nil {
                captured = Keybind(.key(key), modifiers: modifiers.subtracting(InputSource.key(key).ownModifier))
            }
            state.pendingModifier = nil
        }
        guard let keybind = captured else { return }
        state.pending = nil
        state.pendingModifier = nil
        let ref = state.ref
        #if os(WASI)
        if let reason = KeybindPlatform.browserReserved(keybind) {
            listening = nil
            finish(.rejected(ref, keybind, reason: reason))
            return
        }
        #endif
        let context = map.action(ref.action)?.context ?? KeybindContext.gameplay
        let others = map.refs(boundTo: keybind, in: context, excluding: ref)
        if !others.isEmpty, autoResolution == nil {
            state.pendingConflict = (keybind, others)
            listening = state
            listenHandler?(.conflict(ref, keybind, others: others))
            return
        }
        listening = nil
        let changes = assign(keybind, to: ref, resolution: autoResolution ?? .unbindOther)
        finish(.bound(ref, keybind, changes: changes))
    }

    private var sourcesListenedDown = Set<InputSource>()
    /// The touch gestures and on-screen buttons the map binds (they are read only when bound).
    private var touchSources: [InputSource] = []

    /// Every key, mouse button, pad button and axis direction down now.
    static func sourcesDown(_ input: Input, threshold: Float) -> Set<InputSource> {
        var result = Set<InputSource>()
        for key in Key.allCases where input.isDown(key) { result.insert(.key(key)) }
        for button in MouseButton.allCases where input.isDown(button) { result.insert(.mouseButton(button)) }
        for pad in input.gamepads {
            for button in GamepadButton.allCases where pad.isDown(button) { result.insert(.gamepadButton(button)) }
        }
        // On-screen buttons that emulate pad buttons (VirtualControls.swift).
        for button in GamepadButton.allCases where input.isVirtualPadButtonDown(button) { result.insert(.gamepadButton(button)) }
        for axis in GamepadAxis.allCases {
            for side in [AxisSide.positive, .negative] {
                let source = InputSource.gamepadAxis(axis, side)
                if source.value(in: input) >= threshold { result.insert(source) }
            }
        }
        return result
    }
}

extension KeybindPlatform {
    /// Shortcuts with modifiers and F-keys the running game binds ("ctrl+key.s", "key.f5"): the
    /// web player cancels the browser's default for them (save page, find, reload…) unless the
    /// browser keeps them anyway (`browserReserved`). Kept up to date by every `Keybinds`.
    nonisolated(unsafe) public static var claimed = Set<String>()

    static func shortcutKey(_ key: Key, _ modifiers: KeyModifiers) -> String {
        Keybind(.key(key), modifiers: modifiers).text
    }

    /// Whether a key press with these modifiers is one of the game's bindings (`claimed`).
    public static func isClaimed(_ key: Key, modifiers: KeyModifiers) -> Bool {
        claimed.contains(shortcutKey(key, modifiers))
    }
}
