extension PixelGrid {
    mutating func dragon(_ look: RunnerLook, frame: Int) {
        let y = [2, 2, 1, 0, 0, 1][frame]
        let tail = [0, 1, 2, 2, 1, 0][frame]
        stamp(["a", "ao", ".oo", "..oo", "...oooooo", ".....sssoo"], x: 0, y: 4 + tail)
        stamp(["...a.a.a...", ".ooooooooo", "oooooooowww", ".ooooowwwww", "..ssssswww",
               "..so.....oo", ".ss.....oo"], x: 7, y: 7 + y)
        stamp(["aa....aa", ".aa..aa", "..oooooo", ".oooooooo", ".oooooeoo",
               ".oooooeooe", ".ooooowwww", "oowwwwww"], x: 16, y: 2 + y)
        if look == .magma {
            stamp(["..a..a", ".aga.aa", "aaaagaa", "aoooao"], x: 2, y: 5 + tail)
            stamp([".a.a.a", ".aaaaa"], x: 16, y: 3 + y)
        } else if look == .storm {
            stamp([".aa", "aa", "aaaa", "..a", ".a"], x: 0, y: 3 + tail)
            stamp(["aaaa", ".aaa", "....aa"], x: 14, y: 2 + y)
        }
        let wing = [
            ["ooooo", ".oaaaoo", "..oaaaaoo", "..oasaasoo", "...os.osoo", ".......soo", "........oo"],
            ["ooooooo", ".oaaaaaoo", "..oaasaaao", "..os.ossaao", ".......ssso"],
            ["..oooooo", "ooaaaaaoo", ".osaasaao", "....o.sso"],
            [".....ooo", "...ooooo", ".ooaaaao", "ooaasaao", "oaas.oso", "os...os", "o"],
            ["..oooooo", ".oaaaaoo", "oaasaaso", "os.oso.o", "o...o"],
            ["ooooooo", ".oaaaaaoo", "..oassaaoo", "..os.ossoo", "........oo"]
        ][frame]
        stamp(wing, x: 15 - (wing.map(\.count).max() ?? 0), y: [1, 5, 8, 8, 7, 4][frame])
    }

    mutating func ghost(_ look: RunnerLook, frame: Int) {
        let y = [0, 1, 2, 2, 1, 0][frame]
        let wave = [1, 0, 0, 1, 2, 2][frame]
        stamp(["oo......oo", ".ooo..oooo", "..oooooooo", "...soooooo", ".....sssoo"],
              x: 2, y: 7 + wave)
        stamp(["....oooooo", "..owwooooooo", ".owoooooooooo", ".oooooooooooo",
               "ooooooeeooeeo", "ooooooeeooeeo", "ooooaaoooooooo", "ooooooooeooooo",
               "soooooooooooo", "ssooosoooosoo", ".ssos.sso..so"], x: 10, y: 3 + y)
        switch look {
        case .pumpkin:
            stamp(["...a.aaa", "....aaa", "....a"], x: 13, y: 1 + y)
            stamp(["..e..e", ".ee.ee", "eee.ee", "oooooo", "e.e.ee", ".eee.."], x: 16, y: 6 + y)
            stamp(["sooso", "sooso", "sooso", ".soos"], x: 11, y: 7 + y)
        case .witch:
            stamp(["..ssss", "....sdds", "...ssddas", "..aaaasdds", "ssssssssssssss"],
                  x: 9, y: y)
            stamp([".a", "aaa", ".a"], x: 5, y: 3 + wave)
            stamp(["aa", ".aaaa"], x: 11, y: 10 + y)
        default:
            stamp(["ww", "ww"], x: 6, y: 4 + wave)
            stamp(["o"], x: 1, y: 12 - wave)
        }
    }
}
