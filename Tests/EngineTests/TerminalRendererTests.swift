import Testing
@testable import EngineCore
@testable import EngineBackends

@Suite struct TerminalFrameEncoderTests {
    /// A width x height image, every pixel `rgb`.
    private func solid(_ width: Int, _ height: Int, _ rgb: (UInt8, UInt8, UInt8)) -> Image {
        Image(width: width, height: height, pixels: (0..<(width * height)).flatMap { _ in [rgb.0, rgb.1, rgb.2, 255] })
    }

    @Test func halvesAreAveragedPerCell() {
        // 2x4 pixels into 1x1 cell: the top half red, the bottom half blue.
        var pixels: [UInt8] = []
        for y in 0..<4 { for _ in 0..<2 { pixels += y < 2 ? [255, 0, 0, 255] : [0, 0, 255, 255] } }
        let cells = TerminalFrameEncoder.cells(from: Image(width: 2, height: 4, pixels: pixels), columns: 1, rows: 1)
        #expect(cells == [.init(top: 0xFF0000, bottom: 0x0000FF)])
    }

    @Test func bgraPixelsAreReadInTheirOrder() {
        // One pixel per half cell (a frame reduced on the GPU) and a 2x2 block per half, both BGRA.
        let onePerHalf: [UInt8] = [0, 0, 255, 255, 255, 0, 0, 255]  // red over blue
        let direct = onePerHalf.withUnsafeBufferPointer {
            TerminalFrameEncoder.cells(from: $0, width: 1, height: 2, bgra: true, columns: 1, rows: 1)
        }
        #expect(direct == [.init(top: 0xFF0000, bottom: 0x0000FF)])
        var blocks: [UInt8] = []
        for y in 0..<4 { for _ in 0..<2 { blocks += y < 2 ? [0, 0, 255, 255] : [255, 0, 0, 255] } }
        let averaged = blocks.withUnsafeBufferPointer {
            TerminalFrameEncoder.cells(from: $0, width: 2, height: 4, bgra: true, columns: 1, rows: 1)
        }
        #expect(averaged == [.init(top: 0xFF0000, bottom: 0x0000FF)])
    }

    @Test func averagingIsInLinearLight() {
        // Black and white side by side average to sRGB 188, not 128.
        let image = Image(width: 2, height: 2, pixels: [0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255])
        let cell = TerminalFrameEncoder.cells(from: image, columns: 1, rows: 1)[0]
        #expect(cell.top >> 16 == 188)
    }

    @Test func firstFrameDrawsEveryCellThenOnlyChanges() {
        var encoder = TerminalFrameEncoder(colorMode: .trueColor)
        let first = String(decoding: encoder.encode(solid(4, 4, (10, 20, 30)), columns: 2, rows: 1), as: UTF8.self)
        #expect(first == "\u{1B}[?2026h\u{1B}[0m\u{1B}[2J\u{1B}[1;1H\u{1B}[48;2;10;20;30m  \u{1B}[?2026l")

        // The same frame again writes nothing between the sync markers.
        let same = String(decoding: encoder.encode(solid(4, 4, (10, 20, 30)), columns: 2, rows: 1), as: UTF8.self)
        #expect(same == "\u{1B}[?2026h\u{1B}[?2026l")

        // Within the tolerance: still nothing.
        let noise = String(decoding: encoder.encode(solid(4, 4, (12, 21, 30)), columns: 2, rows: 1), as: UTF8.self)
        #expect(noise == "\u{1B}[?2026h\u{1B}[?2026l")

        // The right cell's top turns white: only that cell, as a half block.
        var pixels = solid(4, 4, (10, 20, 30)).pixels
        for y in 0..<2 { for x in 2..<4 { let p = (y * 4 + x) * 4; pixels[p] = 255; pixels[p + 1] = 255; pixels[p + 2] = 255 } }
        let changed = String(decoding: encoder.encode(Image(width: 4, height: 4, pixels: pixels), columns: 2, rows: 1), as: UTF8.self)
        #expect(changed == "\u{1B}[?2026h\u{1B}[1;2H\u{1B}[38;2;255;255;255;48;2;10;20;30m▀\u{1B}[?2026l")
    }

    private let red: UInt32 = 0xFF0000, blue: UInt32 = 0x0000FF

    @Test func lowerHalfAvoidsColorChanges() {
        // Red over blue, then blue over red: the second cell is ▄ in the colors already set.
        var encoder = TerminalFrameEncoder()
        let out = String(decoding: encoder.encode(cells: [.init(top: red, bottom: blue), .init(top: blue, bottom: red)], columns: 2, rows: 1), as: UTF8.self)
        #expect(out == "\u{1B}[?2026h\u{1B}[0m\u{1B}[2J\u{1B}[1;1H\u{1B}[38;2;255;0;0;48;2;0;0;255m▀▄\u{1B}[?2026l")
    }

    @Test func nearbyColorsReuseTheOneSet() {
        // The second cell is 2 off in red: drawn with the first's color, no escape.
        var encoder = TerminalFrameEncoder()
        let out = String(decoding: encoder.encode(cells: [.init(top: 0x102030, bottom: 0x102030), .init(top: 0x122030, bottom: 0x122030)], columns: 2, rows: 1), as: UTF8.self)
        #expect(out == "\u{1B}[?2026h\u{1B}[0m\u{1B}[2J\u{1B}[1;1H\u{1B}[48;2;16;32;48m  \u{1B}[?2026l")
    }

    @Test func shortCursorMoves() {
        var encoder = TerminalFrameEncoder()
        let black = TerminalFrameEncoder.Cell(top: 0, bottom: 0), white = TerminalFrameEncoder.Cell(top: 0xFFFFFF, bottom: 0xFFFFFF)
        _ = encoder.encode(cells: Array(repeating: black, count: 8), columns: 4, rows: 2)
        // Changes at (0,0), (0,3) and (1,2): forward 2 along the row, then to the next row and forward 2.
        var cells = Array(repeating: black, count: 8)
        cells[0] = white; cells[3] = white; cells[6] = white
        let out = String(decoding: encoder.encode(cells: cells, columns: 4, rows: 2), as: UTF8.self)
        #expect(out == "\u{1B}[?2026h\u{1B}[1;1H\u{1B}[48;2;255;255;255m \u{1B}[2C \r\n\u{1B}[2C \u{1B}[?2026l")
    }

    @Test func largerToleranceSkipsMore() {
        var encoder = TerminalFrameEncoder()
        _ = encoder.encode(cells: [.init(top: 0x101010, bottom: 0x101010)], columns: 1, rows: 1)
        encoder.tolerance = 12
        let out = String(decoding: encoder.encode(cells: [.init(top: 0x1A1A1A, bottom: 0x1A1A1A)], columns: 1, rows: 1), as: UTF8.self)
        #expect(out == "\u{1B}[?2026h\u{1B}[?2026l")
    }

    @Test func quantizationRoundsEachChannelToItsStep() {
        #expect(TerminalFrameEncoder.quantize(0x0F0F0F, 4) == 0x101010)
        #expect(TerminalFrameEncoder.quantize(0x070809, 4) == 0x001010)
        #expect(TerminalFrameEncoder.quantize(0xFFFFFF, 5) == 0xFFFFFF)
        #expect(TerminalFrameEncoder.quantize(0x123456, 0) == 0x123456)
    }

    @Test func coarseColorsDontCarryAlongARow() {
        // An edge (0x606060) then a run 16 levels lighter: under pressure the run must still be
        // drawn in its own color, not continue the edge's (which showed as streaks).
        var encoder = TerminalFrameEncoder()
        encoder.quantization = 4
        let edge = TerminalFrameEncoder.Cell(top: 0x606060, bottom: 0x606060)
        let run = TerminalFrameEncoder.Cell(top: 0x707070, bottom: 0x707070)
        let out = String(decoding: encoder.encode(cells: [edge, run, run, run], columns: 4, rows: 1), as: UTF8.self)
        #expect(out.contains("48;2;96;96;96m "))
        #expect(out.contains("48;2;112;112;112m   "))
    }

    @Test func resizeRedrawsEverything() {
        var encoder = TerminalFrameEncoder()
        _ = encoder.encode(solid(2, 2, (0, 0, 0)), columns: 1, rows: 1)
        let resized = String(decoding: encoder.encode(solid(2, 2, (0, 0, 0)), columns: 2, rows: 1), as: UTF8.self)
        #expect(resized.contains("\u{1B}[2J"))
    }

    @Test func paletteMode() {
        #expect(TerminalFrameEncoder.paletteIndex(0x000000) == 16)
        #expect(TerminalFrameEncoder.paletteIndex(0xFF0000) == 196)
        #expect(TerminalFrameEncoder.paletteIndex(0xFFFFFF) == 231)
        #expect(TerminalFrameEncoder.paletteIndex(0x808080) == 244)
        var encoder = TerminalFrameEncoder(colorMode: .palette256)
        let out = String(decoding: encoder.encode(solid(2, 2, (255, 0, 0)), columns: 1, rows: 1), as: UTF8.self)
        #expect(out.contains("\u{1B}[48;5;196m "))
    }
}

@Suite struct TerminalInputParserTests {
    private func parse(_ text: String) -> [TerminalInputEvent] {
        var parser = TerminalInputParser()
        return parser.feed(Array(text.utf8)) + parser.flush()
    }

    @Test func plainKeysAndText() {
        #expect(parse("a") == [.key(.a, modifiers: [], action: .press, text: "a")])
        #expect(parse("A") == [.key(.a, modifiers: .shift, action: .press, text: "A")])
        #expect(parse("!") == [.key(.num1, modifiers: .shift, action: .press, text: "!")])
        #expect(parse("\r") == [.key(.enter, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{7F}") == [.key(.backspace, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{03}") == [.key(.c, modifiers: .control, action: .press, text: "")])
        #expect(parse("é") == [.text("é")])
    }

    @Test func escapeAloneAndAlt() {
        var parser = TerminalInputParser()
        // A lone Esc waits: it may start a sequence.
        #expect(parser.feed([0x1B]).isEmpty)
        #expect(parser.flush() == [.key(.escape, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{1B}x") == [.key(.x, modifiers: .alt, action: .press, text: "")])
    }

    @Test func legacySequences() {
        #expect(parse("\u{1B}[A") == [.key(.up, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{1B}OP") == [.key(.f1, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{1B}[1;5C") == [.key(.right, modifiers: .control, action: .press, text: "")])
        #expect(parse("\u{1B}[3~") == [.key(.delete, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{1B}[24~") == [.key(.f12, modifiers: [], action: .press, text: "")])
        #expect(parse("\u{1B}[Z") == [.key(.tab, modifiers: .shift, action: .press, text: "")])
    }

    @Test func sequenceSplitAcrossReads() {
        var parser = TerminalInputParser()
        #expect(parser.feed(Array("\u{1B}[1;".utf8)).isEmpty)
        #expect(parser.feed(Array("2B".utf8)) == [.key(.down, modifiers: .shift, action: .press, text: "")])
    }

    @Test func kittyProtocol() {
        #expect(parse("\u{1B}[?27u") == [.kittyKeyboard])
        // w pressed, repeated, released.
        #expect(parse("\u{1B}[119;1:1;119u") == [.key(.w, modifiers: [], action: .press, text: "w")])
        #expect(parse("\u{1B}[119;1:2;119u") == [.key(.w, modifiers: [], action: .repeat, text: "w")])
        #expect(parse("\u{1B}[119;1:3u") == [.key(.w, modifiers: [], action: .release, text: "")])
        // Shift+a types "A"; a left shift press on its own.
        #expect(parse("\u{1B}[97;2;65u") == [.key(.a, modifiers: .shift, action: .press, text: "A")])
        #expect(parse("\u{1B}[57441;2u") == [.key(.leftShift, modifiers: .shift, action: .press, text: "")])
        // Arrow release in the legacy form with an event type.
        #expect(parse("\u{1B}[1;1:3A") == [.key(.up, modifiers: [], action: .release, text: "")])
        // Ctrl+C
        #expect(parse("\u{1B}[99;5u") == [.key(.c, modifiers: .control, action: .press, text: "")])
    }

    @Test func mouseAndFocus() {
        #expect(parse("\u{1B}[<0;10;5M") == [.mouseMove(column: 9, row: 4), .mouseButton(.left, down: true, column: 9, row: 4)])
        #expect(parse("\u{1B}[<0;10;5m") == [.mouseMove(column: 9, row: 4), .mouseButton(.left, down: false, column: 9, row: 4)])
        #expect(parse("\u{1B}[<35;3;2M") == [.mouseMove(column: 2, row: 1)])
        #expect(parse("\u{1B}[<2;1;1M") == [.mouseMove(column: 0, row: 0), .mouseButton(.right, down: true, column: 0, row: 0)])
        #expect(parse("\u{1B}[<64;1;1M") == [.scroll(dx: 0, dy: 1)])
        #expect(parse("\u{1B}[<65;1;1M") == [.scroll(dx: 0, dy: -1)])
        #expect(parse("\u{1B}[I\u{1B}[O") == [.focus(true), .focus(false)])
    }

    @Test func deviceAttributesReplyIsIgnored() {
        #expect(parse("\u{1B}[?62;22c").isEmpty)
    }
}
