// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "FreightAIReadiness",
    products: [
        .library(
            name: "FreightAIReadiness",
            targets: ["FreightAIReadiness"]
        ),
    ],
    targets: [
        .target(
            name: "FreightAIReadiness"
        ),
        .testTarget(
            name: "FreightAIReadinessTests",
            dependencies: ["FreightAIReadiness"]
        ),
    ]
)
