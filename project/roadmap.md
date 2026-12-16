# Roadmap and stage gates

No dates are committed until Phase 2 measurements exist.

| Phase | Work | Exit gate | Status |
|---|---|---|---|
| 0 Research | Competitor scan, flows, top-ten, synthesis | Owner accepts positioning | **done; positioning approved 2026-12-16** |
| 1 Definition | PRD, requirements, HF rules, architecture, validation plan | Owner approves PRD v1.0; open DEC items closed | **drafted, awaiting review** |
| 2 Technical spike | Capture + Vision 2D + plate tracking prototype; clip library; VAL-001..005 | Measured accuracy supports the MVP check list; device floor chosen | **MotionCore tested; camera spike app compiles in CI**; on-phone testing blocked on Apple Developer enrolment (DEC-013) |
| 3 MVP build | 4 lifts + bench metrics, guided setup, audio, set log | VAL-003, 006, 007, 010 pass | not started |
| 4 Closed beta | TestFlight, 30-50 lifters | Retention and setup metrics; legal review complete (REQ-S-009) | not started |
| 5 Launch | App Store | Accuracy statement published | not started |
| 6 v1.1 / v2 | Front-view checks, baselines, programs; then two-phone, coach tier | per feature | not started |

## Immediate next actions
1. Owner: review `research/synthesis/` and `product/prd.md`; decide OPEN items in `decision-log.md`.
2. Close evidence gaps 1-4 (`research/synthesis/evidence-gaps.md`).
3. Start Phase 2 on a Mac: nothing iOS can be compiled or run in the cloud workspace used so far.
