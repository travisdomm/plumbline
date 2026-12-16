# ADR-001: All inference runs on-device; no backend in MVP
**Status:** proposed · **Date:** 2026-12-16
**Context:** Cloud scoring apps draw the reliability and consistency complaints (CMP-09). Apple and Ray promise no video leaves the phone (CMP-03, CMP-08). Pose and video are plausibly consumer health data under Washington law.
**Decision:** Pose, plate tracking, rules and storage are local. No server.
**Consequences:** Lower cost and legal exposure; works offline; no cross-device sync or coach sharing until v2; model size and thermal limits bind us.
