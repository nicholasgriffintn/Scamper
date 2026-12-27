import SwiftUI

struct HistoryChart: View {
    let history: [Double]
    let tint: Color

    var body: some View {
        Canvas { context, size in
            for i in 0...2 {
                var guide = Path()
                let y = size.height * CGFloat(i) / 2
                guide.move(to: CGPoint(x: 0, y: y))
                guide.addLine(to: CGPoint(x: size.width, y: y))
                context.stroke(guide, with: .color(.white.opacity(0.12)), style: StrokeStyle(dash: [2, 3]))
            }
            guard let last = history.last else { return }
            let dx = size.width / 59
            let startX = size.width - CGFloat(history.count - 1) * dx
            let endY = size.height * (1 - last)
            var line = Path()
            for (index, value) in history.enumerated() {
                let point = CGPoint(x: startX + CGFloat(index) * dx, y: size.height * (1 - value))
                if index == 0 { line.move(to: point) } else { line.addLine(to: point) }
            }
            var area = line
            area.addLine(to: CGPoint(x: size.width, y: size.height))
            area.addLine(to: CGPoint(x: startX, y: size.height))
            area.closeSubpath()
            context.fill(area, with: .linearGradient(Gradient(colors: [tint.opacity(0.5), tint.opacity(0.04)]),
                                                      startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)))
            context.stroke(line, with: .color(tint), style: StrokeStyle(lineWidth: 1.6, lineJoin: .round))
            context.fill(Path(ellipseIn: CGRect(x: size.width - 2.5, y: endY - 2.5, width: 5, height: 5)),
                         with: .color(tint))
        }
        .padding(.vertical, 3)
        .padding(.trailing, 3)
        .accessibilityHidden(true)
    }
}
