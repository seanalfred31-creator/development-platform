# Cross-Platform Swift Pro

An advanced cross-platform Swift application with networking, logging, async/await, and performance benchmarking.

## Features

### Core Features
- ✅ Platform detection (macOS, iOS, Linux, Windows)
- ✅ Detailed system information with JSON export
- ✅ Advanced file operations (recursive listing, copy, delete)
- ✅ Network connectivity monitoring
- ✅ HTTP client with async/await
- ✅ Process execution
- ✅ Structured logging with swift-log
- ✅ Performance benchmarking
- ✅ Unit tests

### Advanced Capabilities
- Async/await for modern concurrency
- SwiftNIO for high-performance networking
- Structured logging with multiple levels
- Network monitoring with real-time updates
- JSON serialization and pretty printing
- Cross-platform process execution
- Memory and CPU benchmarking

## Project Structure

```
swift-cross-platform-pro/
├── Package.swift
├── README.md
├── Sources/
│   ├── App/
│   │   └── main.swift              # CLI with ArgumentParser
│   └── Core/
│       ├── Platform.swift           # Platform detection
│       ├── SystemInfo.swift         # System information
│       ├── FileManager+Extensions.swift
│       ├── NetworkMonitor.swift     # Network monitoring
│       ├── HTTPClient.swift         # Async HTTP client
│       ├── Logger.swift             # Structured logging
│       └── ProcessRunner.swift      # Process execution
└── Tests/
    └── CoreTests/
        └── PlatformTests.swift
```

## Installation

```bash
cd swift-cross-platform-pro
swift build
```

## Usage

### System Information
```bash
# Display detailed system info
swift run CrossPlatformPro info

# Export as JSON
swift run CrossPlatformPro info --json
```

### File Operations
```bash
# List files in current directory
swift run CrossPlatformPro file-ops

# List files recursively
swift run CrossPlatformPro file-ops --recursive

# Create a test file
swift run CrossPlatformPro file-ops --create

# Copy a file
swift run CrossPlatformPro file-ops --copy source.txt --to destination.txt
```

### Network Operations
```bash
# Check network status
swift run CrossPlatformPro network

# Monitor network changes in real-time
swift run CrossPlatformPro network --monitor
```

### HTTP Client
```bash
# Fetch a URL
swift run CrossPlatformPro http "https://api.github.com/users/apple"

# Fetch and pretty-print JSON
swift run CrossPlatformPro http "https://api.github.com/users/apple" --json
```

### Process Execution
```bash
# Run a system command (macOS/Linux)
swift run CrossPlatformPro process echo "Hello, World!"

# List directory (cross-platform)
swift run CrossPlatformPro process ls -la
```

### Benchmarks
```bash
# Run performance benchmarks
swift run CrossPlatformPro benchmark
```

## Testing

```bash
swift test
```

## Dependencies

- [swift-argument-parser](https://github.com/apple/swift-argument-parser) - CLI argument parsing
- [swift-log](https://github.com/apple/swift-log) - Structured logging
- [swift-nio](https://github.com/apple/swift-nio) - High-performance networking

## Platform Support

- ✅ macOS 13+
- ✅ iOS 16+
- ✅ Linux (Ubuntu, Debian, etc.)
- ✅ Windows 10+

## Advanced Features

### Async/Await
Modern Swift concurrency for HTTP operations:
```swift
let client = HTTPClient()
let result = try await client.fetch(url: "https://example.com")
```

### Structured Logging
Multiple log levels with timestamps:
```swift
let logger = AppLogger.shared
logger.info("Application started")
logger.warning("Low memory")
logger.error("Connection failed")
```

### Network Monitoring
Real-time network status updates:
```swift
let monitor = NetworkMonitor()
monitor.startMonitoring { isConnected in
    print("Network: \(isConnected)")
}
```

### Performance Benchmarking
Built-in benchmarks for:
- File I/O operations
- CPU-intensive tasks
- Memory allocation

## Building for Production

```bash
# Release build
swift build -c release

# Executable location
.build/release/CrossPlatformPro
```

## Cross-Platform Notes

### Windows
- Uses `cmd.exe` for process execution
- Color output depends on terminal support

### Linux
- Requires Swift 5.9+ toolchain
- Network monitoring may have limited functionality

### macOS/iOS
- Full feature support
- Network framework for connectivity monitoring
