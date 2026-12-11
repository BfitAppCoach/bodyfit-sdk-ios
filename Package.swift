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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.0.1/Bodyfit.xcframework.zip",
            checksum: "171c4689ef3f2113f9daafa4db0da295c27941b15c6c319a03b4320eb51f57d4"
        )
    ]
)
