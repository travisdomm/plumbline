import XCTest
@testable import BarKit

final class BarKitTests: XCTestCase {
    /// Deterministic noise so the tests give the same answer on every run.
    struct Noise {
        var state: UInt64 = 42
        mutating func next(_ amplitude: Int) -> Int {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            return Int(state >> 33) % (2 * amplitude + 1) - amplitude
        }
    }

    /// Mid-grey scene with noise, optional dark discs and a dark bar.
    func scene(width: Int = 640, height: Int = 360, discs: [(x: Int, y: Int, r: Int)], bar: Bool = false, clutter: Bool = false) -> GrayImage {
        var noise = Noise()
        var pixels = [UInt8](repeating: 0, count: width * height)
        for y in 0..<height {
            for x in 0..<width {
                var value = 150
                if clutter, (x / 40 + y / 40) % 2 == 0 { value = 110 }
                if bar, abs(y - 200) <= 3 { value = 60 }
                for disc in discs {
                    let d2 = (x - disc.x) * (x - disc.x) + (y - disc.y) * (y - disc.y)
                    if d2 <= disc.r * disc.r { value = d2 <= (disc.r / 4) * (disc.r / 4) ? 120 : 30 }
                }
                pixels[y * width + x] = UInt8(max(0, min(255, value + noise.next(8))))
            }
        }
        return GrayImage(width: width, height: height, pixels: pixels)
    }

    func testFindsPlateWithHubAndBar() throws {
        let image = scene(discs: [(300, 200, 70)], bar: true)
        let plate = try XCTUnwrap(PlateDetector().detect(in: image))
        XCTAssertEqual(plate.x * 640, 300, accuracy: 6)
        XCTAssertEqual((1 - plate.y) * 360, 200, accuracy: 6)
        XCTAssertEqual(plate.radius * 360, 70, accuracy: 6)
    }

    func testFindsPlateOverClutterWhenToldWhereToLook() throws {
        let image = scene(discs: [(420, 180, 50)], clutter: true)
        let search = PlateSearch(x: 430.0 / 640, y: 1 - 190.0 / 360, reach: 0.15, minRadius: 0.08, maxRadius: 0.25)
        let plate = try XCTUnwrap(PlateDetector().detect(in: image, search: search))
        XCTAssertEqual(plate.x * 640, 420, accuracy: 6)
        XCTAssertEqual(plate.radius * 360, 50, accuracy: 6)
    }

    func testNoPlateInEmptyOrStraightEdgedScene() {
        XCTAssertNil(PlateDetector().detect(in: scene(discs: [])))
        XCTAssertNil(PlateDetector().detect(in: scene(discs: [], bar: true, clutter: true)))
    }

    func testPlateOutsideSearchWindowIsNotReported() {
        let image = scene(discs: [(500, 250, 50)])
        let search = PlateSearch(x: 0.2, y: 0.5, reach: 0.1, minRadius: 0.08, maxRadius: 0.25)
        XCTAssertNil(PlateDetector().detect(in: image, search: search))
    }

    /// A red disc on a green background of the same brightness: invisible in grey, clear in colour.
    func testColourFindsPlateThatBrightnessCannotSee() throws {
        let width = 640, height = 360
        var noise = Noise()
        var rgb = [UInt8](repeating: 0, count: width * height * 3)
        for y in 0..<height {
            for x in 0..<width {
                let inside = (x - 320) * (x - 320) + (y - 180) * (y - 180) <= 60 * 60
                // 77 * 200 is about 150 * 103: equal brightness under the usual weights.
                let colour = inside ? [200, 0, 0] : [0, 103, 0]
                for c in 0..<3 { rgb[(y * width + x) * 3 + c] = UInt8(max(0, min(255, colour[c] + noise.next(6)))) }
            }
        }
        let plate = try XCTUnwrap(PlateDetector().detect(in: RGBImage(width: width, height: height, pixels: rgb)))
        XCTAssertEqual(plate.x * 640, 320, accuracy: 6)
        XCTAssertEqual(plate.radius * 360, 60, accuracy: 6)
    }

    func testPlateCutOffByTheFrameIsStillFound() throws {
        // About a fifth of the disc is above the top edge.
        let plate = try XCTUnwrap(PlateDetector().detect(in: scene(discs: [(300, 40, 70)])))
        XCTAssertEqual(plate.x * 640, 300, accuracy: 8)
        XCTAssertEqual(plate.radius * 360, 70, accuracy: 8)
    }

    func testScaleNeedsEnoughSteadySightings() {
        var steady = PlateScale()
        for _ in 0..<40 { steady.add(PlateDetection(x: 0.5, y: 0.5, radius: 0.1, score: 0.8)) }
        XCTAssertEqual(steady.metresPerPictureHeight() ?? 0, 0.45 / 0.2, accuracy: 1e-9)

        var rare = PlateScale()
        for index in 0..<100 { rare.add(index < 12 ? PlateDetection(x: 0.5, y: 0.5, radius: 0.1, score: 0.8) : nil) }
        XCTAssertNil(rare.metresPerPictureHeight())

        var unsteady = PlateScale()
        for index in 0..<40 { unsteady.add(PlateDetection(x: 0.5, y: 0.5, radius: index % 2 == 0 ? 0.08 : 0.14, score: 0.8)) }
        XCTAssertNil(unsteady.metresPerPictureHeight())
    }
}
