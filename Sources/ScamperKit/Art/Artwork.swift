import AppKit

@MainActor
final class Artwork {
    let background = Landscape.draw()
    private let runners = Runner.allCases.map { runner in
        Runner.strides.indices.map { runner.image(frame: $0) }
    }
    private let icons = Runner.allCases.map { runner in
        Runner.strides.indices.map { runner.image(frame: $0, template: true) }
    }

    func runner(_ runner: Runner, frame: Int) -> NSImage {
        runners[Runner.allCases.firstIndex(of: runner) ?? 0][frame]
    }

    func icon(_ runner: Runner, frame: Int) -> NSImage {
        icons[Runner.allCases.firstIndex(of: runner) ?? 0][frame]
    }
}
