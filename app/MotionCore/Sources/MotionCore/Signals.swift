/// Turns a pose into the one-dimensional signal the rep detector reads.
/// Shared by the iPhone app and the clip analyzer so both count identically.
public enum HipSignal {
    /// Joints below this confidence are treated as not seen.
    public static let minConfidence = 0.3

    /// Mean height of the hips that pass the confidence gate, in normalised
    /// image units (0 = bottom of the picture, 1 = top). Nil when neither hip is seen.
    public static func height(in pose: PoseFrame, minConfidence: Double = HipSignal.minConfidence) -> Double? {
        let hips = [Joint.leftHip, .rightHip].compactMap { pose.joint($0, minConfidence: minConfidence) }
        guard !hips.isEmpty else { return nil }
        return hips.reduce(0) { $0 + $1.y } / Double(hips.count)
    }

    /// Squat-style rep detection on hip height. Placeholder thresholds: they
    /// assume the body fills most of the frame, and are to be tuned on real clips (VAL-003).
    public static let squatConfig = RepDetector.Config(
        start: .top,
        departThreshold: 0.04,
        returnThreshold: 0.02,
        minRangeOfMotion: 0.10,
        pauseBand: 0.01
    )
}

/// Where the bar is, estimated from the hands that hold it. This is a stand-in
/// for tracking the bar itself: it is right only while both hands are on the bar,
/// and it cannot scale to metres because no plate is measured (ADR-005).
public struct BarEstimate: Sendable, Codable, Equatable {
    public var x: Double
    public var y: Double
    /// False when only one wrist was seen, so the point is that wrist rather than the midpoint.
    public var bothHands: Bool
}

public enum BarSignal {
    /// Midpoint of the wrists in normalised image units. Nil when neither wrist passes the gate.
    public static func position(in pose: PoseFrame, minConfidence: Double = HipSignal.minConfidence) -> BarEstimate? {
        let wrists = [Joint.leftWrist, .rightWrist].compactMap { pose.joint($0, minConfidence: minConfidence) }
        guard !wrists.isEmpty else { return nil }
        let count = Double(wrists.count)
        return BarEstimate(x: wrists.reduce(0) { $0 + $1.x } / count, y: wrists.reduce(0) { $0 + $1.y } / count, bothHands: wrists.count == 2)
    }

    /// Deadlift-style rep detection on bar height: starts low, first phase lifts. Placeholder thresholds.
    public static let deadliftConfig = RepDetector.Config(
        start: .bottom,
        departThreshold: 0.04,
        returnThreshold: 0.02,
        minRangeOfMotion: 0.10,
        pauseBand: 0.01
    )
}

/// Body-size yardstick, so distances can be compared between clips framed differently.
public enum BodyScale {
    /// Neck-to-hip length in units of picture height. `aspect` is picture width over height.
    public static func torsoLength(in pose: PoseFrame, aspect: Double, minConfidence: Double = HipSignal.minConfidence) -> Double? {
        guard let neck = pose.joint(.neck, minConfidence: minConfidence),
              let root = pose.joint(.root, minConfidence: minConfidence) else { return nil }
        let dx = (neck.x - root.x) * aspect, dy = neck.y - root.y
        return (dx * dx + dy * dy).squareRoot()
    }
}

/// The bar's track over a set.
public struct BarPath: Sendable {
    public private(set) var points: [(time: Double, x: Double, y: Double)] = []
    private var torsoLengths: [Double] = []

    public init() {}

    public mutating func add(time: Double, bar: BarEstimate?, torsoLength: Double?) {
        if let bar { points.append((time, bar.x, bar.y)) }
        if let torsoLength { torsoLengths.append(torsoLength) }
    }

    /// Sideways travel of the bar during a rep, as a share of torso length
    /// (0 = perfectly vertical path). Nil without enough tracking to say.
    public func horizontalDrift(during rep: Rep, aspect: Double) -> Double? {
        let xs = points.filter { $0.time >= rep.startTime && $0.time <= rep.endTime }.map(\.x)
        guard xs.count >= 5, let low = xs.min(), let high = xs.max(), !torsoLengths.isEmpty else { return nil }
        let torso = torsoLengths.sorted()[torsoLengths.count / 2]
        guard torso > 0 else { return nil }
        return (high - low) * aspect / torso
    }
}

/// Works out from the pose whether the lifter is filmed from the side.
public enum ViewEstimate {
    /// Side-on when the shoulders sit nearly on top of each other in the picture:
    /// their sideways gap is under this share of torso length.
    public static let maxShoulderGapForSide = 0.35

    /// `.unknown` when the shoulders or torso cannot be seen well enough to say.
    public static func view(of pose: PoseFrame, aspect: Double, minConfidence: Double = HipSignal.minConfidence) -> CameraView {
        guard let left = pose.joint(.leftShoulder, minConfidence: minConfidence),
              let right = pose.joint(.rightShoulder, minConfidence: minConfidence),
              let torso = BodyScale.torsoLength(in: pose, aspect: aspect, minConfidence: minConfidence), torso > 0 else { return .unknown }
        return abs(left.x - right.x) * aspect / torso <= maxShoulderGapForSide ? .side : .front
    }
}
