#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene
import EngineText
import EngineUI
import EngineViewport
import EngineGameplay
import EngineBackends
import EnginePhysics
import EngineAudio
import EngineRendering
import EngineNet

// The base of the MMO HUD widgets (`UIBuildWidgetType.isHUD`, UIBuildHUD.swift): each shows the
// value its `bind` names (set by `UIBuildView` from its values), draws itself in one pass (no
// child widgets per cell, so a raid grid or 200 nameplates cost a few hundred quads), and turns
// clicks, right clicks and drags into events with object values: {action, bind, widget, index,
// …the cell's fields}. Hovering a cell with a `tooltip` shows a rich tooltip; dragging a cell
// onto a HUD widget of any layout on screen sends a `drop` there.

extension JSONValue {
    /// A field of an object (nil for anything else).
    subscript(_ key: String) -> JSONValue? {
        if case .object(let fields) = self { return fields[key] }
        return nil
    }

    var objectFields: [String: JSONValue]? {
        if case .object(let fields) = self { return fields }
        return nil
    }

    var arrayItems: [JSONValue]? {
        if case .array(let items) = self { return items }
        return nil
    }

    func number(_ key: String) -> Double? { UIBuild.number(self[key]) }
    func float(_ key: String, _ fallback: Float = 0) -> Float { number(key).map { Float($0) } ?? fallback }
    func text(_ key: String) -> String { self[key].map(UIBuild.display) ?? "" }
    func flag(_ key: String) -> Bool { UIBuild.truthy(self[key]) }
    /// A flag that is true unless set false (`usable`, `inRange`).
    func flag(_ key: String, default value: Bool) -> Bool { self[key].map { UIBuild.truthy($0) } ?? value }
}

/// Number formats for the HUD.
public enum HUDFormat {
    /// A countdown: "1.4" under 3 s, "12", "4m", "2h".
    public static func time(_ seconds: Double) -> String {
        if seconds >= 3600 { return "\(Int((seconds / 3600).rounded(.up)))h" }
        if seconds >= 60 { return "\(Int((seconds / 60).rounded(.up)))m" }
        if seconds >= 3 { return "\(Int(seconds.rounded(.up)))" }
        return String(format: "%.1f", max(seconds, 0))
    }

    /// "12.3k" above ten thousand.
    public static func amount(_ value: Double) -> String {
        if abs(value) >= 1_000_000 { return String(format: "%.1fm", value / 1_000_000) }
        if abs(value) >= 10_000 { return String(format: "%.1fk", value / 1000) }
        return String(Int(value.rounded()))
    }
}

/// One line of a rich tooltip: left text (and optional right text) in colors.
public struct HUDTooltipLine: Equatable, Sendable {
    public var text: String
    public var color: String
    public var right: String
    public var rightColor: String
    /// Points (0: the tooltip's size; the first line is larger).
    public var size: Float

    public init(_ text: String, color: String = "", right: String = "", rightColor: String = "", size: Float = 0) {
        self.text = text
        self.color = color
        self.right = right
        self.rightColor = rightColor
        self.size = size
    }

    /// Lines from a `tooltip` value: a string, an array of strings or of {text, color, right, rightColor, size}.
    public static func lines(_ value: JSONValue?) -> [HUDTooltipLine] {
        switch value {
        case .string(let text)?: return text.isEmpty ? [] : [HUDTooltipLine(text)]
        case .array(let items)?:
            return items.compactMap { item in
                if case .string(let text) = item { return HUDTooltipLine(text) }
                guard item.objectFields != nil else { return nil }
                return HUDTooltipLine(item.text("text"), color: item.text("color"), right: item.text("right"),
                                      rightColor: item.text("rightColor"), size: item.float("size"))
            }
        default: return []
        }
    }

    public var json: JSONValue {
        var fields: [String: JSONValue] = ["text": .string(text)]
        if !color.isEmpty { fields["color"] = .string(color) }
        if !right.isEmpty { fields["right"] = .string(right) }
        if !rightColor.isEmpty { fields["rightColor"] = .string(rightColor) }
        if size > 0 { fields["size"] = .double(Double(size)) }
        return .object(fields)
    }
}

/// A clickable part of a HUD widget: a slot, cell, row, frame, plate or button.
struct HUDCell {
    var index: Int
    var rect: UIRect
    var data: JSONValue
    /// A button inside the widget (a roll's need / greed / pass): its action instead of `use`.
    package var action: String? = nil
}

/// A drag in progress (one at a time, across every layout on screen).
@MainActor
enum HUDDrag {
    struct State {
        weak var source: HUDWidget?
        var payload: [String: JSONValue]
        var icon: JSONValue
        var position: Vec2
    }

    static var current: State?
    /// Pixels the pointer moves before a press becomes a drag.
    static let threshold: Float = 4
}

/// The base class of the HUD widgets.
@MainActor
class HUDWidget: Widget {
    /// The widget's settings, at the layout's scale.
    var spec: UIBuildWidget
    unowned let owner: UIBuildView
    /// The bound value.
    private(set) var data: JSONValue?
    /// Every value the layout sees (filters and texts with `{key}`).
    private(set) var values: [String: JSONValue] = [:]

    private var pressed: (cell: HUDCell, at: Vec2, button: MouseButton)?

    init(spec: UIBuildWidget, owner: UIBuildView) {
        self.spec = spec
        self.owner = owner
        super.init(name: spec.id)
    }

    /// The layout's scale (sizes in `spec` are already scaled).
    var s: Float { owner.layoutScale }

    /// Sets the bound value; redraws (and lays out again when `sizeDepends(on:)`) when it changed.
    func update(data: JSONValue?, values: [String: JSONValue]) {
        let old = self.data
        self.values = values
        guard data != old else { return }
        self.data = data
        dataChanged(from: old)
        setNeedsDisplay()
    }

    /// Called after the bound value changed.
    func dataChanged(from old: JSONValue?) {}

    /// The bound value as a list (a non-list is empty).
    var items: [JSONValue] { data?.arrayItems ?? [] }

    // MARK: Cells, clicks and drags

    /// The cell under `point` (nil: none).
    func cell(at point: Vec2) -> HUDCell? { nil }
    /// Whether `cell` can be dragged.
    func canDrag(_ cell: HUDCell) -> Bool { false }
    /// The cell a drag dropped at `point` lands on (nil: this widget doesn't take it there).
    func dropCell(at point: Vec2) -> HUDCell? { nil }

    /// The event value for `cell`: its fields plus where it is.
    func eventFields(_ cell: HUDCell) -> [String: JSONValue] {
        var fields = cell.data.objectFields ?? [:]
        fields["tooltip"] = nil
        fields["index"] = .int(Int64(cell.index))
        fields["bind"] = .string(spec.bind)
        fields["widget"] = .string(spec.id)
        fields["type"] = .string(spec.type.rawValue)
        return fields
    }

    /// Sends `action` for `cell` (and extra fields).
    func send(_ action: String, cell: HUDCell?, extra: [String: JSONValue] = [:]) {
        var fields = cell.map(eventFields) ?? ["bind": .string(spec.bind), "widget": .string(spec.id), "type": .string(spec.type.rawValue)]
        fields["action"] = .string(action)
        for (key, value) in extra { fields[key] = value }
        owner.sendHUD(spec, value: .object(fields))
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .pointerDown(let e):
            guard let cell = cell(at: e.position) else { return false }
            pressed = (cell, e.position, e.button)
            return true
        case .pointerDrag(let e):
            guard let press = pressed else { return false }
            if HUDDrag.current == nil, press.button == .left, canDrag(press.cell),
               ((e.position - press.at) * (e.position - press.at)).sum().squareRoot() >= HUDDrag.threshold {
                HUDDrag.current = HUDDrag.State(source: self, payload: eventFields(press.cell), icon: press.cell.data, position: e.position)
            }
            if HUDDrag.current?.source === self { HUDDrag.current?.position = e.position }
            setNeedsDisplay()
            return true
        case .pointerUp(let e):
            guard let press = pressed else { return false }
            pressed = nil
            if let drag = HUDDrag.current, drag.source === self {
                HUDDrag.current = nil
                finishDrag(drag, at: e.position)
                return true
            }
            if let cell = cell(at: e.position), cell.index == press.cell.index, cell.action == press.cell.action {
                // Shift: the HUD links the item, quest or ability in chat instead (ACRO_NEEDS 28).
                send(cell.action ?? (press.button == .right ? UIBuildHUD.alternate : UIBuildHUD.use), cell: cell,
                     extra: e.modifiers.contains(.shift) ? ["shift": .bool(true)] : [:])
            }
            return true
        default:
            return false
        }
    }

    /// Drops `drag` on the HUD widget under `point` (in any layout of this UI), else sends `dropOutside`.
    private func finishDrag(_ drag: HUDDrag.State, at point: Vec2) {
        var root: Widget = self
        while let parent = root.parent { root = parent }
        var hit = root.hitTest(point)
        while let widget = hit, !(widget is HUDWidget) { hit = widget.parent }
        if let target = hit as? HUDWidget, let cell = target.dropCell(at: point) {
            if target === self, cell.index == (drag.payload["index"].flatMap { UIBuild.number($0) }.map { Int($0) } ?? -1) { return }
            var fields = ["action": JSONValue.string(UIBuildHUD.drop), "from": .object(drag.payload), "to": .object(target.eventFields(cell))]
            fields["bind"] = .string(target.spec.bind)
            fields["widget"] = .string(target.spec.id)
            target.owner.sendHUD(target.spec, value: .object(fields))
        } else if hit == nil || !(hit is HUDWidget) {
            send(UIBuildHUD.dropOutside, cell: nil, extra: ["from": .object(drag.payload)])
        }
    }

    override func hitTest(_ point: Vec2) -> Widget? {
        guard !isHidden, frame.contains(point) else { return nil }
        return super.hitTest(point)
    }

    // MARK: Drawing

    override func draw(_ list: UIDrawList, theme: UITheme) {
        super.draw(list, theme: theme)
        drawContent(list, theme: theme)
        // Tooltip of the hovered (or pinned) cell; drawn by the view above every widget.
        if HUDDrag.current == nil, let context, isHovered, let cell = cell(at: context.pointerPosition) {
            let lines = HUDTooltipLine.lines(cell.data["tooltip"])
            if !lines.isEmpty { owner.showTooltip(lines, near: cell.rect) }
        }
        if let pinned = owner.pinnedTooltip, pinned.widget == spec.id, let cell = cellForPin(pinned.index) {
            let lines = HUDTooltipLine.lines(cell.data["tooltip"])
            if !lines.isEmpty { owner.showTooltip(lines, near: cell.rect) }
        }
        if let drag = HUDDrag.current, drag.source === self { owner.showDragGhost(drag) }
    }

    /// The cell with `index` (for a pinned tooltip).
    func cellForPin(_ index: Int) -> HUDCell? { nil }

    func drawContent(_ list: UIDrawList, theme: UITheme) {}

    /// A text layout at `size` points.
    func layout(_ text: String, size: Float) -> TextLayout {
        context?.textLayout(text, size: size) ?? TextLayout(text, font: theme.font, size: size)
    }

    /// Draws `text` in `rect` (one line, vertically centered), with a drop shadow; clipped with "…" when too wide.
    func drawText(_ text: String, in rect: UIRect, size: Float, color: UIColor, align: UIBuildTextAlign = .left, shadow: Bool = true,
                  list: UIDrawList) {
        guard !text.isEmpty, rect.width > 1 else { return }
        var shown = text
        var line = layout(text, size: size)
        if line.width > rect.width + 0.5 {
            // Trim until it fits with an ellipsis.
            var characters = Array(text)
            while characters.count > 1 {
                characters.removeLast()
                shown = String(characters).trimmingCharacters(in: .whitespaces) + "…"
                line = layout(shown, size: size)
                if line.width <= rect.width { break }
            }
        }
        let x: Float = switch align {
        case .left: rect.x
        case .center: rect.x + (rect.width - line.width) / 2
        case .right: rect.maxX - line.width
        }
        let y = rect.y + (rect.height - line.height) / 2
        let theme = theme
        if shadow { list.drawText(line, font: theme.font, at: Vec2(x + 1, y + 1), color: theme.hudTextShadow.withAlpha(0.9)) }
        list.drawText(line, font: theme.font, at: Vec2(x, y), color: color)
    }

    /// A color from a `.ui` color text (hex or theme name), else `fallback`.
    func color(_ text: String, _ fallback: UIColor) -> UIColor { theme.uiBuildColor(text) ?? fallback }

    /// Draws a cell's icon: its `icon` image when the view can load it, else a tile in a color
    /// from its name with its initials; a quality-colored border for uncommon and better.
    func drawIcon(_ cell: JSONValue, in rect: UIRect, list: UIDrawList, dimmed: Bool = false) {
        HUDIcon.draw(cell, in: rect, list: list, theme: theme, images: owner.images, layout: { [unowned self] in layout($0, size: $1) },
                     dimmed: dimmed)
    }
}

/// Icon tiles for abilities, items and auras.
@MainActor
enum HUDIcon {
    static func draw(_ cell: JSONValue, in rect: UIRect, list: UIDrawList, theme: UITheme, images: ((String) -> GPUTexture?)?,
                     layout: (String, Float) -> TextLayout, dimmed: Bool = false) {
        let radius = max(rect.width * 0.08, 1)
        let path = cell.text("icon")
        let name = cell.text("name").isEmpty ? cell.text("item").isEmpty ? cell.text("ability") : cell.text("item") : cell.text("name")
        if !path.isEmpty, let texture = images?(path) {
            list.drawImage(texture, in: rect, tint: dimmed ? UIColor(0.45, 0.45, 0.45, 1) : .white, radii: UICornerRadii(radius))
        } else {
            let base = tileColor(name, harmful: cell.flag("harmful"))
            let top = base.mixed(with: .white, 0.25), bottom = base.mixed(with: .black, 0.35)
            list.fillRect(rect, fill: .linearGradient(start: dimmed ? top.mixed(with: .black, 0.5) : top,
                                                       end: dimmed ? bottom.mixed(with: .black, 0.5) : bottom),
                          radii: UICornerRadii(radius))
            let initials = Self.initials(name)
            if !initials.isEmpty {
                let line = layout(initials, rect.height * 0.42)
                let origin = Vec2(rect.x + (rect.width - line.width) / 2, rect.y + (rect.height - line.height) / 2)
                list.drawText(line, font: theme.font, at: origin + Vec2(1, 1), color: UIColor(0, 0, 0, 0.6))
                list.drawText(line, font: theme.font, at: origin, color: UIColor(1, 1, 1, dimmed ? 0.5 : 0.92))
            }
        }
        let quality = cell.text("quality")
        if !quality.isEmpty, quality != "common", let c = UIBuild.hexColor(UIBuildHUD.qualityColor(quality)) {
            list.strokeRect(rect, color: UIColor(c.x, c.y, c.z, 0.95), width: max(1.5, rect.width * 0.045), radii: UICornerRadii(radius))
        } else {
            list.strokeRect(rect, color: UIColor(0, 0, 0, 0.7), width: 1, radii: UICornerRadii(radius))
        }
    }

    /// Up to two capitals from a name ("Frost Bolt" → "FB").
    static func initials(_ name: String) -> String {
        let words = name.split(whereSeparator: { $0 == " " || $0 == "_" || $0 == "-" })
        if words.count >= 2 { return String(words.prefix(2).compactMap(\.first)).uppercased() }
        return String(name.prefix(2)).capitalized
    }

    /// A stable color per name: hue from a hash, warm reds for harmful auras.
    static func tileColor(_ name: String, harmful: Bool) -> UIColor {
        var hash: UInt32 = 2_166_136_261
        for byte in name.utf8 { hash = (hash ^ UInt32(byte)) &* 16_777_619 }
        let hue = harmful ? Float(hash % 60) / 360 - 0.05 : Float(hash % 360) / 360
        return hsv(hue < 0 ? hue + 1 : hue, 0.55, 0.62)
    }

    static func hsv(_ h: Float, _ s: Float, _ v: Float) -> UIColor {
        let i = Int(h * 6) % 6, f = h * 6 - Float(Int(h * 6))
        let p = v * (1 - s), q = v * (1 - f * s), t = v * (1 - (1 - f) * s)
        switch i {
        case 0: return UIColor(v, t, p)
        case 1: return UIColor(q, v, p)
        case 2: return UIColor(p, v, t)
        case 3: return UIColor(p, q, v)
        case 4: return UIColor(t, p, v)
        default: return UIColor(v, p, q)
        }
    }
}

/// Shared drawing: cooldown sweeps, bars, rich tooltips.
@MainActor
public enum HUDDraw {
    /// The corners of the sweep that darkens the part of `rect` not yet recovered: a clockwise
    /// wedge from 12 o'clock that shrinks as `remaining` (1 … 0) falls, as triangles from the
    /// center to points on the rect's edge (for drawing and tests).
    public static func sweepTriangles(in rect: UIRect, remaining: Float) -> [(Vec2, Vec2, Vec2)] {
        let fraction = min(max(remaining, 0), 1)
        guard fraction > 0.0005 else { return [] }
        let center = rect.center
        let start = (1 - fraction) * 2 * Float.pi  // elapsed part, clockwise from the top
        let end = 2 * Float.pi
        // Points on the box's edge at each angle (rays from the center), every corner included.
        func edgePoint(_ angle: Float) -> Vec2 {
            let d = Vec2(sinf(angle), -cosf(angle))
            let hx = rect.width / 2, hy = rect.height / 2
            let tx = abs(d.x) > 1e-6 ? hx / abs(d.x) : .infinity
            let ty = abs(d.y) > 1e-6 ? hy / abs(d.y) : .infinity
            return center + d * min(tx, ty)
        }
        var angles = [start]
        // Corner angles (clockwise from the top) between start and end.
        let corner = atan2f(rect.width / 2, rect.height / 2)
        for a in [corner, Float.pi - corner, Float.pi + corner, 2 * Float.pi - corner] where a > start && a < end { angles.append(a) }
        angles.append(end)
        var triangles: [(Vec2, Vec2, Vec2)] = []
        for k in 0..<(angles.count - 1) {
            triangles.append((center, edgePoint(angles[k]), edgePoint(angles[k + 1])))
        }
        return triangles
    }

    /// Darkens what is left of a cooldown (`remaining` 1 … 0 of it) with a clockwise sweep and a
    /// bright edge line where it ends.
    public static func cooldownSweep(_ list: UIDrawList, rect: UIRect, remaining: Float, color: UIColor = UIColor(0, 0, 0, 0.62),
                                     edge: Bool = true) {
        let triangles = sweepTriangles(in: rect, remaining: remaining)
        guard !triangles.isEmpty else { return }
        for (a, b, c) in triangles { list.fillTriangle(a, b, c, color: color) }
        if edge, remaining < 0.999 {
            let (center, tip, _) = triangles[0]
            list.drawLine(from: center, to: tip, width: max(1, rect.width * 0.03), color: UIColor(1, 0.92, 0.6, 0.85))
        }
    }

    /// A horizontal bar: track, fill (0…1) with a soft gradient, optional border.
    static func bar(_ list: UIDrawList, rect: UIRect, fill: Float, color: UIColor, track: UIColor, radius: Float = 2) {
        list.fillRect(rect, color: track, radii: UICornerRadii(radius))
        let f = min(max(fill.isFinite ? fill : 0, 0), 1)
        if f > 0 {
            let filled = UIRect(x: rect.x, y: rect.y, width: rect.width * f, height: rect.height)
            list.fillRect(filled, fill: .linearGradient(start: color.mixed(with: .white, 0.22), end: color.mixed(with: .black, 0.12)),
                          radii: UICornerRadii(radius))
        }
        list.strokeRect(rect, color: UIColor(0, 0, 0, 0.55), width: 1, radii: UICornerRadii(radius))
    }

    /// The size of a rich tooltip.
    static func tooltipSize(_ lines: [HUDTooltipLine], theme: UITheme, layout: (String, Float) -> TextLayout) -> Vec2 {
        let pad = theme.tooltipPadding
        var width: Float = 0, height: Float = 0
        for (k, line) in lines.enumerated() {
            let size = lineSize(line, first: k == 0, theme: theme)
            let left = TextLayout(line.text, font: theme.font, size: size, maxWidth: line.right.isEmpty ? 300 : nil)
            let right = line.right.isEmpty ? 0 : layout(line.right, size).width + 16
            width = max(width, left.width + right)
            height += max(left.height, theme.lineHeight(size)) + 2
        }
        return Vec2(max(width, 120) + 2 * pad.x, height + 2 * pad.y)
    }

    static func lineSize(_ line: HUDTooltipLine, first: Bool, theme: UITheme) -> Float {
        line.size > 0 ? line.size : first ? theme.tooltipFontSize + 2 : theme.tooltipFontSize
    }

    /// Draws a rich tooltip with its top-left at `origin`.
    static func tooltip(_ list: UIDrawList, lines: [HUDTooltipLine], origin: Vec2, size: Vec2, theme: UITheme,
                        layout: (String, Float) -> TextLayout) {
        let box = UIRect(x: origin.x, y: origin.y, width: size.x, height: size.y)
        list.fillRect(box.offsetBy(Vec2(0, 3)), color: UIColor(0, 0, 0, 0.35), radii: UICornerRadii(6))
        list.fillRect(box, fill: .linearGradient(start: UIColor(0.07, 0.09, 0.14, 0.97), end: UIColor(0.03, 0.04, 0.07, 0.97)),
                      radii: UICornerRadii(6))
        list.strokeRect(box, color: UIColor(0.62, 0.66, 0.78, 0.55), width: 1, radii: UICornerRadii(6))
        let pad = theme.tooltipPadding
        var y = box.y + pad.y
        for (k, line) in lines.enumerated() {
            let size = lineSize(line, first: k == 0, theme: theme)
            let color = theme.uiBuildColor(line.color) ?? (k == 0 ? UIColor(1, 1, 1) : UIColor(0.86, 0.86, 0.86))
            let left = TextLayout(line.text, font: theme.font, size: size, maxWidth: line.right.isEmpty ? size * 0 + box.width - 2 * pad.x : nil)
            list.drawText(left, font: theme.font, at: Vec2(box.x + pad.x, y), color: color)
            if !line.right.isEmpty {
                let right = layout(line.right, size)
                list.drawText(right, font: theme.font, at: Vec2(box.maxX - pad.x - right.width, y),
                              color: theme.uiBuildColor(line.rightColor) ?? color)
            }
            y += max(left.height, theme.lineHeight(size)) + 2
        }
    }
}
