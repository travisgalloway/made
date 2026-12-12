# Tasks: Apple HIG (Icon Composer / Pixelmator Pro) UI Polish & Universal macOS/iPadOS Shell

- [ ] Add `.confirmationDialog` / undo guards on destructive Inspector removals (`UX-0f5826d9`), add `.accessibilityLabel`/`.help` to all 17 icon-only controls (`UX-8c7f7149`), fix non-STL export alert copy (`UX-06a53873`), and replace hardcoded overlay RGB values with `tokens.json` / semantic colors (`UX-7dadcbf9`).
- [ ] Replace AppKit `NSOpenPanel`/`NSSavePanel` calls with SwiftUI `.fileImporter`/`.fileExporter` and isolate remaining AppKit code behind `#if os(macOS)` shims so `project.yml` can enable `[macOS, iOS]` (`DSN-596926e0`, `REQ-966a86d7`).
- [ ] Incrementally extract modular Icon Composer / Pixelmator Pro-style progressive-disclosure inspector views from `InspectorPanelView.swift` with `#Preview` blocks verified via Xcode `RenderPreview`.
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
