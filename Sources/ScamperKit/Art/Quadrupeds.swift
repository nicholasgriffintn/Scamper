extension PixelGrid {
    private static let strides = [
        [[-1, -2, -3, -4], [0, 1, 2], [0, -1, -2], [1, 2, 3, 4]],
        [[-1, -2, -3, -3], [1, 2, 2], [0, 0, 1], [1, 2, 2, 3, 4]],
        [[0, 0, 1, 2], [1, 2, 3], [0, -1, -2, -1], [1, 1, 1, 2]],
        [[1, 2, 3, 4], [0, 0, 1], [-1, -2, -3, -4], [0, -1, -2]],
        [[1, 2, 3], [0, -1, -1, 0, 1], [0, 1, 2], [-1, -2, -3, -3]],
        [[0, 0, 1, 2], [-1, -2, -3], [1, 2, 3], [0, -1, -2, -1]]
    ]

    mutating func stride(frame: Int, bounce: Int, paw: String) {
        for (leg, origin) in [10, 11, 16, 17].enumerated() {
            let steps = Self.strides[frame][leg]
            for (step, offset) in steps.enumerated() {
                let colour = leg == 1 || leg == 2 ? "ss" : "oo"
                stamp([step == steps.count - 1 ? paw : colour],
                      x: origin + offset, y: 10 + bounce + step)
            }
        }
        stamp(["..oooooooo.", ".oooooooooo", "oooooooooow", "oooooowwwww", ".oossswww.."],
              x: 8, y: 6 + bounce)
    }

    mutating func fox(_ look: RunnerLook, _ y: Int, _ tail: Int) {
        stamp(["ww.......", "wwwooo...", ".wwooooo.", "..woooooo", "...oooooo", ".....ssoo"],
              x: 0, y: 3 + tail)
        stamp(["k.....k..", "ko...ko..", "kookkooo.", "kooooooo.", ".ooooeoo.", ".woooewwk",
               "..wwwwww.", "...www..."], x: 16, y: 1 + y)
        if look == .glacier {
            stamp(["..a...a", "..aa.aa", "a.aaaaa", "sasaass", ".sssss."], x: 7, y: 3 + y)
            stamp([".a.a", "aaaaa", ".ss."], x: 1, y: 2 + tail)
            stamp(["ssso", ".as."], x: 18, y: 3 + y)
        } else if look == .kitsune {
            stamp(["aa", "aooo", ".oooo", "...ooo", ".....oo"], x: 3, y: tail)
            stamp([".....oo", "..ooooo", "aaooo", "aa"], x: 2, y: 7 + tail)
            stamp(["aa", "aa"], x: 0, y: 3 + tail)
            stamp(["a....a", ".a..a", "..a..", "aa..."], x: 17, y: 2 + y)
            stamp(["aa.", ".aa", ".aa"], x: 14, y: 6 + y)
        }
    }

    mutating func cat(_ look: RunnerLook, _ y: Int, _ tail: Int) {
        stamp([".oo", "oo", "o", "oo", ".ooooo", "...oooooo"], x: 0, y: 3 + tail)
        stamp(["o.....o", "oo...oo", "owooowo", "ooooooo", "ooeoooeo", "oowoowwo", ".owwwww", "..www"],
              x: 16, y: 1 + y)
        if look == .calico {
            stamp(["dd..aa", "dddaaa", ".d.aa"], x: 10, y: 6 + y)
            stamp(["a.....d", "aa...dd", "aaa.ddd", "aa...dd"], x: 16, y: 1 + y)
            stamp([".ddd", "dd..d", "a..dd", "aa"], x: 0, y: 3 + tail)
        } else if look == .ninja {
            stamp(["aa......", ".aaaa...", "...aaaaa", ".....aaa"], x: 9, y: 1 + tail)
            stamp(["aaaaaaa", "swwwwwwo", "swewwweo", "soooooos", ".ssoooo", "..sss"], x: 16, y: 3 + y)
            stamp(["aa", ".aa", "..a"], x: 14, y: 7 + y)
        }
    }

    mutating func rabbit(_ look: RunnerLook, _ y: Int, _ tail: Int) {
        stamp([".ww.", "wwww", "wwww", ".ww."], x: 5, y: 6 + tail)
        stamp(["oo..oo", ".oo..oo", ".owo.owo", "..oo.ooo", "..oooooo", "..ooooeo",
               "..ooooeoo", "..oowwwww", "...owwww"], x: 16, y: y)
        if look == .sprout {
            stamp(["aa..aa", "aaa.aa", ".aaaa", "...s", "...s"], x: 9, y: 2 + y)
            stamp(["a.a.a", ".aaa."], x: 11, y: 7 + y)
            stamp(["pp"], x: 20, y: 6 + y)
        } else if look == .moon {
            stamp([".aa", "aa", "aa..a", ".aaa"], x: 10, y: 5 + y)
            stamp([".a.", "aaa", ".a."], x: 2, y: 4 + tail)
            stamp(["aa..aa", ".aa..aa"], x: 16, y: y)
        }
    }

    mutating func corgi(_ look: RunnerLook, _ y: Int, _ tail: Int) {
        stamp([".ww", "wwoo", ".oooo", "..ooo"], x: 4, y: 5 + tail)
        stamp([".ooooooooooo", "oooooooooooo", "ooooooooooow", "oooooooowwww", ".oowwwwwwww."],
              x: 7, y: 7 + y)
        stamp(["oo....oo", "opo..opo", "opooowoo", "oooowwoo", "ooeowweo", "ooewwweowk",
               ".wwwwwwww", "..wwkwwo", "..awwwa"], x: 16, y: 1 + y)
        if look == .merle {
            stamp(["dd.oo.ss", "ddd..sss", "ssa..ddd", ".aa..dd."], x: 8, y: 6 + y)
            stamp(["dd...add", "daa..aad"], x: 16, y: 3 + y)
            stamp([".aa", "aaa", "..a"], x: 14, y: 4 + y)
            stamp([".o.o", "oooo"], x: 19, y: y)
        } else if look == .hero {
            stamp(["aaaa..........", "..aaaaaaaa....", ".aaaaaaaaaaaaa", ".......aaaaaaa"],
             x: 2, y: 3 + tail)
            stamp([".aa", ".aa", "..a"], x: 15, y: 7 + y)
            stamp(["aaaaaaao", "aaeaawea"], x: 16, y: 4 + y)
        }
    }
}
