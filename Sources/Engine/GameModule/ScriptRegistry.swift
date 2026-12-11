import EngineViewport
import EngineKit
import EngineGameUI
#if !os(WASI)
import Foundation

// Finds a game target's `Script` types and writes `ScriptRegistry.generated.swift` into the
// target's folder: a second entry point (`GameModuleABI.scriptsEntryPoint`) that registers each
// one with `game.discoveredScript(X.self)`, so scripts need no hand-written registration. Hosts
// regenerate it before every build (editor reloads, `GameRunner`, Build Game, `script.new`) and
// call it after the main entry point; a target can be nothing but scripts (see GameModule.swift).
//
// The scan is textual, not a compiler pass: comments and string literals are blanked, then
// every top-level `struct` / `class` / `enum` / `actor` / `extension` whose inheritance clause
// names `Script` (or a protocol in the target that refines it) is a script. Generic, nested,
// local and `private` / `fileprivate` types are skipped with a note (the generated file can't
// name them); so is anything only reachable through a typealias or a superclass.

/// Generates a game target's script registration (see the notes at the top of the file).
public enum ScriptRegistry {
    /// The generated file's name, in the game target's folder.
    public static let fileName = "ScriptRegistry.generated.swift"

    /// A type the scan found but can't register, and why.
    public struct Skipped: Equatable, Sendable, CustomStringConvertible {
        public var name: String
        public var reason: String
        /// The file it was found in (its name), when known.
        public var file: String?

        public init(name: String, reason: String, file: String? = nil) {
            self.name = name
            self.reason = reason
            self.file = file
        }

        public var description: String { "\(name)\(file.map { " (\($0))" } ?? ""): \(reason)" }
    }

    /// What a scan found.
    public struct Scan: Equatable, Sendable {
        /// The script types to register, sorted, without duplicates.
        public var scripts: [String] = []
        /// Script types left out.
        public var skipped: [Skipped] = []

        public init(scripts: [String] = [], skipped: [Skipped] = []) {
            self.scripts = scripts
            self.skipped = skipped
        }
    }

    /// A type declaration or extension the scanner saw.
    struct Declaration: Equatable {
        var keyword: String
        /// As written (`Outer.Inner` for an extension of a nested type).
        var name: String
        var inherits: [String]
        var generic: Bool
        /// Inside another type's or a function's braces.
        var nested: Bool
        var isPrivate: Bool
        var file: String?
    }

    // MARK: Scanning

    /// The script types declared in `sources` (file name → text), as one target.
    public static func scan(_ sources: [(name: String, text: String)]) -> Scan {
        let declarations = sources.flatMap { declarations(in: $0.text, file: $0.name) }
        // Protocols that refine Script (transitively) count like Script.
        var scriptProtocols: Set<String> = ["Script", "Engine.Script"]
        var grew = true
        while grew {
            grew = false
            for declaration in declarations where declaration.keyword == "protocol" && !scriptProtocols.contains(declaration.name) {
                if declaration.inherits.contains(where: scriptProtocols.contains) {
                    scriptProtocols.insert(declaration.name)
                    grew = true
                }
            }
        }
        let generics = Set(declarations.filter { $0.keyword != "extension" && $0.keyword != "protocol" && $0.generic && !$0.nested }.map(\.name))
        var scripts = Set<String>()
        var skipped: [Skipped] = []
        for declaration in declarations where declaration.keyword != "protocol" {
            guard declaration.inherits.contains(where: scriptProtocols.contains) else { continue }
            let name = declaration.name
            func skip(_ reason: String) {
                if !skipped.contains(where: { $0.name == name && $0.reason == reason }) {
                    skipped.append(Skipped(name: name, reason: reason, file: declaration.file))
                }
            }
            if declaration.nested || name.contains(".") {
                skip("nested or local type: register it by hand with game.script(\(name).self)")
            } else if declaration.generic || generics.contains(name) {
                skip("generic type: register a concrete specialization by hand")
            } else if declaration.isPrivate {
                skip("private or fileprivate: make it internal or public to have it registered")
            } else {
                scripts.insert(name)
            }
        }
        skipped.removeAll { scripts.contains($0.name) }
        return Scan(scripts: scripts.sorted(), skipped: skipped)
    }

    /// The script types declared in one file's text.
    public static func scan(_ text: String) -> Scan { scan([(name: "", text: text)]) }

    /// The declarations in `text`, comments and strings ignored.
    static func declarations(in text: String, file: String? = nil) -> [Declaration] {
        let code = Array(blankingCommentsAndStrings(text).unicodeScalars)
        let keywords: Set<String> = ["struct", "class", "enum", "actor", "extension", "protocol"]
        let privacy: Set<String> = ["private", "fileprivate"]
        var result: [Declaration] = []
        // What each open brace belongs to: true for a type or extension body.
        var scopes: [Bool] = []
        // Braces of the declaration being read wait for it.
        var pending: Bool?
        var statementWords: [String] = []
        var index = 0
        func isIdentifier(_ scalar: Unicode.Scalar) -> Bool {
            scalar == "_" || CharacterSet.alphanumerics.contains(scalar)
        }
        func skipSpace() {
            while index < code.count, CharacterSet.whitespacesAndNewlines.contains(code[index]) { index += 1 }
        }
        func readWord() -> String {
            var word = ""
            while index < code.count, isIdentifier(code[index]) || code[index] == "`" {
                if code[index] != "`" { word.unicodeScalars.append(code[index]) }
                index += 1
            }
            return word
        }
        while index < code.count {
            let scalar = code[index]
            if scalar == "{" {
                scopes.append(pending ?? false)
                pending = nil
                statementWords = []
                index += 1
            } else if scalar == "}" {
                if !scopes.isEmpty { scopes.removeLast() }
                statementWords = []
                index += 1
            } else if scalar == ";" || scalar == "\n" {
                statementWords = []
                index += 1
            } else if isIdentifier(scalar) {
                // A word starts here only after a non-identifier (and not after `.` or `#`).
                let previous = index > 0 ? code[index - 1] : " "
                let word = readWord()
                guard !isIdentifier(previous), previous != ".", previous != "#", previous != "@" else { continue }
                guard keywords.contains(word) else {
                    statementWords.append(word)
                    continue
                }
                // `class func` / `class var` are members, not types.
                let save = index
                skipSpace()
                let nameStart = index
                // `actor.run()`, `x = enum` …: not a declaration.
                guard nameStart > save, nameStart < code.count, isIdentifier(code[nameStart]) || code[nameStart] == "`" else {
                    index = save
                    statementWords.append(word)
                    continue
                }
                var name = ""
                while index < code.count, isIdentifier(code[index]) || code[index] == "." || code[index] == "`" {
                    if code[index] != "`" { name.unicodeScalars.append(code[index]) }
                    index += 1
                }
                let memberWords: Set<String> = ["func", "var", "let", "subscript", "init", "deinit", "static", "override",
                                                "final", "public", "private", "fileprivate", "internal", "open", "convenience", "required"]
                if name.isEmpty || (word == "class" && memberWords.contains(name)) {
                    index = save
                    statementWords.append(word)
                    continue
                }
                var generic = false
                skipSpace()
                if index < code.count, code[index] == "<" {
                    generic = true
                    var depth = 0
                    while index < code.count {
                        if code[index] == "<" { depth += 1 }
                        if code[index] == ">" { depth -= 1; if depth == 0 { index += 1; break } }
                        index += 1
                    }
                }
                // The inheritance clause and where clause, up to the body's brace.
                var clause = ""
                while index < code.count, code[index] != "{", code[index] != "}", code[index] != ";" {
                    clause.unicodeScalars.append(code[index])
                    index += 1
                }
                var inherits: [String] = []
                if let colon = clause.firstIndex(of: ":") {
                    var list = String(clause[clause.index(after: colon)...])
                    if let whereRange = list.range(of: #"\bwhere\b"#, options: .regularExpression) {
                        // A `where` clause on an extension makes it conditional: not every specialization.
                        if word == "extension" { generic = true }
                        list = String(list[..<whereRange.lowerBound])
                    }
                    inherits = splitInheritance(list)
                } else if clause.range(of: #"\bwhere\b"#, options: .regularExpression) != nil, word == "extension" {
                    generic = true
                }
                let nested = !scopes.isEmpty
                let isPrivate = statementWords.contains(where: privacy.contains)
                result.append(Declaration(keyword: word, name: name, inherits: inherits, generic: generic, nested: nested,
                                          isPrivate: isPrivate, file: file))
                pending = true
                statementWords = []
            } else {
                index += 1
            }
        }
        return result
    }

    /// `Equatable, Script & Sendable, Engine.Script` → each name, generics dropped.
    static func splitInheritance(_ list: String) -> [String] {
        var parts: [String] = []
        var current = ""
        var depth = 0
        for character in list {
            if "<([".contains(character) { depth += 1 }
            if ">)]".contains(character) { depth -= 1 }
            if depth == 0, character == "," || character == "&" {
                parts.append(current)
                current = ""
            } else {
                current.append(character)
            }
        }
        parts.append(current)
        return parts.compactMap { part in
            // Attributes such as `@MainActor` or `@unchecked` come first.
            var words = part.split(whereSeparator: { $0 == " " || $0 == "\n" || $0 == "\t" }).map(String.init)
            while let first = words.first, first.hasPrefix("@") { words.removeFirst() }
            guard var name = words.first else { return nil }
            if let angle = name.firstIndex(of: "<") { name = String(name[..<angle]) }
            return name.isEmpty ? nil : name
        }
    }

    /// `text` with comments and string literals replaced by spaces (newlines kept).
    static func blankingCommentsAndStrings(_ text: String) -> String {
        let scalars = Array(text.unicodeScalars)
        var out = String.UnicodeScalarView()
        out.reserveCapacity(scalars.count)
        var index = 0
        func blank(_ scalar: Unicode.Scalar) { out.append(scalar == "\n" ? "\n" : " ") }
        func starts(_ literal: String, at position: Int) -> Bool {
            var position = position
            for scalar in literal.unicodeScalars {
                guard position < scalars.count, scalars[position] == scalar else { return false }
                position += 1
            }
            return true
        }
        while index < scalars.count {
            if starts("//", at: index) {
                while index < scalars.count, scalars[index] != "\n" { blank(scalars[index]); index += 1 }
            } else if starts("/*", at: index) {
                var depth = 0
                while index < scalars.count {
                    if starts("/*", at: index) { depth += 1; blank("/"); blank("*"); index += 2; continue }
                    if starts("*/", at: index) {
                        depth -= 1; blank("*"); blank("/"); index += 2
                        if depth == 0 { break }
                        continue
                    }
                    blank(scalars[index]); index += 1
                }
            } else if scalars[index] == "#" || scalars[index] == "\"" {
                // A string literal, raw (`#"…"#`) or multi-line (`"""…"""`).
                var hashes = 0
                var position = index
                while position < scalars.count, scalars[position] == "#" { hashes += 1; position += 1 }
                guard position < scalars.count, scalars[position] == "\"" else {
                    out.append(scalars[index]); index += 1
                    continue
                }
                let multiline = starts("\"\"\"", at: position)
                let quote = multiline ? "\"\"\"" : "\""
                let close = quote + String(repeating: "#", count: hashes)
                for _ in index..<(position + quote.unicodeScalars.count) { blank(" ") }
                index = position + quote.unicodeScalars.count
                while index < scalars.count {
                    if hashes == 0, scalars[index] == "\\" {
                        blank(scalars[index]); index += 1
                        if index < scalars.count { blank(scalars[index]); index += 1 }
                        continue
                    }
                    if starts(close, at: index) {
                        for _ in close.unicodeScalars { blank(" ") }
                        index += close.unicodeScalars.count
                        break
                    }
                    if !multiline, scalars[index] == "\n" { break }  // unterminated: stop at the line's end
                    blank(scalars[index]); index += 1
                }
            } else {
                out.append(scalars[index]); index += 1
            }
        }
        return String(out)
    }

    // MARK: Generating

    /// The generated file for `target` registering `scan`'s scripts.
    public static func source(for scan: Scan, target: String) -> String {
        var text = """
            // Generated by Acro (ScriptRegistry) before every build of \(target). Don't edit: it is
            // rewritten from the target's `Script` types. Hand-written registration (game.script) wins:
            // a type registered there already is skipped here.
            import Engine

            @_cdecl("\(GameModuleABI.scriptsEntryPoint)")
            public func acroRegisterDiscoveredScripts(_ module: UnsafeMutableRawPointer) -> Int32 {
                GameModule.register(module) { game in
                    if game.name.isEmpty { game.name = \(literal(target)) }

            """
        for script in scan.scripts { text += "        game.discoveredScript(\(script).self)\n" }
        text += "    }\n}\n"
        if !scan.skipped.isEmpty {
            text += "\n// Not registered (do it in the module's entry point, or change the type):\n"
            for skipped in scan.skipped { text += "// - \(skipped)\n" }
        }
        return text
    }

    static func literal(_ string: String) -> String {
        "\"" + string.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"") + "\""
    }

    /// What `update(folder:target:)` did.
    public struct Update: Equatable, Sendable {
        /// The generated file (nil when none was needed: no scripts and no earlier file).
        public var file: URL?
        /// Whether the file was written (its contents changed).
        public var changed: Bool
        public var scan: Scan
    }

    /// The Swift files under `folder` except the generated one, sorted.
    public static func sourceFiles(in folder: URL) -> [URL] {
        guard let enumerator = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: [.isRegularFileKey],
                                                              options: [.skipsHiddenFiles]) else { return [] }
        var files: [URL] = []
        for case let url as URL in enumerator where url.pathExtension == "swift" && url.lastPathComponent != fileName {
            files.append(url)
        }
        return files.sorted { $0.path < $1.path }
    }

    /// Scans the target's folder and writes `fileName` there when its contents change. Without
    /// scripts no file is created (an existing one is rewritten to register none).
    @discardableResult
    public static func update(folder: URL, target: String) throws -> Update {
        let sources = sourceFiles(in: folder).compactMap { url -> (name: String, text: String)? in
            (try? String(contentsOf: url, encoding: .utf8)).map { (url.lastPathComponent, $0) }
        }
        let scan = scan(sources)
        let file = folder.appendingPathComponent(fileName)
        let exists = FileManager.default.fileExists(atPath: file.path)
        guard exists || !scan.scripts.isEmpty else { return Update(file: nil, changed: false, scan: scan) }
        let text = source(for: scan, target: target)
        if exists, let old = try? String(contentsOf: file, encoding: .utf8), old == text {
            return Update(file: file, changed: false, scan: scan)
        }
        try Data(text.utf8).write(to: file, options: .atomic)
        return Update(file: file, changed: true, scan: scan)
    }

    /// Whether `path` is a generated registry (hosts watching sources ignore its writes).
    public static func isGenerated(_ path: String) -> Bool {
        path.hasSuffix("/" + fileName) || path == fileName
    }
}

extension GameModuleBuilder {
    /// Regenerates the game target's `ScriptRegistry.generated.swift` (see ScriptRegistry.swift).
    /// Call before building; writes only when the contents change.
    @discardableResult
    public func updateScriptRegistry() throws -> ScriptRegistry.Update {
        try ScriptRegistry.update(folder: targetFolder, target: target)
    }

    /// The game target's source folder (from `swift package describe` when cached, else
    /// `Sources/<target>`), where the script registry goes.
    public var targetFolder: URL { URL(fileURLWithPath: sourceFolder(of: target), isDirectory: true) }
}
#endif
