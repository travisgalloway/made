# Epic 7 Surface Diagnostics (Zebra/Draft Heatmap) & 2D Drawing GD&T Frames

## Summary
Completes Epic 7.2 and 7.3: GPU zebra-stripe curvature continuity shader, draft-angle heatmap diagnostic overlay, and 2D drawing GD&T feature control frame annotations (with PDF/DXF export and MCP parity).

## Architectural Invariants
Invariants 2, 3, 5.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Full PMI 3D MBD annotations.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
