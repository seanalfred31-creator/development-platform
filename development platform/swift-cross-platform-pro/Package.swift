// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CrossPlatformPro",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .linux,
        .windows
    ],
    products: [
        .executable(name: "CrossPlatformPro", targets: ["App"]),
        .library(name: "Core", targets: ["Core"])
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.3.0"),
        .package(url: "https://github.com/apple/swift-log", from: "1.5.0"),
        .package(url: "https://github.com/apple/swift-nio", from: "2.62.0")
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [
                "Core",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
                .product(name: "Logging", package: "swift-log")
            ]
        ),
        .target(
            name: "Core",
            dependencies: [
                .product(name: "Logging", package: "swift-log"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "NIOPosix", package: "swift-nio")
            ]
        ),
        .testTarget(
            name: "CoreTests",
            dependencies: ["Core"]
        )
    ]
)
