// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Bodyfit",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "Bodyfit", targets: ["Bodyfit"])
    ],
    targets: [
        .binaryTarget(
            name: "Bodyfit",
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.5.0/Bodyfit.xcframework.zip",
            checksum: "4d840819645b9f1d679b30f5a079a7a0a6f6c29a86c1b26c99305c087996c89a"
        )
    ]
)
