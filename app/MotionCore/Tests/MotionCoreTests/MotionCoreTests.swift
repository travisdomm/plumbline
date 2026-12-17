import XCTest
@testable import MotionCore

final class MotionCoreTests: XCTestCase {
    // Squat-like config: heights in metres, start standing.
    let squat = RepDetector.Config(start: .top, departThreshold: 0.08, returnThreshold: 0.04, minRangeOfMotion: 0.25, pauseBand: 0.02)
    let deadlift = RepDetector.Config(start: .bottom, departThreshold: 0.08, returnThreshold: 0.04, minRangeOfMotion: 0.25, pauseBand: 0.02)

    /// Piecewise-linear height trace: (duration, target height) segments at `fps`.
    func trace(from start: Double, _ segments: [(Double, Double)], fps: Double = 60) -> [(Double, Double)] {
        var out: [(Double, Double)] = [(0, start)]
        var time = 0.0, height = start
        for (duration, target) in segments {
            let steps = Int((duration * fps).rounded())
            for step in 1...max(steps, 1) {
                out.append((time + Double(step) / fps, height + (target - height) * Double(step) / Double(max(steps, 1))))
            }
            time += duration
            height = target
        }
        return out
    }

    func run(_ config: RepDetector.Config, _ samples: [(Double, Double?)]) -> [Rep] {
        var detector = RepDetector(config: config)
        for (time, height) in samples { detector.add(time: time, height: height) }
        return detector.reps
    }

    func squatRep(down: Double = 2, hold: Double = 1, up: Double = 1, depth: Double = 0.5) -> [(Double, Double)] {
        [(0.5, 1.0), (down, 1.0 - depth), (hold, 1.0 - depth), (up, 1.0)]
    }

    func testCountsRepsAndTempo() {
        let samples = trace(from: 1.0, squatRep() + squatRep() + squatRep() + [(0.5, 1.0)])
        let reps = run(squat, samples.map { ($0.0, Optional($0.1)) })
        XCTAssertEqual(reps.count, 3)
        for rep in reps {
            // Phases are trimmed by the depart/return thresholds and pause band, so allow that slack.
            XCTAssertEqual(rep.eccentric, 2, accuracy: 0.3)
            XCTAssertEqual(rep.pause, 1, accuracy: 0.2)
            XCTAssertEqual(rep.concentric, 1, accuracy: 0.2)
            XCTAssertEqual(rep.rangeOfMotion, 0.5, accuracy: 0.02)
            XCTAssertFalse(rep.trackingLost)
        }
    }

    func testStartMidRepDoesNotPinRestLow() {
        // Recording begins at the bottom of a squat; the next two full squats must count.
        let samples = trace(from: 0.5, [(1, 1.0), (1, 1.0), (1, 0.5), (1, 1.0), (1, 1.0), (1, 0.5), (1, 1.0), (0.5, 1.0)])
        XCTAssertEqual(run(squat, samples.map { ($0.0, Optional($0.1)) }).count, 2)
    }

    func testRepFinishesWhenLifterSettlesShortOfRest() {
        // Stands up to 0.9 instead of 1.0 and stays there.
        let samples = trace(from: 1.0, [(0.5, 1.0), (1, 0.5), (1, 0.9), (2, 0.9)])
        let reps = run(squat, samples.map { ($0.0, Optional($0.1)) })
        XCTAssertEqual(reps.count, 1)
        XCTAssertEqual(reps.first?.endTime ?? 0, 2.5, accuracy: 0.15)
    }

    func testHoldAtBottomIsNotASettledRep() {
        let samples = trace(from: 1.0, [(0.5, 1.0), (1, 0.5), (3, 0.5)])
        XCTAssertEqual(run(squat, samples.map { ($0.0, Optional($0.1)) }).count, 0)
    }

    func testShallowMovementIsNotARep() {
        let samples = trace(from: 1.0, [(0.5, 1.0), (1, 0.85), (1, 1.0), (0.5, 1.0)])
        XCTAssertEqual(run(squat, samples.map { ($0.0, Optional($0.1)) }).count, 0)
    }

    func testJitterAtBoundaryDoesNotDoubleCount() {
        var samples = trace(from: 1.0, squatRep() + [(0.5, 1.0)])
        // +-1.5 cm deterministic jitter on every sample.
        samples = samples.enumerated().map { ($1.0, $1.1 + (($0 % 2 == 0) ? 0.015 : -0.015)) }
        XCTAssertEqual(run(squat, samples.map { ($0.0, Optional($0.1)) }).count, 1)
    }

    func testDeadliftStartsAtBottomAndSwapsPhases() {
        // Up in 1 s (concentric), hold lockout 0.5 s, down in 2 s (eccentric).
        let samples = trace(from: 0.2, [(0.5, 0.2), (1, 0.8), (0.5, 0.8), (2, 0.2), (0.5, 0.2)])
        let reps = run(deadlift, samples.map { ($0.0, Optional($0.1)) })
        XCTAssertEqual(reps.count, 1)
        XCTAssertEqual(reps[0].concentric, 1, accuracy: 0.2)
        XCTAssertEqual(reps[0].eccentric, 2, accuracy: 0.3)
        // True bar speed is 0.6 m in 1 s.
        XCTAssertEqual(reps[0].meanConcentricVelocity ?? 0, 0.6, accuracy: 0.03)
    }

    func testTrackingGapFlagsRepButStillCounts() {
        let samples = trace(from: 1.0, squatRep() + [(0.5, 1.0)])
        // Drop 0.5 s of frames during the descent.
        let gated: [(Double, Double?)] = samples.map { ($0.0, (1.0...1.5).contains($0.0) ? nil : $0.1) }
        let reps = run(squat, gated)
        XCTAssertEqual(reps.count, 1)
        XCTAssertTrue(reps[0].trackingLost)
    }

    func testLongGapAbandonsOpenRep() {
        let samples = trace(from: 1.0, [(0.5, 1.0), (1, 0.5), (5, 0.5), (1, 1.0), (0.5, 1.0)])
        // Lose tracking for 4 s at the bottom: longer than abandonAfterGap.
        let gated: [(Double, Double?)] = samples.map { ($0.0, (2.0...6.0).contains($0.0) ? nil : $0.1) }
        XCTAssertEqual(run(squat, gated).count, 0)
    }

    func testDeterministic() {
        let samples = trace(from: 1.0, squatRep() + squatRep(down: 1, hold: 0, up: 2) + [(0.5, 1.0)]).map { ($0.0, Optional($0.1)) }
        let first = run(squat, samples)
        for _ in 0..<50 { XCTAssertEqual(run(squat, samples), first) }
    }

    func testSetSummaryVelocityLoss() {
        let samples = trace(from: 1.0, squatRep(up: 1) + squatRep(up: 1.25) + squatRep(up: 2) + [(0.5, 1.0)])
        let reps = run(squat, samples.map { ($0.0, Optional($0.1)) })
        let summary = SetSummary(reps: reps)
        XCTAssertEqual(summary.repCount, 3)
        XCTAssertEqual(summary.timeUnderTension, reps.reduce(0) { $0 + $1.timeUnderTension }, accuracy: 1e-9)
        // Last rep took about twice as long to stand up as the fastest: roughly 50% velocity loss.
        XCTAssertEqual(summary.velocityLoss ?? 0, 0.5, accuracy: 0.08)
    }

    func testGeometry() {
        let p = { (x: Double, y: Double) in Keypoint(x: x, y: y, confidence: 1) }
        XCTAssertEqual(Geometry.angle(p(0, 1), vertex: p(0, 0), p(1, 0)) ?? 0, 90, accuracy: 1e-9)
        XCTAssertEqual(Geometry.angle(p(-1, 0), vertex: p(0, 0), p(1, 0)) ?? 0, 180, accuracy: 1e-9)
        XCTAssertNil(Geometry.angle(p(0, 0), vertex: p(0, 0), p(1, 0)))
        XCTAssertEqual(Geometry.leanFromVertical(from: p(0, 0), to: p(1, 1)) ?? 0, 45, accuracy: 1e-9)
    }

    func testLowPassFilterIsFrameRateIndependent() {
        var slow = LowPassFilter(timeConstant: 0.1), fast = LowPassFilter(timeConstant: 0.1)
        var a = 0.0, b = 0.0
        _ = slow.update(time: 0, value: 0); _ = fast.update(time: 0, value: 0)
        for step in 1...30 { a = slow.update(time: Double(step) / 30, value: 1) }
        for step in 1...120 { b = fast.update(time: Double(step) / 120, value: 1) }
        XCTAssertEqual(a, b, accuracy: 1e-9)
    }

    func testSquatDepthThreeStates() {
        let rep = Rep(index: 1, startTime: 0, endTime: 3, eccentric: 1, pause: 1, concentric: 1, rangeOfMotion: 0.5, concentricDisplacement: 0.5, trackingLost: false)
        func frame(hipY: Double, confidence: Double = 0.9) -> PoseFrame {
            PoseFrame(time: 1.5, joints: [
                .leftHip: Keypoint(x: 0.5, y: hipY, confidence: confidence),
                .leftKnee: Keypoint(x: 0.6, y: 0.40, confidence: confidence),
            ])
        }
        XCTAssertEqual(SquatChecks.depth(bottomFrame: frame(hipY: 0.36), view: .side, rep: rep).status, .pass)
        guard case .issue = SquatChecks.depth(bottomFrame: frame(hipY: 0.46), view: .side, rep: rep).status else { return XCTFail("expected issue") }
        // Wrong view, low confidence, borderline and lost tracking are all "not assessed", never a failure.
        let lost = Rep(index: 1, startTime: 0, endTime: 3, eccentric: 1, pause: 1, concentric: 1, rangeOfMotion: 0.5, concentricDisplacement: 0.5, trackingLost: true)
        let notAssessed = [
            SquatChecks.depth(bottomFrame: frame(hipY: 0.46), view: .front, rep: rep),
            SquatChecks.depth(bottomFrame: frame(hipY: 0.46, confidence: 0.2), view: .side, rep: rep),
            SquatChecks.depth(bottomFrame: frame(hipY: 0.402), view: .side, rep: rep),
            SquatChecks.depth(bottomFrame: frame(hipY: 0.46), view: .side, rep: lost),
        ]
        for result in notAssessed {
            guard case .notAssessed = result.status else { return XCTFail("expected notAssessed, got \(result.status)") }
        }
    }

    func testHipSignalGatesOnConfidence() {
        let seen = PoseFrame(time: 0, joints: [
            .leftHip: Keypoint(x: 0.4, y: 0.50, confidence: 0.9),
            .rightHip: Keypoint(x: 0.5, y: 0.54, confidence: 0.1),
        ])
        XCTAssertEqual(HipSignal.height(in: seen) ?? 0, 0.50, accuracy: 1e-9)
        XCTAssertNil(HipSignal.height(in: PoseFrame(time: 0, joints: [:])))
    }

    func testBarSignalUsesWristMidpointAndFlagsOneHand() {
        var pose = PoseFrame(time: 0, joints: [
            .leftWrist: Keypoint(x: 0.4, y: 0.3, confidence: 0.9),
            .rightWrist: Keypoint(x: 0.6, y: 0.5, confidence: 0.9),
        ])
        let both = BarSignal.position(in: pose)
        XCTAssertEqual(both?.x ?? 0, 0.5, accuracy: 1e-9)
        XCTAssertEqual(both?.y ?? 0, 0.4, accuracy: 1e-9)
        XCTAssertEqual(both?.bothHands, true)
        pose.joints[.rightWrist]?.confidence = 0.1
        XCTAssertEqual(BarSignal.position(in: pose)?.bothHands, false)
        pose.joints[.leftWrist]?.confidence = 0.1
        XCTAssertNil(BarSignal.position(in: pose))
    }

    func testBarPathDriftIsScaledByTorso() {
        var path = BarPath()
        for step in 0...20 {
            let t = Double(step) / 10
            // Bar rises 0.3 and wanders 0.05 of picture width sideways.
            path.add(time: t, bar: BarEstimate(x: 0.5 + 0.05 * Double(step) / 20, y: 0.2 + 0.3 * Double(step) / 20, bothHands: true), torsoLength: 0.25)
        }
        let rep = Rep(index: 1, startTime: 0, endTime: 2, eccentric: 1, pause: 0, concentric: 1, rangeOfMotion: 0.3, concentricDisplacement: 0.3, trackingLost: false)
        XCTAssertEqual(path.horizontalDrift(during: rep, aspect: 2) ?? 0, 0.05 * 2 / 0.25, accuracy: 1e-9)
        XCTAssertNil(BarPath().horizontalDrift(during: rep, aspect: 2))
    }

    func testViewEstimateFromShoulderGap() {
        func pose(shoulderGap: Double) -> PoseFrame {
            PoseFrame(time: 0, joints: [
                .neck: Keypoint(x: 0.5, y: 0.8, confidence: 0.9), .root: Keypoint(x: 0.5, y: 0.5, confidence: 0.9),
                .leftShoulder: Keypoint(x: 0.5 - shoulderGap / 2, y: 0.78, confidence: 0.9),
                .rightShoulder: Keypoint(x: 0.5 + shoulderGap / 2, y: 0.78, confidence: 0.9),
            ])
        }
        // Torso is 0.3 of picture height; aspect 16:9.
        XCTAssertEqual(ViewEstimate.view(of: pose(shoulderGap: 0.02), aspect: 16.0 / 9), .side)
        XCTAssertEqual(ViewEstimate.view(of: pose(shoulderGap: 0.15), aspect: 16.0 / 9), .front)
        XCTAssertEqual(ViewEstimate.view(of: PoseFrame(time: 0, joints: [:]), aspect: 16.0 / 9), .unknown)
    }
}
