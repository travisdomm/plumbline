# Decision log

| ID | Date | Decision | Status | Rationale |
|---|---|---|---|---|
| DEC-001 | 2026-12-16 | "Tension" ships as time under tension, tempo and velocity-loss trend; no measured muscle tension | **Approved 2026-12-16** | Not observable from video; App Review 1.1.6 and FTC substantiation risk |
| DEC-002 | 2026-12-16 | Position as technique feedback, not safety or injury prevention | **Approved 2026-12-16** | FDA general-wellness line; Exer warning letter |
| DEC-003 | | Pricing and free/paid split | **OPEN** | Hypothesis: free core, Pro ~$60-80/yr. Needs live price check and user test |
| DEC-004 | | Product name (Plumbline is a codename) | **OPEN** | Needs trademark and App Store search; category is crowded with "Form*" names |
| DEC-005 | 2026-12-16 | MVP lifts: squat, deadlift, overhead press, row; bench metrics-only | **Proposed** | Side-view readability |
| DEC-006 | | Minimum iPhone model and iOS version | **OPEN** | Decide after VAL-005 |
| DEC-007 | 2026-12-16 | Adults only at launch | **Proposed** | COPPA lists gait patterns; minors and strength-safety claims |
| DEC-008 | | Engage counsel for claims and privacy review, and when | **OPEN** | Required before TestFlight (REQ-S-009) |
| DEC-009 | 2026-12-16 | Build the exercise layer in-house on free pose models; no SDK licence | **Proposed** | SDK vendors are fragile; per-user fees scale against us |
| DEC-010 | | First target segment: home-gym lifters vs commercial-gym lifters | **OPEN** | Home is easier (space, bystanders); commercial is larger |
| DEC-011 | 2026-12-16 | Positioning: reads the bar and the body, says what it could not see, gives the same answer twice | **Approved 2026-12-16** | Owner approval after Phase 0 review |
| DEC-012 | | How to get a Mac build path (owner's computer is Windows): buy or borrow a Mac, rent a cloud Mac, or build through GitHub Actions macOS runners to TestFlight. **Chosen: GitHub Actions** | **Approved 2026-12-16** | iOS apps can only be built with Xcode on macOS; an Apple Developer account ($99/yr) is also required for TestFlight |
| DEC-013 | | Apple Developer Program enrolment and the app's bundle identifier | **OPEN** | Needed before any build can reach an iPhone; see `engineering/build-and-release.md` |
