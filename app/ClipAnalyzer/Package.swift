// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ClipAnalyzer",
    platforms: [.macOS(.v14)],
    dependencies: [.package(path: "../MotionCore"), .package(path: "../PoseKit"), .package(path: "../BarKit")],
    targets: [.executableTarget(name: "ClipAnalyzer", dependencies: ["MotionCore", "PoseKit", "BarKit"])]
)
