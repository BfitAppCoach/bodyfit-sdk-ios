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
            url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/download/v1.3.0/Bodyfit.xcframework.zip",
            checksum: "304a68ece5b7ca121c389bfef602d7aaae7a3e408cf5e1b17c3f056859df2c34"
        )
    ]
)
