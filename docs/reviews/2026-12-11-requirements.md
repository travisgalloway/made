# Requirements Audit Report — 2026-12-11

## 1. Scope
- **Date:** 2026-12-11 (`run: 20261211-085014`)
- **Repository:** `travisgalloway/made`
- **Coverage:**
  - Pass R1: 244 `Shipped` rows in `docs/feature-matrix.md` & 289 closed-completed GitHub issues / 5 findings

## 2. Findings
1. **REQ-966a86d7** (`high`, `CONFIRMED`, `matrix-overclaim`) — `docs/feature-matrix.md` (`VIEW-2`): Marked `Shipped`, but `MadeApp` has no iPadOS target and fails iOS compilation due to 5 unguarded `import AppKit` files. Corrected to `In progress` in `docs/feature-matrix.md`. *Disposition: Story 4 (`apple-hig-universal-shell`).*
2. **REQ-bc8f5fe9** (`high`, `CONFIRMED`, `criterion-unmet`) — `docs/feature-matrix.md` (`DOC-41`): Claims per-face shell thickness overrides, but `CommandSession` hardcodes `perFaceOverrides: [:]`. Corrected to `In progress`. Deduped with `CLS-A-08`. *Disposition: Story 2 (`epic3-solid-modeling-parity`).*
3. **REQ-6a1ebf60** (`high`, `CONFIRMED`, `criterion-unmet`) — `docs/feature-matrix.md` (`AGENT-34`): `cad_fillet` mutates transient mesh only with no persisted feature or undo. Deduped with `CLS-A-01` & `API-5e626692`. *Disposition: Story 1 (`brick-mvp-closure`).*
4. **REQ-b02e7268** (`high`, `CONFIRMED`, `criterion-unmet`) — `docs/feature-matrix.md` (`SIM-1`): Exposes `.contact` (frictionless) and `.bolt` connections in UI that solvers silently skip. Deduped with `CLS-A-05`. *Disposition: Story 11 (`epic8-cae-contact-orthotropic`).*
5. **REQ-ab97c1ec** (`medium`, `CONFIRMED`, `criterion-unmet`) — `docs/feature-matrix.md` (`DOC-45`): `moveBody` and `deleteBody` lack UI menu/CommandSession triggers. Corrected to `In progress`. Deduped with `CLS-A-07`. *Disposition: Story 8 (`epic4-surfacing-sweep-loft`).*

## 3. Decisions Needed
- None (closed issues are never reopened; follow-up Stories track remediation).

## 4. Not Audited
- None.
