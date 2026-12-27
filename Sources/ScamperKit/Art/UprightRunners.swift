extension PixelGrid {
    mutating func penguin(_ look: RunnerLook, frame: Int) {
        let y = [0, 1, 0, 0, 1, 0][frame]
        let swing = [0, 1, 3, 5, 4, 2][frame]
        stamp(["gg", "gggg"], x: 9 + swing, y: 13 + y)
        stamp(["gg", "gggg"], x: 17 - swing, y: 13 + y)
        stamp([".......oooooo", ".....ooooooooo", "....oooowwwwoo", "....ooowweewwo",
               "....ooowweewwggg", "...oooowwwwwwgg", "..oooowwwwwww", ".ooooowwwwwww",
               "oooooowwwwww", "...soowwwwww", "....ssowwww"], x: 8, y: 3 + y)
        let arms = [
            ["oo", "oooo", ".oooooo", "...sooo"], ["...oooo", "ooooooo", "sssoo"],
            ["....oo", "..oooo", "ooooo", "sso"]
        ]
        stamp(arms[frame % 3], x: 7, y: [6, 8, 9][frame % 3])
        if look == .explorer {
            stamp(["..ww", "..waaaa", ".aaaaaaa", "aaaaaaaaaa", "wwwwwwwwww"], x: 13, y: y)
            stamp(["aaaaaaa.....", "...aaaaaaaaaaaa", "........aaaaaa"], x: 7, y: 8 + y)
        } else if look == .royal {
            stamp(["a..a..a", "aa.aa.a", "aaaaaaa", "aapaapa"], x: 14, y: y)
            stamp(["aa..aa", ".aaaa.", "aa..aa"], x: 15, y: 9 + y)
        } else {
            stamp(["aa"], x: 14, y: 7 + y)
        }
    }

    mutating func robot(_ look: RunnerLook, frame: Int) {
        let y = [0, 1, 2, 2, 1, 0][frame]
        let plume = [1, 3, 5, 4, 2, 0][frame]
        stamp(["..ssssss", ".ooooooos", "soowaaaoo", "sooooooos", "..ssssss"], x: 8, y: 8 + y)
        stamp(["..oooooooooo", ".owwwwooooooo", "ooooookkkkkkk", "ossookkvvkkvvk",
               "ossookkvvkkvvk", ".ooookkkkkkkk", "..ssoooooooo", "....ssssss"], x: 11, y: 2 + y)
        stamp(["oo", "oo"], x: 17, y: 10 + y)
        stamp(["soo", "soo"], x: 18 + (frame % 3), y: 11 + y)
        switch look {
        case .rocket:
            stamp(["..soo", ".soooo", "swoooo", "swoooo", ".soooo", "..soo"], x: 6, y: 6 + y)
            stamp(["...aaa", "aawwww", "..aaaa"], x: plume / 2, y: 7 + y)
            stamp(["aaa", ".aaaa", "..aaaa"], x: 10, y: 1 + y)
        case .radio:
            stamp(["aa....aa", ".s....s", "..s..s"], x: 14, y: y)
            stamp([".ooo", "ossa", "ossa", ".ooo"], x: 9, y: 4 + y)
            stamp([".a.aaa", "aa.aaa"], x: 2 + plume / 3, y: 9 + y)
        default:
            stamp(["aa", ".s", ".s"], x: 16, y: y)
            stamp(["...aaa", "aawwww", "...aaa"], x: 3 + plume / 4, y: 9 + y)
            stamp(["..ww", ".ww", "www", ".w"], x: 11, y: 8 + y)
        }
    }
}
