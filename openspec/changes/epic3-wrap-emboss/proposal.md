# Epic 3.4 Curved-Surface Wrap, Emboss, Deboss & Scribe

## Summary
Implements Epic 3.4: project closed 2D sketch profiles or text onto cylindrical, conical, or freeform B-Rep surfaces as raised embossments, recessed debossments, or split-face scribed labels (Session 4.5/5 Soda Can & Engraved Ring benchmarks), with `.made` and MCP parity.

## Architectural Invariants
Invariants 1, 4, 7.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
2D sketch text (already shipped under `DOC-28`).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
