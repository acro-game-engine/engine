#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Standard MIDI Files (.mid), read and written in pure Swift: format 0 and 1 (format 2 reads
// as format 1), ticks-per-quarter or SMPTE timing, running status, note-on with velocity 0 as a
// note-off, meta events (tempo, time and key signature, names, markers, text) and system
// exclusive messages (kept as raw bytes). Events carry absolute ticks; the writer turns them
// back into delta times. `MusicBuild.midiFile()` (MusicMIDIExport.swift) writes songs as MIDI and
// `MusicMIDIImport` (MusicMIDIImport.swift) turns MIDI into a `.music` song.

/// One event in a MIDI track, at an absolute tick.
public struct MIDIEvent: Equatable, Sendable {
    public enum Kind: Equatable, Sendable {
        case noteOff(channel: Int, note: Int, velocity: Int)
        /// Velocity 0 is read as a note-off, so `noteOn` always has velocity 1...127.
        case noteOn(channel: Int, note: Int, velocity: Int)
        case polyPressure(channel: Int, note: Int, value: Int)
        case controlChange(channel: Int, controller: Int, value: Int)
        case programChange(channel: Int, program: Int)
        case channelPressure(channel: Int, value: Int)
        /// -8192...8191.
        case pitchBend(channel: Int, value: Int)
        /// Type 0x00...0x7F and its bytes (end of track is written by the writer, not stored).
        case meta(type: Int, data: [UInt8])
        /// F0 or F7 messages, raw bytes after the status byte.
        case sysex(status: UInt8, data: [UInt8])
    }

    public var tick: Int
    public var kind: Kind

    public init(tick: Int, _ kind: Kind) {
        self.tick = tick
        self.kind = kind
    }

    /// The channel (0...15) of a channel message, nil for meta and sysex.
    public var channel: Int? {
        switch kind {
        case .noteOff(let c, _, _), .noteOn(let c, _, _), .polyPressure(let c, _, _), .controlChange(let c, _, _),
             .programChange(let c, _), .channelPressure(let c, _), .pitchBend(let c, _): c
        case .meta, .sysex: nil
        }
    }

    // MARK: Meta helpers

    public static let metaText = 0x01
    public static let metaTrackName = 0x03
    public static let metaInstrumentName = 0x04
    public static let metaMarker = 0x06
    public static let metaCuePoint = 0x07
    public static let metaEndOfTrack = 0x2F
    public static let metaTempo = 0x51
    public static let metaTimeSignature = 0x58
    public static let metaKeySignature = 0x59

    public static func text(_ type: Int, _ text: String, at tick: Int) -> MIDIEvent { MIDIEvent(tick: tick, .meta(type: type, data: Array(text.utf8))) }

    /// A tempo in microseconds per quarter note.
    public static func tempo(microsecondsPerQuarter us: Int, at tick: Int) -> MIDIEvent {
        let v = min(max(us, 1), 0xFF_FFFF)
        return MIDIEvent(tick: tick, .meta(type: metaTempo, data: [UInt8(v >> 16 & 0xFF), UInt8(v >> 8 & 0xFF), UInt8(v & 0xFF)]))
    }

    /// `numerator` / `denominator` (a power of two).
    public static func timeSignature(_ numerator: Int, _ denominator: Int, at tick: Int) -> MIDIEvent {
        var power = 0
        while (1 << power) < denominator && power < 7 { power += 1 }
        return MIDIEvent(tick: tick, .meta(type: metaTimeSignature, data: [UInt8(min(max(numerator, 1), 255)), UInt8(power), 24, 8]))
    }

    /// `sharps` -7 (seven flats) ... 7 (seven sharps); `minor` sets the mode.
    public static func keySignature(sharps: Int, minor: Bool, at tick: Int) -> MIDIEvent {
        MIDIEvent(tick: tick, .meta(type: metaKeySignature, data: [UInt8(bitPattern: Int8(min(max(sharps, -7), 7))), minor ? 1 : 0]))
    }

    /// The text of a text-like meta event (names, markers, text), else nil.
    public var metaText: String? {
        guard case .meta(let type, let data) = kind, (1...15).contains(type) else { return nil }
        return String(decoding: data, as: UTF8.self)
    }

    /// Microseconds per quarter note, for a tempo event.
    public var tempoMicroseconds: Int? {
        guard case .meta(let type, let d) = kind, type == Self.metaTempo, d.count >= 3 else { return nil }
        return Int(d[0]) << 16 | Int(d[1]) << 8 | Int(d[2])
    }

    /// (numerator, denominator) for a time signature event.
    public var timeSignature: (Int, Int)? {
        guard case .meta(let type, let d) = kind, type == Self.metaTimeSignature, d.count >= 2 else { return nil }
        return (Int(d[0]), 1 << min(Int(d[1]), 7))
    }

    /// (sharps, minor) for a key signature event.
    public var keySignature: (sharps: Int, minor: Bool)? {
        guard case .meta(let type, let d) = kind, type == Self.metaKeySignature, d.count >= 2 else { return nil }
        return (Int(Int8(bitPattern: d[0])), d[1] != 0)
    }
}

public struct MIDIError: Error, CustomStringConvertible, Sendable {
    public var description: String
    public init(_ description: String) { self.description = description }
}

/// A Standard MIDI File.
public struct MIDIFile: Equatable, Sendable {
    /// 0 (one track), 1 (simultaneous tracks) or 2 (independent patterns).
    public var format: Int
    /// Ticks per quarter note (when `smpte` is nil).
    public var ticksPerQuarter: Int
    /// SMPTE timing instead: frames per second (24, 25, 29, 30) and ticks per frame.
    public var smpte: (framesPerSecond: Int, ticksPerFrame: Int)?
    /// Each track's events in tick order.
    public var tracks: [[MIDIEvent]]
    /// Problems found while reading (a truncated track, a bad length…); the rest was read.
    public var warnings: [String] = []
    /// The tick each track ends at (its end-of-track event); when writing, a track ends there
    /// if that is after its last event (so a song can end on a bar line after a rest).
    public var trackEnds: [Int] = []

    public init(format: Int = 1, ticksPerQuarter: Int = 480, tracks: [[MIDIEvent]] = []) {
        self.format = format
        self.ticksPerQuarter = ticksPerQuarter
        self.tracks = tracks
    }

    public static func == (a: MIDIFile, b: MIDIFile) -> Bool {
        a.format == b.format && a.ticksPerQuarter == b.ticksPerQuarter && a.smpte?.0 == b.smpte?.0 && a.smpte?.1 == b.smpte?.1
            && a.tracks == b.tracks
    }

    /// Ticks per quarter note, with SMPTE timing converted at 120 BPM (SMPTE files have no tempo).
    public var effectiveTicksPerQuarter: Double {
        if let smpte { return 0.5 * Double(smpte.framesPerSecond) * Double(max(smpte.ticksPerFrame, 1)) }
        return Double(max(ticksPerQuarter, 1))
    }

    // MARK: Reading

    /// Reads a `.mid` file (also inside a RIFF "RMID" wrapper).
    public static func parse(_ data: Data) throws -> MIDIFile {
        var bytes = [UInt8](data)
        // RIFF RMID: the SMF is the "data" chunk.
        if bytes.count >= 20, Array(bytes[0..<4]) == Array("RIFF".utf8), Array(bytes[8..<12]) == Array("RMID".utf8) {
            var i = 12
            while i + 8 <= bytes.count {
                let id = String(decoding: bytes[i..<i + 4], as: UTF8.self)
                let size = Int(bytes[i + 4]) | Int(bytes[i + 5]) << 8 | Int(bytes[i + 6]) << 16 | Int(bytes[i + 7]) << 24
                if id == "data" { bytes = Array(bytes[(i + 8)..<min(i + 8 + size, bytes.count)]); break }
                i += 8 + size + (size & 1)
            }
        }
        var reader = MIDIByteReader(bytes)
        guard reader.remaining >= 14, reader.tag() == "MThd" else { throw MIDIError("not a MIDI file (no MThd header)") }
        let headerLength = Int(reader.u32())
        guard headerLength >= 6, reader.remaining >= headerLength else { throw MIDIError("the MIDI header is truncated") }
        let format = Int(reader.u16())
        let trackCount = Int(reader.u16())
        let division = reader.u16()
        reader.skip(headerLength - 6)
        guard format <= 2 else { throw MIDIError("unknown MIDI format \(format)") }
        var file = MIDIFile(format: format, ticksPerQuarter: 480, tracks: [])
        if division & 0x8000 != 0 {
            let fps = Int(-Int8(bitPattern: UInt8(division >> 8)))
            file.smpte = (fps == 29 ? 30 : fps, Int(division & 0xFF))
        } else {
            guard division > 0 else { throw MIDIError("the MIDI header has 0 ticks per quarter note") }
            file.ticksPerQuarter = Int(division)
        }
        while reader.remaining >= 8 && file.tracks.count < max(trackCount, 1) * 4 {
            let tag = reader.tag()
            var length = Int(reader.u32())
            if length > reader.remaining {
                file.warnings.append("track \(file.tracks.count + 1) is truncated (\(length) bytes declared, \(reader.remaining) left)")
                length = reader.remaining
            }
            let chunk = reader.take(length)
            guard tag == "MTrk" else { continue }  // unknown chunks are skipped
            var end = 0
            file.tracks.append(parseTrack(chunk, index: file.tracks.count + 1, end: &end, warnings: &file.warnings))
            file.trackEnds.append(end)
        }
        if file.tracks.count != trackCount {
            file.warnings.append("the header lists \(trackCount) tracks but \(file.tracks.count) were found")
        }
        return file
    }

    private static func parseTrack(_ bytes: [UInt8], index: Int, end: inout Int, warnings: inout [String]) -> [MIDIEvent] {
        var r = MIDIByteReader(bytes)
        var events: [MIDIEvent] = []
        defer { end = max(end, events.last?.tick ?? 0) }
        var tick = 0
        var running: UInt8 = 0
        while r.remaining > 0 {
            guard let delta = r.varLength() else { warnings.append("track \(index): a delta time runs past the end"); break }
            tick += delta
            guard r.remaining > 0 else { break }
            var status = r.peek()
            if status & 0x80 != 0 {
                r.skip(1)
            } else {
                // Running status: the previous channel status, this byte is data.
                guard running != 0 else { warnings.append("track \(index): data byte without a status at tick \(tick)"); break }
                status = running
            }
            switch status {
            case 0xFF:
                // (Meta and sysex events cancel running status in the spec; some writers keep
                // using it afterwards, so it is kept here.)
                guard r.remaining > 0 else { break }
                let type = Int(r.byte())
                guard let length = r.varLength(), length <= r.remaining else {
                    warnings.append("track \(index): a meta event runs past the end")
                    return events
                }
                let data = r.take(length)
                if type == MIDIEvent.metaEndOfTrack { end = tick; return events }
                events.append(MIDIEvent(tick: tick, .meta(type: type, data: data)))
            case 0xF0, 0xF7:
                guard let length = r.varLength(), length <= r.remaining else {
                    warnings.append("track \(index): a system exclusive message runs past the end")
                    return events
                }
                events.append(MIDIEvent(tick: tick, .sysex(status: status, data: r.take(length))))
            case 0xF1...0xFE:
                // System common / real-time bytes don't belong in files; skip their data.
                running = 0
                let sizes: [UInt8: Int] = [0xF1: 1, 0xF2: 2, 0xF3: 1]
                r.skip(min(sizes[status] ?? 0, r.remaining))
            default:
                running = status
                let channel = Int(status & 0x0F)
                let needed = (status & 0xF0 == 0xC0 || status & 0xF0 == 0xD0) ? 1 : 2
                guard r.remaining >= needed else { warnings.append("track \(index): a message is cut off at the end"); return events }
                let a = Int(r.byte() & 0x7F)
                let b = needed == 2 ? Int(r.byte() & 0x7F) : 0
                let kind: MIDIEvent.Kind
                switch status & 0xF0 {
                case 0x80: kind = .noteOff(channel: channel, note: a, velocity: b)
                case 0x90: kind = b == 0 ? .noteOff(channel: channel, note: a, velocity: 64) : .noteOn(channel: channel, note: a, velocity: b)
                case 0xA0: kind = .polyPressure(channel: channel, note: a, value: b)
                case 0xB0: kind = .controlChange(channel: channel, controller: a, value: b)
                case 0xC0: kind = .programChange(channel: channel, program: a)
                case 0xD0: kind = .channelPressure(channel: channel, value: a)
                default: kind = .pitchBend(channel: channel, value: (a | b << 7) - 8192)
                }
                events.append(MIDIEvent(tick: tick, kind))
            }
        }
        warnings.append("track \(index) has no end-of-track event")
        return events
    }

    // MARK: Writing

    /// The file's bytes. Events are sorted by tick (stable), written with running status, and
    /// each track gets its end-of-track event.
    public func data() -> Data {
        var out: [UInt8] = []
        func u16(_ v: Int) { out += [UInt8(v >> 8 & 0xFF), UInt8(v & 0xFF)] }
        func u32(_ v: Int) { out += [UInt8(v >> 24 & 0xFF), UInt8(v >> 16 & 0xFF), UInt8(v >> 8 & 0xFF), UInt8(v & 0xFF)] }
        out += Array("MThd".utf8)
        u32(6)
        u16(format)
        u16(tracks.count)
        if let smpte {
            out.append(UInt8(bitPattern: Int8(-min(max(smpte.framesPerSecond, 1), 127))))
            out.append(UInt8(min(max(smpte.ticksPerFrame, 1), 255)))
        } else {
            u16(min(max(ticksPerQuarter, 1), 0x7FFF))
        }
        for (i, track) in tracks.enumerated() {
            let body = Self.encodeTrack(track, end: i < trackEnds.count ? trackEnds[i] : 0)
            out += Array("MTrk".utf8)
            u32(body.count)
            out += body
        }
        return Data(out)
    }

    static func encodeTrack(_ events: [MIDIEvent], end: Int = 0) -> [UInt8] {
        var out: [UInt8] = []
        var tick = 0
        var running: UInt8 = 0
        let sorted = events.enumerated().sorted { ($0.element.tick, $0.offset) < ($1.element.tick, $1.offset) }.map(\.element)
        func varLength(_ value: Int) {
            var v = max(value, 0)
            var buffer = [UInt8(v & 0x7F)]
            v >>= 7
            while v > 0 {
                buffer.insert(UInt8(v & 0x7F | 0x80), at: 0)
                v >>= 7
            }
            out += buffer
        }
        func channel(_ status: Int, _ c: Int, _ data: [Int]) {
            let s = UInt8(status | (c & 0x0F))
            if s != running { out.append(s); running = s }
            out += data.map { UInt8(min(max($0, 0), 127)) }
        }
        for event in sorted {
            varLength(event.tick - tick)
            tick = event.tick
            switch event.kind {
            case .noteOff(let c, let n, let v): channel(0x80, c, [n, v])
            case .noteOn(let c, let n, let v): channel(0x90, c, [n, max(v, 1)])
            case .polyPressure(let c, let n, let v): channel(0xA0, c, [n, v])
            case .controlChange(let c, let n, let v): channel(0xB0, c, [n, v])
            case .programChange(let c, let p): channel(0xC0, c, [p])
            case .channelPressure(let c, let v): channel(0xD0, c, [v])
            case .pitchBend(let c, let v):
                let raw = min(max(v + 8192, 0), 16383)
                channel(0xE0, c, [raw & 0x7F, raw >> 7])
            case .meta(let type, let data):
                running = 0
                out += [0xFF, UInt8(type & 0x7F)]
                varLength(data.count)
                out += data
            case .sysex(let status, let data):
                running = 0
                out.append(status)
                varLength(data.count)
                out += data
            }
        }
        varLength(max(end - tick, 0))
        out += [0xFF, UInt8(MIDIEvent.metaEndOfTrack), 0]
        return out
    }
}

/// Big-endian reading over a byte array (bounds-checked: reads past the end give 0).
struct MIDIByteReader {
    let bytes: [UInt8]
    var index = 0
    init(_ bytes: [UInt8]) { self.bytes = bytes }
    var remaining: Int { bytes.count - index }
    func peek() -> UInt8 { index < bytes.count ? bytes[index] : 0 }
    mutating func byte() -> UInt8 {
        defer { index += 1 }
        return index < bytes.count ? bytes[index] : 0
    }
    mutating func skip(_ n: Int) { index = min(index + max(n, 0), bytes.count) }
    mutating func take(_ n: Int) -> [UInt8] {
        let end = min(index + max(n, 0), bytes.count)
        defer { index = end }
        return Array(bytes[index..<end])
    }
    mutating func u16() -> UInt16 { UInt16(byte()) << 8 | UInt16(byte()) }
    mutating func u32() -> UInt32 { UInt32(u16()) << 16 | UInt32(u16()) }
    mutating func tag() -> String { String(decoding: take(4), as: UTF8.self) }
    /// A variable-length quantity (at most 4 bytes); nil if it runs past the end.
    mutating func varLength() -> Int? {
        var value = 0
        for _ in 0..<4 {
            guard remaining > 0 else { return nil }
            let b = byte()
            value = value << 7 | Int(b & 0x7F)
            if b & 0x80 == 0 { return value }
        }
        return value
    }
}
