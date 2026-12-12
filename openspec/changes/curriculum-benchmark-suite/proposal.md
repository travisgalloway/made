# MIT RES.16-002 Curriculum Benchmark E2E Acceptance Suite

## Summary
Automates the full MIT RES.16-002 Curriculum Benchmark Test Suite (Pencil/iPhone 6 Chassis, Logo Keychain/Topo Map, Fidget Spinner/Watch Case, Soda Can/Engraved Ring, Boat Hull/Banana, Control Tower/Trumpet, LEGO Brick/House/Drone, Cantilever Bracket/Drone Arm) verifying both `.made`/`.part.ts` design files and MCP agent execution.

## Architectural Invariants
Invariants 1–9.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Manual visual QA.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
