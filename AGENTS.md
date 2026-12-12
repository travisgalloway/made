# AGENTS.md

This file provides guidance to coding agents (`CLAUDE.md` and `.github/copilot-instructions.md` symlink here) when working with code in this repository.

`made` (macOS-native Aided Design and Engineering) is a native CAD application. Its core library (`MadeCore`) is a Swift 6 package in `macos/`, and its application bundle (`Made.app`), embedded kernel XPC service (`MadeKernelService.xpc`), app tests, and UI tests are built by `Made.xcodeproj` (generated from `project.yml` via XcodeGen). It uses SwiftUI for the interface, Metal 4 for rendering, `nicklockwood/Euclid` for pure-Swift CSG (Tier 1 fast preview engine), and `SecondMouseAU/OCCTSwift` for exact B-Rep geometry and STEP exchange (Tier 2 canonical B-Rep kernel, ADR-D1). An embedded MCP (Model Context Protocol) server lets external agents drive a CAD session over stdio. The GitHub repository is still named `wade`.

`openspec/` holds OpenSpec configuration (`openspec/config.yaml`), living specs (`openspec/specs/`), and change proposals (`openspec/changes/`).

`docs/` holds the architecture reference. Start at `docs/README.md`. The most relevant files:

- `docs/architecture/invariants.md` holds the nine rules. Read it before any substantial change.
- `docs/architecture/` covers the kernel, rendering, orientation, input, document model, agent API, and threading model.
- `docs/roadmap/phases.md` records what is built and what is next.
- `docs/feature-matrix.md` and `docs/test-plan.md` track every capability by ID, with its status, issue, and tests.
- `docs/reviews/` holds dated audit reports. `docs/parked-findings.md` holds findings with no ticket.
- `docs/guides/` covers building from source, testing, and conventions.
- `docs/design-system/` holds the UI tokens (`tokens.json`) and per-view guidelines. Read it before styling a view or picking a viewport color.
- `docs/architecture/adr/` holds accepted architecture decision records (ADRs).

## The removed web prototype

The original SvelteKit prototype was removed from the tree. Its code is in the git history at commit `fa75631`, and its documentation lives in `docs/archive/web-prototype/`. Do not restore it, and do not cite its files in new issues or docs.

CI (`.github/workflows/ci.yml`) and release packaging (`.github/workflows/release.yml`) run on `macos-26` and share toolchain setup and multi-tier dependency/build caching via `.github/actions/setup-swift/action.yml`. CI uses selective testing (`macos/scripts/test-affected.sh`) on non-draft pull requests touching `macos/**`, workflow, or build files, and runs the full test suite as a backstop on `push` to `main`, `merge_group`, or when fail-open infrastructure/dependency files change. Manual runs can be triggered with `gh workflow run ci.yml`.

## Commands

Run commands from the repository root using `make`, or directly from `macos/` with `swift`. Direct commands need `--build-system swiftbuild`, because only Swift Build compiles `Shaders.metal`. The package needs Swift 6 tools (`swift-tools-version: 6.2`) and targets macOS 26 on Apple silicon. Building needs the Metal Toolchain (`xcodebuild -downloadComponent MetalToolchain`), because shaders compile at build time.

| Task | Root Make Command | Direct Command |
| --- | --- | --- |
| Regenerate `Made.xcodeproj` | `make xcode` | `xcodegen generate --spec project.yml` |
| Build `Made.app` (with XPC service) | `make build` | `xcodebuild -project Made.xcodeproj -scheme Made -destination "platform=macOS" -derivedDataPath macos/.build/Xcode -clonedSourcePackagesDirPath macos/.build build` |
| Build SwiftPM `MadeCore` | `make build-core` | `swift build --package-path macos --build-system swiftbuild` |
| Build unit tests | `make build-tests` | `swift build --package-path macos --build-system swiftbuild --build-tests` |
| Build & sign `macos/.build/Made.app` | `make bundle` | `macos/scripts/bundle-app.sh` |
| Package release archives (dry-run) | `make package` | `macos/scripts/package-release.sh --dry-run` |
| Run the bundled app | `make run` | `macos/.build/Made.app/Contents/MacOS/Made` |
| Run the bundled app with MCP on stdio | `make run-mcp` | `macos/.build/Made.app/Contents/MacOS/Made --mcp-stdio` |
| Affected tests (selective against `origin/main`) | `make test-affected` | `macos/scripts/test-affected.sh --base-branch origin/main --mode unit` |
| All unit tests | `make test` | `swift test --package-path macos --build-system swiftbuild` |
| One test class | `make test FILTER=KernelClientTests` | `swift test --package-path macos --build-system swiftbuild --filter KernelClientTests` |
| One test | `make test FILTER=KernelClientTests/testRapidRequestsConflateToLatestValue` | `swift test --package-path macos --build-system swiftbuild --filter KernelClientTests/testRapidRequestsConflateToLatestValue` |
| Run UI panel tests | `make test-ui` | `xcodebuild test -project Made.xcodeproj -scheme Made -only-testing:MadeUITests` |
| Run viewport E2E tests (Metal 4) | `make test-viewport` | `MADE_UI_REQUIRE_METAL4=1 xcodebuild test -project Made.xcodeproj -scheme Made -only-testing:MadeUITests/ViewportSelectionUITests` |
| Clean artifacts | `make clean` | `swift package --package-path macos clean && rm -rf macos/.build` |
| Full local CI | `make ci-local` | `swift build --package-path macos --build-system swiftbuild --build-tests && swift test --package-path macos --build-system swiftbuild --skip-build` |
| First-time setup (Metal Toolchain and hooks) | `make setup` | `xcodebuild -downloadComponent MetalToolchain` |
| Install the git hooks | `make hooks` | `git config core.hooksPath .githooks` (run from the repository root) |

### Selective Testing & Agent Local Loop Rules

1. **Agent Local Loop Rule:** During edit loops and prior to opening a PR, run `make test-affected` (or `make test FILTER=<SuiteName>` for the specific suite under edit) instead of running the entire test suite (`make test`) on every iteration.
2. **FOSS Selective Testing Resolution (`macos/scripts/test-affected.sh`):**
   - Uses three-dot merge-base diffs (`git diff --name-only origin/main...HEAD`, never two-dot diffs) combined with `XcodeSelectiveTesting` (`mikeger/XcodeSelectiveTesting`, MIT) and `swift package --package-path macos dump-package` + `jq` reverse-dependency resolution:
     - Test-file-only edits (`macos/Tests/MadeCoreTests/<Suite>.swift`, `macos/Tests/MadeAppTests/<Suite>.swift`) execute only the touched Swift Testing suite(s).
     - `MadeApp` source changes (`macos/Sources/MadeApp/**`) execute `MadeAppTests` (skipping the 73 `MadeCoreTests` suites).
     - `MadeCore` source changes (`macos/Sources/MadeCore/**`) execute both `MadeCoreTests` and `MadeAppTests`.
3. **XCUITest Gating Rule:** Only run expensive `XCUITest` UI automation targets (`make test-ui` / `make test-viewport` against `Made.xcodeproj`) when UI/AppKit/SwiftUI/Metal targets (`MadeApp`, `MadeCore`, `MadeKernelService`, `UITests`, or `img/made.icon`) or their transitive dependencies are affected; run unit test targets otherwise.
4. **Fail-Open Full-Suite Bypass:** Both CI and `macos/scripts/test-affected.sh` force a **FULL test suite run** whenever `git diff --name-only origin/main...HEAD` matches global infrastructure, dependency lockfiles, or build/test harness configs:
   - `.github/workflows/**`, `.github/actions/**`, `Makefile`, `Dockerfile*`, `docker-compose*`
   - Lockfiles & package manifests: `macos/Package.resolved`, `macos/Package.swift`, `pnpm-lock.yaml`, `package-lock.json`, `uv.lock`, `poetry.lock`, `requirements*.txt`, `go.mod`, `go.sum`, `Cargo.lock`
   - Test & build harness configs: `*.xcodeproj/project.pbxproj`, `*.xctestplan`, `*.xcscheme`, `macos/scripts/bundle-app.sh`, `macos/scripts/test-affected.sh`, `macos/Support/**`, `.githooks/**`, `tsconfig*.json`, `vitest.config.*`, `jest.config.*`, `playwright.config.*`, `pyproject.toml`, `pytest.ini`, `conftest.py`, `build.rs`, `rust-toolchain*`
5. **Main / Merge Queue Backstop:** Pull requests run selective tests for fast feedback, while `push` to `main`, `merge_group`, and release tags run the full test suite.

Tests use Swift Testing (`@Test`) in 91 unit test files, 73 under `macos/Tests/MadeCoreTests` and 18 under `macos/Tests/MadeAppTests`. End-to-end and UI testing is organized into four validation layers under ADR-D10, using the `MadeUITests` target in `Made.xcodeproj` and offscreen golden image comparisons under `macos/Tests/Goldens/`.

The pre-commit and pre-push hooks (`.githooks/`) run every suite that calls `MTLCreateSystemDefaultDevice` when the change touches `macos/`. A failure or a skipped test blocks the commit or push, because CI runners may have no GPU. When a push touches `macos/Sources/MadeApp/`, `macos/Sources/MadeCore/Viewport/`, `macos/Sources/MadeCore/Input/`, or `macos/UITests/`, the pre-push hook verifies that a pass record exists at `macos/.build/viewport-pass/<tree-hash>` produced by `make test-viewport`. The hook runs no UI tests directly, avoiding keyboard and window focus disruption. The pre-push hook also blocks when the pushed ref is not the clean checkout, because the tests run against the working tree. Bypass deliberately with `git commit --no-verify` or `git push --no-verify`.

**Stage every change before you commit** (`git add -A`). The pre-commit hook tests the staged snapshot. It saves unstaged edits as a patch, runs the tests, and reapplies the patch. If reapplying fails, the hook prints the patch path and the `git apply` command to restore it. Untracked files under `macos/` block the commit, because SwiftPM would compile them into the build.

## Layout

```
project.yml                XcodeGen specification for Made.xcodeproj (Made, MadeKernelService, MadeAppTests, MadeUITests)
Made.xcodeproj/            Generated Xcode project consuming local SwiftPM package macos/ (MadeCore)
openspec/                  OpenSpec config, living specs, and change proposals
macos/
  Package.swift            MadeCore (library), MadeApp and MadeKernelService (executables), MadeCoreTests, MadeAppTests
  Support/                 Info.plist files and Hardened Runtime entitlements for Made.app and the kernel XPC service
  scripts/bundle-app.sh    Builds and signs macos/.build/Made.app via Made.xcodeproj (make bundle) with inside-out signing
  scripts/test-affected.sh Resolves affected SwiftPM unit test suites/targets and XCUITest targets (make test-affected)
  scripts/package-release.sh Builds and packages signed .dmg and .zip distribution archives with SHA256 checksums (make package)
  scripts/fetch-helpers.sh Acquires, verifies, or stubs pinned arm64 CAE helper binaries in Support/Helpers (make fetch-helpers)
  UITests/                 XCUITest sources built as MadeUITests target in Made.xcodeproj (ADR-D10)
  Sources/MadeCore/
    Kernel/                Types.swift (wire contract), KernelClient actor, KernelEngine, LocalKernelEngine, MeshStorage, EuclidEngine, OCCTEngine, TopologicalResolver, Geometry, ShapeEvaluator, ShapeNode, Transform, KernelClient+Default, FaultInjectingKernelClient, SketchEntity, SketchDOFStatus, HoleStandards
    Kernel/XPC/            KernelWire, KernelServiceHandler (service side), XPCKernelEngine (app side)
    Viewport/              MetalRenderer, MetalRenderer+Gizmo, RenderTypes, Shaders.metal, Orientation, Camera, CameraFraming, GridGenerator, AxesGenerator, SketchGeometryGenerator, ViewportState, RenderLoop (instrumentation), CommandHUDPlacement, ViewCube, UniformArena, MetalRenderer+MeshInstall
    Input/                 PointerRouter, GestureArbiter, Snapping, ViewportTool, Picking, Gizmo, ConstrainedTransform, SelectionFilter, SpatialIndex, PredictiveCommands, RadialMenuLayout
    Scene/                 DocumentModel (@Observable), DocumentConfiguration, CustomProperties, DocumentType, ComponentInstance, BillOfMaterials, AssemblyConstraint, AssemblyConstraintSolver, AssemblyConstraintSolverActor, Body, Feature, ExternalReference, DocumentParameter, ExpressionEvaluator, DSLFeatureDecomposer, DatumPlane, DatumEntities, Reference, ReferenceResolver, ModelEdgeEvaluator, SolidMeshApplier, KernelRegeneration, UnitSettings, KernelTolerances, DocumentSettings, SketchError, SketchProfileBuilder, SketchRegion, SketchOperations, SketchConstraint, ConstraintSystem, ConstraintSolver, ConstraintSolverActor, ConstraintInference, SketchRectangle, SketchSlot, SketchPolygon, SketchEllipse, RecomputeFailures, PartReloadController, PartFileWatcher, MetalRenderer+SolidMeshSink, BoundingBox
    Serialization/         DocumentModelCoder, MadeManifest, MadePackage, DocumentMigration, CrashRecovery, UTType+Made, STLExporter, ZipArchive, ThreeMFExporter
    Simulation/            SimulationStudy, SimulationMaterialAssignment, SimulationConnection, SimulationFixture, SimulationLoad, MeshSpecification, SolverConfiguration, SimulationStudyResults, SimulationResultFieldStorage, SimulationColorMap, SimulationContourSettings, SimulationContourGenerator, SimulationAnimationMode, SimulationLoadStep, CAEErrorCode, VolumeMesh, VolumeMesher, MSHParser, MeshGeometryAssociator, MeshQualityCalculator, MeshDisplayGenerator, SimulationUnitConversion, ThermalConductionSolver, LinearStaticSolver, ModalFrequencySolver, LinearBucklingSolver, FactorOfSafety, CalculiXDeckBuilder, SimulationProbe, SimulationProbeEvaluator, SimulationSummaryModels, SimulationSummaryEvaluator, SimulationReportGenerator
    Licenses/              LicenseCatalog and bundled license resources
    Agent/                 MCPProtocol, MCPServer, MCPLineFramer (input framing), CADTools (tool registry), HeadlessSnapshotProvider and HeadlessSnapshotTarget (stdio snapshots), SolidVerification, InAppAgentController (no caller in `MadeApp` since the Copilot tab was removed in #124)
    Scripting/             CADDSL (Swift result-builder DSL, for tests and library use), PartRuntime and PartTypes (`.part.ts` part files on JavaScriptCore, ADR-D6, #435)
    Platform/              AppKit and UIKit shims
  Sources/MadeKernelService/ main.swift: the kernel XPC service's XPCListener
  Sources/MadeApp/         MadeApp (@main, sidebar, console, and inspector commands, --mcp-stdio), ContentView, WorkspaceModel, WorkspaceTypes,
                           MadeCommands, NavigatorSidebarView, InspectorPanelView, ViewportCanvasView, ConsoleDrawerView,
                           MCPServerPopoverView, ViewportStatusBar, BarControls, PaneTabs, CommitNumberField, SettingsView, AppVersion, OpenSourceLicensesView,
                           CADMetalViewRepresentable, CommandSession, CommandPanelView, CommandHUDOverlayView, DimensionLabelsOverlayView, ViewCubeOverlayView,
                           SnapOverlayView, SimulationContourLegendOverlayView, EmptySceneGuidanceOverlayView, PredictiveCommandPopoverView, RadialMenuView, Document/MadeDocument,
                           Views/STLExportAccessoryView, Views/ThreeMFExportAccessoryView
  Tests/MadeCoreTests/     Swift Testing suites (including DocumentConfigurationTests, CustomPropertiesTests, ExpressionEvaluatorTests, ExchangeCorpusTests, STLExportTests, ThreeMFExportTests, DocumentParametersTests, CommandHUDPlacementTests, ViewCubeTests, PredictiveCommandTests, RadialMenuLayoutTests, UnitsAndTolerancesTests, BRepTessellationTests, SketchDOFStatusTests, SketchTests, SketchRegionTests, SketchOperationsTests, SketchProjectionTests, SketchSlotTests, SketchPolygonTests, SketchEllipseTests, ConstraintSolverTests, ConstraintInferenceTests, SolverRegressionCorpusTests, ConstrainedTransformTests, ChamferTests, ShellTests, HoleFeatureTests, FeaturePatternTests, ComponentInstanceTests, AssemblyDocumentModelTests, AssemblyDocumentCoderTests, AssemblyConstraintSolverTests, BillOfMaterialsTests, SimulationStudyTests, SimulationDocumentModelTests, SimulationDocumentCoderTests, SimulationResultFieldStorageTests, SimulationContourTests, VolumeMesherTests, MeshGeometryAssociatorTests, MeshQualityCalculatorTests, MeshDisplayGeneratorTests, SimulationUnitConversionTests, ThermalConductionSolverTests, FactorOfSafetyTests, CalculiXThermalDeckTests, SimulationProbeTests, SimulationSummaryTests, SimulationReportTests)
  Tests/MadeAppTests/      ConfigurationAppTests, CustomPropertiesUITests, DistributionTests, WorkspaceModelTests, CommandSessionTests, PredictiveCommandPopoverTests, RadialMenuViewTests, SettingsViewTests, EmptyStatesTests, ViewportStatusBarTests, SnapOverlayViewTests, MadeDocumentTests, ConstraintUITests, SketchRegionAppTests, SketchConstructionAppTests, SketchOperationsAppTests, SketchProjectionAppTests, SketchToolsAppTests, SketchStatusIndicatorTests, CADMetalViewRepresentableTests, AssemblyAppTests, BillOfMaterialsAppTests, SimulationStudyUITests, and application unit tests
  Tests/Goldens/           Stored reference scenes for offscreen golden comparison (ADR-D10, #321)
```

## Architectural invariants

`docs/architecture/invariants.md` is the canonical list. Source comments cite invariants by number, so **the numbers can never be reassigned**. If a task seems to require breaking one, stop and flag it.

1. **The kernel runs off the main thread.** Geometry and CSG run inside the `KernelClient` actor.
2. **Rendering is on-demand.** `MTKView.isPaused = true` and `enableSetNeedsDisplay = true`. Draw only on a camera move, a solid change, or an active interaction.
3. **The viewport is imperative, not reactive.** SwiftUI state drives panels only. Meshes and per-frame state never live in `@State`.
4. **The kernel sits behind our own interface.** UI and viewport code use `KernelRequest` and `KernelResult` from `Kernel/Types.swift`, never Euclid directly.
5. **Direct Metal 4 pipeline.** Rendering uses `MTL4CommandQueue`, argument tables, and residency sets through MetalKit, with MSL compiled at build time. Apple silicon only.
6. **Meshes cross boundaries as shared buffers** in unified memory (`.storageModeShared`).
7. **Thread-safe geometry execution.** Swift 6 strict concurrency, 60-ms debounce, and cancellation of superseded jobs.
8. **Navigation and editing never share a gesture.** The arbiter locks the mode on first movement and holds it until release.
9. **Precision comes from snapping and typed values, not steady fingers.**

Enforcement is weaker than the doc's matrix once claimed. Check `docs/architecture/invariants.md` for the current state before you rely on a test to catch a violation. Known gaps: 17 types are `@unchecked Sendable` (invariant 7, DSN-1eb23904).

## The kernel boundary (`Kernel/`)

- `Types.swift` is the wire contract: `KernelRequest`, `KernelResult<T>`, `MeshPayload`, `KernelError`.
- **Never throw across the boundary.** Every fallible call returns `KernelResult`. `KernelErrorCode` is a closed set: `kernelInitFailed`, `invalidParams`, `geometryFailed`, `unknownSolid`, `cancelled`, `workerCrashed`, `topologicalReferenceBroken`.
- **`SolidId` vs `JobId`.** A `SolidId` is stable across a solid's lifetime. A `JobId` is never reused, and stale results are dropped by `JobId`.
- In the bundled app, `KernelClient` runs geometry in the `MadeKernelService` XPC service through `XPCKernelEngine` (`KernelClient.makeDefault()`). `swift run` and tests use `LocalKernelEngine` in process. A service crash fails at most the job in flight with `worker-crashed`. The engine relaunches the service, emits `restarts()`, and `WorkspaceModel` and the stdio server regenerate every solid from the document. Three restarts in 30 s open a breaker that returns `kernel-init-failed`. Meshes cross as `xpc_shmem` regions (`MeshStorage`).
- `KernelClient` debounces requests 60 ms (`debounceDuration`) and conflates them per solid, with one pending slot each. `executePending` checks the job ID before it takes the slot, so a stale debounce task never strands a newer request.
- STEP import and export run through `OCCTEngine`. IGES has no entry point (#404). OCCT via OCCTSwift is the canonical B-rep kernel ([ADR-D1](docs/architecture/adr/ADR-D1-canonical-geometry-kernel.md), #142), with an App Store Swift fallback (#418). Euclid is permanently retained as the Tier 1 pure-Swift fast CSG preview engine and unit test backend ([ADR-D9](docs/architecture/adr/ADR-D9-fate-of-euclid-mesh-path.md), #247). `Package.swift` depends on Euclid and OCCTSwift.

## Rendering (`Viewport/`)

- `MetalRenderer` owns the pipeline and the per-solid `meshes` dictionary. `CADMetalViewRepresentable` hosts the `MTKView`.
- `RenderInstrumentation.shared` records `renderCount`, `drawCalls`, and the last `InvalidateReason`. Tests and the viewport status bar read it. Publish new viewport telemetry there.
- The ground grid (#102), axes indicator (#103), selection outline (#40), orbit, pan, and zoom navigation (#87), cursor-centered orbit and zoom (#385), viewport object picking (#69), and orthographic projection switching (#128) are built.

## Coordinate convention: right-handed Z-up

`Viewport/Orientation.swift` is the single source of truth: X is width, Y is depth, and Z is height. Read `Orientation.worldUp`, `groundNormal`, and `defaultViewDirection` instead of writing vectors inline. Euclid geometry mounts with zero rotation, so world space is kernel space.

## Input (`Input/`)

- `PointerRouter` chooses the channel. A pen always manipulates. A mouse decides click or drag at `mouseClickThresholdPx` (6 px).
- `GestureArbiter` locks navigate or manipulate on the first move.
- `Snapping` resolves vertex, then edge, then grid, by strict priority.
- `Picking` tests rays against candidate mesh bounds for nearest-hit solid selection and sub-element picking.
- `SelectionFilter` defines option sets restricting picking and preselection to faces, edges, vertices, bodies, sketch entities, and components.

All five are pure and unit-tested. `CADMetalViewRepresentable` calls them for mouse and pen input, object and sub-element picking, and selection filter enforcement. The touch path remains unwired.

## Document model and agent API

- `Scene/DocumentModel.swift` is the `@Observable` scene: objects, parameters with clamp ranges, transforms, and `addObject`/`removeObject`/`setParam`/`setTransform`. ADR-D2 ([ADR-D2](docs/architecture/adr/ADR-D2-modeling-paradigm-and-document-model.md), #143, #150) establishes the target hybrid modeling paradigm: an ordered linear feature list recording direct edits as features, with multi-body parts by default.
- `Agent/CADTools.swift` registers 12 MCP tools: `cad_get_scene`, `cad_add_solid`, `cad_set_param`, `cad_set_transform`, `cad_remove_solid`, `cad_measure`, `cad_boolean_operation`, `cad_reload`, `cad_get_diagnostics`, `cad_verify`, `cad_capture_snapshot`, `cad_rollback`. `MCPServer` speaks JSON-RPC 2.0 with protocol version `2024-11-05`.
- Tool failures return an `isError` tool result, not a JSON-RPC error object.
- The MCP popover (sparkles toolbar button) starts a TCP listener on port 9820 (`MCPServer.start`). It serves the window's own document, kernel, and renderer. The listener accepts connections only on the loopback interface (`requiredInterfaceType = .loopback`, #129).
- `--mcp-stdio` builds its own `DocumentModel` and still opens the window. The agent edits a document the window does not show. `HeadlessSnapshotProvider` serves snapshots from an offscreen renderer, tessellating the document before each capture.

## Conventions

- **Commits:** `<type>(<scope>): <description> (#issue) (#PR)`. Scopes match the `MadeCore` directories (`kernel`, `viewport`, `input`, `scene`, `agent`), plus `ui`, `infra`, and `docs`. Bodies are explanatory prose. They name the invariant the change upholds, say why alternatives were rejected, and describe how the change was verified.
- **Prefer many small, single-purpose files** over few large ones.
- **Swift 6 concurrency:** UI types and `DocumentModel` belong on `@MainActor`. Use `@unchecked Sendable` only with a stated, reviewed reason.
- **Issue titles from audits and research** start with a stable ID (`DSN-`, `API-`, `REQ-`, `UX-`, a capability ID such as `INPUT-3`, a research ID such as `BL-FND-01`, or `ADR-D1`). Keep the ID when you edit a title, because reruns match on it.
- **Check a dependency's current version and API before adding it.** Versions in the docs are guidance.

## Current phase

Phases 0 to 3 are complete, and the milestones for Phases 4.0 and 4A hold no open issues. Milestones 4B and 4C hold audit gaps (#552 to #558), and 4D and 4E are open, and `docs/roadmap/phases.md` lists the status of each. Close open gaps before you declare a phase done. Phase 4 (CAD depth) is split into milestones 4.0 (architecture decisions) and 4A to 4E. Phase 4.0 records ADR-D1 to ADR-D10, which gate the B-rep, document, solver, and testing work. ADR-D1 establishes OCCT via OCCTSwift as the canonical B-rep kernel with a clean-room Swift fallback (#142, #82, #418). ADR-D9 permanently retains Euclid as the Tier 1 fast CSG engine (#247). ADR-D2 establishes a hybrid modeling paradigm with a history-based feature list recording direct edits as features and multi-body parts by default, replacing the flat object array ([ADR-D2](docs/architecture/adr/ADR-D2-modeling-paradigm-and-document-model.md), #143, #150). ADR-D3 establishes query-based topological naming derived from generation history (`BRepTools_History`) with geometric signatures as fallback tie-breakers and prohibits raw face indices ([ADR-D3](docs/architecture/adr/ADR-D3-topological-naming.md), #144, #152). ADR-D4 adopts FreeCAD planegcs (LGPL-2.1) as the canonical 2D constraint solver with a clean-room Swift fallback in libs/ (#415) and rejects SolveSpace (GPLv3) ([ADR-D4](docs/architecture/adr/ADR-D4-2d-constraint-solver.md), #146, #37). ADR-D5 establishes out-of-process file deck execution for CalculiX ccx (structural/thermal) and Gmsh (volume meshing from OCCT B-rep) bundled in `Contents/Helpers/` (#413) as GPL mere aggregation, with clean-room pure-Swift fallback in `libs/` (#415-#417) for App Store/iPadOS and rejection of in-process GPL linking ([ADR-D5](docs/architecture/adr/ADR-D5-cae-solver-and-mesher-integration.md), #147). ADR-D7 defines `.made` as a directory package of canonical JSON, plain-text `.part.ts` part sources, imported assets, and regenerable binary caches (#83, #427, #376). ADR-D8 licenses `made` under `MPL-2.0`. LGPL-2.1 code such as OCCT may link into the app, and GPL code may not (`docs/architecture/adr/`). ADR-D10 defines the layered UI and viewport testing architecture, XCUITest harness outside SwiftPM targets, offscreen golden baselines, and pre-push pass-record gating ([ADR-D10](docs/architecture/adr/ADR-D10-ui-and-viewport-testing.md), #549). Phases 5 to 8 hold the v1 and Later research items: assemblies, drawings and materials; simulation; breadth; and advanced work. The Mac MVP agent workflow is file edits by external agents plus MCP inspection (#427 to #429). The V2 milestone targets macOS 27 and adds in-app agents on Apple's Foundation Models.
