// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "BarKit",
    products: [.library(name: "BarKit", targets: ["BarKit"])],
    targets: [
        .target(name: "BarKit"),
        // Development tool: run the detector on one raw greyscale frame.
        .executableTarget(name: "barkit-probe", dependencies: ["BarKit"]),
        .testTarget(name: "BarKitTests", dependencies: ["BarKit"]),
    ]
)
