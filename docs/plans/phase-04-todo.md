# Phase 04 TODO — Native dynamic type theory

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE04-TODO-001 |
| Version | 0.6.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Stage I Phase 04 work tracker |
| Created | 2026-12-28 |
| Updated | 2027-01-02 |

This checklist is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). A completed formalization checklist does not itself accept the phase.

## Work checklist

- [x] Read Phase 04 plan, acceptance criteria, CoreSyntax, Phase 02/03 specifications, ADR-PYP-002, proof register, and open-question register.
- [x] Keep dynamic values as first-class packages, not a top type or external boundary.
- [x] Define a package that retains its declared underlying TypeExpr.
- [x] Define descriptor inspection and exact descriptor/package provenance.
- [x] Add a separate descriptor-pattern language for exact types and one unknown whole vector-length index; prove successful pattern matches reconstruct the original type.
- [x] Define general dynamic type tests and exact built-in tests as Boolean-returning operations.
- [x] Ensure Boolean observations do not produce proof terms or evidence by coercion.
- [x] Define exact-match cast success, failed-cast, and invalid-descriptor outcomes.
- [x] Define a proof-relevant evidence token with runtime-refinement provenance.
- [x] Define evidence validation and failed-refinement outcome.
- [x] Tie refined typing for a dynamic cast to an evidence-validity derivation.
- [x] Prove that accepted refinement validation yields a typed evidence token from explicit runtime-refinement and typing premises.
- [x] Prove the direct immutable-package bridge from accepted descriptor provenance to the object-level runtime-refinement derivation, then to typed evidence, without separately assuming that runtime-refinement derivation.
- [x] State exact dynamic compatibility separately from gradual consistency/precision.
- [x] Use the named `ExactDynamicCompatibility` relation in operational dynamic type-test and cast match/mismatch constructors.
- [x] Record that ADR-PYP-002 remains pending; no gradual guarantee is adopted.
- [x] Preserve complete dependent/indexed type expressions in packages; document index-solving boundary.
- [x] State how Pi-typed values can be packaged/cast and still use ordinary application rules.
- [x] Separate state-independent immutable rules from Phase 05 heap/alias/mutation obligations.
- [x] Add Phase 04 specification, report, ADR, Lean module, CI, traceability, and indexes.
- [x] Add the targeted successful-cast typing-preservation theorem, deriving the result type from a well-typed dynamic-package judgment.
- [x] Verify successful-cast preservation, vector-pattern reconstruction, generic and direct accepted-refinement evidence results, and axiom output with Lean 4.37.0 on the final stacked PR #11 code head (run #53291519234).
- [ ] Extend descriptor patterns to nested/multiple unknown indices and define a checked matching/unification procedure; current theorem only covers an exact type or one whole vector-length index.
- [ ] Extend the bounded vector-index pattern into a general dependent-index matcher and integrate it with cast/evidence evaluation; arbitrary/nested/multiple unknown indices remain unsupported.
- [ ] Complete a general preservation/progress/soundness proof for all state-independent dynamic operations (M007).
- [ ] Complete or obtain maintainer-approved scoping of the selected compatibility relation and its guarantees (M008).
- [x] Rebase Phase 04 integration on the current Phase 03 source-calculus head while preserving a separate Phase 04 PR.
- [ ] Obtain eligible independent mathematical review of Phase 03 PR #10 before final Phase 04 acceptance.
- [ ] Obtain eligible independent mathematical review of exact PR head and axiom report.
- [ ] Record Project Maintainer's explicit acceptance decision.

## Evidence boundary

The formal proofs in `Phase04Dynamic.lean` are limited inversion and relation-properties theorems for the immutable state-independent fragment. They do not prove complete dynamic type soundness, heap/alias safety, or implementation correspondence. No code implementation is included in Stage I Mathematics.
