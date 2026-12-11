#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// How the terminal is told colors: 24-bit (`COLORTERM=truecolor`, most current terminals) or
/// the 256-color palette.
package enum TerminalColorMode: Sendable {
    case trueColor, palette256

    /// From `COLORTERM` (and `ENGINE_TERMINAL_COLORS=256|truecolor` to override it).
    package static func fromEnvironment(_ environment: [String: String]) -> TerminalColorMode {
        switch environment["ENGINE_TERMINAL_COLORS"]?.lowercased() {
        case "256": return .palette256
        case "truecolor", "24bit": return .trueColor
        default: break
        }
        let colorTerm = environment["COLORTERM"]?.lowercased() ?? ""
        if colorTerm.contains("truecolor") || colorTerm.contains("24bit") { return .trueColor }
        // Terminal.app before macOS 26 has no 24-bit color, and says so only through TERM_PROGRAM.
        if environment["TERM_PROGRAM"] == "Apple_Terminal" { return .palette256 }
        return .trueColor
    }
}

/// Draws frames as terminal text: each cell is two pixels, a half block (`▀` or `▄`) with one
/// pixel as the foreground color and the other as the background. Only cells that changed since
/// the last frame are written, inside a synchronized update so the terminal shows whole frames.
///
/// The terminal parsing the bytes is usually the bottleneck, so the output is kept small: a
/// color within `tolerance` of the one already set is reused instead of set again, the block
/// (upper or lower half, full, or blank) is picked to need the fewest color changes, both colors
/// go in one escape, and the cursor moves with the shortest sequence.
package struct TerminalFrameEncoder {
    /// A cell's two colors, 0xRRGGBB (or palette indices in `palette256`).
    package struct Cell: Equatable, Sendable {
        package var top: UInt32
        package var bottom: UInt32
        package init(top: UInt32, bottom: UInt32) {
            self.top = top
            self.bottom = bottom
        }
    }

    package var colorMode: TerminalColorMode
    /// A cell whose channels all moved by at most this much is left as it is (temporal noise
    /// would otherwise rewrite most of the screen every frame), and a color this close to the
    /// one already set is drawn with that one. Keep it small: colors carried along a row by the
    /// second rule show as streaks running right from edges, and skipped cells as trails behind
    /// moving things. Palette colors are always compared exactly.
    package var tolerance: Int32 = 3
    /// Low bits dropped from each channel before encoding (0 to 7), so more cells match and
    /// frames get smaller. `TerminalWindow` raises it while the terminal falls behind: unlike a
    /// larger `tolerance` it is the same everywhere on screen, so it bands but never streaks.
    /// True color only.
    package var quantization: Int = 0

    /// What each cell shows now (after reuse of nearby colors), to compare the next frame with.
    private var previous: [Cell] = []
    private var columns = 0
    private var rows = 0

    package init(colorMode: TerminalColorMode = .trueColor) {
        self.colorMode = colorMode
    }

    /// The next frame redraws every cell (after a resize, or when something else drew).
    package mutating func invalidate() {
        previous.removeAll()
    }

    /// The bytes that draw `image` over `columns` x `rows` cells, scaled to fit.
    package mutating func encode(_ image: Image, columns: Int, rows: Int) -> [UInt8] {
        var out: [UInt8] = []
        encode(cells: Self.cells(from: image, columns: columns, rows: rows), columns: columns, rows: rows, into: &out)
        return out
    }

    package mutating func encode(cells colors: [Cell], columns: Int, rows: Int) -> [UInt8] {
        var out: [UInt8] = []
        encode(cells: colors, columns: columns, rows: rows, into: &out)
        return out
    }

    /// Appends the bytes that draw `colors` to `out`.
    package mutating func encode(cells colors: [Cell], columns: Int, rows: Int, into out: inout [UInt8]) {
        precondition(colors.count == columns * rows)
        let mapped = colorMode == .palette256
        // In palette mode cells hold palette indices, so they are compared after mapping.
        let bits = mapped ? 0 : max(0, min(7, quantization))
        let cells = mapped ? colors.map { Cell(top: Self.paletteIndex($0.top), bottom: Self.paletteIndex($0.bottom)) }
            : bits > 0 ? colors.map { Cell(top: Self.quantize($0.top, bits), bottom: Self.quantize($0.bottom, bits)) }
            : colors
        let tolerance = mapped ? 0 : max(0, self.tolerance)
        out.reserveCapacity(out.count + columns * rows * 12)
        out += Self.syncBegin
        let full = columns != self.columns || rows != self.rows || previous.count != cells.count
        if full {
            out += Self.resetAndClear
            previous = cells
            self.columns = columns
            self.rows = rows
        }
        var cursorRow = -1, cursorColumn = -1
        var foreground: UInt32? = nil
        var background: UInt32? = nil
        // Moved out while the loop (which calls methods on self) writes it.
        var shown: [Cell] = []
        swap(&shown, &previous)
        defer { swap(&shown, &previous) }
        shown.withUnsafeMutableBufferPointer { previous in
            cells.withUnsafeBufferPointer { cells in
                for row in 0..<rows {
                    for column in 0..<columns {
                        let index = row * columns + column
                        var top = cells[index].top, bottom = cells[index].bottom
                        if !full, Self.close(top, previous[index].top, tolerance), Self.close(bottom, previous[index].bottom, tolerance) {
                            continue
                        }
                        // Colors close to those already set are drawn with them.
                        if let fg = foreground, Self.close(top, fg, tolerance) { top = fg }
                        else if let bg = background, Self.close(top, bg, tolerance) { top = bg }
                        if let fg = foreground, Self.close(bottom, fg, tolerance) { bottom = fg }
                        else if let bg = background, Self.close(bottom, bg, tolerance) { bottom = bg }
                        if top != bottom, Self.close(top, bottom, tolerance) { bottom = top }
                        previous[index] = Cell(top: top, bottom: bottom)

                        moveCursor(fromRow: cursorRow, column: cursorColumn, toRow: row, column: column, into: &out)
                        if top == bottom {
                            if top == background {
                                out.append(UInt8(ascii: " "))
                            } else if top == foreground {
                                out += Self.fullBlock
                            } else {
                                appendColors(foreground: nil, background: top, into: &out)
                                background = top
                                out.append(UInt8(ascii: " "))
                            }
                        } else {
                            // ▀ shows the top as the foreground, ▄ the bottom: whichever changes fewer colors.
                            let upperCost = (foreground == top ? 0 : 1) + (background == bottom ? 0 : 1)
                            let lowerCost = (foreground == bottom ? 0 : 1) + (background == top ? 0 : 1)
                            let (fg, bg, glyph) = lowerCost < upperCost ? (bottom, top, Self.lowerHalf) : (top, bottom, Self.upperHalf)
                            appendColors(foreground: fg == foreground ? nil : fg, background: bg == background ? nil : bg, into: &out)
                            foreground = fg
                            background = bg
                            out += glyph
                        }
                        cursorRow = row
                        cursorColumn = column + 1
                    }
                }
            }
        }
        out += Self.syncEnd
    }

    /// The shortest move: none, forward along the row, to the next row's start, or absolute.
    private func moveCursor(fromRow: Int, column fromColumn: Int, toRow row: Int, column: Int, into out: inout [UInt8]) {
        if fromRow == row, fromColumn == column { return }
        if fromRow == row, column > fromColumn {
            out += Self.csi
            if column - fromColumn > 1 { Self.appendNumber(column - fromColumn, to: &out) }
            out.append(UInt8(ascii: "C"))
        } else if fromRow >= 0, row == fromRow + 1 {
            // Raw mode doesn't turn \n into \r\n, so both are sent.
            out.append(0x0D)
            out.append(0x0A)
            if column > 0 {
                out += Self.csi
                if column > 1 { Self.appendNumber(column, to: &out) }
                out.append(UInt8(ascii: "C"))
            }
        } else {
            out += Self.csi
            Self.appendNumber(row + 1, to: &out)
            out.append(UInt8(ascii: ";"))
            Self.appendNumber(column + 1, to: &out)
            out.append(UInt8(ascii: "H"))
        }
    }

    /// One SGR escape setting the foreground, the background or both (nil leaves one as it is).
    private func appendColors(foreground: UInt32?, background: UInt32?, into out: inout [UInt8]) {
        guard foreground != nil || background != nil else { return }
        out += Self.csi
        if let foreground { appendColor(foreground, selector: Self.foregroundSelector, into: &out) }
        if foreground != nil, background != nil { out.append(UInt8(ascii: ";")) }
        if let background { appendColor(background, selector: Self.backgroundSelector, into: &out) }
        out.append(UInt8(ascii: "m"))
    }

    private func appendColor(_ color: UInt32, selector: [UInt8], into out: inout [UInt8]) {
        out += selector
        if colorMode == .palette256 {
            out += Self.paletteSelector
            Self.appendNumber(Int(color), to: &out)
        } else {
            out += Self.rgbSelector
            Self.appendNumber(Int(color >> 16), to: &out)
            out.append(UInt8(ascii: ";"))
            Self.appendNumber(Int((color >> 8) & 0xFF), to: &out)
            out.append(UInt8(ascii: ";"))
            Self.appendNumber(Int(color & 0xFF), to: &out)
        }
    }

    // MARK: - Byte constants

    private static let csi: [UInt8] = [0x1B, UInt8(ascii: "[")]
    private static let syncBegin = escape("[?2026h")
    private static let syncEnd = escape("[?2026l")
    private static let resetAndClear = escape("[0m") + escape("[2J")
    private static let foregroundSelector = Array("38;".utf8)
    private static let backgroundSelector = Array("48;".utf8)
    private static let paletteSelector = Array("5;".utf8)
    private static let rgbSelector = Array("2;".utf8)
    private static let upperHalf: [UInt8] = [0xE2, 0x96, 0x80]  // ▀ U+2580
    private static let lowerHalf: [UInt8] = [0xE2, 0x96, 0x84]  // ▄ U+2584
    private static let fullBlock: [UInt8] = [0xE2, 0x96, 0x88]  // █ U+2588

    // MARK: - Sampling

    /// Averages `image` into cells: each cell covers a block of pixels, its top half and its
    /// bottom half averaged separately, in linear light so thin bright details don't darken.
    package static func cells(from image: Image, columns: Int, rows: Int) -> [Cell] {
        image.pixels.withUnsafeBufferPointer {
            cells(from: $0, width: image.width, height: image.height, bgra: false, columns: columns, rows: rows)
        }
    }

    /// `cells(from:)` for 4-byte pixels, RGBA or (`bgra`) BGRA, rows top first.
    package static func cells(from pixels: UnsafeBufferPointer<UInt8>, width: Int, height: Int, bgra: Bool,
                              columns: Int, rows: Int) -> [Cell] {
        guard columns > 0, rows > 0 else { return [] }
        var cells = [Cell](repeating: Cell(top: 0, bottom: 0), count: columns * rows)
        guard width > 0, height > 0, pixels.count >= width * height * 4, let base = pixels.baseAddress else { return cells }
        let halves = rows * 2
        let (redOffset, blueOffset) = bgra ? (2, 0) : (0, 2)
        if width == columns, height == halves {
            // A pixel per half cell (reduced on the GPU): nothing to average.
            cells.withUnsafeMutableBufferPointer { cells in
                var p = base
                for half in 0..<halves {
                    let rowStart = (half >> 1) * columns
                    let isTop = half & 1 == 0
                    for column in 0..<columns {
                        let color = UInt32(p[redOffset]) << 16 | UInt32(p[1]) << 8 | UInt32(p[blueOffset])
                        if isTop { cells[rowStart + column].top = color } else { cells[rowStart + column].bottom = color }
                        p += 4
                    }
                }
            }
            return cells
        }
        linearTable.withUnsafeBufferPointer { toLinear in
            let toLinear = toLinear.baseAddress!
            for half in 0..<halves {
                let y0 = half * height / halves
                let y1 = min(max((half + 1) * height / halves, y0 + 1), height)
                for column in 0..<columns {
                    let x0 = column * width / columns
                    let x1 = min(max((column + 1) * width / columns, x0 + 1), width)
                    // Linear light in 16-bit fixed point, summed as integers.
                    var r = 0, g = 0, b = 0
                    for y in y0..<y1 {
                        var p = base + (y * width + x0) * 4
                        for _ in x0..<x1 {
                            r &+= Int(toLinear[Int(p[redOffset])])
                            g &+= Int(toLinear[Int(p[1])])
                            b &+= Int(toLinear[Int(p[blueOffset])])
                            p += 4
                        }
                    }
                    let count = (y1 - y0) * (x1 - x0)
                    let color = (encode(r, count) << 16) | (encode(g, count) << 8) | encode(b, count)
                    let index = (half / 2) * columns + column
                    if half % 2 == 0 { cells[index].top = color } else { cells[index].bottom = color }
                }
            }
        }
        return cells
    }

    /// sRGB byte to linear light, 0...65535.
    private static let linearTable: [UInt16] = (0..<256).map { code in
        let c = Float(code) / 255
        let linear = c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4)
        return UInt16((linear * 65535).rounded())
    }

    /// Linear [0, 1] to an sRGB byte, through a table fine enough for 8 bits out.
    private static let sRGBTable: [UInt8] = (0..<4096).map { i in
        let c = Float(i) / 4095
        let s = c <= 0.0031308 ? c * 12.92 : 1.055 * pow(c, 1 / 2.4) - 0.055
        return UInt8(max(0, min(255, (s * 255).rounded())))
    }

    /// The average of `count` linear values summing to `sum`, as an sRGB byte.
    @inline(__always)
    private static func encode(_ sum: Int, _ count: Int) -> UInt32 {
        // 65535 linear to the table's 4095 steps, rounded.
        let index = (2 * sum * 4095 + count * 65535) / (2 * count * 65535)
        return UInt32(sRGBTable[min(index, 4095)])
    }

    // MARK: - Colors

    /// Each channel of 0xRRGGBB rounded to a multiple of `1 << bits` (the nearest, so the average
    /// brightness stays put), 255 kept reachable.
    @inline(__always)
    static func quantize(_ color: UInt32, _ bits: Int) -> UInt32 {
        let step = UInt32(1) << UInt32(bits)
        func channel(_ c: UInt32) -> UInt32 { min(255, (c + step / 2) / step * step) }
        return channel((color >> 16) & 0xFF) << 16 | channel((color >> 8) & 0xFF) << 8 | channel(color & 0xFF)
    }

    @inline(__always)
    private static func close(_ a: UInt32, _ b: UInt32, _ tolerance: Int32) -> Bool {
        if a == b { return true }
        if tolerance == 0 { return false }
        let dr = Int32((a >> 16) & 0xFF) - Int32((b >> 16) & 0xFF)
        let dg = Int32((a >> 8) & 0xFF) - Int32((b >> 8) & 0xFF)
        let db = Int32(a & 0xFF) - Int32(b & 0xFF)
        return abs(dr) <= tolerance && abs(dg) <= tolerance && abs(db) <= tolerance
    }

    /// The nearest xterm palette entry to 0xRRGGBB: the 6x6x6 cube (16–231) or the gray ramp (232–255).
    package static func paletteIndex(_ color: UInt32) -> UInt32 {
        let r = Int(color >> 16), g = Int((color >> 8) & 0xFF), b = Int(color & 0xFF)
        let levels = [0, 95, 135, 175, 215, 255]
        func level(_ v: Int) -> Int { v < 48 ? 0 : v < 115 ? 1 : (v - 35) / 40 }
        let (lr, lg, lb) = (level(r), level(g), level(b))
        let cube = (levels[lr], levels[lg], levels[lb])
        let gray = (r + g + b) / 3
        let grayStep = gray > 238 ? 23 : max(0, (gray - 3) / 10)
        let grayValue = 8 + grayStep * 10
        func distance(_ x: (Int, Int, Int)) -> Int {
            let dr = x.0 - r, dg = x.1 - g, db = x.2 - b
            return dr * dr + dg * dg + db * db
        }
        if distance((grayValue, grayValue, grayValue)) < distance(cube) { return UInt32(232 + grayStep) }
        return UInt32(16 + 36 * lr + 6 * lg + lb)
    }

    // MARK: - Bytes

    package static func escape(_ sequence: String) -> [UInt8] {
        [0x1B] + Array(sequence.utf8)
    }

    @inline(__always)
    private static func appendNumber(_ value: Int, to out: inout [UInt8]) {
        let zero = UInt8(ascii: "0")
        if value < 10 {
            out.append(zero + UInt8(value))
        } else if value < 100 {
            out.append(zero + UInt8(value / 10))
            out.append(zero + UInt8(value % 10))
        } else if value < 1000 {
            out.append(zero + UInt8(value / 100))
            out.append(zero + UInt8(value / 10 % 10))
            out.append(zero + UInt8(value % 10))
        } else {
            out += Array(String(value).utf8)
        }
    }
}
