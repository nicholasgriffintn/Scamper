import SwiftUI

struct TrailView: View {
    let monitor: Monitor
    let artwork: Artwork
    @Binding var page: PopoverPage

    var body: some View {
        ZStack(alignment: .top) {
            Image(nsImage: artwork.background)
                .resizable()
                .interpolation(.none)
            TrailRunner(monitor: monitor, artwork: artwork)
            HStack(spacing: 9) {
                Text(page.rawValue)
                    .font(.system(size: 23, weight: .heavy, design: .rounded))
                    .tracking(-0.6)
                    .shadow(color: .black.opacity(0.28), radius: 2, y: 2)
                Spacer()
                if page != .dashboard {
                    Button("Done") { page = .dashboard }
                        .buttonBorderShape(.capsule)
                        .buttonStyle(.bordered)
                        .keyboardShortcut(.defaultAction)
                } else {
                    let paused = monitor.preferences.paused
                    Button(paused ? "Resume animation" : "Pause animation",
                           systemImage: paused ? "play.fill" : "pause.fill") {
                        monitor.preferences.paused.toggle()
                    }
                    .help(paused ? "Resume animation" : "Pause animation")
                    Button("Choose runner", systemImage: "pawprint.fill") { page = .runners }
                        .help("Choose runner")
                    Button("Settings", systemImage: "gearshape.fill") { page = .settings }
                        .keyboardShortcut(",")
                        .help("Settings")
                }
            }
            .labelStyle(.iconOnly)
            .buttonStyle(.bordered)
            .buttonBorderShape(.circle)
            .controlSize(.large)
            .padding(.horizontal, 16)
            .padding(.top, 12)
        }
        .frame(height: 152)
    }
}

private struct TrailRunner: View {
    let monitor: Monitor
    let artwork: Artwork

    var body: some View {
        ZStack {
            Canvas { context, _ in
                for index in 0..<10 {
                    let x = (index * 41 - monitor.step * 4 + 720) % 360
                    let rect = CGRect(x: x, y: 130, width: 4 + index % 4 * 2, height: 2)
                    context.fill(Path(rect), with: .color(Color(rgb: 0xffc289)))
                }
                for i in 0..<4 {
                    let age = (monitor.step + i * 3) % 12
                    let rect = CGRect(x: 161 - age * 4, y: 124 - age, width: 6 - age / 2, height: 3)
                    context.fill(Path(rect), with: .color(.white.opacity(0.75 - Double(age) / 16)))
                }
            }
            Image(nsImage: artwork.image(monitor.preferences.look, frame: monitor.frame))
                .resizable()
                .interpolation(.none)
                .frame(width: 78, height: 48)
                .shadow(color: Color(rgb: 0x130f2c), radius: 1, y: 2)
                .offset(y: 28)
        }
        .accessibilityHidden(true)
    }
}
