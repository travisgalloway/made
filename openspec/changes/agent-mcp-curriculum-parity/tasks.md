# Tasks: Agent / MCP & Design-File Execution Parity for Full Curriculum

- [ ] Audit all 30 registered MCP tools in `CADTools.swift`, normalize the 7 non-`cad_*` tool names (`API-1e3ac249`) with backward-compatible aliases, and update `AGENTS.md` (`API-e1b3cd0d`).
- [ ] Add persistent MCP tools for missing curriculum steps: sketch constraints (`cad_add_sketch_constraint`), extrude booleans/end conditions, persistent `cad_fillet`, 3D patterns, parameters/configurations, STEP/STL/3MF/USDZ export, and CAE study setup/solve/query.
- [ ] Verify `.made` package and `.part.ts` scripting schemas round-trip every curriculum feature cleanly.
- [ ] Add stdio MCP E2E test executing the Brick Milestone end-to-end without GUI interaction.
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
