# Epic 3 Solid Modeling Parity (Extrude End Conditions, Draft, Rib, Variable Fillet, Shell Overrides)

## Summary
Completes Epic 3.2, 3.3, and 3.5 gaps: Extrude end conditions (`Through All`, `Up to Face/Vertex`) and `draftAngle` (`#296`, `CLS-A-03`), Shell per-face thickness overrides (`REQ-bc8f5fe9`, `CLS-A-08`), Rib/Web, Variable-Radius Fillet, and Curve-Driven Pattern, with `.made`/MCP parity.

## Architectural Invariants
Invariants 1, 4, 7, 9.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Curved-surface Wrap/Emboss (Story 7) and Surfacing/Loft/Sweep (Story 8).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
