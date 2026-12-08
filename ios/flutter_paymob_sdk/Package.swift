// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_paymob_sdk",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-paymob-sdk", targets: ["flutter_paymob_sdk"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_paymob_sdk",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "PaymobSDK",
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        // Paymob's native SDK, shipped as a prebuilt dynamic framework
        // (built with library evolution, so .swiftinterface files are present).
        .binaryTarget(
            name: "PaymobSDK",
            path: "Frameworks/PaymobSDK.xcframework"
        ),
    ]
)
