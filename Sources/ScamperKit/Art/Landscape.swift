import AppKit

enum Landscape {
    static let width = 180
    static let height = 76

    static func draw() -> NSImage {
        let size = NSSize(width: width, height: height)
        return NSImage(size: size, flipped: true) { _ in
            func paint(_ colour: Int, _ x: Int, _ y: Int, _ w: Int, _ h: Int) {
                NSColor(rgb: colour).setFill()
                NSRect(x: x, y: y, width: w, height: h).fill()
            }
            let sky = [0x201c46, 0x30285f, 0x44367c, 0x604398, 0x8653a4,
                       0xb467ab, 0xef84a0, 0xffa387, 0xffca89]
            for y in 0..<56 {
                let level = Double(y) / 7
                let start = NSColor(rgb: sky[Int(level)])
                start.blended(withFraction: level.truncatingRemainder(dividingBy: 1),
                              of: NSColor(rgb: sky[Int(level) + 1]))?.setFill()
                NSRect(x: 0, y: y, width: width, height: 1).fill()
            }
            for i in 1...48 {
                let x = (i * 71) % width
                let y = (i * i * 3 + i * 17) % 31
                paint(i % 3 == 0 ? 0xffe2bf : 0x9884cc, x, y, 1, 1)
            }
            for (x, y) in [(69, 18), (110, 9), (165, 28), (33, 25)] {
                paint(0xffebcd, x, y - 1, 1, 3)
                paint(0xffebcd, x - 1, y, 3, 1)
            }
            for dy in -10...10 {
                let span = Int(sqrt(Double(110 - dy * dy)))
                paint(dy > 4 ? 0xffdd95 : 0xffefb9, 124 - span, 37 + dy, 2 * span + 1, 1)
            }
            for (x, y, w) in [(15, 33, 19), (0, 35, 42), (47, 37, 8), (98, 40, 23),
                              (131, 32, 15), (139, 31, 22), (150, 29, 14), (65, 45, 31)] {
                paint(0xffaba9, x, y, w, 1)
            }
            ridge([39, 44, 36, 48, 42, 51, 46, 50, 43, 48, 36, 42, 34], colour: 0x94518d, paint)
            ridge([44, 37, 45, 49, 46, 53, 57, 52, 55, 50, 47, 41, 48], colour: 0x553970, paint)
            ridge([42, 49, 47, 54, 57, 60, 58, 61, 55, 58, 51, 49, 44], colour: 0x36285b, paint)
            for x in stride(from: 0, to: width, by: 3) {
                let distance = abs(x - 90)
                let h = 3 + (x * 17 % 10) + distance * distance / 700
                pine(x: x, base: 64, height: h, colour: 0x241e46, paint)
            }
            for (x, h) in [(2, 32), (14, 22), (27, 15), (35, 17), (51, 11),
                           (138, 13), (152, 17), (165, 28), (174, 22), (180, 31)] {
                pine(x: x, base: 65, height: h, colour: 0x16152f, paint)
            }
            paint(0x16152f, 0, 63, width, 13)
            paint(0xf29499, 0, 64, width, 1)
            paint(0x824f82, 0, 65, width, 2)
            paint(0x473562, 0, 67, width, 2)
            for x in stride(from: 0, to: width, by: 2) {
                paint(0x473562, x, 69, 2, x * 73 % 5)
                paint(0x2c2449, x, 70 + x * 41 % 5, 2, 1)
            }
            return true
        }
    }

    typealias Paint = (Int, Int, Int, Int, Int) -> Void

    private static func ridge(_ points: [Int], colour: Int, _ paint: Paint) {
        for x in 0..<width {
            let index = x / 15
            let y = points[index] + (points[index + 1] - points[index]) * (x % 15) / 15
            paint(colour, x, y, 1, 65 - y)
        }
    }

    private static func pine(x: Int, base: Int, height: Int, colour: Int, _ paint: Paint) {
        for row in 0..<height {
            let span = max(0, row / 4 - (row % 5 == 0 ? 2 : 0))
            paint(colour, x - span, base - height + row, 2 * span + 1, 1)
        }
    }
}
