import XCTest
@testable import MotionCore

/// Hip-height traces recorded from real clips by ClipAnalyzer. The expected
/// counts were established by watching the clips, not by running the detector.
final class RealClipTests: XCTestCase {
    func reps(_ name: String, config: RepDetector.Config = HipSignal.squatConfig) throws -> [Rep] {
        let url = try XCTUnwrap(Bundle.module.url(forResource: name, withExtension: "csv", subdirectory: "Fixtures"))
        var detector = RepDetector(config: config)
        for line in try String(contentsOf: url, encoding: .utf8).split(separator: "\n").dropFirst() {
            let fields = line.split(separator: ",", omittingEmptySubsequences: false)
            guard let time = Double(fields[0]) else { continue }
            detector.add(time: time, height: fields.count > 1 ? Double(fields[1]) : nil)
        }
        return detector.reps
    }

    func testRealClips() throws {
        for (name, expected) in [("squat-demo", 2), ("goblet-front-52106", 3), ("wallball-752", 2), ("wide-moving-52117", 2), ("front-low-52116", 1)] {
            let found = try reps(name)
            print(name, found.map { String(format: "%.1f-%.1f", $0.startTime, $0.endTime) })
            XCTAssertEqual(found.count, expected, name)
        }
    }

    /// Bar height estimated from the wrists. 48971 is a clean and press, not a
    /// deadlift: the bar never comes back down, so nothing may be counted.
    func testRealDeadliftClips() throws {
        for (name, expected) in [("deadlift-quarter-49436", 1), ("deadlift-front-47890", 1), ("deadlift-quarter-48971", 0)] {
            XCTAssertEqual(try reps(name, config: BarSignal.deadliftConfig).count, expected, name)
        }
    }
}
