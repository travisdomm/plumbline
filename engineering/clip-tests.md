# Clip tests

Record of real footage run through `ClipAnalyzer`, with the count from watching the clip
next to the count from the engine. Feeds VAL-003. Hip traces from every clip are kept as
test fixtures in `app/MotionCore/Tests/MotionCoreTests/Fixtures/`, so the detector is
re-checked against them on every build. The video files themselves stay off `main`.

| Clip | View | Reps by eye | Engine, first run | Engine, after fix |
|---|---|---|---|---|
| squat-demo (Wikimedia, CC BY 3.0) | rear three-quarter, static | 2 | 2 | 2 |
| goblet-front-52106 (Mixkit) | front, static | 3 | 2 | 3 |
| wallball-752 (Mixkit) | front three-quarter, static | 2 | 0 | 2 |
| front-low-52116 (Mixkit) | front, low angle, camera moving | 1 | 0 | 1 |
| wide-moving-52117 (Mixkit) | wide, camera moving | 2 squats, then a lunge | 1 | 2 |

Hips were tracked in 100% of frames in all five clips, with no Vision errors.

## What the first run got wrong, and why

1. **Clip starts with the lifter already low** (wallball, front-low, wide). The detector took
   the first frame as the standing position and never corrected it, so no squat was ever
   deep enough relative to it. Fix: when the hips go above the assumed standing height, the
   standing height follows.
2. **Lifter does not stand all the way back up** (goblet, third rep). The rep only finished
   on a return to the original standing height. Fix: a rep also finishes when at least 70%
   of the descent is recovered and the hips hold still for half a second.

## Limits of this evidence

- Five clips, one lift (bodyweight or light squat), none filmed from the side, none with a
  barbell. Nothing here tests depth checks or bar tracking.
- The fixes were made after seeing these clips, so these five are no longer an independent
  test. New footage is needed to know whether the fixes generalise.
- wide-moving-52117 matches partly by luck: the lunge at the end is not counted only because
  the clip stops before the detector would have closed it. A lunge is not told apart from a
  squat.
- Two clips have a moving camera. The engine assumes a tripod; hip height is measured in
  the picture, so camera motion reads as body motion.
- Thresholds are fractions of picture height, so they depend on how large the lifter is in
  frame. Scaling by body size is not done yet.
- Phase timings (down, hold, up) were hand-checked on one clip only and ran 0.1 to 0.2 s short.
