// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "PoseKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "PoseKit", targets: ["PoseKit"])],
    dependencies: [.package(path: "../MotionCore")],
    targets: [.target(name: "PoseKit", dependencies: ["MotionCore"])]
)
