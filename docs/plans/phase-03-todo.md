# Phase 03 TODO — STT and higher-order logic integration

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE03-TODO-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Stage I Phase 03 work tracker |
| Created | 2026-12-28 |
| Updated | 2026-12-28 |

This checklist is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). Completing code or documentation tasks does not by itself accept the phase.

## Work checklist

- [x] Read the Phase 03 plan, acceptance criteria, Phase 01/02 specifications, proof register, open questions, and verification protocol.
- [x] Define a non-dependent function type as Π with a weakened constant codomain.
- [x] Define a non-dependent product type as Σ with a weakened constant codomain.
- [x] Select a source fragment with higher-order function domains and quantification.
- [x] Define the Prop/Bool distinction, logical constructors, quantifiers, and proposition-valued equality.
- [x] State the elimination boundary for propositions; no unrestricted Prop-to-Type elimination.
- [x] Record classical, choice, extensionality, proof-irrelevance, and UIP/K status.
- [x] Add Phase 03 object-level formation and proof-term rules to the common Derives relation.
- [x] Add Truth and disjunction proof-computation cases.
- [x] Add a Lean source-fragment predicate and identity inclusion into the shared AST.
- [x] Add a conditional same-AST derivation-preservation theorem and record its limitation.
- [x] Document that no conservativity theorem is claimed and identify its prerequisites.
- [x] Add the Phase 03 proof-register mapping, report, indexes, and pinned Lean CI workflow.
- [ ] Formalize an independent source STT/HOL derivation relation and prove a non-circular derivation-preserving translation for every source rule (M005).
- [ ] Prove conservativity, or obtain maintainer acceptance of the exact documented limitation and scope (M006).
- [ ] Discharge any adopted classical extension soundness result (M020); none is adopted by this base fragment.
- [ ] Reconcile Phase 02 entry acceptance and its M002/M003/M004/M017/M018/M021 obligations against the current acceptance criteria.
- [ ] Obtain eligible independent mathematical review of the exact PR head and axiom report.
- [ ] Record the Project Maintainer's explicit phase decision.

## Evidence boundary

A passing Lean build checks the named declarations under Lean 4.37.0. It is not an independent verification, a conservativity theorem, a consistency proof, or phase acceptance. No source-level translation theorem is claimed while the source and target derivation relations are not independently represented.
