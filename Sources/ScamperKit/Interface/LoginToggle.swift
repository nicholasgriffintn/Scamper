import ServiceManagement
import SwiftUI

struct LoginToggle: View {
    @State private var status = SMAppService.mainApp.status
    @State private var errorMessage: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if status == .requiresApproval {
                Button("Approve in Login Items…") {
                    SMAppService.openSystemSettingsLoginItems()
                }
            } else {
                Toggle("Launch at login", isOn: Binding(
                    get: { status == .enabled },
                    set: { update($0) }
                ))
                .toggleStyle(.switch)
                .controlSize(.small)
            }
            if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .onAppear { status = SMAppService.mainApp.status }
    }

    private func update(_ enabled: Bool) {
        errorMessage = nil
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        status = SMAppService.mainApp.status
    }
}
