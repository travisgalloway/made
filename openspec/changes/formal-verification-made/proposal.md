# Formal Verification Harness for `made`

## Summary
Establishes a practical formal & high-assurance verification harness for `made`'s own Swift codebase (`MadeCore`, `MadeApp`, `MadeKernelService`), grounded in peer macOS/CAD engineering practices (Apple, Zed, Point-Free, 1Password/Signal/Tailscale, Zoo):
1. **Quint state-machine specs + Swift trace-replay conformance tests** (`KernelClient` debounce/conflation/XPC breaker, `GestureArbiter` mode-locking, `DocumentModel` rollback/undo).
2. **Deterministic Simulation Testing (DST)** with a virtual `Clock` + seeded scheduler for `KernelClient` and `DocumentModel` async/XPC/undo interleavings.
3. **Native Swift `libFuzzer` (`-sanitize=fuzzer,address`) & geometric property-based testing** on `DocumentModelCoder`, `DXF`/`SVG`/`STEP` importers, `ExpressionEvaluator`, and `MCPServer`/`CADTools`.
4. **Lean 4 verified pure-algorithm specs / differential oracles** (`Orientation` Z-up transforms, `Snapping` priority ordering, `ExpressionEvaluator` cycle/unit invariants).
5. **Swift 6 compiler-proven concurrency & sanitizer CI** (eliminating the remaining 20 `@unchecked Sendable` types per `DSN-e23fd152` and running TSan/ASan on kernel/document/XPC suites).
6. **Executable architectural proofs** (expanding `LayeringTests` to statically enforce all 9 invariants across every target).

## Architectural Invariants
Directly enforces and proves Invariants 1, 3, 4, 6, 7, 8, and 9 (`docs/architecture/invariants.md`) plus the right-handed Z-up convention.

## Out of Scope
Full deductive verification of third-party C++ `OCCTSwift` internals or Metal GPU driver behavior.

## References
- `docs/architecture/invariants.md`
- `docs/reviews/2026-12-11-design.md` (`DSN-ca5a5e71`, `DSN-e23fd152`)
