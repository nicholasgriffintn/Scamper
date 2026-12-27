import Foundation

enum WindowPlacement {
    static func origin(for frame: CGRect, below anchor: CGRect, visibleFrame: CGRect) -> CGPoint {
        let top = min(anchor.minY, visibleFrame.maxY)
        return CGPoint(
            x: max(visibleFrame.minX, min(frame.minX, visibleFrame.maxX - frame.width)),
            y: max(visibleFrame.minY, min(frame.minY, top - frame.height))
        )
    }
}
