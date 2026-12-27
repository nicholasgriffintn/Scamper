import Foundation

enum Display {
    static func percent(_ fraction: Double?) -> String {
        guard let fraction else { return "—" }
        return fraction.formatted(.percent.precision(.fractionLength(0)))
    }

    static func capacity(_ value: Capacity?, memory: Bool = false) -> String {
        guard let value else { return "—" }
        let useTB = !memory && value.total >= 1e12
        let divisor = memory ? 1_073_741_824.0 : (useTB ? 1e12 : 1e9)
        let used = (value.used / divisor).formatted(.number.precision(.fractionLength(useTB ? 2 : 1)))
        let total = (value.total / divisor).formatted(.number.precision(.fractionLength(0...1)))
        return "\(used) / \(total) \(useTB ? "TB" : "GB")"
    }

    static func rate(_ bytes: Double?) -> String {
        guard let bytes else { return "—" }
        let units = ["B", "KB", "MB", "GB"]
        var value = bytes
        var index = 0
        while value >= 1000 && index < units.count - 1 {
            value /= 1000
            index += 1
        }
        let formatted = value.formatted(.number.precision(.fractionLength(index > 0 && value < 100 ? 1 : 0)))
        return "\(formatted) \(units[index])/s"
    }
}
