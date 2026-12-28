# Phase 02 TODO — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE02-TODO-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Stage I / Mathematics Phase 02 work tracker |
| Created | 2026-12-27 |
| Updated | 2026-12-28 |

This tracker is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). A checked work item records an artifact or bounded result; it does not, by itself, prove the complete theorem or constitute phase acceptance.

## Work completed

- [x] Read the Mathematical Work Plan, Phase Acceptance Criteria, Phase 00/01 reports, proof register, open-question register, verification protocol, and relevant formal-proof instructions.
- [x] Inspect the earlier provisional Phase 02 material in closed, unmerged PR #5 and separate Lean host examples from object-level USDT claims.
- [x] Specify the candidate Prop/Type universe hierarchy, sort formation, strict universe growth, ordinary Type cumulativity, Π closure, restricted Σ closure, and Type-valued identity.
- [x] Record the universe proposal in ADR-PYP-003 without assuming maintainer acceptance.
- [x] Specify Π introduction/application and β computation.
- [x] Specify Σ introduction/projections, derived dependent elimination through projections/substitution, projection computation, and candidate η conversion.
- [x] Specify identity introduction, J elimination, carrier inference, and reflexivity computation.
- [x] Specify the Type-valued Empty, Unit, Nat, List, and indexed Vec constructors, dependent eliminators, and computation rules; distinguish Type-valued Empty from proposition-valued Falsity and record Bool/Int primitive boundaries.
- [x] State the restricted strict-positivity discipline, initial-family parameter/index policy, and structural termination boundary.
- [x] Add the context-indexed object-level Judgment and Derives relations over the shared Phase 01 TypeExpr, Expr, Context, and global environment syntax.
- [x] Encode the declared Phase 02 formation and typing rules for universes, base data types, Π, Σ, identity/J, global references, variables, functions, pairs/projections, Empty/Unit/Nat/List/Vec, and Bool/Int.
- [x] Add an object-level one-step Computation relation for Π β, Σ projections/η, identity J, Unit/Nat/List/Vec iota, and Boolean conditional reduction.
- [x] Encode derived dependent Σ elimination using the existing projection and capture-avoiding substitution operations; keep its η conversion boundary explicit.
- [x] Add bounded metatheory proving strict sort-formation growth, no Typeᵢ : Typeᵢ, and no Prop : Prop.
- [x] Add axiom-free positivity certificates for the exact finite initial constructor-field inventories of Empty, Unit, Nat, List, Vec, and Type-valued Identity.
- [x] Add structural-decrease results for the named Nat, List-tail, and indexed-Vec predecessor measures.
- [x] Correct the initial-family shape inventory so indices are not misclassified as constructor fields; do not claim the finite certificate is a general declaration checker.
- [x] Extend the Lean axiom-dependency report for the Phase 02 rule and bounded metatheory modules.
- [x] Repair literal escaped newline defects in the affected documentation indexes.
- [x] Extend controlled-document validation to the Phase 02 TODO, specification, report, and ADR files.
- [x] Update the Lean research README and Phase 02 evidence report to distinguish rule mechanization from metatheory and acceptance.
- [x] Run exact-head Lean 4.37.0 Phase 02, Phase 01 regression, documentation-validation, and PR-audit workflows successfully with proof-bearing source revision 41fa68ce71227a24459a6f35d5aadd559970c42f and final full-repository CI snapshot at PR head 7d02079c3aaa807c64e7cef6a3360e521241d1a1.

## Remaining mandatory mathematical work

- [ ] Prove USDT-M017 weakening for type-formation and typing derivations across every Phase 02 constructor and eliminator.
- [ ] Prove USDT-M018 substitution preservation for type-formation and typing derivations across every Phase 02 constructor and eliminator, including all dependent motives/branches.
- [ ] Discharge USDT-M002 by completing the full context-validity and substitution-preservation families, with stable subtheorem IDs where needed.
- [ ] Prove the integrated universe admissibility/consistency obligations for USDT-M003 and USDT-M021 under the accepted universe and elimination policy. The current non-self-containment and sort-growth results are necessary bounded results, not a whole-calculus consistency proof.
- [ ] Prove USDT-M004 for the exact supported inductive declaration language, including parameter/index uniformity, constructor result-index formation, effective strict-positivity checking, and generated-eliminator admissibility. The current finite constructor-shape certificates do not satisfy this general obligation.
- [ ] Independently review the exact PR head, including the full rule relation, binder/substitution scopes, proof statements, built-in axiom dependencies, assumptions, and theorem boundaries. No GitHub review submission currently records this independent review.
- [ ] Reconcile the Phase 00 and Phase 01 entry-gate dispositions with the Phase Acceptance Criteria.
- [ ] Obtain maintainer disposition of ADR-PYP-003 and OPEN-PYP-003.
- [ ] Obtain the Project Maintainer's explicit Phase 02 acceptance decision after all mandatory proof and review gates close.

## Result boundary

The candidate Phase 02 rule inventory is now represented by an object-level context-indexed derivation relation and a one-step computation relation, and the stated bounded universe/initial-family/structural-decrease results are mechanized. The new relation is not yet accompanied by general derivation-preserving weakening or substitution theorems, and its soundness has not been established. The finite positivity certificates are not a general inductive declaration checker. The universe non-self-containment results are not a consistency proof for the integrated USDT calculus. Lean is a research checker for these artifacts, not the PyProof product kernel.

USDT-M002, M003, M004, M017, M018, and M021 therefore remain In progress. Phase 02 remains In Review; it is not Accepted or Conditionally Accepted. Phase 03 may inspect this work as provisional research only and must not rely on it as an accepted foundation while the entry and exit gates remain open.
