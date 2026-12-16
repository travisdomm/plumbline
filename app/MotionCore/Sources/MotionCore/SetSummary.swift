/// Set-level numbers derived from the reps. Nothing here is a measurement of
/// muscle tension: time under tension is a duration, velocity loss is a
/// fatigue proxy (REQ-S-001).
public struct SetSummary: Sendable, Codable, Equatable {
    public var repCount: Int
    public var timeUnderTension: Double
    public var meanTempo: (eccentric: Double, pause: Double, concentric: Double)? {
        guard repCount > 0 else { return nil }
        let n = Double(repCount)
        return (eccentricTotal / n, pauseTotal / n, concentricTotal / n)
    }
    /// Drop from the fastest rep to the last rep, as a fraction 0...1.
    public var velocityLoss: Double?
    public var repsWithTrackingLost: Int

    private var eccentricTotal: Double
    private var pauseTotal: Double
    private var concentricTotal: Double

    public init(reps: [Rep]) {
        repCount = reps.count
        eccentricTotal = reps.reduce(0) { $0 + $1.eccentric }
        pauseTotal = reps.reduce(0) { $0 + $1.pause }
        concentricTotal = reps.reduce(0) { $0 + $1.concentric }
        timeUnderTension = eccentricTotal + pauseTotal + concentricTotal
        repsWithTrackingLost = reps.filter(\.trackingLost).count

        let velocities = reps.compactMap(\.meanConcentricVelocity)
        if velocities.count == reps.count, let fastest = velocities.max(), let last = velocities.last, fastest > 0, reps.count >= 2 {
            velocityLoss = max(0, (fastest - last) / fastest)
        } else {
            velocityLoss = nil
        }
    }
}
