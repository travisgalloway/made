# Tasks: Epic 8 CAE Assembly Contact (Frictionless/Bolt) & Orthotropic Materials

- [ ] Implement `.contact` (frictionless sliding) and `.bolt` assembly connections in `LinearStaticSolver` and `CalculiXDeckBuilder` (plus `.spring` in `CalculiXDeckBuilder`) (`CLS-A-05`, `REQ-b02e7268`).
- [ ] Add orthotropic material properties ($E_x, E_y, E_z, \nu_{xy}, G_{xy}$, etc.) to `MaterialDefinition`, `MaterialLibraryView`, solver decks, and MCP.
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
