import AVFoundation
import CoreGraphics
import CoreText
import Foundation
import MotionCore
import PoseKit

struct Report: Codable {
    var file: String
    var width: Int
    var height: Int
    var durationSeconds: Double
    var frames: Int
    /// Frames in which Vision found a person at all.
    var framesWithPerson: Int
    /// Frames in which a hip passed the confidence gate, so the rep detector had a signal.
    var framesTracked: Int
    /// Frames on which Vision itself threw. Non-zero means the machine cannot run the model.
    var visionErrorFrames: Int
    var firstVisionError: String?
    var reps: [Rep]
    var timeUnderTension: Double
    var repsWithTrackingLost: Int
    var note = "Rep thresholds are untuned placeholders. Positions are in normalised image units, not metres."

    var summaryText: String {
        let tracked = frames > 0 ? 100 * framesTracked / frames : 0
        var lines = [
            "\(file): \(width)x\(height), \(String(format: "%.1f", durationSeconds)) s, \(frames) frames",
            "person found in \(framesWithPerson) frames; hips tracked in \(framesTracked) (\(tracked)%); Vision errors: \(visionErrorFrames)",
            "reps counted: \(reps.count); time under tension \(String(format: "%.1f", timeUnderTension)) s",
        ]
        for rep in reps {
            lines.append(String(format: "  rep %d  at %.1fs  down %.2fs  hold %.2fs  up %.2fs%@", rep.index, rep.startTime, rep.eccentric, rep.pause, rep.concentric, rep.trackingLost ? "  (tracking lost)" : ""))
        }
        if let firstVisionError { lines.append("first Vision error: \(firstVisionError)") }
        return lines.joined(separator: "\n")
    }
}

enum AnalyzerError: Error {
    case noVideoTrack
    case cannotRead(String)
    case cannotWrite(String)
}

private let pixelFormat: [String: Any] = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]

func analyze(_ input: URL, into outputDirectory: URL) async throws -> Report {
    let asset = AVURLAsset(url: input)
    let tracks = try await asset.loadTracks(withMediaType: .video)
    guard !tracks.isEmpty else { throw AnalyzerError.noVideoTrack }

    // The composition applies the clip's rotation, so every frame arrives upright.
    let composition = try await AVMutableVideoComposition.videoComposition(withPropertiesOf: asset)
    let width = Int(composition.renderSize.width), height = Int(composition.renderSize.height)

    let reader = try AVAssetReader(asset: asset)
    let readerOutput = AVAssetReaderVideoCompositionOutput(videoTracks: tracks, videoSettings: pixelFormat)
    readerOutput.videoComposition = composition
    reader.add(readerOutput)
    guard reader.startReading() else { throw AnalyzerError.cannotRead(String(describing: reader.error)) }

    let name = input.deletingPathExtension().lastPathComponent
    let videoURL = outputDirectory.appendingPathComponent("\(name)-annotated.mp4")
    try? FileManager.default.removeItem(at: videoURL)
    let writer = try AVAssetWriter(outputURL: videoURL, fileType: .mp4)
    let writerInput = AVAssetWriterInput(mediaType: .video, outputSettings: [
        AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: width, AVVideoHeightKey: height,
    ])
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: writerInput, sourcePixelBufferAttributes: [
        kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
        kCVPixelBufferWidthKey as String: width, kCVPixelBufferHeightKey as String: height,
    ])
    writer.add(writerInput)
    guard writer.startWriting() else { throw AnalyzerError.cannotWrite(String(describing: writer.error)) }

    let provider = VisionPoseProvider()
    var detector = RepDetector(config: HipSignal.squatConfig)
    var report = Report(file: input.lastPathComponent, width: width, height: height, durationSeconds: 0, frames: 0,
                        framesWithPerson: 0, framesTracked: 0, visionErrorFrames: 0, reps: [], timeUnderTension: 0, repsWithTrackingLost: 0)
    var trace = "time,hip_height,reps\n"
    var sessionStarted = false
    var firstTime = 0.0

    while let sample = readerOutput.copyNextSampleBuffer() {
        guard let source = CMSampleBufferGetImageBuffer(sample) else { continue }
        let stamp = CMSampleBufferGetPresentationTimeStamp(sample)
        if !sessionStarted {
            writer.startSession(atSourceTime: stamp)
            sessionStarted = true
            firstTime = stamp.seconds
        }
        let time = stamp.seconds - firstTime

        var pose = PoseFrame(time: time, joints: [:])
        do {
            pose = try provider.pose(in: source, time: time)
        } catch {
            report.visionErrorFrames += 1
            if report.firstVisionError == nil { report.firstVisionError = String(describing: error) }
        }
        let hip = HipSignal.height(in: pose)
        detector.add(time: time, height: hip)

        report.frames += 1
        report.durationSeconds = time
        if !pose.joints.isEmpty { report.framesWithPerson += 1 }
        if hip != nil { report.framesTracked += 1 }
        trace += String(format: "%.4f,%@,%d\n", time, hip.map { String(format: "%.5f", $0) } ?? "", detector.reps.count)

        guard let pool = adaptor.pixelBufferPool else { throw AnalyzerError.cannotWrite("no pixel buffer pool") }
        var created: CVPixelBuffer?
        CVPixelBufferPoolCreatePixelBuffer(nil, pool, &created)
        guard let frame = created else { throw AnalyzerError.cannotWrite("no pixel buffer") }
        draw(pose: pose, repCount: detector.reps.count, tracked: hip != nil, from: source, into: frame)
        while !writerInput.isReadyForMoreMediaData { usleep(2000) }
        guard adaptor.append(frame, withPresentationTime: stamp) else { throw AnalyzerError.cannotWrite(String(describing: writer.error)) }
    }
    guard reader.status == .completed else { throw AnalyzerError.cannotRead(String(describing: reader.error)) }
    writerInput.markAsFinished()
    await writer.finishWriting()

    let summary = SetSummary(reps: detector.reps)
    report.reps = detector.reps
    report.timeUnderTension = summary.timeUnderTension
    report.repsWithTrackingLost = summary.repsWithTrackingLost

    let encoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    try encoder.encode(report).write(to: outputDirectory.appendingPathComponent("\(name)-report.json"))
    try Data(trace.utf8).write(to: outputDirectory.appendingPathComponent("\(name)-hip-trace.csv"))
    return report
}

/// Copies `source` into `destination` and draws the skeleton and rep count on top.
private func draw(pose: PoseFrame, repCount: Int, tracked: Bool, from source: CVPixelBuffer, into destination: CVPixelBuffer) {
    CVPixelBufferLockBaseAddress(source, .readOnly)
    CVPixelBufferLockBaseAddress(destination, [])
    defer {
        CVPixelBufferUnlockBaseAddress(destination, [])
        CVPixelBufferUnlockBaseAddress(source, .readOnly)
    }
    guard let from = CVPixelBufferGetBaseAddress(source), let to = CVPixelBufferGetBaseAddress(destination) else { return }
    let width = CVPixelBufferGetWidth(destination), height = CVPixelBufferGetHeight(destination)
    let fromRow = CVPixelBufferGetBytesPerRow(source), toRow = CVPixelBufferGetBytesPerRow(destination)
    for row in 0..<min(height, CVPixelBufferGetHeight(source)) {
        memcpy(to + row * toRow, from + row * fromRow, min(fromRow, toRow))
    }
    guard let context = CGContext(
        data: to, width: width, height: height, bitsPerComponent: 8, bytesPerRow: toRow,
        space: CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue
    ) else { return }

    // Vision and Core Graphics both put the origin at the bottom-left.
    func point(_ joint: MotionCore.Joint) -> CGPoint? {
        guard let k = pose.joint(joint, minConfidence: HipSignal.minConfidence) else { return nil }
        return CGPoint(x: k.x * Double(width), y: k.y * Double(height))
    }
    let unit = max(4, CGFloat(width) / 180)
    context.setLineCap(.round)
    context.setLineWidth(unit)
    context.setStrokeColor(CGColor(red: 0.2, green: 0.78, blue: 0.35, alpha: 1))
    for (a, b) in skeletonBones {
        guard let start = point(a), let end = point(b) else { continue }
        context.move(to: start)
        context.addLine(to: end)
        context.strokePath()
    }
    context.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 1))
    for joint in MotionCore.Joint.allCases {
        guard let centre = point(joint) else { continue }
        context.fillEllipse(in: CGRect(x: centre.x - unit, y: centre.y - unit, width: unit * 2, height: unit * 2))
    }

    // Rep count badge, top-left.
    let fontSize = CGFloat(height) / 12
    let badge = CGRect(x: fontSize * 0.3, y: CGFloat(height) - fontSize * 1.7, width: fontSize * 5.2, height: fontSize * 1.4)
    context.setFillColor(CGColor(red: 0, green: 0, blue: 0, alpha: 0.65))
    context.fill(badge)
    let colour = tracked ? CGColor(red: 1, green: 1, blue: 1, alpha: 1) : CGColor(red: 1, green: 0.84, blue: 0.04, alpha: 1)
    let attributes = [kCTFontAttributeName: CTFontCreateWithName("Helvetica-Bold" as CFString, fontSize, nil), kCTForegroundColorAttributeName: colour] as CFDictionary
    if let text = CFAttributedStringCreate(nil, "reps \(repCount)" as CFString, attributes) {
        context.textPosition = CGPoint(x: badge.minX + fontSize * 0.3, y: badge.minY + fontSize * 0.35)
        CTLineDraw(CTLineCreateWithAttributedString(text), context)
    }
}

/// One second of plain grey video, for the self-test.
func makeBlankVideo(at url: URL) async throws {
    try? FileManager.default.removeItem(at: url)
    let width = 640, height = 480
    let writer = try AVAssetWriter(outputURL: url, fileType: .mp4)
    let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
        AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: width, AVVideoHeightKey: height,
    ])
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
        kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
        kCVPixelBufferWidthKey as String: width, kCVPixelBufferHeightKey as String: height,
    ])
    writer.add(input)
    guard writer.startWriting() else { throw AnalyzerError.cannotWrite(String(describing: writer.error)) }
    writer.startSession(atSourceTime: .zero)
    for index in 0..<30 {
        guard let pool = adaptor.pixelBufferPool else { throw AnalyzerError.cannotWrite("no pixel buffer pool") }
        var created: CVPixelBuffer?
        CVPixelBufferPoolCreatePixelBuffer(nil, pool, &created)
        guard let frame = created else { throw AnalyzerError.cannotWrite("no pixel buffer") }
        CVPixelBufferLockBaseAddress(frame, [])
        if let base = CVPixelBufferGetBaseAddress(frame) {
            memset(base, 128, CVPixelBufferGetBytesPerRow(frame) * height)
        }
        CVPixelBufferUnlockBaseAddress(frame, [])
        while !input.isReadyForMoreMediaData { usleep(2000) }
        guard adaptor.append(frame, withPresentationTime: CMTime(value: CMTimeValue(index), timescale: 30)) else {
            throw AnalyzerError.cannotWrite(String(describing: writer.error))
        }
    }
    input.markAsFinished()
    await writer.finishWriting()
}
