// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftSDAIap242ed4",
    platforms: [
      .macOS(.v26),
      .iOS(.v26),
      .visionOS(.v26)
    ],
    products: [
        .library(
            name: "SwiftSDAIap242ed4",
            targets: ["SwiftSDAIap242ed4"]
        ),
    ],
    dependencies: [
      .package(url: "https://github.com/tsun7170/SwiftSDAIcore", from: "2.3.0"),

    ],
    targets: [
        .target(
            name: "SwiftSDAIap242ed4",
            dependencies: ["SwiftSDAIcore"],
            swiftSettings: [
              .swiftLanguageMode(.v6)
            ]
        ),
        .testTarget(
            name: "SwiftSDAIap242ed4Tests",
            dependencies: ["SwiftSDAIap242ed4"]
        ),
    ]
)
