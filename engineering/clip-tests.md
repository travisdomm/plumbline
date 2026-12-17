# Clip tests

Record of real footage run through `ClipAnalyzer`, with the count from watching the clip
next to the count from the engine. Feeds VAL-003. Hip traces from every clip are kept as
test fixtures in `app/MotionCore/Tests/MotionCoreTests/Fixtures/`, so the detector is
re-checked against them on every build. The video files themselves stay off `main`.

| Clip | View | Reps by eye | Engine, first run | Engine, after fix |
|---|---|---|---|---|
| squat-demo (Wikimedia, CC BY 3.0), barbell back squat | rear three-quarter, static | 2 | 2 | 2 |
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
- First runs through the clip analyser on macOS, on the Wikimedia squat clip. **Correction:**
  earlier versions of this log called that clip a bodyweight squat with no plate. It is a
  barbell back squat filmed from behind at an angle; the plates are in view but turned away
  from the camera, so they are not circles.
  - First detector: a "plate" in 8 of 213 frames; scale correctly withheld.
  - Improved detector: a "plate" in 100 of 213 frames, steady in size, and **a false scale
    was produced** (3.15 m per picture height, giving 1.2 m of travel for a squat). The
    cyan circle sat on the lifter's shoulder, between the hands. This is the failure the
    scale guard was meant to prevent, and it did not.
  - Guards added in response: plates are looked for only in frames judged side-on from the
    pose (shoulders nearly overlapping), and only at a radius plausible for a 450 mm plate
    given the torso length (0.33 to 0.62 of it; the shoulder was 0.27).
  - With the guards: side-on in 0 of 213 frames, no plate looked for, scale not assessed.
    The guards are untested in the other direction: no side-on video exists to show they
    still let a real plate through.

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

### Plate detector, improved (17 Dec 2026)

Scored the way the app uses it: the search is limited to a window around the hands and to
radii sized from the torso. The stills have no pose, so the hand position and torso length
were marked by eye and the hand position then moved 10 px across and 8 px down to stand in
for an imperfect wrist reading. A find counts when its centre is within 20 px of the plate.

Two sets of 18 stills (480x270) from six videos each: set 1 is the squat set above; set 2 is
deadlift and bench press videos. 15 frames in each set show a plate, 3 do not.

| Detector | Set 1 found | Set 2 found | Wrong place | False finds on the 6 no-plate frames |
|---|---|---|---|---|
| Before (brightness only) | 7 of 15 | 4 of 15 | 0 | 0 |
| After | 9 of 15 | 10 of 15 | 0 | 0 |

Changes: each colour channel is searched as well as brightness; weaker edges are accepted;
a rim must have the same contrast direction nearly all the way round (a solid disc does,
clutter does not); a plate partly cut off by the frame is judged only on the part in view;
the outer rim is preferred to the hub; the working picture is larger.

What still fails: the light grey spoked plate (0 of 3), a red plate in front of a rack
(0 of 3 on set 1, though 2 of 3 on a red plate in set 2), and a very large plate close to
the camera in the bench press video (0 of 3). Looser settings found up to 25 of 30 but
produced false finds on the no-plate frames; the committed settings favour finding nothing
over finding the wrong thing, because a wrong plate silently corrupts the scale.

Both sets were looked at while choosing settings, so neither is an independent test. The
evaluation script and hint files live outside the repository with the stills; the method is
as described here. The probe tool is `app/BarKit/Sources/barkit-probe`.

## Limits of this evidence

- Eight clips, none filmed from the side. One clip is a barbell squat, filmed from behind; the only side-on barbell evidence is 36 still pictures. Nothing here tests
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
