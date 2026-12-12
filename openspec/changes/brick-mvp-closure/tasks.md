# Tasks: Brick Vertical Slice MVP Closure (Session 1 & Session 6 Milestone)

- [ ] Wire `SketchConstraint.Kind.equal` to `MadeCommands.swift` and `InspectorPanelView.swift` (`CLS-A-02`) + unit tests.
- [ ] Wire 3D Constant-Radius Fillet (`FeatureOperation.fillet`, `CommandSession`, `Solid > Fillet…`, persistent `cad_fillet` with undo; `#293`, `CLS-A-01`, `API-5e626692`, `REQ-6a1ebf60`).
- [ ] Add integrated `Join` / `Cut` / `Intersect` boolean modes to Extrude (`Feature.swift`, `OCCTEngine.swift`, `CommandSession.swift`, `CADTools.swift`).
- [ ] Add automated Brick Milestone E2E benchmark test (sketch -> boss/cut extrude -> fillet -> shell -> linear pattern + equation `2x4`->`2x8` -> STEP export -> Linear Static FEA von Mises) driven via both `.made`/`.part.ts` and MCP.
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
