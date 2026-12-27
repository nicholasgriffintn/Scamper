import Foundation
import Testing
@testable import ScamperKit

@Test @MainActor func runnerChoicesSurviveSwitchingAndRelaunch() throws {
    let name = UUID().uuidString
    let defaults = try #require(UserDefaults(suiteName: name))
    defer { defaults.removePersistentDomain(forName: name) }
    defaults.set("Cat", forKey: "runner")
    let preferences = Preferences(defaults: defaults, reduceMotion: false)
    #expect(preferences.look == .lilac)
    #expect(!preferences.colourIcon)
    preferences.look = .ninja
    preferences.runner = .dragon
    preferences.look = .magma
    preferences.colourIcon = true
    let restored = Preferences(defaults: defaults, reduceMotion: false)
    #expect(restored.look == .magma)
    #expect(restored.colourIcon)
    restored.runner = .cat
    #expect(restored.look == .ninja)
}

@Test func everyLookIsSelectableAndAnimatesInBothMenuBarModes() {
    for runner in Runner.allCases {
        #expect(!runner.looks.isEmpty, "\(runner) needs a default design")
    }
    var silhouettes = Set<[Set<Int>]>()
    for look in RunnerLook.allCases {
        let frames = (0..<RunnerLook.frameCount).map { look.sprite(frame: $0) }
        for frame in frames {
            #expect(frame.colours(template: false).count == frame.pixels.count)
        }
        let outlines = frames.map { Set($0.colours(template: true).keys) }
        #expect(outlines.allSatisfy { !$0.isEmpty })
        #expect(Set(outlines).count > 1, "\(look) has a static menu bar icon")
        #expect(silhouettes.insert(outlines).inserted, "\(look) duplicates a monochrome animation")
    }
}
