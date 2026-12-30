public enum Key: String, Hashable, Sendable, CaseIterable, Codable {
    case a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z
    case num0, num1, num2, num3, num4, num5, num6, num7, num8, num9
    case space, enter, escape, tab, backspace, grave, leftBracket, rightBracket, comma
    /// Punctuation, by its place on a US keyboard (the physical key: `minus` is the key right of 0,
    /// whatever the layout prints on it), like the letters.
    case minus, equal, semicolon, apostrophe, backslash, period, slash
    /// The numeric keypad. Its Enter key is `enter` on every platform.
    case numpad0, numpad1, numpad2, numpad3, numpad4, numpad5, numpad6, numpad7, numpad8, numpad9
    case numpadDecimal, numpadAdd, numpadSubtract, numpadMultiply, numpadDivide, numpadEqual
    case f1, f2, f3, f4, f5, f6, f7, f8, f9, f10, f11, f12
    case delete, home, end, pageUp, pageDown
    case left, right, up, down
    case leftShift, rightShift, leftControl, rightControl, leftAlt, rightAlt, leftSuper, rightSuper
}

public enum MouseButton: String, Hashable, Sendable, CaseIterable, Codable {
    case left, right, middle
    /// The side buttons (4 and 5): back and forward in browsers, often bound in games.
    case back, forward
}

/// The mouse cursor's look over the window (`Input.cursor`).
public enum CursorShape: Hashable, Sendable, CaseIterable {
    case arrow
    /// Text insertion (over text fields).
    case iBeam
    /// Links and clickable items.
    case pointingHand
    /// Dragging a vertical edge or splitter left / right.
    case resizeHorizontal
    /// Dragging a horizontal edge or splitter up / down.
    case resizeVertical
    case crosshair
    case notAllowed
    /// No cursor over the window (it still moves; see `Input.isMouseCaptured` to lock it).
    case hidden
}

/// Relative ("captured") mouse mode, as a state machine: the game asks for it, and it is only
/// active while the window has focus. Losing focus or pressing Esc ends it, and the game has
/// to ask again (so a click back into the window never grabs the mouse by surprise).
public struct MouseCapture: Equatable, Sendable {
    /// The game wants the mouse captured.
    public private(set) var requested = false
    /// The window has keyboard focus.
    public private(set) var focused = true

    public init() {}

    /// Captured right now: the platform hides and locks the cursor and reports raw motion.
    public var isActive: Bool { requested && focused }

    /// Asks for (or ends) capture. Ignored while the window doesn't have focus.
    public mutating func request(_ captured: Bool) {
        requested = captured && focused
    }

    public mutating func setFocused(_ focused: Bool) {
        self.focused = focused
        if !focused { requested = false }
    }

    /// Esc while captured ends the capture. Returns whether it did (the key is then swallowed).
    public mutating func escapePressed() -> Bool {
        guard isActive else { return false }
        requested = false
        return true
    }
}

/// Turns cursor positions and raw motion into a per-frame delta (the CPU side of
/// `Input.mouseDelta`). Uncaptured, the delta is the position change since the last frame;
/// captured, the cursor doesn't move and the delta is the sum of the platform's raw motion,
/// unbounded by the screen edges. The frame capture starts or ends in reports no motion, so
/// a cursor warped by the platform doesn't jump the camera.
public struct MouseMotion: Sendable {
    private var lastPosition: Vec2?
    private var raw = Vec2.zero
    private var wasCaptured = false

    public init() {}

    /// Platforms report motion from every mouse-move event, in points (y down).
    public mutating func addRaw(_ delta: Vec2) {
        raw += delta
    }

    /// The delta for the frame whose events have all been reported.
    public mutating func endFrame(position: Vec2, captured: Bool) -> Vec2 {
        defer {
            raw = .zero
            lastPosition = position
            wasCaptured = captured
        }
        if captured != wasCaptured { return .zero }
        if captured { return raw }
        return lastPosition.map { position - $0 } ?? .zero
    }
}

/// Per-frame input state. Platform windows report raw up/down state; this type
/// derives the "pressed this frame" / "released this frame" edges.
@MainActor
public final class Input {
    private var keysDown = Set<Key>()
    private var keysPressed = Set<Key>()
    private var keysReleased = Set<Key>()
    private var buttonsDown = Set<MouseButton>()
    private var buttonsPressed = Set<MouseButton>()
    private var buttonsReleased = Set<MouseButton>()

    /// Cursor position in window points, origin at the top-left. It stays put while the mouse
    /// is captured.
    public package(set) var mousePosition: Vec2 = .zero
    /// Cursor movement since the previous frame, in window points (y down). While the mouse is
    /// captured this is the raw motion, unbounded by the screen edges (fly cameras).
    public private(set) var mouseDelta: Vec2 = .zero
    private var motion = MouseMotion()
    private(set) var capture = MouseCapture()
    /// Esc released the capture and is down: its press and repeats are not reported.
    private var escapeSwallowed = false
    /// Keys and buttons held down by injected events (InputInjection.swift): the platform
    /// reporting them up doesn't release them, only an injected release does.
    var injectedKeys = Set<Key>()
    var injectedButtons = Set<MouseButton>()
    /// The cursor position an injected move left, kept over the platform's until released.
    var injectedPointer: Vec2?
    /// Touches and device motion (InputTouch.swift).
    var touchState = TouchState()
    /// Gestures over the unclaimed touches (TouchGestures.swift), run by `endEvents()`.
    var gestureRecognizer = TouchGestureRecognizer()
    /// Virtual sticks, buttons and look areas on the screen this frame (VirtualControls.swift).
    var virtualControls = VirtualControlState()
    /// The clock touches are stamped with, seconds (tests replace it).
    var touchClock: () -> Double = { Double(monotonicNanoseconds()) / 1e9 }

    /// An input no window fills yet: `Engine` has one (`engine.input`); make others for input
    /// that only injected events drive (the editor's play mode, tests).
    public init() {}

    /// The cursor's shape over the window this frame. Reset to `.arrow` at the start of every
    /// frame, so set it every frame while it should differ (e.g. while hovering a splitter).
    /// Hidden while the mouse is captured, whatever this says.
    public var cursor: CursorShape = .arrow

    /// Relative mouse mode for fly cameras and drags: the cursor is hidden and locked in place,
    /// and `mouseDelta` reports raw, unbounded motion. Setting it is a request: it is ignored
    /// while the window is not focused, and capture ends by itself when the window loses focus
    /// or (with `escapeReleasesCapture`) when Esc is pressed. Read it back to see whether the
    /// mouse is captured now. Ignored during ENGINE_SCREENSHOT runs.
    public var isMouseCaptured: Bool {
        get { capture.isActive }
        set { capture.request(newValue) }
    }
    /// Esc ends a capture, and that press isn't reported to the game (a safety exit).
    public var escapeReleasesCapture = true
    /// Scroll wheel / trackpad movement this frame, in points. Positive y scrolls up (towards
    /// the top of a document, i.e. content moves down), positive x scrolls left. Trackpads report
    /// precise deltas; a mouse wheel notch is about 10–40 points depending on the platform.
    public private(set) var scrollDelta: Vec2 = .zero
    /// This frame's key presses and OS auto-repeats, in order, with the modifiers held. Every
    /// non-modifier key is reported, whether or not text input is active (unlike `wasPressed`),
    /// so UI keyboard navigation (arrows on a focused slider, Tab between widgets) gets repeats.
    public private(set) var keyPresses: [KeyEvent] = []

    // MARK: Text input

    /// Whether a text field has focus (between `startTextInput` and `stopTextInput`).
    public private(set) var isTextInputActive = false
    /// The caret rectangle last passed to `startTextInput`.
    public private(set) var textInputRect = TextInputRect.zero
    /// The IME composition in progress, if any. Persists across frames until committed or cancelled.
    public private(set) var composition: Composition?
    /// This frame's text input, in the order it happened. Empty unless text input is active.
    public private(set) var textEvents: [TextInputEvent] = []

    /// This frame's committed text (all `.text` events joined).
    public var committedText: String {
        textEvents.reduce(into: "") { if case .text(let t) = $1 { $0 += t } }
    }
    /// This frame's editing and shortcut key events (including auto-repeats).
    public var keyEvents: [KeyEvent] {
        textEvents.compactMap { if case .key(let e) = $0 { e } else { nil } }
    }

    // MARK: Gamepads

    /// The connected gamepads, in the order they connected (see `Gamepad`). Updated once per
    /// frame with the rest of the input, so every read within a frame agrees.
    public private(set) var gamepads: [Gamepad] = []
    /// This frame's gamepad connections and disconnections.
    public private(set) var gamepadEvents: [GamepadEvent] = []
    /// The first connected gamepad, the usual single-player choice.
    public var gamepad: Gamepad? { gamepads.first }

    /// Modifier keys currently held.
    public var modifiers: KeyModifiers {
        var m: KeyModifiers = []
        if isDown(.leftShift) || isDown(.rightShift) { m.insert(.shift) }
        if isDown(.leftControl) || isDown(.rightControl) { m.insert(.control) }
        if isDown(.leftAlt) || isDown(.rightAlt) { m.insert(.alt) }
        if isDown(.leftSuper) || isDown(.rightSuper) { m.insert(.command) }
        return m
    }

    /// Routes typing to text input: committed text, IME composition and editing keys start
    /// arriving in `textEvents` / `composition`, and `rect` (the caret, in window points) tells
    /// the OS where to put the IME candidate window. Call again to move the caret.
    ///
    /// While active, character, editing and navigation keys no longer show up in
    /// `isDown` / `wasPressed` (so typing "w" doesn't also move the camera). Modifier keys and
    /// the mouse are unaffected, and keys already held when it starts keep reporting until released.
    public func startTextInput(rect: TextInputRect = .zero) {
        isTextInputActive = true
        textInputRect = rect
    }

    /// Whether a text field is at `point` (window points), asked of every UI layer that registered
    /// with `setTextTargetTest`. Browser windows ask while a tap is still being handled: phone
    /// browsers open the on-screen keyboard only for a field focused during the tap itself, a frame
    /// before the UI would start text input.
    package func isTextTarget(at point: Vec2) -> Bool {
        var hit = false
        textTargetTests = textTargetTests.filter { _, test in
            guard let answer = test(point) else { return false }  // its owner is gone
            if answer { hit = true }
            return true
        }
        return hit
    }

    /// Registers (or with nil removes) `owner`'s test for `isTextTarget(at:)`. The test returns nil
    /// once its owner is gone, which removes it.
    package func setTextTargetTest(for owner: AnyObject, _ test: ((Vec2) -> Bool?)?) {
        textTargetTests[ObjectIdentifier(owner)] = test
    }

    private var textTargetTests: [ObjectIdentifier: (Vec2) -> Bool?] = [:]

    /// Ends text input: pending events and any composition are discarded and keys go back to `isDown` / `wasPressed`.
    public func stopTextInput() {
        isTextInputActive = false
        composition = nil
        textEvents.removeAll()
    }

    package func commitText(_ text: String) {
        guard isTextInputActive else { return }
        composition = nil
        let text = TextOffsets.sanitized(text)
        if text.isEmpty { return }
        if case .text(let previous)? = textEvents.last {
            textEvents[textEvents.count - 1] = .text(previous + text)
        } else {
            textEvents.append(.text(text))
        }
    }

    /// Updates the composition. `selection` is a UTF-16 range inside `text`; empty text cancels it.
    public func setComposition(_ text: String, selectedUTF16 selection: Range<Int>) {
        guard isTextInputActive else { return }
        let text = TextOffsets.sanitized(text)
        composition = text.isEmpty ? nil
            : Composition(text: text, selection: TextOffsets.characterRange(ofUTF16: selection, in: text))
    }

    /// Commits the marked text as it is (the IME confirmed it without replacing it).
    package func commitComposition() {
        if let text = composition?.text { commitText(text) }
    }

    /// Queues a key for the active text input; platforms call this for every key down / repeat.
    package func textKeyEvent(_ key: Key, modifiers: KeyModifiers, isRepeat: Bool) {
        guard isTextInputActive, KeyEvent.isRoutedAsKey(key, modifiers: modifiers), !swallowsEscape(key) else { return }
        textEvents.append(.key(KeyEvent(key: key, modifiers: modifiers, isRepeat: isRepeat)))
    }

    public func isDown(_ key: Key) -> Bool { keysDown.contains(key) }
    public func wasPressed(_ key: Key) -> Bool { keysPressed.contains(key) }
    public func wasReleased(_ key: Key) -> Bool { keysReleased.contains(key) }

    public func isDown(_ button: MouseButton) -> Bool { buttonsDown.contains(button) }
    public func wasPressed(_ button: MouseButton) -> Bool { buttonsPressed.contains(button) }
    public func wasReleased(_ button: MouseButton) -> Bool { buttonsReleased.contains(button) }

    /// -1, 0 or 1 depending on which of the two keys are held.
    public func axis(negative: Key, positive: Key) -> Float {
        (isDown(positive) ? 1 : 0) - (isDown(negative) ? 1 : 0)
    }

    /// Starts a frame: clears the previous frame's presses, releases, text, scroll and gamepad
    /// events. `Engine` calls it before polling the window; call it yourself (then events, then
    /// `endEvents()`) for an `Input` no window drives, such as the editor's play-mode input.
    public func beginFrame() {
        cursor = .arrow
        keysPressed.removeAll(keepingCapacity: true)
        keysReleased.removeAll(keepingCapacity: true)
        textEvents.removeAll(keepingCapacity: true)
        keyPresses.removeAll(keepingCapacity: true)
        scrollDelta = .zero
        buttonsPressed.removeAll(keepingCapacity: true)
        buttonsReleased.removeAll(keepingCapacity: true)
        gamepadEvents.removeAll(keepingCapacity: true)
        for pad in gamepads { pad.beginFrame() }
        touchState.beginFrame(now: touchClock())
        virtualControls.beginFrame()
    }

    /// Platforms report the state of every connected gamepad once per frame. Pads are matched by
    /// `id`: new ones connect, missing ones disconnect, the rest get their edges derived. Hosts
    /// that fill an `Input` of their own (the editor, for the game it plays) call it too, after
    /// `beginFrame()`.
    public func updateGamepads(_ snapshots: [GamepadSnapshot]) {
        for pad in gamepads where !snapshots.contains(where: { $0.id == pad.id }) {
            pad.disconnect()
            gamepadEvents.append(.disconnected(pad))
        }
        gamepads.removeAll { !$0.isConnected }
        for snapshot in snapshots {
            if let pad = gamepads.first(where: { $0.id == snapshot.id }) {
                pad.apply(snapshot)
            } else {
                let pad = Gamepad(id: snapshot.id, name: snapshot.name)
                pad.apply(snapshot)
                gamepads.append(pad)
                gamepadEvents.append(.connected(pad))
            }
        }
    }

    /// Ends a frame's events: derives `mouseDelta` (see `beginFrame()`).
    public func endEvents() {
        if let injectedPointer { mousePosition = injectedPointer }
        mouseDelta = motion.endFrame(position: mousePosition, captured: capture.isActive)
        let claimed = touchState.claimed
        gestureRecognizer.update(touches: claimed.isEmpty ? touchState.touches : touchState.touches.filter { !claimed.contains($0.id) },
                                 now: touchClock())
    }

    /// Platforms report the motion of every mouse-move event, in points (used while captured).
    package func addMouseMotion(_ delta: Vec2) {
        motion.addRaw(delta)
    }

    /// Platforms report whether the window has keyboard focus every frame.
    package func setWindowFocused(_ focused: Bool) {
        capture.setFocused(focused)
    }

    /// Whether Esc going down should only end the capture (and be swallowed until released).
    private func swallowsEscape(_ key: Key) -> Bool {
        guard key == .escape else { return false }
        if escapeSwallowed { return true }
        guard escapeReleasesCapture, capture.escapePressed() else { return false }
        escapeSwallowed = true
        return true
    }

    package func setKey(_ key: Key, down: Bool) {
        if key == .escape && !down { escapeSwallowed = false }
        if down {
            if swallowsEscape(key) { return }
            if isTextInputActive && !key.isModifier { return }  // owned by text input (see startTextInput)
            if keysDown.insert(key).inserted { keysPressed.insert(key) }
        } else if !injectedKeys.contains(key), keysDown.remove(key) != nil {
            keysReleased.insert(key)
        }
    }

    package func addScroll(_ delta: Vec2) {
        scrollDelta += delta
    }

    /// Platforms call this for every key down and auto-repeat (see `keyPresses`).
    package func recordKeyPress(_ key: Key, modifiers: KeyModifiers, isRepeat: Bool) {
        guard !key.isModifier, !swallowsEscape(key) else { return }
        keyPresses.append(KeyEvent(key: key, modifiers: modifiers, isRepeat: isRepeat))
    }

    package func setButton(_ button: MouseButton, down: Bool) {
        if down {
            if buttonsDown.insert(button).inserted { buttonsPressed.insert(button) }
        } else if !injectedButtons.contains(button), buttonsDown.remove(button) != nil {
            buttonsReleased.insert(button)
        }
    }

    package func releaseAll() {
        for key in keysDown { setKey(key, down: false) }
        for button in buttonsDown { setButton(button, down: false) }
    }
}
