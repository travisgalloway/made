# Epic 2 Interactive 2D Splines & Missing Sketch Constraints (Midpoint, Fix)

## Summary
Completes Epic 2.2 and 2.3: native interactive Control-Point and Interpolated 2D Splines with tangent handle weight/angle controls, plus `Midpoint` and `Fix` geometric constraints in `ConstraintSolver`, UI, `.made`, and MCP.

## Architectural Invariants
Invariants 1, 3, 7, 9.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
3D splines/helices (tracked in `epic4-surfacing-sweep-loft`).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
