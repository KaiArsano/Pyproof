# Phase 01 TODO — Unified syntax and judgments

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE01-TODO-001 |
| Version | 0.3.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Work tracker for Stage I Phase 01 |
| Created | 2026-12-26 |
| Updated | 2026-12-27 |

This tracker is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). A checked implementation task is not, by itself, phase acceptance.

## Work checklist

- [x] Read the current Mathematical Work Plan, Phase Acceptance Criteria, Phase 00 scope/report, proof register, open-question register, verification protocol, and relevant agent instructions.
- [x] Inspect the older provisional Phase 01 draft in closed, unmerged PR #5 and identify its AST-only limitations.
- [x] Define one mutually scoped type-expression/term-expression grammar containing STT, DTT, propositions/proof terms, dynamic values, descriptors, and runtime evidence.
- [x] Complete the term-constructor inventory for Unit, Nat, List, Vec, Truth, Falsity elimination, and disjunction; define dependent eliminator binder depths and preserve Phase 02/03 rule allocation.
- [x] Define typed contexts, de Bruijn lookup, namespace-sensitive global type/term declaration lookup, declaration forms, and global-environment well-formedness.
- [x] Define the shared judgment catalogue for formation, typing, proposition recognition, both definitional equalities, evaluation, dynamic compatibility, runtime refinement, evidence validity, and refined typing; require global type-formation and term-typing lookup fields in JudgmentFamily.
- [x] Record structural context/declaration/environment inference rules and allocate non-structural rule families to their governing phases.
- [x] Define renaming, weakening, substitution, and top-substitution operations on the formal syntax; explicitly leave preservation proofs to their theorem plan.
- [x] Record the initial Python source-lowering boundary and exclusions.
- [x] Clarify the identity eliminator's carrier as an inferred typing annotation, not a separate core AST argument.
- [x] Restrict RuntimeResult.value to a proof-carrying Value with a SyntacticValue witness.
- [x] Add Phase 01 theorem and gate report with explicit claim boundaries.
- [x] Add pinned Lean 4.37.0 research formalization and pull-request validation workflow.
- [x] Run the grammar-complete Phase 01 workflow on exact code/specification revision `0a5227eb1acc22313fb1a69f871aeb8d5d238212`; Lean 4.37.0 build, unfinished-proof-placeholder guard, expanded axiom report, documentation validation, and PR audit all passed (Lean run #52085309358; docs run #52085309377; PR audit #52085309407).
- [ ] Obtain a second independent mathematical review of the corrected exact PR head; the supplied review applies to the earlier commit.
- [ ] Reconcile the Phase 00 disposition currently recorded as pending in the repository.
- [ ] Record maintainer approval/rejection of applicable plan/criteria revisions and the Phase 01 gate report.
- [ ] Update Phase 02 entry status only after the Phase 01 and Phase 00 gates are satisfied.

## Result boundary

The completed work items establish the Phase 01 specification and a structural Lean formalization. They do not complete USDT-M017/M018, the Phase 02 universe/dependent-core obligations, Phase 03 STT embedding, Phase 04 dynamic soundness, Phase 05 state semantics, or Phases 06–07 metatheory.


## Grammar extension boundary

The additional constructors complete the shared syntax only. The Phase 01 work does not supply the corresponding typing or computation rules, positivity/admissibility arguments, or induction principles. Those remain in the Phase 02 dependent/inductive and Phase 03 logical rule work. The dependent binder counts are recorded in unified-calculus.md; the Lean renaming/substitution definitions traverse those binders but do not prove weakening or substitution preservation.
