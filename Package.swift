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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.2.0/Bodyfit.xcframework.zip",
            checksum: "9cdb51f8de09e0e138c66e8a0f639fffbc7226b78378acbae282f4dccdb0ce4d"
        )
    ]
)
