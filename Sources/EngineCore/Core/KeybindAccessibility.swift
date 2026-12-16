#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Input accessibility (Roadmap 5C): hold-or-toggle actions, adjustable timing and one-handed
// layouts. All of it is part of the keymap, so the player's choices are saved with their
// keybind overrides (`KeybindStore`) and a game update's new defaults still reach the rest.
//
// - Hold or toggle: an action with a `pressMode` lets the player choose. In toggle mode one press
//   turns it on (`isDown` stays true) and the next turns it off: sprint, crouch, aim, mouse look
//   without holding a key. Actions without one always follow the key.
// - Timing (`KeybindTiming`): how long a press must be held to count as a long press
//   (`Keybinds.wasHeld`), the window for a double tap (`wasDoubleTapped`), key repeat in menus
//   (`wasRepeated`), and a factor game code can stretch its own timed prompts by.
// - One-handed layouts (`KeybindLayout`): every binding moved to one side of the keyboard (or
//   gamepad), keys of the other side mirrored onto this one with a modifier held, the way
//   half-QWERTY typing works: P becomes Alt+Q, 7 becomes Alt+4, and so on.

/// Whether a player holds an action's input or presses it once to turn it on and again to turn it off.
public enum KeybindPressMode: String, Hashable, Sendable, Codable, CaseIterable {
    case hold, toggle

    public var displayName: String { self == .hold ? "Hold" : "Toggle" }
}

/// Timing the player can adjust (seconds).
public struct KeybindTiming: Hashable, Sendable, Codable {
    /// A press held this long is a long press (`Keybinds.wasHeld`). 0.15…3.
    public var holdTime: Double
    /// Two presses this close are a double tap (`Keybinds.wasDoubleTapped`). 0.1…1.5.
    public var doubleTapTime: Double
    /// Held this long, a press starts repeating (`Keybinds.wasRepeated`). 0.1…2.
    public var repeatDelay: Double
    /// Then it repeats this often. 0.02…1.
    public var repeatInterval: Double
    /// Stretches the game's own timed prompts (quick-time events, "hold to confirm"): game code
    /// multiplies its windows by it. 1…4.
    public var reactionScale: Double

    public init(holdTime: Double = 0.5, doubleTapTime: Double = 0.3, repeatDelay: Double = 0.45, repeatInterval: Double = 0.1,
                reactionScale: Double = 1) {
        self.holdTime = holdTime
        self.doubleTapTime = doubleTapTime
        self.repeatDelay = repeatDelay
        self.repeatInterval = repeatInterval
        self.reactionScale = reactionScale
    }

    public static let standard = KeybindTiming()

    /// Every value moved into its range.
    public var clamped: KeybindTiming {
        KeybindTiming(holdTime: min(max(holdTime, 0.15), 3), doubleTapTime: min(max(doubleTapTime, 0.1), 1.5),
                      repeatDelay: min(max(repeatDelay, 0.1), 2), repeatInterval: min(max(repeatInterval, 0.02), 1),
                      reactionScale: min(max(reactionScale, 1), 4))
    }

    private enum CodingKeys: String, CodingKey { case holdTime, doubleTapTime, repeatDelay, repeatInterval, reactionScale }

    /// Missing keys take their defaults.
    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = KeybindTiming()
        holdTime = try c.decodeIfPresent(Double.self, forKey: .holdTime) ?? d.holdTime
        doubleTapTime = try c.decodeIfPresent(Double.self, forKey: .doubleTapTime) ?? d.doubleTapTime
        repeatDelay = try c.decodeIfPresent(Double.self, forKey: .repeatDelay) ?? d.repeatDelay
        repeatInterval = try c.decodeIfPresent(Double.self, forKey: .repeatInterval) ?? d.repeatInterval
        reactionScale = try c.decodeIfPresent(Double.self, forKey: .reactionScale) ?? d.reactionScale
    }
}

/// Where a keymap's bindings sit: the project's own (`standard`), or moved to one hand.
public enum KeybindLayout: String, Hashable, Sendable, Codable, CaseIterable {
    case standard
    /// Keyboard: the left half (Esc…T, A…G, Z…B, Space, the left modifiers); keys of the right
    /// half mirrored onto it with Alt held. Mouse bindings stay (for a mouse in the same hand
    /// between presses, or none). Gamepad: the left stick, D-pad, LB, LT and View; right-side
    /// buttons mirrored onto them with LT held.
    case oneHandedLeft
    /// Keyboard: the right half and the arrows; keys of the left half mirrored onto it with Ctrl
    /// held (the right Ctrl, next to the arrows). Gamepad: the face buttons, right stick, RB, RT
    /// and Menu; left-side inputs mirrored onto them with RT held.
    case oneHandedRight

    public var displayName: String {
        switch self {
        case .standard: "Standard"
        case .oneHandedLeft: "One-handed (left)"
        case .oneHandedRight: "One-handed (right)"
        }
    }

    // MARK: Mirroring

    /// The keyboard keys mirrored across its middle (half-QWERTY), both ways.
    static let keyMirror: [Key: Key] = {
        let pairs: [(Key, Key)] = [
            (.grave, .minus), (.num1, .num0), (.num2, .num9), (.num3, .num8), (.num4, .num7), (.num5, .num6),
            (.q, .p), (.w, .o), (.e, .i), (.r, .u), (.t, .y),
            (.a, .semicolon), (.s, .l), (.d, .k), (.f, .j), (.g, .h),
            (.z, .slash), (.x, .period), (.c, .comma), (.v, .m), (.b, .n),
            (.tab, .backslash), (.escape, .backspace), (.f1, .f12), (.f2, .f11), (.f3, .f10), (.f4, .f9), (.f5, .f8), (.f6, .f7),
        ]
        var map: [Key: Key] = [:]
        for (left, right) in pairs {
            map[left] = right
            map[right] = left
        }
        return map
    }()

    /// Keys of the left half of the keyboard (with the left modifiers and Space).
    static let leftKeys: Set<Key> = [
        .grave, .num1, .num2, .num3, .num4, .num5, .q, .w, .e, .r, .t, .a, .s, .d, .f, .g, .z, .x, .c, .v, .b,
        .tab, .escape, .f1, .f2, .f3, .f4, .f5, .f6, .space, .leftShift, .leftControl, .leftAlt, .leftSuper,
    ]

    /// Keys the right hand reaches: the right half, the arrows, the navigation block and the numpad.
    static func isRightKey(_ key: Key) -> Bool { !leftKeys.contains(key) }

    /// Gamepad inputs mirrored left ↔ right.
    static let padMirror: [GamepadButton: GamepadButton] = [
        .dpadDown: .south, .south: .dpadDown, .dpadRight: .east, .east: .dpadRight, .dpadLeft: .west, .west: .dpadLeft,
        .dpadUp: .north, .north: .dpadUp, .leftShoulder: .rightShoulder, .rightShoulder: .leftShoulder,
        .leftStickClick: .rightStickClick, .rightStickClick: .leftStickClick, .back: .start, .start: .back,
    ]

    static let leftPad: Set<GamepadButton> = [.dpadDown, .dpadRight, .dpadLeft, .dpadUp, .leftShoulder, .leftStickClick, .back]

    static func padAxisMirror(_ axis: GamepadAxis) -> GamepadAxis {
        switch axis {
        case .leftStickX: .rightStickX
        case .leftStickY: .rightStickY
        case .rightStickX: .leftStickX
        case .rightStickY: .leftStickY
        case .leftTrigger: .rightTrigger
        case .rightTrigger: .leftTrigger
        }
    }

    static func isLeftAxis(_ axis: GamepadAxis) -> Bool { axis == .leftStickX || axis == .leftStickY || axis == .leftTrigger }

    /// Whether `source` is on the far side for this layout (and must move).
    func isFar(_ source: InputSource) -> Bool {
        switch (self, source) {
        case (.standard, _): false
        case (_, .mouseButton), (_, .touch), (_, .virtualButton): false
        case (.oneHandedLeft, .key(let key)): Self.isRightKey(key)
        case (.oneHandedRight, .key(let key)): !Self.isRightKey(key) && key != .space
        case (.oneHandedLeft, .gamepadButton(let button)): !Self.leftPad.contains(button) && button != .guide
        case (.oneHandedRight, .gamepadButton(let button)): Self.leftPad.contains(button)
        case (.oneHandedLeft, .gamepadAxis(let axis, _)): !Self.isLeftAxis(axis)
        case (.oneHandedRight, .gamepadAxis(let axis, _)): Self.isLeftAxis(axis)
        }
    }

    /// `source` moved to this side (itself when it is already there).
    func near(_ source: InputSource) -> InputSource {
        guard isFar(source) else { return source }
        switch source {
        case .key(let key):
            if let mirrored = Self.keyMirror[key] { return .key(mirrored) }
            // Keys without a twin: the arrows and navigation keys go to WASD-side keys for the left
            // hand; the left modifiers to their right twins.
            switch key {
            case .up: return .key(.e)
            case .down: return .key(.d)
            case .left: return .key(.s)
            case .right: return .key(.f)
            case .leftShift: return .key(.rightShift)
            case .leftControl: return .key(.rightControl)
            case .leftAlt: return .key(.rightAlt)
            case .leftSuper: return .key(.rightSuper)
            case .rightShift: return .key(.leftShift)
            case .rightControl: return .key(.leftControl)
            case .rightAlt: return .key(.leftAlt)
            case .rightSuper: return .key(.leftSuper)
            default: return .key(self == .oneHandedLeft ? .g : .h)
            }
        case .gamepadButton(let button): return .gamepadButton(Self.padMirror[button] ?? button)
        case .gamepadAxis(let axis, let side): return .gamepadAxis(Self.padAxisMirror(axis), side)
        case .mouseButton, .touch, .virtualButton: return source
        }
    }

    /// Modifiers or held parts that set a mirrored binding apart, best first.
    func mirrorMarks(gamepad: Bool) -> [(modifiers: KeyModifiers, held: [InputSource])] {
        switch (self, gamepad) {
        case (.standard, _): []
        case (.oneHandedLeft, false): [([.alt], []), ([.alt, .shift], []), ([.alt, .control], [])]
        case (.oneHandedRight, false): [([.control], []), ([.control, .shift], []), ([.control, .alt], [])]
        case (.oneHandedLeft, true): [([], [.gamepadAxis(.leftTrigger, .positive)]), ([], [.gamepadButton(.leftStickClick)])]
        case (.oneHandedRight, true): [([], [.gamepadAxis(.rightTrigger, .positive)]), ([], [.gamepadButton(.rightStickClick)])]
        }
    }
}

extension KeybindMap {
    /// This map with its bindings moved for `layout` (`standard`: unchanged). A binding already
    /// on the near side stays; one with a far-side part gets the mirrored part, plus the
    /// layout's mark (Alt / Ctrl held, or LT / RT on a pad) when the plain mirror is taken in
    /// that context. A binding that can't be placed without a conflict stays as it was. The
    /// result's `layout` is set, so the player's overrides remember it.
    public func arranged(for layout: KeybindLayout) -> KeybindMap {
        var map = self
        map.layout = layout
        guard layout != .standard else { return map }
        // Bindings already on the near side stay where they are; then every far one is placed, in
        // action order (earlier actions get the simpler bindings), around them.
        let original = map.actions
        for (index, action) in original.enumerated() {
            for slot in KeybindSlot.allCases {
                if let keybind = action[slot], keybind.parts.contains(where: layout.isFar) { map.actions[index][slot] = nil }
            }
        }
        for (index, action) in original.enumerated() {
            for slot in KeybindSlot.allCases {
                guard let keybind = action[slot], keybind.parts.contains(where: layout.isFar) else { continue }
                map.actions[index][slot] = layout.place(keybind, gamepad: slot.isGamepad, context: action.context, in: map) ?? keybind
            }
        }
        return map
    }
}

extension KeybindLayout {
    /// Where `keybind` goes in `map` (whose bindings so far are placed), or nil when every choice conflicts.
    func place(_ keybind: Keybind, gamepad: Bool, context: String, in map: KeybindMap) -> Keybind? {
        let sources = keybind.parts
        guard sources.contains(where: isFar) else { return keybind }
        guard case .source(let trigger) = keybind.trigger else {
            // The wheel stays where it is; only its held parts move.
            let held = keybind.held.map(near)
            let moved = Keybind(keybind.trigger, modifiers: keybind.modifiers, held: held)
            return map.refs(boundTo: moved, in: context).isEmpty ? moved : nil
        }
        let nearTrigger = near(trigger)
        let nearHeld = keybind.held.map(near)
        var candidates = [Keybind(.source(nearTrigger), modifiers: keybind.modifiers, held: nearHeld)]
        for mark in mirrorMarks(gamepad: gamepad) {
            let held = nearHeld + mark.held.filter { !nearHeld.contains($0) && $0 != nearTrigger }
            candidates.append(Keybind(.source(nearTrigger), modifiers: keybind.modifiers.union(mark.modifiers), held: held))
        }
        return candidates.first { map.refs(boundTo: $0, in: context).isEmpty }
    }
}
