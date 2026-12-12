#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Text in the player's language. `Localization.current` holds every string table the game
// loaded (`.strings` files: `AssetDatabase.loadLocalization()`, which games playing a scene do
// on their own) and the language shown. A key looks up its text in that language, then in the
// language without its region ("pt-BR" -> "pt"), then in the base language; a key no table has
// shows as the key itself (or the text written in the builder, for Dialogue lines, UI text and
// Timeline subtitles that name a key).
//
// ```swift
// let loc = Localization.current
// loc.setLanguage("fr")                              // or the system's, found at startup
// label.text = loc["menu.play"]                      // "Jouer"
// loc.text("inventory.items", count: 3)              // "3 objets" (plural rules per language)
// loc.text("greeting", arguments: ["name": "Ann"])   // "Bonjour, Ann !"
// ```
//
// Plural strings hold one text per CLDR category the language uses (`PluralCategory`:
// zero, one, two, few, many, other; `PluralRules` picks one for a number). `{count}` in the text
// is the number. Changing the language bumps `revision` and calls the `onChange` listeners; UI
// Builder layouts, dialogue boxes, subtitles and fonts follow it on their next update.

/// A CLDR plural category: which form of a word a number takes in a language.
public enum PluralCategory: String, Codable, CaseIterable, Sendable, Comparable {
    case zero, one, two, few, many, other

    public static func < (a: PluralCategory, b: PluralCategory) -> Bool {
        allCases.firstIndex(of: a)! < allCases.firstIndex(of: b)!
    }
}

/// A string table's value for one key in one language: plain text, or one text per plural category.
public enum LocalizedValue: Codable, Equatable, Sendable {
    case text(String)
    case plural([PluralCategory: String])

    /// The text for `count` in `language` (a plural without that category uses `other`, then
    /// any form it has); plain text ignores the count.
    public func text(count: Double? = nil, language: String) -> String {
        switch self {
        case .text(let text): return text
        case .plural(let forms):
            if let count, let form = forms[PluralRules.category(for: count, language: language)] { return form }
            return forms[.other] ?? forms.sorted { $0.key < $1.key }.first?.value ?? ""
        }
    }

    /// Plain text, or the `other` form of a plural ("" when it has none).
    public var displayText: String {
        switch self {
        case .text(let text): text
        case .plural(let forms): forms[.other] ?? forms.sorted { $0.key < $1.key }.first?.value ?? ""
        }
    }

    /// Whether there's nothing to show: empty text, or a plural with every form empty.
    public var isEmpty: Bool {
        switch self {
        case .text(let text): text.isEmpty
        case .plural(let forms): forms.values.allSatisfy(\.isEmpty)
        }
    }

    /// Every text it holds (one, or each plural form in category order).
    public var allTexts: [String] {
        switch self {
        case .text(let text): [text]
        case .plural(let forms): forms.sorted { $0.key < $1.key }.map(\.value)
        }
    }

    /// A string, or an object of plural forms: {"one": "{count} item", "other": "{count} items"}.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let text = try? c.decode(String.self) {
            self = .text(text)
            return
        }
        let raw = try c.decode([String: String].self)
        var forms: [PluralCategory: String] = [:]
        for (name, text) in raw {
            guard let category = PluralCategory(rawValue: name) else {
                throw DecodingError.dataCorruptedError(in: c, debugDescription: "'\(name)' isn't a plural category (zero, one, two, few, many, other)")
            }
            forms[category] = text
        }
        self = .plural(forms)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .text(let text): try c.encode(text)
        case .plural(let forms): try c.encode(Dictionary(uniqueKeysWithValues: forms.map { ($0.key.rawValue, $0.value) }))
        }
    }
}

/// The strings of a game in every language it has, and the language shown. See the notes above.
public final class Localization {
    /// The game's strings. Set at startup or filled by `AssetDatabase.loadLocalization()`;
    /// read and change it on the main actor.
    nonisolated(unsafe) public static var current = Localization()

    /// The language every key should have, and the last resort of a lookup.
    public var baseLanguage: String { didSet { changed() } }
    /// The language shown (a BCP 47 code: "en", "fr", "pt-BR", "zh-Hans").
    public private(set) var language: String
    /// Key → value, by language code: every source merged (strings game code `add`s win over
    /// those loaded from `.strings` files).
    public private(set) var tables: [String: [String: LocalizedValue]] = [:]
    /// The tables by where they came from: `Localization.assetSource` (`.strings` files, which
    /// `replaceAll` replaces) and `Localization.codeSource` (`add`).
    private var sources: [String: [String: [String: LocalizedValue]]] = [:]
    /// The source `.strings` files load into.
    public static let assetSource = "assets"
    /// The source `add` writes to.
    public static let codeSource = "code"
    /// Font files (absolute paths) to try first, by language, for scripts the main font lacks
    /// (`Font` in EngineText reads them for the current language).
    public var fallbackFonts: [String: [String]] = [:] { didSet { changed() } }
    /// Bumped by every change (language, tables, fonts), so views know to refresh their text.
    public private(set) var revision = 0
    /// Whether the language was chosen with `setLanguage` (else it follows the system's).
    public private(set) var languageIsExplicit = false

    private var listeners: [Int: (Localization) -> Void] = [:]
    private var nextListener = 0

    /// A localization with no strings. `language` nil: the system's language (`systemLanguages`).
    public init(baseLanguage: String = "en", language: String? = nil) {
        self.baseLanguage = Self.normalize(baseLanguage)
        if let language {
            self.language = Self.normalize(language)
            languageIsExplicit = true
        } else {
            self.language = Self.normalize(Self.systemLanguages.first ?? baseLanguage)
        }
    }

    // MARK: Languages

    /// The languages that have strings, the base language first, then by code.
    public var languages: [String] {
        let others = tables.keys.filter { $0 != baseLanguage }.sorted()
        return [baseLanguage] + others
    }

    /// The player's preferred languages, most preferred first ("fr-CA", "en"). From the system
    /// (`Locale.preferredLanguages`), or `ACRO_LANGUAGE` when set; ["en"] when unknown.
    public static var systemLanguages: [String] {
        let environment = ProcessInfo.processInfo.environment["ACRO_LANGUAGE"] ?? ""
        if !environment.isEmpty { return environment.split(separator: ",").map { normalize(String($0)) } }
        #if os(WASI)
        return ["en"]
        #else
        let preferred = Locale.preferredLanguages.map(normalize)
        return preferred.isEmpty ? ["en"] : preferred
        #endif
    }

    /// Shows `language` from now on (normalized: "pt_br" → "pt-BR"). A language with no table
    /// still works: lookups fall back to the base language. Calls the listeners when it changes.
    public func setLanguage(_ language: String) {
        let code = Self.normalize(language)
        languageIsExplicit = true
        guard code != self.language else { return }
        self.language = code
        changed()
    }

    /// Picks the best of the loaded languages for the system's preferences (exact match, then
    /// the same language without region, then the base language), unless one was set
    /// explicitly. Returns the language shown.
    @discardableResult
    public func useSystemLanguage(_ preferred: [String] = Localization.systemLanguages) -> String {
        guard !languageIsExplicit else { return language }
        let best = Self.bestMatch(preferred: preferred, available: languages) ?? baseLanguage
        if best != language {
            language = best
            changed()
        }
        return language
    }

    /// The first of `available` matching `preferred` in order: an exact match, else one with
    /// the same language ("fr-CA" takes "fr", "zh-Hant-TW" takes "zh-Hant", "pt" takes "pt-BR").
    public static func bestMatch(preferred: [String], available: [String]) -> String? {
        let available = available.map(normalize)
        for wanted in preferred.map(normalize) {
            if available.contains(wanted) { return wanted }
            for parent in parents(of: wanted) where available.contains(parent) { return parent }
            let primary = primaryLanguage(wanted)
            if let sibling = available.first(where: { primaryLanguage($0) == primary }) { return sibling }
        }
        return nil
    }

    /// Where a lookup in `language` goes: the language, its parents ("zh-Hant-TW" → "zh-Hant"
    /// → "zh"), then the base language.
    public func fallbackChain(for language: String) -> [String] {
        let code = Self.normalize(language)
        var chain = [code] + Self.parents(of: code)
        if !chain.contains(baseLanguage) { chain.append(baseLanguage) }
        return chain
    }

    /// "pt_br" → "pt-BR", "ZH-hant-tw" → "zh-Hant-TW", "en-US-POSIX" → "en-US-POSIX".
    public static func normalize(_ code: String) -> String {
        let parts = code.trimmingCharacters(in: .whitespaces).replacingOccurrences(of: "_", with: "-")
            .split(separator: "-", omittingEmptySubsequences: true)
        guard let first = parts.first else { return "" }
        var out = [first.lowercased()]
        for part in parts.dropFirst() {
            if part.count == 4, part.allSatisfy(\.isLetter) { out.append(part.prefix(1).uppercased() + part.dropFirst().lowercased()) }
            else if part.count == 2 || (part.count == 3 && part.allSatisfy(\.isNumber)) { out.append(part.uppercased()) }
            else { out.append(String(part)) }
        }
        return out.joined(separator: "-")
    }

    /// "pt-BR" → "pt".
    public static func primaryLanguage(_ code: String) -> String {
        String(normalize(code).split(separator: "-").first ?? "")
    }

    static func parents(of code: String) -> [String] {
        var parts = code.split(separator: "-").map(String.init)
        var out: [String] = []
        while parts.count > 1 {
            parts.removeLast()
            out.append(parts.joined(separator: "-"))
        }
        return out
    }

    // MARK: Tables

    /// Adds (or replaces) `strings` for `language`; keys already there stay unless `strings`
    /// has them too. These win over the `.strings` files and survive their reloads.
    public func add(_ strings: [String: LocalizedValue], language: String, source: String = Localization.codeSource) {
        let code = Self.normalize(language)
        sources[source, default: [:]][code, default: [:]].merge(strings) { _, new in new }
        changed()
    }

    /// Adds plain-text `strings` for `language`.
    public func add(_ strings: [String: String], language: String) {
        add(strings.mapValues { LocalizedValue.text($0) }, language: language)
    }

    /// Replaces the tables of `source` (default: the `.strings` files) and optionally the base
    /// language and fallback fonts at once, calling the listeners once.
    public func replaceAll(_ tables: [String: [String: LocalizedValue]], source: String = Localization.assetSource,
                           baseLanguage: String? = nil, fallbackFonts: [String: [String]]? = nil) {
        var normalized: [String: [String: LocalizedValue]] = [:]
        for (code, table) in tables { normalized[Self.normalize(code), default: [:]].merge(table) { _, new in new } }
        sources[source] = normalized
        batching = true
        if let baseLanguage { self.baseLanguage = Self.normalize(baseLanguage) }
        if let fallbackFonts { self.fallbackFonts = fallbackFonts }
        batching = false
        changed()
    }

    /// Removes every string (of `source`, when given).
    public func removeAll(source: String? = nil) {
        if let source { sources[source] = nil } else { sources = [:] }
        changed()
    }

    /// Every key of every language, sorted.
    public var keys: [String] { Array(Set(tables.values.flatMap(\.keys))).sorted() }

    /// Whether `key` has a value in `language` itself (no fallback).
    public func has(_ key: String, in language: String) -> Bool {
        guard let value = tables[Self.normalize(language)]?[key] else { return false }
        return !value.isEmpty
    }

    /// Whether any language has `key`.
    public func contains(_ key: String) -> Bool { tables.values.contains { $0[key] != nil } }

    // MARK: Lookup

    /// The value of `key` in `language` (default: the language shown), following the fallback
    /// chain; nil when no language in it has the key.
    public func value(_ key: String, language: String? = nil) -> (value: LocalizedValue, language: String)? {
        for code in fallbackChain(for: language ?? self.language) {
            if let value = tables[code]?[key], !value.isEmpty { return (value, code) }
        }
        return nil
    }

    /// The text of `key` (`count` picks a plural form and fills `{count}`; `arguments` fill
    /// `{name}` placeholders), nil when no language in the fallback chain has it.
    public func text(_ key: String, count: Double? = nil, arguments: [String: String] = [:], language: String? = nil) -> String? {
        guard let found = value(key, language: language) else { return nil }
        var arguments = arguments
        if let count, arguments["count"] == nil { arguments["count"] = Self.format(count) }
        return Self.fill(found.value.text(count: count, language: found.language), arguments)
    }

    /// The text of `key` for a whole number `count`.
    public func text(_ key: String, count: Int, arguments: [String: String] = [:]) -> String? {
        text(key, count: Double(count), arguments: arguments)
    }

    /// The text of `key`, else `fallback` (the text written in a builder), else the key itself.
    public func string(_ key: String, fallback: String? = nil, arguments: [String: String] = [:]) -> String {
        text(key, arguments: arguments) ?? fallback.map { Self.fill($0, arguments) } ?? key
    }

    /// The text of `key`, or the key itself when it's missing (so a missing string shows).
    public subscript(_ key: String) -> String { text(key) ?? key }

    /// `text` with each `{name}` that `arguments` has replaced (others stay as written).
    public static func fill(_ text: String, _ arguments: [String: String]) -> String {
        guard !arguments.isEmpty, text.contains("{") else { return text }
        var out = ""
        var rest = text[...]
        while let open = rest.firstIndex(of: "{") {
            out += rest[..<open]
            guard let close = rest[open...].firstIndex(of: "}") else { break }
            let name = String(rest[rest.index(after: open)..<close])
            if let value = arguments[name] { out += value } else { out += rest[open...close] }
            rest = rest[rest.index(after: close)...]
        }
        return out + rest
    }

    /// The `{name}` placeholders of `text`, in order, each once.
    public static func placeholders(in text: String) -> [String] {
        var names: [String] = []
        var rest = text[...]
        while let open = rest.firstIndex(of: "{"), let close = rest[open...].firstIndex(of: "}") {
            let name = String(rest[rest.index(after: open)..<close])
            if !name.isEmpty, !name.contains("{"), !names.contains(name) { names.append(name) }
            rest = rest[rest.index(after: close)...]
        }
        return names
    }

    static func format(_ n: Double) -> String {
        n == n.rounded() && abs(n) < 1e15 ? String(Int64(n)) : String(n)
    }

    // MARK: Changes

    /// Calls `listener` after every change (language, tables, fonts). Returns an id for `removeListener`.
    @discardableResult
    public func onChange(_ listener: @escaping (Localization) -> Void) -> Int {
        nextListener += 1
        listeners[nextListener] = listener
        return nextListener
    }

    public func removeListener(_ id: Int) { listeners[id] = nil }

    private var batching = false

    private func changed() {
        guard !batching else { return }
        var merged: [String: [String: LocalizedValue]] = [:]
        // Code wins over files; other sources by name.
        for name in sources.keys.sorted(by: { ($0 == Self.codeSource ? 1 : 0, $0) < ($1 == Self.codeSource ? 1 : 0, $1) }) {
            for (code, table) in sources[name]! { merged[code, default: [:]].merge(table) { _, new in new } }
        }
        tables = merged
        revision += 1
        for (_, listener) in listeners.sorted(by: { $0.key < $1.key }) { listener(self) }
    }
}

// MARK: Plural rules

/// CLDR cardinal plural rules: which `PluralCategory` a number takes in a language. Covers the
/// common languages (Germanic and Romance languages, the Slavic, Baltic and Celtic families,
/// Arabic, Hebrew, Hindi and the languages without plurals such as Chinese, Japanese and
/// Korean); others use English's one / other.
public enum PluralRules {
    /// The CLDR operands of a number: n (absolute value), i (integer digits), v (count of visible
    /// fraction digits), f (visible fraction digits), t (f without trailing zeros).
    public struct Operands: Equatable, Sendable {
        public var n: Double
        public var i: Int
        public var v: Int
        public var f: Int
        public var t: Int

        /// From a number as written ("1.50" has v = 2); a whole Double has v = 0.
        public init(_ number: Double) {
            let n = abs(number)
            self.init(text: n == n.rounded() && n < 1e15 ? String(Int64(n)) : String(n))
            self.n = n
        }

        /// From decimal text ("1.50", "-3", "0.1").
        public init(text: String) {
            var text = text.trimmingCharacters(in: .whitespaces)
            if text.hasPrefix("-") { text.removeFirst() }
            let parts = text.split(separator: ".", maxSplits: 1, omittingEmptySubsequences: false)
            let integer = parts.first.map(String.init) ?? "0"
            let fraction = parts.count > 1 ? String(parts[1]) : ""
            n = Double(text) ?? 0
            i = Int(integer) ?? Int(Double(integer) ?? 0)
            v = fraction.count
            f = Int(fraction) ?? 0
            let trimmed = fraction.reversed().drop { $0 == "0" }
            t = Int(String(trimmed.reversed())) ?? 0
        }
    }

    /// The category of `number` in `language`.
    public static func category(for number: Double, language: String) -> PluralCategory {
        category(Operands(number), language: language)
    }

    /// The category of a number given as decimal text ("1.0" is "other" in English, "1" is "one").
    public static func category(forText text: String, language: String) -> PluralCategory {
        category(Operands(text: text), language: language)
    }

    /// The categories `language` uses, in order (every plural string should have each).
    public static func categories(for language: String) -> [PluralCategory] {
        switch family(of: language) {
        case .none: [.other]
        case .oneOther, .zeroOrOne, .hindi: [.one, .other]
        // "many" is for millions ("un million d'objets").
        case .french, .portuguese, .spanishItalian: [.one, .many, .other]
        case .latvian: [.zero, .one, .other]
        case .east, .polish, .czech, .lithuanian: [.one, .few, .many, .other]
        case .romanian: [.one, .few, .other]
        case .southSlavic: [.one, .few, .other]
        case .slovenian: [.one, .two, .few, .other]
        case .hebrew: [.one, .two, .other]
        case .irish: [.one, .two, .few, .many, .other]
        case .welsh: [.zero, .one, .two, .few, .many, .other]
        case .arabic: [.zero, .one, .two, .few, .many, .other]
        }
    }

    enum Family {
        case none, oneOther, zeroOrOne, french, portuguese, spanishItalian, hindi, latvian, east, polish, czech, lithuanian,
             romanian, southSlavic, slovenian, hebrew, irish, welsh, arabic
    }

    static func primary(_ language: String) -> String { Localization.primaryLanguage(language) }

    static func family(of language: String) -> Family {
        let code = Localization.normalize(language)
        if code == "pt-PT" { return .oneOther }
        switch primary(code) {
        case "ja", "zh", "ko", "th", "vi", "id", "ms", "lo", "my", "km", "yue", "jv", "su": return .none
        case "fr": return .french
        case "pt": return .portuguese
        case "es", "it", "ca": return .spanishItalian
        case "hi", "bn", "fa", "gu", "kn", "mr", "zu", "am", "as": return .hindi
        case "ff", "hy", "kab": return .zeroOrOne
        case "lv": return .latvian
        case "ru", "uk", "be": return .east
        case "pl": return .polish
        case "cs", "sk": return .czech
        case "lt": return .lithuanian
        case "ro", "mo": return .romanian
        case "hr", "sr", "bs", "sh": return .southSlavic
        case "sl": return .slovenian
        case "he", "iw": return .hebrew
        case "ga": return .irish
        case "cy": return .welsh
        case "ar": return .arabic
        default: return .oneOther  // en, de, nl, sv, da, nb, no, fi, et, el, hu, tr, bg, ...
        }
    }

    /// The CLDR rule of `language` applied to `o`.
    public static func category(_ o: Operands, language: String) -> PluralCategory {
        let n = o.n, i = o.i, v = o.v, f = o.f
        let isInteger = v == 0 && n == n.rounded()
        let n10 = isInteger ? Int(n) % 10 : -1, n100 = isInteger ? Int(n) % 100 : -1
        switch family(of: language) {
        case .none:
            return .other
        case .oneOther:
            return i == 1 && v == 0 ? .one : .other
        case .zeroOrOne, .hindi:
            return i == 0 || n == 1 ? .one : .other
        case .french:
            if i == 0 || i == 1 { return .one }
            return v == 0 && i != 0 && i % 1_000_000 == 0 ? .many : .other
        case .portuguese:
            if i == 0 || i == 1 { return .one }
            return v == 0 && i != 0 && i % 1_000_000 == 0 ? .many : .other
        case .spanishItalian:
            if n == 1 && v == 0 { return .one }
            return v == 0 && i != 0 && i % 1_000_000 == 0 ? .many : .other
        case .latvian:
            let f10 = f % 10, f100 = f % 100
            if n10 == 0 || (11...19).contains(n100) || (v == 2 && (11...19).contains(f100)) { return .zero }
            if (n10 == 1 && n100 != 11) || (v == 2 && f10 == 1 && f100 != 11) || (v != 2 && f10 == 1) { return .one }
            return .other
        case .east:
            guard v == 0 else { return .other }
            let i10 = i % 10, i100 = i % 100
            if i10 == 1 && i100 != 11 { return .one }
            if (2...4).contains(i10) && !(12...14).contains(i100) { return .few }
            return .many
        case .polish:
            guard v == 0 else { return .other }
            let i10 = i % 10, i100 = i % 100
            if i == 1 { return .one }
            if (2...4).contains(i10) && !(12...14).contains(i100) { return .few }
            return .many
        case .czech:
            if v != 0 { return .many }
            if i == 1 { return .one }
            if (2...4).contains(i) { return .few }
            return .other
        case .lithuanian:
            if f != 0 { return .many }
            if n10 == 1 && !(11...19).contains(n100) { return .one }
            if (2...9).contains(n10) && !(11...19).contains(n100) { return .few }
            return .other
        case .romanian:
            if i == 1 && v == 0 { return .one }
            if v != 0 || n == 0 || (2...19).contains(n100) { return .few }
            return .other
        case .southSlavic:
            let i10 = i % 10, i100 = i % 100, f10 = f % 10, f100 = f % 100
            if (v == 0 && i10 == 1 && i100 != 11) || (f10 == 1 && f100 != 11) { return .one }
            if (v == 0 && (2...4).contains(i10) && !(12...14).contains(i100)) || ((2...4).contains(f10) && !(12...14).contains(f100)) { return .few }
            return .other
        case .slovenian:
            let i100 = i % 100
            if v == 0 && i100 == 1 { return .one }
            if v == 0 && i100 == 2 { return .two }
            if (v == 0 && (3...4).contains(i100)) || v != 0 { return .few }
            return .other
        case .hebrew:
            if (i == 1 && v == 0) || (i == 0 && v != 0) { return .one }
            if i == 2 && v == 0 { return .two }
            return .other
        case .irish:
            if n == 1 { return .one }
            if n == 2 { return .two }
            if isInteger && (3...6).contains(Int(n)) { return .few }
            if isInteger && (7...10).contains(Int(n)) { return .many }
            return .other
        case .welsh:
            if n == 0 { return .zero }
            if n == 1 { return .one }
            if n == 2 { return .two }
            if n == 3 { return .few }
            if n == 6 { return .many }
            return .other
        case .arabic:
            if n == 0 { return .zero }
            if n == 1 { return .one }
            if n == 2 { return .two }
            if (3...10).contains(n100) { return .few }
            if (11...99).contains(n100) { return .many }
            return .other
        }
    }
}
