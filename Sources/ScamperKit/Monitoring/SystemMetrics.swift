import Foundation
import IOKit.ps

enum SystemMetrics {
    private static let host = mach_host_self()

    static func processor() -> ProcessorTicks? {
        var info = host_cpu_load_info()
        var count = mach_msg_type_number_t(MemoryLayout.size(ofValue: info) / MemoryLayout<integer_t>.size)
        let result = withUnsafeMutableBytes(of: &info) { bytes in
            host_statistics(host, HOST_CPU_LOAD_INFO,
                            bytes.bindMemory(to: integer_t.self).baseAddress, &count)
        }
        guard result == KERN_SUCCESS else { return nil }
        let ticks = info.cpu_ticks
        return ProcessorTicks(user: ticks.0, system: ticks.1, idle: ticks.2, nice: ticks.3)
    }

    static func memory() -> Capacity? {
        var info = vm_statistics64()
        var count = mach_msg_type_number_t(MemoryLayout.size(ofValue: info) / MemoryLayout<integer_t>.size)
        let result = withUnsafeMutableBytes(of: &info) { bytes in
            host_statistics64(host, HOST_VM_INFO64,
                              bytes.bindMemory(to: integer_t.self).baseAddress, &count)
        }
        guard result == KERN_SUCCESS else { return nil }
        let pages = Double(info.internal_page_count) - Double(info.purgeable_count)
            + Double(info.wire_count) + Double(info.compressor_page_count)
        return Capacity(used: pages * Double(getpagesize()), total: Double(ProcessInfo.processInfo.physicalMemory))
    }

    static func storage() -> Capacity? {
        let volume = URL(fileURLWithPath: "/")
        guard let values = try? volume.resourceValues(forKeys: [
            .volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey, .volumeAvailableCapacityKey
        ]), let total = values.volumeTotalCapacity,
            let available = values.volumeAvailableCapacityForImportantUsage.map(Double.init)
                ?? values.volumeAvailableCapacity.map(Double.init) else { return nil }
        return Capacity(used: Double(total) - available, total: Double(total))
    }

    static func battery() -> Battery? {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let sources = IOPSCopyPowerSourcesList(info)?.takeRetainedValue() as? [CFTypeRef]
        else { return nil }
        for source in sources {
            guard let data = IOPSGetPowerSourceDescription(info, source)?.takeUnretainedValue()
                    as? [String: Any],
                  data[kIOPSTypeKey] as? String == kIOPSInternalBatteryType,
                  let remaining = data[kIOPSCurrentCapacityKey] as? Int,
                  let full = data[kIOPSMaxCapacityKey] as? Int, full > 0 else { continue }
            return Battery(
                fraction: Double(remaining) / Double(full),
                pluggedIn: data[kIOPSPowerSourceStateKey] as? String == kIOPSACPowerValue,
                charging: data[kIOPSIsChargingKey] as? Bool ?? false
            )
        }
        return nil
    }

    static func interfaces() -> [String: Traffic]? {
        var query = [CTL_NET, AF_LINK, NETLINK_GENERIC, IFMIB_IFALLDATA, 0, IFDATA_GENERAL]
        let count = UInt32(query.count)
        var length = 0
        guard sysctl(&query, count, nil, &length, nil, 0) == 0 else { return nil }
        let stride = MemoryLayout<ifmibdata>.stride
        var entries = Array(repeating: ifmibdata(), count: length / stride)
        let status = entries.withUnsafeMutableBytes { buffer in
            sysctl(&query, count, buffer.baseAddress, &length, nil, 0)
        }
        guard status == 0 else { return nil }
        var counters: [String: Traffic] = [:]
        for entry in entries.prefix(length / stride) where entry.ifmd_flags & UInt32(IFF_UP) != 0 {
            let name = withUnsafeBytes(of: entry.ifmd_name) {
                String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self)
            }
            guard name.hasPrefix("en") || name.hasPrefix("pdp_ip") else { continue }
            counters[name] = Traffic(received: Double(entry.ifmd_data.ifi_ibytes),
                                     sent: Double(entry.ifmd_data.ifi_obytes))
        }
        return counters
    }
}
