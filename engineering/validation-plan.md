# Validation plan

No published study covers phone pose accuracy on loaded barbell lifts with
plate occlusion. We have to measure it. Thresholds are **proposed** and get
fixed at the Phase 2 gate.

| ID | Test | Reference | Proposed pass threshold | Covers |
|---|---|---|---|---|
| VAL-001 | Joint-angle and depth error per lift and view | Two-phone OpenCap at minimum; marker mocap if a lab is available | Report error; ship a check only if its decision margin exceeds 2x measured error | REQ-F-004, 008, 010, 017 |
| VAL-002 | Confidence gate: effect of plates, rack uprights, loose clothing, low light, bystanders | Hand-labelled clips | No "issue" verdict on a frame set below the gate; bystander never tracked | REQ-F-002, 003, 011, 012 |
| VAL-003 | Rep count and tempo, including paused and grinding reps | Hand count, frame-stepped timing | Exact count in 95% of sets; tempo within 0.15 s | REQ-F-005..007 |
| VAL-004 | Bar velocity and path | Linear position transducer | Report bias and limits of agreement per lift and load; publish them | REQ-F-009, 010 |
| VAL-005 | 90-minute soak: frame rate, temperature, battery | Oldest supported iPhone | No thermal shutdown; frame rate stays at or above 30 fps | REQ-N-001, 003 |
| VAL-006 | Audio cue intelligibility in gym noise, with and without headphones | 10 users | 90% of cues correctly repeated back | REQ-F-013 |
| VAL-007 | First-time setup time and error rate in a real gym | 10 first-time users | Median under 2 min to first tracked rep; 80% pass first try | REQ-F-001, 002 |
| VAL-008 | Baseline learning does not flag a user's own consistent stance | Repeat sessions | Zero false "issue" on baseline-consistent reps | REQ-F-018 |
| VAL-009 | Two-phone post-set 3D feasibility | OpenCap | Go / no-go for v2 | REQ-F-020 |
| VAL-010 | Determinism: replay recorded keypoints 100 times | Self | Bit-identical outputs | REQ-N-002 |

## Test assets to build first
A consented clip library: 5+ lifters of varied build, 5 lifts, 3 loads, side
and front views, good and deliberately faulty reps, home and commercial gym.
This library is the project's most valuable engineering asset and the
regression suite for every OS update.
