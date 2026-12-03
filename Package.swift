// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorAndroidNavMode",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorAndroidNavMode",
            targets: ["NavModePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "NavModePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/NavModePlugin"),
        .testTarget(
            name: "NavModePluginTests",
            dependencies: ["NavModePlugin"],
            path: "ios/Tests/NavModePluginTests")
    ]
)