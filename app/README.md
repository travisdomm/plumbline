# app/

| Module | State |
|---|---|
| `MotionCore` | Started. Pure Swift, no Apple frameworks: rep detection, tempo, time under tension, velocity loss, geometry, three-state checks. 11 unit tests pass on Linux (Swift 6.0.3). Thresholds are placeholders until tuned on real clips (VAL-003). |
| `PoseKit`, `BarKit`, `CaptureKit`, `CoachKit`, `Store`, `App` | Not started. Need Xcode on a Mac and a physical iPhone. |

Run the tests:

```bash
cd app/MotionCore && swift test
```

`MotionCore` has only been exercised on synthetic motion traces. It has not
seen a real camera frame yet. Module layout: `../engineering/architecture.md`.
