// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "YSGif",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "YSGif",
            targets: ["YSGif"]),
    ],
    targets: [
        .target(
            name: "YSGif"),
        .testTarget(
            name: "YSGifTests",
            dependencies: ["YSGif"],
            resources: [.process("Resources")]
        ),
    ]
)
