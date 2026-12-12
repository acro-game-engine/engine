#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// String tables for localization: the contents of a `.strings` file (JSON, every key
// optional). Each entry has a `key` that game code, Dialogue lines, UI text and Timeline
// subtitles name, an optional `comment` for translators, and a value per language: text, or
// one text per CLDR plural category the language uses.
//
// ```json
// {
//   "baseLanguage": "en",
//   "languages": ["en", "fr", "ja"],
//   "fonts": {"ja": "Fonts/NotoSansJP-Regular.ttf"},
//   "strings": [
//     {"key": "menu.play", "comment": "Main menu button", "values": {"en": "Play", "fr": "Jouer", "ja": "プレイ"}},
//     {"key": "inventory.items", "values": {
//       "en": {"one": "{count} item", "other": "{count} items"},
//       "fr": {"one": "{count} objet", "many": "{count} d'objets", "other": "{count} objets"}}}
//   ]
// }
// ```
//
// Every `.strings` file in a project is merged into one `Localization` (`AssetDatabase.loadLocalization()`),
// so a game can keep its menus, dialogue and item names in separate files. `fonts` names a
// fallback font per language (a font file under `Assets/` or an absolute path) for scripts the
// main font lacks. `StringTableCSV` writes and reads the CSV translators work in.

/// One key of a string table.
public struct StringTableEntry: Codable, Equatable, Sendable {
    public var key: String
    /// A note for translators (where the text shows, how long it may be).
    public var comment: String
    /// The value per language code.
    public var values: [String: LocalizedValue]

    public init(key: String = "", comment: String = "", values: [String: LocalizedValue] = [:]) {
        self.key = key
        self.comment = comment
        self.values = values
    }

    /// An entry with plain text per language.
    public init(key: String, comment: String = "", texts: [String: String]) {
        self.init(key: key, comment: comment, values: texts.mapValues { .text($0) })
    }

    private enum CodingKeys: String, CodingKey { case key, comment, values }

    /// Every key is optional.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(key: try c.decodeIfPresent(String.self, forKey: .key) ?? "",
                  comment: try c.decodeIfPresent(String.self, forKey: .comment) ?? "",
                  values: try c.decodeIfPresent([String: LocalizedValue].self, forKey: .values) ?? [:])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(key, forKey: .key)
        if !comment.isEmpty { try c.encode(comment, forKey: .comment) }
        try c.encode(values, forKey: .values)
    }

    /// Whether `language` has a non-empty value.
    public func isTranslated(_ language: String) -> Bool { values[language].map { !$0.isEmpty } ?? false }

    /// Whether the entry is a plural in any language.
    public var isPlural: Bool { values.values.contains { if case .plural = $0 { true } else { false } } }
}

/// A problem found by `StringTable.validate`.
public struct StringTableIssue: Codable, Equatable, Sendable, CustomStringConvertible {
    /// The key it is about (nil for the whole table).
    public var key: String?
    /// The language it is about.
    public var language: String?
    public var message: String

    public init(key: String? = nil, language: String? = nil, _ message: String) {
        self.key = key
        self.language = language
        self.message = message
    }

    public var description: String {
        var place = ""
        if let key { place = "'\(key)'" }
        if let language { place += (place.isEmpty ? "" : " in ") + language }
        return place.isEmpty ? message : "\(place): \(message)"
    }
}

public struct StringTableError: Error, CustomStringConvertible, Equatable, Sendable {
    public var message: String
    public init(_ message: String) { self.message = message }
    public var description: String { message }
}

/// Localized strings: the contents of a `.strings` file. See the notes above.
public struct StringTable: Codable, Equatable, Sendable {
    /// The language every key is written in first; lookups fall back to it.
    public var baseLanguage: String
    /// The languages the game ships, in the order the editor shows them (the base language
    /// is always one, even when missing here).
    public var languages: [String]
    /// A fallback font per language: a font file under `Assets/` or an absolute path.
    public var fonts: [String: String]
    public var strings: [StringTableEntry]

    public init(baseLanguage: String = "en", languages: [String] = [], fonts: [String: String] = [:], strings: [StringTableEntry] = []) {
        self.baseLanguage = baseLanguage
        self.languages = languages
        self.fonts = fonts
        self.strings = strings
    }

    private enum CodingKeys: String, CodingKey { case baseLanguage, languages, fonts, strings }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(baseLanguage: try c.decodeIfPresent(String.self, forKey: .baseLanguage) ?? "en",
                  languages: try c.decodeIfPresent([String].self, forKey: .languages) ?? [],
                  fonts: try c.decodeIfPresent([String: String].self, forKey: .fonts) ?? [:],
                  strings: try c.decodeIfPresent([StringTableEntry].self, forKey: .strings) ?? [])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(baseLanguage, forKey: .baseLanguage)
        try c.encode(languages, forKey: .languages)
        if !fonts.isEmpty { try c.encode(fonts, forKey: .fonts) }
        try c.encode(strings, forKey: .strings)
    }

    public static func decode(_ data: Data) throws -> StringTable {
        try AssetJSON.decoder().decode(StringTable.self, from: data)
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// A new table: English and French, with one string.
    public static var starter: StringTable {
        StringTable(baseLanguage: "en", languages: ["en", "fr"], strings: [
            StringTableEntry(key: "menu.play", comment: "Main menu button", texts: ["en": "Play", "fr": "Jouer"]),
        ])
    }

    /// The base language, then `languages`, then any other language a value is written in.
    public var allLanguages: [String] {
        var out = [baseLanguage]
        for language in languages where !out.contains(language) { out.append(language) }
        var extra = Set<String>()
        for entry in strings { extra.formUnion(entry.values.keys) }
        for language in extra.sorted() where !out.contains(language) { out.append(language) }
        return out
    }

    public func index(of key: String) -> Int? { strings.firstIndex { $0.key == key } }
    public func entry(_ key: String) -> StringTableEntry? { index(of: key).map { strings[$0] } }

    /// A key not used yet: `base`, else "`base`2", "`base`3"…
    public func uniqueKey(_ base: String) -> String {
        let base = base.isEmpty ? "key" : base
        let keys = Set(strings.map(\.key))
        guard keys.contains(base) else { return base }
        var n = 2
        while keys.contains("\(base)\(n)") { n += 1 }
        return "\(base)\(n)"
    }

    /// The keys without a value in `language`, in table order.
    public func untranslated(in language: String) -> [String] {
        strings.filter { !$0.key.isEmpty && !$0.isTranslated(language) }.map(\.key)
    }

    /// How much of each language is translated: (language, translated count, total keys).
    public var progress: [(language: String, translated: Int, total: Int)] {
        let keyed = strings.filter { !$0.key.isEmpty }
        return allLanguages.map { language in (language, keyed.filter { $0.isTranslated(language) }.count, keyed.count) }
    }

    /// Key → value per language, as `Localization` takes them (the first of duplicate keys wins).
    public var localizationTables: [String: [String: LocalizedValue]] {
        var tables: [String: [String: LocalizedValue]] = [:]
        for entry in strings where !entry.key.isEmpty {
            for (language, value) in entry.values where !value.isEmpty {
                let code = Localization.normalize(language)
                if tables[code]?[entry.key] == nil { tables[code, default: [:]][entry.key] = value }
            }
        }
        return tables
    }

    // MARK: Validation

    /// Problems: empty or duplicate keys, bad language codes, strings the base language lacks,
    /// untranslated strings (one issue per language), plural forms a language needs but lacks,
    /// placeholders a translation drops or adds, and fonts that don't exist (`fontExists`,
    /// when given) or are for a language the table doesn't have.
    public func validate(fontExists: ((String) -> Bool)? = nil) -> [StringTableIssue] {
        var issues: [StringTableIssue] = []
        if baseLanguage.trimmingCharacters(in: .whitespaces).isEmpty { issues.append(StringTableIssue("the base language is empty")) }
        for language in allLanguages where !Self.isLanguageCode(language) {
            issues.append(StringTableIssue(language: language, "'\(language)' isn't a language code (e.g. en, fr, pt-BR, zh-Hans)"))
        }
        if Set(languages).count != languages.count { issues.append(StringTableIssue("a language is listed twice")) }
        let listed = Set(languages + [baseLanguage])
        var seen = Set<String>()
        var untranslated: [String: [String]] = [:]
        for entry in strings {
            let key = entry.key
            if key.trimmingCharacters(in: .whitespaces).isEmpty { issues.append(StringTableIssue("a string has no key")); continue }
            if !seen.insert(key).inserted { issues.append(StringTableIssue(key: key, "the key is used twice; lookups find the first")) }
            if key != key.trimmingCharacters(in: .whitespacesAndNewlines) { issues.append(StringTableIssue(key: key, "the key starts or ends with a space")) }
            if !entry.isTranslated(baseLanguage) {
                issues.append(StringTableIssue(key: key, language: baseLanguage, "no text in the base language"))
            }
            for language in entry.values.keys.sorted() where !listed.contains(language) {
                issues.append(StringTableIssue(key: key, language: language, "has text, but \(language) isn't one of the table's languages"))
            }
            for language in listed.sorted() where language != baseLanguage && !entry.isTranslated(language) {
                untranslated[language, default: []].append(key)
            }
            let basePlaceholders = Set(entry.values[baseLanguage].map { $0.allTexts.flatMap(Localization.placeholders) } ?? [])
            for (language, value) in entry.values.sorted(by: { $0.key < $1.key }) where !value.isEmpty {
                if case .plural(let forms) = value {
                    let needed = PluralRules.categories(for: language)
                    let missing = needed.filter { (forms[$0] ?? "").isEmpty }
                    if !missing.isEmpty {
                        issues.append(StringTableIssue(key: key, language: language,
                            "the plural lacks \(missing.map(\.rawValue).joined(separator: ", ")) (\(language) uses \(needed.map(\.rawValue).joined(separator: ", ")))"))
                    }
                    let unused = forms.keys.filter { !needed.contains($0) && $0 != .other }.sorted()
                    if !unused.isEmpty {
                        issues.append(StringTableIssue(key: key, language: language,
                            "\(language) never uses the plural form\(unused.count == 1 ? "" : "s") \(unused.map(\.rawValue).joined(separator: ", "))"))
                    }
                }
                guard language != baseLanguage, entry.isTranslated(baseLanguage) else { continue }
                let own = Set(value.allTexts.flatMap(Localization.placeholders))
                // A plural's {count} may be left out ("one item"), so only other names count.
                let dropped = basePlaceholders.subtracting(own).subtracting(entry.isPlural ? ["count"] : []).sorted()
                let added = own.subtracting(basePlaceholders).subtracting(["count"]).sorted()
                if !dropped.isEmpty { issues.append(StringTableIssue(key: key, language: language, "drops \(dropped.map { "{\($0)}" }.joined(separator: ", "))")) }
                if !added.isEmpty { issues.append(StringTableIssue(key: key, language: language, "has \(added.map { "{\($0)}" }.joined(separator: ", ")), which the base text doesn't")) }
            }
        }
        for language in untranslated.keys.sorted() {
            let keys = untranslated[language]!
            let shown = keys.prefix(5).map { "'\($0)'" }.joined(separator: ", ") + (keys.count > 5 ? "…" : "")
            issues.append(StringTableIssue(language: language, "\(keys.count) string\(keys.count == 1 ? " isn't" : "s aren't") translated: \(shown)"))
        }
        for (language, font) in fonts.sorted(by: { $0.key < $1.key }) {
            if font.isEmpty { continue }
            if !listed.contains(language) { issues.append(StringTableIssue(language: language, "a font is set, but \(language) isn't one of the table's languages")) }
            if let fontExists, !fontExists(font) { issues.append(StringTableIssue(language: language, "no font file '\(font)'")) }
        }
        return issues
    }

    /// Whether `code` looks like a BCP 47 language tag: 2-3 letters, then 2-8 letter or digit subtags.
    public static func isLanguageCode(_ code: String) -> Bool {
        let parts = code.replacingOccurrences(of: "_", with: "-").split(separator: "-", omittingEmptySubsequences: false)
        guard let first = parts.first, (2...3).contains(first.count), first.allSatisfy({ $0.isASCII && $0.isLetter }) else { return false }
        return parts.dropFirst().allSatisfy { (1...8).contains($0.count) && $0.allSatisfy { $0.isASCII && ($0.isLetter || $0.isNumber) } }
    }
}

// MARK: Editing

/// Changes to a string table, applied in this order by `StringTable.applying`.
public struct StringTableEdit: Codable, Equatable, Sendable {
    public var baseLanguage: String?
    /// Languages to add (to the end of `languages`).
    public var addLanguages: [String]?
    /// Languages to remove (their values go too). The base language can't be removed.
    public var removeLanguages: [String]?
    /// Language → font file ("" clears it).
    public var fonts: [String: String]?
    /// Old key → new key.
    public var renameKeys: [String: String]?
    public var removeKeys: [String]?
    /// Entries to add, or to merge into the entry with the same key (values per language
    /// replace those languages; a comment replaces the comment when not empty).
    public var strings: [StringTableEntry]?
    /// Key → language → text, the short way to set a few cells: {"menu.play": {"de": "Spielen"}}.
    /// An empty string clears the cell.
    public var set: [String: [String: LocalizedValue]]?

    public init(baseLanguage: String? = nil, addLanguages: [String]? = nil, removeLanguages: [String]? = nil, fonts: [String: String]? = nil,
                renameKeys: [String: String]? = nil, removeKeys: [String]? = nil, strings: [StringTableEntry]? = nil,
                set: [String: [String: LocalizedValue]]? = nil) {
        self.baseLanguage = baseLanguage
        self.addLanguages = addLanguages
        self.removeLanguages = removeLanguages
        self.fonts = fonts
        self.renameKeys = renameKeys
        self.removeKeys = removeKeys
        self.strings = strings
        self.set = set
    }
}

extension StringTable {
    /// The table with `edit` applied. Throws on a rename or removal of a key that isn't there,
    /// a rename onto a taken key, or removing the base language.
    public func applying(_ edit: StringTableEdit) throws -> StringTable {
        var table = self
        if let base = edit.baseLanguage {
            let code = base.trimmingCharacters(in: .whitespaces)
            guard !code.isEmpty else { throw StringTableError("the base language can't be empty") }
            table.baseLanguage = code
            if !table.languages.contains(code) { table.languages.insert(code, at: 0) }
        }
        for language in edit.addLanguages ?? [] {
            let code = language.trimmingCharacters(in: .whitespaces)
            guard !code.isEmpty, !table.languages.contains(code) else { continue }
            table.languages.append(code)
        }
        for language in edit.removeLanguages ?? [] {
            guard language != table.baseLanguage else { throw StringTableError("can't remove the base language \(language)") }
            table.languages.removeAll { $0 == language }
            table.fonts[language] = nil
            for i in table.strings.indices { table.strings[i].values[language] = nil }
        }
        for (language, font) in edit.fonts ?? [:] { table.fonts[language] = font.isEmpty ? nil : font }
        for (old, new) in (edit.renameKeys ?? [:]).sorted(by: { $0.key < $1.key }) {
            guard let i = table.index(of: old) else { throw StringTableError("no key '\(old)' to rename") }
            guard old == new || table.index(of: new) == nil else { throw StringTableError("can't rename '\(old)': '\(new)' is taken") }
            table.strings[i].key = new
        }
        for key in edit.removeKeys ?? [] {
            guard table.index(of: key) != nil else { throw StringTableError("no key '\(key)' to remove") }
            table.strings.removeAll { $0.key == key }
        }
        for entry in edit.strings ?? [] {
            if let i = table.index(of: entry.key) {
                if !entry.comment.isEmpty { table.strings[i].comment = entry.comment }
                for (language, value) in entry.values { table.strings[i].values[language] = value.isEmpty ? nil : value }
            } else {
                var added = entry
                added.key = entry.key.isEmpty ? table.uniqueKey("key") : entry.key
                added.values = entry.values.filter { !$0.value.isEmpty }
                table.strings.append(added)
            }
        }
        for (key, cells) in (edit.set ?? [:]).sorted(by: { $0.key < $1.key }) {
            if table.index(of: key) == nil { table.strings.append(StringTableEntry(key: key)) }
            let i = table.index(of: key)!
            for (language, value) in cells { table.strings[i].values[language] = value.isEmpty ? nil : value }
        }
        // Languages values are written in become table languages.
        for language in table.allLanguages where !table.languages.contains(language) { table.languages.append(language) }
        return table
    }
}

// MARK: CSV

/// CSV for translators (RFC 4180, as `DataTableCSV`): the header is `key`, `comment`, then one
/// column per language. A plural takes one row per form, its key followed by `#` and the
/// category ("inventory.items#one"). Fields with commas, quotes or line breaks are quoted.
public enum StringTableCSV {
    /// How `importing` treats what the table already has.
    public enum Mode: String, Codable, CaseIterable, Sendable {
        /// Cells in the CSV replace those cells; empty cells and keys the CSV lacks stay as they are.
        case merge
        /// The CSV's keys and values become the table's strings.
        case replace
    }

    /// The separator between a plural's key and its category.
    public static let pluralSeparator: Character = "#"

    /// The table as CSV ("\n" line ends, a trailing one included). `languages`: the columns
    /// (default every language; the base language is always first, as the source text);
    /// `untranslatedOnly`: only keys missing a value in one of those languages.
    public static func export(_ table: StringTable, languages: [String]? = nil, untranslatedOnly: Bool = false) -> String {
        var columns = [table.baseLanguage]
        for language in languages ?? table.allLanguages where !columns.contains(language) { columns.append(language) }
        let targets = columns.count > 1 ? Array(columns.dropFirst()) : columns
        var lines = [(["key", "comment"] + columns).map(DataTableCSV.escape).joined(separator: ",")]
        for entry in table.strings where !entry.key.isEmpty {
            if untranslatedOnly, targets.allSatisfy({ entry.isTranslated($0) }) { continue }
            if entry.isPlural {
                var categories = Set<PluralCategory>()
                for language in columns {
                    switch entry.values[language] {
                    case .plural(let forms)?: categories.formUnion(forms.keys)
                    case .text?: categories.insert(.other)
                    case nil: break
                    }
                    categories.formUnion(PluralRules.categories(for: language))
                }
                for category in categories.sorted() {
                    let cells = columns.map { language -> String in
                        switch entry.values[language] {
                        case .plural(let forms)?: return forms[category] ?? ""
                        case .text(let text)?: return category == .other ? text : ""
                        case nil: return ""
                        }
                    }
                    let row = ["\(entry.key)\(pluralSeparator)\(category.rawValue)", category == categories.sorted().first ? entry.comment : ""] + cells
                    lines.append(row.map(DataTableCSV.escape).joined(separator: ","))
                }
            } else {
                let cells = columns.map { entry.values[$0]?.displayText ?? "" }
                lines.append(([entry.key, entry.comment] + cells).map(DataTableCSV.escape).joined(separator: ","))
            }
        }
        return lines.joined(separator: "\n") + "\n"
    }

    /// What an import did.
    public struct Report: Codable, Equatable, Sendable {
        /// Keys the CSV added to the table.
        public var added: [String] = []
        /// Cells that changed.
        public var updatedCells = 0
        /// Languages the CSV added to the table.
        public var addedLanguages: [String] = []
        public var warnings: [String] = []
        public init() {}
    }

    /// Reads `csv` (as written by `export`, or any CSV with a `key` header and language
    /// columns; a `comment` column is optional) into `table`.
    public static func importing(_ csv: String, into table: StringTable, mode: Mode = .merge) throws -> (table: StringTable, report: Report) {
        let records = try DataTableCSV.parse(csv)
        guard let header = records.first else { throw StringTableError("CSV: no header line") }
        let names = header.map { $0.trimmingCharacters(in: .whitespaces) }
        var report = Report()
        var keyColumn = names.firstIndex { $0.lowercased() == "key" || $0.lowercased() == "id" }
        if keyColumn == nil {
            keyColumn = 0
            report.warnings.append("no 'key' header; using the first column '\(names.first ?? "")' as the key")
        }
        let commentColumn = names.firstIndex { $0.lowercased() == "comment" || $0.lowercased() == "comments" || $0.lowercased() == "note" }
        var languageColumns: [(index: Int, language: String)] = []
        for (i, name) in names.enumerated() where i != keyColumn && i != commentColumn {
            if name.isEmpty { report.warnings.append("column \(i + 1) has no header; skipped"); continue }
            guard StringTable.isLanguageCode(name) else { report.warnings.append("column '\(name)' isn't a language code; skipped"); continue }
            languageColumns.append((i, name))
        }
        var result = table
        if mode == .replace { result.strings = [] }
        for (_, language) in languageColumns where !result.allLanguages.contains(language) {
            result.languages.append(language)
            report.addedLanguages.append(language)
        }
        // Cells by key, collecting plural forms.
        var order: [String] = []
        var comments: [String: String] = [:]
        var texts: [String: [String: String]] = [:]
        var plurals: [String: [String: [PluralCategory: String]]] = [:]
        for (n, fields) in records.dropFirst().enumerated() {
            let line = n + 2
            if fields.count != names.count { report.warnings.append("line \(line): \(fields.count) fields, the header has \(names.count)") }
            let raw = keyColumn! < fields.count ? fields[keyColumn!].trimmingCharacters(in: .whitespaces) : ""
            guard !raw.isEmpty else {
                if fields.contains(where: { !$0.isEmpty }) { report.warnings.append("line \(line): no key; skipped") }
                continue
            }
            var key = raw
            var category: PluralCategory?
            if let mark = raw.lastIndex(of: pluralSeparator), let parsed = PluralCategory(rawValue: String(raw[raw.index(after: mark)...])) {
                key = String(raw[..<mark])
                category = parsed
            }
            if !order.contains(key) { order.append(key) }
            if let commentColumn, commentColumn < fields.count, !fields[commentColumn].isEmpty { comments[key] = fields[commentColumn] }
            for (index, language) in languageColumns where index < fields.count {
                let text = fields[index]
                if let category {
                    if !text.isEmpty { plurals[key, default: [:]][language, default: [:]][category] = text }
                } else if !text.isEmpty {
                    texts[key, default: [:]][language] = text
                }
            }
        }
        for key in order {
            var values: [String: LocalizedValue] = [:]
            for (language, text) in texts[key] ?? [:] { values[language] = .text(text) }
            for (language, forms) in plurals[key] ?? [:] { values[language] = .plural(forms) }
            if let i = result.index(of: key) {
                if let comment = comments[key], result.strings[i].comment != comment { result.strings[i].comment = comment }
                for (language, value) in values where result.strings[i].values[language] != value {
                    result.strings[i].values[language] = value
                    report.updatedCells += 1
                }
            } else {
                result.strings.append(StringTableEntry(key: key, comment: comments[key] ?? "", values: values))
                if mode == .merge || table.index(of: key) == nil { report.added.append(key) }
                report.updatedCells += values.count
            }
        }
        return (result, report)
    }
}

// MARK: Importer

/// Imports `.strings` files: checks that they decode and warns about their problems (see
/// `StringTable.validate`). A string table has no objects; `AssetDatabase.loadLocalization`
/// reads every one into `Localization.current`, again whenever one is reimported (games
/// playing a scene follow the files as they change). A cooked game keeps the file as it is.
public struct StringTableImporter: AssetImporter {
    public init() {}

    public var name: String { "strings" }
    public var fileExtensions: [String] { ["strings"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let table: StringTable
        do { table = try StringTable.decode(context.data()) } catch {
            throw AssetError.unreadable("not a string table: \(error)")
        }
        for issue in table.validate() { context.warn(issue.description) }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    /// Writes `table` to a new `.strings` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createStringTable(_ table: StringTable, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try table.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Whether `id` is a `.strings` file.
    public func isStringTable(_ id: AssetID) -> Bool { record(id)?.importer == StringTableImporter().name }

    /// The contents of the `.strings` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func stringTableContents(of id: AssetID) -> StringTable? {
        guard isStringTable(id), let data = try? fileData(of: id) else { return nil }
        return try? StringTable.decode(data)
    }

    /// Overwrites the `.strings` asset `id` and reimports it. Returns the import's warnings.
    @discardableResult
    public func writeStringTable(_ table: StringTable, to id: AssetID) throws -> [String] {
        guard let path = path(of: id) else { throw AssetError.noSuchAsset(id.description) }
        try table.fileData().write(to: project.url(forAssetPath: path), options: .engineAtomic)
        let report = refresh()
        return report.warnings.filter { $0.hasPrefix(path + ": ") }.map { String($0.dropFirst(path.count + 2)) }
            + report.errors.filter { $0.path == path }.map { "import failed: \($0.message)" }
    }

    /// Every `.strings` asset, by path.
    public var stringTableIDs: [AssetID] {
        records.values.filter { $0.importer == StringTableImporter().name }.sorted { $0.path < $1.path }.map(\.id)
    }

    /// A font file a table names, as a file URL: a path under `Assets/` or an absolute path (nil
    /// when it doesn't exist, or in a cooked pack, which has no font files).
    public func fontFileURL(_ font: String) -> URL? {
        guard !font.isEmpty else { return nil }
        let url = font.hasPrefix("/") ? URL(fileURLWithPath: font)
            : pack == nil ? project.url(forAssetPath: font.hasPrefix("Assets/") ? String(font.dropFirst(7)) : font) : nil
        guard let url, FileManager.default.fileExists(atPath: url.path) else { return nil }
        return url
    }

    /// Problems with `table`, with its font files checked against the project.
    public func stringTableIssues(_ table: StringTable) -> [StringTableIssue] {
        table.validate(fontExists: { [unowned self] in fontFileURL($0) != nil })
    }

    /// Every `.strings` file merged: the tables by language, the base language (the first
    /// file's), fallback font files by language, and warnings about keys more than one file
    /// has (the first file by path wins) or files with another base language.
    public func mergedStringTables() -> (tables: [String: [String: LocalizedValue]], baseLanguage: String, fonts: [String: [String]], warnings: [String]) {
        var tables: [String: [String: LocalizedValue]] = [:]
        var fonts: [String: [String]] = [:]
        var warnings: [String] = []
        var base: String?
        var owner: [String: String] = [:]
        for id in stringTableIDs {
            guard let table = stringTableContents(of: id) else { continue }
            let path = self.path(of: id) ?? id.description
            if base == nil { base = table.baseLanguage } else if Localization.normalize(table.baseLanguage) != Localization.normalize(base!) {
                warnings.append("\(path): base language \(table.baseLanguage) differs from \(base!) (the first file's)")
            }
            for entry in table.strings where !entry.key.isEmpty {
                if let first = owner[entry.key], first != path {
                    warnings.append("\(path): '\(entry.key)' is also in \(first), which wins")
                    continue
                }
                owner[entry.key] = path
            }
            for (language, values) in table.localizationTables {
                for (key, value) in values where owner[key] == path && tables[language]?[key] == nil {
                    tables[language, default: [:]][key] = value
                }
            }
            for (language, font) in table.fonts.sorted(by: { $0.key < $1.key }) {
                guard let url = fontFileURL(font) else { continue }
                let code = Localization.normalize(language)
                if !(fonts[code] ?? []).contains(url.path) { fonts[code, default: []].append(url.path) }
            }
        }
        return (tables, Localization.normalize(base ?? "en"), fonts, warnings)
    }

    /// Loads every `.strings` file into `localization` (default `Localization.current`),
    /// replacing what it had, and picks the system's language among them unless the game
    /// chose one (`Localization.setLanguage`). Returns the merge warnings.
    @discardableResult
    public func loadLocalization(into localization: Localization = .current) -> [String] {
        // A project without string tables leaves the strings game code set alone.
        if stringTableIDs.isEmpty && localizationRevision == nil {
            localizationRevision = stringTablesRevision
            return []
        }
        let merged = mergedStringTables()
        localization.replaceAll(merged.tables, baseLanguage: merged.baseLanguage, fallbackFonts: merged.fonts)
        localization.useSystemLanguage()
        localizationRevision = stringTablesRevision
        return merged.warnings
    }

    /// Reloads `Localization.current` when a `.strings` file was added, changed or removed since
    /// the last `loadLocalization` (hot reload; cheap when nothing changed). Returns whether it did.
    @discardableResult
    public func updateLocalization(_ localization: Localization = .current) -> Bool {
        guard localizationCheckedAt != revision else { return false }
        localizationCheckedAt = revision
        let current = stringTablesRevision
        guard current != localizationRevision else { return false }
        loadLocalization(into: localization)
        return true
    }

    /// A number that changes whenever a `.strings` file is imported, added or removed.
    var stringTablesRevision: Int {
        stringTableIDs.reduce(stringTableIDs.count) { $0 &* 31 &+ revision(of: $1) }
    }

    // MARK: Checking keys

    /// What the project's string tables say about `keys` that builder content names (Dialogue
    /// lines, UI text, Timeline subtitles): a key no `.strings` file has (missing), and keys
    /// a language of the tables doesn't translate (one warning per language). Nothing when
    /// the project has no string tables (it isn't localized).
    public func localizationIssues(keys: [String]) -> [String] {
        let wanted = keys.filter { !$0.isEmpty }
        guard !wanted.isEmpty, !stringTableIDs.isEmpty else { return [] }
        let merged = mergedStringTables()
        var languages = Set(merged.tables.keys)
        languages.insert(merged.baseLanguage)
        for id in stringTableIDs { for language in stringTableContents(of: id)?.languages ?? [] { languages.insert(Localization.normalize(language)) } }
        var issues: [String] = []
        var seen = Set<String>()
        var missing: [String] = []
        var untranslated: [String: [String]] = [:]
        for key in wanted where seen.insert(key).inserted {
            let present = languages.filter { merged.tables[$0]?[key].map { !$0.isEmpty } ?? false }
            if present.isEmpty { missing.append(key); continue }
            for language in languages.sorted() where !present.contains(language) { untranslated[language, default: []].append(key) }
        }
        for key in missing { issues.append("no string table has the key '\(key)' (the text written here shows)") }
        for language in untranslated.keys.sorted() {
            let list = untranslated[language]!
            let shown = list.prefix(5).map { "'\($0)'" }.joined(separator: ", ") + (list.count > 5 ? "…" : "")
            issues.append("\(list.count) key\(list.count == 1 ? " isn't" : "s aren't") translated into \(language): \(shown)")
        }
        return issues
    }
}

extension World {
    /// Adds the system that keeps `Localization.current` in step with the project's `.strings`
    /// files (loads them now, reloads when one changes). `ScenePlayback` adds it.
    @MainActor public func addLocalizationSystem(assets: @escaping () -> AssetDatabase?) {
        removeSystem(named: Self.localizationSystemName)
        assets()?.loadLocalization()
        addSystem(Self.localizationSystemName, stage: .update) { _ in assets()?.updateLocalization() }
    }

    @MainActor public func removeLocalizationSystem() { removeSystem(named: Self.localizationSystemName) }

    public static let localizationSystemName = "builtin.localization"
}
