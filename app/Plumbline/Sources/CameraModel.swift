import AVFoundation
import MotionCore
import SwiftUI
import Vision

/// Phase 2 spike: camera -> Apple Vision 2D body pose -> MotionCore rep detector.
/// Nothing is recorded or stored; frames are analysed and dropped.
final class CameraModel: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    @Published var frame: PoseFrame?
    @Published var imageSize: CGSize = .zero
    @Published var reps: [Rep] = []
    @Published var isTracking = false
    @Published var cameraDenied = false
    @Published var position: AVCaptureDevice.Position = .back

    let session = AVCaptureSession()

    /// Joints below this confidence are treated as not seen.
    static let minConfidence = 0.3

    private let queue = DispatchQueue(label: "plumbline.camera")
    private let output = AVCaptureVideoDataOutput()
    private let request = VNDetectHumanBodyPoseRequest()
    private var detector = CameraModel.makeDetector()

    /// Hip height in normalised image units, standing start. Placeholder
    /// thresholds: they assume the body fills most of the frame (VAL-003).
    private static func makeDetector() -> RepDetector {
        RepDetector(config: .init(
            start: .top,
            departThreshold: 0.04,
            returnThreshold: 0.02,
            minRangeOfMotion: 0.10,
            pauseBand: 0.01
        ))
    }

    func start() {
        AVCaptureDevice.requestAccess(for: .video) { granted in
            DispatchQueue.main.async { self.cameraDenied = !granted }
            guard granted else { return }
            self.queue.async {
                self.configure(position: .back)
                self.session.startRunning()
            }
        }
    }

    func flipCamera() {
        let next: AVCaptureDevice.Position = position == .back ? .front : .back
        position = next
        queue.async { self.configure(position: next) }
        resetSet()
    }

    func resetSet() {
        queue.async {
            self.detector = CameraModel.makeDetector()
            DispatchQueue.main.async { self.reps = [] }
        }
    }

    private func configure(position: AVCaptureDevice.Position) {
        session.beginConfiguration()
        defer { session.commitConfiguration() }

        session.sessionPreset = .hd1280x720
        session.inputs.forEach { session.removeInput($0) }
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: position),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else { return }
        session.addInput(input)

        if !session.outputs.contains(output) {
            output.alwaysDiscardsLateVideoFrames = true
            output.setSampleBufferDelegate(self, queue: queue)
            guard session.canAddOutput(output) else { return }
            session.addOutput(output)
        }
        // Deliver upright, preview-matching frames so Vision coordinates map straight onto the screen.
        if let connection = output.connection(with: .video) {
            if connection.isVideoRotationAngleSupported(90) {
                connection.videoRotationAngle = 90
            }
            if connection.isVideoMirroringSupported {
                connection.automaticallyAdjustsVideoMirroring = false
                connection.isVideoMirrored = position == .front
            }
        }
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let time = CMSampleBufferGetPresentationTimeStamp(sampleBuffer).seconds
        let size = CGSize(width: CVPixelBufferGetWidth(pixelBuffer), height: CVPixelBufferGetHeight(pixelBuffer))

        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: .up, options: [:])
        try? handler.perform([request])

        var joints: [MotionCore.Joint: Keypoint] = [:]
        if let observation = request.results?.first,
           let points = try? observation.recognizedPoints(.all) {
            for (name, joint) in CameraModel.jointMap {
                if let point = points[name] {
                    joints[joint] = Keypoint(x: Double(point.location.x), y: Double(point.location.y), confidence: Double(point.confidence))
                }
            }
        }
        let pose = PoseFrame(time: time, joints: joints)

        // Rep signal: mean height of the hips that pass the confidence gate.
        let hips = [MotionCore.Joint.leftHip, .rightHip].compactMap { pose.joint($0, minConfidence: CameraModel.minConfidence) }
        let hipHeight = hips.isEmpty ? nil : hips.reduce(0) { $0 + $1.y } / Double(hips.count)
        detector.add(time: time, height: hipHeight)
        let reps = detector.reps

        DispatchQueue.main.async {
            self.frame = pose
            self.imageSize = size
            self.isTracking = hipHeight != nil
            if reps.count != self.reps.count { self.reps = reps }
        }
    }

    /// Body joints only. Face and hand landmarks are never read (REQ-N-007).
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
