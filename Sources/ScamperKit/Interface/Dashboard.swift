import SwiftUI

struct Dashboard: View {
    let monitor: Monitor

    var body: some View {
        let reading = monitor.reading
        VStack(spacing: 0) {
            resource("CPU", symbol: "cpu", tint: Color(rgb: 0xffab77),
                     value: reading.cpu, history: monitor.cpuHistory,
                     detail: "\(ProcessInfo.processInfo.processorCount) logical cores")
            Divider()
            resource("Memory", symbol: "memorychip", tint: Color(rgb: 0xbdabff),
                     value: reading.memory?.fraction, history: monitor.memoryHistory,
                     detail: Display.capacity(reading.memory, memory: true))
            Divider()
            VStack(spacing: 9) {
                HStack {
                    Label("Storage", systemImage: "internaldrive")
                    Spacer()
                    Text(Display.capacity(reading.storage))
                        .foregroundStyle(.secondary)
                }
                GeometryReader { proxy in
                    Capsule().fill(.white.opacity(0.12))
                        .overlay(alignment: .leading) {
                            Capsule().fill(Color(rgb: 0x7ddacc))
                                .frame(width: proxy.size.width * (reading.storage?.fraction ?? 0))
                        }
                }
                .frame(height: 5)
                .accessibilityHidden(true)
            }
            .frame(height: 62)
            Divider()
            HStack {
                Label("Network", systemImage: "network")
                Spacer()
                transfer("Download", symbol: "arrow.down", rate: reading.traffic?.received, tint: 0x7ddacc)
                transfer("Upload", symbol: "arrow.up", rate: reading.traffic?.sent, tint: 0xffab77)
            }
            .frame(height: 46)
            if let battery = reading.battery {
                Divider()
                HStack {
                    Label("Battery", systemImage: battery.pluggedIn ? "battery.100.bolt" : "battery.75")
                    Spacer()
                    Text(battery.charging ? "Charging" : (battery.pluggedIn ? "Plugged in" : "On battery"))
                        .foregroundStyle(.secondary)
                    Text(Display.percent(battery.fraction))
                        .fontWeight(.bold)
                }
                .frame(height: 44)
            }
        }
        .font(.system(size: 13, weight: .medium, design: .rounded))
        .monospacedDigit()
        .padding(.horizontal, 18)
    }

    private func resource(_ title: String, symbol: String, tint: Color,
                          value: Double?, history: [Double], detail: String) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Label(title, systemImage: symbol)
                    .fontWeight(.semibold)
                Text(detail)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .frame(width: 119, alignment: .leading)
            HistoryChart(history: history, tint: tint)
                .frame(height: 36)
            Text(Display.percent(value))
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(tint)
                .frame(width: 62, alignment: .trailing)
        }
        .frame(height: 66)
        .accessibilityElement(children: .combine)
    }

    private func transfer(_ title: String, symbol: String, rate: Double?, tint: Int) -> some View {
        HStack(spacing: 3) {
            Image(systemName: symbol).foregroundStyle(Color(rgb: tint))
            Text(Display.rate(rate)).lineLimit(1).minimumScaleFactor(0.8)
        }
        .font(.system(size: 12, weight: .semibold, design: .rounded))
        .frame(width: 94, alignment: .trailing)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title) \(Display.rate(rate))")
        .help(title)
    }
}
