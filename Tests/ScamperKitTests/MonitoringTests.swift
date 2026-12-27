import Foundation
import Testing
@testable import ScamperKit

@Test func cpuIncludesNiceTimeAndHandlesTickRollover() {
    let start = ProcessorTicks(user: .max - 1, system: 8, idle: 100, nice: 4)
    let end = ProcessorTicks(user: 1, system: 9, idle: 115, nice: 5)
    #expect(end.utilisation(since: start) == 0.25)
    #expect(start.utilisation(since: start) == nil)
}

@Test func ratesSkipNewInterfacesAndCounterResets() {
    let before = ["en0": Traffic(received: 500, sent: 20), "en1": Traffic(received: 50, sent: 10)]
    let after = ["en0": Traffic(received: 100, sent: 80), "en2": Traffic(received: 20_000, sent: 9)]
    #expect(Traffic.rate(current: after, previous: before, seconds: 2) == Traffic(received: 0, sent: 30))
    #expect(Traffic.rate(current: after, previous: before, seconds: 0) == nil)
}

@Test func paceRespondsToSelectedSignalAndCapsNetworkSpeed() {
    let idle = Reading(cpu: 0)
    let busy = Reading(cpu: 1, traffic: Traffic(received: 2e9))
    #expect(Pace.cpu.frameInterval(busy) < Pace.cpu.frameInterval(idle))
    #expect(Pace.steady.frameInterval(busy) == Pace.steady.frameInterval(idle))
    #expect(Pace.network.frameInterval(busy) == Pace.cpu.frameInterval(busy))
}

@Test @MainActor func explicitMotionChoiceOverridesInitialAccessibilityDefault() throws {
    let name = UUID().uuidString
    let defaults = try #require(UserDefaults(suiteName: name))
    defer { defaults.removePersistentDomain(forName: name) }
    let preferences = Preferences(defaults: defaults, reduceMotion: true)
    #expect(preferences.paused)
    preferences.paused = false
    preferences.runner = .cat
    let restored = Preferences(defaults: defaults, reduceMotion: true)
    #expect(!restored.paused)
    #expect(restored.runner == .cat)
}
