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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.4.1/Bodyfit.xcframework.zip",
            checksum: "fd02b2f2542f6ca1944d5b0f6ffe09bd9a4c8a051ec86f100d3c7e52d66083a7"
        )
    ]
)
