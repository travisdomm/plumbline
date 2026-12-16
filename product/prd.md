# Product requirements document

**Version:** 0.1 draft · **Date:** 2026-12-16 · **Status:** awaiting owner approval (gate 1)

## 1. One sentence
A phone on a tripod that reads both the bar and the body, counts and times
every rep, and tells a lifter what to fix, what looked good, and what it could
not see.

## 2. Who it is for
| Persona | Situation | Job to be done |
|---|---|---|
| **P1 Self-coached lifter** (primary) | 1-5 years training, barbell lifts, home or commercial gym, already films sets occasionally | "Tell me objectively whether that set was good and whether I am progressing" |
| **P2 Returning / cautious lifter** | Coming back after time off, worried about doing it wrong | "Give me confidence I am moving consistently" |
| **P3 Coach** (v2) | Trains clients remotely | "Let me see my client's sets with numbers attached" |

Not for: rehab patients, under-18s, people wanting a class or content library.

## 3. Why now, and why us
- Base pose models are free and run on-device.
- The market is split between bar trackers and "AI form" apps; nobody joins them.
- Users distrust existing apps (non-repeatable scores, miscounts, billing tricks).
- Apple has made "the phone can watch me move" a mainstream expectation, and
  left loaded lifting untouched.

## 4. Core loop
```mermaid
flowchart LR
    A["Pick lift + enter load"] --> B["Guided tripod placement"]
    B --> C{"View good enough?"}
    C -->|"no"| B
    C -->|"yes"| D["Step in; set auto-starts"]
    D --> E["Audio: rep count, tempo, one cue"]
    E --> F["Rack the bar; set auto-ends"]
    F --> G["Set card: reps, tempo, TUT, bar speed,<br/>checks: pass / issue / not assessed"]
    G --> H{"More sets?"}
    H -->|"yes"| D
    H -->|"no"| I["Session summary + trend"]
    I --> J["Next session: targets from last time"]
```

## 5. Scope
MVP feature list and lift list: `../research/synthesis/feature-synthesis.md` section 3.
Numbered requirements: `requirements.md`. Screen-level flows: `user-flows.md`.

## 6. Principles (in priority order when they conflict)
1. **Never guess.** "Not assessed" beats a wrong call.
2. **Same input, same output.** Deterministic rules only.
3. **Eyes on the lift, not the phone.** Audio during, visuals between.
4. **Nothing leaves the phone** unless the user sends it.
5. **Value before paywall.** A full tracked set before any purchase prompt.

## 7. Success metrics
| Metric | Target | Basis |
|---|---|---|
| Time from first open to first tracked rep | under 2 min median | competitor setup complaints |
| Setup passes first try | 80% or more | to be measured (VAL-007) |
| Rep count exact per set | 95% or more of sets | independent phone-camera result |
| Sets with at least one check "not assessed" | reported, not minimised | honesty principle |
| Week-4 retention | set after beta | no reliable benchmark found |
| Free to paid | set after beta | **[Guessing]** |

## 8. Pricing hypothesis (DEC-003, open)
Free tier with real utility; Pro at roughly $60-80/yr or $8-10/mo; one SKU per
period; no charge at trial start. **[Guessing]** until live prices are verified
and tested.

## 9. Claims policy
Allowed and forbidden wording: `requirements.md` REQ-S section. Summary: this
is fitness technique feedback, not medical advice, not injury prevention.

## 10. Open questions for the owner
See `../project/decision-log.md`, items marked OPEN.
