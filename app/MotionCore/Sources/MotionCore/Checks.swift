/// Every technique check ends in one of three states. "Not assessed" is a
/// first-class answer, never a failure (REQ-F-011, HF-012).
public enum CheckStatus: Sendable, Codable, Equatable {
    case pass
    case issue(String)
    case notAssessed(String)
}

public struct CheckResult: Sendable, Codable, Equatable {
    public var checkID: String
    public var status: CheckStatus

    public init(checkID: String, status: CheckStatus) {
        self.checkID = checkID
        self.status = status
    }
}

public enum SquatChecks {
    /// Depth: hip crease at or below the top of the knee at the bottom of the
    /// rep, judged from the side on whichever leg faces the camera.
    ///
    /// `margin` is the tolerance in normalised image height. It is a
    /// placeholder until measured pose error is known (VAL-001): a check only
    /// ships when its decision margin exceeds twice that error.
    public static func depth(
        bottomFrame: PoseFrame,
        view: CameraView,
        rep: Rep,
        minConfidence: Double = 0.5,
        margin: Double = 0.01
    ) -> CheckResult {
        let id = "squat.depth"
        guard view == .side else {
            return CheckResult(checkID: id, status: .notAssessed("Depth needs a side view."))
        }
        guard !rep.trackingLost else {
            return CheckResult(checkID: id, status: .notAssessed("Tracking dropped out during this rep."))
        }
        let sides: [(hip: Joint, knee: Joint)] = [(.leftHip, .leftKnee), (.rightHip, .rightKnee)]
        let visible = sides.compactMap { side -> (hip: Keypoint, knee: Keypoint)? in
            guard let hip = bottomFrame.joint(side.hip, minConfidence: minConfidence),
                  let knee = bottomFrame.joint(side.knee, minConfidence: minConfidence) else { return nil }
            return (hip, knee)
        }
        // Use the most confidently seen leg; the far leg is usually occluded in a side view.
        guard let leg = visible.max(by: { min($0.hip.confidence, $0.knee.confidence) < min($1.hip.confidence, $1.knee.confidence) }) else {
            return CheckResult(checkID: id, status: .notAssessed("Hip or knee was not clearly visible."))
        }
        let gap = leg.hip.y - leg.knee.y
        if gap <= -margin { return CheckResult(checkID: id, status: .pass) }
        if gap >= margin { return CheckResult(checkID: id, status: .issue("Hips stayed above the knees.")) }
        return CheckResult(checkID: id, status: .notAssessed("Too close to call at this camera angle."))
    }
}
