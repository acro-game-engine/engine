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

/// A scrollable list or table of rows (objects): the quest log, a vendor's offers, the combat
/// log, a spellbook, later the auction house and guild roster. Only the rows in view are drawn
/// (a 10,000-row list costs what 15 rows do). Columns (`tableColumns`) show row fields (a column
/// keyed "icon" draws the row's icon); without columns each row shows its `text`, else `name`.
/// `filter` keeps matching rows: "kind:damage,heal" tokens match a field, other words must
/// appear in the row's text (`{key}` placeholders read the layout's values, so a text field can
/// drive it). `follow` keeps the newest row in view while scrolled to the end. Rows with an
/// `ability` or `item` can be dragged out; drops land on the row under the pointer.
@MainActor
final class HUDList: HUDWidget {
    /// Points scrolled from the top.
    private(set) var scrollOffset: Float = 0
    /// Indices (into the bound array) of the rows that pass the filter.
    private(set) var visibleIndices: [Int] = []
    /// Rows drawn by the last frame (tests check the list draws only what is in view).
    private(set) var drawnRows = 0
    private var filterText = ""
    /// Scrolled to the end (a `follow` list stays there as rows arrive and as it resizes).
    private var following = true

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
        clipsContent = true
    }

    var rowHeight: Float { spec.cellSize > 0 ? spec.cellSize : 22 * s }
    private var headerHeight: Float { spec.tableColumns.contains { !$0.title.isEmpty } ? rowHeight * 0.9 : 0 }
    private var body: UIRect {
        let c = contentRect
        return UIRect(x: c.x, y: c.y + headerHeight, width: c.width, height: max(c.height - headerHeight, 0))
    }
    private var maxOffset: Float { max(Float(visibleIndices.count) * rowHeight - body.height, 0) }

    override func measureContent(width: Float?) -> Vec2 { Vec2(width ?? 240 * s, rowHeight * 8 + headerHeight) }

    override func dataChanged(from old: JSONValue?) {
        refilter()
    }

    /// Recomputes which rows pass the filter (on data or filter changes, not per frame).
    private func refilter() {
        filterText = UIBuild.fill(spec.filter, values: values).trimmingCharacters(in: .whitespaces)
        let rows = items
        if filterText.isEmpty {
            visibleIndices = Array(rows.indices)
        } else {
            let tokens = filterText.split(separator: " ").map(String.init)
            visibleIndices = rows.indices.filter { Self.matches(rows[$0], tokens: tokens) }
        }
        if spec.follow, following { scrollOffset = maxOffset } else { scrollOffset = min(scrollOffset, maxOffset) }
    }

    static func matches(_ row: JSONValue, tokens: [String]) -> Bool {
        for token in tokens {
            if let colon = token.firstIndex(of: ":"), colon != token.startIndex {
                let field = String(token[..<colon])
                let allowed = token[token.index(after: colon)...].split(separator: ",").map { $0.lowercased() }
                if allowed.isEmpty { continue }
                if !allowed.contains(row.text(field).lowercased()) { return false }
            } else {
                let needle = token.lowercased()
                let haystack = (row.text("text") + " " + row.text("name") + " " + row.text("title")).lowercased()
                if !haystack.contains(needle) { return false }
            }
        }
        return true
    }

    /// Scrolls so the row at position `position` (of the filtered rows) is in view.
    func scroll(toRow position: Int) {
        let top = Float(position) * rowHeight
        if top < scrollOffset { scrollOffset = top }
        if top + rowHeight > scrollOffset + body.height { scrollOffset = top + rowHeight - body.height }
        scrollOffset = min(max(scrollOffset, 0), maxOffset)
        following = scrollOffset >= maxOffset - 1
        setNeedsDisplay()
    }

    func scroll(by delta: Float) {
        scrollOffset = min(max(scrollOffset + delta, 0), maxOffset)
        following = scrollOffset >= maxOffset - 1
        setNeedsDisplay()
    }

    private func position(at point: Vec2) -> Int? {
        let b = body
        guard b.contains(point) else { return nil }
        let position = Int((point.y - b.y + scrollOffset) / rowHeight)
        return visibleIndices.indices.contains(position) ? position : nil
    }

    override func cell(at point: Vec2) -> HUDCell? {
        guard let position = position(at: point) else { return nil }
        let index = visibleIndices[position]
        let y = body.y + Float(position) * rowHeight - scrollOffset
        return HUDCell(index: index, rect: UIRect(x: body.x, y: y, width: body.width, height: rowHeight), data: items[index])
    }

    override func cellForPin(_ index: Int) -> HUDCell? {
        guard let position = visibleIndices.firstIndex(of: index) else { return nil }
        let y = body.y + Float(position) * rowHeight - scrollOffset
        return HUDCell(index: index, rect: UIRect(x: body.x, y: y, width: body.width, height: rowHeight), data: items[index])
    }

    override func canDrag(_ cell: HUDCell) -> Bool { !cell.data.text("ability").isEmpty || !cell.data.text("item").isEmpty }

    override func dropCell(at point: Vec2) -> HUDCell? {
        if let cell = cell(at: point) { return cell }
        // Below the last row: the end of the list.
        guard contentRect.contains(point) else { return nil }
        return HUDCell(index: items.count, rect: body, data: .object([:]))
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        if case .scroll(let delta, _) = event {
            guard maxOffset > 0 else { return false }
            scroll(by: -delta.y * (abs(delta.y) < 3 ? rowHeight : 1))
            return true
        }
        return super.handleEvent(event)
    }

    /// Each column's x and width in `rect`.
    private func columnFrames(_ rect: UIRect) -> [(column: UIBuildColumn, x: Float, width: Float)] {
        let columns = spec.tableColumns.isEmpty ? [UIBuildColumn(key: "")] : spec.tableColumns
        let gap = 6 * s
        let fixed = columns.reduce(Float(0)) { $0 + $1.width }
        let flexible = columns.filter { $0.width <= 0 }.count
        let left = max(rect.width - fixed - gap * Float(columns.count - 1), 0)
        var x = rect.x
        return columns.map { column in
            let width = column.width > 0 ? column.width : flexible > 0 ? left / Float(flexible) : 0
            defer { x += width + gap }
            return (column, x, width)
        }
    }

    /// The text a column shows for `row`.
    static func text(_ row: JSONValue, column: UIBuildColumn) -> String {
        if column.key.isEmpty { return row.text("text").isEmpty ? row.text("name") : row.text("text") }
        if column.key.contains("{") { return UIBuild.fill(column.key, values: row.objectFields ?? [:]) }
        return row.text(column.key)
    }

    override func draw(_ list: UIDrawList, theme: UITheme) {
        // A filter with `{key}` placeholders follows the layout's values.
        if UIBuild.fill(spec.filter, values: values).trimmingCharacters(in: .whitespaces) != filterText {
            refilter()
        }
        scrollOffset = spec.follow && following ? maxOffset : min(max(scrollOffset, 0), maxOffset)
        super.draw(list, theme: theme)
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let content = contentRect
        let rows = items
        let b = body
        let size = max(10, min(rowHeight * 0.58, 15 * s))
        let pad = 6 * s
        if headerHeight > 0 {
            let header = UIRect(x: content.x, y: content.y, width: content.width, height: headerHeight)
            list.fillRect(header, color: UIColor(1, 1, 1, 0.06))
            for frame in columnFrames(header.inset(by: 0)) where !frame.column.title.isEmpty {
                drawText(frame.column.title, in: UIRect(x: frame.x + pad / 2, y: header.y, width: frame.width - pad, height: header.height),
                         size: size * 0.92, color: theme.secondaryTextColor, align: frame.column.align, shadow: false, list: list)
            }
        }
        let first = max(Int(scrollOffset / rowHeight), 0)
        let count = Int((b.height / rowHeight).rounded(.up)) + 1
        let last = min(first + count, visibleIndices.count)
        drawnRows = max(last - first, 0)
        let hovered = context.flatMap { isHovered ? position(at: $0.pointerPosition) : nil }
        list.withClip(b) {
            guard first < last else { return }
            for position in first..<last {
                let index = visibleIndices[position]
                let row = rows[index]
                let rect = UIRect(x: b.x, y: b.y + Float(position) * rowHeight - scrollOffset, width: b.width, height: rowHeight)
                if position % 2 == 1 { list.fillRect(rect, color: UIColor(1, 1, 1, 0.03)) }
                if row.flag("selected") { list.fillRect(rect, color: theme.accent.withAlpha(0.28), radii: UICornerRadii(3 * s)) }
                if hovered == position { list.fillRect(rect, color: UIColor(1, 1, 1, 0.08), radii: UICornerRadii(3 * s)) }
                let rowColor = theme.uiBuildColor(row.text("color"))
                for frame in columnFrames(rect) {
                    if frame.column.key == "icon" {
                        let edge = min(frame.width, rect.height) - 4 * s
                        drawIcon(row, in: UIRect(x: frame.x + 2 * s, y: rect.y + (rect.height - edge) / 2, width: edge, height: edge), list: list)
                        continue
                    }
                    var color = rowColor ?? UIColor(0.92, 0.92, 0.94)
                    if rowColor == nil, ["name", "label", "title", ""].contains(frame.column.key), !row.text("quality").isEmpty,
                       let q = UIBuild.hexColor(UIBuildHUD.qualityColor(row.text("quality"))) {
                        color = UIColor(q.x, q.y, q.z, 1)
                    }
                    // Over the game (no background) text gets a shadow, like HUD labels.
                    drawText(Self.text(row, column: frame.column), in: UIRect(x: frame.x + pad / 2, y: rect.y, width: frame.width - pad, height: rect.height),
                             size: size, color: color, align: frame.column.align, shadow: spec.background.isEmpty, list: list)
                }
            }
        }
        // Scrollbar.
        if maxOffset > 0 {
            let total = Float(visibleIndices.count) * rowHeight
            let thumbHeight = max(b.height * b.height / total, 16 * s)
            let y = b.y + (b.height - thumbHeight) * scrollOffset / maxOffset
            list.fillRect(UIRect(x: b.maxX - 4 * s, y: y, width: 3 * s, height: thumbHeight), color: UIColor(1, 1, 1, 0.3),
                          radii: UICornerRadii(1.5 * s))
        }
    }
}
