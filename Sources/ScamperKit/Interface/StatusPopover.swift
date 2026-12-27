import SwiftUI

@MainActor
final class StatusPopover: NSObject, NSPopoverDelegate {
    private let button: NSStatusBarButton
    private let popover = NSPopover()
    private let controller: NSHostingController<PopoverView>

    init(button: NSStatusBarButton, content: PopoverView) {
        self.button = button
        controller = NSHostingController(rootView: content)
        super.init()
        popover.behavior = .transient
        popover.appearance = NSAppearance(named: .darkAqua)
        popover.contentViewController = controller
        popover.delegate = self
    }

    func toggle() {
        if popover.isShown {
            popover.performClose(nil)
            return
        }

        NSApp.activate()
        popover.contentSize = controller.view.fittingSize
        popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
        controller.view.window?.makeKey()
    }

    func popoverDidShow(_ notification: Notification) {
        guard let window = controller.view.window else { return }
        NotificationCenter.default.addObserver(self, selector: #selector(keepVisible(_:)),
                                               name: NSWindow.didResizeNotification, object: window)
        keepVisible()
    }

    func popoverDidClose(_ notification: Notification) {
        NotificationCenter.default.removeObserver(self, name: NSWindow.didResizeNotification, object: nil)
    }

    @objc private func keepVisible(_ notification: Notification? = nil) {
        guard let window = controller.view.window, let anchor = button.window,
              let screen = anchor.screen else { return }
        let buttonFrame = anchor.convertToScreen(button.convert(button.bounds, to: nil))
        let origin = WindowPlacement.origin(for: window.frame, below: buttonFrame,
                                            visibleFrame: screen.visibleFrame)
        if origin != window.frame.origin {
            window.setFrameOrigin(origin)
        }
    }
}
