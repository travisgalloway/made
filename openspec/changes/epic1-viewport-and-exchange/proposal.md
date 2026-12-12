# Epic 1 Viewport Section Clipping, Per-Face Appearance & Exchange Formats

## Summary
Completes Epic 1.1, 1.3, and 1.4: real-time Metal section-plane clipping, per-face color/appearance overrides, IGES & STL import wiring (`#404`, `CLS-A-04`), OBJ import/export, 2D sketch DXF/SVG export, and USDZ/RealityKit AR/VR export (with MCP tool parity).

## Architectural Invariants
Invariants 2, 3, 4, 5.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Surfacing or assembly kinematics.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
