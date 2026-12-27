import AppKit

enum Runner: String, CaseIterable {
    case fox = "Fox"
    case cat = "Cat"
    case rabbit = "Rabbit"

    private var head: [String] {
        switch self {
        case .fox:
            [
                "k.....k..",
                "ko...ko..",
                "kookkooo.",
                "kooooooo.",
                ".ooookoo.",
                ".woookwwk",
                "..wwwwww.",
                "...www..."
            ]
        case .cat:
            [
                "o.....o..",
                "oo...oo..",
                "owooowo..",
                "ooooooo..",
                "ookoook..",
                "oowoowwo.",
                ".owwwww..",
                "..www...."
            ]
        case .rabbit:
            [
                "oo..oo...",
                ".oo..oo..",
                ".owo.owo.",
                "..oo.ooo.",
                "..oooooo.",
                "..ooooko.",
                "..ooookoo",
                "..oowwwww",
                "...owwww."
            ]
        }
    }

    private var tail: [String] {
        switch self {
        case .fox: ["ww.......", "wwwooo...", ".wwooooo.", "..woooooo", "...oooooo", ".....ssoo"]
        case .cat: [".oo......", "oo.......", "o........", "oo.......", ".ooooo...", "...oooooo"]
        case .rabbit: ["......ww.", ".....wwww", ".....wwww", "......ww."]
        }
    }

    private var fur: Int {
        switch self {
        case .fox: 0xff721d
        case .cat: 0x969aff
        case .rabbit: 0xffddd9
        }
    }

    static let strides = [
        [[-1, -2, -3, -4], [0, 1, 2], [0, -1, -2], [1, 2, 3, 4]],
        [[-1, -2, -3, -3], [1, 2, 2], [0, 0, 1], [1, 2, 2, 3, 4]],
        [[0, 0, 1, 2], [1, 2, 3], [0, -1, -2, -1], [1, 1, 1, 2]],
        [[1, 2, 3, 4], [0, 0, 1], [-1, -2, -3, -4], [0, -1, -2]],
        [[1, 2, 3], [0, -1, -1, 0, 1], [0, 1, 2], [-1, -2, -3, -3]],
        [[0, 0, 1, 2], [-1, -2, -3], [1, 2, 3], [0, -1, -2, -1]]
    ]

    func image(frame: Int, template: Bool = false) -> NSImage {
        let y = [0, 1, 2, 2, 1, 0][frame]
        let legs = Self.strides[frame]
        var pixels = [Int: Character]()
        func stamp(_ rows: [String], x: Int, y: Int) {
            for (row, line) in rows.enumerated() {
                for (column, mark) in line.enumerated() where mark != "." {
                    pixels[(y + row) * 26 + x + column] = mark
                }
            }
        }
        for (leg, origin) in [10, 11, 16, 17].enumerated() {
            for (step, offset) in legs[leg].enumerated() {
                let shade = leg == 1 || leg == 2 ? "ss" : "oo"
                stamp([step == legs[leg].count - 1 && self == .fox ? "kk" : shade],
                      x: origin + offset, y: 10 + y + step)
            }
        }
        stamp(tail, x: 0, y: (self == .rabbit ? 6 : 3) + [0, 1, 1, 2, 2, 1][frame])
        stamp(["..oooooooo.", ".oooooooooo", "oooooooooow", "oooooowwwww", ".oossswww.."], x: 8, y: 6 + y)
        stamp(head, x: 16, y: 9 - head.count + y)
        let palette: [Character: Int] = [
            "k": 0x19132c, "w": 0xfff7dc, "o": fur, "s": (fur >> 1) & 0x7f7f7f
        ]
        let colours = pixels.compactMapValues { palette[$0] }
        let visible = colours.filter { index, _ in
            let isEye = pixels[index] == "k" && (18...23).contains(index % 26)
                && (5...7).contains(index / 26 - y)
            return !template || !isEye
        }
        return PixelImage.render(width: 26, height: 16, pixels: visible, template: template)
    }
}
