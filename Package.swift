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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.1.0/Bodyfit.xcframework.zip",
            checksum: "31f3f6dac5f4a562e55eb76faadf354d7d077b36a0afdafe61ceabb188b0d9d9"
        )
    ]
)
