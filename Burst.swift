import Cocoa
import ImageIO

/// Burst mode: screenshots taken close together are grouped, and one ⌘V pastes them all.
final class Burst {
    static let shared = Burst()

    static var enabled: Bool { UserDefaults.standard.object(forKey: "burstEnabled") as? Bool ?? true }
    /// Seconds allowed between two screenshots of the same burst.
    static var window: TimeInterval {
        let v = UserDefaults.standard.integer(forKey: "burstWindow")
        return TimeInterval(v > 0 ? v : 8)
    }
    static var combineIntoGrid: Bool { UserDefaults.standard.bool(forKey: "burstGrid") }

    /// History copies of the screenshots in the current burst, oldest first.
    private(set) var shots: [URL] = []
    private var last: Date?

    /// Adds a screenshot and returns the whole group it belongs to.
    func add(_ url: URL) -> [URL] {
        let now = Date()
        if Self.enabled, let last, now.timeIntervalSince(last) <= Self.window, !shots.isEmpty {
            shots.append(url)
        } else {
            shots = [url]
        }
        last = now
        return shots
    }

    var isActive: Bool {
        guard shots.count > 1, let last else { return false }
        return Date().timeIntervalSince(last) <= Self.window
    }

    // MARK: Clipboard

    /// Several screenshots: one pasteboard item per file (like ⌘C on files in Finder), each also carrying
    /// its PNG so apps that only take images still get one.
    static func writeFiles(_ urls: [URL]) -> Bool {
        autoreleasepool {
            let items: [NSPasteboardItem] = urls.map { url in
                let item = NSPasteboardItem()
                item.setString(url.absoluteString, forType: .fileURL)
                if let png = ClipboardImage.pngData(from: url) { item.setData(png, forType: .png) }
                return item
            }
            let pb = NSPasteboard.general
            pb.clearContents()
            return pb.writeObjects(items)
        }
    }

    // MARK: Grid

    /// Lays the screenshots out side by side in one PNG.
    static func gridPNG(_ urls: [URL]) -> Data? {
        autoreleasepool {
            let images: [CGImage] = urls.compactMap { url in
                guard let src = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
                // Downscale big screenshots while loading: the grid never needs more than 1600 px per cell.
                return CGImageSourceCreateThumbnailAtIndex(src, 0, [
                    kCGImageSourceCreateThumbnailFromImageAlways: true,
                    kCGImageSourceThumbnailMaxPixelSize: 1600,
                    kCGImageSourceCreateThumbnailWithTransform: true,
                ] as CFDictionary)
            }
            guard !images.isEmpty else { return nil }

            let cols = Int(ceil(sqrt(Double(images.count))))
            let rows = Int(ceil(Double(images.count) / Double(cols)))
            let cellW = CGFloat(images.map(\.width).max() ?? 1)
            let cellH = CGFloat(images.map(\.height).max() ?? 1)
            let gap: CGFloat = 24
            var width = CGFloat(cols) * cellW + CGFloat(cols + 1) * gap
            var height = CGFloat(rows) * cellH + CGFloat(rows + 1) * gap
            // Keep the final image reasonable (max 4096 px wide).
            let scale = min(1, 4096 / width)
            width *= scale; height *= scale

            guard let ctx = CGContext(data: nil, width: Int(width), height: Int(height), bitsPerComponent: 8,
                                      bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
            ctx.setFillColor(CGColor(gray: 1, alpha: 1))
            ctx.fill(CGRect(x: 0, y: 0, width: width, height: height))
            ctx.interpolationQuality = .high

            for (i, img) in images.enumerated() {
                let col = i % cols, row = i / cols
                let cell = CGRect(x: (gap + CGFloat(col) * (cellW + gap)) * scale,
                                  y: height - (gap + CGFloat(row + 1) * cellH + CGFloat(row) * gap) * scale,
                                  width: cellW * scale, height: cellH * scale)
                // Fit the screenshot in its cell, centred.
                let r = min(cell.width / CGFloat(img.width), cell.height / CGFloat(img.height))
                let w = CGFloat(img.width) * r, h = CGFloat(img.height) * r
                ctx.draw(img, in: CGRect(x: cell.midX - w / 2, y: cell.midY - h / 2, width: w, height: h))
            }
            guard let out = ctx.makeImage() else { return nil }
            return NSBitmapImageRep(cgImage: out).representation(using: .png, properties: [:])
        }
    }
}
