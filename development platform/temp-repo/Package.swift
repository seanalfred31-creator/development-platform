// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CrossPlatformApp",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .linux,
        .windows
    ],
    products: [
        .executable(name: "CrossPlatformApp", targets: ["App"]),
        .library(name: "CrossPlatformCore", targets: ["Core"])
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.3.0")
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [
                "Core",
                .product(name: "ArgumentParser", package: "swift-argument-parser")
            ]
        ),
        .target(
            name: "Core",
            dependencies: []
        ),
        .testTarget(
            name: "CoreTests",
            dependencies: ["Core"]
        )
    ]
)
