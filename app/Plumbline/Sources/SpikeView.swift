import AVFoundation
import MotionCore
import SwiftUI

struct SpikeView: View {
    @StateObject private var camera = CameraModel()

    var body: some View {
        VStack(spacing: 0) {
            // Camera picture with the skeleton. Nothing else is drawn over the lifter.
            ZStack(alignment: .top) {
                CameraPreview(session: camera.session)
                SkeletonOverlay(frame: camera.frame, imageSize: camera.imageSize)
                HStack {
                    Label(camera.isTracking ? "Tracking" : "Step into frame", systemImage: camera.isTracking ? "figure.stand" : "eye.slash")
                        .padding(10)
                        .background(.black.opacity(0.6), in: Capsule())
                        .foregroundStyle(camera.isTracking ? .green : .yellow)
                    Spacer()
                    Button { camera.flipCamera() } label: {
                        Image(systemName: "arrow.triangle.2.circlepath.camera").font(.title2).frame(width: 60, height: 60)
                    }
                    .background(.black.opacity(0.6), in: Circle())
                    .foregroundStyle(.white)
                }
                .padding()
                if camera.cameraDenied {
                    Text("Camera access is off. Turn it on in Settings to track your lifts.")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxHeight: .infinity)
                }
            }
            .clipped()

            // Readout panel below the picture. HF-003: one large number readable from across the room.
            HStack(alignment: .center, spacing: 16) {
                Text("\(camera.reps.count)")
                    .font(.system(size: 130, weight: .heavy, design: .rounded))
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .frame(minWidth: 110)
                VStack(alignment: .leading, spacing: 6) {
                    if let last = camera.reps.last {
                        Text(String(format: "down %.1fs", last.eccentric))
                        Text(String(format: "hold %.1fs", last.pause))
                        Text(String(format: "up %.1fs", last.concentric))
                        Text(String(format: "under tension %.1fs", SetSummary(reps: camera.reps).timeUnderTension))
                            .font(.footnote.monospacedDigit())
                            .foregroundStyle(.gray)
                    } else {
                        Text("reps").foregroundStyle(.gray)
                    }
                }
                .font(.title3.monospacedDigit())
                Spacer()
                Button("Reset") { camera.resetSet() }
                    .font(.title3.bold())
                    .frame(width: 96, height: 60)
                    .background(.white.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
            }
            .foregroundStyle(.white)
            .padding(.horizontal)
            .frame(height: 170)
        }
        .background(.black)
        .onAppear { camera.start() }
    }
}

/// Draws the skeleton over the aspect-fill camera preview.
struct SkeletonOverlay: View {
    let frame: PoseFrame?
    let imageSize: CGSize

    private static let bones: [(MotionCore.Joint, MotionCore.Joint)] = [
        (.neck, .leftShoulder), (.neck, .rightShoulder),
        (.leftShoulder, .leftElbow), (.leftElbow, .leftWrist),
        (.rightShoulder, .rightElbow), (.rightElbow, .rightWrist),
        (.neck, .root), (.root, .leftHip), (.root, .rightHip),
        (.leftHip, .leftKnee), (.leftKnee, .leftAnkle),
        (.rightHip, .rightKnee), (.rightKnee, .rightAnkle),
    ]

    var body: some View {
        Canvas { context, size in
            guard let frame, imageSize.width > 0, imageSize.height > 0 else { return }
            // Same mapping as AVLayerVideoGravity.resizeAspectFill.
            let scale = max(size.width / imageSize.width, size.height / imageSize.height)
            let offsetX = (size.width - imageSize.width * scale) / 2
            let offsetY = (size.height - imageSize.height * scale) / 2
            func point(_ joint: MotionCore.Joint) -> CGPoint? {
                guard let k = frame.joint(joint, minConfidence: CameraModel.minConfidence) else { return nil }
                // Vision's origin is bottom-left; the screen's is top-left.
                return CGPoint(x: offsetX + k.x * imageSize.width * scale, y: offsetY + (1 - k.y) * imageSize.height * scale)
            }
            for (a, b) in SkeletonOverlay.bones {
                guard let start = point(a), let end = point(b) else { continue }
                var path = Path()
                path.move(to: start)
                path.addLine(to: end)
                context.stroke(path, with: .color(.green), lineWidth: 4)
            }
            for joint in MotionCore.Joint.allCases {
                guard let centre = point(joint) else { continue }
                context.fill(Path(ellipseIn: CGRect(x: centre.x - 5, y: centre.y - 5, width: 10, height: 10)), with: .color(.white))
            }
        }
        .allowsHitTesting(false)
    }
}

struct CameraPreview: UIViewRepresentable {
    let session: AVCaptureSession

    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        view.previewLayer.session = session
        view.previewLayer.videoGravity = .resizeAspectFill
        return view
    }

    func updateUIView(_ view: PreviewView, context: Context) {}

    final class PreviewView: UIView {
        override class var layerClass: AnyClass { AVCaptureVideoPreviewLayer.self }
        var previewLayer: AVCaptureVideoPreviewLayer { layer as! AVCaptureVideoPreviewLayer }

        override func layoutSubviews() {
            super.layoutSubviews()
            if let connection = previewLayer.connection, connection.isVideoRotationAngleSupported(90) {
                connection.videoRotationAngle = 90
            }
        }
    }
}
