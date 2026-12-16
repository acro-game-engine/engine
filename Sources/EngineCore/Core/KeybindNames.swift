#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// The button names gamepads print, by family: Xbox (A B X Y, LB RB, LT RT), PlayStation
/// (Cross Circle Square Triangle, L1 R1, L2 R2) and Nintendo (B A Y X, L R, ZL ZR).
public enum KeybindGlyphStyle: String, Hashable, Sendable, CaseIterable, Codable {
    case xbox, playstation, nintendo

    /// The family a pad's name suggests ("DualSense Wireless Controller" → playstation).
    public static func guess(padName: String) -> KeybindGlyphStyle {
        let name = padName.lowercased()
        if ["dualsense", "dualshock", "playstation", "ps4", "ps5", "sony"].contains(where: name.contains) { return .playstation }
        if ["nintendo", "switch", "joy-con", "pro controller"].contains(where: name.contains) { return .nintendo }
        return .xbox
    }
}

/// How a binding is written for players: long ("Shift + 1", "Left Mouse + Right Mouse",
/// "LB + X") for the settings screen, short ("S1", "C-2", "A-F", "M4", "MwU", "LB+X") for
/// action bar corners. English by default; `strings`, then `Localization.current` (the game's
/// `.strings` tables), replace any name for another language. Keys are "key.space",
/// "mouse.left", "wheel.up", "pad.south.xbox" / "pad.south", "axis.leftTrigger+", "mod.shift",
/// and "short.…" for short forms, e.g. "short.mod.shift" = "U" in German.
public enum KeybindNames {
    /// Replacement names (see the type's notes). Set at startup; read on the main actor.
    nonisolated(unsafe) public static var strings: [String: String] = [:]

    private static func lookup(_ key: String, _ english: String) -> String {
        strings[key] ?? Localization.current.text(key) ?? english
    }

    // MARK: Whole bindings

    /// "Ctrl + Shift + 1", "Left Mouse + Right Mouse", "LB + X", "Mouse Wheel Up".
    public static func long(_ keybind: Keybind, style: KeybindGlyphStyle = .xbox) -> String {
        var parts = Keybind.modifierOrder.filter { keybind.modifiers.contains($0.0) }.map { modifierName($0.0) }
        parts += keybind.held.map { name(.source($0), style: style) }
        parts.append(name(keybind.trigger, style: style))
        return parts.joined(separator: " + ")
    }

    /// "1", "S1" (Shift+1), "C-2" (Ctrl+2), "A-F", "CS-3", "M4", "MwU", "LB+X", "RT". Shift
    /// alone is glued to the key (as action bars have always shown it); other modifiers get a dash.
    public static func short(_ keybind: Keybind, style: KeybindGlyphStyle = .xbox) -> String {
        let letters = Keybind.modifierOrder.filter { keybind.modifiers.contains($0.0) }.map { shortModifier($0.0) }.joined()
        var body = keybind.held.map { shortName(.source($0), style: style) }
        body.append(shortName(keybind.trigger, style: style))
        let key = body.joined(separator: "+")
        if letters.isEmpty { return key }
        return keybind.modifiers == .shift ? letters + key : letters + "-" + key
    }

    // MARK: Parts

    public static func modifierName(_ modifier: KeyModifiers) -> String {
        switch modifier {
        case .shift: lookup("mod.shift", "Shift")
        case .control: lookup("mod.ctrl", "Ctrl")
        case .alt: lookup("mod.alt", platformAlt)
        default: lookup("mod.cmd", platformCommand)
        }
    }

    static func shortModifier(_ modifier: KeyModifiers) -> String {
        switch modifier {
        case .shift: lookup("short.mod.shift", "S")
        case .control: lookup("short.mod.ctrl", "C")
        case .alt: lookup("short.mod.alt", "A")
        default: lookup("short.mod.cmd", "M")
        }
    }

    private static var platformAlt: String {
        #if os(macOS)
        "Option"
        #else
        "Alt"
        #endif
    }

    private static var platformCommand: String {
        #if os(macOS)
        "Cmd"
        #elseif os(Windows)
        "Win"
        #else
        "Super"
        #endif
    }

    /// The long name of one input ("Space", "Left Mouse", "Mouse Wheel Up", "A", "Left Stick Up").
    public static func name(_ input: KeybindInput, style: KeybindGlyphStyle = .xbox) -> String {
        switch input {
        case .wheel(let direction):
            return lookup("wheel.\(direction.rawValue)", "Mouse Wheel " + direction.rawValue.capitalized)
        case .source(let source):
            switch source {
            case .key(let key): return lookup("key.\(key.rawValue)", keyName(key))
            case .mouseButton(let button): return lookup("mouse.\(button.rawValue)", mouseName(button))
            case .gamepadButton(let button):
                return strings["pad.\(button.rawValue).\(style.rawValue)"] ?? lookup("pad.\(button.rawValue)", padName(button, style: style, short: false))
            case .gamepadAxis(let axis, let side):
                return lookup(source.encoded, axisName(axis, side, style: style, short: false))
            case .touch, .virtualButton:
                return lookup(source.encoded, source.displayName)
            }
        }
    }

    /// The short name of one input ("Spc", "M4", "MwU", "A", "LS↑").
    public static func shortName(_ input: KeybindInput, style: KeybindGlyphStyle = .xbox) -> String {
        switch input {
        case .wheel(let direction):
            let english = ["up": "MwU", "down": "MwD", "left": "MwL", "right": "MwR"][direction.rawValue] ?? "Mw"
            return lookup("short.wheel.\(direction.rawValue)", english)
        case .source(let source):
            switch source {
            case .key(let key): return lookup("short.key.\(key.rawValue)", shortKeyName(key))
            case .mouseButton(let button):
                let english = switch button {
                case .left: "LMB"
                case .right: "RMB"
                case .middle: "M3"
                case .back: "M4"
                case .forward: "M5"
                }
                return lookup("short.mouse.\(button.rawValue)", english)
            case .gamepadButton(let button):
                return strings["short.pad.\(button.rawValue).\(style.rawValue)"]
                    ?? lookup("short.pad.\(button.rawValue)", padName(button, style: style, short: true))
            case .gamepadAxis(let axis, let side):
                return lookup("short." + source.encoded, axisName(axis, side, style: style, short: true))
            case .touch, .virtualButton:
                return lookup("short." + source.encoded, source.displayName)
            }
        }
    }

    static func keyName(_ key: Key) -> String {
        switch key {
        case .a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y, .z: return key.rawValue.uppercased()
        case .num0, .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9: return String(key.rawValue.dropFirst(3))
        case .numpad0, .numpad1, .numpad2, .numpad3, .numpad4, .numpad5, .numpad6, .numpad7, .numpad8, .numpad9:
            return "Numpad " + String(key.rawValue.dropFirst(6))
        case .f1, .f2, .f3, .f4, .f5, .f6, .f7, .f8, .f9, .f10, .f11, .f12: return key.rawValue.uppercased()
        case .space: return "Space"
        case .enter: return "Enter"
        case .escape: return "Escape"
        case .tab: return "Tab"
        case .backspace: return "Backspace"
        case .grave: return "` (Backtick)"
        case .leftBracket: return "["
        case .rightBracket: return "]"
        case .comma: return ","
        case .minus: return "-"
        case .equal: return "="
        case .semicolon: return ";"
        case .apostrophe: return "'"
        case .backslash: return "\\"
        case .period: return "."
        case .slash: return "/"
        case .numpadDecimal: return "Numpad ."
        case .numpadAdd: return "Numpad +"
        case .numpadSubtract: return "Numpad -"
        case .numpadMultiply: return "Numpad *"
        case .numpadDivide: return "Numpad /"
        case .numpadEqual: return "Numpad ="
        case .delete: return "Delete"
        case .home: return "Home"
        case .end: return "End"
        case .pageUp: return "Page Up"
        case .pageDown: return "Page Down"
        case .left: return "Left Arrow"
        case .right: return "Right Arrow"
        case .up: return "Up Arrow"
        case .down: return "Down Arrow"
        case .leftShift: return "Left Shift"
        case .rightShift: return "Right Shift"
        case .leftControl: return "Left Ctrl"
        case .rightControl: return "Right Ctrl"
        case .leftAlt: return "Left " + platformAlt
        case .rightAlt: return "Right " + platformAlt
        case .leftSuper: return "Left " + platformCommand
        case .rightSuper: return "Right " + platformCommand
        }
    }

    static func shortKeyName(_ key: Key) -> String {
        switch key {
        case .numpad0, .numpad1, .numpad2, .numpad3, .numpad4, .numpad5, .numpad6, .numpad7, .numpad8, .numpad9:
            return "N" + String(key.rawValue.dropFirst(6))
        case .numpadDecimal: return "N."
        case .numpadAdd: return "N+"
        case .numpadSubtract: return "N-"
        case .numpadMultiply: return "N*"
        case .numpadDivide: return "N/"
        case .numpadEqual: return "N="
        case .space: return "Spc"
        case .enter: return "Ent"
        case .escape: return "Esc"
        case .tab: return "Tab"
        case .backspace: return "Bksp"
        case .delete: return "Del"
        case .home: return "Home"
        case .end: return "End"
        case .pageUp: return "PgUp"
        case .pageDown: return "PgDn"
        case .left: return "Left"
        case .right: return "Right"
        case .up: return "Up"
        case .down: return "Down"
        case .leftShift, .rightShift: return "Shift"
        case .leftControl, .rightControl: return "Ctrl"
        case .leftAlt, .rightAlt: return "Alt"
        case .leftSuper, .rightSuper: return "Cmd"
        case .grave: return "`"
        default: return keyName(key)
        }
    }

    static func mouseName(_ button: MouseButton) -> String {
        switch button {
        case .left: "Left Mouse"
        case .right: "Right Mouse"
        case .middle: "Middle Mouse"
        case .back: "Mouse Button 4"
        case .forward: "Mouse Button 5"
        }
    }

    static func padName(_ button: GamepadButton, style: KeybindGlyphStyle, short: Bool) -> String {
        switch (button, style) {
        case (.south, .xbox): return "A"
        case (.east, .xbox): return "B"
        case (.west, .xbox): return "X"
        case (.north, .xbox): return "Y"
        case (.south, .playstation): return short ? "Cross" : "Cross"
        case (.east, .playstation): return short ? "Circle" : "Circle"
        case (.west, .playstation): return short ? "Square" : "Square"
        case (.north, .playstation): return short ? "Tri" : "Triangle"
        // Nintendo prints the letters the other way round.
        case (.south, .nintendo): return "B"
        case (.east, .nintendo): return "A"
        case (.west, .nintendo): return "Y"
        case (.north, .nintendo): return "X"
        case (.leftShoulder, .xbox): return "LB"
        case (.rightShoulder, .xbox): return "RB"
        case (.leftShoulder, .playstation): return "L1"
        case (.rightShoulder, .playstation): return "R1"
        case (.leftShoulder, .nintendo): return "L"
        case (.rightShoulder, .nintendo): return "R"
        case (.leftStickClick, .playstation): return "L3"
        case (.rightStickClick, .playstation): return "R3"
        case (.leftStickClick, _): return short ? "LS" : "Left Stick"
        case (.rightStickClick, _): return short ? "RS" : "Right Stick"
        case (.dpadUp, _): return short ? "DUp" : "D-Pad Up"
        case (.dpadDown, _): return short ? "DDn" : "D-Pad Down"
        case (.dpadLeft, _): return short ? "DLt" : "D-Pad Left"
        case (.dpadRight, _): return short ? "DRt" : "D-Pad Right"
        case (.start, .xbox): return "Menu"
        case (.back, .xbox): return "View"
        case (.start, .playstation): return "Options"
        case (.back, .playstation): return short ? "Share" : "Create"
        case (.start, .nintendo): return "+"
        case (.back, .nintendo): return "-"
        case (.guide, _): return short ? "Home" : "Guide"
        }
    }

    static func axisName(_ axis: GamepadAxis, _ side: AxisSide, style: KeybindGlyphStyle, short: Bool) -> String {
        switch axis {
        case .leftTrigger: return style == .xbox ? "LT" : style == .playstation ? "L2" : "ZL"
        case .rightTrigger: return style == .xbox ? "RT" : style == .playstation ? "R2" : "ZR"
        case .leftStickX, .leftStickY, .rightStickX, .rightStickY:
            let stick = axis == .leftStickX || axis == .leftStickY ? (short ? "LS" : "Left Stick") : (short ? "RS" : "Right Stick")
            let vertical = axis == .leftStickY || axis == .rightStickY
            let direction: String = switch (vertical, side) {
            case (true, .positive): "Up"
            case (true, .negative): "Down"
            case (false, .positive): "Right"
            case (false, .negative): "Left"
            case (_, .full): vertical ? "Y" : "X"
            }
            return short ? stick + " " + String(direction.prefix(2)) : stick + " " + direction
        }
    }
}
