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

/// The keybind list of the settings screen (`keybindList`, ACRO_NEEDS 29). Its bound value is a
/// list of rows: `{header}` section titles, `{category, name, selected}` category rows, or
/// `{id, name, slot1, slot2, slot1Conflict, slot2Conflict, listening: 1 | 2}` action rows (`id`: the action)
/// with their two bindings (the keyboard pair or the gamepad pair). It takes focus: Up / Down
/// (or the D-pad) move between rows, Left / Right between the two binding columns, Enter (A)
/// rebinds, Delete / Backspace unbinds, Ctrl+Page Up / Down (the shoulders) switch tabs.
/// Clicking a binding rebinds it, right-clicking unbinds it.
///
/// Events (the widget's `event`, an object value): `use` {category…} for a category row,
/// `bind` / `clear` {id, column: 1 | 2, …the row's fields} for a binding, `tab` {direction}.
/// While the value `keybinds.capturing` is truthy (a rebind waits for input) it swallows keys
/// and clicks, so the key being bound doesn't also move the focus.
@MainActor
final class HUDKeybindList: HUDWidget {
    /// The focused row (an index into the rows; never a header) and binding column (1 or 2).
    private(set) var focusRow = -1
    private(set) var focusColumn = 1
    private(set) var scrollOffset: Float = 0
    private var pressed: (row: Int, column: Int, button: MouseButton)?

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
        clipsContent = true
    }

    override var acceptsFocus: Bool { true }
    /// The focused row / cell draws its own outline.
    override var showsFocusRing: Bool { false }
    override var accessibilityRole: UIAccessibilityRole { .list }

    var rowHeight: Float { spec.cellSize > 0 ? spec.cellSize : 28 * s }
    private var hasHeader: Bool { spec.tableColumns.contains { !$0.title.isEmpty } }
    private var headerHeight: Float { hasHeader ? rowHeight : 0 }
    private var body: UIRect {
        let c = contentRect
        return UIRect(x: c.x, y: c.y + headerHeight, width: c.width, height: max(c.height - headerHeight, 0))
    }
    private var maxOffset: Float { max(Float(items.count) * rowHeight - body.height, 0) }
    private var capturing: Bool { UIBuild.truthy(UIBuild.lookup("keybinds.capturing", in: values)) }

    override func measureContent(width: Float?) -> Vec2 { Vec2(width ?? 420 * s, rowHeight * 12 + headerHeight) }

    /// Whether row `index` is a binding row (else a category row or a header).
    private func isAction(_ index: Int) -> Bool { items.indices.contains(index) && !items[index].text("id").isEmpty }
    private func isSelectable(_ index: Int) -> Bool { items.indices.contains(index) && items[index]["header"] == nil }

    /// The action of the focused row ("" for none or a category row).
    var focusedAction: String { items.indices.contains(focusRow) ? items[focusRow].text("id") : "" }

    override func dataChanged(from old: JSONValue?) {
        // Keep the focus on the same action / category when the rows change (search, tab).
        let previous = old?.arrayItems.flatMap { rows in rows.indices.contains(focusRow) ? rows[focusRow] : nil }
        if let previous {
            let key = previous.text("id").isEmpty ? "category" : "id"
            if let same = items.firstIndex(where: { $0.text(key) == previous.text(key) && !previous.text(key).isEmpty }) {
                focusRow = same
            }
        }
        if !isSelectable(focusRow) { focusRow = items.indices.first(where: isSelectable) ?? -1 }
        if focusRow < 0, let selected = items.firstIndex(where: { $0.flag("selected") }) { focusRow = selected }
        scrollOffset = min(scrollOffset, maxOffset)
        setNeedsDisplay()
    }

    /// Column frames of a row: the name, then the two bindings (`tableColumns` 1 and 2's widths, default 150).
    private func columns(_ rect: UIRect) -> [UIRect] {
        let gap = 8 * s
        let w1 = spec.tableColumns.count > 1 && spec.tableColumns[1].width > 0 ? spec.tableColumns[1].width : 150 * s
        let w2 = spec.tableColumns.count > 2 && spec.tableColumns[2].width > 0 ? spec.tableColumns[2].width : 150 * s
        // Room on the right for the scrollbar.
        let nameWidth = max(rect.width - w1 - w2 - 2 * gap - 8 * s, 40 * s)
        return [UIRect(x: rect.x, y: rect.y, width: nameWidth, height: rect.height),
                UIRect(x: rect.x + nameWidth + gap, y: rect.y, width: w1, height: rect.height),
                UIRect(x: rect.x + nameWidth + gap + w1 + gap, y: rect.y, width: w2, height: rect.height)]
    }

    private func rowRect(_ index: Int) -> UIRect {
        UIRect(x: body.x, y: body.y + Float(index) * rowHeight - scrollOffset, width: body.width, height: rowHeight)
    }

    private func hit(_ point: Vec2) -> (row: Int, column: Int)? {
        let b = body
        guard b.contains(point) else { return nil }
        let row = Int((point.y - b.y + scrollOffset) / rowHeight)
        guard isSelectable(row) else { return nil }
        guard isAction(row) else { return (row, 0) }
        let frames = columns(rowRect(row))
        if frames[2].contains(point) { return (row, 2) }
        if frames[1].contains(point) { return (row, 1) }
        return (row, 0)
    }

    /// Scrolls so `row` is in view.
    func scroll(toRow row: Int) {
        let top = Float(row) * rowHeight
        // Show the section header above the first row of a section too.
        let headerAbove = row > 0 && items[row - 1]["header"] != nil ? rowHeight : 0
        if top - headerAbove < scrollOffset { scrollOffset = top - headerAbove }
        if top + rowHeight > scrollOffset + body.height { scrollOffset = top + rowHeight - body.height }
        scrollOffset = min(max(scrollOffset, 0), maxOffset)
        setNeedsDisplay()
    }

    /// Focuses `row` (and `column`), scrolling it into view.
    func focus(row: Int, column: Int? = nil) {
        guard isSelectable(row) else { return }
        focusRow = row
        if let column { focusColumn = min(max(column, 1), 2) }
        scroll(toRow: row)
    }

    private func send(_ action: String, row: Int, column: Int) {
        guard items.indices.contains(row) else { return }
        var extra: [String: JSONValue] = [:]
        if column > 0 { extra["column"] = .int(Int64(column)) }
        send(action, cell: HUDCell(index: row, rect: rowRect(row), data: items[row]), extra: extra)
    }

    /// Activates the focused row: a category is chosen, a binding starts rebinding.
    func activate() {
        guard isSelectable(focusRow) else { return }
        if isAction(focusRow) { send("bind", row: focusRow, column: focusColumn) } else { send(UIBuildHUD.use, row: focusRow, column: 0) }
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        if capturing {
            switch event {
            case .key, .pointerDown, .pointerUp, .pointerDrag, .scroll: return true
            default: return false
            }
        }
        switch event {
        case .pointerDown(let e):
            guard let hit = hit(e.position) else { return false }
            pressed = (hit.row, hit.column, e.button)
            context?.focus(self)
            focusRow = hit.row
            if hit.column > 0 { focusColumn = hit.column }
            setNeedsDisplay()
            return true
        case .pointerDrag:
            return pressed != nil
        case .pointerUp(let e):
            guard let press = pressed else { return false }
            pressed = nil
            guard let hit = hit(e.position), hit.row == press.row, hit.column == press.column else { return true }
            if !isAction(hit.row) {
                send(UIBuildHUD.use, row: hit.row, column: 0)
            } else if hit.column > 0 {
                send(press.button == .right ? "clear" : "bind", row: hit.row, column: hit.column)
            }
            return true
        case .scroll(let delta, _):
            guard maxOffset > 0 else { return false }
            scrollOffset = min(max(scrollOffset - delta.y * (abs(delta.y) < 3 ? rowHeight : 1), 0), maxOffset)
            setNeedsDisplay()
            return true
        case .key(let key):
            return handleKey(key)
        default:
            return false
        }
    }

    private func handleKey(_ key: KeyEvent) -> Bool {
        if key.modifiers.contains(.control), key.key == .pageDown || key.key == .pageUp {
            send("tab", cell: nil, extra: ["direction": .int(key.key == .pageDown ? 1 : -1)])
            return true
        }
        guard key.modifiers.isEmpty || key.modifiers == .shift else { return false }
        switch key.key {
        case .up, .down:
            let step = key.key == .down ? 1 : -1
            var row = focusRow + step
            while items.indices.contains(row), !isSelectable(row) { row += step }
            guard isSelectable(row) else { return false }  // the edge: focus moves on
            focus(row: row)
            return true
        case .pageUp, .pageDown:
            let rows = max(Int(body.height / rowHeight) - 1, 1)
            var row = min(max(focusRow + (key.key == .pageDown ? rows : -rows), 0), items.count - 1)
            while items.indices.contains(row), !isSelectable(row) { row += key.key == .pageDown ? 1 : -1 }
            focus(row: isSelectable(row) ? row : focusRow)
            return true
        case .left, .right:
            guard isAction(focusRow) else { return false }
            let column = focusColumn + (key.key == .right ? 1 : -1)
            guard (1...2).contains(column) else { return false }
            focusColumn = column
            setNeedsDisplay()
            return true
        case .enter, .space:
            guard isSelectable(focusRow) else { return false }
            activate()
            return true
        case .delete, .backspace:
            guard isAction(focusRow) else { return false }
            send("clear", row: focusRow, column: focusColumn)
            return true
        default:
            return false
        }
    }

    // MARK: Drawing

    override func draw(_ list: UIDrawList, theme: UITheme) {
        scrollOffset = min(max(scrollOffset, 0), maxOffset)
        super.draw(list, theme: theme)
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let content = contentRect
        let b = body
        let size = max(10, min(rowHeight * 0.5, 15 * s))
        let pad = 8 * s
        let focused = isFocused
        if hasHeader {
            let header = UIRect(x: content.x, y: content.y, width: content.width, height: headerHeight)
            list.fillRect(header, color: UIColor(1, 1, 1, 0.06), radii: UICornerRadii(4 * s))
            for (k, frame) in columns(header).enumerated() where k < spec.tableColumns.count {
                let title = UIBuild.fill(spec.tableColumns[k].title, values: values)
                drawText(title, in: frame.inset(by: EdgeInsets(top: 0, left: pad, bottom: 0, right: pad)), size: size * 0.92,
                         color: theme.secondaryTextColor, align: k == 0 ? .left : .center, shadow: false, list: list)
            }
        }
        let rows = items
        let first = max(Int(scrollOffset / rowHeight), 0)
        let last = min(first + Int((b.height / rowHeight).rounded(.up)) + 1, rows.count)
        let hovered = context.flatMap { isHovered ? hit($0.pointerPosition) : nil }
        list.withClip(b) {
            guard first < last else { return }
            for index in first..<last {
                let row = rows[index]
                let rect = rowRect(index)
                if let header = row["header"] {
                    drawText(UIBuild.display(header), in: UIRect(x: rect.x + 2 * s, y: rect.y + rect.height * 0.25, width: rect.width, height: rect.height * 0.75),
                             size: size * 0.95, color: theme.accent.mixed(with: .white, 0.35), shadow: false, list: list)
                    list.fillRect(UIRect(x: rect.x, y: rect.maxY - 1, width: rect.width, height: 1), color: UIColor(1, 1, 1, 0.12))
                    continue
                }
                if !isAction(index) {
                    // A category row.
                    let selected = row.flag("selected")
                    let cell = rect.inset(by: EdgeInsets(top: 1, left: 0, bottom: 1, right: 0))
                    if selected { list.fillRect(cell, color: theme.accent.withAlpha(0.35), radii: UICornerRadii(4 * s)) }
                    if hovered?.row == index { list.fillRect(cell, color: UIColor(1, 1, 1, 0.08), radii: UICornerRadii(4 * s)) }
                    if focused, focusRow == index {
                        list.strokeRect(cell, color: theme.accent.mixed(with: .white, 0.3), width: 2 * s, radii: UICornerRadii(4 * s))
                    }
                    var name = row.text("name")
                    if let count = row.number("conflicts"), count > 0 { name += "  (!)" }
                    drawText(name, in: cell.inset(by: EdgeInsets(top: 0, left: pad, bottom: 0, right: pad)), size: size,
                             color: selected ? .white : UIColor(0.88, 0.89, 0.92), shadow: false, list: list)
                    continue
                }
                if index % 2 == 1 { list.fillRect(rect, color: UIColor(1, 1, 1, 0.025)) }
                let frames = columns(rect)
                drawText(row.text("name"), in: frames[0].inset(by: EdgeInsets(top: 0, left: pad, bottom: 0, right: 4 * s)), size: size,
                         color: UIColor(0.92, 0.92, 0.94), shadow: false, list: list)
                for column in 1...2 {
                    let cell = frames[column].inset(by: EdgeInsets(top: 3 * s, left: 0, bottom: 3 * s, right: 0))
                    let listeningHere = Int(row.number("listening") ?? 0) == column
                    let conflict = row.flag("slot\(column)Conflict")
                    let text = row.text("slot\(column)")
                    let fill: UIColor = listeningHere ? theme.accent.withAlpha(0.85)
                        : conflict ? UIColor(0.55, 0.3, 0.05, 0.55) : UIColor(0, 0, 0, 0.3)
                    list.fillRect(cell, color: fill, radii: UICornerRadii(4 * s))
                    if hovered?.row == index, hovered?.column == column, !listeningHere {
                        list.fillRect(cell, color: UIColor(1, 1, 1, 0.1), radii: UICornerRadii(4 * s))
                    }
                    let isFocusCell = focusRow == index && focusColumn == column
                    if isFocusCell {
                        list.strokeRect(cell, color: focused ? theme.accent.mixed(with: .white, 0.35) : UIColor(1, 1, 1, 0.25),
                                        width: (focused ? 2 : 1) * s, radii: UICornerRadii(4 * s))
                    } else {
                        list.strokeRect(cell, color: conflict ? theme.warningColor.withAlpha(0.8) : UIColor(1, 1, 1, 0.1), width: 1,
                                        radii: UICornerRadii(4 * s))
                    }
                    let shown = listeningHere ? row.text("listenText") : text.isEmpty ? "—" : (conflict ? "! " + text : text)
                    let color: UIColor = listeningHere ? .white : conflict ? theme.warningColor
                        : text.isEmpty ? theme.secondaryTextColor.withAlpha(0.6) : UIColor(0.95, 0.95, 0.97)
                    drawText(shown, in: cell.inset(by: EdgeInsets(top: 0, left: 6 * s, bottom: 0, right: 6 * s)), size: size * 0.95,
                             color: color, align: .center, shadow: false, list: list)
                }
            }
        }
        if maxOffset > 0 {
            let total = Float(rows.count) * rowHeight
            let thumbHeight = max(b.height * b.height / total, 16 * s)
            let y = b.y + (b.height - thumbHeight) * scrollOffset / maxOffset
            list.fillRect(UIRect(x: b.maxX - 3 * s, y: y, width: 3 * s, height: thumbHeight), color: UIColor(1, 1, 1, 0.3),
                          radii: UICornerRadii(1.5 * s))
        }
    }
}
