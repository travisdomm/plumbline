# app/

| Module | State |
|---|---|
| `MotionCore` | Started. Pure Swift, no Apple frameworks: rep detection, tempo, time under tension, velocity loss, geometry, three-state checks. 11 unit tests pass on Linux (Swift 6.0.3). Thresholds are placeholders until tuned on real clips (VAL-003). |
| `Plumbline` (spike app) | Camera -> Apple Vision 2D body pose -> MotionCore; skeleton overlay and live rep count. Compiles in CI for the simulator. **Never run on a device**: overlay alignment, camera rotation and rep thresholds are unverified. |
| `PoseKit` | Apple Vision 2D adapter shared by the app and the analyzer. Compiles in CI. |
| `ClipAnalyzer` | macOS command-line tool: filmed clip in, annotated video + report out. Self-test passes in CI; not yet run on real footage. |
| `BarKit`, `CaptureKit`, `CoachKit`, `Store` | Not started. The spike keeps capture and pose in one file until the approach is proven on a phone. |

Run the tests:

```bash
cd app/MotionCore && swift test
```

Build and delivery: `../engineering/build-and-release.md`. Module layout: `../engineering/architecture.md`.
