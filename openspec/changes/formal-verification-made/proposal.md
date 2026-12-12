# Formal Verification Harness for `made`

## Summary
Establishes a practical formal & high-assurance verification harness for `made`'s own Swift codebase (`MadeCore`, `MadeApp`, `MadeKernelService`), grounded in peer macOS/CAD engineering practices (Apple, Zed, Point-Free, 1Password/Signal/Tailscale, Zoo):
1. **Quint state-machine spec + Swift trace-replay conformance tests** scoped strictly to `KernelClient` debounce/conflation and the 3-restarts-in-30s XPC circuit breaker (leaving `GestureArbiter` and `DocumentModel` undo to Swift Testing + DST).
2. **Deterministic Simulation Testing (DST)** with a virtual `Clock` + seeded scheduler for `KernelClient` and `DocumentModel` async/XPC/undo interleavings.
3. **Native Swift `libFuzzer` (`-sanitize=fuzzer,address`) & geometric property-based testing** on `DocumentModelCoder`, `DXF`/`SVG`/`STEP` importers, `ExpressionEvaluator`, `MCPServer`/`CADTools`, and geometric/topological invariants (watertightness, manifold edges, Euler-Poincaré characteristic, differential OCCT/Euclid checks).
4. **Swift 6 compiler-proven concurrency & sanitizer CI** (eliminating the remaining 20 `@unchecked Sendable` types per `DSN-e23fd152` and running TSan/ASan on kernel/document/XPC suites).
5. **Executable architectural proofs** (expanding `LayeringTests` to statically enforce all 9 invariants across every target).

## Out of Scope
- Full deductive verification of third-party C++ `OCCTSwift` internals or Metal GPU driver behavior.
- **Lean 4 proofs on `Orientation`/`Snapping`/`ExpressionEvaluator` (`#784`, deferred 2026-12-12):** Low ROI relative to toolchain/FFI maintenance; covered instead by Swift property-based tests and geometric fuzzing in Layer 6.

## References
- `docs/architecture/invariants.md`
- `docs/reviews/2026-12-11-design.md` (`DSN-ca5a5e71`, `DSN-e23fd152`)
