# ADR-002: Apple Vision 2D behind a replaceable PoseProvider
**Status:** proposed · **Date:** 2026-12-16
**Context:** Vision 2D is free, on-device and works with either camera, but Apple publishes no accuracy figures and it lacks foot points. MediaPipe has 33 landmarks including feet, with an unconfirmed model licence and reported thermal throttling. ARKit body tracking is rear-only and has regressed across OS releases. Ultralytics YOLO-pose is AGPL.
**Decision:** Default to Vision 2D. Define one keypoint schema and a `PoseProvider` protocol. Benchmark MediaPipe in Phase 2 and switch only on measured evidence.
**Consequences:** One extra abstraction; protects against OS regressions and licence surprises. Requires a regression clip set run on every iOS beta.
