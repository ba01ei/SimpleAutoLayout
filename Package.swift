// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "SimpleAutoLayout",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "SimpleAutoLayout",
            targets: ["SimpleAutoLayout"]
        )
    ],
    targets: [
        .target(
            name: "SimpleAutoLayout",
            path: "SimpleAutoLayout",
            exclude: [
                "Info.plist",
                "SimpleAutoLayout.h"
            ]
        ),
        .testTarget(
            name: "SimpleAutoLayoutTests",
            dependencies: ["SimpleAutoLayout"],
            path: "SimpleAutoLayoutTests",
            exclude: [
                "Info.plist"
            ]
        )
    ]
)
