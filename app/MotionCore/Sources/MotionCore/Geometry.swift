import Foundation

public enum Geometry {
    /// Interior angle at `vertex` formed by `a` and `b`, in degrees (0...180).
    /// Returns nil when either arm has zero length.
    public static func angle(_ a: Keypoint, vertex: Keypoint, _ b: Keypoint) -> Double? {
        let ax = a.x - vertex.x, ay = a.y - vertex.y
        let bx = b.x - vertex.x, by = b.y - vertex.y
        let lengths = (ax * ax + ay * ay).squareRoot() * (bx * bx + by * by).squareRoot()
        guard lengths > 0 else { return nil }
        let cosine = max(-1, min(1, (ax * bx + ay * by) / lengths))
        return acos(cosine) * 180 / .pi
    }

    /// Angle of the segment `from` -> `to` away from vertical, in degrees
    /// (0 = upright, 90 = horizontal). Nil for a zero-length segment.
    public static func leanFromVertical(from: Keypoint, to: Keypoint) -> Double? {
        let dx = to.x - from.x, dy = to.y - from.y
        guard dx != 0 || dy != 0 else { return nil }
        return atan2(abs(dx), abs(dy)) * 180 / .pi
    }
}

/// First-order low-pass filter with a time constant, so the result does not
/// depend on frame rate. Deterministic: same samples in, same values out.
public struct LowPassFilter: Sendable {
    public let timeConstant: Double
    private var state: (time: Double, value: Double)?

    public init(timeConstant: Double) {
        self.timeConstant = timeConstant
    }

    public mutating func update(time: Double, value: Double) -> Double {
        guard let previous = state, timeConstant > 0, time > previous.time else {
            state = (time, value)
            return value
        }
        let alpha = 1 - exp(-(time - previous.time) / timeConstant)
        let filtered = previous.value + alpha * (value - previous.value)
        state = (time, filtered)
        return filtered
    }
}
