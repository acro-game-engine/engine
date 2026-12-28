import Foundation

/// What a build is doing, while it runs. `GameModuleBuilder.run` collects a command's output and
/// returns it at the end; a host that shows progress (the editor's status bar) also wants it live:
///
///     BuildOutput.$observer.withValue({ event in … }) { builder.buildModule(to: url) }
///
/// Everything run on that thread inside the closure reports to the observer: game module builds
/// and exports for every platform. The observer is called on background threads.
public enum BuildOutput {
    public enum Event: Sendable, Equatable {
        /// A line a build command printed (terminal colors included).
        case line(String)
        /// Which way the build goes, when that decides how long it takes: "swiftBuild" (SwiftPM
        /// instead of one `swiftc` call), "engine" (the engine is compiled too: minutes).
        case kind(String)
    }

    @TaskLocal public static var observer: (@Sendable (Event) -> Void)?

    static func report(_ event: Event) { observer?(event) }

    /// Reads `handle` to its end, reporting whole lines to the observer as they arrive.
    static func readToEnd(of handle: FileHandle) -> Data {
        guard let observer else { return handle.readDataToEndOfFile() }
        var all = Data(), lines = LineSplitter()
        while true {
            let chunk = handle.availableData
            if chunk.isEmpty { break }
            all.append(chunk)
            for line in lines.add(chunk) { observer(.line(line)) }
            // "Another instance of SwiftPM is already running…, waiting until that process has
            // finished execution..." has no line end until the wait is over.
            if chunk.suffix(3) == Data("...".utf8), let line = lines.finish() { observer(.line(line)) }
        }
        if let last = lines.finish() { observer(.line(last)) }
        return all
    }

    /// Cuts a stream of bytes into lines, at line feeds and carriage returns (progress lines
    /// rewritten in place). Empty lines are left out.
    struct LineSplitter {
        private var partial = Data()

        mutating func add(_ chunk: Data) -> [String] {
            var found: [String] = []
            for byte in chunk {
                if byte == 0x0A || byte == 0x0D {
                    if let line = finish() { found.append(line) }
                } else {
                    partial.append(byte)
                }
            }
            return found
        }

        mutating func finish() -> String? {
            guard !partial.isEmpty else { return nil }
            defer { partial.removeAll(keepingCapacity: true) }
            return String(decoding: partial, as: UTF8.self)
        }
    }
}

/// How far `swift build` says it is: "[312 / 1132] EngineRendering".
public struct BuildCount: Sendable, Equatable {
    public enum Phase: Sendable, Equatable {
        /// Downloading packages.
        case fetching
        /// Working out what to build.
        case planning
        /// Compiling and linking: the part whose count says how much of the build is done.
        case building
    }

    public var phase: Phase
    public var done: Int
    public var total: Int
    /// What is being built, or nil: "EngineRendering", or with SwiftPM's older build system
    /// "Compiling EngineRendering Sprite.swift", "Linking Game".
    public var item: String?
    /// "Compiling EngineRendering", "Linking Game".
    public var step: String {
        guard let item else { return "Compiling" }
        return item.prefixMatch(of: /(?:[A-Z][a-z]+ing|Write)\s/) == nil ? "Compiling \(item)" : item
    }

    public init(phase: Phase, done: Int, total: Int, item: String? = nil) {
        self.phase = phase
        self.done = done
        self.total = total
        self.item = item
    }

    /// Reads a line of SwiftPM's output; nil for a line without a count.
    public init?(line: String) {
        guard line.contains("/"), line.contains("[") else { return nil }
        let plain = line.contains("\u{1B}") ? line.replacing(/\u{1B}\[[0-9;]*[A-Za-z]/, with: "") : line
        guard let match = plain.prefixMatch(of: /\[([A-Za-z\- ]*?) ?(\d+) ?\/ ?(\d+)\] ?(.*)$/),
              let done = Int(match.2), let total = Int(match.3), total > 0, done <= total else { return nil }
        let label = match.1.lowercased(), rest = match.4.trimmingCharacters(in: .whitespaces)
        phase = rest.hasPrefix("Fetching") || rest.hasPrefix("Downloading") ? .fetching
            : label.isEmpty && !rest.hasPrefix("Planning") ? .building : .planning
        self.done = done
        self.total = total
        item = rest.isEmpty || phase != .building ? nil : rest
    }
}
