# Core Architecture, Kernel Boundary & Serialization Hardening

## Summary
Resolves high/medium Design and API audit findings: removes direct `OCCTSwift`/`OCCTEngine` calls in `STLExporter`/`ThreeMFExporter` (Invariant 4, `DSN-ca5a5e71`), eliminates swallowed errors in `SolverRunner`, `STLExporter`, and `MadePackage` (`DSN-baecfce9`, `DSN-7f8b503b`, `API-cc8b3227`), and updates `invariants.md` / stale docs.

## Architectural Invariants
Invariants 4, 7.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
UI/HIG refactoring (tracked in `apple-hig-universal-shell`).

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
