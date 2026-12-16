# Human factors and ergonomics

Evidence: `../research/raw/03-technical-regulatory-feasibility.md` section 7.
Rules are numbered `HF-###` and referenced from requirements.

## 1. The physical task
The user is under load, braced, often side-on to the phone, 2-3.5 m away,
possibly wearing headphones, with chalked or sweaty hands, in noise, with
strangers walking past. Every interaction rule follows from that.

## 2. Camera placement
Starting points for validation. Consensus of vendor guidance is hip height,
2-3.5 m, side-on; none of it is independently validated. **[Likely]**

| Lift | View | Height | Distance | Must be visible |
|---|---|---|---|---|
| Back squat | Side (90 degrees) | Hip, ~1.0-1.2 m | 2.5-3.5 m | Head to feet, full bar travel, near-side plate |
| Deadlift | Side | Hip | 2.5-3.5 m | Floor contact to lockout |
| Overhead press | Side | Chest | 3-3.5 m | Bar at full lockout overhead |
| Barbell row | Side | Hip | 2.5-3.5 m | Torso angle, bar to torso |
| Bench press | Unresolved | Bench height | to be tested | Plates and uprights block the side view |
| Knee / symmetry set (v1.1) | Front | Hip | 2.5-3.5 m | Both knees, both feet, both plates |

A 45-degree view detects squats more often in one study but distorts 2D joint
angles; we standardise on true side view for measurement and test the
trade-off in VAL-001. **[Likely]**

## 3. Rules

| ID | Rule | Reason |
|---|---|---|
| HF-001 | Placement is coached by voice and one on-screen target, and verified before scoring | Placement is the largest controllable accuracy factor |
| HF-002 | Remember a successful placement per lift and location; re-setup in under 15 s | Repeat friction kills habit |
| HF-003 | During a set the screen shows one number (reps) and one colour state, nothing else | At 3 m legible characters must be about 15-18 mm tall; a phone fits two or three |
| HF-004 | During a set, feedback is audio: count, tempo tick, at most one short cue per rep | Looking at a screen under load changes head and neck position |
| HF-005 | Audio routes to headphones and ducks music; cues are under 4 words | Most gym users wear headphones; long sentences are missed |
| HF-006 | No corrective cue mid-rep on heavy sets; corrections arrive after the rep or set | A startle or distraction under a heavy bar is itself a hazard |
| HF-007 | No touch is required between "ready" and the end of the set | Chalk, sweat, distance |
| HF-008 | Set start/stop is automatic; a body gesture or Watch tap is the backup; voice commands are optional, never required | Speaking while braced is impractical; gym noise defeats speech recognition |
| HF-009 | Between-set controls have touch targets of at least 60 pt and work one-handed | Fatigued, gloved or chalked hands |
| HF-010 | Rest-period content is readable in 5 seconds: one headline, one focus | Rest is for recovery, not for reading |
| HF-011 | When tracking is lost, say why in plain words and how to fix it | Silent failure is read as "the app is broken" |
| HF-012 | Never present a check as failed when the cause was visibility | Trust |
| HF-013 | Tone is neutral and specific; no shaming, no praise inflation | Repetitive or judgemental coaching is a top complaint |
| HF-014 | Individual variation is normal: compare to the user's own baseline before any generic standard | Rigid models flag safe anatomy-driven stances |
| HF-015 | High-contrast, colour-blind-safe states (shape + colour), dark and bright gym lighting | Glanceability |
| HF-016 | Warn if the tripod position is in a walkway; suggest wall-side placement | Trip hazard, bystander privacy |
| HF-017 | Bystanders: no stored video by default; a visible recording indicator when saving | Gym etiquette and privacy law |

## 4. Tripod and device
- Phone in landscape for side views of barbell lifts (wider bar-path margin);
  portrait for overhead press. To be confirmed in VAL-007.
- Rear camera gives better image quality but hides the screen: acceptable
  because in-set feedback is audio. Front camera is offered for home users who
  want to see the overlay live.
- Recommend a tripod of at least 1.2 m; app works propped at lower heights
  with a stated accuracy caveat.

## 5. What must be tested with real people (not assumed)
Setup time and error rate for first-timers; cue intelligibility in gym noise
with and without headphones; whether users notice and understand "not
assessed"; glanceability of the rep digit at 3 m in bright and dim gyms.
