import Foundation

enum Pace: String, CaseIterable {
    case cpu = "CPU"
    case memory = "Memory"
    case network = "Network"
    case steady = "Steady"

    func intensity(_ reading: Reading) -> Double {
        switch self {
        case .cpu: reading.cpu ?? 0
        case .memory: reading.memory?.fraction ?? 0
        case .network:
            if let traffic = reading.traffic {
                min(1, log10(1 + (traffic.received + traffic.sent) / 10_000) / 3)
            } else {
                0
            }
        case .steady: 0.4
        }
    }

    func frameInterval(_ reading: Reading) -> Double {
        1 / (2.5 + 11.5 * intensity(reading))
    }
}

enum Readout: String, CaseIterable {
    case none = "Runner only"
    case cpu = "CPU"
    case memory = "Memory"
    case download = "Download"
    case upload = "Upload"
    case battery = "Battery"

    func text(_ reading: Reading) -> String {
        switch self {
        case .none: ""
        case .cpu: Display.percent(reading.cpu)
        case .memory: Display.percent(reading.memory?.fraction)
        case .download: "↓ " + Display.rate(reading.traffic?.received)
        case .upload: "↑ " + Display.rate(reading.traffic?.sent)
        case .battery: Display.percent(reading.battery?.fraction)
        }
    }
}

enum Refresh: Int, CaseIterable {
    case fast = 1
    case normal = 2
    case quiet = 5
}

@MainActor
@Observable
final class Preferences {
    private let defaults: UserDefaults
    var runner: Runner { didSet { defaults.set(runner.rawValue, forKey: "runner") } }
    private var selectedLooks: [String: String] {
        didSet { defaults.set(selectedLooks, forKey: "runnerLooks") }
    }
    var colourIcon: Bool { didSet { defaults.set(colourIcon, forKey: "colourIcon") } }
    var look: RunnerLook {
        get { look(for: runner) }
        set {
            guard newValue.design.runner == runner else { return }
            selectedLooks[runner.rawValue] = newValue.rawValue
        }
    }

    func look(for runner: Runner) -> RunnerLook {
        if let saved = selectedLooks[runner.rawValue], let look = RunnerLook(rawValue: saved),
           look.design.runner == runner {
            return look
        }
        return runner.looks[0]
    }

    var pace: Pace { didSet { defaults.set(pace.rawValue, forKey: "pace") } }
    var readout: Readout { didSet { defaults.set(readout.rawValue, forKey: "readout") } }
    var refresh: Refresh { didSet { defaults.set(refresh.rawValue, forKey: "refresh") } }
    var paused: Bool { didSet { defaults.set(paused, forKey: "paused") } }

    init(defaults: UserDefaults = .standard, reduceMotion: Bool) {
        self.defaults = defaults
        runner = Runner(rawValue: defaults.string(forKey: "runner") ?? "") ?? .fox
        selectedLooks = defaults.dictionary(forKey: "runnerLooks") as? [String: String] ?? [:]
        colourIcon = defaults.bool(forKey: "colourIcon")
        pace = Pace(rawValue: defaults.string(forKey: "pace") ?? "") ?? .cpu
        readout = Readout(rawValue: defaults.string(forKey: "readout") ?? "") ?? .none
        refresh = Refresh(rawValue: defaults.integer(forKey: "refresh")) ?? .normal
        paused = defaults.object(forKey: "paused") as? Bool ?? reduceMotion
    }
}
