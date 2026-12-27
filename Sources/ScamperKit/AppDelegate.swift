import SwiftUI

@MainActor
public final class AppDelegate: NSObject, NSApplicationDelegate {
    private let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private var popover: StatusPopover?
    private let artwork = Artwork()
    private let monitor = Monitor(preferences: Preferences(
        reduceMotion: NSWorkspace.shared.accessibilityDisplayShouldReduceMotion
    ))

    public func applicationDidFinishLaunching(_ notification: Notification) {
        guard let button = item.button else { return }
        button.target = self
        button.action = #selector(toggle)
        button.imagePosition = .imageLeading
        button.imageScaling = .scaleNone
        button.font = .monospacedDigitSystemFont(ofSize: 12, weight: .medium)
        button.setAccessibilityLabel("Scamper")
        popover = StatusPopover(button: button, content: PopoverView(monitor: monitor, artwork: artwork))
        monitor.start(button: button, artwork: artwork)
    }

    @objc private func toggle() {
        popover?.toggle()
    }

    public func applicationWillTerminate(_ notification: Notification) {
        monitor.stop()
    }
}
