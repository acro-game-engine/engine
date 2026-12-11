import EngineScene
// Stat formulas: a small, safe expression language for derived stats ("attack power is twice
// Strength plus Agility"). It only computes numbers from other stats: no assignments, loops,
// strings, calls into game code or access to anything but the stat values it is handed, so a
// formula from a data table can't do harm. See docs/Gameplay.md for the language.
//
// ```
// strength * 2 + agility                  // stat names are identifiers (letters, digits, _ and .)
// base + level * 1.5                      // `base`: this stat's own base value
// [crit rating] / 45                      // names with spaces go in brackets
// min(75, 5 + agility / 20)               // functions: min max clamp floor ceil round abs sqrt pow lerp if
// if(level >= 10, 50, 0)                  // comparisons and && || ! give 1 or 0
// ```
//
// Precedence, loosest first: `||`, `&&`, comparisons (`< <= > >= == !=`), `+ -`, `* / %`,
// unary `- + !`, `^` (right-associative, binds tighter than unary minus: -2^2 is -4).
// Division or remainder by zero gives 0, and any non-finite result (overflow, sqrt of a
// negative) gives 0, so a formula always yields a finite number. Limits: 2,000 characters,
// nesting 64 deep, 500 nodes.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

/// A parsed stat formula. `StatFormula("strength * 2 + agility")`.
public indirect enum StatFormula: Equatable, Sendable, CustomStringConvertible {
    case number(Float)
    /// Another stat's value (0 when the stat doesn't exist).
    case stat(String)
    /// This stat's base value.
    case base
    case unary(String, StatFormula)
    case binary(String, StatFormula, StatFormula)
    case call(String, [StatFormula])

    public static let maxLength = 2_000
    public static let maxDepth = 64
    public static let maxNodes = 500

    /// The functions formulas can call, with their argument counts (nil: one or more).
    public static let functions: [String: ClosedRange<Int>] = [
        "min": 1...32, "max": 1...32, "clamp": 3...3, "floor": 1...1, "ceil": 1...1, "round": 1...1, "abs": 1...1,
        "sqrt": 1...1, "pow": 2...2, "lerp": 3...3, "if": 3...3,
    ]

    /// Parses `text`. Throws `StatFormulaError` with the character offset of the problem.
    public init(_ text: String) throws {
        var parser = StatFormulaParser(text)
        self = try parser.parseAll()
    }

    /// The stat names it reads (not `base`), in first-use order.
    public var references: [String] {
        var names: [String] = []
        var seen: Set<String> = []
        func visit(_ f: StatFormula) {
            switch f {
            case .number, .base: break
            case .stat(let name): if seen.insert(name).inserted { names.append(name) }
            case .unary(_, let a): visit(a)
            case .binary(_, let a, let b): visit(a); visit(b)
            case .call(_, let args): args.forEach(visit)
            }
        }
        visit(self)
        return names
    }

    /// The value with `value(name)` for stats and `base` for this stat's base. Always finite.
    public func evaluate(base: Float = 0, _ value: (String) -> Float) -> Float {
        let result = raw(base, value)
        return result.isFinite ? result : 0
    }

    private func raw(_ base: Float, _ value: (String) -> Float) -> Float {
        func finite(_ x: Float) -> Float { x.isFinite ? x : 0 }
        switch self {
        case .number(let x): return x
        case .base: return base
        case .stat(let name): return finite(value(name))
        case .unary(let op, let a):
            let x = a.raw(base, value)
            switch op {
            case "-": return -x
            case "!": return x == 0 ? 1 : 0
            default: return x
            }
        case .binary(let op, let a, let b):
            let x = finite(a.raw(base, value))
            if op == "&&" { return x != 0 && finite(b.raw(base, value)) != 0 ? 1 : 0 }
            if op == "||" { return x != 0 || finite(b.raw(base, value)) != 0 ? 1 : 0 }
            let y = finite(b.raw(base, value))
            switch op {
            case "+": return finite(x + y)
            case "-": return finite(x - y)
            case "*": return finite(x * y)
            case "/": return y == 0 ? 0 : finite(x / y)
            case "%": return y == 0 ? 0 : finite(x.truncatingRemainder(dividingBy: y))
            case "^": return finite(powf(x, y))
            case "<": return x < y ? 1 : 0
            case "<=": return x <= y ? 1 : 0
            case ">": return x > y ? 1 : 0
            case ">=": return x >= y ? 1 : 0
            case "==": return x == y ? 1 : 0
            case "!=": return x != y ? 1 : 0
            default: return 0
            }
        case .call(let name, let args):
            if name == "if" {
                return finite(args[0].raw(base, value)) != 0 ? finite(args[1].raw(base, value)) : finite(args[2].raw(base, value))
            }
            let v = args.map { finite($0.raw(base, value)) }
            switch name {
            case "min": return v.min() ?? 0
            case "max": return v.max() ?? 0
            case "clamp": return Swift.min(Swift.max(v[0], Swift.min(v[1], v[2])), Swift.max(v[1], v[2]))
            case "floor": return v[0].rounded(.down)
            case "ceil": return v[0].rounded(.up)
            case "round": return v[0].rounded()
            case "abs": return abs(v[0])
            case "sqrt": return v[0] >= 0 ? v[0].squareRoot() : 0
            case "pow": return finite(powf(v[0], v[1]))
            case "lerp": return finite(v[0] + (v[1] - v[0]) * v[2])
            default: return 0
            }
        }
    }

    public var description: String {
        switch self {
        case .number(let x): return x == x.rounded() && abs(x) < 1e9 ? String(Int(x)) : String(x)
        case .base: return "base"
        case .stat(let name): return StatFormula.isPlainName(name) ? name : "[\(name)]"
        case .unary(let op, let a): return "\(op)\(a)"
        case .binary(let op, let a, let b): return "(\(a) \(op) \(b))"
        case .call(let name, let args): return "\(name)(\(args.map(\.description).joined(separator: ", ")))"
        }
    }

    /// Whether `name` can be written without brackets.
    public static func isPlainName(_ name: String) -> Bool {
        guard let first = name.first, first == "_" || first.isLetter else { return false }
        return name.allSatisfy { $0 == "_" || $0 == "." || $0.isLetter || $0.isNumber }
            && name != "base" && functions[name] == nil
    }
}

/// Why a formula didn't parse: the message and the character offset.
public struct StatFormulaError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    public var offset: Int
    public init(_ message: String, at offset: Int) {
        self.message = message
        self.offset = offset
    }

    public var description: String { "\(message) (at character \(offset + 1))" }
}

private struct StatFormulaParser {
    enum Token: Equatable {
        case number(Float)
        case name(String)
        case bracketName(String)
        case op(String)
        case end
    }

    var tokens: [(Token, Int)] = []
    var position = 0
    var depth = 0
    var nodes = 0
    let text: String
    var lexError: StatFormulaError?

    init(_ text: String) {
        self.text = text
        lex()
    }

    mutating func lex() {
        let chars = Array(text)
        var i = 0
        func isNameStart(_ c: Character) -> Bool { c == "_" || c.isLetter }
        func isName(_ c: Character) -> Bool { c == "_" || c == "." || c.isLetter || c.isNumber }
        while i < chars.count {
            let c = chars[i]
            if c.isWhitespace { i += 1; continue }
            let start = i
            if c.isNumber || (c == "." && i + 1 < chars.count && chars[i + 1].isNumber) {
                while i < chars.count, chars[i].isNumber || chars[i] == "." { i += 1 }
                if i < chars.count, chars[i] == "e" || chars[i] == "E" {
                    var j = i + 1
                    if j < chars.count, chars[j] == "+" || chars[j] == "-" { j += 1 }
                    if j < chars.count, chars[j].isNumber {
                        i = j
                        while i < chars.count, chars[i].isNumber { i += 1 }
                    }
                }
                let literal = String(chars[start..<i])
                guard let value = Float(literal), value.isFinite else {
                    lexError = StatFormulaError("'\(literal)' isn't a number", at: start)
                    return
                }
                tokens.append((.number(value), start))
            } else if isNameStart(c) {
                while i < chars.count, isName(chars[i]) { i += 1 }
                tokens.append((.name(String(chars[start..<i])), start))
            } else if c == "[" {
                i += 1
                while i < chars.count, chars[i] != "]" { i += 1 }
                guard i < chars.count else {
                    lexError = StatFormulaError("'[' without a closing ']'", at: start)
                    return
                }
                let name = String(chars[(start + 1)..<i]).trimmingCharacters(in: .whitespaces)
                guard !name.isEmpty else {
                    lexError = StatFormulaError("empty stat name in brackets", at: start)
                    return
                }
                tokens.append((.bracketName(name), start))
                i += 1
            } else {
                let two = i + 1 < chars.count ? String(chars[i...(i + 1)]) : ""
                if ["<=", ">=", "==", "!=", "&&", "||"].contains(two) {
                    tokens.append((.op(two), start))
                    i += 2
                } else if "+-*/%^()<>!,".contains(c) {
                    tokens.append((.op(String(c)), start))
                    i += 1
                } else {
                    lexError = StatFormulaError("unexpected '\(c)'", at: start)
                    return
                }
            }
        }
        tokens.append((.end, chars.count))
    }

    var current: Token { tokens[position].0 }
    var offset: Int { tokens[position].1 }

    mutating func parseAll() throws -> StatFormula {
        if text.count > StatFormula.maxLength {
            throw StatFormulaError("formula is longer than \(StatFormula.maxLength) characters", at: StatFormula.maxLength)
        }
        if let lexError { throw lexError }
        if current == .end { throw StatFormulaError("empty formula", at: 0) }
        let result = try parseOr()
        guard current == .end else { throw StatFormulaError("unexpected \(describe(current))", at: offset) }
        return result
    }

    func describe(_ token: Token) -> String {
        switch token {
        case .number(let x): return "number \(x)"
        case .name(let n): return "'\(n)'"
        case .bracketName(let n): return "'[\(n)]'"
        case .op(let o): return "'\(o)'"
        case .end: return "end of formula"
        }
    }

    mutating func node(_ f: StatFormula) throws -> StatFormula {
        nodes += 1
        if nodes > StatFormula.maxNodes { throw StatFormulaError("formula has more than \(StatFormula.maxNodes) parts", at: offset) }
        return f
    }

    mutating func accept(_ op: String) -> Bool {
        if current == .op(op) {
            position += 1
            return true
        }
        return false
    }

    mutating func binaryLevel(_ ops: [String], _ next: (inout StatFormulaParser) throws -> StatFormula) throws -> StatFormula {
        var left = try next(&self)
        while case .op(let op) = current, ops.contains(op) {
            position += 1
            let right = try next(&self)
            left = try node(.binary(op, left, right))
        }
        return left
    }

    mutating func parseOr() throws -> StatFormula {
        depth += 1
        defer { depth -= 1 }
        if depth > StatFormula.maxDepth { throw StatFormulaError("formula nests deeper than \(StatFormula.maxDepth)", at: offset) }
        return try binaryLevel(["||"]) { try $0.parseAnd() }
    }

    mutating func parseAnd() throws -> StatFormula { try binaryLevel(["&&"]) { try $0.parseComparison() } }

    mutating func parseComparison() throws -> StatFormula {
        let left = try parseSum()
        if case .op(let op) = current, ["<", "<=", ">", ">=", "==", "!="].contains(op) {
            position += 1
            let right = try parseSum()
            return try node(.binary(op, left, right))
        }
        return left
    }

    mutating func parseSum() throws -> StatFormula { try binaryLevel(["+", "-"]) { try $0.parseTerm() } }
    mutating func parseTerm() throws -> StatFormula { try binaryLevel(["*", "/", "%"]) { try $0.parseUnary() } }

    mutating func parseUnary() throws -> StatFormula {
        if case .op(let op) = current, ["-", "+", "!"].contains(op) {
            position += 1
            depth += 1
            defer { depth -= 1 }
            if depth > StatFormula.maxDepth { throw StatFormulaError("formula nests deeper than \(StatFormula.maxDepth)", at: offset) }
            let operand = try parseUnary()
            return op == "+" ? operand : try node(.unary(op, operand))
        }
        return try parsePower()
    }

    mutating func parsePower() throws -> StatFormula {
        let base = try parseAtom()
        if accept("^") {
            depth += 1
            defer { depth -= 1 }
            if depth > StatFormula.maxDepth { throw StatFormulaError("formula nests deeper than \(StatFormula.maxDepth)", at: offset) }
            let exponent = try parseUnary()
            return try node(.binary("^", base, exponent))
        }
        return base
    }

    mutating func parseAtom() throws -> StatFormula {
        let at = offset
        switch current {
        case .number(let x):
            position += 1
            return try node(.number(x))
        case .bracketName(let name):
            position += 1
            return try node(.stat(name))
        case .name(let name):
            position += 1
            if current == .op("(") {
                guard let arity = StatFormula.functions[name] else {
                    throw StatFormulaError("unknown function '\(name)' (functions: \(StatFormula.functions.keys.sorted().joined(separator: ", ")))", at: at)
                }
                position += 1
                var args: [StatFormula] = []
                if !accept(")") {
                    repeat { args.append(try parseOr()) } while accept(",")
                    guard accept(")") else { throw StatFormulaError("expected ',' or ')'", at: offset) }
                }
                guard arity.contains(args.count) else {
                    let want = arity.lowerBound == arity.upperBound ? "\(arity.lowerBound)" : "\(arity.lowerBound) or more"
                    throw StatFormulaError("\(name) takes \(want) argument\(arity.upperBound == 1 ? "" : "s"), not \(args.count)", at: at)
                }
                return try node(.call(name, args))
            }
            return try node(name == "base" ? .base : .stat(name))
        case .op("("):
            position += 1
            let inner = try parseOr()
            guard accept(")") else { throw StatFormulaError("expected ')'", at: offset) }
            return inner
        default:
            throw StatFormulaError("expected a number, stat name or '(' but found \(describe(current))", at: at)
        }
    }
}
