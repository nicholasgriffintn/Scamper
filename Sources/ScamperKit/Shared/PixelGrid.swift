struct PixelGrid {
    let width: Int
    let height: Int
    let palette: [Character: Int]
    private(set) var pixels: [Int: Character] = [:]

    init(width: Int, height: Int, palette: [Character: Int]) {
        self.width = width
        self.height = height
        self.palette = palette
    }

    mutating func stamp(_ rows: [String], x: Int, y: Int) {
        for (row, line) in rows.enumerated() where (0..<height).contains(y + row) {
            for (column, mark) in line.enumerated() where mark != "." && (0..<width).contains(x + column) {
                pixels[(y + row) * width + x + column] = mark
            }
        }
    }
}
