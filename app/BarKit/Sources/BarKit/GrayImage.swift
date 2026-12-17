/// An 8-bit greyscale picture, rows top to bottom.
public struct GrayImage: Sendable {
    public let width: Int
    public let height: Int
    public var pixels: [UInt8]

    public init(width: Int, height: Int, pixels: [UInt8]) {
        precondition(pixels.count == width * height, "pixel count must match the size")
        self.width = width
        self.height = height
        self.pixels = pixels
    }

    /// Shrinks by a whole factor (box average) so the longer side is at most `maxDimension`.
    public func downscaled(maxDimension: Int) -> GrayImage {
        let factor = (max(width, height) + maxDimension - 1) / maxDimension
        guard factor > 1 else { return self }
        let w = width / factor, h = height / factor
        var out = [UInt8](repeating: 0, count: w * h)
        for y in 0..<h {
            for x in 0..<w {
                var sum = 0
                for dy in 0..<factor {
                    let row = (y * factor + dy) * width + x * factor
                    for dx in 0..<factor { sum += Int(pixels[row + dx]) }
                }
                out[y * w + x] = UInt8(sum / (factor * factor))
            }
        }
        return GrayImage(width: w, height: h, pixels: out)
    }
}

/// An 8-bit colour picture, rows top to bottom, three bytes per pixel: red, green, blue.
public struct RGBImage: Sendable {
    public let width: Int
    public let height: Int
    public var pixels: [UInt8]

    public init(width: Int, height: Int, pixels: [UInt8]) {
        precondition(pixels.count == width * height * 3, "pixel count must match the size")
        self.width = width
        self.height = height
        self.pixels = pixels
    }

    /// The three colour channels as separate greyscale pictures.
    public var channels: [GrayImage] {
        (0..<3).map { channel in
            var plane = [UInt8](repeating: 0, count: width * height)
            for i in 0..<(width * height) { plane[i] = pixels[i * 3 + channel] }
            return GrayImage(width: width, height: height, pixels: plane)
        }
    }
}
