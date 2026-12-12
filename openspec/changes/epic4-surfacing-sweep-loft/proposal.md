# Epic 4 Advanced Surfacing, Sweep, Multi-Section Loft, 3D Curves & Direct Body Ops

## Summary
Implements Epic 4.1–4.4: Sweep (path + guide rails + twist), Multi-Section Loft (G0/G1/G2), 3D Sketching & Helical Curves, Surface Modeling (Boundary/Fill, Trim, Extend, Knit/Stitch, Thicken), and Direct Body Ops (`moveBody`/`deleteBody` UI `CLS-A-07`, `Split Body`, `Scale Body`), with `.made` and MCP parity.

## Architectural Invariants
Invariants 1, 4, 7.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Sheet metal or mesh sculpting.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
