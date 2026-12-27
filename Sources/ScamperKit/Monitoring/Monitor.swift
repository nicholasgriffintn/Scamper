import AppKit

@MainActor
@Observable
final class Monitor {
    let preferences: Preferences
    var reading = Reading()
    var cpuHistory: [Double] = []
    var memoryHistory: [Double] = []
    var step = 0
    var frame: Int { step % Runner.strides.count }

    private let sampler = Sampler()
    @ObservationIgnored private var sampling: Task<Void, Never>?
    @ObservationIgnored private var animation: Task<Void, Never>?

    init(preferences: Preferences) {
        self.preferences = preferences
    }

    func start(button: NSStatusBarButton, artwork: Artwork) {
        sampling = Task {
            while !Task.isCancelled {
                let current = await sampler.sample()
                guard !Task.isCancelled else { break }
                reading = current
                if let cpu = current.cpu { cpuHistory.append(cpu) }
                if let ram = current.memory { memoryHistory.append(ram.fraction) }
                if cpuHistory.count > 60 { cpuHistory.removeFirst() }
                if memoryHistory.count > 60 { memoryHistory.removeFirst() }
                try? await Task.sleep(for: .seconds(preferences.refresh.rawValue))
            }
        }
        observeStatus(button)
        observeAnimation(button, artwork: artwork)
    }

    private func observeStatus(_ button: NSStatusBarButton) {
        withObservationTracking {
            button.title = preferences.readout.text(reading)
            button.toolTip = "Scamper · CPU \(Display.percent(reading.cpu)) · Memory \(Display.percent(reading.memory?.fraction))"
        } onChange: {
            Task { @MainActor [weak self] in self?.observeStatus(button) }
        }
    }

    private func observeAnimation(_ button: NSStatusBarButton, artwork: Artwork) {
        withObservationTracking {
            let runner = preferences.runner
            Task { @MainActor in button.image = artwork.icon(runner, frame: frame) }
            if preferences.paused {
                animation?.cancel()
                animation = nil
            } else if animation == nil {
                animation = Task {
                    while !Task.isCancelled {
                        let duration = preferences.pace.frameInterval(reading)
                        try? await Task.sleep(for: .seconds(duration), tolerance: .milliseconds(10))
                        guard !Task.isCancelled else { break }
                        step = (step + 1) % 120
                        button.image = artwork.icon(preferences.runner, frame: frame)
                    }
                }
            }
        } onChange: {
            Task { @MainActor [weak self] in
                self?.observeAnimation(button, artwork: artwork)
            }
        }
    }

    func stop() {
        sampling?.cancel()
        animation?.cancel()
    }
}
