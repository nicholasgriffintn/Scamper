enum Runner: String, CaseIterable {
    case fox = "Fox"
    case cat = "Cat"
    case rabbit = "Rabbit"
    case corgi = "Corgi"
    case dragon = "Dragon"
    case penguin = "Penguin"
    case ghost = "Ghost"
    case robot = "Robot"

    var looks: [RunnerLook] {
        RunnerLook.allCases.filter { $0.design.runner == self }
    }
}

enum RunnerLook: String, CaseIterable {
    case ember = "Ember", glacier = "Glacier", kitsune = "Kitsune"
    case lilac = "Lilac", calico = "Calico", ninja = "Ninja"
    case cream = "Cream", sprout = "Sprout", moon = "Moon"
    case biscuit = "Biscuit", merle = "Merle", hero = "Hero"
    case jade = "Jade", magma = "Magma", storm = "Storm"
    case polar = "Polar", explorer = "Explorer", royal = "Royal"
    case mint = "Mint", pumpkin = "Pumpkin", witch = "Witch"
    case bolt = "Bolt", radio = "Radio", rocket = "Rocket"

    static let frameCount = 6

    var design: (runner: Runner, body: Int, shade: Int, accent: Int) {
        switch self {
        case .ember: (.fox, 0xff721d, 0xc44315, 0xffca55)
        case .glacier: (.fox, 0x9deaff, 0x5079d7, 0xe3fdff)
        case .kitsune: (.fox, 0xfff2d4, 0xc37771, 0xf03854)
        case .lilac: (.cat, 0x969aff, 0x6051ac, 0xffc3e7)
        case .calico: (.cat, 0xffeacd, 0x9a6053, 0xf88831)
        case .ninja: (.cat, 0x858fb7, 0x4f577e, 0xff375c)
        case .cream: (.rabbit, 0xffddd9, 0xcf899a, 0xff91ad)
        case .sprout: (.rabbit, 0xb1f8c1, 0x42aa81, 0xb4ff44)
        case .moon: (.rabbit, 0xba94ff, 0x7351ce, 0xffdf62)
        case .biscuit: (.corgi, 0xf19a39, 0xb65829, 0x79edee)
        case .merle: (.corgi, 0xa9b6d9, 0x585376, 0xe79653)
        case .hero: (.corgi, 0xffce81, 0xd36d35, 0xff3654)
        case .jade: (.dragon, 0x41dfb1, 0x138579, 0xffde66)
        case .magma: (.dragon, 0xff6645, 0x962449, 0xffdb39)
        case .storm: (.dragon, 0xaf83ff, 0x6554c3, 0x5dffff)
        case .polar: (.penguin, 0x5574a3, 0x304272, 0x67d7ff)
        case .explorer: (.penguin, 0x4886b2, 0x2a4a82, 0xff475b)
        case .royal: (.penguin, 0x6544ac, 0x302151, 0xffd445)
        case .mint: (.ghost, 0x9efce5, 0x48c5cd, 0xff85a9)
        case .pumpkin: (.ghost, 0xff9129, 0xe05126, 0xadf260)
        case .witch: (.ghost, 0xe2afff, 0x9a5bd4, 0xffcb5c)
        case .bolt: (.robot, 0xffc446, 0xea681e, 0x73fbff)
        case .radio: (.robot, 0xff697f, 0xc12b5e, 0xb3ff66)
        case .rocket: (.robot, 0x91c5ff, 0x4771de, 0xff995b)
        }
    }
}
