// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "JustUTC",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(name: "JustUTC"),
        .testTarget(name: "JustUTCTests", dependencies: ["JustUTC"]),
    ]
)
