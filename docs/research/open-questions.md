# USDT and PyProof Open-Question Register

| Field | Value |
|---|---|
| Document ID | REG-PYP-OPEN-001 |
| Version | 0.2.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Unresolved mathematical and engineering decisions constraining phase acceptance |
| Created | 2026-12-14 |
| Updated | 2026-12-16 |

This register records unresolved questions and proposed dispositions. A proposed disposition is not a maintainer-approved decision. Phase reports and ADRs record rationale and scope.

| ID | Question | Phase 00–03 result / proposed disposition | Remaining decision or evidence | Status |
|---|---|---|---|---|
| OPEN-PYP-001 | Is gradual typing mandatory, optional or an extension? | Native dynamic typing is mandatory; gradual typing is proposed as an optional future extension. | Maintainer approval; future gradual extension needs separate rules/metatheory. | Proposed resolution |
| OPEN-PYP-002 | Which exact STT/HOL source fragment is embedded? | Church-style simple types iota, o, A -> B; higher-order lambda/application; connectives; type-indexed forall/exists; equality. No choice, description or type-variable quantification. | Maintainer approval; derivation system and full preservation proof. | Proposed resolution |
| OPEN-PYP-003 | What universe hierarchy is used? | Predicative cumulative Type_i, no Type-in-Type, with impredicative Prop-valued Π proposed; Σ remains predicative. | Maintainer approval and universe/consistency/admissibility proof. | Proposed resolution |
| OPEN-PYP-004 | Which external proof assistant checks metatheory? | Lean 4.37.0 pinned for initial research package, without Mathlib. This is not the product kernel. | CI confirmation, assumption audit and maintainer approval. | Proposed resolution |
| OPEN-PYP-005 | What is Rust kernel assurance target? | Not changed; see ADR-PYP-001. | Reconcile ADR/register before Phase 10 gate. | Open |
| OPEN-PYP-006 | What Python semantic baseline is frozen? | Python 3.15 / CPython 3.15.3 proposed; runner proposal Ubuntu 24.04 x86-64, standard GIL-enabled build. | Record exact CI build and approve patch-update policy. | Proposed resolution |
| OPEN-PYP-007 | How are threads and free-threaded Python handled? | Excluded from initial sequential pilot and claims based on it. | Long-term thread/free-threaded semantics remain open before Phase 08 claims. | Partially resolved — initial scope only |
| OPEN-PYP-008 | What is floating-point target? | Floating point excluded from initial pilot and coverage claim. | Specify CPython float model before Phase 12 claims. | Partially resolved — initial scope only |
| OPEN-PYP-009 | What is minimum end-to-end prototype? | Existing exact-shape integer increment pilot inspected; structural certificate checker and finite tests are present. | Run on CPython 3.15.3; preserve logs; no formal USDT proof claimed. | In progress |
| OPEN-PYP-010 | What native-extension boundary is claimed? | Native extensions excluded from initial pilot and subset. | Define contracts/ABI/memory ownership/conformance before Phase 08 claims. | Partially resolved — initial scope only |
| OPEN-PYP-011 | Which concurrency and async semantics are required long-term? | OS-thread interleavings, free-threaded execution and async excluded from initial pilot. | Long-term semantics remain open before corresponding Phase 08/09 claims. | Partially resolved — initial scope only |

## Closure rule

An item closes only when the decision/result, assumptions, evidence, owner, reviewer, affected theorem IDs and linked specification updates are recorded. Scope exclusion may close the initial-scope question while leaving long-term research open.
