// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "skip",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Skip", targets: ["Skip"]),
        .library(name: "Skip Test Support", targets: ["Skip Test Support"]),
    ],
    targets: [
        .target(name: "Skip"),
        .target(
            name: "Skip Test Support",
            dependencies: [.target(name: "Skip")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Skip Tests",
            dependencies: [.target(name: "Skip"), .target(name: "Skip Test Support")],
            path: "Tests/Skip Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)
for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
