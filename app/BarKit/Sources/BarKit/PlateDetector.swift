import Foundation

/// A weight plate seen as a circle. Positions use the same convention as the
/// pose: normalised, origin bottom-left. `radius` is a fraction of picture height.
public struct PlateDetection: Sendable, Codable, Equatable {
    public var x: Double
    public var y: Double
    public var radius: Double
    /// Share of the way round the rim that has an edge on it, 0...1.
    public var score: Double
}

/// Where to look. Without one the whole picture is searched, which is slower
/// and far more likely to return something round that is not a plate.
public struct PlateSearch: Sendable {
    /// Expected plate centre, normalised, origin bottom-left (the hands, when filmed side-on).
    public var x: Double
    public var y: Double
    /// How far from the expected centre the plate centre may be, as a fraction of picture height.
    public var reach: Double
    /// Radius limits as fractions of picture height.
    public var minRadius: Double
    public var maxRadius: Double

    public init(x: Double, y: Double, reach: Double, minRadius: Double, maxRadius: Double) {
        self.x = x
        self.y = y
        self.reach = reach
        self.minRadius = minRadius
        self.maxRadius = maxRadius
    }
}

/// Finds the most circular edge in a picture (Hough gradient method). Works
/// only when the plate faces the camera, so that it appears as a circle: a
/// side-on view of the lifter. UNTESTED on real side-on footage; every
/// threshold here is a first guess.
public struct PlateDetector: Sendable {
    /// Longer side of the working image. Smaller is faster and coarser.
    public var workingSize = 320
    /// Share of pixels, strongest gradients first, treated as edges.
    public var edgeShare = 0.12
    /// Weakest gradient that can count as an edge, on a 0...1020 Sobel scale.
    public var minGradient = 60.0
    /// A rim must have edges in at least this share of the directions round it.
    public var minScore = 0.7

    public init() {}

    public func detect(in source: GrayImage, search: PlateSearch? = nil) -> PlateDetection? {
        let image = source.downscaled(maxDimension: workingSize)
        let w = image.width, h = image.height
        guard w >= 16, h >= 16 else { return nil }
        let hd = Double(h)

        // Search window and radius range, in working pixels.
        var x0 = 1, x1 = w - 2, y0 = 1, y1 = h - 2
        var rMin = max(4, Int(0.04 * hd)), rMax = Int(0.45 * hd)
        if let search {
            let cx = search.x * Double(w), cy = (1 - search.y) * hd
            rMin = max(4, Int(search.minRadius * hd))
            rMax = max(rMin + 1, Int((search.maxRadius * hd).rounded(.up)))
            let span = search.reach * hd
            x0 = max(1, Int(cx - span)); x1 = min(w - 2, Int(cx + span))
            y0 = max(1, Int(cy - span)); y1 = min(h - 2, Int(cy + span))
        }
        guard x0 < x1, y0 < y1, rMin < rMax else { return nil }

        // Sobel gradients over the window widened by the largest radius.
        let ex0 = max(1, x0 - rMax), ex1 = min(w - 2, x1 + rMax)
        let ey0 = max(1, y0 - rMax), ey1 = min(h - 2, y1 + rMax)
        var edges: [(x: Int, y: Int, dx: Double, dy: Double)] = []
        var magnitudes: [Double] = []
        var raw: [(Int, Int, Double, Double, Double)] = []
        let p = image.pixels
        for y in ey0...ey1 {
            for x in ex0...ex1 {
                let i = y * w + x
                let gx = Double(Int(p[i - w + 1]) + 2 * Int(p[i + 1]) + Int(p[i + w + 1]) - Int(p[i - w - 1]) - 2 * Int(p[i - 1]) - Int(p[i + w - 1]))
                let gy = Double(Int(p[i + w - 1]) + 2 * Int(p[i + w]) + Int(p[i + w + 1]) - Int(p[i - w - 1]) - 2 * Int(p[i - w]) - Int(p[i - w + 1]))
                let magnitude = (gx * gx + gy * gy).squareRoot()
                guard magnitude >= minGradient else { continue }
                raw.append((x, y, gx / magnitude, gy / magnitude, magnitude))
                magnitudes.append(magnitude)
            }
        }
        guard raw.count >= 12 else { return nil }
        let keep = max(12, Int(edgeShare * Double((ex1 - ex0 + 1) * (ey1 - ey0 + 1))))
        var cut = 0.0
        if raw.count > keep {
            magnitudes.sort(by: >)
            cut = magnitudes[keep - 1]
        }
        for (x, y, dx, dy, magnitude) in raw where magnitude >= cut { edges.append((x, y, dx, dy)) }

        // Each edge votes for centres along its gradient line, both ways.
        let aw = x1 - x0 + 1, ah = y1 - y0 + 1
        var votes = [Int32](repeating: 0, count: aw * ah)
        for edge in edges {
            for r in rMin...rMax {
                for sign in [-1.0, 1.0] {
                    let cx = Int((Double(edge.x) + sign * Double(r) * edge.dx).rounded()) - x0
                    let cy = Int((Double(edge.y) + sign * Double(r) * edge.dy).rounded()) - y0
                    if cx >= 0, cx < aw, cy >= 0, cy < ah { votes[cy * aw + cx] += 1 }
                }
            }
        }

        // Smooth the votes 3x3, then examine the strongest few centres.
        var smooth = [Int32](repeating: 0, count: aw * ah)
        for y in 0..<ah {
            for x in 0..<aw {
                var sum: Int32 = 0
                for dy in -1...1 {
                    for dx in -1...1 {
                        let xx = x + dx, yy = y + dy
                        if xx >= 0, xx < aw, yy >= 0, yy < ah { sum += votes[yy * aw + xx] }
                    }
                }
                smooth[y * aw + x] = sum
            }
        }
        var candidates: [(x: Int, y: Int)] = []
        var taken = smooth
        for _ in 0..<6 {
            guard let best = taken.indices.max(by: { taken[$0] < taken[$1] }), taken[best] > 0 else { break }
            let bx = best % aw, by = best / aw
            candidates.append((bx + x0, by + y0))
            // Suppress the neighbourhood so the next candidate is a different centre.
            let block = max(3, rMin / 2)
            for yy in max(0, by - block)...min(ah - 1, by + block) {
                for xx in max(0, bx - block)...min(aw - 1, bx + block) { taken[yy * aw + xx] = 0 }
            }
        }

        // Score each centre by how much of the way round a ring has edges on it.
        // Counting sectors, not edge pixels, stops straight lines passing for a rim.
        let sectors = 24
        var best: (x: Double, y: Double, r: Double, score: Double)?
        for centre in candidates {
            var hits = [[Int]](repeating: [Int](repeating: 0, count: sectors), count: rMax + 3)
            var members = [[Int]](repeating: [], count: rMax + 3)
            for (index, edge) in edges.enumerated() {
                let rx = Double(edge.x - centre.x), ry = Double(edge.y - centre.y)
                let distance = (rx * rx + ry * ry).squareRoot()
                guard distance >= Double(rMin) - 1, distance <= Double(rMax) + 1, distance > 0 else { continue }
                // The gradient must point along the radius, as it does on a circle's edge.
                guard abs(rx * edge.dx + ry * edge.dy) / distance >= 0.95 else { continue }
                let bin = Int(distance.rounded())
                let sector = min(sectors - 1, Int((atan2(ry, rx) + Double.pi) / (2 * Double.pi) * Double(sectors)))
                hits[bin][sector] += 1
                members[bin].append(index)
            }
            var scores = [Double](repeating: 0, count: rMax + 1)
            var top = 0.0
            for r in rMin...rMax {
                var count = 0
                // A sector counts when edges fill at least 40% of its arc.
                let needed = max(1, Int(0.4 * 2 * Double.pi * Double(r) / Double(sectors)))
                for sector in 0..<sectors where hits[r - 1][sector] + hits[r][sector] + hits[r + 1][sector] >= needed { count += 1 }
                scores[r] = Double(count) / Double(sectors)
                top = max(top, scores[r])
            }
            guard top >= minScore else { continue }
            // A plate has rings inside it (hub, lettering). Take the outermost strong ring.
            guard let r = (rMin...rMax).last(where: { scores[$0] >= 0.9 * top }) else { continue }
            guard best == nil || scores[r] > best!.score else { continue }
            // Refine: fit centre and radius to the edge points on that ring.
            let ring = (members[r - 1] + members[r] + members[r + 1]).map { edges[$0] }
            var cx = Double(centre.x), cy = Double(centre.y), radius = Double(r)
            if let fit = PlateDetector.fitCircle(ring.map { (Double($0.x), Double($0.y)) }),
               abs(fit.x - cx) <= 3, abs(fit.y - cy) <= 3, abs(fit.r - radius) <= 3 {
                (cx, cy, radius) = fit
            }
            best = (cx, cy, radius, scores[r])
        }
        guard let found = best else { return nil }
        return PlateDetection(x: (found.x + 0.5) / Double(w), y: 1 - (found.y + 0.5) / hd, radius: found.r / hd, score: found.score)
    }

    /// Least-squares circle through points (Kasa fit). Nil when the points are too few or in a line.
    static func fitCircle(_ points: [(Double, Double)]) -> (x: Double, y: Double, r: Double)? {
        guard points.count >= 8 else { return nil }
        let n = Double(points.count)
        let mx = points.reduce(0) { $0 + $1.0 } / n, my = points.reduce(0) { $0 + $1.1 } / n
        var suu = 0.0, suv = 0.0, svv = 0.0, suuu = 0.0, svvv = 0.0, suvv = 0.0, svuu = 0.0
        for (x, y) in points {
            let u = x - mx, v = y - my
            suu += u * u; suv += u * v; svv += v * v
            suuu += u * u * u; svvv += v * v * v; suvv += u * v * v; svuu += v * u * u
        }
        let determinant = suu * svv - suv * suv
        guard abs(determinant) > 1e-9 else { return nil }
        let a = (suuu + suvv) / 2, b = (svvv + svuu) / 2
        let uc = (a * svv - b * suv) / determinant, vc = (b * suu - a * suv) / determinant
        return (mx + uc, my + vc, (uc * uc + vc * vc + (suu + svv) / n).squareRoot())
    }
}
