// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "append",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Append", targets: ["Append"]),
        .library(name: "Append Test Support", targets: ["Append Test Support"]),
    ],
    targets: [
        .target(name: "Append"),
        .target(
            name: "Append Test Support",
            dependencies: [.target(name: "Append")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Append Tests",
            dependencies: [.target(name: "Append"), .target(name: "Append Test Support")],
            path: "Tests/Append Tests"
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
