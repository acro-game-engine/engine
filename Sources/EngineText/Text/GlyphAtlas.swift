#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene

/// Where a glyph lives in the atlas and how its quad sits relative to the glyph origin.
public struct GlyphInfo: Sendable {
    /// Index of the atlas page holding the bitmap.
    public var page: Int
    /// Texture coordinates of the bitmap (including its distance-field padding).
    public var uvMin: Vec2
    public var uvMax: Vec2
    /// The quad in em: top-left relative to the glyph origin on the baseline (y down), and its size.
    /// Multiply by the font size in pixels.
    public var offset: Vec2
    public var extent: Vec2
    /// A color bitmap (an emoji from an `sbix` font): straight-alpha RGBA to draw as an image,
    /// not a distance field.
    public var isColor = false
}

/// Signed-distance-field glyph bitmaps, rasterized on demand into RGBA8 pages and uploaded as
/// textures.
///
/// Every glyph is rendered once at `sdfSize` pixels per em with `padding` pixels of distance
/// field around it, and scaled to any size at draw time (the text shader reconstructs a crisp
/// edge from the distance). The distance is stored in all four channels: 128 on the outline,
/// rising to 255 inside and falling to 0 outside, 128 / `padding` per pixel.
///
/// Bitmaps are packed into square pages of `pageSize` with a `ShelfPacker` (one transparent
/// pixel between neighbors, so bilinear filtering never mixes glyphs). A full page is kept and
/// another one added, so UVs stay valid and existing glyphs never move; draw one batch per page.
///
/// A page's texture is created once (when it first has glyphs). After that `uploadDirtyPages`
/// writes only the bounding rectangle of the glyphs added since the last upload
/// (`RenderDevice.updateTexture`), so new glyphs trickling in cost a few KiB instead of a whole
/// page. Several new glyphs in one frame share one update per page; warm the atlas up front
/// (`prewarm`) for large character sets so no update lands in a frame at all.
@MainActor
public final class GlyphAtlas {
    /// Pixels per em of the stored bitmaps.
    public static let sdfSize: Float = 48
    /// Distance-field margin around each glyph, in atlas pixels.
    public static let padding = 6
    /// Stored value on the glyph outline.
    public static let onEdgeValue: UInt8 = 128

    final class Page {
        var packer: ShelfPacker
        var pixels: [UInt8]
        var texture: GPUTexture?
        /// Bounding box of the pixels written since the last upload (x/y inclusive-exclusive).
        var dirty: (x0: Int, y0: Int, x1: Int, y1: Int)?

        func markDirty(x: Int, y: Int, width: Int, height: Int) {
            guard let d = dirty else { dirty = (x, y, x + width, y + height); return }
            dirty = (min(d.x0, x), min(d.y0, y), max(d.x1, x + width), max(d.y1, y + height))
        }

        init(size: Int) {
            packer = ShelfPacker(width: size, height: size)
            pixels = [UInt8](repeating: 0, count: size * size * 4)
        }
    }

    private struct Key: Hashable {
        var font: ObjectIdentifier
        var glyph: Font.Glyph
    }

    public let pageSize: Int
    private(set) var pages: [Page] = []
    private var glyphs: [Key: GlyphInfo?] = [:]
    /// Keeps cached fonts alive so their `ObjectIdentifier`s stay unique.
    private var fonts: [ObjectIdentifier: Font] = [:]

    public var pageCount: Int { pages.count }
    /// Number of distinct glyphs with a bitmap in the atlas.
    public var glyphCount: Int { glyphs.values.reduce(0) { $0 + ($1 == nil ? 0 : 1) } }

    public init(pageSize: Int = 512) {
        precondition(pageSize >= 64, "Atlas pages must be at least 64 pixels")
        self.pageSize = pageSize
    }

    /// The atlas entry for `glyph`, rasterizing it first if needed. nil for glyphs without an
    /// outline (space) and for glyphs too large for a page.
    public func info(for glyph: Font.Glyph, in font: Font) -> GlyphInfo? {
        let key = Key(font: ObjectIdentifier(font), glyph: glyph)
        if let cached = glyphs[key] { return cached }
        fonts[key.font] = font
        let info = rasterize(glyph, in: font)
        glyphs[key] = info
        return info
    }

    /// Rasterizes every glyph `text` uses, so drawing it later adds nothing to the atlas.
    public func prewarm(_ text: String, font: Font) {
        for scalar in text.unicodeScalars {
            let (glyph, fallback) = font.glyphWithFallback(for: scalar)
            _ = info(for: glyph, in: font.resolve(fallback))
        }
    }

    private func rasterize(_ glyph: Font.Glyph, in font: Font) -> GlyphInfo? {
        if let color = font.colorBitmap(of: glyph) {
            // Scaled to at most 64 pixels so emoji don't fill the page.
            let scale = min(1, 64 / Float(max(color.width, color.height)))
            let w = max(1, Int((Float(color.width) * scale).rounded())), h = max(1, Int((Float(color.height) * scale).rounded()))
            let pixels = scale < 1 ? Self.downsample(color.pixels, width: color.width, height: color.height, to: w, h) : color.pixels
            guard let (index, x, y) = place(width: w, height: h, rgba: pixels) else { return nil }
            let size = Float(pageSize), ppem = Float(color.ppem)
            return GlyphInfo(page: index, uvMin: Vec2(Float(x) / size, Float(y) / size), uvMax: Vec2(Float(x + w) / size, Float(y + h) / size),
                             offset: Vec2(Float(color.originX), -Float(color.originY + color.height)) / ppem,
                             extent: Vec2(Float(color.width), Float(color.height)) / ppem, isColor: true)
        }
        guard let bitmap = font.sdf(of: glyph, emPixels: Self.sdfSize, padding: Self.padding, onEdge: Self.onEdgeValue)
        else { return nil }
        let w = bitmap.width, h = bitmap.height
        guard let (index, x, y) = place(width: w, height: h, values: bitmap.pixels) else { return nil }
        let size = Float(pageSize)
        return GlyphInfo(
            page: index,
            uvMin: Vec2(Float(x) / size, Float(y) / size),
            uvMax: Vec2(Float(x + w) / size, Float(y + h) / size),
            offset: Vec2(Float(bitmap.xOffset), Float(bitmap.yOffset)) / Self.sdfSize,
            extent: Vec2(Float(w), Float(h)) / Self.sdfSize)
    }

    /// A box-filtered copy of an RGBA bitmap at `w` x `h` (alpha-weighted, so edges don't darken).
    static func downsample(_ pixels: [UInt8], width: Int, height: Int, to w: Int, _ h: Int) -> [UInt8] {
        var out = [UInt8](repeating: 0, count: w * h * 4)
        for oy in 0..<h {
            let y0 = oy * height / h, y1 = max(y0 + 1, (oy + 1) * height / h)
            for ox in 0..<w {
                let x0 = ox * width / w, x1 = max(x0 + 1, (ox + 1) * width / w)
                var r: Float = 0, g: Float = 0, b: Float = 0, a: Float = 0, n: Float = 0
                for y in y0..<min(y1, height) {
                    for x in x0..<min(x1, width) {
                        let i = (y * width + x) * 4
                        let alpha = Float(pixels[i + 3])
                        r += Float(pixels[i]) * alpha; g += Float(pixels[i + 1]) * alpha; b += Float(pixels[i + 2]) * alpha
                        a += alpha; n += 1
                    }
                }
                let o = (oy * w + ox) * 4
                if a > 0 {
                    out[o] = UInt8(min(r / a, 255)); out[o + 1] = UInt8(min(g / a, 255)); out[o + 2] = UInt8(min(b / a, 255))
                }
                out[o + 3] = UInt8(min(a / max(n, 1), 255))
            }
        }
        return out
    }

    /// Copies a `width` x `height` single-channel bitmap into a page (all four channels), or an
    /// RGBA one as it is, and returns where it went; nil when it doesn't fit an empty page.
    private func place(width w: Int, height h: Int, values: [UInt8] = [], rgba: [UInt8]? = nil) -> (page: Int, x: Int, y: Int)? {
        var placement: (page: Int, x: Int, y: Int)?
        for (index, page) in pages.enumerated() {
            if let origin = page.packer.pack(width: w + 1, height: h + 1) {
                placement = (index, origin.x, origin.y)
                break
            }
        }
        if placement == nil {
            let page = Page(size: pageSize)
            guard let origin = page.packer.pack(width: w + 1, height: h + 1) else { return nil }
            pages.append(page)
            placement = (pages.count - 1, origin.x, origin.y)
        }
        let (index, x, y) = placement!
        let page = pages[index]
        for row in 0..<h {
            for column in 0..<w {
                let i = ((y + row) * pageSize + x + column) * 4
                if let rgba {
                    let j = (row * w + column) * 4
                    for c in 0..<4 { page.pixels[i + c] = rgba[j + c] }
                    continue
                }
                let value = values[row * w + column]
                page.pixels[i] = value
                page.pixels[i + 1] = value
                page.pixels[i + 2] = value
                page.pixels[i + 3] = value
            }
        }
        page.markDirty(x: x, y: y, width: w, height: h)
        return (index, x, y)
    }

    // MARK: Icons

    private struct IconKey: Hashable {
        var icon: VectorIcon
        var pixels: Int
    }

    private var icons: [IconKey: GlyphInfo?] = [:]

    /// Number of icon bitmaps in the atlas (one per icon and pixel size drawn).
    public var iconCount: Int { icons.values.reduce(0) { $0 + ($1 == nil ? 0 : 1) } }

    /// The atlas entry of `icon` rasterized at exactly `pixels` x `pixels` (a coverage mask,
    /// for `.mask` quads drawn at that pixel size), rasterizing it first if needed. `offset` is
    /// zero and `extent` the size in pixels. nil when it doesn't fit a page.
    public func info(for icon: VectorIcon, pixels: Int) -> GlyphInfo? {
        let key = IconKey(icon: icon, pixels: pixels)
        if let cached = icons[key] { return cached }
        var info: GlyphInfo?
        if pixels > 0, pixels < pageSize, let (index, x, y) = place(width: pixels, height: pixels, values: icon.rasterize(pixels: pixels)) {
            let size = Float(pageSize)
            info = GlyphInfo(page: index, uvMin: Vec2(Float(x) / size, Float(y) / size),
                             uvMax: Vec2(Float(x + pixels) / size, Float(y + pixels) / size),
                             offset: .zero, extent: Vec2(Float(pixels), Float(pixels)))
        }
        icons[key] = info
        return info
    }

    /// Creates the texture of every new page and writes the changed rectangle of every page that
    /// gained glyphs since the last call. Both block on Vulkan, so prefer calling this outside a
    /// hot path (e.g. after `prewarm`); `TextRenderer.render` calls it for you. Returns how many
    /// texels were uploaded (0 when nothing changed), mostly useful for tests and stats.
    @discardableResult
    public func uploadDirtyPages(device: RenderDevice) throws -> Int {
        var uploaded = 0
        for page in pages {
            guard let texture = page.texture else {
                page.texture = try device.makeTexture(
                    pixels: page.pixels, width: pageSize, height: pageSize, format: .rgba8Unorm, generateMipmaps: false)
                page.dirty = nil
                uploaded += pageSize * pageSize
                continue
            }
            guard let d = page.dirty else { continue }
            let width = d.x1 - d.x0, height = d.y1 - d.y0
            var rows = [UInt8]()
            rows.reserveCapacity(width * height * 4)
            for y in d.y0..<d.y1 {
                let start = (y * pageSize + d.x0) * 4
                rows.append(contentsOf: page.pixels[start..<start + width * 4])
            }
            try device.updateTexture(texture, region: TextureRegion(x: d.x0, y: d.y0, width: width, height: height), pixels: rows)
            page.dirty = nil
            uploaded += width * height
        }
        return uploaded
    }

    /// The texture of `page` as of the last `uploadDirtyPages`.
    public func texture(page: Int) -> GPUTexture? { pages[page].texture }

    /// The atlas bitmap of one page as `pageSize`² RGBA8 pixels (the CPU copy of its texture).
    public func pixels(page: Int) -> [UInt8] { pages[page].pixels }
}
