import AVFoundation
import BarKit
import CoreGraphics
import CoreText
import Foundation
import MotionCore
import PoseKit

/// Which lift a clip shows. Chosen from the file name: a name containing
/// "deadlift" is read from the bar, anything else as a squat from the hips.
enum Lift: String, Codable {
    case squat, deadlift

    init(fileName: String) {
        self = fileName.lowercased().contains("deadlift") ? .deadlift : .squat
    }
}

struct Report: Codable {
    var file: String
    var lift: Lift
    var width: Int
    var height: Int
    var durationSeconds: Double
    var frames: Int
    /// Frames in which Vision found a person at all.
    var framesWithPerson: Int
    /// Frames in which the rep detector had a signal: hips for a squat, hands on the bar for a deadlift.
    var framesTracked: Int
    /// Frames in which both wrists were seen, so the bar estimate is a midpoint and not one hand.
    var framesBothHands: Int
    /// Frames on which Vision itself threw. Non-zero means the machine cannot run the model.
    var visionErrorFrames: Int
    var firstVisionError: String?
    var reps: [Rep]
    var timeUnderTension: Double
    var repsWithTrackingLost: Int
    /// Sideways bar travel per rep as a share of torso length; null where it could not be measured.
    var barDrift: [Double?]
    /// Frames in which the lifter was judged to be filmed from the side. Plates are only looked for in these.
    var framesSideOn = 0
    /// Frames in which a plate-like circle was found near the hands.
    var framesWithPlate: Int
    /// Metres per picture height from the plate, assuming a 450 mm plate; null when the plate
    /// was seen too rarely or its size was unsteady.
    var metresPerPictureHeight: Double?
    /// Per rep, only when a scale exists: range of motion in metres and mean lifting speed in m/s.
    var rangeOfMotionMetres: [Double]?
    var meanConcentricVelocity: [Double?]?
    var plateNote = "Plate detection has been checked on still pictures only, never on moving side-on footage. Treat every figure in metres as unverified."
    var barNote = "Bar position is estimated from the wrists, not from the bar or plates. Sideways travel is across the picture: it describes the bar path only when filmed side-on, and single bad frames inflate it."
    var note = "Rep thresholds are untuned placeholders. Positions are in normalised image units, not metres."

    var summaryText: String {
        let tracked = frames > 0 ? 100 * framesTracked / frames : 0
        var lines = [
            "\(file): \(width)x\(height), \(String(format: "%.1f", durationSeconds)) s, \(frames) frames",
            "lift: \(lift.rawValue); person found in \(framesWithPerson) frames; \(lift == .squat ? "hips" : "bar (from hands)") tracked in \(framesTracked) (\(tracked)%); both hands in \(framesBothHands); Vision errors: \(visionErrorFrames)",
            "reps counted: \(reps.count); time under tension \(String(format: "%.1f", timeUnderTension)) s",
        ]
        for rep in reps {
            lines.append(String(format: "  rep %d  at %.1fs  down %.2fs  hold %.2fs  up %.2fs%@", rep.index, rep.startTime, rep.eccentric, rep.pause, rep.concentric, rep.trackingLost ? "  (tracking lost)" : "")
                + ((lift == .deadlift && barDrift.indices.contains(rep.index - 1) ? barDrift[rep.index - 1] : nil).map { String(format: "  sideways bar travel %.0f%% of torso", $0 * 100) } ?? ""))
        }
        if let scale = metresPerPictureHeight {
            lines.append(String(format: "plate found in %d frames; scale %.2f m per picture height (UNVERIFIED, assumes a 450 mm plate)", framesWithPlate, scale))
            for (index, metres) in (rangeOfMotionMetres ?? []).enumerated() {
                let speed = (meanConcentricVelocity?[index]).flatMap { $0 }.map { String(format: "%.2f m/s", $0) } ?? "n/a"
                lines.append(String(format: "  rep %d  travel %.2f m  mean lifting speed %@", index + 1, metres, speed))
            }
        } else {
            lines.append("side-on in \(framesSideOn) frames; plate found in \(framesWithPlate); scale to metres: not assessed")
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
    let lift = Lift(fileName: input.lastPathComponent)
    let aspect = Double(width) / Double(height)
    var detector = RepDetector(config: lift == .squat ? HipSignal.squatConfig : BarSignal.deadliftConfig)
    var barPath = BarPath()
    var report = Report(file: input.lastPathComponent, lift: lift, width: width, height: height, durationSeconds: 0, frames: 0,
                        framesWithPerson: 0, framesTracked: 0, framesBothHands: 0, visionErrorFrames: 0, reps: [], timeUnderTension: 0, repsWithTrackingLost: 0, barDrift: [], framesWithPlate: 0)
    let plateDetector = PlateDetector()
    var plateScale = PlateScale()
    var trace = "time,hip_height,bar_x,bar_y,plate_x,plate_y,plate_radius,reps\n"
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
        let bar = BarSignal.position(in: pose)
        barPath.add(time: time, bar: bar, torsoLength: BodyScale.torsoLength(in: pose, aspect: aspect))
        let signal = lift == .squat ? hip : bar?.y
        // Look for a plate only around the hands, sized relative to the torso; never the whole picture.
        var plate: PlateDetection?
        // Only when filmed side-on: from any other angle a plate is not a circle, and the
        // scale would be wrong even if something round were found. A 450 mm plate is about
        // 0.45 of a torso across its radius, so anything far from that is not the plate.
        let sideOn = ViewEstimate.view(of: pose, aspect: aspect) == .side
        if sideOn { report.framesSideOn += 1 }
        if sideOn, let bar, let torso = BodyScale.torsoLength(in: pose, aspect: aspect), let picture = colourImage(from: source) {
            plate = plateDetector.detect(in: picture, search: PlateSearch(x: bar.x, y: bar.y, reach: 0.5 * torso, minRadius: 0.33 * torso, maxRadius: 0.62 * torso))
        }
        plateScale.add(plate)
        if plate != nil { report.framesWithPlate += 1 }
        detector.add(time: time, height: signal)

        report.frames += 1
        report.durationSeconds = time
        if !pose.joints.isEmpty { report.framesWithPerson += 1 }
        if signal != nil { report.framesTracked += 1 }
        if bar?.bothHands == true { report.framesBothHands += 1 }
        func cell(_ value: Double?) -> String { value.map { String(format: "%.5f", $0) } ?? "" }
        trace += "\(String(format: "%.4f", time)),\(cell(hip)),\(cell(bar?.x)),\(cell(bar?.y)),\(cell(plate?.x)),\(cell(plate?.y)),\(cell(plate?.radius)),\(detector.reps.count)\n"

        guard let pool = adaptor.pixelBufferPool else { throw AnalyzerError.cannotWrite("no pixel buffer pool") }
        var created: CVPixelBuffer?
        CVPixelBufferPoolCreatePixelBuffer(nil, pool, &created)
        guard let frame = created else { throw AnalyzerError.cannotWrite("no pixel buffer") }
        draw(pose: pose, plate: plate, barPath: barPath.points.suffix(240).map { CGPoint(x: $0.x, y: $0.y) }, repCount: detector.reps.count, tracked: signal != nil, from: source, into: frame)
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
    report.metresPerPictureHeight = plateScale.metresPerPictureHeight()
    if let scale = report.metresPerPictureHeight {
        report.rangeOfMotionMetres = detector.reps.map { $0.rangeOfMotion * scale }
        report.meanConcentricVelocity = detector.reps.map { $0.meanConcentricVelocity.map { $0 * scale } }
    }
    report.barDrift = detector.reps.map { barPath.horizontalDrift(during: $0, aspect: aspect) }

    let encoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    try encoder.encode(report).write(to: outputDirectory.appendingPathComponent("\(name)-report.json"))
    try Data(trace.utf8).write(to: outputDirectory.appendingPathComponent("\(name)-trace.csv"))
    return report
}

/// Colour copy of a BGRA frame, subsampled so the longer side is at most 640.
private func colourImage(from buffer: CVPixelBuffer) -> RGBImage? {
    CVPixelBufferLockBaseAddress(buffer, .readOnly)
    defer { CVPixelBufferUnlockBaseAddress(buffer, .readOnly) }
    guard let base = CVPixelBufferGetBaseAddress(buffer) else { return nil }
    let width = CVPixelBufferGetWidth(buffer), height = CVPixelBufferGetHeight(buffer), rowBytes = CVPixelBufferGetBytesPerRow(buffer)
    let step = max(1, (max(width, height) + 639) / 640)
    let w = width / step, h = height / step
    guard w > 0, h > 0 else { return nil }
    var pixels = [UInt8](repeating: 0, count: w * h * 3)
    let bytes = base.assumingMemoryBound(to: UInt8.self)
    for y in 0..<h {
        let row = bytes + y * step * rowBytes
        for x in 0..<w {
            let p = row + x * step * 4
            // BGRA in, RGB out.
            let o = (y * w + x) * 3
            pixels[o] = p[2]; pixels[o + 1] = p[1]; pixels[o + 2] = p[0]
        }
    }
    return RGBImage(width: w, height: h, pixels: pixels)
}

/// Copies `source` into `destination` and draws the skeleton and rep count on top.
private func draw(pose: PoseFrame, plate: PlateDetection?, barPath: [CGPoint], repCount: Int, tracked: Bool, from source: CVPixelBuffer, into destination: CVPixelBuffer) {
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

    // Bar track (estimated from the hands) in orange, with the current position ringed.
    let track = barPath.map { CGPoint(x: $0.x * Double(width), y: $0.y * Double(height)) }
    if let first = track.first, let last = track.last {
        context.setStrokeColor(CGColor(red: 1, green: 0.58, blue: 0, alpha: 1))
        context.setLineWidth(unit * 0.6)
        context.move(to: first)
        for next in track.dropFirst() { context.addLine(to: next) }
        context.strokePath()
        context.strokeEllipse(in: CGRect(x: last.x - unit * 2, y: last.y - unit * 2, width: unit * 4, height: unit * 4))
    }

    // Detected plate in cyan.
    if let plate {
        let radius = plate.radius * Double(height)
        context.setStrokeColor(CGColor(red: 0, green: 0.85, blue: 1, alpha: 1))
        context.setLineWidth(unit * 0.6)
        context.strokeEllipse(in: CGRect(x: plate.x * Double(width) - radius, y: plate.y * Double(height) - radius, width: radius * 2, height: radius * 2))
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
