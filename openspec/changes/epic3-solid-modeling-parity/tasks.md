# Tasks: Epic 3 Solid Modeling Parity (Extrude End Conditions, Draft, Rib, Variable Fillet, Shell Overrides)

- [ ] Wire `ExtrudeParams.draftAngle` and `Through All` / `Up to Face` / `Up to Vertex` end conditions across `OCCTEngine`, `KernelRegeneration`, `CommandSession`, `InspectorPanelView`, and `CADTools` (`#296`, `CLS-A-03`).
- [ ] Wire Shell `perFaceOverrides` in `CommandSession` and compact HIG inspector (`REQ-bc8f5fe9`, `CLS-A-08`).
- [ ] Implement Variable-Radius Fillet, Rib/Web, standalone Draft, and Curve-Driven Pattern with topological naming and MCP tools.
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
