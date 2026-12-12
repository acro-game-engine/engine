import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineText

// Localization (roadmap 4C): plural rules, `Localization` lookups and fallback, `.strings`
// tables (validation, editing, CSV for translators), the importer and `AssetDatabase` loading,
// key checks for builder content and per-language fallback fonts. Tests use keys starting
// "loc4c." and their own `Localization` where they can, so they don't disturb other suites
// that read `Localization.current`.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("Loc4CTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "Loc4C")
}

private let menuTable = """
{
  "baseLanguage": "en",
  "languages": ["en", "fr", "ru"],
  "strings": [
    {"key": "loc4c.play", "comment": "Main menu, keep it short", "values": {"en": "Play", "fr": "Jouer", "ru": "Играть"}},
    {"key": "loc4c.items", "values": {
      "en": {"one": "{count} item", "other": "{count} items"},
      "fr": {"one": "{count} objet", "many": "{count} d'objets", "other": "{count} objets"},
      "ru": {"one": "{count} предмет", "few": "{count} предмета", "many": "{count} предметов", "other": "{count} предмета"}}},
    {"key": "loc4c.greet", "values": {"en": "Hello, {name}!", "fr": "Bonjour, {name} !"}}
  ]
}
"""

@Suite struct LocalizationPluralTests {
    @Test func englishAndGermanicLanguages() {
        #expect(PluralRules.category(for: 1, language: "en") == .one)
        #expect(PluralRules.category(for: 0, language: "en") == .other)
        #expect(PluralRules.category(for: 2, language: "de") == .other)
        // "1.0" shows a fraction digit, so it is plural in English.
        #expect(PluralRules.category(forText: "1.0", language: "en") == .other)
        #expect(PluralRules.category(forText: "1", language: "en-GB") == .one)
        #expect(PluralRules.categories(for: "en") == [.one, .other])
    }

    @Test func frenchAndPortugueseTreatZeroAsSingular() {
        #expect(PluralRules.category(for: 0, language: "fr") == .one)
        #expect(PluralRules.category(for: 1.5, language: "fr") == .one)
        #expect(PluralRules.category(for: 2, language: "fr") == .other)
        #expect(PluralRules.category(for: 1_000_000, language: "fr") == .many)
        #expect(PluralRules.category(for: 0, language: "pt-BR") == .one)
        #expect(PluralRules.category(for: 0, language: "pt-PT") == .other)
        #expect(PluralRules.category(for: 0, language: "es") == .other)
    }

    @Test func slavicLanguages() {
        for (n, expected) in [(1, PluralCategory.one), (2, .few), (4, .few), (5, .many), (11, .many), (12, .many), (21, .one), (22, .few), (25, .many), (111, .many)] {
            #expect(PluralRules.category(for: Double(n), language: "ru") == expected, "ru \(n)")
            #expect(PluralRules.category(for: Double(n), language: "uk") == expected, "uk \(n)")
        }
        #expect(PluralRules.category(for: 1.5, language: "ru") == .other)
        #expect(PluralRules.category(for: 1, language: "pl") == .one)
        #expect(PluralRules.category(for: 21, language: "pl") == .many)
        #expect(PluralRules.category(for: 22, language: "pl") == .few)
        #expect(PluralRules.category(for: 3, language: "cs") == .few)
        #expect(PluralRules.category(for: 5, language: "cs") == .other)
        #expect(PluralRules.category(for: 1.5, language: "cs") == .many)
        #expect(PluralRules.category(for: 21, language: "hr") == .one)
        #expect(PluralRules.category(for: 102, language: "sl") == .two)
    }

    @Test func arabicHebrewAndLanguagesWithoutPlurals() {
        #expect(PluralRules.category(for: 0, language: "ar") == .zero)
        #expect(PluralRules.category(for: 1, language: "ar") == .one)
        #expect(PluralRules.category(for: 2, language: "ar") == .two)
        #expect(PluralRules.category(for: 5, language: "ar") == .few)
        #expect(PluralRules.category(for: 11, language: "ar") == .many)
        #expect(PluralRules.category(for: 100, language: "ar") == .other)
        #expect(PluralRules.category(for: 2, language: "he") == .two)
        #expect(PluralRules.category(for: 1, language: "ja") == .other)
        #expect(PluralRules.category(for: 1, language: "zh-Hans") == .other)
        #expect(PluralRules.categories(for: "ko") == [.other])
        #expect(PluralRules.category(for: 0, language: "lv") == .zero)
        #expect(PluralRules.category(for: 21, language: "lv") == .one)
        #expect(PluralRules.category(for: 0, language: "hi") == .one)
    }
}

@Suite struct LocalizationLookupTests {
    private func sample() -> Localization {
        let loc = Localization(baseLanguage: "en", language: "en")
        loc.add(["loc4c.play": "Play", "loc4c.quit": "Quit", "loc4c.greet": "Hello, {name}!"], language: "en")
        loc.add(["loc4c.play": "Jouer", "loc4c.greet": "Bonjour, {name} !"], language: "fr")
        loc.add(["loc4c.play": "Jogar (BR)"], language: "pt_br")
        loc.add(["loc4c.play": "Jogar", "loc4c.quit": "Sair"], language: "pt")
        loc.add(["loc4c.items": LocalizedValue.plural([.one: "{count} objet", .many: "{count} d'objets", .other: "{count} objets"])], language: "fr")
        loc.add(["loc4c.items": LocalizedValue.plural([.one: "{count} item", .other: "{count} items"])], language: "en")
        return loc
    }

    @Test func fallsBackToTheParentThenTheBaseLanguage() {
        let loc = sample()
        loc.setLanguage("pt-BR")
        #expect(loc.language == "pt-BR")
        #expect(loc["loc4c.play"] == "Jogar (BR)")
        #expect(loc["loc4c.quit"] == "Sair")             // pt
        #expect(loc["loc4c.greet"] == "Hello, {name}!")  // en
        #expect(loc.fallbackChain(for: "zh-Hant-TW") == ["zh-Hant-TW", "zh-Hant", "zh", "en"])
        #expect(loc.text("loc4c.nothing") == nil)
        #expect(loc["loc4c.nothing"] == "loc4c.nothing")
        #expect(loc.string("loc4c.nothing", fallback: "Written") == "Written")
    }

    @Test func pluralsAndArguments() {
        let loc = sample()
        loc.setLanguage("fr")
        #expect(loc.text("loc4c.items", count: 0) == "0 objet")
        #expect(loc.text("loc4c.items", count: 3) == "3 objets")
        #expect(loc.text("loc4c.items", count: 2_000_000) == "2000000 d'objets")
        #expect(loc.text("loc4c.greet", arguments: ["name": "Ann"]) == "Bonjour, Ann !")
        loc.setLanguage("en")
        #expect(loc.text("loc4c.items", count: 1) == "1 item")
        #expect(loc.text("loc4c.items", count: 0) == "0 items")
        #expect(Localization.fill("{a} and {b} and {c}", ["a": "1", "b": "2"]) == "1 and 2 and {c}")
        #expect(Localization.placeholders(in: "{count} of {total}, {count}") == ["count", "total"])
    }

    @Test func switchingLanguageNotifiesListeners() {
        let loc = sample()
        var seen: [String] = []
        let id = loc.onChange { seen.append($0.language) }
        let before = loc.revision
        loc.setLanguage("fr")
        loc.setLanguage("fr")  // no change
        #expect(seen == ["fr"])
        #expect(loc.revision == before + 1)
        #expect(loc.languageIsExplicit)
        loc.removeListener(id)
        loc.setLanguage("en")
        #expect(seen == ["fr"])
        // An explicit choice isn't overridden by the system's language.
        #expect(loc.useSystemLanguage(["fr"]) == "en")
    }

    @Test func systemLanguageMatching() {
        #expect(Localization.normalize("pt_br") == "pt-BR")
        #expect(Localization.normalize("ZH-hant-tw") == "zh-Hant-TW")
        #expect(Localization.bestMatch(preferred: ["fr-CA", "en"], available: ["en", "fr"]) == "fr")
        #expect(Localization.bestMatch(preferred: ["pt"], available: ["en", "pt-BR"]) == "pt-BR")
        #expect(Localization.bestMatch(preferred: ["de"], available: ["en", "fr"]) == nil)
        let loc = Localization(baseLanguage: "en")
        loc.add(["loc4c.play": "Spielen"], language: "de")
        #expect(loc.useSystemLanguage(["de-AT", "en"]) == "de")
        #expect(loc.useSystemLanguage(["ja"]) == "en")
    }

    @Test func codeStringsWinOverFilesAndSurviveReloads() {
        let loc = Localization(baseLanguage: "en", language: "en")
        loc.replaceAll(["en": ["loc4c.play": .text("Play (file)"), "loc4c.quit": .text("Quit (file)")]])
        loc.add(["loc4c.play": "Play (code)"], language: "en")
        #expect(loc["loc4c.play"] == "Play (code)")
        loc.replaceAll(["en": ["loc4c.quit": .text("Quit (file 2)")]], baseLanguage: "en")
        #expect(loc["loc4c.play"] == "Play (code)")
        #expect(loc["loc4c.quit"] == "Quit (file 2)")
        loc.removeAll(source: Localization.codeSource)
        #expect(loc.text("loc4c.play") == nil)
    }
}

@Suite struct StringTableTests {
    @Test func decodesPluralsAndRoundTrips() throws {
        let table = try StringTable.decode(Data(menuTable.utf8))
        #expect(table.allLanguages == ["en", "fr", "ru"])
        #expect(table.entry("loc4c.items")?.isPlural == true)
        #expect(table.entry("loc4c.play")?.comment == "Main menu, keep it short")
        let again = try StringTable.decode(table.fileData())
        #expect(again == table)
        // Every key is optional.
        let empty = try StringTable.decode(Data("{}".utf8))
        #expect(empty.baseLanguage == "en" && empty.strings.isEmpty)
        #expect(throws: (any Error).self) { try StringTable.decode(Data(#"{"strings": [{"key": "a", "values": {"en": {"lots": "x"}}}]}"#.utf8)) }
    }

    @Test func validationReportsUntranslatedPluralsAndPlaceholders() throws {
        var table = try StringTable.decode(Data(menuTable.utf8))
        table.strings.append(StringTableEntry(key: "loc4c.play", texts: ["en": "Again"]))
        table.strings.append(StringTableEntry(key: "loc4c.noBase", texts: ["fr": "Seulement"]))
        table.strings[2].values["fr"] = .text("Bonjour !")
        table.strings[1].values["ru"] = .plural([.one: "{count} предмет", .other: "{count} предмета"])
        table.fonts = ["ja": "Fonts/missing.ttf"]
        let issues = table.validate(fontExists: { _ in false }).map(\.description)
        #expect(issues.contains("'loc4c.play': the key is used twice; lookups find the first"))
        #expect(issues.contains("'loc4c.noBase' in en: no text in the base language"))
        #expect(issues.contains("'loc4c.greet' in fr: drops {name}"))
        #expect(issues.contains { $0.hasPrefix("'loc4c.items' in ru: the plural lacks few, many") })
        #expect(issues.contains { $0.hasPrefix("ru: 3 strings aren't translated") })
        #expect(issues.contains("ja: no font file 'Fonts/missing.ttf'"))
        #expect(issues.contains("ja: a font is set, but ja isn't one of the table's languages"))
        #expect(StringTable.isLanguageCode("zh-Hans-CN") && StringTable.isLanguageCode("pt_BR") && !StringTable.isLanguageCode("english"))
        #expect(table.untranslated(in: "ru") == ["loc4c.greet", "loc4c.play", "loc4c.noBase"])
    }

    @Test func editsApplyInOrder() throws {
        let table = try StringTable.decode(Data(menuTable.utf8))
        let edited = try table.applying(StringTableEdit(
            addLanguages: ["de"], fonts: ["de": "Fonts/de.ttf"], renameKeys: ["loc4c.play": "loc4c.start"],
            removeKeys: ["loc4c.greet"], strings: [StringTableEntry(key: "loc4c.quit", texts: ["en": "Quit"])],
            set: ["loc4c.start": ["de": .text("Spielen"), "fr": .text("")]]))
        #expect(edited.languages == ["en", "fr", "ru", "de"])
        #expect(edited.entry("loc4c.start")?.values["de"] == .text("Spielen"))
        #expect(edited.entry("loc4c.start")?.values["fr"] == nil)
        #expect(edited.entry("loc4c.greet") == nil)
        #expect(edited.strings.last?.key == "loc4c.quit")
        #expect(edited.fonts["de"] == "Fonts/de.ttf")
        #expect(throws: StringTableError.self) { try table.applying(StringTableEdit(removeLanguages: ["en"])) }
        #expect(throws: StringTableError.self) { try table.applying(StringTableEdit(renameKeys: ["loc4c.play": "loc4c.greet"])) }
    }

    @Test func csvRoundTripsQuotesCommasNewlinesAndPlurals() throws {
        var table = try StringTable.decode(Data(menuTable.utf8))
        table.strings.append(StringTableEntry(key: "loc4c.tricky", comment: "Has \"quotes\", commas\nand lines",
                                              texts: ["en": "Say \"hi\", then\nleave", "fr": " leading space"]))
        let csv = StringTableCSV.export(table)
        let lines = csv.split(separator: "\n", omittingEmptySubsequences: false)
        #expect(lines.first == "key,comment,en,fr,ru")
        #expect(csv.contains("loc4c.items#few,"))
        #expect(csv.contains("\"Say \"\"hi\"\", then\nleave\""))
        #expect(csv.contains("\" leading space\""))
        // Reading it back into an empty table gives the same strings.
        let (back, report) = try StringTableCSV.importing(csv, into: StringTable(baseLanguage: "en", languages: ["en"]), mode: .replace)
        #expect(report.warnings.isEmpty)
        #expect(Set(report.addedLanguages) == ["fr", "ru"])
        for entry in table.strings {
            #expect(back.entry(entry.key)?.comment == entry.comment, "\(entry.key)")
            for (language, value) in entry.values {
                // Plural forms a language doesn't use come back empty, so compare the forms there are.
                if case .plural(let forms) = value, case .plural(let read)? = back.entry(entry.key)?.values[language] {
                    #expect(read == forms.filter { !$0.value.isEmpty }, "\(entry.key) \(language)")
                } else {
                    #expect(back.entry(entry.key)?.values[language] == value, "\(entry.key) \(language)")
                }
            }
        }
    }

    @Test func csvFromTranslatorsMergesWithoutClearingCells() throws {
        let table = try StringTable.decode(Data(menuTable.utf8))
        let csv = "Key,Comment,en,de,fr\r\nloc4c.play,,Play,Spielen,\r\nloc4c.items#one,,,{count} Gegenstand,\r\nloc4c.items#other,,,{count} Gegenstände,\r\nloc4c.new,New one,New,Neu,\r\n,,,,\r\n"
        let (merged, report) = try StringTableCSV.importing(csv, into: table)
        #expect(report.addedLanguages == ["de"])
        #expect(report.added == ["loc4c.new"])
        #expect(merged.entry("loc4c.play")?.values["fr"] == .text("Jouer"))  // the empty cell kept it
        #expect(merged.entry("loc4c.play")?.values["de"] == .text("Spielen"))
        #expect(merged.entry("loc4c.items")?.values["de"] == .plural([.one: "{count} Gegenstand", .other: "{count} Gegenstände"]))
        #expect(merged.entry("loc4c.new")?.comment == "New one")
        #expect(throws: (any Error).self) { try StringTableCSV.importing("key,en\n\"open", into: table) }
        let odd = try StringTableCSV.importing("key,English Name,en\nloc4c.play,x,Play\n", into: table)
        #expect(odd.report.warnings == ["column 'English Name' isn't a language code; skipped"])
    }

    @Test func exportsOnlyWhatTranslatorsNeed() throws {
        let table = try StringTable.decode(Data(menuTable.utf8))
        let csv = StringTableCSV.export(table, languages: ["ru"], untranslatedOnly: true)
        #expect(csv.hasPrefix("key,comment,en,ru\n"))
        #expect(csv.contains("loc4c.greet,"))
        #expect(!csv.contains("loc4c.play,"))
    }
}

@MainActor
@Suite struct StringTableAssetTests {
    @Test func importsLoadsAndChecksKeys() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        assets.refresh()
        // A project without string tables isn't localized: no key warnings.
        #expect(assets.localizationIssues(keys: ["loc4c.play"]).isEmpty)
        let id = try assets.createStringTable(try StringTable.decode(Data(menuTable.utf8)), at: "Text/menu.strings")
        #expect(assets.isStringTable(id))
        #expect(assets.record(id)?.importError == nil)
        #expect(assets.stringTableContents(of: id)?.strings.count == 3)
        let extra = StringTable(baseLanguage: "en", languages: ["en"], strings: [
            StringTableEntry(key: "loc4c.play", texts: ["en": "Duplicate"]), StringTableEntry(key: "loc4c.quit", texts: ["en": "Quit"])])
        try assets.createStringTable(extra, at: "Text/zz.strings")

        let loc = Localization(baseLanguage: "en", language: "fr")
        let warnings = assets.loadLocalization(into: loc)
        #expect(warnings == ["Text/zz.strings: 'loc4c.play' is also in Text/menu.strings, which wins"])
        #expect(loc["loc4c.play"] == "Jouer")
        #expect(loc["loc4c.quit"] == "Quit")
        #expect(loc.text("loc4c.items", count: 2) == "2 objets")
        #expect(Set(loc.languages) == ["en", "fr", "ru"])

        let issues = assets.localizationIssues(keys: ["loc4c.play", "loc4c.greet", "loc4c.missing", "loc4c.quit"])
        #expect(issues.contains("no string table has the key 'loc4c.missing' (the text written here shows)"))
        #expect(issues.contains("2 keys aren't translated into ru: 'loc4c.greet', 'loc4c.quit'"))
        #expect(issues.contains("1 key isn't translated into fr: 'loc4c.quit'"))

        // Hot reload: changing a file changes the strings on the next update.
        #expect(!assets.updateLocalization(loc))
        var table = assets.stringTableContents(of: id)!
        table = try table.applying(StringTableEdit(set: ["loc4c.play": ["fr": .text("Lancer")]]))
        _ = try assets.writeStringTable(table, to: id)
        #expect(assets.updateLocalization(loc))
        #expect(loc["loc4c.play"] == "Lancer")
    }

    @Test func importerWarnsAboutProblems() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        assets.refresh()
        let table = StringTable(baseLanguage: "en", languages: ["en", "de"], strings: [StringTableEntry(key: "loc4c.a", texts: ["en": "A"])])
        let id = try assets.createStringTable(table, at: "a.strings")
        var changed = table
        changed.strings.append(StringTableEntry(key: "loc4c.b", texts: ["en": "B"]))
        let warnings = try assets.writeStringTable(changed, to: id)
        #expect(warnings.contains("de: 2 strings aren't translated: 'loc4c.a', 'loc4c.b'"))
        try Data("not json".utf8).write(to: project.url(forAssetPath: "bad.strings"))
        assets.refresh()
        #expect(assets.record(assets.id(forPath: "bad.strings")!)?.importError?.contains("not a string table") == true)
    }
}

@Suite struct LocalizationFontTests {
    @Test func languageFontsAreSearchedFirst() throws {
        #if os(macOS)
        let unicode = "/System/Library/Fonts/Supplemental/Arial Unicode.ttf"
        guard FileManager.default.fileExists(atPath: unicode) else { return }
        let font = try Font.bundledUI()
        let loc = Localization(baseLanguage: "en", language: "ja")
        loc.fallbackFonts = ["ja": [unicode]]
        font.localization = loc
        let han: Unicode.Scalar = "語"
        let (glyph, fallback) = font.glyphWithFallback(for: han)
        #expect(glyph != 0)
        // The Japanese font was added and is the one used, though the system list has Arial Unicode too.
        #expect(fallback > 0)
        #expect(font.resolve(fallback) === font.fallbacks[Int(fallback) - 1])
        let first = fallback
        // Another language without fonts of its own: the ordinary fallbacks; the index stays valid.
        loc.setLanguage("en")
        let (_, other) = font.glyphWithFallback(for: han)
        #expect(other > 0)
        #expect(font.fallbacks.indices.contains(Int(first) - 1))
        #endif
    }
}
