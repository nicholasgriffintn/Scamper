import SwiftUI

struct RunnerPicker: View {
    @Bindable var preferences: Preferences
    let artwork: Artwork

    var body: some View {
        VStack(spacing: 12) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 7), count: 4), spacing: 7) {
                ForEach(Runner.allCases, id: \.self) { runner in
                    choice(runner.rawValue, look: preferences.look(for: runner), selected: runner == preferences.runner) {
                        preferences.runner = runner
                    }
                }
            }
            Divider()
            HStack {
                Text("\(preferences.runner.rawValue) style")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                Spacer()
                Toggle("Colour in menu bar", isOn: $preferences.colourIcon)
                    .toggleStyle(.switch)
                    .controlSize(.small)
                    .font(.caption)
            }
            HStack(spacing: 7) {
                ForEach(preferences.runner.looks, id: \.self) { look in
                    choice(look.rawValue, look: look, selected: look == preferences.look) {
                        preferences.look = look
                    }
                }
            }
        }
        .padding(16)
    }

    private func choice(_ title: String, look: RunnerLook, selected: Bool,
                        action: @escaping () -> Void) -> some View {
        let accent = Color(rgb: 0xffb27f)
        return Button(action: action) {
            VStack(spacing: 4) {
                Image(nsImage: artwork.image(look, frame: 1))
                    .resizable()
                    .interpolation(.none)
                    .frame(width: 52, height: 32)
                Text(title)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(selected ? accent : .white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 7)
            .background(selected ? accent.opacity(0.12) : .white.opacity(0.055), in: .rect(cornerRadius: 9))
            .overlay {
                RoundedRectangle(cornerRadius: 9)
                    .stroke(selected ? accent : .clear, lineWidth: 1.5)
            }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}
