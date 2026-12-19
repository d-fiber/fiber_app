// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "fiber_app",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "fiber-app", targets: ["fiber_app"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "fiber_app",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            linkerSettings: [
                .linkedFramework("CoreHaptics")
            ]
        )
    ]
)
