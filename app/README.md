# app/

| Module | State |
|---|---|
| `MotionCore` | Started. Pure Swift, no Apple frameworks: rep detection, tempo, time under tension, velocity loss, geometry, three-state checks, bar position estimated from the wrists, bar path. 19 unit tests pass on Linux (Swift 6.0.3), including replays of traces from eight real clips (`engineering/clip-tests.md`). Thresholds are still placeholders (VAL-003). |
| `Plumbline` (spike app) | Camera -> Apple Vision 2D body pose -> MotionCore; skeleton overlay and live rep count. Compiles in CI for the simulator. **Never run on a device**: overlay alignment, camera rotation and rep thresholds are unverified. |
| `PoseKit` | Apple Vision 2D adapter shared by the app and the analyzer. Compiles in CI. |
| `ClipAnalyzer` | macOS command-line tool: filmed clip in, annotated video + report out. Self-test passes in CI. Run on eight stock clips; a file name containing `deadlift` is counted from the bar, anything else as a squat from the hips. |
| `BarKit` | Started. Pure Swift: finds a plate as a circle, in colour, and turns its size into a scale in metres. 7 unit tests on synthetic pictures pass on Linux. On 30 side-on still pictures it finds 19 plates with no false finds (`engineering/clip-tests.md`). **Never run on moving side-on footage.** Wired into `ClipAnalyzer` only. |
| `CaptureKit`, `CoachKit`, `Store` | Not started. The spike keeps capture and pose in one file until the approach is proven on a phone. |

Run the tests:

```bash
cd app/MotionCore && swift test
```

Build and delivery: `../engineering/build-and-release.md`. Module layout: `../engineering/architecture.md`.
