#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// SoundFont 2 (.sf2) reading in pure Swift, for turning a preset into a music builder sampled
// instrument (`MusicSampler`). Reads the preset, instrument and sample headers ("pdta") and the
// 16-bit sample data ("sdta"), and works out each key zone of a preset: the preset zone's
// generators are added to the instrument zone's (ranges intersect), global zones fill in what
// local ones leave out, and linked left / right samples with the same ranges become one stereo
// zone.
//
// Supported generators: key and velocity ranges, sample start / end / loop offsets (fine and
// coarse), sample modes (no loop, loop, loop until release), overriding root key, coarse and
// fine tune plus the sample's pitch correction, initial attenuation, pan, and the volume
// envelope (delay is dropped, attack, hold, decay, sustain, release). Not supported (reported
// by `SoundFont.Zone.unsupported`): modulators, the filter (initialFilterFc / Q), modulation and
// vibrato LFOs, the modulation envelope, key-number-to-envelope scaling, exclusive classes,
// fixed key / velocity, scale tuning, chorus and reverb sends, 24-bit samples (the low byte is
// ignored) and ROM samples.

/// A parsed SoundFont 2 file.
public struct SoundFont: Sendable {
    /// A preset (what a General MIDI program change picks).
    public struct Preset: Codable, Equatable, Sendable {
        public var name: String
        public var bank: Int
        public var program: Int
        /// Index in the file's preset list.
        public var index: Int
        /// How many key zones the preset plays (after merging stereo pairs).
        public var zoneCount: Int?
    }

    /// A sample header.
    public struct Sample: Equatable, Sendable {
        public var name: String
        public var start: Int, end: Int, loopStart: Int, loopEnd: Int
        public var sampleRate: Int
        public var originalPitch: Int
        public var pitchCorrection: Int
        public var link: Int
        /// 1 mono, 2 right, 4 left, 8 linked; 0x8000 set for ROM samples.
        public var type: Int
    }

    /// One key zone of a preset, every generator resolved.
    public struct Zone: Equatable, Sendable {
        /// The sample (the left one of a stereo pair) and, for a stereo pair, the right one.
        public var sample: Int
        public var rightSample: Int?
        public var keyLow = 0, keyHigh = 127, velocityLow = 0, velocityHigh = 127
        /// Absolute frames in the file's sample data.
        public var start = 0, end = 0, loopStart = 0, loopEnd = 0
        /// 0 no loop, 1 loop, 3 loop until release.
        public var sampleMode = 0
        public var rootKey = 60
        /// Coarse * 100 + fine + the sample's pitch correction.
        public var tuneCents = 0
        /// Centibels of attenuation.
        public var attenuation = 0
        /// -1...1.
        public var pan: Float = 0
        /// Seconds, and sustain as a level 0...1.
        public var delay: Float = 0, attack: Float = 0.001, hold: Float = 0, decay: Float = 0.001, sustain: Float = 1, release: Float = 0.001
        /// Generators this zone sets that aren't played (their names).
        public var unsupported: [String] = []
    }

    public let presets: [Preset]
    public let samples: [Sample]
    /// Whether the file has modulators (they are ignored).
    public let hasModulators: Bool
    private let data: Data
    /// Byte offset of the 16-bit sample data.
    private let sampleDataOffset: Int
    private let sampleDataCount: Int
    // Hydra.
    private struct Header { var name: String; var a: Int; var b: Int; var bag: Int }
    private let presetHeaders: [Header]
    private let presetBags: [Int]
    private let presetGens: [(op: Int, amount: Int16)]
    private let instHeaders: [(name: String, bag: Int)]
    private let instBags: [Int]
    private let instGens: [(op: Int, amount: Int16)]

    public struct ParseError: Error, CustomStringConvertible {
        public let description: String
        init(_ description: String) { self.description = description }
    }

    // MARK: Reading

    public init(data: Data) throws {
        let bytes = [UInt8](data)
        func u32(_ o: Int) -> Int { Int(bytes[o]) | Int(bytes[o + 1]) << 8 | Int(bytes[o + 2]) << 16 | Int(bytes[o + 3]) << 24 }
        func u16(_ o: Int) -> Int { Int(bytes[o]) | Int(bytes[o + 1]) << 8 }
        func tag(_ o: Int) -> String { String(decoding: bytes[o..<o + 4], as: UTF8.self) }
        func name(_ o: Int, _ n: Int) -> String {
            let raw = bytes[o..<o + n].prefix { $0 != 0 }
            return String(decoding: raw, as: UTF8.self).trimmingCharacters(in: .whitespaces)
        }
        guard bytes.count >= 12, tag(0) == "RIFF", tag(8) == "sfbk" else { throw ParseError("not a SoundFont 2 file (no RIFF sfbk header)") }
        let riffEnd = min(8 + u32(4), bytes.count)
        var chunks: [String: (offset: Int, size: Int)] = [:]
        var o = 12
        while o + 8 <= riffEnd {
            let id = tag(o), size = u32(o + 4)
            let body = o + 8
            guard body + size <= bytes.count else { throw ParseError("chunk \(id) runs past the end of the file") }
            if id == "LIST", size >= 4 {
                var p = body + 4
                let listEnd = body + size
                while p + 8 <= listEnd {
                    let sub = tag(p), subSize = u32(p + 4)
                    guard p + 8 + subSize <= listEnd else { throw ParseError("chunk \(sub) runs past its list") }
                    chunks[sub] = (p + 8, subSize)
                    p += 8 + subSize + (subSize & 1)
                }
            }
            o = body + size + (size & 1)
        }
        guard let smpl = chunks["smpl"] else { throw ParseError("no sample data (smpl chunk)") }
        for required in ["phdr", "pbag", "pgen", "inst", "ibag", "igen", "shdr"] where chunks[required] == nil {
            throw ParseError("missing the \(required) chunk")
        }
        func records(_ id: String, _ size: Int) -> [Int] {
            let c = chunks[id]!
            return Array(stride(from: c.offset, to: c.offset + c.size - size + 1, by: size))
        }
        presetHeaders = records("phdr", 38).map { Header(name: name($0, 20), a: u16($0 + 20), b: u16($0 + 22), bag: u16($0 + 24)) }
        presetBags = records("pbag", 4).map { u16($0) }
        presetGens = records("pgen", 4).map { (u16($0), Int16(truncatingIfNeeded: u16($0 + 2))) }
        instHeaders = records("inst", 22).map { (name($0, 20), u16($0 + 20)) }
        instBags = records("ibag", 4).map { u16($0) }
        instGens = records("igen", 4).map { (u16($0), Int16(truncatingIfNeeded: u16($0 + 2))) }
        let pmod = chunks["pmod"]?.size ?? 0, imod = chunks["imod"]?.size ?? 0
        // Each list ends with a terminal record; more than that means real modulators.
        hasModulators = pmod > 10 || imod > 10
        var samples = records("shdr", 46).map { o in
            Sample(name: name(o, 20), start: u32(o + 20), end: u32(o + 24), loopStart: u32(o + 28), loopEnd: u32(o + 32),
                   sampleRate: u32(o + 36), originalPitch: Int(bytes[o + 40]), pitchCorrection: Int(Int8(bitPattern: bytes[o + 41])),
                   link: u16(o + 42), type: u16(o + 44))
        }
        if samples.last?.name == "EOS" { samples.removeLast() }
        self.samples = samples
        self.data = data
        sampleDataOffset = smpl.offset
        sampleDataCount = smpl.size / 2
        guard presetHeaders.count >= 2, instHeaders.count >= 2 else { throw ParseError("no presets or instruments") }
        var presets: [Preset] = []
        for i in 0..<(presetHeaders.count - 1) {
            let h = presetHeaders[i]
            presets.append(Preset(name: h.name, bank: h.b, program: h.a, index: i))
        }
        self.presets = presets
    }

    public init(contentsOf url: URL) throws { try self.init(data: Data(contentsOf: url)) }

    /// The preset named `name` (case-insensitive), or with `bank` and `program`.
    public func preset(named name: String? = nil, bank: Int? = nil, program: Int? = nil) -> Preset? {
        if let name {
            return presets.first { $0.name == name } ?? presets.first { $0.name.lowercased() == name.lowercased() }
                ?? presets.first { $0.name.lowercased().contains(name.lowercased()) }
        }
        guard let program else { return presets.first }
        return presets.first { $0.program == program && $0.bank == (bank ?? 0) } ?? (bank == nil ? presets.first { $0.program == program } : nil)
    }

    /// The presets with their zone counts, sorted by bank and program.
    public var presetList: [Preset] {
        presets.map { p in
            var p = p
            p.zoneCount = zones(of: p).count
            return p
        }.sorted { ($0.bank, $0.program, $0.index) < ($1.bank, $1.program, $1.index) }
    }

    // MARK: Zones

    /// Generator numbers (SoundFont 2.04 §8.1.2).
    enum Gen {
        static let startOffset = 0, endOffset = 1, startLoopOffset = 2, endLoopOffset = 3, startCoarse = 4, endCoarse = 12
        static let pan = 17, delayVolEnv = 33, attackVolEnv = 34, holdVolEnv = 35, decayVolEnv = 36, sustainVolEnv = 37, releaseVolEnv = 38
        static let instrument = 41, keyRange = 43, velRange = 44, startLoopCoarse = 45, attenuation = 48, endLoopCoarse = 50
        static let coarseTune = 51, fineTune = 52, sampleID = 53, sampleModes = 54, scaleTuning = 56, rootKey = 58
        /// Generators not played, by number.
        static let unsupported: [Int: String] = [
            5: "modLfoToPitch", 6: "vibLfoToPitch", 7: "modEnvToPitch", 8: "initialFilterFc", 9: "initialFilterQ", 10: "modLfoToFilterFc",
            11: "modEnvToFilterFc", 13: "modLfoToVolume", 15: "chorusEffectsSend", 16: "reverbEffectsSend", 21: "delayModLFO",
            22: "freqModLFO", 23: "delayVibLFO", 24: "freqVibLFO", 25: "delayModEnv", 26: "attackModEnv", 27: "holdModEnv",
            28: "decayModEnv", 29: "sustainModEnv", 30: "releaseModEnv", 31: "keynumToModEnvHold", 32: "keynumToModEnvDecay",
            39: "keynumToVolEnvHold", 40: "keynumToVolEnvDecay", 46: "keynum", 47: "velocity", 57: "exclusiveClass",
        ]
        /// Only meaningful in instrument zones (ignored at preset level).
        static let instrumentOnly: Set<Int> = [0, 1, 2, 3, 4, 12, 45, 50, 54, 57, 58, 46, 47, 53]
    }

    private typealias Gens = [Int: Int16]

    private func gens(_ list: [(op: Int, amount: Int16)], bags: [Int], bag: Int) -> Gens {
        guard bag + 1 < bags.count else { return [:] }
        var out: Gens = [:]
        let from = bags[bag], to = min(bags[bag + 1], list.count)
        if from < to { for g in list[from..<to] { out[g.op] = g.amount } }
        return out
    }

    private static func range(_ value: Int16?) -> (Int, Int) {
        guard let value else { return (0, 127) }
        let bits = UInt16(bitPattern: value)
        return (Int(bits & 0xFF), Int(bits >> 8))
    }

    /// Every key zone of `preset`, stereo pairs merged.
    public func zones(of preset: Preset) -> [Zone] {
        guard preset.index + 1 < presetHeaders.count else { return [] }
        var out: [Zone] = []
        let firstBag = presetHeaders[preset.index].bag, endBag = presetHeaders[preset.index + 1].bag
        var presetGlobal: Gens = [:]
        for bag in firstBag..<max(endBag, firstBag) {
            let local = gens(presetGens, bags: presetBags, bag: bag)
            guard let inst = local[Gen.instrument].map({ Int(UInt16(bitPattern: $0)) }) else {
                if bag == firstBag { presetGlobal = local }
                continue
            }
            let pz = presetGlobal.merging(local) { $1 }
            guard inst + 1 < instHeaders.count else { continue }
            let iFirst = instHeaders[inst].bag, iEnd = instHeaders[inst + 1].bag
            var instGlobal: Gens = [:]
            for ibag in iFirst..<max(iEnd, iFirst) {
                let ilocal = gens(instGens, bags: instBags, bag: ibag)
                guard let sid = ilocal[Gen.sampleID].map({ Int(UInt16(bitPattern: $0)) }) else {
                    if ibag == iFirst { instGlobal = ilocal }
                    continue
                }
                guard samples.indices.contains(sid) else { continue }
                let iz = instGlobal.merging(ilocal) { $1 }
                if let zone = resolve(instrument: iz, preset: pz, sample: sid) { out.append(zone) }
            }
        }
        return Self.mergeStereo(out, samples: samples)
    }

    private func resolve(instrument iz: Gens, preset pz: Gens, sample sid: Int) -> Zone? {
        let s = samples[sid]
        guard s.type & 0x8000 == 0 else { return nil }
        var z = Zone(sample: sid)
        let (ik0, ik1) = Self.range(iz[Gen.keyRange]), (pk0, pk1) = Self.range(pz[Gen.keyRange])
        let (iv0, iv1) = Self.range(iz[Gen.velRange]), (pv0, pv1) = Self.range(pz[Gen.velRange])
        z.keyLow = max(ik0, pk0); z.keyHigh = min(ik1, pk1)
        z.velocityLow = max(iv0, pv0); z.velocityHigh = min(iv1, pv1)
        guard z.keyLow <= z.keyHigh, z.velocityLow <= z.velocityHigh else { return nil }
        func i(_ g: Int) -> Int { Int(iz[g] ?? 0) }
        // Additive generators: instrument value (or default) plus the preset's.
        func sum(_ g: Int, _ def: Int) -> Int { Int(iz[g] ?? Int16(def)) + (Gen.instrumentOnly.contains(g) ? 0 : Int(pz[g] ?? 0)) }
        z.start = s.start + i(Gen.startOffset) + i(Gen.startCoarse) * 32768
        z.end = s.end + i(Gen.endOffset) + i(Gen.endCoarse) * 32768
        z.loopStart = s.loopStart + i(Gen.startLoopOffset) + i(Gen.startLoopCoarse) * 32768
        z.loopEnd = s.loopEnd + i(Gen.endLoopOffset) + i(Gen.endLoopCoarse) * 32768
        z.start = min(max(z.start, 0), sampleDataCount)
        z.end = min(max(z.end, z.start), sampleDataCount)
        z.sampleMode = i(Gen.sampleModes) & 3
        if z.sampleMode == 2 { z.sampleMode = 0 }
        let root = iz[Gen.rootKey].map(Int.init) ?? -1
        z.rootKey = root >= 0 && root <= 127 ? root : (s.originalPitch <= 127 ? s.originalPitch : 60)
        z.tuneCents = sum(Gen.coarseTune, 0) * 100 + sum(Gen.fineTune, 0) + s.pitchCorrection
        z.attenuation = max(sum(Gen.attenuation, 0), 0)
        z.pan = Float(min(max(sum(Gen.pan, 0), -500), 500)) / 500
        func seconds(_ g: Int) -> Float { Float(pow(2, Double(min(max(sum(g, -12000), -12000), 8000)) / 1200)) }
        z.delay = seconds(Gen.delayVolEnv) < 0.002 ? 0 : seconds(Gen.delayVolEnv)
        z.attack = seconds(Gen.attackVolEnv)
        z.hold = seconds(Gen.holdVolEnv) < 0.002 ? 0 : seconds(Gen.holdVolEnv)
        z.decay = seconds(Gen.decayVolEnv)
        z.release = seconds(Gen.releaseVolEnv)
        let sustainCB = Float(min(max(sum(Gen.sustainVolEnv, 0), 0), 1440))
        z.sustain = sustainCB >= 1000 ? 0 : Float(pow(10, Double(-sustainCB / 200)))
        var unsupported = Set<String>()
        for g in iz.keys { if let name = Gen.unsupported[g] { unsupported.insert(name) } }
        for g in pz.keys { if let name = Gen.unsupported[g] { unsupported.insert(name) } }
        if let tuning = iz[Gen.scaleTuning] ?? pz[Gen.scaleTuning], tuning != 100 { unsupported.insert("scaleTuning") }
        if z.delay > 0 { unsupported.insert("delayVolEnv") }
        z.unsupported = unsupported.sorted()
        return z
    }

    /// Joins a left sample's zone with its linked right sample's zone of the same ranges.
    private static func mergeStereo(_ zones: [Zone], samples: [Sample]) -> [Zone] {
        var used = Set<Int>()
        var out: [Zone] = []
        for (i, z) in zones.enumerated() where !used.contains(i) {
            let s = samples[z.sample]
            let isLeft = s.type & 4 != 0, isRight = s.type & 2 != 0
            guard isLeft || isRight, samples.indices.contains(s.link) else { out.append(z); continue }
            let partner = zones.indices.first { j in
                j != i && !used.contains(j) && zones[j].sample == s.link && zones[j].keyLow == z.keyLow && zones[j].keyHigh == z.keyHigh
                    && zones[j].velocityLow == z.velocityLow && zones[j].velocityHigh == z.velocityHigh
            }
            guard let partner else { out.append(z); continue }
            used.insert(partner)
            var merged = isLeft ? z : zones[partner]
            let right = isLeft ? zones[partner] : z
            merged.rightSample = right.sample
            merged.pan = 0
            merged.unsupported = Array(Set(merged.unsupported + right.unsupported)).sorted()
            out.append(merged)
        }
        return out
    }

    // MARK: Sample data

    /// The 16-bit sample frames `from..<to` as floats -1...1.
    public func pcm(from: Int, to: Int) -> [Float] {
        let a = min(max(from, 0), sampleDataCount), b = min(max(to, a), sampleDataCount)
        guard b > a else { return [] }
        var out = [Float](repeating: 0, count: b - a)
        data.withUnsafeBytes { raw in
            let base = sampleDataOffset
            for k in 0..<(b - a) {
                let o = base + (a + k) * 2
                let v = Int16(bitPattern: UInt16(raw[o]) | UInt16(raw[o + 1]) << 8)
                out[k] = Float(v) / 32768
            }
        }
        return out
    }

    /// A zone's sound: the frames `start..<end` (both channels for a stereo pair), the sample
    /// rate, and the loop relative to the start.
    public func audio(of zone: Zone) -> (left: [Float], right: [Float]?, sampleRate: Int, loopStart: Int, loopEnd: Int) {
        let left = pcm(from: zone.start, to: zone.end)
        var right: [Float]?
        if let r = zone.rightSample {
            let s = samples[r]
            let other = pcm(from: s.start + (zone.start - samples[zone.sample].start), to: s.end)
            var padded = Array(other.prefix(left.count))
            if padded.count < left.count { padded += [Float](repeating: 0, count: left.count - padded.count) }
            right = padded
        }
        let rate = max(samples[zone.sample].sampleRate, 1)
        return (left, right, rate, zone.loopStart - zone.start, zone.loopEnd - zone.start)
    }
}

// MARK: - Writing (tests and tools)

/// Writes a minimal SoundFont 2 file: one instrument per preset, mono 16-bit samples. Enough
/// for tests and for packing a few recorded notes into one file.
public struct SoundFontWriter {
    public struct Sample {
        public var name: String
        public var frames: [Float]
        public var sampleRate: Int
        public var rootKey: Int
        public var loopStart: Int
        public var loopEnd: Int
        /// 1 mono, 2 right, 4 left; `link` is the other sample of a stereo pair.
        public var type: Int
        public var link: Int
        public init(name: String, frames: [Float], sampleRate: Int = 44100, rootKey: Int = 60, loopStart: Int = 0, loopEnd: Int = 0,
                    type: Int = 1, link: Int = 0) {
            self.name = name
            self.frames = frames
            self.sampleRate = sampleRate
            self.rootKey = rootKey
            self.loopStart = loopStart
            self.loopEnd = loopEnd
            self.type = type
            self.link = link
        }
    }

    /// A zone of a preset's instrument: a sample and its generators (number: amount).
    public struct Zone {
        public var sample: Int
        public var generators: [(Int, Int16)]
        public init(sample: Int, generators: [(Int, Int16)] = []) {
            self.sample = sample
            self.generators = generators
        }
        /// A key range generator value.
        public static func range(_ low: Int, _ high: Int) -> Int16 { Int16(bitPattern: UInt16(low) | UInt16(high) << 8) }
    }

    public struct Preset {
        public var name: String
        public var bank: Int
        public var program: Int
        public var zones: [Zone]
        /// Generators of the preset zone (added to the instrument's).
        public var presetGenerators: [(Int, Int16)]
        public init(name: String, bank: Int = 0, program: Int = 0, zones: [Zone], presetGenerators: [(Int, Int16)] = []) {
            self.name = name
            self.bank = bank
            self.program = program
            self.zones = zones
            self.presetGenerators = presetGenerators
        }
    }

    public var samples: [Sample] = []
    public var presets: [Preset] = []

    public init(samples: [Sample] = [], presets: [Preset] = []) {
        self.samples = samples
        self.presets = presets
    }

    public func data() -> Data {
        func u16(_ v: Int, _ into: inout [UInt8]) { into += [UInt8(v & 0xFF), UInt8((v >> 8) & 0xFF)] }
        func u32(_ v: Int, _ into: inout [UInt8]) { u16(v & 0xFFFF, &into); u16((v >> 16) & 0xFFFF, &into) }
        func name(_ s: String, _ into: inout [UInt8]) { into += Array(Array(s.utf8).prefix(19)) + [UInt8](repeating: 0, count: 20 - min(s.utf8.count, 19)) }
        func chunk(_ id: String, _ body: [UInt8]) -> [UInt8] {
            var c = Array(id.utf8)
            u32(body.count, &c)
            return c + body + (body.count & 1 == 1 ? [0] : [])
        }
        func list(_ type: String, _ chunks: [[UInt8]]) -> [UInt8] { chunk("LIST", Array(type.utf8) + chunks.flatMap { $0 }) }
        // Sample data: each sample followed by 46 zero frames, as the format asks.
        var smpl = [UInt8]()
        var starts: [Int] = []
        var position = 0
        for s in samples {
            starts.append(position)
            for f in s.frames { u16(Int(Int16(max(min(f * 32767, 32767), -32768))) & 0xFFFF, &smpl) }
            for _ in 0..<46 { u16(0, &smpl) }
            position += s.frames.count + 46
        }
        var ifil = [UInt8](); u16(2, &ifil); u16(4, &ifil)
        let info = list("INFO", [chunk("ifil", ifil), chunk("INAM", Array("Test".utf8) + [0, 0])])
        let sdta = list("sdta", [chunk("smpl", smpl)])
        var phdr = [UInt8](), pbag = [UInt8](), pgen = [UInt8](), inst = [UInt8](), ibag = [UInt8](), igen = [UInt8](), shdr = [UInt8]()
        var pbagCount = 0, pgenCount = 0, ibagCount = 0, igenCount = 0
        for (i, p) in presets.enumerated() {
            name(p.name, &phdr); u16(p.program, &phdr); u16(p.bank, &phdr); u16(pbagCount, &phdr); u32(0, &phdr); u32(0, &phdr); u32(0, &phdr)
            u16(pgenCount, &pbag); u16(0, &pbag); pbagCount += 1
            for (op, amount) in p.presetGenerators { u16(op, &pgen); u16(Int(UInt16(bitPattern: amount)), &pgen); pgenCount += 1 }
            u16(41, &pgen); u16(i, &pgen); pgenCount += 1
            name(p.name, &inst); u16(ibagCount, &inst)
            for z in p.zones {
                u16(igenCount, &ibag); u16(0, &ibag); ibagCount += 1
                // keyRange and velRange must come first, sampleID last.
                let ordered = z.generators.filter { $0.0 == 43 } + z.generators.filter { $0.0 == 44 } + z.generators.filter { $0.0 != 43 && $0.0 != 44 }
                for (op, amount) in ordered { u16(op, &igen); u16(Int(UInt16(bitPattern: amount)), &igen); igenCount += 1 }
                // A zone without a sample (a negative index) is the instrument's global zone.
                if z.sample >= 0 { u16(53, &igen); u16(z.sample, &igen); igenCount += 1 }
            }
        }
        name("EOP", &phdr); u16(0, &phdr); u16(0, &phdr); u16(pbagCount, &phdr); u32(0, &phdr); u32(0, &phdr); u32(0, &phdr)
        u16(pgenCount, &pbag); u16(0, &pbag)
        u16(0, &pgen); u16(0, &pgen)
        name("EOI", &inst); u16(ibagCount, &inst)
        u16(igenCount, &ibag); u16(0, &ibag)
        u16(0, &igen); u16(0, &igen)
        for (i, s) in samples.enumerated() {
            name(s.name, &shdr)
            u32(starts[i], &shdr); u32(starts[i] + s.frames.count, &shdr)
            u32(starts[i] + s.loopStart, &shdr); u32(starts[i] + s.loopEnd, &shdr)
            u32(s.sampleRate, &shdr); shdr.append(UInt8(s.rootKey)); shdr.append(0); u16(s.link, &shdr); u16(s.type, &shdr)
        }
        name("EOS", &shdr); for _ in 0..<26 { shdr.append(0) }
        let mod = [UInt8](repeating: 0, count: 10)
        let pdta = list("pdta", [chunk("phdr", phdr), chunk("pbag", pbag), chunk("pmod", mod), chunk("pgen", pgen),
                                 chunk("inst", inst), chunk("ibag", ibag), chunk("imod", mod), chunk("igen", igen), chunk("shdr", shdr)])
        let body = Array("sfbk".utf8) + info + sdta + pdta
        return Data(chunk("RIFF", body))
    }
}

// MARK: - To a music sampler

extension SoundFont {
    /// `preset` as a music builder sampled instrument: one WAV file per sample (stereo pairs as
    /// one stereo file), named in `folder` (a path under `Assets/`), and zones that play them.
    /// Returns the sampler, the files to write, and the generators the preset uses that aren't played.
    public func sampler(for preset: Preset, folder: String, soundFontPath: String? = nil)
        -> (sampler: MusicSampler, files: [(path: String, wav: Data)], unsupported: [String]) {
        var files: [(path: String, wav: Data)] = []
        var pathByKey: [String: String] = [:]
        var usedNames = Set<String>()
        var zones: [MusicSampleZone] = []
        var unsupported = Set<String>()
        if hasModulators { unsupported.insert("modulators") }
        let folder = folder.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        for z in self.zones(of: preset) {
            unsupported.formUnion(z.unsupported)
            let key = "\(z.sample)/\(z.rightSample ?? -1)/\(z.start)/\(z.end)"
            let audio = audio(of: z)
            guard !audio.left.isEmpty else { continue }
            let path: String
            if let existing = pathByKey[key] {
                path = existing
            } else {
                let base = Self.fileName(samples[z.sample].name.isEmpty ? "sample \(z.sample)" : samples[z.sample].name)
                var name = base
                var n = 2
                while usedNames.contains(name.lowercased()) { name = "\(base) \(n)"; n += 1 }
                usedNames.insert(name.lowercased())
                path = (folder.isEmpty ? "" : folder + "/") + name + ".wav"
                pathByKey[key] = path
                var interleaved = audio.left
                if let right = audio.right {
                    interleaved = [Float](repeating: 0, count: audio.left.count * 2)
                    for i in audio.left.indices {
                        interleaved[2 * i] = audio.left[i]
                        interleaved[2 * i + 1] = right[i]
                    }
                }
                files.append((path, WAVWriter.encode(interleaved, channelCount: audio.right == nil ? 1 : 2, sampleRate: audio.sampleRate)))
            }
            var zone = MusicSampleZone(sample: path, root: MusicPitch.name(z.rootKey))
            if z.keyLow > 0 { zone.low = MusicPitch.name(z.keyLow) }
            if z.keyHigh < 127 { zone.high = MusicPitch.name(z.keyHigh) }
            if z.velocityLow > 0 { zone.velocityLow = z.velocityLow }
            if z.velocityHigh < 127 { zone.velocityHigh = z.velocityHigh }
            if z.sampleMode != 0, audio.loopEnd > audio.loopStart + 1 {
                zone.loop = true
                zone.loopStart = max(audio.loopStart, 0)
                zone.loopEnd = min(audio.loopEnd, audio.left.count)
                if z.sampleMode == 3 { zone.loopUntilRelease = true }
            }
            if z.tuneCents != 0 { zone.tune = Float(z.tuneCents) }
            // Attenuation in centibels, scaled by 0.4 as most players do (EMU hardware did).
            if z.attenuation != 0 { zone.gain = Self.rounded(-Float(z.attenuation) / 10 * 0.4) }
            if z.pan != 0 { zone.pan = Self.rounded(z.pan) }
            if z.attack > 0.0015 { zone.attack = Self.rounded(z.attack) }
            if z.hold > 0 { zone.hold = Self.rounded(z.hold) }
            if z.sustain < 1 {
                zone.sustain = Self.rounded(z.sustain)
                // The SoundFont's decay runs down to -100 dB; the sampler's decay curve is about three times faster.
                zone.decay = Self.rounded(max(z.decay * 0.35, 0.001))
            }
            zone.release = Self.rounded(max(z.release, 0.005))
            zones.append(zone)
        }
        let sampler = MusicSampler(zones: zones, soundFont: soundFontPath, preset: preset.name,
                                   program: preset.bank == 0 && (0..<128).contains(preset.program) ? preset.program : nil)
        return (sampler, files, unsupported.sorted())
    }

    private static func rounded(_ v: Float) -> Float { (v * 10000).rounded() / 10000 }

    /// A sample name as a file name: letters, digits, spaces, '-' and '_' (others become '_').
    public static func fileName(_ name: String) -> String {
        let cleaned = String(name.map { $0.isLetter || $0.isNumber || $0 == " " || $0 == "-" || $0 == "_" ? $0 : "_" })
            .trimmingCharacters(in: .whitespaces)
        return cleaned.isEmpty ? "sample" : cleaned
    }
}
