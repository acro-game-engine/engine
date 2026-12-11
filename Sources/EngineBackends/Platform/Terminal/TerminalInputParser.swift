import EngineCore

/// What a key report says happened: plain terminals only report presses (auto-repeat looks
/// like more presses); the kitty keyboard protocol reports repeats and releases too.
package enum TerminalKeyAction: Equatable, Sendable {
    case press, `repeat`, release
}

/// One decoded piece of terminal input (`TerminalInputParser`). Cells are 0-based.
package enum TerminalInputEvent: Equatable, Sendable {
    /// `text` is what the key types ("" for none, e.g. arrows or Ctrl+letter).
    case key(Key, modifiers: KeyModifiers, action: TerminalKeyAction, text: String)
    /// Typed text that maps to no `Key` (é, emoji).
    case text(String)
    case mouseButton(MouseButton, down: Bool, column: Int, row: Int)
    case mouseMove(column: Int, row: Int)
    /// In lines; up and right are positive, like `Input.scrollDelta`.
    case scroll(dx: Int, dy: Int)
    case focus(Bool)
    /// The reply to the kitty keyboard query: key releases will be reported.
    case kittyKeyboard
}

/// Turns the bytes a terminal sends into `TerminalInputEvent`s: plain bytes and UTF-8, legacy
/// escape sequences (xterm), the kitty keyboard protocol (`CSI … u`, with releases), SGR mouse
/// reports (`CSI < b;x;y M/m`) and focus reports (`CSI I` / `CSI O`).
package struct TerminalInputParser {
    private var pending: [UInt8] = []

    package init() {}

    /// Bytes are held back while a sequence is incomplete, a lone Esc included (it may be the
    /// start of one): call `flush` when no more input came, to read it as the Escape key.
    package mutating func feed(_ bytes: [UInt8]) -> [TerminalInputEvent] {
        pending += bytes
        var events: [TerminalInputEvent] = []
        var i = 0
        while i < pending.count {
            guard let used = decode(at: i, into: &events) else { break }
            i += used
        }
        pending.removeFirst(i)
        return events
    }

    /// Whatever is held back, as typed keys: a lone Esc is the Escape key.
    package mutating func flush() -> [TerminalInputEvent] {
        guard !pending.isEmpty else { return [] }
        var events: [TerminalInputEvent] = []
        if pending == [0x1B] {
            events.append(.key(.escape, modifiers: [], action: .press, text: ""))
        }
        // Anything else left is an unfinished sequence that will never finish: drop it.
        pending.removeAll()
        return events
    }

    package var hasPending: Bool { !pending.isEmpty }

    // MARK: - Decoding

    /// Decodes one item at `i`; returns the bytes used, or nil when it isn't complete yet.
    private func decode(at i: Int, into events: inout [TerminalInputEvent]) -> Int? {
        let byte = pending[i]
        guard byte == 0x1B else { return decodeChar(at: i, modifiers: [], into: &events) }
        guard i + 1 < pending.count else { return nil }
        switch pending[i + 1] {
        case UInt8(ascii: "["):
            return decodeCSI(at: i, into: &events)
        case UInt8(ascii: "O"):
            // SS3: F1–F4, and arrows / Home / End in application cursor mode.
            guard i + 2 < pending.count else { return nil }
            if let key = Self.finalKey(pending[i + 2]) {
                events.append(.key(key, modifiers: [], action: .press, text: ""))
            }
            return 3
        case 0x1B:
            events.append(.key(.escape, modifiers: [], action: .press, text: ""))
            return 1
        default:
            // Esc then a key: Alt+key.
            guard let used = decodeChar(at: i + 1, modifiers: .alt, into: &events) else { return nil }
            return 1 + used
        }
    }

    /// A plain byte or UTF-8 character at `i`.
    private func decodeChar(at i: Int, modifiers: KeyModifiers, into events: inout [TerminalInputEvent]) -> Int? {
        let byte = pending[i]
        if byte >= 0x80 {
            let length = byte >= 0xF0 ? 4 : byte >= 0xE0 ? 3 : byte >= 0xC0 ? 2 : 1
            guard i + length <= pending.count else { return nil }
            let text = String(decoding: pending[i..<(i + length)], as: UTF8.self)
            if !text.contains("\u{FFFD}") { events.append(.text(text)) }
            return length
        }
        if let (key, extra, text) = Self.legacyByte(byte) {
            let all = modifiers.union(extra)
            // Alt or Ctrl chords type nothing.
            let typed = all.isDisjoint(with: [.alt, .control]) ? text : ""
            events.append(.key(key, modifiers: all, action: .press, text: typed))
        }
        return 1
    }

    /// `ESC [` params intermediates final.
    private func decodeCSI(at i: Int, into events: inout [TerminalInputEvent]) -> Int? {
        var j = i + 2
        while j < pending.count, (0x20...0x3F).contains(pending[j]) { j += 1 }
        guard j < pending.count else { return nil }
        let final = pending[j]
        let params = String(decoding: pending[(i + 2)..<j], as: UTF8.self)
        let used = j - i + 1
        guard (0x40...0x7E).contains(final) else { return used }  // malformed: skip it

        if params.hasPrefix("<"), final == UInt8(ascii: "M") || final == UInt8(ascii: "m") {
            decodeMouse(String(params.dropFirst()), release: final == UInt8(ascii: "m"), into: &events)
            return used
        }
        if params.hasPrefix("?") {
            if final == UInt8(ascii: "u") { events.append(.kittyKeyboard) }
            return used  // other private replies (device attributes) are ignored
        }
        if params.isEmpty, final == UInt8(ascii: "I") { events.append(.focus(true)); return used }
        if params.isEmpty, final == UInt8(ascii: "O") { events.append(.focus(false)); return used }

        let fields = params.split(separator: ";", omittingEmptySubsequences: false).map {
            $0.split(separator: ":", omittingEmptySubsequences: false).map { Int($0) }
        }
        func field(_ f: Int, _ sub: Int = 0) -> Int? {
            guard f < fields.count, sub < fields[f].count else { return nil }
            return fields[f][sub]
        }
        let modifiers = Self.modifiers(field(1) ?? 1)
        let action = Self.action(field(1, 1) ?? 1)

        switch final {
        case UInt8(ascii: "u"):
            guard let code = field(0) else { return used }
            var text = ""
            if fields.count > 2 {
                for point in fields[2] { if let point, let scalar = Unicode.Scalar(point) { text.unicodeScalars.append(scalar) } }
            }
            if let key = Self.kittyKey(code) {
                if text.isEmpty, action != .release, modifiers.isDisjoint(with: [.alt, .control, .command]),
                   let scalar = Unicode.Scalar(code), Self.printable(code) {
                    // Without the "report text" flag: the key's own character, shifted.
                    let base = String(Character(scalar))
                    text = modifiers.contains(.shift) ? Self.shifted(base) : base
                }
                events.append(.key(key, modifiers: modifiers, action: action, text: text))
            } else if action != .release, !text.isEmpty {
                events.append(.text(text))
            } else if action != .release, let scalar = Unicode.Scalar(code), Self.printable(code) {
                events.append(.text(String(Character(scalar))))
            }
        case UInt8(ascii: "~"):
            if let key = field(0).flatMap(Self.tildeKey) {
                events.append(.key(key, modifiers: modifiers, action: action, text: ""))
            }
        case UInt8(ascii: "Z"):
            events.append(.key(.tab, modifiers: modifiers.union(.shift), action: action, text: ""))
        default:
            if let key = Self.finalKey(final) {
                events.append(.key(key, modifiers: modifiers, action: action, text: ""))
            }
        }
        return used
    }

    private func decodeMouse(_ params: String, release: Bool, into events: inout [TerminalInputEvent]) {
        let numbers = params.split(separator: ";").compactMap { Int($0) }
        guard numbers.count == 3 else { return }
        let code = numbers[0], column = numbers[1] - 1, row = numbers[2] - 1
        if code & 64 != 0 {
            switch code & 3 {
            case 0: events.append(.scroll(dx: 0, dy: 1))
            case 1: events.append(.scroll(dx: 0, dy: -1))
            case 2: events.append(.scroll(dx: -1, dy: 0))
            default: events.append(.scroll(dx: 1, dy: 0))
            }
            return
        }
        events.append(.mouseMove(column: column, row: row))
        if code & 32 != 0 { return }  // motion
        let button: MouseButton?
        if code & 128 != 0 {
            button = code & 3 == 0 ? .back : code & 3 == 1 ? .forward : nil
        } else {
            button = [MouseButton.left, .middle, .right, nil][code & 3]
        }
        if let button { events.append(.mouseButton(button, down: !release, column: column, row: row)) }
    }

    // MARK: - Tables

    /// xterm modifier parameter: 1 + bits (shift 1, alt 2, ctrl 4, super 8, meta 32).
    static func modifiers(_ value: Int) -> KeyModifiers {
        let bits = max(value - 1, 0)
        var m: KeyModifiers = []
        if bits & 1 != 0 { m.insert(.shift) }
        if bits & 2 != 0 || bits & 32 != 0 { m.insert(.alt) }
        if bits & 4 != 0 { m.insert(.control) }
        if bits & 8 != 0 { m.insert(.command) }
        return m
    }

    static func action(_ value: Int) -> TerminalKeyAction {
        value == 2 ? .repeat : value == 3 ? .release : .press
    }

    static func printable(_ code: Int) -> Bool {
        code >= 0x20 && code != 0x7F && !(0xE000...0xF8FF).contains(code) && code < 0x110000
    }

    /// `CSI 1;mods X` and `SS3 X` keys.
    static func finalKey(_ final: UInt8) -> Key? {
        switch final {
        case UInt8(ascii: "A"): .up
        case UInt8(ascii: "B"): .down
        case UInt8(ascii: "C"): .right
        case UInt8(ascii: "D"): .left
        case UInt8(ascii: "H"): .home
        case UInt8(ascii: "F"): .end
        case UInt8(ascii: "P"): .f1
        case UInt8(ascii: "Q"): .f2
        case UInt8(ascii: "R"): .f3
        case UInt8(ascii: "S"): .f4
        default: nil
        }
    }

    /// `CSI n ~` keys.
    static func tildeKey(_ number: Int) -> Key? {
        switch number {
        case 1, 7: .home
        case 3: .delete
        case 4, 8: .end
        case 5: .pageUp
        case 6: .pageDown
        case 11: .f1
        case 12: .f2
        case 13: .f3
        case 14: .f4
        case 15: .f5
        case 17: .f6
        case 18: .f7
        case 19: .f8
        case 20: .f9
        case 21: .f10
        case 23: .f11
        case 24: .f12
        default: nil
        }
    }

    /// Kitty key codes: the unshifted character for text keys, private-use codes for the rest.
    static func kittyKey(_ code: Int) -> Key? {
        switch code {
        case 13: return .enter
        case 9: return .tab
        case 27: return .escape
        case 8, 127: return .backspace
        case 57399...57408: return [Key.numpad0, .numpad1, .numpad2, .numpad3, .numpad4, .numpad5, .numpad6, .numpad7, .numpad8, .numpad9][code - 57399]
        case 57409: return .numpadDecimal
        case 57410: return .numpadDivide
        case 57411: return .numpadMultiply
        case 57412: return .numpadSubtract
        case 57413: return .numpadAdd
        case 57414: return .enter
        case 57415: return .numpadEqual
        case 57417: return .left
        case 57418: return .right
        case 57419: return .up
        case 57420: return .down
        case 57421: return .pageUp
        case 57422: return .pageDown
        case 57423: return .home
        case 57424: return .end
        case 57426: return .delete
        case 57441: return .leftShift
        case 57442: return .leftControl
        case 57443: return .leftAlt
        case 57444: return .leftSuper
        case 57447: return .rightShift
        case 57448: return .rightControl
        case 57449: return .rightAlt
        case 57450: return .rightSuper
        case 0x20..<0x7F:
            return asciiKey(UInt8(code))?.key
        default:
            return nil
        }
    }

    /// A plain byte: the key, the modifiers it implies, and the text it types.
    static func legacyByte(_ byte: UInt8) -> (Key, KeyModifiers, String)? {
        switch byte {
        case 0x0D, 0x0A: return (.enter, [], "")
        case 0x09: return (.tab, [], "")
        case 0x08, 0x7F: return (.backspace, [], "")
        case 0x00: return (.space, .control, "")
        case 0x01...0x1A: return (Key.letterKeys[Int(byte) - 1], .control, "")
        case 0x1C: return (.backslash, .control, "")
        case 0x1D: return (.rightBracket, .control, "")
        case 0x1E: return (.num6, .control, "")
        case 0x1F: return (.minus, .control, "")
        case 0x20..<0x7F:
            guard let (key, shift) = asciiKey(byte) else { return nil }
            return (key, shift ? .shift : [], String(UnicodeScalar(byte)))
        default: return nil
        }
    }

    /// A printable ASCII character on a US keyboard: its key, and whether Shift types it.
    static func asciiKey(_ byte: UInt8) -> (key: Key, shift: Bool)? {
        let c = Character(UnicodeScalar(byte))
        if let ascii = c.asciiValue {
            if (97...122).contains(ascii) { return (Key.letterKeys[Int(ascii - 97)], false) }
            if (65...90).contains(ascii) { return (Key.letterKeys[Int(ascii - 65)], true) }
            if (48...57).contains(ascii) { return (Key.digitKeys[Int(ascii - 48)], false) }
        }
        switch c {
        case " ": return (.space, false)
        case "-": return (.minus, false)
        case "=": return (.equal, false)
        case "[": return (.leftBracket, false)
        case "]": return (.rightBracket, false)
        case "\\": return (.backslash, false)
        case ";": return (.semicolon, false)
        case "'": return (.apostrophe, false)
        case ",": return (.comma, false)
        case ".": return (.period, false)
        case "/": return (.slash, false)
        case "`": return (.grave, false)
        case "!": return (.num1, true)
        case "@": return (.num2, true)
        case "#": return (.num3, true)
        case "$": return (.num4, true)
        case "%": return (.num5, true)
        case "^": return (.num6, true)
        case "&": return (.num7, true)
        case "*": return (.num8, true)
        case "(": return (.num9, true)
        case ")": return (.num0, true)
        case "_": return (.minus, true)
        case "+": return (.equal, true)
        case "{": return (.leftBracket, true)
        case "}": return (.rightBracket, true)
        case "|": return (.backslash, true)
        case ":": return (.semicolon, true)
        case "\"": return (.apostrophe, true)
        case "<": return (.comma, true)
        case ">": return (.period, true)
        case "?": return (.slash, true)
        case "~": return (.grave, true)
        default: return nil
        }
    }

    /// The character Shift types on a US keyboard.
    static func shifted(_ base: String) -> String {
        let map: [String: String] = [
            "1": "!", "2": "@", "3": "#", "4": "$", "5": "%", "6": "^", "7": "&", "8": "*", "9": "(", "0": ")",
            "-": "_", "=": "+", "[": "{", "]": "}", "\\": "|", ";": ":", "'": "\"", ",": "<", ".": ">", "/": "?", "`": "~",
        ]
        return map[base] ?? base.uppercased()
    }
}

extension Key {
    static let letterKeys: [Key] = [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y, .z]
    static let digitKeys: [Key] = [.num0, .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9]
}
