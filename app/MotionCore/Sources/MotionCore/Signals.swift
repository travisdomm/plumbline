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
