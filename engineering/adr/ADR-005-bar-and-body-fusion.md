# ADR-005: Track the plate as a separate signal and fuse it with the skeleton
**Status:** proposed · **Date:** 2026-12-16
**Context:** Plate tracking scaled by plate diameter is the best-validated quantitative output a phone gives; skeletons give depth, posture and timing. No shipping product combines them.
**Decision:** Run both; align on one rep timeline. Bar height is the primary rep signal for barbell lifts when visible, joint angles the fallback.
**Consequences:** Two trackers in the frame budget; user must confirm plate size (non-standard plates break the scale); this is the core differentiator.
