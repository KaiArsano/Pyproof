# USDT and PyProof Open-Question Register

| Field | Value |
|---|---|
| Document ID | REG-PYP-OPEN-001 |
| Version | 0.2.1 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Unresolved mathematical and engineering decisions that constrain phase acceptance |
| Created | 2026-12-14 |
| Updated | 2026-12-25 |

This register records unresolved questions, not approved rules. Research may proceed on provisional branches, but a question cannot be treated as settled until its decision evidence is recorded and the affected documents are updated. A partially completed analysis is not a closed decision.

| ID | Question | Required decision/evidence | Owner | Due gate | Status |
|---|---|---|---|---|---|
| OPEN-PYP-001 | Is gradual typing mandatory, optional, or an extension? | Research recommendation recorded in [ADR-PYP-002](../decisions/ADR-PYP-002-graduality-policy.md): retain first-class dynamic typing as mandatory, but treat gradual typing as a possible optional extension outside the mandatory base-calculus requirements. The ADR remains In Review / Pending; the Project Maintainer must accept or reject it and state the exact consequences before the decision is closed. No gradual precision/cast/guarantee is assumed in the base calculus meanwhile. | Project Maintainer | Phase 00 decision; refine by Phase 04 | Decision proposed; maintainer approval pending |
| OPEN-PYP-002 | Which exact STT/HOL source fragment is embedded? | Define types, terms, Boolean/proposition relationship, quantifiers, connectives, equality, extensionality, classical axioms, and preservation target. | Project Maintainer | Before Phase 03 acceptance | Open |
| OPEN-PYP-003 | What universe hierarchy is used? | State universe levels, formation, cumulativity, impredicativity policy, Π/Σ closure, and required consistency/admissibility results. | Project Maintainer | Before Phase 02 acceptance | Open |
| OPEN-PYP-004 | Which external proof assistant checks metatheory artifacts? | Select and pin the toolchain per theorem; record its trusted kernel, imports, axioms, build command, and independent reproduction. Phase 01 uses Lean 4.37.0 with Lean core/Std only as a pinned research checker for its structural artifact. This bounded use does not select the project-wide proof assistant or the PyProof product kernel. | Project Maintainer | Before first theorem is called mechanized | Open |
| OPEN-PYP-005 | What is the Rust kernel implementation assurance target? | Resolved by approved ADR-PYP-001 v0.2.0: staged assurance with an explicitly trusted Rust component, independent source/conformance assessment, and formal implementation proof left as future strengthening. | Project Maintainer | Before Phase 10 acceptance | Closed for target selection; implementation evidence remains due in Phases 10–11 |
| OPEN-PYP-006 | What exact Python semantic baseline is frozen? | Source release is pinned to Python Language Reference 3.15.3 / CPython 3.15.3, annotated tag v3.15.3, peeled commit 3c3c05ec04b647b404a16fc93ec6ab8bd2e1e2d3, and official XZ source archive SHA-256 56662f9aa410e0477977b21dcda5f81884e5e0083c915e7259d2f4ccde4fb1a8. The CPython 3.15.3 hosted runtime profile (Ubuntu 24.04.5, x86_64, glibc 2.39, GCC 13.3.0, GIL enabled, build flags/configuration) was re-confirmed on PR #7 in CPython 3.15.3 run [#23](https://github.com/KaiArsano/Pyproof/actions/runs/51732651875), job 159925022016. The host kernel/provider identifier varied between Azure and AWS runner hosts while the CPython/sysconfig profile stayed the same. The hosted binary was not independently shown to be built from the pinned source commit; no source-build provenance claim is made. | Project Maintainer | Phase 00 exit | Closed for initial hosted pilot profile; provenance caveat retained |
| OPEN-PYP-007 | How are threads and free-threaded Python handled in the initial scope? | Initial matrix classifies OS-thread interleavings, GIL-enabled threaded programs, and free-threaded execution as unmodeled. This closes the initial Phase 00 scope classification only; the long-term support decision remains OPEN-PYP-011. | Project Maintainer | Phase 00 coverage freeze | Closed for initial-scope classification |
| OPEN-PYP-008 | What is the floating-point target? | Floating-point is unmodeled in the initial pilot. Specify CPython float representation/operations for the reference build, including rounding, signed zero, infinities, NaNs, comparisons, and platform limits before making float claims. | Project Maintainer | Full model before Phase 12 float claims | Open |
| OPEN-PYP-009 | Has the minimum end-to-end prototype been reproduced at the reference target? | Yes for the declared CPython 3.15.3 hosted profile: PR #7 workflow run [#23](https://github.com/KaiArsano/Pyproof/actions/runs/51732651875), job 159925022016, checked out merge commit ad8bef15725ae69b26f04d1a6f33bfd541e3d6a8; the candidate certificate was accepted and all eight tests passed. This is finite pilot evidence, not a semantic correspondence theorem. | Project Maintainer | Phase 00/01 research gate | Closed for declared pilot subset |
| OPEN-PYP-010 | What native-extension boundary is claimed? | Define explicit contracts, unsupported behavior, ABI assumptions, memory ownership, and per-extension conformance obligations. | Project Maintainer | Before Phase 08 acceptance | Open |
| OPEN-PYP-011 | Which concurrency and async semantics are required in the long-term product? | Distinguish sequential semantics, cooperative async scheduling, GIL-enabled OS-thread concurrency, and free-threaded execution; specify the proof obligations for each selected scope. | Project Maintainer | Before Phase 08/09 corresponding claims | Open |
| OPEN-PYP-012 | How are CPython integer resource failures represented in the semantic model? | Separate mathematical integer arithmetic from finite-resource CPython execution; specify the conditions for allocation failure, interruption, and the exact outcome set before making unbounded runtime claims. The pilot contracts resource exhaustion away and does not prove this question. | Project Maintainer | Before Phase 08 integer correspondence beyond the pilot contract | Open |

## Closure rule

An item closes only when the decision or research result, assumptions, evidence, owner, reviewer, affected requirement/theorem IDs, and linked specification updates are recorded. If no choice is justified, it remains Open and dependent acceptance is restricted. A closed scope classification does not close a separate long-term feature requirement.


Phase 01 note (2026-12-26): Lean 4.37.0 is pinned for the Phase 01 research formalization only. OPEN-PYP-004 remains Open until the Project Maintainer records a project-wide toolchain decision and the verification protocol records its trust boundary, imports, axioms, and reproduction requirements.
