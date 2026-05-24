import Foundation

public enum Platform {
    case macOS
    case iOS
    case linux
    case windows
    case unknown
    
    public static var current: Platform {
        #if os(macOS)
        return .macOS
        #elseif os(iOS)
        return .iOS
        #elseif os(Linux)
        return .linux
        #elseif os(Windows)
        return .windows
        #else
        return .unknown
        #endif
    }
    
    public var name: String {
        switch self {
        case .macOS: return "macOS"
        case .iOS: return "iOS"
        case .linux: return "Linux"
        case .windows: return "Windows"
        case .unknown: return "Unknown"
        }
    }
    
    public var emoji: String {
        switch self {
        case .macOS: return "🍎"
        case .iOS: return "📱"
        case .linux: return "🐧"
        case .windows: return "🪟"
        case .unknown: return "❓"
        }
    }
    
    public var supportsColor: Bool {
        #if os(Windows)
        return ProcessInfo.processInfo.environment["TERM"] != nil
        #else
        return true
        #endif
    }
}
