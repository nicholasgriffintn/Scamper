import AppKit

enum PixelImage {
    static func render(width: Int, height: Int, pixels: [Int: Int], template: Bool) -> NSImage {
        let scale = template ? 2 : 6
        let image = NSImage(size: NSSize(width: width, height: height))
        guard let rep = NSBitmapImageRep(
            bitmapDataPlanes: nil, pixelsWide: width * scale, pixelsHigh: height * scale,
            bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
            colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
        ) else { return image }

        for (index, colour) in pixels where (0..<(width * height)).contains(index) {
            let rgb = template ? 0 : colour
            var rgba = [(rgb >> 16) & 255, (rgb >> 8) & 255, rgb & 255, 255]
            let x = index % width * scale
            let y = index / width * scale
            for row in y..<(y + scale) {
                for column in x..<(x + scale) {
                    rep.setPixel(&rgba, atX: column, y: row)
                }
            }
        }
        rep.size = image.size
        image.addRepresentation(rep)
        image.isTemplate = template
        return image
    }
}
