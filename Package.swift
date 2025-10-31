// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AppleEcosystemStarter",
    platforms: [.iOS(.v18), .macOS(.v15), .watchOS(.v11), .tvOS(.v18), .visionOS(.v2)],
    products: [
        .library(name: "AppleEcosystemStarter", targets: ["AppleEcosystemStarter"]),
    ],
    targets: [
        .target(name: "AppleEcosystemStarter"),
    ]
)
