import Foundation
import Testing
@testable import ScamperKit

@Test func openingOrGrowingAboveTheMenuBarKeepsTheHeaderReachable() {
    let screen = CGRect(x: 0, y: 60, width: 1512, height: 883)
    let button = CGRect(x: 1240, y: 943, width: 32, height: 39)
    for height in [440, 484] {
        let frame = CGRect(x: 1076, y: 619, width: 360, height: height)
        let origin = WindowPlacement.origin(for: frame, below: button, visibleFrame: screen)
        #expect(origin.y + frame.height == button.minY)
        #expect(origin.x == frame.minX)
    }
}

@Test func secondaryDisplayUsesItsOwnCoordinatesAndRespectsAnAutoHiddenMenuBar() {
    let screen = CGRect(x: -1440, y: -200, width: 1440, height: 900)
    let button = CGRect(x: -70, y: 676, width: 32, height: 24)
    let frame = CGRect(x: -234, y: 216, width: 360, height: 484)
    let origin = WindowPlacement.origin(for: frame, below: button, visibleFrame: screen)
    #expect(origin == CGPoint(x: -360, y: 192))
    let placed = CGRect(origin: origin, size: frame.size)
    #expect(WindowPlacement.origin(for: placed, below: button, visibleFrame: screen) == origin)
}
