# Tasks: Core Architecture, Kernel Boundary & Serialization Hardening

- [ ] Route `STLExporter` and `ThreeMFExporter` tessellation through `KernelClientProtocol` (`DSN-ca5a5e71`).
- [ ] Surface structured errors instead of swallowing in `SolverRunner.run`, `STLExporter.tessellate`, and `MadePackage.init(directoryURL:)` (`DSN-baecfce9`, `DSN-7f8b503b`, `API-cc8b3227`).
- [ ] Update `docs/architecture/invariants.md` (`@unchecked Sendable` count and Enforcement Matrix) and fix stale `Euclid`/`OCCTSwift` version docs (Pass D).
- [ ] Run `make test-affected` and `make build` (`Made.xcodeproj`) and update `docs/roadmap/curriculum.md` & `docs/feature-matrix.md`.
