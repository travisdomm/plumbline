import BarKit
import Foundation

// barkit-probe <raw 8-bit grey file> <width> <height>
// Prints: centre x, centre y (pixels from top-left), radius (pixels), score.
let arguments = CommandLine.arguments
guard arguments.count == 4, let width = Int(arguments[2]), let height = Int(arguments[3]),
      let data = FileManager.default.contents(atPath: arguments[1]), data.count == width * height else {
    print("usage: barkit-probe <raw grey file> <width> <height>")
    exit(64)
}
if let plate = PlateDetector().detect(in: GrayImage(width: width, height: height, pixels: [UInt8](data))) {
    print(Int(plate.x * Double(width)), Int((1 - plate.y) * Double(height)), Int(plate.radius * Double(height)), String(format: "%.2f", plate.score))
} else {
    print("none")
}
