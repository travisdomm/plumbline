import Foundation

/// One completed repetition. Durations are seconds; displacement is in the
/// unit of the input signal (metres when the bar is plate-scaled).
public struct Rep: Sendable, Codable, Equatable {
    public var index: Int
    public var startTime: Double
    public var endTime: Double
    public var eccentric: Double
    /// Hold at the turnaround: bottom for a squat, lockout for a deadlift.
    public var pause: Double
    public var concentric: Double
    public var rangeOfMotion: Double
    /// Distance covered during the timed concentric phase.
    public var concentricDisplacement: Double
    /// True when tracking dropped out mid-rep for longer than the allowed gap.
    /// The rep is still counted; its technique checks must be "not assessed".
    public var trackingLost: Bool

    public var timeUnderTension: Double { eccentric + pause + concentric }

    /// Mean concentric velocity, in signal units per second.
    public var meanConcentricVelocity: Double? {
        concentric > 0 ? concentricDisplacement / concentric : nil
    }
}

/// Counts and times reps from a one-dimensional position signal (bar height
/// or hip height). A rep is a departure from the rest position by at least
/// `minRangeOfMotion` followed by a return to it.
///
/// Thresholds use hysteresis so jitter around a boundary cannot double-count.
/// All values are placeholders until tuned against real clips (VAL-003).
public struct RepDetector: Sendable {
    public struct Config: Sendable, Codable, Equatable {
        public enum Start: String, Sendable, Codable {
            /// Lift begins at the high position; the first phase lowers the load (squat, bench press).
            case top
            /// Lift begins at the low position; the first phase raises the load (deadlift, overhead press).
            case bottom
        }

        public var start: Start
        /// Excursion from rest that opens a rep.
        public var departThreshold: Double
        /// Distance from rest inside which the rep is considered finished. Must be below `departThreshold`.
        public var returnThreshold: Double
        /// Smallest excursion that counts as a rep; shallower movements are discarded.
        public var minRangeOfMotion: Double
        /// Band around the turnaround extreme treated as the pause.
        public var pauseBand: Double
        /// Shortest plausible rep. Faster cycles are treated as noise.
        public var minRepDuration: Double
        /// Longest tracking gap inside a rep before it is flagged.
        public var maxTrackingGap: Double
        /// Tracking gap after which an open rep is abandoned.
        public var abandonAfterGap: Double
        /// Share of the excursion that must be recovered before a rep may finish by
        /// settling short of the old rest position (the lifter did not stand all the way up).
        public var settleRecovery: Double
        /// How long the signal must hold still, within `returnThreshold`, to finish a rep that way.
        public var settleDuration: Double

        public init(
            start: Start,
            departThreshold: Double,
            returnThreshold: Double,
            minRangeOfMotion: Double,
            pauseBand: Double,
            minRepDuration: Double = 0.4,
            maxTrackingGap: Double = 0.25,
            abandonAfterGap: Double = 3.0,
            settleRecovery: Double = 0.7,
            settleDuration: Double = 0.5
        ) {
            self.start = start
            self.departThreshold = departThreshold
            self.returnThreshold = returnThreshold
            self.minRangeOfMotion = minRangeOfMotion
            self.pauseBand = pauseBand
            self.minRepDuration = minRepDuration
            self.maxTrackingGap = maxTrackingGap
            self.abandonAfterGap = abandonAfterGap
            self.settleRecovery = settleRecovery
            self.settleDuration = settleDuration
        }
    }

    /// Seconds for the rest position to follow slow drift (for example the lifter re-setting their stance).
    static let restTimeConstant = 1.0

    public let config: Config
    public private(set) var reps: [Rep] = []

    private var rest: Double?
    private var open: [(time: Double, excursion: Double)] = []
    /// Idle samples since the signal was last at rest, so a rep's timing starts where the movement did.
    private var preroll: [(time: Double, excursion: Double)] = []
    private var lastSeen: Double?
    private var gapFlag = false
    /// After an abandoned rep, wait for a return to rest: a rep counts only if its start was seen.
    private var awaitingRest = false

    public init(config: Config) {
        precondition(config.returnThreshold < config.departThreshold, "hysteresis requires returnThreshold < departThreshold")
        self.config = config
    }

    public var isMidRep: Bool { !open.isEmpty }

    /// Feed one frame. `height` is the tracked height (larger = higher), or
    /// nil when the confidence gate rejected the frame. Returns the rep that
    /// this frame completed, if any.
    @discardableResult
    public mutating func add(time: Double, height: Double?) -> Rep? {
        guard let height else {
            if let seen = lastSeen, isMidRep, time - seen > config.abandonAfterGap {
                open.removeAll()
                preroll.removeAll()
                gapFlag = false
                awaitingRest = true
            }
            return nil
        }
        let previousSeen = lastSeen
        if let seen = lastSeen, isMidRep, time - seen > config.maxTrackingGap {
            gapFlag = true
        }
        lastSeen = time

        guard let restHeight = rest else {
            rest = height
            return nil
        }
        // Distance travelled away from rest, positive in the working direction.
        let excursion = config.start == .top ? restHeight - height : height - restHeight

        if open.isEmpty {
            if excursion < -config.returnThreshold {
                // Beyond rest on the far side: the recording began mid-rep, or the lifter
                // re-set. Rest follows, so a start at the bottom of a squat cannot pin it low.
                awaitingRest = false
                let offset = config.returnThreshold / 2
                rest = config.start == .top ? height - offset : height + offset
                preroll = [(time, -offset)]
            } else if excursion <= config.returnThreshold {
                awaitingRest = false
                preroll = [(time, excursion)]
                // Follow slow drift of the rest position, only while essentially still.
                if abs(excursion) <= config.returnThreshold / 2, let previous = previousSeen {
                    let alpha = 1 - exp(-(time - previous) / RepDetector.restTimeConstant)
                    rest = restHeight + alpha * (height - restHeight)
                }
            } else if awaitingRest {
                return nil
            } else if excursion >= config.departThreshold {
                open = preroll + [(time, excursion)]
                preroll.removeAll()
            } else {
                preroll.append((time, excursion))
            }
            return nil
        }

        open.append((time, excursion))
        guard excursion <= config.returnThreshold else { return settle(time: time, height: height) }
        defer {
            open.removeAll()
            preroll = [(time, excursion)]
            gapFlag = false
        }
        return close()
    }

    /// Finishes a rep whose return stopped short of the old rest position, once the
    /// signal has recovered most of the excursion and held still. Rest moves to where it settled.
    private mutating func settle(time: Double, height: Double) -> Rep? {
        guard let first = open.first, time - first.time >= config.settleDuration else { return nil }
        let peak = open.map(\.excursion).max() ?? 0
        guard peak >= config.minRangeOfMotion else { return nil }
        guard let windowStart = open.lastIndex(where: { time - $0.time >= config.settleDuration }) else { return nil }
        let window = open[windowStart...].map(\.excursion)
        guard let low = window.min(), let high = window.max(),
              high - low <= config.returnThreshold,
              high <= peak * (1 - config.settleRecovery) else { return nil }
        // The rep ended when the stillness began, not when it was confirmed.
        open.removeSubrange((windowStart + 1)...)
        let rep = close()
        open.removeAll()
        preroll = [(time, 0)]
        gapFlag = false
        rest = height
        return rep
    }

    private mutating func close() -> Rep? {
        guard let first = open.first, let last = open.last else { return nil }
        let peak = open.map(\.excursion).max() ?? 0
        guard peak >= config.minRangeOfMotion, last.time - first.time >= config.minRepDuration else { return nil }

        // The pause is the contiguous stretch around the extreme that stays inside the band.
        let peakIndex = open.firstIndex { $0.excursion == peak } ?? 0
        var lower = peakIndex, upper = peakIndex
        while lower > 0, open[lower - 1].excursion >= peak - config.pauseBand { lower -= 1 }
        while upper < open.count - 1, open[upper + 1].excursion >= peak - config.pauseBand { upper += 1 }

        let outbound = open[lower].time - first.time
        let pause = open[upper].time - open[lower].time
        let inbound = last.time - open[upper].time
        let startsAtTop = config.start == .top

        let rep = Rep(
            index: reps.count + 1,
            startTime: first.time,
            endTime: last.time,
            eccentric: startsAtTop ? outbound : inbound,
            pause: pause,
            concentric: startsAtTop ? inbound : outbound,
            rangeOfMotion: peak,
            concentricDisplacement: startsAtTop ? open[upper].excursion - last.excursion : open[lower].excursion - first.excursion,
            trackingLost: gapFlag
        )
        reps.append(rep)
        return rep
    }
}
