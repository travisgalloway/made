# Epic 8 CAE Assembly Contact (Frictionless/Bolt) & Orthotropic Materials

## Summary
Completes Epic 8.1 and 8.3: orthotropic material properties in `MaterialDefinition`/`MaterialLibrary` and real solver/CalculiX support for `.contact` (frictionless sliding) and `.bolt` connections (`CLS-A-05`, `REQ-b02e7268`), with `.made` and MCP parity.

## Architectural Invariants
Invariants 1, 4, 7.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
CFD or nonlinear plasticity (deferred).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
