import Foundation

struct ProcessorTicks: Sendable {
    let user: UInt32
    let system: UInt32
    let idle: UInt32
    let nice: UInt32

    func utilisation(since previous: Self) -> Double? {
        let busy = Double(user &- previous.user)
            + Double(system &- previous.system)
            + Double(nice &- previous.nice)
        let total = busy + Double(idle &- previous.idle)
        return total > 0 ? busy / total : nil
    }
}

struct Traffic: Sendable, Equatable {
    var received = 0.0
    var sent = 0.0

    static func rate(
        current: [String: Traffic], previous: [String: Traffic], seconds: Double
    ) -> Traffic? {
        guard seconds > 0 else { return nil }
        var result = Traffic()
        for (name, now) in current {
            guard let before = previous[name] else { continue }
            result.received += max(0, now.received - before.received) / seconds
            result.sent += max(0, now.sent - before.sent) / seconds
        }
        return result
    }
}

struct Capacity: Sendable {
    let used: Double
    let total: Double
    var fraction: Double { used / total }

    init?(used: Double, total: Double) {
        guard total > 0 else { return nil }
        self.total = total
        self.used = min(total, max(0, used))
    }
}

struct Battery: Sendable {
    let fraction: Double
    let pluggedIn: Bool
    let charging: Bool
}

struct Reading: Sendable {
    var cpu: Double?
    var memory: Capacity?
    var traffic: Traffic?
    var storage: Capacity?
    var battery: Battery?
}
