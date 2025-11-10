// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "ValidationKit",
    platforms: [.macOS(.v14), .iOS(.v17), .tvOS(.v17), .watchOS(.v10)],
    products: [
        // Core validation library
        .library(
            name: "ValidationKit",
            targets: ["ValidationKit"]
        ),

        // SwiftUI integration layer
        .library(
            name: "ValidationUI",
            targets: ["ValidationUI"]
        ),
    ],
    targets: [
        // MARK: - Core Validation Logic
        .target(
            name: "ValidationKit"
        ),
        .testTarget(
            name: "ValidationKitTests",
            dependencies: ["ValidationKit"]
        ),

        // MARK: - SwiftUI Layer
        .target(
            name: "ValidationUI",
            dependencies: ["ValidationKit"],
            path: "Sources/ValidationUI"
        ),
        .testTarget(
            name: "ValidationUITests",
            dependencies: ["ValidationUI"],
            path: "Tests/ValidationUITests"
        )
    ]
)

