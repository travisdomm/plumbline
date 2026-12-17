# Demo: first real footage through the engine

**Date:** 2026-12-17 · **Tool:** `app/ClipAnalyzer` on a GitHub macOS runner
(same `PoseKit` + `MotionCore` code as the iPhone app).

| File | What it is |
|---|---|
| `squat-demo-annotated.mp4` | The clip with the skeleton and live rep count drawn on |
| `squat-demo-frames.png` | Six frames from it |
| `squat-demo-report.json` | Per-rep timings and tracking statistics |

## Source and licence
Clip: "Squat - exercise demonstration video.webm", Wikimedia Commons, by
FitnessScape, licensed [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/).
https://commons.wikimedia.org/wiki/File:Squat_-_exercise_demonstration_video.webm
Changes made: re-encoded to MP4, audio removed, skeleton and rep count overlaid.

## Result
| Measure | Value |
|---|---|
| Reps in the clip (counted by eye) | 2 |
| Reps counted by the engine | 2 |
| Frames with a person found | 213 of 213 |
| Frames with hips tracked | 213 of 213 |
| Rep 1 | down 0.87 s, hold 0.23 s, up 0.77 s |
| Rep 2 | down 0.80 s, hold 0.20 s, up 0.80 s |

## What this shows
- Apple Vision finds and follows a real lifter under a loaded barbell on the
  build runner, and the untuned rep detector counted this set correctly.
- Torso, shoulders, arms and hips follow the body closely throughout.

## What it does not show
- **One clip, two reps.** This is a demonstration, not validation (VAL-003 needs many lifters, lifts and loads).
- **Legs are the weak point.** The far leg's knee and ankle drop out in several
  frames, and at the bottom of the squat one knee is placed near the body's
  midline. Depth and knee checks could not be trusted from this view.
- **The view is wrong for our design.** The camera is behind and to the side,
  and the feet are cut off. Our spec calls for a true side view with the whole
  body in frame. That the count still worked is encouraging; the leg errors are
  what the spec predicts for an off-angle view.
- The tempo figures have not been checked against a frame-by-frame hand timing.
- Nothing here measures bar path or bar speed; `BarKit` is not built.
