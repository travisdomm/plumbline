# Project charter

**Date:** 2026-12-16 · **Status:** draft, awaiting owner approval

## Problem
People who lift without a coach have no objective feedback on form, range of
motion, tempo, or fatigue. Bad feedback loops cost progress and cause injury.
Coaches cost money and are not present for most sets.

## Concept
A phone on a tripod watches the set. The app draws a skeletal overlay, counts
reps, measures tempo, range of motion and velocity, flags form faults tied to
injury risk, and reports estimated loading per set.

## In scope (MVP)
- iPhone only, single rear or front camera, on-device processing
- A small set of barbell / bodyweight lifts done well (list in `product/prd.md`)
- Guided camera placement, hands-free operation, post-set review

## Out of scope (MVP)
- Android, Apple Watch, connected hardware
- Diagnosing or treating injury (medical-device territory, see `REQ-S`)
- Simultaneous two-device capture (candidate for v2, see `ADR-003`)

## Success criteria (to be confirmed with measurements in Phase 2)
1. Rep count accuracy and joint-angle error meet `VAL` thresholds on real gym footage.
2. A first-time user gets from app open to a tracked first rep in under 2 minutes.
3. Week-4 retention target set after competitor benchmarks (see `research/synthesis/`).

## Honest constraints
- A camera does not measure muscle tension. The app reports **time under
  tension** (measured) and **estimated joint loading** (modelled). It never
  presents an estimate as a measurement.
- Single-camera pose has known blind spots; some faults need a specific view.
  The app must say what it cannot see rather than guess.

## Disciplines and their artefacts
| Discipline | Accountable for |
|---|---|
| Systems engineering | requirements, traceability, risk, validation |
| Human factors / ergonomics | setup geometry, glanceability, hands-free control, safety UX |
| Product research | competitor evidence, user evidence, positioning |
| Engineering | architecture, pose pipeline, exercise models |
