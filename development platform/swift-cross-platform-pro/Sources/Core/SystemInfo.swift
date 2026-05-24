import Foundation

public struct SystemInfo {
    public let platform: Platform
    public let architecture: String
    public let processInfo: ProcessInfo
    public let memoryInfo: MemoryInfo
    
    public struct MemoryInfo {
        public let physicalMemory: UInt64
        public let availableMemory: UInt64?
        
        public var physicalMemoryGB: Double {
            Double(physicalMemory) / 1_073_741_824
        }
    }
    
    public init() {
        self.platform = Platform.current
        self.processInfo = ProcessInfo.processInfo
        
        #if arch(x86_64)
        self.architecture = "x86_64"
        #elseif arch(arm64)
        self.architecture = "ARM64"
        #elseif arch(arm)
        self.architecture = "ARM"
        #else
        self.architecture = "Unknown"
        #endif
        
        self.memoryInfo = MemoryInfo(
            physicalMemory: processInfo.physicalMemory,
            availableMemory: nil
        )
    }
    
    public func printInfo() {
        print("╔════════════════════════════════════════╗")
        print("║     System Information Report          ║")
        print("╚════════════════════════════════════════╝")
        print()
        print("\(platform.emoji) Platform: \(platform.name)")
        print("🔧 Architecture: \(architecture)")
        print("💻 Host Name: \(processInfo.hostName)")
        print("👤 User Name: \(processInfo.userName)")
        print("🔢 Process ID: \(processInfo.processIdentifier)")
        print("⚙️  Processor Count: \(processInfo.processorCount)")
        print("💾 Physical Memory: \(String(format: "%.2f", memoryInfo.physicalMemoryGB)) GB")
        
        #if os(macOS) || os(iOS)
        print("📦 OS Version: \(processInfo.operatingSystemVersionString)")
        #endif
        
        print()
        print("Environment Variables:")
        let importantVars = ["PATH", "HOME", "USER", "SHELL", "LANG"]
        for varName in importantVars {
            if let value = processInfo.environment[varName] {
                let truncated = value.count > 50 ? String(value.prefix(50)) + "..." : value
                print("  • \(varName): \(truncated)")
            }
        }
    }
    
    public func toJSON() -> String {
        let data: [String: Any] = [
            "platform": platform.name,
            "architecture": architecture,
            "hostName": processInfo.hostName,
            "userName": processInfo.userName,
            "processId": processInfo.processIdentifier,
            "processorCount": processInfo.processorCount,
            "physicalMemoryGB": memoryInfo.physicalMemoryGB
        ]
        
        if let jsonData = try? JSONSerialization.data(withJSONObject: data, options: .prettyPrinted),
           let jsonString = String(data: jsonData, encoding: .utf8) {
            return jsonString
        }
        return "{}"
    }
}
