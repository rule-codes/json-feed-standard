// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "jsonfeed-org-json-feed",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Jsonfeed JSON Feed",
            targets: ["Jsonfeed JSON Feed"]
        ),
        .library(
            name: "Jsonfeed JSON Feed Foundation Integration",
            targets: ["Jsonfeed JSON Feed Foundation Integration"]
        ),
    ],
    traits: [
        .trait(
            name: "Foundation",
            description: "Codable conformances of the JSON Feed types (Jsonfeed JSON Feed Foundation Integration)"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/calendar", branch: "main", traits: ["Gregorian"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Jsonfeed JSON Feed",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Jsonfeed JSON Feed Foundation Integration",
            dependencies: [
                .target(name: "Jsonfeed JSON Feed"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "Calendar Gregorian", package: "calendar"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(
                    name: "IETF RFC 3986 Foundation Integration",
                    package: "ietf-rfc-3986"
                ),
                .product(
                    name: "IETF RFC 5322 Foundation Integration",
                    package: "ietf-rfc-5322"
                ),
            ]
        ),
        .testTarget(
            name: "Jsonfeed JSON Feed Tests",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "Jsonfeed JSON Feed"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "Jsonfeed JSON Feed Foundation Integration Tests",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "Jsonfeed JSON Feed"),
                .target(name: "Jsonfeed JSON Feed Foundation Integration"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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
