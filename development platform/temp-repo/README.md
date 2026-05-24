# Cross-Platform Swift Application

A Swift application demonstrating cross-platform development for macOS, iOS, Linux, and Windows.

## Features

- Platform detection and system information
- Cross-platform file operations
- Command-line interface with ArgumentParser
- Conditional compilation for platform-specific code
- Unit tests

## Project Structure

```
swift-cross-platform/
├── Package.swift              # Swift Package Manager manifest
├── Sources/
│   ├── App/
│   │   └── main.swift        # CLI application entry point
│   └── Core/
│       ├── Platform.swift     # Platform detection
│       ├── SystemInfo.swift   # System information
│       └── FileManager+Extensions.swift
└── Tests/
    └── CoreTests/
        └── PlatformTests.swift
```

## Build

```bash
swift build
```

## Run

Display system information:
```bash
swift run cross-platform info
```

List files in current directory:
```bash
swift run cross-platform file-ops
```

Create a test file:
```bash
swift run cross-platform file-ops --create
```

Echo text:
```bash
swift run cross-platform echo "Hello, World!"
```

Echo text in uppercase:
```bash
swift run cross-platform echo "Hello, World!" --uppercase
```

## Test

```bash
swift test
```

## Platform Support

- ✅ macOS 13+
- ✅ iOS 16+
- ✅ Linux (Ubuntu, Debian, etc.)
- ✅ Windows 10+

## Cross-Platform Techniques

### Conditional Compilation
```swift
#if os(macOS)
// macOS-specific code
#elseif os(Linux)
// Linux-specific code
#elseif os(Windows)
// Windows-specific code
#endif
```

### Architecture Detection
```swift
#if arch(x86_64)
// Intel 64-bit
#elseif arch(arm64)
// Apple Silicon / ARM 64-bit
#endif
```

### Platform Abstraction
The `Core` library provides platform-agnostic APIs that work consistently across all supported platforms.

## Dependencies

- [swift-argument-parser](https://github.com/apple/swift-argument-parser) - Command-line argument parsing

## Building for Specific Platforms

### macOS
```bash
swift build -c release
```

### Linux (using Docker)
```bash
docker run --rm -v "$PWD:/workspace" -w /workspace swift:latest swift build
```

### Windows
Requires Swift for Windows toolchain from swift.org
```bash
swift build -c release
```
