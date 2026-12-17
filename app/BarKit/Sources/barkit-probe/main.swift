import BarKit
import Foundation

// barkit-probe <raw 8-bit grey or rgb24 file> <width> <height> [hands-x hands-y torso-length]
// Prints: centre x, centre y (pixels from top-left), radius (pixels), score.
let arguments = CommandLine.arguments
guard arguments.count == 4 || arguments.count == 7, let width = Int(arguments[2]), let height = Int(arguments[3]),
      let data = FileManager.default.contents(atPath: arguments[1]),
      data.count == width * height || data.count == width * height * 3 else {
    print("usage: barkit-probe <raw grey or rgb24 file> <width> <height>")
    exit(64)
}
let bytes = [UInt8](data)
var detector = PlateDetector()
if let s = ProcessInfo.processInfo.environment["MIN_SCORE"], let v = Double(s) { detector.minScore = v }
if let s = ProcessInfo.processInfo.environment["MIN_GRAD"], let v = Double(s) { detector.minGradient = v }
if let s = ProcessInfo.processInfo.environment["SAME"], let v = Double(s) { detector.minSameContrast = v }
if let s = ProcessInfo.processInfo.environment["EDGE_SHARE"], let v = Double(s) { detector.edgeShare = v }
// Optional hint, as the app gives it: hands x, hands y (pixels from top-left), torso length (pixels).
var search: PlateSearch?
if arguments.count == 7, let hx = Double(arguments[4]), let hy = Double(arguments[5]), let torso = Double(arguments[6]) {
    let t = torso / Double(height)
    search = PlateSearch(x: hx / Double(width), y: 1 - hy / Double(height), reach: 0.5 * t, minRadius: 0.2 * t, maxRadius: 0.7 * t)
}
let plate = bytes.count == width * height
    ? detector.detect(in: GrayImage(width: width, height: height, pixels: bytes), search: search)
    : detector.detect(in: RGBImage(width: width, height: height, pixels: bytes), search: search)
if let plate {
    print(Int(plate.x * Double(width)), Int((1 - plate.y) * Double(height)), Int(plate.radius * Double(height)), String(format: "%.2f", plate.score))
} else {
    print("none")
}
