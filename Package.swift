// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "GRDBQuery",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "GRDBQuery", targets: ["GRDBQuery"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-forks/groue-GRDB.swift", branch: "main")
    ],
    targets: [
        .target(
            name: "GRDBQuery",
            dependencies: [.product(name: "GRDB", package: "groue-GRDB.swift")]
        ),
        .testTarget(
            name: "GRDBQueryTests",
            dependencies: [
                .target(name: "GRDBQuery"),
                .product(name: "GRDB", package: "groue-GRDB.swift"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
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

// The original's sources stand here unchanged, so they build with the original's settings, which are none. The target
// leaves this list when its sources are replaced.
for target in package.targets where target.name == "GRDBQuery" {
    target.swiftSettings = []
}
