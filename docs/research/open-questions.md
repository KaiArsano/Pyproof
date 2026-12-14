# USDT and PyProof Open-Question Register

| Field | Value |
|---|---|
| Document ID | REG-PYP-OPEN-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Unresolved mathematical and engineering decisions that constrain phase acceptance |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |

This register records unresolved questions, not approved rules. Research may proceed on provisional branches, but a question cannot be treated as settled until its decision evidence is recorded and the affected documents are updated.

| ID | Question | Required decision/evidence | Owner | Due gate | Status |
|---|---|---|---|---|---|
| OPEN-PYP-001 | Is gradual typing mandatory, optional, or an extension? | Decide whether gradual precision/consistency and static/dynamic gradual guarantees are required; compare theoretical trade-offs and record an ADR. First-class dynamic typing remains mandatory regardless. | Project Maintainer | Phase 00 exit; refine by Phase 04 | Open |
| OPEN-PYP-002 | Which exact STT/HOL source fragment is embedded? | Define types, terms, Boolean propositions, quantifiers, connectives, equality, extensionality, classical axioms, and preservation target. | Project Maintainer | Before Phase 03 acceptance | Open |
| OPEN-PYP-003 | What universe hierarchy is used? | State universe levels, formation, cumulativity, impredicativity policy, Π/Σ closure, and required consistency/admissibility results. | Project Maintainer | Before Phase 02 acceptance | Open |
| OPEN-PYP-004 | Which external proof assistant checks metatheory artifacts? | Select and pin the toolchain per theorem; record its trusted kernel, imports, axioms, build command, and independent reproduction. This does not select the PyProof product kernel. | Project Maintainer | Before first theorem is called mechanized | Open |
| OPEN-PYP-005 | What is the Rust kernel implementation assurance target? | Review and approve ADR-PYP-001: explicitly trusted, independently audited component or formally verified implementation. | Project Maintainer | Before Phase 10 acceptance | Open |
| OPEN-PYP-006 | What exact Python semantic baseline is frozen? | Confirm Python Language Reference 3.15 and CPython 3.15.3 snapshot, build configuration, platform-specific behaviour, and supported patch-update policy. | Project Maintainer | Phase 00 exit | Open |
| OPEN-PYP-007 | How are threads and free-threaded Python handled? | Classify thread scheduling, shared-state interleavings, GIL-enabled threading, and free-threaded execution as supported, contracted, or unsupported; no silent coverage claims. | Project Maintainer | Phase 00 coverage freeze; full work before any such claim in Phase 08 | Open |
| OPEN-PYP-008 | What is the floating-point target? | Specify CPython float representation/operations for the reference build, including rounding, signed zero, infinities, NaNs, comparisons, and platform limits. | Project Maintainer | Phase 00 scope; theorem work by Phase 12 | Open |
| OPEN-PYP-009 | What is the minimum end-to-end prototype? | Execute the bounded pilot in [Milestones](../plans/milestones.md), record what it proves about feasibility, and discard or explicitly redesign any prototype code before product implementation. | Project Maintainer | Phase 00/01 research gate | Open |
| OPEN-PYP-010 | What native-extension boundary is claimed? | Define explicit contracts, unsupported behavior, ABI assumptions, memory ownership, and per-extension conformance obligations. | Project Maintainer | Before Phase 08 acceptance | Open |
| OPEN-PYP-011 | Which concurrency and async semantics are required in the long-term product? | Distinguish sequential semantics, cooperative async scheduling, and OS-thread concurrency; specify the proof obligations for each selected scope. | Project Maintainer | Before Phase 08/09 corresponding claims | Open |

## Closure rule

An item closes only when the decision or research result, assumptions, evidence, owner, reviewer, affected requirement/theorem IDs, and linked specification updates are recorded. If no choice is justified, it remains Open and dependent acceptance is restricted.
