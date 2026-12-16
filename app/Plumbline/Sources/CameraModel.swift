import AVFoundation
import MotionCore
import PoseKit
import SwiftUI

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

    private let queue = DispatchQueue(label: "plumbline.camera")
    private let output = AVCaptureVideoDataOutput()
    private let provider = VisionPoseProvider()
    private var detector = RepDetector(config: HipSignal.squatConfig)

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
            self.detector = RepDetector(config: HipSignal.squatConfig)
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

        // Same provider and signal as the clip analyzer, so both count identically.
        let pose = (try? provider.pose(in: pixelBuffer, time: time)) ?? PoseFrame(time: time, joints: [:])
        let hipHeight = HipSignal.height(in: pose)
        detector.add(time: time, height: hipHeight)
        let reps = detector.reps

        DispatchQueue.main.async {
            self.frame = pose
            self.imageSize = size
            self.isTracking = hipHeight != nil
            if reps.count != self.reps.count { self.reps = reps }
        }
    }
}
