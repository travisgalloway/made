# Epic 6 Assembly Kinematics, Gear/Limits, Interference UI & Exploded Animation

## Summary
Completes Epic 6.2–6.4: Gear & Rack-and-Pinion motion ratios, joint min/max travel limits, Assembly > Check Interference UI + volumetric Metal collision highlighting (`CLS-A-06`), and exploded view timeline scrub/play animation, with `.made` and MCP parity.

## Architectural Invariants
Invariants 1, 2, 3, 7.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Dynamic multi-body physics (MBD).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
