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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.0.0/Bodyfit.xcframework.zip",
            checksum: "f776cf2c02dd9158d5c41bff41d34a15b2be8597b92ddbd405931da956069052"
        )
    ]
)
