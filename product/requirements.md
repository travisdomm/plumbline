# Requirements

Priority: M = must (MVP), S = should (v1.1), C = could (v2).
Source = competitor insight or research section. Verified by = `engineering/validation-plan.md`.

## Functional
| ID | Requirement | Pri | Source | Verified by |
|---|---|---|---|---|
| REQ-F-001 | Guide the user to a prescribed camera view per lift (distance, height, angle) with live feedback | M | CMP-04, CMP-03, raw/03 s7 | VAL-007 |
| REQ-F-002 | Block scoring until full body and full bar travel are in frame and keypoint confidence passes a threshold | M | raw/03 8.2-13 | VAL-002, VAL-007 |
| REQ-F-003 | Lock onto one person; ignore bystanders | M | raw/03 7.2 | VAL-002 |
| REQ-F-004 | Draw a live skeleton overlay | M | brief | VAL-001 |
| REQ-F-005 | Detect set start and end from movement without touch | M | raw/03 7.3 | VAL-003 |
| REQ-F-006 | Count reps per supported lift | M | brief, CMP-01 | VAL-003 |
| REQ-F-007 | Measure per-rep tempo (eccentric, pause, concentric) and time under tension | M | gap C-2 | VAL-003 |
| REQ-F-008 | Measure range of motion and squat depth in side view | M | CMP-05 | VAL-001 |
| REQ-F-009 | Track the plate in side view: bar path, mean concentric velocity, velocity loss across the set | M | CMP-01 | VAL-004 |
| REQ-F-010 | Present bar and body metrics on one rep timeline | M | gap C-1 | VAL-001, VAL-004 |
| REQ-F-011 | Report each technique check as pass / issue / not assessed, with the reason when not assessed | M | CMP-05, CMP-10 | VAL-002 |
| REQ-F-012 | Enable a check only in a camera view that supports it | M | raw/03 8.2-4 | VAL-002 |
| REQ-F-013 | Speak rep count and at most one cue per rep; route to headphones and duck music | M | CMP-08, CMP-01 | VAL-006 |
| REQ-F-014 | Log sets with load; show trends (volume, e1RM, tempo, velocity) | M | CMP-02 | review |
| REQ-F-015 | Post-set video review with overlay, stored locally, deletable | M | CMP-01 | review |
| REQ-F-016 | Write workouts to Apple Health with consent | M | raw/02 s6 | review |
| REQ-F-017 | Front-view set: gross knee tracking, lateral shift, bar tilt, with stated uncertainty | S | raw/03 8.2-3 | VAL-001 |
| REQ-F-018 | Learn the user's own baseline (stance, depth) and compare against it | S | CMP-07 anti-pattern | VAL-008 |
| REQ-F-019 | Weight and target suggestions for the next session | S | CMP-04, CMP-07 | review |
| REQ-F-020 | Two-phone, post-set 3D assessment | C | CMP-06, CMP-11 | VAL-009 |
| REQ-F-021 | Coach sharing | C | CMP-20 | review |

## Non-functional
| ID | Requirement | Pri | Source | Verified by |
|---|---|---|---|---|
| REQ-N-001 | All inference on-device; core features work offline | M | CMP-03, CMP-09 anti-pattern | VAL-005 |
| REQ-N-002 | Identical video produces identical results | M | CMP-09 anti-pattern | VAL-010 |
| REQ-N-003 | Sustain analysis for a 90-minute session on the oldest supported iPhone without thermal shutdown | M | raw/03 8.2-14 | VAL-005 |
| REQ-N-004 | Pose model sits behind a replaceable interface | M | raw/02 s3 | ADR-002 |
| REQ-N-005 | No account needed to complete a first tracked set | M | CMP-10 | review |
| REQ-N-006 | No video, keypoints or metrics leave the device without an explicit user action | M | raw/03 8.2-8 | review |
| REQ-N-007 | Do not extract or retain face or hand landmarks; no stored body template for identification | M | raw/03 8.2-9 | review |
| REQ-N-008 | Published accuracy statement with method, per lift and view | S | CMP-11, App Review 1.4.1 | VAL-001..004 |

## Safety and claims
| ID | Requirement | Pri | Source |
|---|---|---|---|
| REQ-S-001 | Never display muscle tension or activation as a measured value | M | raw/03 s4, App Review 1.1.6 |
| REQ-S-002 | Label any modelled quantity "estimate" at the point of display | M | raw/03 4.4 |
| REQ-S-003 | No injury-risk score, no "prevents injury", "safe form", "rehab", "diagnose" wording in product or marketing | M | raw/03 6.1-6.5 |
| REQ-S-004 | Show "For general fitness. Not medical advice." at onboarding and in settings | M | App Review 1.4.1 |
| REQ-S-005 | Adults only (18+) at launch | M | raw/03 6.4 |
| REQ-S-006 | No in-set message that requires the lifter to look at the screen | M | HF-003 |
| REQ-S-007 | Never cue a mid-rep correction on a near-maximal rep; deliver after the rep or set | M | HF-006 |
| REQ-S-008 | No lumbar-rounding or butt-wink verdict; show as "not assessed" | M | raw/03 8.2-2 |
| REQ-S-009 | Legal review of claims and privacy policy before TestFlight | M | raw/03 s6 |
