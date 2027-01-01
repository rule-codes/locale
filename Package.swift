// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "locale",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Locale", targets: ["Locale"]),
        .library(name: "Locale Dependency", targets: ["Locale Dependency"]),
    ],
    traits: [
        .trait(name: "Dependency", description: "Locale Dependency: the keys `locale` and `preferredLocales` of the dependency values")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-639", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-15924", branch: "main"),
        .package(url: "https://github.com/rule-codes/dependency", branch: "main"),
        .package(url: "https://github.com/rule-codes/environment", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Locale",
            dependencies: [
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "ISO 639", package: "iso-639"),
                .product(name: "ISO 3166-1", package: "iso-3166-1"),
                .product(name: "ISO 15924", package: "iso-15924"),
            ]
        ),
        .target(
            name: "Locale Dependency",
            dependencies: [
                .target(name: "Locale"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["Dependency"])),
                .product(name: "Environment", package: "environment", condition: .when(traits: ["Dependency"])),
                .product(name: "Dependency", package: "dependency", condition: .when(traits: ["Dependency"])),
            ],
            path: "Sources/Locale Dependency"
        ),
        .testTarget(
            name: "Locale Dependency Tests",
            dependencies: [
                .target(name: "Locale"),
                .target(name: "Locale Dependency"),
                .product(name: "Environment", package: "environment", condition: .when(traits: ["Dependency"])),
                .product(name: "Dependency Test Support", package: "dependency", condition: .when(traits: ["Dependency"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Dependency"])),
            ],
            path: "Tests/Locale Dependency Tests"
        ),
        .testTarget(
            name: "Locale Tests",
            dependencies: [
                .target(name: "Locale"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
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
