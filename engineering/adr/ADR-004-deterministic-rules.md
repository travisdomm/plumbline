# ADR-004: Scoring is deterministic rules; no generative model in the loop
**Status:** proposed · **Date:** 2026-12-16
**Context:** Users report the same clip scored differently and observations that were not in the video (CMP-09). Trust is the main unsolved problem in the category.
**Decision:** Checks are explicit, versioned rules over filtered signals with three outcomes: pass, issue, not assessed. No LLM produces or modifies a verdict. A language model may later rephrase explanations, never decide them.
**Consequences:** Fewer, plainer checks; every verdict is explainable and reproducible; coverage grows only as fast as validation.
