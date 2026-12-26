# PyProof Phase Acceptance Criteria

**Document ID:** PLAN-PYP-ACCEPT-001  
**Version:** 0.3.0  
**Status:** In Review  
**Owner:** Project Maintainer  
**Approver:** Project Maintainer  
**Scope:** Entry, exit, evidence, and approval criteria for the PyProof mathematical and engineering phases  
**Created:** 2026-12-12  
**Updated:** 2026-12-25

## 1. Purpose

This document makes phase completion auditable. A phase is not complete because its planned files exist or CI is green. Its required results, evidence, dependencies, independent review, and open obligations must be examined.

**Governance status:** This revision is In Review, not Approved. The Project Maintainer must approve or reject this criteria revision before it is treated as formally approved project governance.

## 2. Common acceptance rules

Every phase must provide:

1. A phase report identifying scope, changes, and exact baseline commit.
2. Authoritative specification documents and stable requirement/result IDs.
3. Evidence appropriate to each claim, classified under the Verification Protocol.
4. A theorem/requirement crosswalk from requirement to theorem ID to proof artifact to independent review to phase decision.
5. A list of assumptions, axioms, open questions, exclusions, and risks.
6. A dependency and impact assessment.
7. Named author, reviewer, independent verifier (where required), and approver roles.
8. A review decision: Accepted, Conditionally Accepted, or Rejected, with scope and rationale.

A conditional acceptance must list each open obligation, an accountable owner, the permitted downstream use, and the condition for closure. It cannot imply an unproven result or bypass an entry gate. A phase with a mandatory independent-review gate cannot be marked Accepted without an eligible independent verifier.

## 3. Phase entry and exit criteria

| Phase | Required accepted entry foundation | Required exit evidence |
|---|---|---|
| 00 Requirements and prior art | Project direction recorded; no prior phase required | Phase 00 scope/requirements; Python Language Reference 3.15.3 and CPython 3.15.3 source snapshot pinned to a tag/commit/checksum; exact reference build tuple and target-version pilot run; initial source subset and complete coverage matrix; graduality/dependent-universe trade-off analysis and a maintainer-reviewable decision record for material Phase 00 choices; abstract-level prior-art review with full-text limitations disclosed; glossary, risk/open-question registers, traceability, pilot report, and Phase 00 completion report. An eligible external independent review may be sought as a **non-gating assurance follow-up**, but is not an additional Phase 00 exit condition under this draft. |
| 01 Syntax and judgments | Phase 00 reviewed | Complete grammar, unified judgments, binding/context rules, and theorem/proof-artifact plan; no incompatible STT/DTT/dynamic subsystems |
| 02 DTT foundation | Phase 01 accepted | Π, Σ, identity, universe hierarchy, universe formation/cumulativity/impredicativity policy, inductives, formation/computation rules, and required universe/admissibility results |
| 03 STT integration | Phases 01–02 accepted | Exact STT/HOL source fragment; Boolean/proposition relationship; quantifiers/connectives/equality/extensionality/classical policy; embedding; typing/derivation preservation; conservativity proof or explicit limitation/counter-result |
| 04 Dynamic theory | Phases 01–03 accepted for final integration; earlier experiments remain provisional | Dynamic values, runtime evidence, state-independent refinement rules, compatibility/precision definition, failure semantics, dynamic interaction rules, theorem statements. State-dependent safety remains pending Phase 05. Gradual guarantees are required only if an approved decision adopts them |
| 05 Computation/state/effects | Phase 04 provisional rules available | Operational semantics for heap, identity, aliasing, mutation, effects, failures, and selected runtime constructs; state-sensitive refinement validity and preservation evidence |
| 06 Conversion/normalization | Phases 01–05 accepted for the rules used | Conversion specification, algorithm, normalization or alternative correctness result, termination/decidability boundary, and resource policy |
| 07 Metatheory | Phases 01–06 accepted; no open prerequisite definition may be silently assumed | Individual results for context validity, weakening, substitution, canonical forms, subject reduction, progress, conversion/confluence, relevant normalization, logical consistency, universe admissibility, STT embedding, dynamic and state-aware soundness, inductive admissibility, and classical-extension soundness |
| 08 Python correspondence | Relevant Phases 05–07 accepted | Versioned Python coverage catalogue, source translation, per-feature correspondence/simulation results, assumptions, CPython conformance evidence, and explicit language-vs-implementation boundary |
| 09 Program logic | Phase 08 correspondence accepted for each feature used | Contracts, verification-condition generation, loop/state/alias rules, exception-aware semantics, valid-counterexample condition, and soundness result |
| 10 Kernel specification | Phases 06–07 accepted; proof protocol available | TCB inventory; proof-object/checking specification; malformed-input/resource/fail-closed policy; reference model; conformance design; ADR-PYP-001 approved assurance target |
| 11 Rust implementation | Phase 10 accepted; required calculus and relevant metatheory results accepted | Rust checker; reference conformance evidence; positive/negative/adversarial tests; independent source/unsafe-code audit; differential evidence where available; TCB and residual-risk statement consistent with approved assurance target |
| 12 USDT use/library | Phases 07 and 11 accepted for the used rules | Kernel-checked foundations; explicit integer/rational/floating-point scope; checked theorem corpus; axiom/provenance audit; integrated STT/DTT/dynamic examples |
| 13 Python library | Phases 08–11 accepted for the features and interfaces included | Python frontend/integration tests; semantic correspondence evidence; API docs; transparent result semantics; unsupported-feature handling; package/release acceptance |

Exploratory work may run in parallel, but it does not satisfy the "accepted entry foundation" column.

## 4. Phase-to-proof mapping

The [Proof Register](../research/proof-register.md) is the theorem inventory. The minimum mapping is:

| Phase | Mandatory proof-register IDs / family |
|---|---|
| 01 | USDT-M001, USDT-M024 |
| 02 | USDT-M002, USDT-M003, USDT-M004, USDT-M017, USDT-M018, USDT-M021 |
| 03 | USDT-M005, USDT-M006, USDT-M020 |
| 04 | USDT-M007, USDT-M008 (conditional on the graduality decision) |
| 05 | USDT-M009, USDT-M022 |
| 06 | USDT-M010, USDT-M011 |
| 07 | USDT-M012 through USDT-M016, USDT-M019, USDT-M023, and all prerequisite results |
| 08 | PYSEM-M001, PYSEM-M002, PYSEM-M003 feature rows |
| 09 | PVER-M001, PVER-M002 |
| 10–11 | KERN-M001, KERN-M002, KERN-M003 |
| 12–13 | Relevant USDT-kernel checked library claims and PYSEM/PVER claims used by the released features |

A theorem may be split into smaller statements, but every split result must have its own stable ID and be mapped back to the summary obligation. A broad row is not complete merely because one sub-case is proved.

## 5. Evidence classes

Evidence must identify whether it is a human mathematical derivation, mechanized metatheory in a pinned external proof assistant, USDT-kernel-checked proof object, executable test, semantic conformance result, differential/property-based test, independent audit, assumption/external contract, or proposal/research note.

These classes are not interchangeable. The [Verification Protocol](../research/verification-protocol.md) defines required artifacts and review procedure. CI checks file/document conventions; it cannot decide theorem validity or phase acceptance.

## 6. Independent review

The author of a mathematical result must not describe their own review as independent verification. Foundational theorem, kernel, and Python correspondence gates require an eligible reviewer who did not author, materially generate, or approve the evidence. The reviewer records scope, baseline, methods, tools, assumptions, result, and limitations.

If no independent reviewer is available, the work may continue as exploration. A conditional acceptance must name the reviewer gap, owner, restrictions, and closure condition. It cannot enable a phase whose mandatory independent-review gate is unmet.

## 7. Phase reopening

A phase must be reopened when a material change invalidates its rules, dependencies, proof assumptions, semantic coverage, or evidence. Downstream documents must be updated and any affected acceptance decision reconsidered.

## 8. Optional novelty

Novelty is not an exit requirement. The absence of a novel theorem must not block acceptance when all mandatory requirements are satisfied. Optional novelty claims are reviewed separately.
