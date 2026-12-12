# Vertical Slice 0: Brick Milestone Closure (Session 1 & Session 6 Smoke Milestone)

## Summary
Closes the 3 remaining blockers for Vertical Slice 0 (the initial Session 1 & Session 6 Brick smoke milestone on the path to the full MIT RES.16-002 CAD/CAE Curriculum MVP): 2D Equal constraint UI, persistent 3D Constant-Radius Fillet across FeatureOperation/UI/MCP, and integrated Extrude Join/Cut/Intersect boolean modes, plus an end-to-end automated Brick benchmark test executable via both `.made`/`.part.ts` and MCP.

## Architectural Invariants
Invariants 1, 3, 4, 7, 9 (all upheld; kernel operations stay behind KernelClientProtocol).

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Variable-radius fillets, draft angles, and non-Brick curriculum models (tracked in subsequent Stories).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
