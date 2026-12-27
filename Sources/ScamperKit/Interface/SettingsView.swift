import SwiftUI

struct SettingsView: View {
    @Bindable var preferences: Preferences
    let artwork: Artwork
    let chooseRunner: () -> Void

    var body: some View {
        VStack(spacing: 15) {
            Button(action: chooseRunner) {
                HStack(spacing: 12) {
                    Image(nsImage: artwork.image(preferences.look, frame: 1))
                        .resizable()
                        .interpolation(.none)
                        .frame(width: 52, height: 32)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(preferences.runner.rawValue).font(.headline)
                        Text(preferences.look.rawValue).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("Choose runner")
                    Image(systemName: "chevron.right")
                }
                .padding(12)
                .background(.white.opacity(0.06), in: .rect(cornerRadius: 10))
            }
            .buttonStyle(.plain)
            Grid(alignment: .leading, horizontalSpacing: 18, verticalSpacing: 11) {
                GridRow {
                    Text("Speed follows")
                    Picker("Speed follows", selection: $preferences.pace) {
                        ForEach(Pace.allCases, id: \.self) { Text($0.rawValue) }
                    }
                }
                GridRow {
                    Text("Menu bar")
                    Picker("Menu bar", selection: $preferences.readout) {
                        ForEach(Readout.allCases, id: \.self) { Text($0.rawValue) }
                    }
                }
                GridRow {
                    Text("Refresh every")
                    Picker("Refresh every", selection: $preferences.refresh) {
                        ForEach(Refresh.allCases, id: \.self) { Text("\($0.rawValue)s") }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .labelsHidden()
            Divider()
            HStack {
                LoginToggle()
                Spacer()
                Text("v\(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—")")
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .padding(18)
    }
}
