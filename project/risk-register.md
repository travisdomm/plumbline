# Risk register

L = likelihood, I = impact (1-5). Score = L x I.

| ID | Risk | L | I | Score | Mitigation | Owner |
|---|---|---|---|---|---|---|
| RISK-001 | Pose accuracy cannot support the form feedback users expect (back rounding, knee cave) | 4 | 5 | 20 | Scope checks to what VAL-001 supports; "not assessed" state; fused bar metrics carry the value | Eng |
| RISK-002 | Apple extends its free assessments to loaded lifting or opens the models to everyone | 3 | 5 | 15 | Compete on bar fusion, training history and setup; move fast; watch WWDC | Product |
| RISK-003 | Claims drift into medical-device or unsubstantiated territory | 3 | 5 | 15 | REQ-S rules; counsel review; no injury-risk score | Product |
| RISK-004 | Setup friction in crowded gyms causes abandonment before first value | 4 | 4 | 16 | Guided placement, saved placements, home-gym first | HF |
| RISK-005 | Commodity category: 30+ lookalikes, free base models, no moat | 4 | 4 | 16 | Validation data, clip library, fused metrics, trust positioning | Product |
| RISK-006 | Privacy law treats pose and video as health or biometric data | 3 | 4 | 12 | On-device, no face/hand landmarks, consent, adults only | Eng |
| RISK-007 | Thermal or battery limits on a 60-90 minute session | 3 | 4 | 12 | VAL-005 before committing to frame rate and device floor | Eng |
| RISK-008 | OS update breaks or changes the pose model | 3 | 4 | 12 | PoseProvider abstraction; regression clips on every beta | Eng |
| RISK-009 | Wearables (WHOOP, Apple Watch) own automatic rep logging | 4 | 2 | 8 | Do not sell rep counting alone; integrate with Health | Product |
| RISK-010 | Equipment makers bundle phone-camera tracking free | 3 | 3 | 9 | Serve free-weight lifters whose equipment has no app | Product |
| RISK-011 | Plate-scale assumption fails with non-standard plates | 3 | 3 | 9 | User confirms plate size; detect implausible scale | Eng |
| RISK-012 | Audio cue distracts a lifter under heavy load | 2 | 5 | 10 | HF-006: no mid-rep corrections on heavy sets | HF |
| RISK-013 | Research figures used here are wrong (sources unreachable, prices conflicting) | 3 | 3 | 9 | Evidence-gap list; verify before any pricing or pitch use | Research |
| RISK-014 | Consumers will not pay enough: ceiling ~$60-120/yr, no category winner in 7 years | 4 | 4 | 16 | Low cost base (no backend); coach tier as second line; test pricing in beta | Product |
| RISK-015 | No Mac available: camera and pose work cannot be built or run on Windows | 5 | 5 | 25 | DEC-012; keep all logic in framework-free MotionCore so it is testable anywhere | Owner |
