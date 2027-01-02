# Stage I — Phase 04 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE04-REPORT-001 |
| Version | 0.7.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2027-01-02 |
| Phase | Stage I / Phase 04 — Native dynamic type theory |
| Branch | research/phase04-native-dynamic-2026-12 |
| Formalization | Phase02Rules.lean, Phase04Dynamic.lean, PyProof.lean; Lean 4.37.0 |
| Review PR | [#11 — Stage I Phase 04](https://github.com/KaiArsano/Pyproof/pull/11) |

## 1. Executive disposition

**Phase 04's state-independent dynamic layer is submitted for review. Phase 04 is not Accepted and is not Conditionally Accepted.**

The common USDT syntax already had dynamic constructors. This submission adds object-level formation, typing, runtime-refinement, evidence-validity, and refined-cast judgments to the shared `Derives` relation, then formalizes exact dynamic compatibility, descriptor provenance, test/cast outcomes, and evidence-validation outcomes.

The implementation deliberately does not claim that a successful Boolean test is proof. A cast may fail and reports failure via `RuntimeResult`. Evidence is accepted only with provenance tied to the exact package and target. Heap mutation, aliasing, invalidation after state transitions, and effectful runtime behavior remain outside the Phase 04 state-independent fragment.

Phases 00–02 have been confirmed complete and reviewed by the Project Maintainer. Phase 03 PR #10 remains In Review pending eligible independent mathematical review. The Phase 04 base is the latest Phase 03 evidence branch head `b52c91ade5064ed11f752ec8d02d3eb53a8c0a77`; this is a documentation-only successor to the code-bearing Phase 03 snapshot whose checks passed, and does not alter the STT source proof. This report does not treat PR #10 as accepted.

## 2. Scope and deliverables

- `docs/math/phase-04/native-dynamic-theory.md`: complete design of dynamic packages, exact descriptors, tests, casts, refinement evidence, exact compatibility, dependent/Pi interactions, failures, and Phase 05/06 boundaries.
- `formalization/lean/PyProof/Phase02Rules.lean`: new Phase 04 judgments and rules for Dyn/descriptor/evidence formation, packages, inspection, tests, casts, runtime refinement, evidence token typing/validity, and evidence-backed refined typing.
- `formalization/lean/PyProof/Phase04Dynamic.lean`: exact dynamic compatibility relation used by operational test/cast cases, built-in tag mapping, descriptor provenance, state-independent dynamic evaluation outcomes, refinement validation, `successfulCastPreservesTyping`, `dynamicTypePatternMatchSound`, `acceptedRefinementProducesTypedEvidence`, `acceptedRefinementValidationDerivesRuntimeRefinement`, and `acceptedRefinementValidationProducesTypedEvidence`.
- `formalization/lean/PyProof.lean`: Phase 04 import and axiom-dependency reports.
- `formalization/lean/README.md`: Phase 04 module map and explicit limitations.
- `docs/plans/phase-04-todo.md`: Phase 04 execution/acceptance tracker.
- `docs/decisions/ADR-PYP-005-dynamic-compatibility.md`: exact-compatibility base proposal; no gradual system silently adopted.
- `.github/workflows/phase04-formalization.yml`: pinned Lean 4.37.0 build and placeholder guard.
- Documentation indexes, validation allowlists, proof register, and open-question register updates.

No Rust kernel, Python runtime bridge, heap semantics, mutation/aliasing implementation, or product feature is added.

## 3. Required-result assessment

| Required result | Assessment |
|---|---|
| Dynamic values and underlying type | Object-level `dynamicPack A v : Dyn` typing rule; retains declared (A) |
| Runtime descriptors and identity | Descriptor of a package is tied to that exact package and declared type; mutable object identity is not claimed |
| Dynamic construction and inspection | Formation, package typing, and descriptor inspection rules added |
| Compatibility / consistency meaning | The operational test/cast evaluation cases now explicitly use `ExactDynamicCompatibility`, defined as exact equality of stored and target types. No separate gradual-consistency relation is adopted; ADR-PYP-005 is still Pending |
| Runtime checking | General exact type test and exact built-in test return Bool |
| Casts and refinement evidence | Partial cast semantics; accepted descriptor validation now derives the object-level runtime-refinement judgment and typed evidence for immutable packages under explicit context/type/payload-typing premises |
| Dependent types and indexed data | General TypeExpr accepted and full indexed type expression retained; solving unknown indices or index widening is not formalized |
| Higher-order functions | Pi-typed lambda values can be packaged and exactly cast; ordinary application rules remain authoritative |
| Failure semantics | Distinct `failedCast`, `invalidDescriptor`, and `failedRefinement` outcomes |
| State-independent refinement | Explicit immutable-value judgments and inversion theorems; M007 remains In progress pending a full dynamic preservation/soundness proof |
| Graduality | Not adopted by this PR; ADR-PYP-002 remains Pending and gradual guarantees are conditional |
| State-sensitive safety | Explicitly deferred to Phase 05/07 |

## 4. Formal theorem evidence

The Phase 04 module declares:
- `exactDynamicCompatibility_refl`, `exactDynamicCompatibility_symm`, and `exactDynamicCompatibility_trans`;
- operational type-test and cast match/mismatch constructors whose premises use `ExactDynamicCompatibility` / its negation;
- `acceptedRefinementValidationDerivesRuntimeRefinement`, which derives the object-level refinement judgment from accepted `RuntimeDescriptorFor` validation for an immutable package, given its context, declared-type formation, and payload-typing premises;
- `acceptedRefinementValidationProducesTypedEvidence`, which constructs evidence-token typing from those same package premises and accepted validation, without separately assuming an object-level runtime-refinement derivation;
- `dynamicTypePatternMatchSound` for exact patterns and a single unknown whole vector-length index;
- `acceptedRefinementProducesTypedEvidence` for successful provenance-backed validation;
- `successfulCastRequiresExactType`;
- `positiveTypeTestRequiresExactType`;
- `positiveBuiltinTestRequiresMatchingTag`;
- `evidenceValidityRequiresRuntimeRefinement`;
- `refinedTypingRequiresRuntimeEvidence`;
The `RefinementValidation` relation has separate accepted/rejected constructors, with exact descriptor provenance or its negation as premises.

At the latest code-bearing PR #11 snapshot before this report-only correction, `ce87ed9828ee3c86466724352e85108eddb3f7d4`, the module contains the following checked results:
- `successfulCastPreservesTyping` takes context well-formedness, formation of the declared payload type, typing of the payload at that declared type, and successful exact-match evaluation. The first three premises construct the source package typing derivation.
- `dynamicTypePatternMatchSound` proves reconstruction for an exact type or a vector element type plus one unknown whole length expression.
- `acceptedRefinementProducesTypedEvidence` is the generic elimination theorem that still takes an object-level runtime-refinement derivation as a premise.
- `acceptedRefinementValidationDerivesRuntimeRefinement` closes the identified validation bridge for immutable packages: from accepted `RuntimeDescriptorFor` provenance and context well-formedness, declared-type formation, and payload typing, it constructs the object-level `runtimeRefinement` judgment. It also derives the package typing and descriptor typing premises required by the refinement constructor.
- `acceptedRefinementValidationProducesTypedEvidence` combines that bridge with the evidence-token typing rule. Unlike the generic theorem above, it does not take a separate `Derives runtimeRefinement` premise.

The direct bridge is specifically for the immutable syntactic-package model. It does not establish heap identity, alias safety, mutation-stable evidence, or general dynamic progress/preservation. Arbitrary dependent-index unification remains open.

These are narrow inversion/algebraic theorems for the declared immutable fragment. They do not prove general progress/preservation for the calculus, dynamic type soundness across all operations, or safety in a mutable heap. A passing Lean build proves only that these declarations compile under the pinned toolchain.
### Host axiom-dependency audit

The exact-head Lean axiom report records these transitive dependencies for the named Phase 04 meta-theorems:

| Theorem | Lean host dependencies reported |
|---|---|
| `successfulCastPreservesTyping` | `propext`, `Classical.choice`, `Quot.sound` |
| `dynamicTypePatternMatchSound` | `propext`, `Classical.choice` |
| `acceptedRefinementProducesTypedEvidence` | `propext`, `Classical.choice`, `Quot.sound` |
| `acceptedRefinementValidationDerivesRuntimeRefinement` | `propext`, `Classical.choice`, `Quot.sound` |
| `acceptedRefinementValidationProducesTypedEvidence` | `propext`, `Classical.choice`, `Quot.sound` |
| `successfulCastRequiresExactType` | `propext`, `Classical.choice` |
| `positiveTypeTestRequiresExactType` | `propext`, `Classical.choice` |
| `evidenceValidityRequiresRuntimeRefinement` | `propext`, `Classical.choice`, `Quot.sound` |
| `refinedTypingRequiresRuntimeEvidence` | `propext`, `Classical.choice`, `Quot.sound` |

The built-in-test inversion theorem is also included in the exact-head report. These are dependencies of the metatheorem proofs through the current Lean representation of the shared judgment system. In particular, `successfulCastPreservesTyping` inherits these host dependencies from the existing `Derives`/context machinery; this CI result does not introduce them as USDT object-language axioms. They are **not** added object-language inference rules for USDT, and the Phase 04 specification does not claim that the host proofs are axiom-free. Any claim that the meta-theory is constructively verified must account for these dependencies explicitly. The CI check that rejects literal `sorry`/`admit` placeholders is a separate check and does not remove host axiom dependencies.


## 5. Proof register mapping

- **USDT-M007 — In progress:** exact-head Lean checks cover successful-cast typing preservation; exact descriptor-pattern reconstruction for one unknown whole vector length; the new immutable-package bridge from accepted `RuntimeDescriptorFor` validation to `Derives runtimeRefinement`; and direct evidence-token typing from accepted validation without a separate runtime-refinement premise. The bridge closes the specific missing implication identified in the independent review for the immutable package model. General progress/preservation/soundness for every dynamic operation, heap/state safety, arbitrary dependent-index matching, and interaction with the full dependent core remain open.
- **USDT-M008 — In progress:** exact equality is the submitted base relation and has reflexivity/symmetry/transitivity proofs; operational test/cast evaluation cases now use the named `ExactDynamicCompatibility` relation. The Project Maintainer has not yet approved ADR-PYP-005, and no separate gradual-consistency/precision relation or gradual guarantee has been adopted. The governance/design disposition remains open.
- OPEN-PYP-001 / ADR-PYP-002 remains Pending; this PR does not approve or reject gradual typing.
- M005/M006 from Phase 03 and mandatory Phase 02 entry obligations are not modified by this PR.

## 6. Exclusions and downstream restrictions

- No state or heap model; no mutation or alias tracking; no invalidation of evidence after mutation.
- No arbitrary effectful operation semantics or concurrency behavior.
- No type-alias normalization, descriptor canonicalization, or conversion beyond exact TypeExpr equality; Phase 06 owns this.
- No unknown-index unification, partial-index widening, or dependent gradual precision algorithm.
- No claim that Boolean tests generate evidence.
- No claim of full progress/preservation, consistency, normalization, conservativity, or implementation correctness.
- Phase 05/07 and independent review remain required.

## 7. Verification and acceptance decision

**Decision: In Review — no acceptance requested or implied by this report.**

**CI guard correction (2027-01-02):** The Phase 03 and Phase 04 workflows now scan all first-party `*.lean` files in the Lean project, including the root `PyProof.lean` entrypoint, while excluding the `.lake` dependency directory. This closes the prior guard-coverage gap. The correction changes CI coverage only; it does not alter any Lean definition, theorem statement, or proof body. The updated exact-head workflow results are recorded in the PR description.

The latest PR #11 head before this report-only correction, `ce87ed9828ee3c86466724352e85108eddb3f7d4`, passed all six exact-head workflows: Phase 04 Lean [#53291691837](https://github.com/KaiArsano/Pyproof/actions/runs/53291691837), Phase 03 regression [#53291691818](https://github.com/KaiArsano/Pyproof/actions/runs/53291691818), Phase 02 regression [#53291691927](https://github.com/KaiArsano/Pyproof/actions/runs/53291691927), Phase 01 regression [#53291691803](https://github.com/KaiArsano/Pyproof/actions/runs/53291691803), documentation validation [#53291691909](https://github.com/KaiArsano/Pyproof/actions/runs/53291691909), and PR audit [#53291691805](https://github.com/KaiArsano/Pyproof/actions/runs/53291691805). This report update changes documentation only; it does not change any Lean source. The Phase 04 run emits the axiom dependencies listed above, including both new validation-bridge theorems. These checks establish reproducible Lean compilation and regression validation; they do not establish general dynamic soundness or replace independent mathematical review. This report correction itself is documentation-only and does not change any Phase 04 Lean source. The authoring agent cannot count its own work as independent mathematical review. The independent review's bridge finding is addressed for the immutable package fragment; independent verification is still required. The Project Maintainer must explicitly decide ADR-PYP-005 and the Phase 04 gate after eligible independent review and entry-gate reconciliation.

## 8. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial Phase 04 state-independent result and acceptance report |
| 0.2.0 | 2027-01-02 | Added a typed successful-cast preservation theorem, documented exact-head CI and host axiom dependencies, and corrected the integration gate record |
| 0.3.0 | 2027-01-02 | Added bounded vector-index pattern reconstruction and accepted-refinement evidence typing; recorded the expanded exact-head axiom audit and six passing workflows |
| 0.4.0 | 2027-01-02 | Added the accepted-validation-to-runtime-refinement/evidence bridge, made operational cases use the named compatibility relation, and corrected exact-head evidence |
| 0.5.0 | 2027-01-02 | Updated the report to the final stacked PR #11 snapshot and its six passing exact-head workflows |
| 0.6.0 | 2027-01-02 | Synchronized the report with the latest PR #11 exact-head run set and identified this follow-up as documentation-only |
| 0.7.0 | 2027-01-02 | Recorded the shared Lean placeholder-guard coverage correction; no mathematical source changed |
