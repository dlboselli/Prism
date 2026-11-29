// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Prism",
    platforms: [
        .iOS("26.0")
    ],
    products: [
        .library(name: "Prism", targets: ["Prism"])
    ],
    targets: [
        .target(
            name: "Prism",
            resources: [
                .process("Resources")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        ),
        .testTarget(
            name: "PrismTests",
            dependencies: ["Prism"],
            exclude: [
                "__Snapshots__"
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
