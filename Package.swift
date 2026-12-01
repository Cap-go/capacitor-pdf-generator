// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorPdfGenerator",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorPdfGenerator",
            targets: ["PdfGeneratorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "PdfGeneratorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/PdfGeneratorPlugin"),
        .testTarget(
            name: "PdfGeneratorPluginTests",
            dependencies: ["PdfGeneratorPlugin"],
            path: "ios/Tests/PdfGeneratorPluginTests")
    ]
)
