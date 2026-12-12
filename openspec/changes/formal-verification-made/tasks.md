# Tasks: Formal Verification Harness for `made`

- [ ] Add `formal/quint/kernel_client.qnt` spec for `KernelClient` (60 ms debounce, per-solid conflation, `JobId` stale-drop, 3-in-30s XPC breaker) plus a `MadeCoreTests` trace-replay harness.
- [ ] Add Deterministic Simulation Testing (DST) harness with an injectable virtual `Clock` and seeded scheduler driving `KernelClient` and `DocumentModel` concurrency/crash/undo interleavings.
- [ ] Add Swift `libFuzzer` (`-sanitize=fuzzer,address`) targets and property-based geometric invariant tests (watertightness, manifoldness, Euler-Poincaré characteristic, `Orientation`/`Snapping`/`ExpressionEvaluator` properties) for `DocumentModelCoder`, `DXF`/`SVG`/`STEP` importers, `ExpressionEvaluator`, and `MCPServer`.
- [ ] Audit and eliminate the remaining 20 `@unchecked Sendable` conformances (`DSN-e23fd152`) and add a `--sanitize=thread` / `--sanitize=address` CI verification job.
- [ ] Expand `LayeringTests` to enforce Invariant 4 (`OCCTSwift`/`OCCTEngine` restricted to `Kernel/`) and Invariant 3 across all `MadeCore` and `MadeApp` directories.
- [ ] Update `docs/architecture/invariants.md` Enforcement Matrix and `docs/test-plan.md` with verified proof/check statuses.
