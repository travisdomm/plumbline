# Conventions

## Identifiers
Every tracked item has a stable ID. IDs are never reused.

| Prefix | Item | Lives in |
|---|---|---|
| `REQ-F-###` | Functional requirement | `product/requirements.md` |
| `REQ-N-###` | Non-functional requirement | `product/requirements.md` |
| `REQ-S-###` | Safety / claims requirement | `product/requirements.md` |
| `HF-###` | Human-factors rule | `ergonomics/` |
| `ADR-###` | Architecture decision | `engineering/adr/` |
| `DEC-###` | Product / business decision | `project/decision-log.md` |
| `RISK-###` | Risk | `project/risk-register.md` |
| `CMP-##` | Competitor | `research/synthesis/competitor-matrix.md` |
| `VAL-###` | Validation test | `engineering/validation-plan.md` |

## Traceability
Competitor insight (`CMP`) -> requirement (`REQ`) -> design decision (`ADR`)
-> validation test (`VAL`). A requirement with no source and no test is a
defect in the document set. The matrix is `project/traceability.md`.

## Evidence tags
Every factual claim in research and product docs carries one of:
- **[Certain]** primary source or direct measurement
- **[Likely]** strong inference from multiple sources
- **[Guessing]** gap-fill; must be resolved before it drives a decision

## Files
- Markdown, kebab-case names, one topic per file.
- Diagrams are Mermaid, inline in Markdown (render on GitHub, diff as text).
- `research/raw/` is append-only source notes; conclusions go in `research/synthesis/`.
- Dates are ISO 8601 (`2026-12-16`).

## Change control
Baselined documents (PRD, requirements, architecture) change only with a
`DEC` or `ADR` entry explaining why.
