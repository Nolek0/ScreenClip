import Cocoa

/// Screenshots ticked in the History menu. Lives only while the menu is open.
final class HistorySelection {
    /// Rows shown in the menu, newest first.
    var shown: [URL] = []
    private(set) var selected: Set<URL> = []
    private let rows = NSHashTable<ShotMenuView>.weakObjects()
    weak var bar: SelectionBarView?

    var isActive: Bool { !selected.isEmpty }
    /// Selected screenshots, oldest first (the order they'll be pasted in).
    var ordered: [URL] { shown.filter(selected.contains).reversed() }

    func register(_ row: ShotMenuView) { rows.add(row) }
    func contains(_ url: URL) -> Bool { selected.contains(url) }

    func toggle(_ url: URL) {
        if selected.contains(url) { selected.remove(url) } else { selected.insert(url) }
        changed()
    }
    func selectAll() { selected = Set(shown); changed() }
    func clear() { selected = []; changed() }

    private func changed() {
        for r in rows.allObjects { r.refreshSelection() }
        bar?.refresh()
    }
}

/// Bar at the top of the History menu: "3 selected" + Copy / Delete, or a hint when nothing is selected.
/// It updates in place: the menu itself is never rebuilt while it's open.
final class SelectionBarView: NSView {
    private let selection: HistorySelection
    private let onCopy: ([URL]) -> Void
    private let onDelete: ([URL]) -> Void
    private var hoverButton: Int?

    private struct Button { let title: String; let symbol: String?; let red: Bool; let rect: NSRect; let run: () -> Void }
    private var buttons: [Button] = []

    init(selection: HistorySelection, onCopy: @escaping ([URL]) -> Void, onDelete: @escaping ([URL]) -> Void) {
        self.selection = selection
        self.onCopy = onCopy
        self.onDelete = onDelete
        super.init(frame: NSRect(x: 0, y: 0, width: ShotMenuView.width, height: 36))
        addTrackingArea(NSTrackingArea(rect: .zero, options: [.mouseEnteredAndExited, .mouseMoved, .activeAlways, .inVisibleRect], owner: self))
        selection.bar = self
        refresh()
    }
    required init?(coder: NSCoder) { fatalError() }

    private var label: String {
        selection.isActive ? Lf("%d selected", selection.selected.count) : ""
    }

    func refresh() {
        // Lay the buttons out from the right edge.
        let font = NSFont.systemFont(ofSize: 12, weight: .semibold)
        var specs: [(String, String?, Bool, () -> Void)] = []
        if selection.isActive {
            specs = [
                (L("Copy"), "doc.on.doc", false, { [weak self] in self?.finish { $0.onCopy($0.selection.ordered) } }),
                (L("Delete"), "trash", true, { [weak self] in self?.finish { $0.onDelete($0.selection.ordered) } }),
                ("", "xmark", false, { [weak self] in self?.selection.clear() }),
            ]
        } else {
            specs = [(L("Select All"), nil, false, { [weak self] in self?.selection.selectAll() })]
        }
        var x = bounds.maxX - 12
        var list: [Button] = []
        for s in specs.reversed() {
            let textW = s.0.isEmpty ? 0 : (s.0 as NSString).size(withAttributes: [.font: font]).width
            let w = textW + (s.1 == nil ? 0 : 16) + (s.0.isEmpty || s.1 == nil ? 0 : 5) + 18
            x -= w
            list.insert(Button(title: s.0, symbol: s.1, red: s.2, rect: NSRect(x: x, y: 6, width: w, height: 24), run: s.3), at: 0)
            x -= 6
        }
        buttons = list
        hoverButton = nil
        needsDisplay = true
    }

    /// Closes the menu, then runs the action (alerts and the pasteboard need the menu gone).
    private func finish(_ action: @escaping (SelectionBarView) -> Void) {
        enclosingMenuItem?.menu?.supermenu?.cancelTracking()
        enclosingMenuItem?.menu?.cancelTracking()
        DispatchQueue.main.async { action(self) }
    }

    override func draw(_ dirtyRect: NSRect) {
        let labelMaxX = (buttons.first?.rect.minX ?? bounds.maxX) - 8
        let para = NSMutableParagraphStyle(); para.lineBreakMode = .byTruncatingTail
        let attrs: [NSAttributedString.Key: Any] = [
            .font: NSFont.systemFont(ofSize: 12, weight: selection.isActive ? .semibold : .regular),
            .foregroundColor: selection.isActive ? NSColor.labelColor : NSColor.secondaryLabelColor,
            .paragraphStyle: para,
        ]
        (label as NSString).draw(in: NSRect(x: 14, y: 10, width: max(0, labelMaxX - 14), height: 16), withAttributes: attrs)

        for (i, b) in buttons.enumerated() {
            let hot = hoverButton == i
            let fill: NSColor = b.red ? .systemRed : (b.title == L("Copy") ? .controlAccentColor : NSColor.labelColor.withAlphaComponent(0.12))
            (hot ? fill.blended(withFraction: 0.2, of: .black) ?? fill : fill).setFill()
            NSBezierPath(roundedRect: b.rect, xRadius: 7, yRadius: 7).fill()
            let fg: NSColor = (b.red || b.title == L("Copy")) ? .white : .labelColor
            let text = NSMutableAttributedString()
            if let sym = b.symbol, let img = NSImage(systemSymbolName: sym, accessibilityDescription: b.title)?
                .withSymbolConfiguration(.init(pointSize: 11, weight: .semibold).applying(.init(paletteColors: [fg]))) {
                let a = NSTextAttachment(); a.image = img
                text.append(NSAttributedString(attachment: a))
                if !b.title.isEmpty { text.append(NSAttributedString(string: " ")) }
            }
            text.append(NSAttributedString(string: b.title))
            text.addAttributes([.font: NSFont.systemFont(ofSize: 12, weight: .semibold), .foregroundColor: fg],
                               range: NSRange(location: 0, length: text.length))
            let s = text.size()
            text.draw(at: NSPoint(x: b.rect.midX - s.width / 2, y: b.rect.midY - s.height / 2))
        }
    }

    private func button(at e: NSEvent) -> Int? {
        let p = convert(e.locationInWindow, from: nil)
        return buttons.indices.first { buttons[$0].rect.insetBy(dx: -2, dy: -4).contains(p) }
    }
    override func mouseMoved(with e: NSEvent) {
        let h = button(at: e)
        if h != hoverButton { hoverButton = h; needsDisplay = true }
    }
    override func mouseExited(with e: NSEvent) { hoverButton = nil; needsDisplay = true }
    override func mouseDown(with e: NSEvent) {}
    override func mouseUp(with e: NSEvent) {
        if let i = button(at: e) { buttons[i].run() }
    }
}

/// Round tick drawn in the corner of a preview.
final class SelectCircle: NSView {
    var isSelected = false { didSet { needsDisplay = true } }
    override func hitTest(_ point: NSPoint) -> NSView? { nil }
    override func draw(_ dirtyRect: NSRect) {
        let r = bounds.insetBy(dx: 1.5, dy: 1.5)
        let path = NSBezierPath(ovalIn: r)
        if isSelected {
            NSColor.controlAccentColor.setFill(); path.fill()
            NSColor.white.setStroke(); path.lineWidth = 1.5; path.stroke()
            let cfg = NSImage.SymbolConfiguration(pointSize: 11, weight: .bold).applying(.init(paletteColors: [.white]))
            if let img = NSImage(systemSymbolName: "checkmark", accessibilityDescription: nil)?.withSymbolConfiguration(cfg) {
                let s = img.size
                img.draw(in: NSRect(x: r.midX - s.width / 2, y: r.midY - s.height / 2, width: s.width, height: s.height))
            }
        } else {
            NSColor.black.withAlphaComponent(0.35).setFill(); path.fill()
            NSColor.white.setStroke(); path.lineWidth = 1.5; path.stroke()
        }
    }
}
