# Architecture

**Status:** proposed; to be confirmed by the Phase 2 spike. Decisions: `adr/`.

## Stack
Swift, SwiftUI, AVFoundation, Apple Vision (2D body pose), Core ML (plate
detector), SwiftData (local store), HealthKit, AVAudioEngine. No backend in MVP.

## Pipeline
```mermaid
flowchart LR
    CAM["CaptureKit<br/>AVFoundation, 60 fps"] --> POSE["PoseKit<br/>PoseProvider protocol<br/>default: Apple Vision 2D"]
    CAM --> BAR["BarKit<br/>plate detect + track<br/>scale by plate diameter"]
    POSE --> GATE["Confidence gate<br/>+ person lock"]
    BAR --> GATE
    GATE --> VIEW["Setup verifier<br/>view, distance, framing"]
    GATE --> CORE["MotionCore (pure Swift)<br/>filtering, joint angles,<br/>rep state machine, tempo, velocity"]
    VIEW --> COACH
    CORE --> RULES["Check rules<br/>bound to required view<br/>pass / issue / not assessed"]
    CORE --> COACH["CoachKit<br/>feedback arbiter:<br/>audio in-set, visual between sets"]
    RULES --> COACH
    CORE --> STORE["Store<br/>SwiftData, on-device"]
    RULES --> STORE
    STORE --> HK["HealthKit (opt-in)"]
    COACH --> UI["SwiftUI app"]
    STORE --> UI
```

## Modules (Swift packages under `app/`)
| Module | Responsibility | Depends on | Testable off-device |
|---|---|---|---|
| `MotionCore` | Signal filtering, geometry, rep state machines, tempo, velocity, check rules. No Apple frameworks. | none | yes |
| `PoseKit` | `PoseProvider` protocol, Vision adapter, keypoint schema | Vision | adapter no, schema yes |
| `BarKit` | Plate detection and tracking, pixel-to-metre scale | Core ML, Vision | with recorded clips |
| `CaptureKit` | Camera session, frame timing, optional local recording | AVFoundation | no |
| `CoachKit` | Cue selection, rate limiting, audio routing | AVFAudio | logic yes |
| `Store` | Sessions, sets, reps, checks; export; HealthKit write | SwiftData, HealthKit | yes |
| `App` | Screens and navigation | all | UI tests |

`MotionCore` is deliberately framework-free so every number the app reports
can be unit-tested against recorded keypoint files, on any machine, and
replayed to prove REQ-N-002 (same input, same output).

## Exercise definition (data, not code)
Each lift is a versioned spec: required view, tracked signal for the rep cycle
(for example hip height or bar height), thresholds with hysteresis, minimum
phase durations, and the list of checks with the view each one needs. Adding a
lift is adding a spec plus validation clips.

## Data model (on-device)
`Session` 1-n `SetRecord` 1-n `RepRecord`; `SetRecord` 1-n `CheckResult`
(check id, status, reason, timestamp); optional local video file reference.
No face or hand landmarks are ever extracted (REQ-N-007).

## Performance budget (to be measured, VAL-005)
Pose + plate tracking + rules within one frame interval at 30 fps on the
oldest supported device; graceful drop to 30 fps capture if thermal state
rises. All figures unproven until the soak test.

## Not in MVP
Backend, accounts, cloud sync, Android, two-device capture.
