extension PixelGrid {
    init(body: Int, shade: Int, accent: Int) {
        self.init(width: 26, height: 16, palette: [
            "o": body, "s": shade, "a": accent, "k": 0x19132c, "e": 0x19132c,
            "w": 0xfff7e6, "g": 0xffad31, "p": 0xff7993, "v": accent, "d": 0x624255
        ])
    }

    func colours(template: Bool) -> [Int: Int] {
        pixels.compactMapValues { mark in
            if template && (mark == "e" || mark == "v") { return nil }
            return palette[mark]
        }
    }
}

extension RunnerLook {
    func sprite(frame: Int) -> PixelGrid {
        let design = self.design
        var grid = PixelGrid(body: design.body, shade: design.shade, accent: design.accent)
        let bounce = [0, 1, 2, 2, 1, 0][frame]
        let tail = [0, 1, 1, 2, 2, 1][frame]
        switch design.runner {
        case .fox:
            grid.stride(frame: frame, bounce: bounce, paw: "kk")
            grid.fox(self, bounce, tail)
        case .cat:
            grid.stride(frame: frame, bounce: bounce, paw: "ww")
            grid.cat(self, bounce, tail)
        case .rabbit:
            grid.stride(frame: frame, bounce: bounce, paw: "ww")
            grid.rabbit(self, bounce, tail)
        case .corgi:
            grid.stride(frame: frame, bounce: bounce, paw: "ww")
            grid.corgi(self, bounce, tail)
        case .dragon: grid.dragon(self, frame: frame)
        case .penguin: grid.penguin(self, frame: frame)
        case .ghost: grid.ghost(self, frame: frame)
        case .robot: grid.robot(self, frame: frame)
        }
        return grid
    }
}
