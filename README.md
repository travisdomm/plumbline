# Plumbline (working codename)

iPhone app that turns a phone on a tripod into a movement coach: skeletal
tracking, rep counting, tempo / time-under-tension, velocity, and form-safety
feedback for strength training.

> "Plumbline" is a placeholder codename, not a cleared brand name.

## Status

| Phase | Gate | State |
|---|---|---|
| 0. Market research | Competitor scan, flows, top-10 selection | done, positioning approved |
| 1. Product definition | PRD + requirements baselined | drafted, awaiting review |
| 2. Technical spike | Pose accuracy validated on device | not started |
| 3. MVP build | TestFlight | not started |

## Map

| Folder | Owner discipline | Contents |
|---|---|---|
| `project/` | Systems engineering / PM | Charter, conventions, roadmap, risk register, decision log, traceability |
| `research/` | Product research | Method, raw notes (`raw/`), flowcharts (`flows/`), synthesis (`synthesis/`) |
| `product/` | Product management | Vision, personas, PRD, numbered requirements, user flows |
| `ergonomics/` | Human factors | Setup geometry, hands-free interaction, safety-critical UX rules |
| `engineering/` | Engineering | Architecture, ADRs (`adr/`), exercise specs, validation plan |
| `app/` | Engineering | iOS source (empty until Phase 2 gate) |

Start with `project/charter.md`, then `research/synthesis/`, then `product/prd.md`.
