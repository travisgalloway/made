# Agent / MCP & Design-File Execution Parity for Full Curriculum

## Summary
Ensures an autonomous agent can execute every step of `docs/roadmap/curriculum.md` both by writing native `.made` / `.part.ts` design files and via the embedded MCP server (`CADTools.swift`), with persistent feature-tree mutations, normalized `cad_*` tool naming, and `cad_verify`/`cad_capture_snapshot` verification.

## Architectural Invariants
Invariants 1, 4, 7 (`DocumentModel` and `CADToolRegistry` on `@MainActor`, kernel off main thread).

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
Interactive-only viewport animations or AppKit dialogs.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
