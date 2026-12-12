#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene

/// Text drawn into an `Image` on the CPU, from the same distance-field glyphs the GPU text uses
/// (`GlyphAtlas`), fallbacks and color emoji included. For previews and tools that need a
/// picture of text without a window or GPU (the string table preview shows every language
/// with its fallback font this way). Simple alpha blending; no subpixel positioning.
@MainActor
public enum TextImage {
    /// Draws `text` onto `image` with its layout box's top-left at (`x`, `y`) pixels, `size`
    /// pixels per em, in sRGB `color` (0...1). Lines wrap at `maxWidth` when given. Returns the
    /// layout (its `width` and `height` are what was drawn).
    @discardableResult
    public static func draw(_ text: String, into image: inout Image, x: Float, y: Float, size: Float, color: Vec4 = Vec4(1, 1, 1, 1),
                            font: Font, atlas: GlyphAtlas, maxWidth: Float? = nil) -> TextLayout {
        let layout = TextLayout(text, font: font, size: size, maxWidth: maxWidth)
        let pixelsPerAtlasPixel = size / GlyphAtlas.sdfSize
        let distanceScale = Float(GlyphAtlas.padding) / Float(GlyphAtlas.onEdgeValue) * pixelsPerAtlasPixel
        let pageSize = Float(atlas.pageSize)
        for placed in layout.glyphs {
            guard let info = atlas.info(for: placed.glyph, in: font.resolve(placed.fallback)) else { continue }
            let page = atlas.pixels(page: info.page)
            let left = x + placed.x + info.offset.x * size, top = y + placed.y + info.offset.y * size
            let width = info.extent.x * size, height = info.extent.y * size
            let x0 = max(Int(left.rounded(.down)), 0), x1 = min(Int((left + width).rounded(.up)), image.width)
            let y0 = max(Int(top.rounded(.down)), 0), y1 = min(Int((top + height).rounded(.up)), image.height)
            guard x0 < x1, y0 < y1, width > 0, height > 0 else { continue }
            for py in y0..<y1 {
                let v = (Float(py) + 0.5 - top) / height
                for px in x0..<x1 {
                    let u = (Float(px) + 0.5 - left) / width
                    guard u >= 0, u <= 1, v >= 0, v <= 1 else { continue }
                    let ax = (info.uvMin.x + (info.uvMax.x - info.uvMin.x) * u) * pageSize - 0.5
                    let ay = (info.uvMin.y + (info.uvMax.y - info.uvMin.y) * v) * pageSize - 0.5
                    let o = (py * image.width + px) * 4
                    if info.isColor {
                        let sample = nearest(page, pageSize: atlas.pageSize, ax, ay)
                        blend(&image.pixels, o, sample.0 / 255, sample.1 / 255, sample.2 / 255, sample.3 / 255)
                    } else {
                        let d = bilinear(page, pageSize: atlas.pageSize, ax, ay)
                        let coverage = min(max((d - Float(GlyphAtlas.onEdgeValue)) * distanceScale + 0.5, 0), 1)
                        if coverage > 0 { blend(&image.pixels, o, color.x, color.y, color.z, color.w * coverage) }
                    }
                }
            }
        }
        return layout
    }

    /// Fills a rectangle (clipped to the image) with sRGB `color`, blended by its alpha.
    public static func fill(_ image: inout Image, x: Int, y: Int, width: Int, height: Int, color: Vec4) {
        let x0 = max(x, 0), x1 = min(x + width, image.width), y0 = max(y, 0), y1 = min(y + height, image.height)
        guard x0 < x1, y0 < y1 else { return }
        for py in y0..<y1 {
            for px in x0..<x1 { blend(&image.pixels, (py * image.width + px) * 4, color.x, color.y, color.z, color.w) }
        }
    }

    private static func blend(_ pixels: inout [UInt8], _ o: Int, _ r: Float, _ g: Float, _ b: Float, _ a: Float) {
        guard a > 0 else { return }
        func mix(_ old: UInt8, _ new: Float) -> UInt8 { UInt8(min(max((Float(old) * (1 - a) + new * 255 * a).rounded(), 0), 255)) }
        pixels[o] = mix(pixels[o], r)
        pixels[o + 1] = mix(pixels[o + 1], g)
        pixels[o + 2] = mix(pixels[o + 2], b)
        pixels[o + 3] = UInt8(min(max((Float(pixels[o + 3]) + (255 - Float(pixels[o + 3])) * a).rounded(), 0), 255))
    }

    private static func nearest(_ page: [UInt8], pageSize: Int, _ x: Float, _ y: Float) -> (Float, Float, Float, Float) {
        let ix = min(max(Int(x.rounded()), 0), pageSize - 1), iy = min(max(Int(y.rounded()), 0), pageSize - 1)
        let o = (iy * pageSize + ix) * 4
        return (Float(page[o]), Float(page[o + 1]), Float(page[o + 2]), Float(page[o + 3]))
    }

    private static func bilinear(_ page: [UInt8], pageSize: Int, _ x: Float, _ y: Float) -> Float {
        let fx = x.rounded(.down), fy = y.rounded(.down)
        let tx = x - fx, ty = y - fy
        func at(_ ix: Int, _ iy: Int) -> Float {
            let cx = min(max(ix, 0), pageSize - 1), cy = min(max(iy, 0), pageSize - 1)
            return Float(page[(cy * pageSize + cx) * 4])
        }
        let ix = Int(fx), iy = Int(fy)
        let top = at(ix, iy) * (1 - tx) + at(ix + 1, iy) * tx
        let bottom = at(ix, iy + 1) * (1 - tx) + at(ix + 1, iy + 1) * tx
        return top * (1 - ty) + bottom * ty
    }
}
