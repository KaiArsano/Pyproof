# Phase 02 TODO — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE02-TODO-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Stage I / Mathematics Phase 02 work tracker |
| Created | 2026-12-27 |
| Updated | 2026-12-27 |

This tracker is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). A checked work item is not, by itself, phase acceptance.

## Work completed in this submission

- [x] Read the current Mathematical Work Plan, Phase Acceptance Criteria, Phase 00/01 reports, proof register, open-question register, verification protocol, and relevant USDT/formal-proof agent instructions.
- [x] Inspect the old provisional Phase 02 material in closed, unmerged PR #5 and separate Lean host examples from object-level USDT claims.
- [x] Specify a candidate universe hierarchy with Prop/Type formation, Type cumulativity, Π closure, restricted Σ closure, and Type-valued identity.
- [x] Record the universe proposal in ADR-PYP-003 without pretending the maintainer has accepted it.
- [x] Specify Π introduction/elimination and β computation.
- [x] Specify Σ introduction/projections, derived dependent elimination through existing projections/substitution, projection computation, and candidate η conversion.
- [x] Specify identity introduction, J elimination, carrier inference, and reflexivity computation.
- [x] Specify the initial Type-valued Empty, Unit, Nat, List, and indexed Vec constructors, eliminators, and computation rules; distinguish Type-valued Empty from proposition-valued Falsity and record Bool/Int primitive boundaries.
- [x] State a restricted strict-positivity discipline, indexed-family formation conditions, and a structural termination policy.
- [x] Add the bounded Lean 4.37.0 reference formalization for sort algebra, host Π/Σ/identity calculations, vector examples, positivity certificates, well-foundedness certificates, and syntax-level substitution/weakening equations.
- [x] Extend the Lean axiom-dependency report for the named Phase 02 reference results.
- [x] Add a Phase 02 requirement/theorem assessment and explicit acceptance boundary.\n- [x] Run the amended PR-head Lean 4.37.0, Phase 01 regression, documentation-validation, and PR-audit workflows; record all four successful run IDs in the gate report.
- [ ] Complete a context-indexed object-level derivation system for every Phase 02 formation and typing rule.
- [ ] Prove USDT-M002, USDT-M017, and USDT-M018 for the complete Phase 02 constructor and judgment families.
- [ ] Prove universe admissibility/consistency required by USDT-M003 and USDT-M021 for the selected integrated calculus.
- [ ] Prove general inductive declaration admissibility required by USDT-M004, including the exact supported indexed/parameterized language and eliminator generation.
- [ ] Obtain eligible independent mathematical review of the exact PR head and all formalization assumptions/axiom dependencies.
- [ ] Reconcile the Phase 00 and Phase 01 entry gates and record the required maintainer decisions.
- [ ] Obtain maintainer disposition of ADR-PYP-003 and explicit Phase 02 acceptance decision.

## Result boundary

This submission completes the candidate specification and bounded reference formalization, not the full Phase 02 mathematical acceptance gate. The Lean module uses Lean's host type theory for selected computational examples. Its sort-algebra results are not a consistency proof for object-level USDT. Its positivity certificate relation is not a general inductive declaration checker. Its renaming/substitution equations are not typing-preservation theorems.

USDT-M002, M003, M004, M017, M018, and M021 must therefore remain Proposed or In progress until the unchecked proof obligations are completed and independently reviewed. Phase 03 may inspect this material as provisional research, but must not rely on it as an accepted foundation while the entry and exit gates remain open.
