import Foundation

actor Sampler {
    private var lastTicks: ProcessorTicks?
    private var lastCounters: [String: Traffic]?
    private var lastTime: TimeInterval?
    private var capacity: Capacity?
    private var battery: Battery?
    private var nextRefresh = 0.0

    func sample() -> Reading {
        let now = ProcessInfo.processInfo.systemUptime
        let ticks = SystemMetrics.processor()
        let counters = SystemMetrics.interfaces()
        let elapsed = now - (lastTime ?? now)
        var reading = Reading()
        if elapsed < 15 {
            if let ticks, let lastTicks {
                reading.cpu = ticks.utilisation(since: lastTicks)
            }
            if let counters, let lastCounters {
                reading.traffic = Traffic.rate(current: counters, previous: lastCounters, seconds: elapsed)
            }
        }
        lastTicks = ticks
        lastCounters = counters
        lastTime = now
        if now >= nextRefresh {
            capacity = SystemMetrics.storage()
            battery = SystemMetrics.battery()
            nextRefresh = now + 30
        }
        reading.memory = SystemMetrics.memory()
        reading.storage = capacity
        reading.battery = battery
        return reading
    }
}
