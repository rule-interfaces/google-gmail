// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "google-gmail",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Google Gmail", targets: ["Google Gmail"]),
        .library(name: "Google Gmail HTTP Client", targets: ["Google Gmail HTTP Client"]),
        .library(name: "Google Gmail Test Support", targets: ["Google Gmail Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Google Gmail HTTP Client: Gmail's origin and the access token over http-client"),
        .trait(name: "Generator", description: "Google Gmail Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/google-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/google-discovery",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Google Gmail Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Google", package: "google-publications"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Google Gmail",
            dependencies: [
                .target(name: "Google Gmail Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Google Gmail HTTP Client",
            dependencies: [
                .target(name: "Google Gmail"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Google Gmail Test Support",
            dependencies: [
                .target(name: "Google Gmail")
            ]
        ),
        .executableTarget(
            name: "Google Gmail Generator",
            dependencies: [
                .product(name: "Google Discovery Command", package: "google-discovery", condition: .when(traits: ["Generator"])),
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"])),
            ]
        ),
        .testTarget(
            name: "Google Gmail Tests",
            dependencies: [
                .target(name: "Google Gmail"),
                .target(name: "Google Gmail HTTP Client"),
                .target(name: "Google Gmail Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "Google Gmail Test Support Tests",
            dependencies: [
                .target(name: "Google Gmail"),
                .target(name: "Google Gmail Test Support"),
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
