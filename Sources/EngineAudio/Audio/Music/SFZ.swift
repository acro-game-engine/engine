#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// SFZ (.sfz) reading in pure Swift, for turning an SFZ instrument into a music builder sampled
// instrument (`MusicSampler`), the way SoundFont.swift does for an `.sf2` preset. An SFZ file is
// text: headers (`<control>`, `<global>`, `<master>`, `<group>`, `<region>`) followed by
// `opcode=value` pairs. A region gets the opcodes of the global, master and group headers above
// it, then its own. `<control>` sets `default_path` (a folder in front of every sample),
// `note_offset` and `octave_offset`; `#define $NAME value` and `$NAME` substitution and
// `#include "file.sfz"` are handled before parsing.
//
// Played: sample, lokey / hikey / key, lovel / hivel, pitch_keycenter, pitch_keytrack (0 on a
// one-key region or a drum), tune, transpose, volume, pan, loop_mode / loop_start / loop_end
// (and loopmode / loopstart / loopend), offset / end (the file is cut), ampeg_attack / hold /
// decay / sustain / release. A WAV's own loop (its `smpl` chunk) is used when the region doesn't
// give one, and `pitch_keycenter=sample` reads the WAV's root note. Round robins (seq_length /
// seq_position) over the same keys and velocities become one zone with `roundRobin` takes;
// random layers (lorand / hirand) do too, played in turn instead of at random (with a warning).
// On a drum track each velocity range of a drum becomes a layer. Skipped with a warning:
// release-trigger regions (trigger=release). Everything else is listed in `unsupported`.

/// A parsed SFZ instrument.
public struct SFZInstrument: Sendable {
    /// One region: every opcode that applies to it (its headers' then its own).
    public struct Region: Equatable, Sendable {
        public var opcodes: [String: String]
        public init(opcodes: [String: String]) { self.opcodes = opcodes }

        public subscript(_ name: String) -> String? { opcodes[name] }

        func double(_ names: String...) -> Double? {
            for n in names { if let v = opcodes[n], let d = Double(v.trimmingCharacters(in: .whitespaces)) { return d } }
            return nil
        }
        func int(_ names: String...) -> Int? {
            for n in names { if let v = opcodes[n], let d = Double(v.trimmingCharacters(in: .whitespaces)) { return Int(d.rounded()) } }
            return nil
        }
    }

    public var regions: [Region]
    /// Things the parser skipped or didn't understand (unknown headers, a missing #include…).
    public var warnings: [String]
    /// `<control>` settings.
    public var defaultPath: String
    public var noteOffset: Int

    /// Opcodes the converter plays (all others land in `unsupported`).
    public static let supportedOpcodes: Set<String> = [
        "sample", "lokey", "hikey", "key", "lovel", "hivel", "pitch_keycenter", "pitch_keytrack", "tune", "pitch", "transpose", "volume", "pan",
        "loop_mode", "loopmode", "loop_start", "loopstart", "loop_end", "loopend", "offset", "end", "ampeg_attack", "ampeg_hold",
        "ampeg_decay", "ampeg_sustain", "ampeg_release", "trigger", "seq_length", "seq_position", "lorand", "hirand",
    ]

    /// Parses SFZ text. `include` returns the text of an `#include`d file (by its path as written,
    /// relative to the main file's folder), nil if it can't be read.
    public init(text: String, include: (String) -> String? = { _ in nil }) {
        var warnings: [String] = []
        var defines: [String: String] = [:]
        let expanded = Self.preprocess(text, defines: &defines, include: include, depth: 0, warnings: &warnings)
        var regions: [Region] = []
        var control: [String: String] = [:]
        var global: [String: String] = [:], master: [String: String] = [:], group: [String: String] = [:]
        var current: [String: String]? = nil
        var header = ""
        var ignoredHeaders = Set<String>()
        func close() {
            if header == "region", let r = current { regions.append(Region(opcodes: global.merging(master) { $1 }.merging(group) { $1 }.merging(r) { $1 })) }
            current = nil
        }
        for token in Self.tokens(expanded) {
            switch token {
            case .header(let name):
                close()
                header = name
                switch name {
                case "control": control = [:]
                case "global": global = [:]; master = [:]; group = [:]
                case "master": master = [:]; group = [:]
                case "group": group = [:]
                case "region": current = [:]
                default: ignoredHeaders.insert(name)
                }
            case .opcode(let key, let value):
                switch header {
                case "control": control[key] = value
                case "global": global[key] = value
                case "master": master[key] = value
                case "group": group[key] = value
                case "region": current?[key] = value
                case "": warnings.append("\(key)=\(value) before any header is ignored")
                default: break
                }
            }
        }
        close()
        for name in ignoredHeaders.sorted() { warnings.append("<\(name)> headers are ignored") }
        var path = (control["default_path"] ?? "").replacingOccurrences(of: "\\", with: "/")
        if !path.isEmpty && !path.hasSuffix("/") { path += "/" }
        self.regions = regions
        self.warnings = warnings
        defaultPath = path
        noteOffset = (Int(control["note_offset"] ?? "") ?? 0) + 12 * (Int(control["octave_offset"] ?? "") ?? 0)
    }

    // MARK: Text

    /// Expands `#include`s and `#define`s, and strips comments.
    static func preprocess(_ text: String, defines: inout [String: String], include: (String) -> String?, depth: Int, warnings: inout [String]) -> String {
        let clean = stripComments(text)
        var out = ""
        for rawLine in clean.split(separator: "\n", omittingEmptySubsequences: false) {
            var line = String(rawLine)
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.hasPrefix("#define") {
                let rest = trimmed.dropFirst("#define".count).trimmingCharacters(in: .whitespaces)
                let parts = rest.split(separator: " ", maxSplits: 1, omittingEmptySubsequences: true)
                if parts.count == 2, parts[0].hasPrefix("$") {
                    defines[String(parts[0])] = substitute(String(parts[1]).trimmingCharacters(in: .whitespaces), defines)
                } else {
                    warnings.append("can't read \"\(trimmed)\"")
                }
                continue
            }
            if trimmed.hasPrefix("#include") {
                let rest = substitute(trimmed.dropFirst("#include".count).trimmingCharacters(in: .whitespaces), defines)
                let name = rest.trimmingCharacters(in: CharacterSet(charactersIn: "\"' ")).replacingOccurrences(of: "\\", with: "/")
                if depth >= 16 {
                    warnings.append("#include \"\(name)\" is nested too deeply")
                } else if let included = include(name) {
                    out += preprocess(included, defines: &defines, include: include, depth: depth + 1, warnings: &warnings) + "\n"
                } else {
                    warnings.append("#include \"\(name)\" not found")
                }
                continue
            }
            if line.contains("$") { line = substitute(line, defines) }
            out += line + "\n"
        }
        return out
    }

    /// Replaces `$NAME`s with their definitions (longest names first, so $AB isn't read as $A).
    static func substitute(_ text: String, _ defines: [String: String]) -> String {
        guard text.contains("$"), !defines.isEmpty else { return text }
        var result = text
        for name in defines.keys.sorted(by: { $0.count > $1.count }) {
            result = result.replacingOccurrences(of: name, with: defines[name]!)
        }
        return result
    }

    /// The text without `// line` and `/* block */` comments.
    static func stripComments(_ text: String) -> String {
        var out = ""
        out.reserveCapacity(text.utf8.count)
        let chars = Array(text.replacingOccurrences(of: "\r\n", with: "\n").replacingOccurrences(of: "\r", with: "\n"))
        var i = 0
        while i < chars.count {
            if chars[i] == "/" && i + 1 < chars.count && chars[i + 1] == "/" {
                while i < chars.count && chars[i] != "\n" { i += 1 }
                continue
            }
            if chars[i] == "/" && i + 1 < chars.count && chars[i + 1] == "*" {
                i += 2
                while i + 1 < chars.count && !(chars[i] == "*" && chars[i + 1] == "/") {
                    if chars[i] == "\n" { out.append("\n") }
                    i += 1
                }
                i += 2
                continue
            }
            out.append(chars[i])
            i += 1
        }
        return out
    }

    enum Token: Equatable {
        case header(String)
        case opcode(String, String)
    }

    /// Headers and opcodes in order. A value runs to the end of the line, the next header or the
    /// next `name=` (so sample paths may contain spaces).
    static func tokens(_ text: String) -> [Token] {
        var out: [Token] = []
        for line in text.split(separator: "\n") {
            let c = Array(line)
            var i = 0
            func isNameChar(_ ch: Character) -> Bool { ch.isLetter || ch.isNumber || ch == "_" }
            /// Whether an opcode (`name=`) starts at `j`.
            func opcodeStarts(at j: Int) -> Bool {
                var k = j
                while k < c.count && isNameChar(c[k]) { k += 1 }
                return k > j && k < c.count && c[k] == "="
            }
            while i < c.count {
                if c[i].isWhitespace { i += 1; continue }
                if c[i] == "<" {
                    var j = i + 1
                    while j < c.count && c[j] != ">" { j += 1 }
                    out.append(.header(String(c[(i + 1)..<min(j, c.count)]).trimmingCharacters(in: .whitespaces).lowercased()))
                    i = j + 1
                    continue
                }
                guard opcodeStarts(at: i) else {
                    // Stray text: skip to the next space.
                    while i < c.count && !c[i].isWhitespace { i += 1 }
                    continue
                }
                var j = i
                while c[j] != "=" { j += 1 }
                let key = String(c[i..<j]).lowercased()
                var k = j + 1
                var end = k
                while k < c.count {
                    if c[k] == "<" { break }
                    if c[k].isWhitespace {
                        var n = k
                        while n < c.count && c[n].isWhitespace { n += 1 }
                        if n >= c.count || c[n] == "<" || opcodeStarts(at: n) { break }
                        k = n
                        continue
                    }
                    k += 1
                    end = k
                }
                out.append(.opcode(key, String(c[(j + 1)..<max(end, j + 1)]).trimmingCharacters(in: .whitespaces)))
                i = k
            }
        }
        return out
    }

    /// A key: a MIDI number or a note name ("c4" = 60, "f#3", "db5").
    public static func key(_ text: String) -> Int? {
        let t = text.trimmingCharacters(in: .whitespaces)
        if let n = Int(t) { return n }
        guard let first = t.first, first.isLetter else { return nil }
        return MusicPitch.midi(first.uppercased() + t.dropFirst())
    }
}

// MARK: - WAV loop points

extension SFZInstrument {
    /// The first loop and the root note in a WAV file's `smpl` chunk (frames; end exclusive).
    public static func wavSampleInfo(_ data: Data) -> (loop: (start: Int, end: Int)?, root: Int?) {
        let b = [UInt8](data)
        guard b.count >= 12, b[0] == 0x52, b[1] == 0x49, b[2] == 0x46, b[3] == 0x46 else { return (nil, nil) }
        func u32(_ o: Int) -> Int { Int(b[o]) | Int(b[o + 1]) << 8 | Int(b[o + 2]) << 16 | Int(b[o + 3]) << 24 }
        var o = 12
        while o + 8 <= b.count {
            let id = String(decoding: b[o..<o + 4], as: UTF8.self), size = u32(o + 4)
            let body = o + 8
            if id == "smpl", body + 36 <= b.count {
                let root = u32(body + 12)
                let loops = u32(body + 28)
                var loop: (Int, Int)?
                if loops > 0, body + 36 + 24 <= b.count {
                    let start = u32(body + 36 + 8), end = u32(body + 36 + 12)
                    if end > start { loop = (start, end + 1) }
                }
                return (loop, root > 0 && root < 128 ? root : nil)
            }
            o = body + size + (size & 1)
        }
        return (nil, nil)
    }
}

// MARK: - To a music sampler

extension SFZInstrument {
    /// What `sampler(folder:drums:sampleData:)` made.
    public struct Conversion: Sendable {
        public var sampler: MusicSampler
        /// The sample files to write: path under `Assets/` (in `folder`) and bytes.
        public var files: [(path: String, data: Data)]
        /// Opcodes the instrument uses that the sampler doesn't play, sorted.
        public var unsupported: [String]
        public var warnings: [String]
    }

    /// Where a region's sample is, relative to the `.sfz` file's folder (`default_path` applied).
    public func samplePath(of region: Region) -> String? {
        guard let raw = region["sample"]?.trimmingCharacters(in: .whitespaces), !raw.isEmpty, !raw.hasPrefix("*") else { return nil }
        let path = raw.replacingOccurrences(of: "\\", with: "/")
        return path.hasPrefix("/") ? path : defaultPath + path
    }

    /// The General MIDI drum note each drum is taken from on a drum track, first choice first.
    public static let drumNotes: [(MusicDrum, [Int])] = [
        (.kick, [36, 35]), (.snare, [38, 40]), (.clap, [39]), (.closedHat, [42, 44]), (.pedalHat, [44, 42]), (.openHat, [46]), (.lowTom, [41, 43]),
        (.midTom, [45, 47]), (.highTom, [48, 50]), (.crash, [49, 57, 52, 55]), (.ride, [51, 59, 53]), (.rim, [37]),
    ]

    /// A region's place in a random-layer set (its `lorand`), nil when it isn't one.
    static func randomOrder(_ region: Region) -> Double? {
        let low = region.double("lorand") ?? 0, high = region.double("hirand") ?? 1
        return low > 0.0001 || high < 0.9999 ? low : nil
    }

    /// Whether a region is one of several round robins or random layers.
    static func isRoundRobin(_ region: Region) -> Bool { (region.int("seq_length") ?? 1) > 1 || randomOrder(region) != nil }

    /// `regions` in the order they take turns: by seq_position, then lorand, then as written.
    static func roundRobinOrder(_ regions: [Region]) -> [Region] {
        regions.enumerated().sorted { a, b in
            let ka = (a.element.int("seq_position") ?? 1, randomOrder(a.element) ?? 0, a.offset)
            let kb = (b.element.int("seq_position") ?? 1, randomOrder(b.element) ?? 0, b.offset)
            return ka < kb
        }.map(\.element)
    }

    /// `zone` as a round-robin take of `main`: only the settings that differ are kept.
    static func take(_ zone: MusicSampleZone, of main: MusicSampleZone) -> MusicSampleZone {
        var t = MusicSampleZone(sample: zone.sample)
        if zone.root != main.root { t.root = zone.root }
        if zone.loop != main.loop { t.loop = zone.loop }
        if zone.loopStart != main.loopStart { t.loopStart = zone.loopStart }
        if zone.loopEnd != main.loopEnd { t.loopEnd = zone.loopEnd }
        if zone.loopUntilRelease != main.loopUntilRelease { t.loopUntilRelease = zone.loopUntilRelease }
        if zone.tune != main.tune { t.tune = zone.tune }
        if zone.gain != main.gain { t.gain = zone.gain }
        if zone.pan != main.pan { t.pan = zone.pan }
        if zone.attack != main.attack { t.attack = zone.attack }
        if zone.hold != main.hold { t.hold = zone.hold }
        if zone.decay != main.decay { t.decay = zone.decay }
        if zone.sustain != main.sustain { t.sustain = zone.sustain }
        if zone.release != main.release { t.release = zone.release }
        return t
    }

    /// The instrument as a sampled instrument whose files go in `folder` (a path under `Assets/`).
    /// `sampleData` returns a sample's bytes by its path relative to the `.sfz` file. With
    /// `drums`, regions are matched to drums by their General MIDI drum notes (kick 36, snare
    /// 38, closed hat 42…) and the sampler's `drums` is set instead of its zones.
    public func sampler(folder: String, drums: Bool = false, sfzPath: String? = nil, sampleData: (String) -> Data?) -> Conversion {
        var warnings = self.warnings
        var unsupported = Set<String>()
        var skippedRelease = 0, randomLayers = 0, missing = Set<String>(), undecodable = Set<String>()
        // Which regions play.
        var playing: [Region] = []
        for region in regions {
            for key in region.opcodes.keys where !Self.supportedOpcodes.contains(key) { unsupported.insert(key) }
            let trigger = region["trigger"]?.lowercased() ?? "attack"
            if trigger == "release" { skippedRelease += 1; continue }
            if trigger != "attack" { unsupported.insert("trigger=\(trigger)") }
            if Self.randomOrder(region) != nil { randomLayers += 1 }
            if let end = region.int("end"), end < 0 { continue }   // end=-1 silences a region
            guard samplePath(of: region) != nil else {
                if let s = region["sample"], s.hasPrefix("*") { unsupported.insert("sample=\(s)") }
                continue
            }
            playing.append(region)
        }
        if skippedRelease > 0 { warnings.append("\(skippedRelease) release-trigger region\(skippedRelease == 1 ? "" : "s") (trigger=release) skipped") }
        if randomLayers > 0 {
            warnings.append("random layers (lorand / hirand): \(randomLayers) regions play in turn, like round robins, instead of at random")
        }

        // Files: one per sample and cut (offset / end), with the loop and root read from the file.
        let folder = folder.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        var files: [(path: String, data: Data)] = []
        struct Made { var path: String; var frames: Int; var loop: (start: Int, end: Int)?; var root: Int? }
        var made: [String: Made] = [:]
        var usedNames = Set<String>()
        func file(for region: Region) -> Made? {
            guard let source = samplePath(of: region) else { return nil }
            let offset = max(region.int("offset") ?? 0, 0)
            let endFrame = region.int("end").map { $0 + 1 }
            let cacheKey = "\(source)|\(offset)|\(endFrame ?? -1)"
            if let m = made[cacheKey] { return m }
            guard let data = sampleData(source) else { missing.insert(source); return nil }
            let ext = (source.split(separator: "/").last.map(String.init) ?? source).split(separator: ".").last.map { String($0).lowercased() } ?? ""
            guard let format = AudioFile.format(of: data) else {
                if ext == "flac" { undecodable.insert(source + " (FLAC isn't decoded by the engine: convert it to WAV or Ogg Vorbis)") }
                else { undecodable.insert(source) }
                return nil
            }
            let info = format == .wav ? Self.wavSampleInfo(data) : (loop: nil, root: nil)
            let baseName = SoundFont.fileName(String((source.split(separator: "/").last ?? "sample").split(separator: ".").dropLast().joined(separator: ".")))
            var name = baseName
            var n = 2
            while usedNames.contains(name.lowercased()) { name = "\(baseName) \(n)"; n += 1 }
            usedNames.insert(name.lowercased())
            let prefix = folder.isEmpty ? "" : folder + "/"
            var result: Made
            if offset == 0 && endFrame == nil {
                let fileExt = format == .wav ? "wav" : (format == .vorbis ? "ogg" : "mp3")
                result = Made(path: prefix + name + "." + fileExt, frames: -1, loop: info.loop, root: info.root)
                files.append((result.path, data))
            } else {
                // Cut: decode, keep offset..<end, write a WAV.
                guard let sound = try? SoundBuffer(data: data) else { undecodable.insert(source); return nil }
                let channels = sound.channelCount, frames = sound.frameCount
                let a = min(offset, frames), b = min(max(endFrame ?? frames, a), frames)
                guard b > a else { warnings.append("\(source): offset / end leave nothing to play"); return nil }
                let slice = Array(sound.samples[(a * channels)..<(b * channels)])
                let loop = info.loop.map { (start: $0.start - a, end: $0.end - a) }
                result = Made(path: prefix + name + ".wav", frames: b - a, loop: loop, root: info.root)
                files.append((result.path, WAVWriter.encode(slice, channelCount: channels, sampleRate: Int(sound.sampleRate))))
            }
            made[cacheKey] = result
            return result
        }

        func zone(for region: Region, file m: Made, drumKey: Int? = nil) -> MusicSampleZone {
            var z = MusicSampleZone(sample: m.path)
            let keyOpcode = region["key"].flatMap(Self.key)
            var low = region["lokey"].flatMap(Self.key) ?? keyOpcode ?? 0
            var high = region["hikey"].flatMap(Self.key) ?? keyOpcode ?? 127
            var center: Int
            if region["pitch_keycenter"]?.lowercased() == "sample" { center = m.root ?? 60 } else {
                center = region["pitch_keycenter"].flatMap(Self.key) ?? keyOpcode ?? 60
            }
            low += noteOffset; high += noteOffset; center += noteOffset
            let keytrack = region.double("pitch_keytrack") ?? 100
            var cents = (region.double("tune", "pitch") ?? 0) + 100 * (region.double("transpose") ?? 0)
            if let drumKey {
                cents += Double(drumKey - center) * keytrack
            } else {
                if keytrack == 0 {
                    if low == high { center = low } else { unsupported.insert("pitch_keytrack=0") }
                } else if keytrack != 100 {
                    unsupported.insert("pitch_keytrack")
                }
                z.root = MusicPitch.name(min(max(center, 0), 127))
                if low > 0 { z.low = MusicPitch.name(min(max(low, 0), 127)) }
                if high < 127 { z.high = MusicPitch.name(min(max(high, 0), 127)) }
                let vl = region.int("lovel") ?? 0, vh = region.int("hivel") ?? 127
                if vl > 0 { z.velocityLow = min(max(vl, 0), 127) }
                if vh < 127 { z.velocityHigh = min(max(vh, 0), 127) }
            }
            if cents != 0 { z.tune = Float(cents) }
            // Loop: the region's points, else the file's; the mode, else loop when there are points.
            let offset = max(region.int("offset") ?? 0, 0)
            let fileLoop = m.loop
            let start = region.int("loop_start", "loopstart").map { $0 - (m.frames >= 0 ? offset : 0) } ?? fileLoop?.start
            let end = region.int("loop_end", "loopend").map { $0 + 1 - (m.frames >= 0 ? offset : 0) } ?? fileLoop?.end
            let mode = (region["loop_mode"] ?? region["loopmode"])?.lowercased() ?? (fileLoop != nil ? "loop_continuous" : "no_loop")
            switch mode {
            case "loop_continuous", "loop_sustain":
                if drumKey == nil {
                    z.loop = true
                    if let start, start > 0 { z.loopStart = start }
                    if let end, end > (start ?? 0) + 1 { z.loopEnd = end }
                    if mode == "loop_sustain" { z.loopUntilRelease = true }
                }
            case "one_shot":
                if drumKey == nil { unsupported.insert("loop_mode=one_shot") }
            default: break
            }
            if let v = region.double("volume"), v != 0 { z.gain = Float(v) }
            if let p = region.double("pan"), p != 0 { z.pan = Float(min(max(p / 100, -1), 1)) }
            if let a = region.double("ampeg_attack"), a > 0.0015 { z.attack = Float(a) }
            if let h = region.double("ampeg_hold"), h > 0 { z.hold = Float(h) }
            if let s = region.double("ampeg_sustain"), s < 100 {
                z.sustain = Float(min(max(s / 100, 0), 1))
                z.decay = Float(max(region.double("ampeg_decay") ?? 0, 0.001))
            }
            if let r = region.double("ampeg_release") { z.release = Float(max(r, 0.005)) }
            return z
        }

        var sampler = MusicSampler(soundFont: sfzPath)
        if drums {
            var map: [String: MusicSampleZone] = [:]
            for (drum, notes) in Self.drumNotes {
                for note in notes {
                    // The region covering the note, preferring one that plays at velocity 100.
                    let covering = playing.filter { r in
                        let k = r["key"].flatMap(Self.key)
                        let lo = (r["lokey"].flatMap(Self.key) ?? k ?? 0) + noteOffset, hi = (r["hikey"].flatMap(Self.key) ?? k ?? 127) + noteOffset
                        return note >= lo && note <= hi
                    }
                    guard !covering.isEmpty else { continue }
                    // One layer per velocity range, each with its round robins; the layer that
                    // plays at velocity 100 is the drum's zone, the others its `layers`.
                    var ranges: [(low: Int, high: Int)] = []
                    for r in covering {
                        let range = (low: r.int("lovel") ?? 0, high: r.int("hivel") ?? 127)
                        if !ranges.contains(where: { $0 == range }) { ranges.append(range) }
                    }
                    var layers: [MusicSampleZone] = []
                    for range in ranges {
                        let group = covering.filter { ($0.int("lovel") ?? 0, $0.int("hivel") ?? 127) == range }
                        let made = Self.roundRobinOrder(group).compactMap { r in file(for: r).map { zone(for: r, file: $0, drumKey: note) } }
                        guard var z = made.first else { continue }
                        if ranges.count > 1 {
                            if range.low > 0 { z.velocityLow = min(range.low, 127) }
                            if range.high < 127 { z.velocityHigh = max(range.high, 0) }
                        }
                        if made.count > 1 { z.roundRobin = made.dropFirst().map { Self.take($0, of: z) } }
                        layers.append(z)
                    }
                    guard !layers.isEmpty else { break }
                    let main = layers.firstIndex { ($0.velocityLow ?? 0)...($0.velocityHigh ?? 127) ~= 100 }
                        ?? layers.indices.max { (layers[$0].velocityHigh ?? 127) < (layers[$1].velocityHigh ?? 127) }!
                    var z = layers.remove(at: main)
                    if !layers.isEmpty { z.layers = layers.sorted { ($0.velocityLow ?? 0) < ($1.velocityLow ?? 0) } }
                    map[drum.rawValue] = z
                    break
                }
            }
            if map.isEmpty && !playing.isEmpty { warnings.append("no region plays a General MIDI drum note (35 to 59)") }
            sampler.drums = map
        } else {
            // Round robins (seq_length / seq_position) and random layers (lorand / hirand) over the
            // same keys and velocities become one zone whose `roundRobin` holds the others.
            var made: [(region: Region, zone: MusicSampleZone)] = []
            for region in playing {
                guard let m = file(for: region) else { continue }
                made.append((region, zone(for: region, file: m)))
            }
            func rangeKey(_ z: MusicSampleZone) -> [Int] { [z.lowMIDI, z.highMIDI, z.velocityLow ?? 0, z.velocityHigh ?? 127] }
            var zones: [MusicSampleZone] = []
            var done = Set<[Int]>()
            for (region, z) in made {
                guard Self.isRoundRobin(region) else { zones.append(z); continue }
                let key = rangeKey(z)
                guard done.insert(key).inserted else { continue }
                let group = made.filter { Self.isRoundRobin($0.region) && rangeKey($0.zone) == key }
                let ordered = Self.roundRobinOrder(group.map(\.region)).compactMap { r in group.first { $0.region == r }?.zone }
                guard var first = ordered.first else { continue }
                if ordered.count > 1 { first.roundRobin = ordered.dropFirst().map { Self.take($0, of: first) } }
                zones.append(first)
            }
            sampler.zones = zones
        }
        for path in missing.sorted() { warnings.append("sample \"\(path)\" not found") }
        for path in undecodable.sorted() { warnings.append("sample \"\(path)\" can't be played") }
        // Keep only the files a zone uses (drum mode picks a few).
        let used = Set(sampler.samplePaths)
        files = files.filter { used.contains($0.path) }
        return Conversion(sampler: sampler, files: files, unsupported: unsupported.sorted(), warnings: warnings)
    }
}
