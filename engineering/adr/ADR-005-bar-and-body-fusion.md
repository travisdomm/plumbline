# ADR-005: Track the plate as a separate signal and fuse it with the skeleton
**Status:** proposed · **Date:** 2026-12-16
**Context:** Plate tracking scaled by plate diameter is the best-validated quantitative output a phone gives; skeletons give depth, posture and timing. No shipping product combines them.
**Decision:** Run both; align on one rep timeline. Bar height is the primary rep signal for barbell lifts when visible, joint angles the fallback.
**Consequences:** Two trackers in the frame budget; user must confirm plate size (non-standard plates break the scale); this is the core differentiator.

## Status note: first step taken

The first bar signal is the midpoint of the wrists (`BarSignal` in MotionCore), not a detected
bar. It gives a rep signal and a rough path at any camera angle, and it cannot give metres,
velocity in m/s, or a trustworthy path when a wrist is misread. Plate detection remains the
decision above; it is not built because no side-on barbell footage exists to test it on.

## Status note: plate detection built untested

`BarKit` now detects a plate as a circle (Hough gradient method, pure Swift) and derives a
scale from an assumed 450 mm plate. It was built before any side-on barbell footage existed,
by owner decision. Rep counting still runs on the hands and hips; nothing depends on the
plate yet, and no figure in metres may be shown to a user until VAL-003 covers it.
