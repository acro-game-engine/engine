#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Keybinds (ACRO_NEEDS 29): named actions with a primary and a secondary keyboard / mouse
// binding and two gamepad bindings each, in contexts (gameplay, menus, vehicle) and categories
// (movement, targeting, action bars…), with conflict detection, per-player overrides over the
// project's defaults and a runtime rebinding API. `InputActions` (InputActions.swift) stays the
// simple analog action map (sticks, vectors); this is the MMO-style keymap players edit.
//
// ```swift
// let keybinds = Keybinds(defaults: .mmo)            // or the project's .input asset
// keybinds.update(engine.input, dt: dt)               // once per frame
// if keybinds.wasPressed("jump") { … }
// keybinds.listen("jump", slot: .primary) { result in … }   // rebind: next key, Esc cancels
// keybinds.label("actionBar1.slot1")                  // "1"; "S1" for Shift+1
// ```
//
// A binding is written as text: modifiers, then any held parts of a chord, then the trigger,
// joined with "+": "key.w", "shift+key.num1", "ctrl+alt+key.f", "mouse.left+mouse.right",
// "pad.leftShoulder+pad.west", "shift+wheel.down", "axis.leftStickY+". Modifiers are
// shift, ctrl, alt and cmd (Command on macOS, the Windows / Super key elsewhere).

/// A mouse wheel direction a binding fires on (each frame the wheel moves that way).
public enum WheelDirection: String, Hashable, Sendable, CaseIterable, Codable {
    case up, down, left, right
}

/// The input that fires a binding: a key, a mouse button, a gamepad button or axis direction
/// (`InputSource`), or the mouse wheel.
public enum KeybindInput: Hashable, Sendable {
    case source(InputSource)
    case wheel(WheelDirection)

    public static func key(_ key: Key) -> KeybindInput { .source(.key(key)) }
    public static func mouse(_ button: MouseButton) -> KeybindInput { .source(.mouseButton(button)) }
    public static func pad(_ button: GamepadButton) -> KeybindInput { .source(.gamepadButton(button)) }
    public static func axis(_ axis: GamepadAxis, _ side: AxisSide) -> KeybindInput { .source(.gamepadAxis(axis, side)) }

    /// A gamepad button or axis.
    public var isGamepad: Bool {
        guard case .source(let source) = self else { return false }
        return source.isGamepad
    }

    var encoded: String {
        switch self {
        case .source(let source): source.encoded
        case .wheel(let direction): "wheel.\(direction.rawValue)"
        }
    }

    static func parse(_ text: String) -> KeybindInput? {
        if text.hasPrefix("wheel.") { return WheelDirection(rawValue: String(text.dropFirst(6))).map { .wheel($0) } }
        return InputSource.parse(text).map { .source($0) }
    }
}

extension InputSource {
    /// A gamepad button or axis.
    public var isGamepad: Bool {
        switch self {
        case .gamepadButton, .gamepadAxis: true
        case .key, .mouseButton, .touch, .virtualButton: false
        }
    }

    /// The modifier a modifier key stands for (Shift for either Shift key), else none.
    var ownModifier: KeyModifiers {
        guard case .key(let key) = self else { return [] }
        switch key {
        case .leftShift, .rightShift: return .shift
        case .leftControl, .rightControl: return .control
        case .leftAlt, .rightAlt: return .alt
        case .leftSuper, .rightSuper: return .command
        default: return []
        }
    }
}

/// One binding: a trigger, the modifier keys held with it and, for a chord, other keys or
/// buttons held with it ("mouse.left+mouse.right", "pad.leftShoulder+pad.west"). Written and
/// read as text (see the notes at the top of Keybinds.swift).
public struct Keybind: Hashable, Sendable, Codable, CustomStringConvertible {
    /// Shift, Ctrl, Alt, Cmd held with it.
    public var modifiers: KeyModifiers
    /// The other parts of a chord, held with the trigger (sorted; no modifier keys).
    public private(set) var held: [InputSource]
    public var trigger: KeybindInput

    public init(_ trigger: KeybindInput, modifiers: KeyModifiers = [], held: [InputSource] = []) {
        self.modifiers = modifiers
        // A chord is the same whichever part goes down last (the runtime matches either order),
        // so its parts are kept in one order: shoulders and triggers, then mouse buttons, then the rest.
        var parts = Array(Set(held.filter { .source($0) != trigger }))
        guard case .source(let source) = trigger, !parts.isEmpty else {
            self.trigger = trigger
            self.held = parts.sorted { Self.chordOrder($0, $1) }
            return
        }
        parts.append(source)
        parts.sort { Self.chordOrder($0, $1) }
        self.trigger = .source(parts.removeLast())
        self.held = parts
    }

    /// Chord parts in display order: pad shoulders and triggers first (they are held), then
    /// mouse buttons, then everything else; by name within each group.
    static func chordOrder(_ a: InputSource, _ b: InputSource) -> Bool {
        func rank(_ source: InputSource) -> Int {
            switch source {
            case .gamepadButton(.leftShoulder), .gamepadButton(.rightShoulder), .gamepadAxis(.leftTrigger, _), .gamepadAxis(.rightTrigger, _): 0
            case .mouseButton: 1
            default: 2
            }
        }
        let (ra, rb) = (rank(a), rank(b))
        return ra != rb ? ra < rb : a.encoded < b.encoded
    }

    public static func key(_ key: Key, _ modifiers: KeyModifiers = []) -> Keybind { Keybind(.key(key), modifiers: modifiers) }
    public static func mouse(_ button: MouseButton, _ modifiers: KeyModifiers = []) -> Keybind { Keybind(.mouse(button), modifiers: modifiers) }
    public static func wheel(_ direction: WheelDirection, _ modifiers: KeyModifiers = []) -> Keybind { Keybind(.wheel(direction), modifiers: modifiers) }
    public static func pad(_ button: GamepadButton, held: [GamepadButton] = []) -> Keybind {
        Keybind(.pad(button), held: held.map { .gamepadButton($0) })
    }
    public static func axis(_ axis: GamepadAxis, _ side: AxisSide) -> Keybind { Keybind(.axis(axis, side)) }

    /// Parses binding text ("shift+key.num1"); nil when it isn't one.
    public init?(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return nil }
        // "+" joins the parts, and also ends an axis's positive side ("axis.leftTrigger+"): an
        // empty part right after an axis part is that "+".
        var parts: [String] = []
        for piece in trimmed.split(separator: "+", omittingEmptySubsequences: false).map({ String($0).trimmingCharacters(in: .whitespaces) }) {
            if piece.isEmpty, let last = parts.last, last.hasPrefix("axis."), !last.hasSuffix("+") {
                parts[parts.count - 1] = last + "+"
            } else if !piece.isEmpty {
                parts.append(piece)
            } else {
                return nil
            }
        }
        guard let last = parts.popLast(), let trigger = KeybindInput.parse(last) else { return nil }
        var modifiers: KeyModifiers = []
        var held: [InputSource] = []
        for part in parts {
            if let modifier = Self.modifierNames[part.lowercased()] {
                modifiers.insert(modifier)
            } else if case .source(let source)? = KeybindInput.parse(part) {
                held.append(source)
            } else {
                return nil
            }
        }
        self.init(trigger, modifiers: modifiers, held: held)
    }

    static let modifierNames: [String: KeyModifiers] = [
        "shift": .shift, "ctrl": .control, "control": .control, "alt": .alt, "option": .alt, "cmd": .command, "command": .command,
        "super": .command, "meta": .command, "win": .command,
    ]
    /// Modifiers in the order they are written and shown.
    static let modifierOrder: [(KeyModifiers, String)] = [(.control, "ctrl"), (.alt, "alt"), (.shift, "shift"), (.command, "cmd")]

    /// The binding as text ("ctrl+shift+key.num1").
    public var text: String {
        var parts = Self.modifierOrder.filter { modifiers.contains($0.0) }.map(\.1)
        parts += held.map(\.encoded)
        parts.append(trigger.encoded)
        return parts.joined(separator: "+")
    }

    public var description: String { text }

    /// Every input that must be down for it (the trigger and the held parts; not the modifiers).
    public var parts: [InputSource] {
        var all = held
        if case .source(let source) = trigger { all.append(source) }
        return all
    }

    /// A gamepad binding (its trigger is a pad button or axis).
    public var isGamepad: Bool { trigger.isGamepad }

    public init(from decoder: Decoder) throws {
        let text = try decoder.singleValueContainer().decode(String.self)
        guard let keybind = Keybind(text) else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "Not a keybind: \"\(text)\""))
        }
        self = keybind
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(text)
    }

    public static func == (a: Keybind, b: Keybind) -> Bool {
        a.modifiers == b.modifiers && a.trigger == b.trigger && a.held == b.held
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(modifiers.rawValue)
        hasher.combine(trigger)
        hasher.combine(held)
    }
}

/// Which of an action's four bindings: two for keyboard and mouse, two for gamepads.
public enum KeybindSlot: String, Hashable, Sendable, CaseIterable, Codable {
    case primary, secondary, gamepad, gamepadSecondary

    /// A gamepad slot.
    public var isGamepad: Bool { self == .gamepad || self == .gamepadSecondary }
    /// The keyboard and mouse slots, or the gamepad ones.
    public static func slots(gamepad: Bool) -> [KeybindSlot] { gamepad ? [.gamepad, .gamepadSecondary] : [.primary, .secondary] }

    public var title: String {
        switch self {
        case .primary: "Primary"
        case .secondary: "Secondary"
        case .gamepad: "Gamepad"
        case .gamepadSecondary: "Gamepad (alt)"
        }
    }
}

/// A bindable action: what the player presses for it, in which context, listed under which category.
public struct KeybindAction: Hashable, Sendable, Codable {
    /// What game code asks for ("jump", "actionBar1.slot1").
    public var id: String
    /// What the settings screen shows ("Jump", "Action Button 1").
    public var name: String
    /// The category it is listed under (an id of `KeybindMap.categories`).
    public var category: String
    /// The context it is active in (an id of `KeybindMap.contexts`; default "gameplay").
    public var context: String
    public var primary: Keybind?
    public var secondary: Keybind?
    public var gamepad: Keybind?
    public var gamepadSecondary: Keybind?
    /// Search words beyond the name (the settings screen's search).
    public var keywords: String
    /// Whether the player can choose to hold the input or press it once to toggle the action
    /// (`KeybindPressMode`; Roadmap 5C), and which it is: nil for actions that always follow
    /// the input (jump, casting), `.hold` or `.toggle` for those the accessibility screen lists
    /// (sprint, crouch, aim, mouse look).
    public var pressMode: KeybindPressMode?

    public init(_ id: String, _ name: String, category: String, context: String = KeybindContext.gameplay,
                primary: Keybind? = nil, secondary: Keybind? = nil, gamepad: Keybind? = nil, gamepadSecondary: Keybind? = nil,
                keywords: String = "", pressMode: KeybindPressMode? = nil) {
        self.pressMode = pressMode
        self.id = id
        self.name = name
        self.category = category
        self.context = context
        self.primary = primary
        self.secondary = secondary
        self.gamepad = gamepad
        self.gamepadSecondary = gamepadSecondary
        self.keywords = keywords
    }

    public subscript(slot: KeybindSlot) -> Keybind? {
        get {
            switch slot {
            case .primary: primary
            case .secondary: secondary
            case .gamepad: gamepad
            case .gamepadSecondary: gamepadSecondary
            }
        }
        set {
            switch slot {
            case .primary: primary = newValue
            case .secondary: secondary = newValue
            case .gamepad: gamepad = newValue
            case .gamepadSecondary: gamepadSecondary = newValue
            }
        }
    }

    private enum CodingKeys: String, CodingKey {
        case id, name, category, context, primary, secondary, gamepad, gamepadSecondary, keywords, pressMode
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? id
        category = try c.decodeIfPresent(String.self, forKey: .category) ?? ""
        context = try c.decodeIfPresent(String.self, forKey: .context) ?? KeybindContext.gameplay
        keywords = try c.decodeIfPresent(String.self, forKey: .keywords) ?? ""
        pressMode = try c.decodeIfPresent(KeybindPressMode.self, forKey: .pressMode)
        // "" is unbound, like a missing key.
        func bind(_ key: CodingKeys) throws -> Keybind? {
            guard let text = try c.decodeIfPresent(String.self, forKey: key), !text.isEmpty else { return nil }
            guard let keybind = Keybind(text) else {
                throw DecodingError.dataCorruptedError(forKey: key, in: c, debugDescription: "Not a keybind: \"\(text)\"")
            }
            return keybind
        }
        primary = try bind(.primary)
        secondary = try bind(.secondary)
        gamepad = try bind(.gamepad)
        gamepadSecondary = try bind(.gamepadSecondary)
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        try c.encode(name, forKey: .name)
        if !category.isEmpty { try c.encode(category, forKey: .category) }
        if context != KeybindContext.gameplay { try c.encode(context, forKey: .context) }
        try c.encodeIfPresent(primary, forKey: .primary)
        try c.encodeIfPresent(secondary, forKey: .secondary)
        try c.encodeIfPresent(gamepad, forKey: .gamepad)
        try c.encodeIfPresent(gamepadSecondary, forKey: .gamepadSecondary)
        if !keywords.isEmpty { try c.encode(keywords, forKey: .keywords) }
        try c.encodeIfPresent(pressMode, forKey: .pressMode)
    }
}

/// A set of bindings that is on or off as a whole: gameplay, menus, a vehicle or mount.
/// Active contexts are a stack (`Keybinds.activeContexts`): a higher one's binding wins over a
/// lower one's for the same input, and an `exclusive` one (a menu) turns those below it off.
public struct KeybindContext: Hashable, Sendable, Codable {
    public static let gameplay = "gameplay"
    public static let ui = "ui"
    public static let vehicle = "vehicle"

    public var id: String
    public var name: String
    /// While active, contexts below it get no input.
    public var exclusive: Bool

    public init(_ id: String, _ name: String, exclusive: Bool = false) {
        self.id = id
        self.name = name
        self.exclusive = exclusive
    }

    private enum CodingKeys: String, CodingKey { case id, name, exclusive }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? id
        exclusive = try c.decodeIfPresent(Bool.self, forKey: .exclusive) ?? false
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        try c.encode(name, forKey: .name)
        if exclusive { try c.encode(exclusive, forKey: .exclusive) }
    }
}

/// A heading of the keybind screen (Movement, Targeting, Action Bar 1…).
public struct KeybindCategory: Hashable, Sendable, Codable {
    public var id: String
    public var name: String

    public init(_ id: String, _ name: String) {
        self.id = id
        self.name = name
    }
}

/// One binding of one action.
public struct KeybindRef: Hashable, Sendable, Codable, CustomStringConvertible {
    public var action: String
    public var slot: KeybindSlot

    public init(_ action: String, _ slot: KeybindSlot) {
        self.action = action
        self.slot = slot
    }

    public var description: String { "\(action).\(slot.rawValue)" }
}

/// Bindings that are the same input in the same context.
public struct KeybindConflict: Hashable, Sendable, Codable {
    public var keybind: Keybind
    public var context: String
    public var refs: [KeybindRef]
}

/// What `assign` does with other bindings of the same input.
public enum KeybindConflictResolution: String, Hashable, Sendable, Codable, CaseIterable {
    /// The others lose it (they become unbound).
    case unbindOther
    /// The first other one gets what this slot had; any further ones lose it.
    case swap
    /// Both keep it (both fire).
    case keepBoth
    /// Nothing changes.
    case cancel
}

/// A binding that changed.
public struct KeybindChange: Hashable, Sendable, Codable {
    public var ref: KeybindRef
    public var old: Keybind?
    public var new: Keybind?
}

/// A keymap: contexts, categories and actions with their bindings. The project's `.input`
/// asset is one (the defaults); a player's map is the defaults with their overrides applied.
public struct KeybindMap: Hashable, Sendable, Codable {
    public static let format = "Acro.Input"

    public var contexts: [KeybindContext]
    public var categories: [KeybindCategory]
    public var actions: [KeybindAction]
    /// Clicking the ground walks there (off by default; the game's movement reads it).
    public var clickToMove: Bool
    /// Long-press, double-tap and repeat timing (KeybindAccessibility.swift).
    public var timing: KeybindTiming
    /// Where the bindings sit: as authored, or moved for one hand (`arranged(for:)`).
    public var layout: KeybindLayout

    public init(contexts: [KeybindContext] = KeybindMap.standardContexts, categories: [KeybindCategory] = [],
                actions: [KeybindAction] = [], clickToMove: Bool = false, timing: KeybindTiming = .standard,
                layout: KeybindLayout = .standard) {
        self.timing = timing
        self.layout = layout
        self.contexts = contexts
        self.categories = categories
        self.actions = actions
        self.clickToMove = clickToMove
    }

    /// Gameplay, menus (exclusive) and vehicle / mount.
    public static let standardContexts = [
        KeybindContext(KeybindContext.gameplay, "Gameplay"),
        KeybindContext(KeybindContext.ui, "Menus", exclusive: true),
        KeybindContext(KeybindContext.vehicle, "Vehicle / Mount"),
    ]

    private enum CodingKeys: String, CodingKey { case format, version, contexts, categories, actions, clickToMove, timing, layout }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        contexts = try c.decodeIfPresent([KeybindContext].self, forKey: .contexts) ?? Self.standardContexts
        categories = try c.decodeIfPresent([KeybindCategory].self, forKey: .categories) ?? []
        actions = try c.decodeIfPresent([KeybindAction].self, forKey: .actions) ?? []
        clickToMove = try c.decodeIfPresent(Bool.self, forKey: .clickToMove) ?? false
        timing = try c.decodeIfPresent(KeybindTiming.self, forKey: .timing) ?? .standard
        layout = try c.decodeIfPresent(KeybindLayout.self, forKey: .layout) ?? .standard
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(Self.format, forKey: .format)
        try c.encode(1, forKey: .version)
        try c.encode(contexts, forKey: .contexts)
        try c.encode(categories, forKey: .categories)
        try c.encode(actions, forKey: .actions)
        try c.encode(clickToMove, forKey: .clickToMove)
        if timing != .standard { try c.encode(timing, forKey: .timing) }
        if layout != .standard { try c.encode(layout, forKey: .layout) }
    }

    public init(json: Data) throws {
        self = try JSONDecoder().decode(KeybindMap.self, from: json)
    }

    /// Pretty-printed JSON with stable key order (the `.input` file).
    public func json() throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        return try encoder.encode(self)
    }

    // MARK: Lookup

    public func index(of id: String) -> Int? { actions.firstIndex { $0.id == id } }
    public func action(_ id: String) -> KeybindAction? { actions.first { $0.id == id } }
    public func binding(_ ref: KeybindRef) -> Keybind? { action(ref.action)?[ref.slot] }
    public func context(_ id: String) -> KeybindContext? { contexts.first { $0.id == id } }
    public func category(_ id: String) -> KeybindCategory? { categories.first { $0.id == id } }

    /// Every binding with its ref.
    public var allBindings: [(ref: KeybindRef, keybind: Keybind)] {
        actions.flatMap { action in KeybindSlot.allCases.compactMap { slot in action[slot].map { (KeybindRef(action.id, slot), $0) } } }
    }

    // MARK: Conflicts

    /// The other bindings of `keybind` in `context` (not `excluding`).
    public func refs(boundTo keybind: Keybind, in context: String, excluding: KeybindRef? = nil) -> [KeybindRef] {
        allBindings.filter { $0.keybind == keybind && $0.ref != excluding && action($0.ref.action)?.context == context }.map(\.ref)
    }

    /// Every input bound more than once in one context.
    public var conflicts: [KeybindConflict] {
        var groups: [String: KeybindConflict] = [:]
        var order: [String] = []
        for (ref, keybind) in allBindings {
            let context = action(ref.action)?.context ?? KeybindContext.gameplay
            let key = context + "|" + keybind.text
            if groups[key] == nil {
                groups[key] = KeybindConflict(keybind: keybind, context: context, refs: [])
                order.append(key)
            }
            groups[key]?.refs.append(ref)
        }
        return order.compactMap { groups[$0] }.filter { $0.refs.count > 1 }
    }

    // MARK: Changing

    /// Sets the binding at `ref` (nil unbinds it), dealing with other bindings of the same input
    /// in the same context by `resolution`. Returns every binding that changed (none for
    /// `.cancel` with a conflict, or an unknown action).
    @discardableResult
    public mutating func assign(_ keybind: Keybind?, to ref: KeybindRef, resolution: KeybindConflictResolution = .unbindOther)
        -> [KeybindChange] {
        guard let index = index(of: ref.action) else { return [] }
        let old = actions[index][ref.slot]
        if old == keybind { return [] }
        var changes: [KeybindChange] = []
        if let keybind {
            let others = refs(boundTo: keybind, in: actions[index].context, excluding: ref)
            if !others.isEmpty {
                switch resolution {
                case .cancel: return []
                case .keepBoth: break
                case .unbindOther, .swap:
                    for (k, other) in others.enumerated() {
                        let replacement = resolution == .swap && k == 0 ? old : nil
                        if let i = self.index(of: other.action) {
                            actions[i][other.slot] = replacement
                            changes.append(KeybindChange(ref: other, old: keybind, new: replacement))
                        }
                    }
                }
            }
        }
        actions[index][ref.slot] = keybind
        changes.insert(KeybindChange(ref: ref, old: old, new: keybind), at: 0)
        return changes
    }

    /// Puts one action's bindings (or every action's, with nil) back to `defaults`'. Resetting
    /// one action keeps its hold-or-toggle choice; resetting everything doesn't.
    public mutating func reset(_ actionID: String? = nil, to defaults: KeybindMap) {
        guard let actionID else {
            self = defaults
            return
        }
        guard let i = index(of: actionID), let original = defaults.action(actionID) else { return }
        for slot in KeybindSlot.allCases { actions[i][slot] = original[slot] }
    }

    /// The actions the player can switch between hold and toggle, in map order.
    public var holdOrToggleActions: [KeybindAction] { actions.filter { $0.pressMode != nil } }

    // MARK: Overrides

    /// The player's changes from `defaults`.
    public func overrides(from defaults: KeybindMap) -> KeybindOverrides {
        var overrides = KeybindOverrides()
        if clickToMove != defaults.clickToMove { overrides.clickToMove = clickToMove }
        if timing != defaults.timing { overrides.timing = timing }
        if layout != defaults.layout { overrides.layout = layout }
        for action in actions {
            let original = defaults.action(action.id)
            if let mode = action.pressMode, mode != original?.pressMode { overrides.pressModes[action.id] = mode }
            for slot in KeybindSlot.allCases where action[slot] != original?[slot] {
                overrides.bindings[action.id, default: [:]][slot.rawValue] = action[slot]?.text ?? ""
            }
        }
        return overrides
    }

    /// This map with `overrides` laid over it; overrides of actions or slots it doesn't have,
    /// and unreadable bindings, are skipped (a game update that removes an action).
    public func applying(_ overrides: KeybindOverrides) -> KeybindMap {
        var map = self
        if let clickToMove = overrides.clickToMove { map.clickToMove = clickToMove }
        if let timing = overrides.timing { map.timing = timing.clamped }
        if let layout = overrides.layout { map.layout = layout }
        // Only actions that offer a choice take the player's mode.
        for (id, mode) in overrides.pressModes {
            if let i = map.index(of: id), map.actions[i].pressMode != nil { map.actions[i].pressMode = mode }
        }
        for (id, slots) in overrides.bindings {
            guard let i = map.index(of: id) else { continue }
            for (slotName, text) in slots {
                guard let slot = KeybindSlot(rawValue: slotName) else { continue }
                if text.isEmpty {
                    map.actions[i][slot] = nil
                } else if let keybind = Keybind(text) {
                    map.actions[i][slot] = keybind
                }
            }
        }
        return map
    }

    // MARK: Checks

    /// Problems for the importer and tools: duplicate ids, unknown categories and contexts,
    /// conflicts, and (`web`) bindings a browser keeps for itself.
    public func issues(web: Bool = true) -> [String] {
        var issues: [String] = []
        var seen = Set<String>()
        for action in actions {
            if action.id.isEmpty { issues.append("an action has no id") }
            if !seen.insert(action.id).inserted { issues.append("duplicate action id '\(action.id)'") }
            if !action.category.isEmpty, category(action.category) == nil {
                issues.append("'\(action.id)': unknown category '\(action.category)'")
            }
            if context(action.context) == nil { issues.append("'\(action.id)': unknown context '\(action.context)'") }
            for slot in KeybindSlot.allCases {
                guard let keybind = action[slot] else { continue }
                if slot.isGamepad != keybind.isGamepad {
                    issues.append("'\(action.id)' \(slot.rawValue): \(keybind.text) is a \(keybind.isGamepad ? "gamepad" : "keyboard / mouse") binding")
                }
                if web, let reason = KeybindPlatform.browserReserved(keybind) {
                    issues.append("'\(action.id)' \(slot.rawValue): \(keybind.text) can't be bound in a browser (\(reason))")
                }
            }
        }
        for conflict in conflicts {
            issues.append("\(conflict.keybind.text) is bound to \(conflict.refs.map(\.description).joined(separator: " and ")) in '\(conflict.context)'")
        }
        return issues
    }
}

/// A player's changes to a keymap: action id → slot → binding text ("" unbinds). Saved per
/// player and device (`KeybindStore` in EngineScene); applied over the project's defaults, so a
/// game update's new defaults reach every binding the player didn't change.
public struct KeybindOverrides: Hashable, Sendable, Codable {
    public var bindings: [String: [String: String]]
    /// The player's click-to-move choice, when it differs from the defaults'.
    public var clickToMove: Bool?
    /// Hold or toggle, for actions whose mode the player changed.
    public var pressModes: [String: KeybindPressMode]
    /// The player's timing, when it differs from the defaults'.
    public var timing: KeybindTiming?
    /// The one-handed layout the player picked (its bindings are in `bindings`).
    public var layout: KeybindLayout?

    public init(bindings: [String: [String: String]] = [:], clickToMove: Bool? = nil, pressModes: [String: KeybindPressMode] = [:],
                timing: KeybindTiming? = nil, layout: KeybindLayout? = nil) {
        self.bindings = bindings
        self.clickToMove = clickToMove
        self.pressModes = pressModes
        self.timing = timing
        self.layout = layout
    }

    public var isEmpty: Bool { bindings.isEmpty && clickToMove == nil && pressModes.isEmpty && timing == nil && layout == nil }

    private enum CodingKeys: String, CodingKey { case bindings, clickToMove, pressModes, timing, layout }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        bindings = try c.decodeIfPresent([String: [String: String]].self, forKey: .bindings) ?? [:]
        clickToMove = try c.decodeIfPresent(Bool.self, forKey: .clickToMove)
        pressModes = try c.decodeIfPresent([String: KeybindPressMode].self, forKey: .pressModes) ?? [:]
        timing = try c.decodeIfPresent(KeybindTiming.self, forKey: .timing)
        layout = try c.decodeIfPresent(KeybindLayout.self, forKey: .layout)
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(bindings, forKey: .bindings)
        try c.encodeIfPresent(clickToMove, forKey: .clickToMove)
        if !pressModes.isEmpty { try c.encode(pressModes, forKey: .pressModes) }
        try c.encodeIfPresent(timing, forKey: .timing)
        try c.encodeIfPresent(layout, forKey: .layout)
    }
}

/// Platform limits on bindings.
public enum KeybindPlatform {
    /// Why a browser won't hand `keybind` to a web game (nil: it will). Browsers keep tab and
    /// window shortcuts (Ctrl/Cmd + W, T, N, Q, Tab, 1–9, Page Up / Down) for themselves and
    /// never send them to the page, nor F11 (full screen) and F12 (developer tools). Other
    /// Ctrl / Cmd shortcuts and F-keys the game binds reach it: the web player cancels the
    /// browser's default for them (see `claimed`).
    public static func browserReserved(_ keybind: Keybind) -> String? {
        guard case .source(.key(let key)) = keybind.trigger else { return nil }
        let m = keybind.modifiers
        let ctrlOrCmd = m.contains(.control) || m.contains(.command)
        if ctrlOrCmd {
            switch key {
            case .w: return "closes the tab"
            case .t: return "opens a tab"
            case .n: return "opens a window"
            case .q: return "quits the browser"
            case .tab: return "switches tabs"
            case .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9: return "switches tabs"
            case .pageUp, .pageDown: return "switches tabs"
            default: break
            }
        }
        if m.contains(.command) && (key == .h || key == .m) { return "hides or minimizes the browser (macOS)" }
        switch key {
        case .f11: return "full screen"
        case .f12: return "developer tools"
        default: return nil
        }
    }
}
