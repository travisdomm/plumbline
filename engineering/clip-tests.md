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

## Bar tracking from the hands (deadlift clips)

The bar is not detected. Its position is taken as the midpoint of the wrists, which holds
while both hands are on the bar. A deadlift rep is counted when the bar returns to the floor.

| Clip | View | Reps by eye | Engine | Bar signal |
|---|---|---|---|---|
| deadlift-quarter-49436 (Mixkit) | three-quarter, static | 1 full, then a lift cut off at the top | 1 | 98% of frames |
| deadlift-front-47890 (Mixkit) | front, low, static | 1 full, then a lift cut off at the top | 1 | 100% of frames |
| deadlift-quarter-48971 (Mixkit) | three-quarter; a clean and press, lifter walks in | 0 deadlifts | 0 | 87% of frames, both hands in 62% |

These counts were right on the first run; nothing was tuned on these clips.

What the annotated videos show:

- The orange marker sits between the hands and follows the bar up and down. In the front
  view it rides about a hand's height above the bar, because Vision reports the wrist.
- On 49436 the far wrist is misplaced in some frames, which throws the marker sideways for a
  frame. The "sideways bar travel" figures (15% and 22% of torso length) are therefore not
  usable: neither clip is side-on, and outlier frames are not filtered.
- Lift, hold and lower times on 49436 (1.2 s, 1.0 s, 2.0 s) agree with the frames to about
  a quarter second. The hold on 47890 reads 0.16 s where the lifter stands about a second,
  because the bar sags slightly in the hands and leaves the pause band.
- A lift that ends at lockout when the clip stops is not counted. Counting at lockout
  rather than on the return is an open design choice.

## Plate detection (BarKit)

Built without side-on barbell footage, at the owner's direction. What exists as evidence:

- Synthetic pictures (drawn discs with a hub, a bar, noise and straight-edged clutter): the
  detector finds the disc within a few pixels and reports nothing when there is no disc.
  These are tests of the arithmetic, not of gyms.
- Ten frames from the stock clips, searching the whole picture with no hint from the pose.
  With the settings as committed: one large plate facing the camera was found correctly;
  two finds landed on or near plates seen at an angle without outlining them properly;
  seven frames returned nothing, of which two had a plate in view that was cut off or
  partly hidden, and the rest had only angled or edge-on plates. Looser settings also
  "found" a storage rack and a kettlebell; tighter ones lost the one correct find. The
  thresholds were chosen on that single correct find, which is no basis for trust.
- In the app's path the search is limited to a window around the hands and to radii sized
  from the torso. That should remove most false finds and is entirely unverified.
- First run through the clip analyser on macOS, on the Wikimedia bodyweight squat clip, which
  has no plate in it: a "plate" was reported near the hands in 8 of 213 frames (about 4%
  false finds), and the scale to metres was correctly withheld.

Scale to metres assumes a 450 mm plate and is withheld unless the plate is found in at
least 30% of frames with a steady size. No figure in metres has ever been produced from
real footage.

### Plate detector on side-on stills (17 Dec 2026)

First side-on evidence: 18 public still pictures (three each from six YouTube videos found by
searching "barbell squat side view"), whole-picture search, no pose hint, settings unchanged.

| Video | Plate in view | Result |
|---|---|---|
| Black plates, plain wall (2 videos) | 6 frames | 6 correct |
| Black plate in a busy rack | 3 frames | 1 correct, 1 miss with a false find on the rack, 1 miss (plate partly hidden) |
| Red plate in a busy rack | 3 frames | 3 misses |
| Light grey spoked plate, grey background | 3 frames | 3 misses |
| Empty bar, no plate | 0 frames | 3 correctly empty |

Plate present in 15 frames: 7 found correctly, 8 missed, 1 false find. The detector works on
dark plates against a plain background and fails on coloured or low-contrast plates and in
cluttered racks. It reads brightness only, which is the likely reason a red plate is missed.
The stills are not kept in the repository.

## Limits of this evidence

- Eight clips, none filmed from the side. No clip has a barbell squat; the only side-on barbell evidence is 18 still pictures. Nothing here tests
  depth checks, plate detection or scaling to metres.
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
