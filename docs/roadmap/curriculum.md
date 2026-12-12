# CAD/CAE Curriculum & MVP Progress Tracker (`made` — Native macOS / iOS)

> **MVP Definition:** **MVP = completion of all capabilities defined in this CAD/CAE curriculum (Epics 1–8, Curriculum Benchmark Test Suite, Apple HIG native macOS/iPadOS UI, and full Agent/MCP + design-file executability).** The *Session 1 & Session 6 Brick Milestone* is **Vertical Slice 0** — the first end-to-end smoke milestone validating the kernel, UI, MCP, and FEA loop on the path to MVP.
>
> **Reference Baseline:** MIT RES.16-002 (*How to CAD Almost Anything*) & Andy Eskenazi's multi-CAD implementations (SolidWorks, Fusion 360, Onshape, Siemens NX, Inventor, Creo, Disney Edition), extended with native structural/thermal CAE.
>
> **UI Grounding:** Native **macOS 26 / iPadOS Apple HIG** inspired by **Apple Icon Composer** and **Pixelmator Pro** (canvas-first `NavigationSplitView`, unified toolbar, vibrancy/materials, compact progressive-disclosure inspectors, `#Preview` coverage) — never recreating legacy Windows/off-platform CAD chrome.
>
> **Agent Executability Requirement:** Every step of this MVP curriculum must be executable both interactively by a human **and autonomously by a coding/CAD agent** via:
> 1. Native design file formats (`.made` directory packages and `.part.ts` parametric scripts), and
> 2. The embedded MCP server (`CADTools.swift` over `--mcp-stdio` or loopback TCP `:9820`) with persistent feature-tree mutations, snapshot verification (`cad_capture_snapshot`), and `cad_verify`.

Last audited: `2026-12-11` (see [docs/reviews/2026-12-11-closure.md](../reviews/2026-12-11-closure.md)).

---

## Vertical Slice 0 (First Smoke Milestone): "Session 1 & Session 6 Brick Milestone"

Before executing the full MVP epic sequence (Epics 1–8), validate the end-to-end kernel, UI, agent/MCP, and FEA loop with this initial vertical slice:

| ID | Milestone Step | Human UI / Core | Agent / MCP & File Format | Status | OpenSpec Delta |
| --- | --- | --- | --- | --- | --- |
| **MVP-1** | Sketch plane + rectangle/circle + coincident/equal/dimension constraints | Solver & `WorkspaceModel` ready; missing `Equal` menu/Inspector button (`CLS-A-02`) | `.made` & `cad_add_sketch_entity` exist; needs `cad_add_sketch_constraint` parity | `In Progress` | `openspec/changes/brick-mvp-closure/` |
| **MVP-2** | Boss Extrude + Cut Extrude + Constant-Radius Fillet + Shell | Boss Extrude & Shell shipped; needs Extrude `Join`/`Cut`/`Intersect` + 3D Fillet feature/UI (`#293`, `CLS-A-01`) | `cad_fillet` is non-persistent (`API-5e626692`); needs persistent feature + undo + Cut Extrude MCP tool | `In Progress` | `openspec/changes/brick-mvp-closure/` |
| **MVP-3** | Linear Pattern + Global Parameter Equation (`2x4` → `2x8` brick) | Shipped (`Linear Pattern`, `DocumentParameter`, `ExpressionEvaluator`) | `.made` / `.part.ts` supported; needs MCP tools for parameters & 3D linear pattern | `Shipped (UI)` / `In Progress (MCP)` | `openspec/changes/brick-mvp-closure/` |
| **MVP-4** | STEP export + Linear Static FEA (fixed bottom, top load, von Mises overlay) | Shipped (`STEP` export, `LinearStaticSolver`, CalculiX `ccx`, Gmsh, Metal contour overlay) | Needs MCP tools for STEP export & FEA study setup/run/query | `Shipped (UI)` / `In Progress (MCP)` | `openspec/changes/brick-mvp-closure/` |

---

## MVP Scope: Epics 1–8 Progress Matrix

Summary (34 MVP stories across Epics 1–8): **14 Shipped**, **16 Half-Wired**, **4 Missing**.

### Epic 1: Core Architecture, Metal Viewport & File I/O
- [ ] **1.1 Metal 3D Viewport & Camera Rig** (`Half-Wired`) — Orbit/pan/zoom, Ortho/Perspective, View Cube shipped. **Gaps:** real-time section-plane clipping (`MetalRenderer`/`Shaders.metal`/UI), iPadOS universal target (`VIEW-2`).
- [x] **1.2 Selection & Picking Engine** (`Shipped`) — GPU/BVH ray-casting, hover preselection, selection filters, window/crossing marquee, bidirectional Navigator sync.
- [ ] **1.3 B-Rep Tessellation, Materials & Visual Styles** (`Half-Wired`) — 5 display modes & per-body appearance/materials shipped. **Gaps:** per-face color/appearance overrides.
- [ ] **1.4 Native Persistence & Exchange Formats** (`Half-Wired`) — `.made`, STEP, DXF/SVG import, STL/3MF export shipped. **Gaps:** IGES/STL import wiring (`#404`), OBJ import/export, USDZ/RealityKit AR/VR export, 2D sketch DXF/SVG export.

### Epic 2: 2D Parametric Sketching & Master Sketches (Sessions 1–3)
- [x] **2.1 Sketch Planes & Reference Geometry Projection** (`Shipped`) — Primary/datum/face planes, associative `Project Geometry` (`⌘J`).
- [ ] **2.2 2D Sketch Primitives & Splines** (`Half-Wired`) — Lines, arcs, circles, rectangles, polygons, slots, text shipped. **Gaps:** interactive 2D Control-Point & Interpolated Splines with tangent handles.
- [ ] **2.3 2D Geometric Constraint Solver** (`Half-Wired`) — Solver & DOF color coding shipped. **Gaps:** `Equal` UI/menu trigger (`CLS-A-02`), `Midpoint` and `Fix` constraints.
- [x] **2.4 Sketch Modification & Pattern Tools** (`Shipped`) — Trim, Extend, Offset, 2D Fillet/Chamfer, Mirror, Linear & Circular Sketch Patterns.
- [x] **2.5 Reference Image Canvas Calibration** (`Shipped`) — Raster underlay, 2-point scale calibration, opacity, Metal textured quad.
- [x] **2.6 Master Sketch Workflow Support** (`Shipped`) — Shared top-level sketch + planar region detection across downstream features.

### Epic 3: Solid Feature Modeling & History Tree (Sessions 1, 3 & 5)
- [x] **3.1 Datum & Reference Geometry** (`Shipped`) — 7 datum plane modes, datum axes, datum points, UCS.
- [ ] **3.2 Extrude & Revolve** (`Half-Wired`) — Revolve & Blind/Symmetric Boss Extrude shipped. **Gaps:** Extrude `Join`/`Cut`/`Intersect` modes, `Through All`/`Up to Face`/`Up to Vertex`, `draftAngle` kernel/UI wiring (`#296`).
- [ ] **3.3 Applied & Secondary Features** (`Half-Wired`) — Chamfer, Shell, Hole Tool shipped. **Gaps:** 3D Constant & Variable-Radius Fillet (`#293`), Rib/Web, standalone Draft, Shell per-face thickness overrides (`REQ-bc8f5fe9`).
- [ ] **3.4 Wrap / Emboss on Curved Surfaces** (`Missing`) — Project 2D profiles/text onto cylindrical/conical/freeform surfaces as emboss/deboss/scribe.
- [ ] **3.5 3D Patterns & Mirroring** (`Half-Wired`) — Mirror, Linear Pattern, Circular Pattern shipped. **Gaps:** Curve-Driven Pattern.
- [x] **3.6 Parametric Timeline & Persistent Topological Naming** (`Shipped`) — Rename, rollback bar, suppression, reorder, dependency cascade, `TopologicalResolver`.

### Epic 4: Advanced Surfacing & Complex Geometry (Session 4)
- [ ] **4.1 Sweep & Multi-Section Loft** (`Missing`) — Sweep (path + guide rails + twist) and Multi-Section Loft (`G0`/`G1`/`G2`).
- [ ] **4.2 3D Sketching & Helical Curves** (`Missing`) — 3D polylines/splines, surface-surface intersection, curve-on-face projection, parametric helices/spirals.
- [ ] **4.3 Surface Modeling & Solid Conversion** (`Missing`) — Boundary/Fill, Surface Trim/Extend, Knit/Stitch, Thicken.
- [ ] **4.4 Direct Boolean & Body Operations** (`Half-Wired`) — Combine shipped. **Gaps:** `moveBody`/`deleteBody` UI triggers (`CLS-A-07`), `Split Body`, `Scale Body`.

### Epic 5: Parametric Equations & Configuration Tables (Sessions 6–7)
- [x] **5.1 Global Variables & Equation Engine** (`Shipped`) — `DocumentParameter`, unit-aware `ExpressionEvaluator`, cycle detection.
- [x] **5.2 Design / Configuration Tables** (`Shipped`) — Named configurations, parameter/suppression overrides, BOM variant grouping.

### Epic 6: Multi-Body Assemblies, Kinematics & Exploded Views (Sessions 5–6)
- [x] **6.1 Assembly Hierarchy & Instancing** (`Shipped`) — Multi-part assemblies, nested sub-assemblies, instancing, grounded base.
- [ ] **6.2 Geometric Mates & Mechanical Joints** (`Half-Wired`) — Core mates & joints shipped. **Gaps:** Gear / Rack-and-Pinion ratios and joint travel limits.
- [ ] **6.3 Motion Preview & Interference Detection** (`Half-Wired`) — `BodySpatialIndex.checkInterference` exists in `MadeCore`. **Gaps:** UI command & volumetric viewport collision highlighting (`CLS-A-06`).
- [ ] **6.4 Exploded Views & Step Animations** (`Half-Wired`) — Named exploded states & trail lines shipped. **Gaps:** timeline scrub/play animation.

### Epic 7: 2D Engineering Drawings & Inspection (Sessions 5/7)
- [x] **7.1 Mass & Geometric Properties** (`Shipped`) — Volume, surface area, mass, center of mass, moments of inertia.
- [ ] **7.2 Model Inspection & Surface Diagnostics** (`Half-Wired`) — Measurement caliper shipped. **Gaps:** zebra-stripe curvature analysis & draft-angle heatmap overlays.
- [ ] **7.3 2D Drawing Sheets** (`Half-Wired`) — ANSI/ISO sheets, projected/iso/section/detail/exploded views, BOM, PDF/DXF shipped. **Gaps:** GD&T feature control frames.

### Epic 8: Computer-Aided Engineering (CAE) — Structural FEA & Thermal
- [ ] **8.1 Engineering Material Library** (`Half-Wired`) — Isotropic library shipped. **Gaps:** orthotropic material properties.
- [x] **8.2 B-Rep Mesh Generation** (`Shipped`) — Gmsh `VolumeMesher`, global/local refinement, quality diagnostics.
- [ ] **8.3 Boundary Conditions, Loads & Contact** (`Half-Wired`) — Structural/Thermal BCs & Bonded contact shipped. **Gaps:** Frictionless `.contact` & `.bolt` solver/CalculiX support (`CLS-A-05`).
- [x] **8.4 FEA & Thermal Solvers** (`Shipped`) — Linear Static, Modal/Eigenfrequency, Linear Buckling, Steady-State Thermal.
- [x] **8.5 Metal Post-Processing & Diagnostics** (`Shipped`) — Smooth contour overlays, customizable scales, deformed-shape slider, min/max callout pins, surface probes.

---

## Curriculum Benchmark Test Suite (E2E Acceptance Models)

Each benchmark model must have an automated test verifying both **design-file/script (`.made` / `.part.ts`)** and **MCP agent tool execution**:

| Benchmark Model | Target Epics | Human / Core Readiness | Agent / MCP Readiness | E2E Test Status |
| --- | --- | --- | --- | --- |
| **Parametric LEGO Brick (2x4 → 2x8) + FEA** | MVP, 2, 3, 5, 8 | Blocked on `Equal` UI, Cut Extrude, 3D Fillet | Needs persistent `cad_fillet`, parameter & FEA MCP tools | Planned (`Story 1`) |
| **Pencil & iPhone 6 Chassis** | 2, 3 | Blocked on 3D Fillet, per-face appearance | Needs feature-tree MCP coverage | Planned (`Story 12`) |
| **Logo Keychain & Topographical Map** | 2 | Blocked on 2D Splines | Needs spline MCP tool | Planned (`Story 12`) |
| **Fidget Spinner & Watch Case** | 2, 3 | Ready after 3D Fillet | Needs revolve/pattern MCP tools | Planned (`Story 12`) |
| **12oz Soda Can & Engraved Ring** | 3.4 | Blocked on Wrap/Emboss | Needs wrap/emboss MCP tool | Planned (`Story 12`) |
| **Boat Hull & Banana** | 4 | Blocked on Loft/Sweep/Surfacing | Needs loft/sweep MCP tools | Planned (`Story 12`) |
| **Airport Control Tower & Trumpet** | 4 | Blocked on 3D Sketch/Sweep/Thicken | Needs 3D curve/thicken MCP tools | Planned (`Story 12`) |
| **LEGO House / Tower Bridge & Drone** | 5, 6, 7 | Blocked on Gear/Limits, Exploded Anim, GD&T | Needs assembly/drawing MCP tools | Planned (`Story 12`) |
| **Cantilever Bracket & Drone Arm (CAE)** | 8 | Ready (Linear Static, Modal, Thermal) | Needs CAE study/solve MCP tools | Planned (`Story 12`) |
