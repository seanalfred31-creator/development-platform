import Foundation

public struct SystemInfo {
    public let platform: Platform
    public let architecture: String
    public let processInfo: ProcessInfo
    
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
    }
    
    public func printInfo() {
        print("=== System Information ===")
        print("\(platform.emoji) Platform: \(platform.name)")
        print("🔧 Architecture: \(architecture)")
        print("💻 Host Name: \(processInfo.hostName)")
        print("👤 User Name: \(processInfo.userName)")
        print("🔢 Process ID: \(processInfo.processIdentifier)")
        print("⚙️  Processor Count: \(processInfo.processorCount)")
        
        #if os(macOS) || os(iOS)
        print("📦 OS Version: \(processInfo.operatingSystemVersionString)")
        #endif
        
        print("========================")
    }
}
