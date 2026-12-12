import CStbTrueType
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene

/// A TrueType / OpenType (glyf outlines) font, parsed with stb_truetype. All metrics are in
/// em units (multiply by the font size in pixels). Kerning comes from GPOS pair adjustments
/// (the `kern` feature) or, failing that, the legacy `kern` table.
///
/// Text is mapped one Unicode scalar to one glyph through the `cmap` table. Complex shaping
/// (ligatures, contextual forms such as Arabic joining, combining marks and other mark
/// positioning) is out of scope. A scalar the font lacks is looked up in its `fallbacks` (in
/// order; `TextLayout` records which font each glyph came from), else renders as `.notdef`.
/// `bundledUI()` gets the platform's fallbacks for CJK, Hangul, Hebrew, Arabic, symbols and
/// emoji (`Font.systemFallbackPaths`), loaded the first time a scalar needs them. The current
/// language's fallback fonts (`Localization.current.fallbackFonts`, from the `.strings` files'
/// `fonts`) are searched before the others, so Japanese text takes Japanese glyph shapes for
/// the Han characters Chinese shares; they follow the language as it changes. Color emoji
/// come from `sbix` PNG bitmaps (Apple Color Emoji); other color formats (COLR, CBDT) show their
/// outline glyphs when the font has them. Right-to-left runs can be shown in visual order with
/// `TextLayout`'s `rightToLeft` (no full bidi algorithm).
public final class Font {
    /// An index into the font's glyph table.
    public typealias Glyph = Int32

    private let data: UnsafeMutableRawPointer
    private let byteCount: Int
    /// Where this font's table directory starts (a collection holds several).
    private let fontOffset: Int
    private let info: UnsafeMutablePointer<stbtt_fontinfo>
    /// Font units to em: multiply a font-unit value by this.
    private let perEm: Float
    /// Pair kerning from GPOS, which stb_truetype can't read for most modern fonts (see `GPOSKerning`).
    let gposKerning: GPOSKerning?

    /// Distance from the baseline to the top of the line (positive).
    public let ascent: Float
    /// Distance from the baseline to the bottom of the line (negative).
    public let descent: Float
    /// Extra spacing between lines.
    public let lineGap: Float
    /// Baseline-to-baseline distance: `ascent - descent + lineGap`.
    public var lineHeight: Float { ascent - descent + lineGap }

    /// Parses font number `index` of `bytes` (the first of a TrueType Collection `.ttc` by
    /// default; the bytes are copied).
    public init(data bytes: [UInt8], index: Int = 0) throws {
        let copy = UnsafeMutableRawPointer.allocate(byteCount: max(bytes.count, 1), alignment: 16)
        bytes.withUnsafeBytes { raw in
            if let base = raw.baseAddress { copy.copyMemory(from: base, byteCount: raw.count) }
        }
        data = copy
        info = .allocate(capacity: 1)
        let pointer = data.assumingMemoryBound(to: UInt8.self)
        let offset = bytes.isEmpty ? -1 : stbtt_GetFontOffsetForIndex(pointer, Int32(index))
        guard offset >= 0, stbtt_InitFont(info, pointer, offset) != 0 else {
            data.deallocate()
            info.deallocate()
            throw FontError("Not a valid TrueType/OpenType font (\(bytes.count) bytes)")
        }
        byteCount = bytes.count
        fontOffset = Int(offset)
        perEm = stbtt_ScaleForMappingEmToPixels(info, 1)
        gposKerning = GPOSKerning(font: bytes)
        var a: Int32 = 0, d: Int32 = 0, g: Int32 = 0
        stbtt_GetFontVMetrics(info, &a, &d, &g)
        ascent = Float(a) * perEm
        descent = Float(d) * perEm
        lineGap = Float(g) * perEm
    }

    // MARK: Fallbacks

    /// Fonts searched, in order, for scalars this one lacks (CJK, emoji, other scripts).
    /// `TextLayout` stores which one each glyph came from (`PositionedGlyph.fallback`).
    public var fallbacks: [Font] {
        get { loadFallbacksIfNeeded(); return loadedFallbacks }
        set {
            loadedFallbacks = newValue
            pendingFallbackPaths = []
            fallbackCache.removeAll()
            languageFontIndex = [:]
            languageRevision = nil
        }
    }
    private var loadedFallbacks: [Font] = []
    /// Font files loaded as fallbacks the first time a scalar is missing.
    private var pendingFallbackPaths: [(path: String, index: Int)] = []
    private var fallbackCache: [UInt32: UInt8] = [:]
    /// The language fonts loaded so far: file path → index in `loadedFallbacks` (they are
    /// appended, never removed, so glyphs laid out earlier keep pointing at the right font).
    private var languageFontIndex: [String: Int] = [:]
    /// The fallbacks searched first for the current language (indices in `loadedFallbacks`).
    private var preferredFallbacks: [Int] = []
    /// The `Localization.current.revision` `preferredFallbacks` was worked out for.
    private var languageRevision: Int?
    /// Whose language picks the preferred fallbacks (nil: `Localization.current`).
    public var localization: Localization? { didSet { languageRevision = nil } }

    /// The fallback fonts of the current language (and of the languages it falls back to),
    /// loaded the first time they are needed.
    private func syncLanguageFallbacks() {
        let localization = self.localization ?? Localization.current
        guard languageRevision != localization.revision else { return }
        languageRevision = localization.revision
        var preferred: [Int] = []
        #if !os(WASI)
        for language in localization.fallbackChain(for: localization.language) {
            for path in localization.fallbackFonts[language] ?? [] {
                var index = languageFontIndex[path]
                if index == nil, loadedFallbacks.count < 254, FileManager.default.fileExists(atPath: path),
                   let font = try? Font(contentsOf: URL(fileURLWithPath: path)), !font.hasCFFOutlines {
                    loadedFallbacks.append(font)
                    index = loadedFallbacks.count - 1
                    languageFontIndex[path] = index
                }
                if let index, !preferred.contains(index) { preferred.append(index) }
            }
        }
        #endif
        if preferred != preferredFallbacks { fallbackCache.removeAll() }
        preferredFallbacks = preferred
    }

    /// Adds font files to load as fallbacks the first time a scalar needs them (missing files are skipped).
    public func addLazyFallbacks(_ paths: [(path: String, index: Int)]) {
        pendingFallbackPaths += paths
        fallbackCache.removeAll()
    }

    private func loadFallbacksIfNeeded() {
        guard !pendingFallbackPaths.isEmpty else { return }
        let paths = pendingFallbackPaths
        pendingFallbackPaths = []
        #if !os(WASI)
        for (path, index) in paths where loadedFallbacks.count < 254 {
            guard FileManager.default.fileExists(atPath: path),
                  let font = try? Font(contentsOf: URL(fileURLWithPath: path), index: index) else { continue }
            // CFF (PostScript outline) fonts come out garbled from stb_truetype's SDF for the
            // CID-keyed CJK faces macOS ships; only TrueType outlines and sbix bitmaps are used.
            guard !font.hasCFFOutlines else { continue }
            loadedFallbacks.append(font)
        }
        #endif
    }

    /// The font for a glyph's `fallback` (0: this one; k: `fallbacks[k - 1]`).
    public func resolve(_ fallback: UInt8) -> Font {
        guard fallback > 0 else { return self }
        let list = fallbacks
        return list.indices.contains(Int(fallback) - 1) ? list[Int(fallback) - 1] : self
    }

    /// The glyph for `scalar` and which font has it (0: this one, k: `fallbacks[k - 1]`);
    /// this font's `.notdef` (0, 0) when none has it.
    public func glyphWithFallback(for scalar: Unicode.Scalar) -> (glyph: Glyph, fallback: UInt8) {
        let own = glyph(for: scalar)
        if own != 0 || scalar.value < 0x80 { return (own, 0) }
        syncLanguageFallbacks()
        if let cached = fallbackCache[scalar.value] {
            return cached == 0 ? (0, 0) : (resolve(cached).glyph(for: scalar), cached)
        }
        loadFallbacksIfNeeded()
        let order = preferredFallbacks + loadedFallbacks.indices.filter { !preferredFallbacks.contains($0) }
        for k in order {
            let font = loadedFallbacks[k]
            let g = font.glyph(for: scalar)
            if g != 0, font.hasOutline(g) || font.hasColorBitmap(g) {
                fallbackCache[scalar.value] = UInt8(k + 1)
                return (g, UInt8(k + 1))
            }
        }
        fallbackCache[scalar.value] = 0
        return (0, 0)
    }

    /// Whether `glyph` has a vector outline (bitmap-only fonts such as Apple Color Emoji have none).
    func hasOutline(_ glyph: Glyph) -> Bool { stbtt_IsGlyphEmpty(info, glyph) == 0 }

    /// Platform fonts to fall back on for scalars Inter lacks: CJK, Hangul, Hebrew, Arabic,
    /// symbols and emoji (color emoji from `sbix` bitmaps on macOS; elsewhere outline emoji when
    /// such a font is installed). The web build has none (it would have to ship font files).
    public static var systemFallbackPaths: [(path: String, index: Int)] {
        #if os(macOS)
        let root = "/System/Library/Fonts/"
        // Arial Unicode (TrueType outlines) covers Han, kana, Hangul, Hebrew and Arabic; the
        // system's CJK faces (Hiragino, PingFang, Apple SD Gothic) are CFF and are skipped.
        return [(root + "Supplemental/Arial Unicode.ttf", 0), (root + "SFHebrew.ttf", 0), (root + "SFArabic.ttf", 0),
                (root + "Apple Symbols.ttf", 0), (root + "Apple Color Emoji.ttc", 0)]
        #elseif os(Windows)
        let root = "C:\\Windows\\Fonts\\"
        return [(root + "msyh.ttc", 0), (root + "YuGothR.ttc", 0), (root + "malgun.ttf", 0), (root + "arial.ttf", 0),
                (root + "seguisym.ttf", 0), (root + "seguiemj.ttf", 0)]
        #elseif os(Linux)
        return [("/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc", 0), ("/usr/share/fonts/noto-cjk/NotoSansCJK-Regular.ttc", 0),
                ("/usr/share/fonts/google-noto-cjk/NotoSansCJK-Regular.ttc", 0), ("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 0),
                ("/usr/share/fonts/truetype/noto/NotoSansHebrew-Regular.ttf", 0), ("/usr/share/fonts/truetype/noto/NotoSansArabic-Regular.ttf", 0),
                ("/usr/share/fonts/truetype/noto/NotoEmoji-Regular.ttf", 0), ("/usr/share/fonts/truetype/ancient-scripts/Symbola_hint.ttf", 0)]
        #else
        return []
        #endif
    }

    // MARK: Color bitmaps (sbix)

    private func u16(_ at: Int) -> Int {
        guard at >= 0, at + 2 <= byteCount else { return 0 }
        let p = data.assumingMemoryBound(to: UInt8.self)
        return Int(p[at]) << 8 | Int(p[at + 1])
    }

    private func u32(_ at: Int) -> Int { u16(at) << 16 | u16(at + 2) }

    /// The offset of table `tag` in the data (0: none).
    private func table(_ tag: String) -> Int {
        let count = u16(fontOffset + 4)
        let wanted = Array(tag.utf8)
        let p = data.assumingMemoryBound(to: UInt8.self)
        for k in 0..<count {
            let record = fontOffset + 12 + 16 * k
            guard record + 16 <= byteCount else { return 0 }
            if (0..<4).allSatisfy({ p[record + $0] == wanted[$0] }) { return u32(record + 8) }
        }
        return 0
    }

    /// Whether the font's outlines are CFF / CFF2 (PostScript) rather than TrueType `glyf`.
    public var hasCFFOutlines: Bool { table("CFF ") > 0 || table("CFF2") > 0 }

    private lazy var sbix:(table: Int, strike: Int, ppem: Int, glyphs: Int)? = {
        let sbix = table("sbix"), maxp = table("maxp")
        guard sbix > 0, maxp > 0 else { return nil }
        let glyphs = u16(maxp + 4)
        let strikes = u32(sbix + 4)
        guard strikes > 0, strikes < 64 else { return nil }
        // The strike closest above 64 pixels per em (enough for UI sizes, small to keep in the atlas).
        var best: (offset: Int, ppem: Int)?
        for k in 0..<strikes {
            let strike = sbix + u32(sbix + 8 + 4 * k)
            let ppem = u16(strike)
            if best == nil || (ppem >= 64 && (best!.ppem < 64 || ppem < best!.ppem)) || (best!.ppem < 64 && ppem > best!.ppem) {
                best = (strike, ppem)
            }
        }
        guard let best, best.ppem > 0 else { return nil }
        return (sbix, best.offset, best.ppem, glyphs)
    }()

    /// Whether `glyph` has a color bitmap (an `sbix` PNG).
    public func hasColorBitmap(_ glyph: Glyph) -> Bool { sbixRange(glyph) != nil }

    private func sbixRange(_ glyph: Glyph) -> (start: Int, end: Int)? {
        guard let sbix, glyph >= 0, Int(glyph) < sbix.glyphs else { return nil }
        let start = sbix.strike + u32(sbix.strike + 4 + 4 * Int(glyph))
        let end = sbix.strike + u32(sbix.strike + 8 + 4 * Int(glyph))
        guard end - start > 8, end <= byteCount else { return nil }
        let p = data.assumingMemoryBound(to: UInt8.self)
        guard String(decoding: (0..<4).map { p[start + 4 + $0] }, as: UTF8.self) == "png " else { return nil }
        return (start, end)
    }

    /// The color bitmap of `glyph` (straight-alpha RGBA rows, top to bottom), its size, the
    /// pixels per em it was drawn for, and its bottom-left relative to the glyph origin in pixels
    /// (y up, as `sbix` stores it). nil for glyphs without one.
    func colorBitmap(of glyph: Glyph) -> (pixels: [UInt8], width: Int, height: Int, ppem: Int, originX: Int, originY: Int)? {
        guard let range = sbixRange(glyph), let sbix else { return nil }
        let png = Data(bytes: data.advanced(by: range.start + 8), count: range.end - range.start - 8)
        guard let image = try? ImageDecoder.decode(png) else { return nil }
        let originX = Int(Int16(truncatingIfNeeded: u16(range.start))), originY = Int(Int16(truncatingIfNeeded: u16(range.start + 2)))
        return (image.pixels, image.width, image.height, sbix.ppem, originX, originY)
    }

    public convenience init(contentsOf url: URL, index: Int = 0) throws {
        try self.init(data: [UInt8](try Data(contentsOf: url)), index: index)
    }

    deinit {
        data.deallocate()
        info.deallocate()
    }

    /// Inter Regular (SIL Open Font License; see `Fonts/Inter-LICENSE.txt`), bundled with the engine.
    public static func bundledUI() throws -> Font {
        guard let url = Bundle.engineResources.engineResourceURL("Inter-Regular", withExtension: "ttf", subdirectory: "Fonts") else {
            throw FontError("Bundled font Inter-Regular.ttf not found")
        }
        let font = try Font(contentsOf: url)
        font.addLazyFallbacks(systemFallbackPaths)
        return font
    }

    /// The glyph for `scalar`; 0 (`.notdef`) when the font has none.
    public func glyph(for scalar: Unicode.Scalar) -> Glyph {
        stbtt_FindGlyphIndex(info, Int32(scalar.value))
    }

    /// Whether the font maps `scalar` to a real glyph.
    public func hasGlyph(for scalar: Unicode.Scalar) -> Bool { glyph(for: scalar) != 0 }

    /// Horizontal advance in em.
    public func advance(of glyph: Glyph) -> Float {
        var advance: Int32 = 0, bearing: Int32 = 0
        stbtt_GetGlyphHMetrics(info, glyph, &advance, &bearing)
        return Float(advance) * perEm
    }

    /// Extra advance in em between `left` and `right` (usually negative or zero).
    public func kerning(_ left: Glyph, _ right: Glyph) -> Float {
        if let gposKerning { return Float(gposKerning.adjustment(Int(left), Int(right))) * perEm }
        return Float(stbtt_GetGlyphKernAdvance(info, left, right)) * perEm
    }

    /// A signed-distance-field bitmap of `glyph` for an em of `emPixels`: distance to the
    /// outline in the bytes (`onEdge` on the outline, rising inside, `onEdge / padding` per
    /// pixel). `xOffset` / `yOffset` place the bitmap's top-left relative to the glyph origin
    /// on the baseline (y down). nil for glyphs without an outline (space).
    func sdf(of glyph: Glyph, emPixels: Float, padding: Int, onEdge: UInt8)
        -> (pixels: [UInt8], width: Int, height: Int, xOffset: Int, yOffset: Int)? {
        var width: Int32 = 0, height: Int32 = 0, xOffset: Int32 = 0, yOffset: Int32 = 0
        let scale = stbtt_ScaleForMappingEmToPixels(info, emPixels)
        guard let bitmap = stbtt_GetGlyphSDF(
            info, scale, glyph, Int32(padding), onEdge, Float(onEdge) / Float(padding),
            &width, &height, &xOffset, &yOffset) else { return nil }
        defer { stbtt_FreeSDF(bitmap, nil) }
        guard width > 0, height > 0 else { return nil }
        let pixels = Array(UnsafeBufferPointer(start: bitmap, count: Int(width * height)))
        return (pixels, Int(width), Int(height), Int(xOffset), Int(yOffset))
    }
}

public struct FontError: Error, CustomStringConvertible {
    public var description: String
    public init(_ description: String) { self.description = description }
}
