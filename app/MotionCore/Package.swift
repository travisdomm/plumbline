// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MotionCore",
    products: [.library(name: "MotionCore", targets: ["MotionCore"])],
    targets: [
        .target(name: "MotionCore"),
        .testTarget(name: "MotionCoreTests", dependencies: ["MotionCore"], resources: [.copy("Fixtures")]),
    ]
)
