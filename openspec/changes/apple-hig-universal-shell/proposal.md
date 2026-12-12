# Apple HIG (Icon Composer / Pixelmator Pro) UI Polish & Universal macOS/iPadOS Shell

## Summary
Grounds `MadeApp` in native macOS 26 / iPadOS Apple HIG modeled on Apple Icon Composer and Pixelmator Pro: fixes destructive confirmations (`UX-0f5826d9`), accessibility labels (`UX-8c7f7149`), export alerts (`UX-06a53873`), semantic token colors (`UX-7dadcbf9`), migrates AppKit `NSOpenPanel`/`NSSavePanel` to SwiftUI `.fileImporter`/`.fileExporter` (`DSN-596926e0`, `REQ-966a86d7`, `UX-62e15b83`), and decomposes monolithic inspector/workspace views with `#Preview` coverage (`UX-7d658653`, `UX-8dcf9f38`).

## Architectural Invariants
Invariants 2, 3, 8, 9.

## Agent / MCP & Design-File Parity
All capabilities in this change must be executable both interactively in `MadeApp` (grounded in Apple HIG / Icon Composer / Pixelmator Pro) and autonomously by an agent via `.made` / `.part.ts` files and the embedded MCP server (`CADTools.swift`).

## Out of Scope
New geometry kernel features.

## References
- Curriculum tracker: `docs/roadmap/curriculum.md`
- Audit reports: `docs/reviews/2026-12-11-*.md`
