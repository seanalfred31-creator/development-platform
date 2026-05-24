import Foundation
#if canImport(Network)
import Network
#endif

public class NetworkMonitor {
    #if canImport(Network)
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")
    #endif
    
    public var isConnected: Bool {
        #if canImport(Network)
        return monitor.currentPath.status == .satisfied
        #else
        return true // Assume connected on platforms without Network framework
        #endif
    }
    
    public init() {}
    
    public func startMonitoring(onChange: @escaping (Bool) -> Void) {
        #if canImport(Network)
        monitor.pathUpdateHandler = { path in
            onChange(path.status == .satisfied)
        }
        monitor.start(queue: queue)
        #endif
    }
    
    public func stopMonitoring() {
        #if canImport(Network)
        monitor.cancel()
        #endif
    }
    
    public func getConnectionType() -> String {
        #if canImport(Network)
        let path = monitor.currentPath
        if path.usesInterfaceType(.wifi) {
            return "WiFi"
        } else if path.usesInterfaceType(.cellular) {
            return "Cellular"
        } else if path.usesInterfaceType(.wiredEthernet) {
            return "Ethernet"
        } else {
            return "Unknown"
        }
        #else
        return "N/A"
        #endif
    }
}
