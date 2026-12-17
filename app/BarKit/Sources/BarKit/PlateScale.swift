/// Turns picture distances into metres from the apparent size of a plate of
/// known diameter. Refuses to answer when the plate was seen too rarely or its
/// size was unsteady, since a wrong scale silently corrupts every velocity.
public struct PlateScale: Sendable {
    /// Standard bumper and competition plate diameter, metres. Smaller training plates break this.
    public static let standardDiameter = 0.45

    public private(set) var radii: [Double] = []
    public private(set) var frames = 0

    public init() {}

    public mutating func add(_ detection: PlateDetection?) {
        frames += 1
        if let detection { radii.append(detection.radius) }
    }

    /// Metres per picture height, or nil when the evidence is too thin.
    public func metresPerPictureHeight(plateDiameter: Double = PlateScale.standardDiameter, minShareOfFrames: Double = 0.3, maxSpread: Double = 0.15) -> Double? {
        guard frames > 0, radii.count >= 10, Double(radii.count) / Double(frames) >= minShareOfFrames else { return nil }
        let sorted = radii.sorted()
        let median = sorted[sorted.count / 2]
        let spread = (sorted[sorted.count * 3 / 4] - sorted[sorted.count / 4]) / median
        guard median > 0, spread <= maxSpread else { return nil }
        return plateDiameter / (2 * median)
    }
}
