# ADR-003: Multi-angle is sequential in MVP; two-phone capture is post-set and v2
**Status:** proposed · **Date:** 2026-12-16
**Context:** Live two-phone 3D on consumer devices is unproven; the working systems (Uplift, OpenCap) calibrate and reconstruct offline. Single-phone 3D is reported within about 1 degree of two-phone for tested tasks, so the value of a second view is occlusion and frontal-plane visibility.
**Decision:** MVP uses one phone with a prescribed view per lift. v1.1 adds an optional front-view set whose findings merge at report level. v2 explores two-phone post-set assessment.
**Consequences:** The brief's "various angles" is met by sequence, not simultaneity, at launch.
