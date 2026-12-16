/// Body joints the engine reasons about. Face and hand landmarks are
/// deliberately absent (REQ-N-007).
public enum Joint: String, CaseIterable, Sendable, Codable {
    case neck, root
    case leftShoulder, rightShoulder
    case leftElbow, rightElbow
    case leftWrist, rightWrist
    case leftHip, rightHip
    case leftKnee, rightKnee
    case leftAnkle, rightAnkle
}

/// A 2D point in normalised image coordinates, origin bottom-left, y up
/// (the convention Apple Vision uses), with the detector's confidence 0...1.
public struct Keypoint: Sendable, Codable, Equatable {
    public var x: Double
    public var y: Double
    public var confidence: Double

    public init(x: Double, y: Double, confidence: Double) {
        self.x = x
        self.y = y
        self.confidence = confidence
    }
}

public enum CameraView: String, Sendable, Codable {
    case side, front, unknown
}

public struct PoseFrame: Sendable, Codable, Equatable {
    public var time: Double
    public var joints: [Joint: Keypoint]

    public init(time: Double, joints: [Joint: Keypoint]) {
        self.time = time
        self.joints = joints
    }

    /// Returns the joint only if it was detected at or above `minConfidence`.
    public func joint(_ joint: Joint, minConfidence: Double) -> Keypoint? {
        guard let point = joints[joint], point.confidence >= minConfidence else { return nil }
        return point
    }
}
