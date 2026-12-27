import SwiftUI

struct SettingsView: View {
    @Bindable var preferences: Preferences
    let artwork: Artwork

    var body: some View {
        VStack(spacing: 15) {
            HStack(spacing: 10) {
                ForEach(Runner.allCases, id: \.self) { runner in
                    let selected = runner == preferences.runner
                    Button {
                        preferences.runner = runner
                    } label: {
                        VStack(spacing: 6) {
                            Image(nsImage: artwork.runner(runner, frame: 2))
                                .resizable()
                                .interpolation(.none)
                                .frame(width: 52, height: 32)
                            Text(runner.rawValue).font(.caption.bold())
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background(.white.opacity(selected ? 0.12 : 0.04), in: .rect(cornerRadius: 9))
                        .overlay {
                            RoundedRectangle(cornerRadius: 9)
                                .stroke(selected ? Color(rgb: 0xffab77) : .clear, lineWidth: 1.5)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(selected ? .isSelected : [])
                }
            }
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
