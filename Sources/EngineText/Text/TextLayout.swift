import EngineCore
import EngineGraphics
import EngineScene

public enum TextAlignment: String, Codable, Sendable, CaseIterable {
    case left, center, right
}

/// One glyph placed by `TextLayout`.
public struct PositionedGlyph: Sendable {
    public var glyph: Font.Glyph
    /// The glyph origin: x is the pen position, y the baseline, in pixels from the layout's top-left.
    public var x: Float
    public var y: Float
    /// Index into `TextLayout.lines`.
    public var line: Int
    /// The font it comes from: 0 the layout's font, k its `fallbacks[k - 1]` (`Font.resolve`).
    public var fallback: UInt8 = 0
}

/// Text broken into lines and positioned, without touching the GPU. Scalars are looked up one
/// glyph each (in the font, else its `fallbacks`: CJK, emoji, other scripts) and advanced by
/// the font's advance plus pair kerning. Complex shaping (ligatures, Arabic joining, combining
/// marks) is not supported; see `Font`.
///
/// - `\n` (and `\r\n`) start a new line; a tab is a space; other control characters are skipped.
/// - With `maxWidth`, lines break at spaces so that they fit; a word wider than the box is
///   broken between glyphs (at least one glyph per line), so CJK text without spaces wraps
///   too. Spaces at a break are dropped, as are trailing spaces. Without `maxWidth` only
///   explicit newlines break lines.
/// - `alignment` places each line within the box: `maxWidth`, or the widest line without one.
/// - `rightToLeft`: runs of right-to-left letters (Hebrew, Arabic…, with the spaces and
///   punctuation between them) are shown in visual order, reversed in place; digits in them
///   stay left to right. A basic display, not the Unicode bidi algorithm. Off by default (a text
///   field's caret follows logical order).
///
/// Coordinates are pixels with y down, relative to the top-left of the box. Every line is
/// `lineHeight` tall (the font's ascent - descent + line gap, times `lineSpacing`). Even empty
/// text has one line.
public struct TextLayout {
    public struct Line: Sendable {
        /// Range in `glyphs`.
        public var glyphs: Range<Int>
        /// Width of the line's advances.
        public var width: Float
        /// Left edge of the line within the box (set by the alignment).
        public var x: Float
    }

    public private(set) var glyphs: [PositionedGlyph] = []
    public private(set) var lines: [Line] = []
    /// Width of the widest line. Alignment is relative to `maxWidth` when one was given, but
    /// this stays the measured width of the text.
    public private(set) var width: Float = 0
    /// `lines.count * lineHeight`.
    public private(set) var height: Float = 0
    /// The em size in pixels.
    public let size: Float
    public let lineHeight: Float

    public var bounds: Vec2 { Vec2(width, height) }

    private struct G {
        var glyph: Font.Glyph
        var fallback: UInt8
    }

    public init(_ text: String, font: Font, size: Float, maxWidth: Float? = nil,
                alignment: TextAlignment = .left, lineSpacing: Float = 1, rightToLeft: Bool = false) {
        self.size = size
        lineHeight = font.lineHeight * size * lineSpacing

        func advance(_ g: G) -> Float { font.resolve(g.fallback).advance(of: g.glyph) }
        func kerning(_ a: G, _ b: G) -> Float { a.fallback == b.fallback ? font.resolve(a.fallback).kerning(a.glyph, b.glyph) : 0 }
        func advanceWidth(_ run: [G]) -> Float {
            var total: Float = 0
            for (i, g) in run.enumerated() {
                total += advance(g)
                if i + 1 < run.count { total += kerning(g, run[i + 1]) }
            }
            return total * size
        }

        var broken: [[G]] = []
        let space = G(glyph: font.glyph(for: " "), fallback: 0)
        for paragraph in text.unicodeScalars.split(separator: "\n", omittingEmptySubsequences: false) {
            let scalars = rightToLeft ? Self.visualOrder(Array(paragraph)) : Array(paragraph)
            // Words, each with the spaces before it.
            var words: [(spaces: Int, glyphs: [G])] = []
            var word: [G] = []
            var wordSpaces = 0, pending = 0
            for scalar in scalars {
                if scalar == " " || scalar == "\t" {
                    if !word.isEmpty { words.append((wordSpaces, word)); word = [] }
                    pending += 1
                } else if scalar.value >= 0x20, scalar.value != 0x7F, !(0xFE00...0xFE0F).contains(scalar.value), scalar.value != 0x200D {
                    if word.isEmpty { wordSpaces = pending; pending = 0 }
                    let (glyph, fallback) = font.glyphWithFallback(for: scalar)
                    word.append(G(glyph: glyph, fallback: fallback))
                }
            }
            if !word.isEmpty { words.append((wordSpaces, word)) }

            var line: [G] = []
            var firstLine = true
            func commit() {
                broken.append(line)
                line = []
                firstLine = false
            }
            // Starts `run` on an empty line, breaking it between glyphs if it is wider than the box.
            func place(_ run: [G]) {
                guard let maxWidth, advanceWidth(run) > maxWidth else { line = run; return }
                for glyph in run {
                    if !line.isEmpty, advanceWidth(line + [glyph]) > maxWidth { commit() }
                    line.append(glyph)
                }
            }
            for (spaces, word) in words {
                let gap = [G](repeating: space, count: spaces)
                if line.isEmpty {
                    place((firstLine ? gap : []) + word)  // keep indentation, drop spaces at a break
                } else if let maxWidth, advanceWidth(line + gap + word) > maxWidth {
                    commit()
                    place(word)
                } else {
                    line += gap + word
                }
            }
            commit()
        }

        let boxWidth = maxWidth ?? broken.map(advanceWidth).max() ?? 0
        let ascent = font.ascent * size
        for (index, run) in broken.enumerated() {
            let lineWidth = advanceWidth(run)
            let x: Float
            switch alignment {
            case .left: x = 0
            case .center: x = (boxWidth - lineWidth) / 2
            case .right: x = boxWidth - lineWidth
            }
            let baseline = ascent + Float(index) * lineHeight
            let start = glyphs.count
            var pen = x
            for (i, g) in run.enumerated() {
                glyphs.append(PositionedGlyph(glyph: g.glyph, x: pen, y: baseline, line: index, fallback: g.fallback))
                pen += advance(g) * size
                if i + 1 < run.count { pen += kerning(g, run[i + 1]) * size }
            }
            lines.append(Line(glyphs: start..<glyphs.count, width: lineWidth, x: x))
            width = max(width, lineWidth)
        }
        height = Float(lines.count) * lineHeight
    }

    // MARK: Right to left

    /// Whether `scalar` is a strong right-to-left letter (Hebrew, Arabic, Syriac, Thaana, N'Ko
    /// and their presentation forms).
    public static func isRightToLeft(_ scalar: Unicode.Scalar) -> Bool {
        switch scalar.value {
        case 0x0590...0x08FF, 0xFB1D...0xFDFF, 0xFE70...0xFEFF, 0x10800...0x10FFF, 0x1E800...0x1EFFF: true
        default: false
        }
    }

    /// `scalars` in display order: each run of right-to-left letters (with the neutral characters
    /// between them, not at its ends) reversed, numbers inside it kept left to right, mirrored
    /// brackets swapped.
    public static func visualOrder(_ scalars: [Unicode.Scalar]) -> [Unicode.Scalar] {
        guard scalars.contains(where: isRightToLeft) else { return scalars }
        func isLatinLetter(_ s: Unicode.Scalar) -> Bool { s.properties.isAlphabetic && !isRightToLeft(s) }
        var out: [Unicode.Scalar] = []
        var i = 0
        while i < scalars.count {
            guard isRightToLeft(scalars[i]) else { out.append(scalars[i]); i += 1; continue }
            // The run ends before the next left-to-right letter; trailing neutrals stay outside it.
            var end = i
            var j = i
            while j < scalars.count, !isLatinLetter(scalars[j]) {
                if isRightToLeft(scalars[j]) { end = j }
                j += 1
            }
            var run = Array(scalars[i...end])
            run.reverse()
            // Digits read left to right inside the run.
            var k = 0
            while k < run.count {
                if run[k].properties.numericType != nil {
                    var m = k
                    while m + 1 < run.count, run[m + 1].properties.numericType != nil || run[m + 1] == "." || run[m + 1] == "," { m += 1 }
                    run[k...m].reverse()
                    k = m + 1
                } else {
                    k += 1
                }
            }
            out += run.map { s in
                switch s {
                case "(": ")"
                case ")": "("
                case "[": "]"
                case "]": "["
                case "<": ">"
                case ">": "<"
                default: s
                }
            }
            i = end + 1
        }
        return out
    }
}
