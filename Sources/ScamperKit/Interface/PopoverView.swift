import SwiftUI

enum PopoverPage: String {
    case dashboard = "Scamper"
    case runners = "Runners"
    case settings = "Settings"
}

struct PopoverView: View {
    let monitor: Monitor
    let artwork: Artwork
    @State private var page = PopoverPage.dashboard

    var body: some View {
        VStack(spacing: 0) {
            TrailView(monitor: monitor, artwork: artwork, page: $page)
            switch page {
            case .dashboard:
                Dashboard(monitor: monitor)
            case .runners:
                RunnerPicker(preferences: monitor.preferences, artwork: artwork)
            case .settings:
                SettingsView(preferences: monitor.preferences, artwork: artwork) { page = .runners }
            }
            Divider()
            HStack {
                Button("Activity Monitor", systemImage: "waveform.path.ecg") {
                    NSWorkspace.shared.open(URL(fileURLWithPath: "/System/Applications/Utilities/Activity Monitor.app"))
                }
                Spacer()
                Button("Quit Scamper", systemImage: "power") { NSApp.terminate(nil) }
                    .keyboardShortcut("q")
            }
            .buttonStyle(.plain)
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 18)
            .frame(height: 43)
        }
        .frame(width: 360)
        .fixedSize(horizontal: false, vertical: true)
        .background(Color(rgb: 0x16152b))
        .preferredColorScheme(.dark)
        .environment(\.colorScheme, .dark)
    }
}
