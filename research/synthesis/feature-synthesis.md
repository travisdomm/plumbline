# Feature synthesis: best of the ten + our concept

## 1. What we take from each

| From | Take | Avoid |
|---|---|---|
| CMP-01 Metric Lift | Plate-scaled bar path and velocity; spoken per-rep numbers; generous free tier | Bar-only view of the lift; missed reps on deadlifts |
| CMP-02 Flex AI | Form feedback lives inside the workout log, so there is a reason to open the app every session | $100+/yr price for four lifts |
| CMP-03 Apple | On-device, no video stored, framing prompt, retake any time, calm tone | Assessment-only; we must be a training companion |
| CMP-04 Tempo | Placement solved by design; load logged automatically; weight suggestions | Proprietary hardware and lock-in |
| CMP-05 CueForm | Checklist of real coaching cues with an explicit **"unclear"** state; bar path tied to checkpoints | Three lifts, post-set only, unsettled pricing; claiming spine checks a skeleton cannot support |
| CMP-06 Uplift | Proof that two tripods + two iPhones is acceptable to motivated users; time-synced pairing | Cloud dependence, coach-operated workflow |
| CMP-07 Peloton IQ | Reps + form + suggested weight in one loop | Rigid "one right way" model that flags anatomy |
| CMP-08 Ray | Voice-first coaching, camera opt-in, music-friendly | Repetitive coach lines; camera that only counts |
| CMP-09 Gymscore | Score history that shows improvement over time | Non-repeatable scores, hallucinated observations, trial billing tricks |
| CMP-10 Form Coach | Tells the user **why** tracking was lost | No business model, no depth |
| CMP-11 OpenCap (ref) | Publish error bars; state what was validated | Research-grade UX |
| CMP-12 Hinge (ref) | Later path: employer / payer channel | Entering regulated care at launch |

## 2. Our concept, checked against the evidence

| Idea in the brief | Verdict | What ships instead |
|---|---|---|
| Skeletal wireframe from a phone on a tripod | Feasible **[Certain]** | Live overlay, on-device |
| Various angles | Feasible sequentially; two-phone live 3D is not **[Likely]** | One phone, prescribed view per lift; optional second-angle set; two-phone post-set mode in v2 |
| Best form | Partly. Large, in-plane faults only **[Likely]** | View-bound checks with pass / issue / **not assessed** |
| Safety | Cannot be a claim without trials **[Likely]** | "Technique feedback"; no injury-risk score |
| Shows tension | Not measurable from video **[Certain]** | Time under tension, tempo, velocity-loss fatigue trend, muscles targeted (reference), modelled joint load later and labelled |
| Count reps | Feasible, >95% in independent tests **[Likely]** | Per-exercise state machine with confidence gate |

## 3. The product that falls out

**Positioning:** the only lifting app that reads the bar *and* the body, tells
you what it could not see, and gives the same answer twice.

### Differentiators (ranked)
1. **Fused bar + body analysis.** Plate tracking for path and velocity, skeleton for depth, timing and posture, in one rep timeline. No shipping product does this. (gap C-1)
2. **Guided, verified setup.** The app coaches the tripod into position and refuses to score until the view is good enough. Placement is the largest controllable accuracy factor.
3. **Honest output.** Every check is pass / issue / not assessed. Deterministic rules, so the same video always yields the same result. Accuracy published with method.
4. **Tempo and time under tension as first-class metrics.** Almost no competitor reports them.
5. **Audio-first in-set, rich review between sets.** At 2-3 m a phone screen can show one number and one colour.
6. **Private by construction.** On-device, no upload, no account required to start.

### Feature set by release

| Feature | MVP | v1.1 | v2 |
|---|---|---|---|
| Guided placement with live quality meter | x | | |
| Skeleton overlay, auto set start/stop | x | | |
| Rep count, tempo (down / pause / up), time under tension | x | | |
| Range-of-motion and depth check (side view) | x | | |
| Bar path + mean velocity + velocity loss (side view) | x | | |
| Audio cues to headphones, large-digit display | x | | |
| Set log with load, e1RM trend, Apple Health write | x | | |
| Post-set video review with overlay (local only) | x | | |
| Front-view set: gross knee tracking, left/right shift, bar tilt | | x | |
| Individual baselines (your normal stance and depth) | | x | |
| Programs and weight suggestions | | x | |
| Apple Watch remote + rest timer | | x | |
| Two-phone post-set 3D assessment | | | x |
| Modelled joint load (labelled estimate) | | | x |
| Coach sharing tier | | | x |

### MVP lifts
Back squat, conventional deadlift, overhead press, barbell row: all read well
from a side view. **Bench press ships as metrics-only** (reps, tempo, bar
speed): rack uprights and plates block the side view and no placement has been
validated. **[Likely]**

### Explicitly not built
- A single opaque "form score" out of 100.
- Lumbar rounding / butt-wink detection (the skeleton carries no spine shape).
- A live muscle heat-map presented as measured activation.
- Cloud or LLM in the scoring loop.
- Any injury-risk number.
