#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import CStbTrueType
import EngineCore

// Glyph outlines as polygons, for text turned into geometry (the mesh builder's `text` shape and
// text decals): each contour of the glyph's TrueType or CFF outline, with its quadratic and cubic
// curves flattened into straight segments.

extension Font {
    /// The closed contours of `glyph` in em units (y up, the origin at the pen position on the
    /// baseline), each curve split into `curveSteps` segments. Contours keep the font's winding
    /// (TrueType outer contours run clockwise, CFF counter-clockwise), so callers that need
    /// outer and hole contours should nest them by containment. Empty for glyphs without an
    /// outline (space).
    public func outline(of glyph: Glyph, curveSteps: Int = 6) -> [[Vec2]] {
        var vertices: UnsafeMutablePointer<stbtt_vertex>?
        let count = Int(stbtt_GetGlyphShape(info, glyph, &vertices))
        guard count > 0, let vertices else { return [] }
        defer { stbtt_FreeShape(info, vertices) }
        let steps = max(curveSteps, 1)
        var contours: [[Vec2]] = []
        var current: [Vec2] = []
        var pen = Vec2.zero
        func point(_ x: Int16, _ y: Int16) -> Vec2 { Vec2(Float(x), Float(y)) * perEm }
        func close() {
            if current.count > 1, let first = current.first, let last = current.last, first == last { current.removeLast() }
            if current.count >= 3 { contours.append(current) }
            current = []
        }
        for i in 0..<count {
            let v = vertices[i]
            let to = point(v.x, v.y)
            switch Int(v.type) {
            case 1:  // STBTT_vmove
                close()
                current.append(to)
            case 3:  // STBTT_vcurve: quadratic
                let c = point(v.cx, v.cy)
                for s in 1...steps {
                    let t = Float(s) / Float(steps), u = 1 - t
                    current.append(pen * (u * u) + c * (2 * u * t) + to * (t * t))
                }
            case 4:  // STBTT_vcubic
                let c0 = point(v.cx, v.cy), c1 = point(v.cx1, v.cy1)
                for s in 1...steps {
                    let t = Float(s) / Float(steps), u = 1 - t
                    current.append(pen * (u * u * u) + c0 * (3 * u * u * t) + c1 * (3 * u * t * t) + to * (t * t * t))
                }
            default:  // STBTT_vline
                current.append(to)
            }
            pen = to
        }
        close()
        return contours
    }

    /// The height of capital letters ("H"'s top) in em, or 0.7 when the font has no "H".
    public var capHeight: Float {
        let h = glyph(for: "H")
        var x0: Int32 = 0, y0: Int32 = 0, x1: Int32 = 0, y1: Int32 = 0
        guard h != 0, stbtt_GetGlyphBox(info, h, &x0, &y0, &x1, &y1) != 0, y1 > 0 else { return 0.7 }
        return Float(y1) * perEm
    }
}
