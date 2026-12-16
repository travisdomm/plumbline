import CoreVideo
import ImageIO
import MotionCore
import Vision

/// Apple Vision 2D body pose behind the engine's own keypoint schema (ADR-002).
/// Reads body joints only: face and hand landmarks are never requested (REQ-N-007).
public final class VisionPoseProvider {
    private let request = VNDetectHumanBodyPoseRequest()

    public init() {}

    /// Detects the most prominent person in an upright frame. Returns a frame
    /// with no joints when nobody is found; throws only when Vision itself fails.
    public func pose(in pixelBuffer: CVPixelBuffer, time: Double, orientation: CGImagePropertyOrientation = .up) throws -> PoseFrame {
        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: orientation, options: [:])
        try handler.perform([request])

        var joints: [MotionCore.Joint: Keypoint] = [:]
        if let observation = request.results?.first {
            let points = try observation.recognizedPoints(.all)
            for (name, joint) in VisionPoseProvider.jointMap {
                if let point = points[name] {
                    joints[joint] = Keypoint(x: Double(point.location.x), y: Double(point.location.y), confidence: Double(point.confidence))
                }
            }
        }
        return PoseFrame(time: time, joints: joints)
    }

    private static let jointMap: [VNHumanBodyPoseObservation.JointName: MotionCore.Joint] = [
        .neck: .neck, .root: .root,
        .leftShoulder: .leftShoulder, .rightShoulder: .rightShoulder,
        .leftElbow: .leftElbow, .rightElbow: .rightElbow,
        .leftWrist: .leftWrist, .rightWrist: .rightWrist,
        .leftHip: .leftHip, .rightHip: .rightHip,
        .leftKnee: .leftKnee, .rightKnee: .rightKnee,
        .leftAnkle: .leftAnkle, .rightAnkle: .rightAnkle,
    ]
}

/// Bones drawn by every skeleton overlay, so the app and the analyzer match.
public let skeletonBones: [(MotionCore.Joint, MotionCore.Joint)] = [
    (.neck, .leftShoulder), (.neck, .rightShoulder),
    (.leftShoulder, .leftElbow), (.leftElbow, .leftWrist),
    (.rightShoulder, .rightElbow), (.rightElbow, .rightWrist),
    (.neck, .root), (.root, .leftHip), (.root, .rightHip),
    (.leftHip, .leftKnee), (.leftKnee, .leftAnkle),
    (.rightHip, .rightKnee), (.rightKnee, .rightAnkle),
]
