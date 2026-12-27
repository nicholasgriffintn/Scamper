// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Scamper",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(name: "Scamper", dependencies: ["ScamperKit"]),
        .target(name: "ScamperKit"),
        .testTarget(name: "ScamperKitTests", dependencies: ["ScamperKit"])
    ]
)
