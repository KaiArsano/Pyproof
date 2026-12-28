# Phase 02 TODO — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE02-TODO-001 |
| Version | 0.3.0 |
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
- [x] Add bounded metatheory proving object-level strict sort-formation growth and excluding Typeᵢ : Typeᵢ and Prop : Prop.
- [x] Add a restricted typed inductive declaration language recording family parameters, index types, constructor-local indices, field telescopes, recursive-family arguments, and constructor result indices.
- [x] Add executable checks for index typing, uniform recursive parameters, left-to-right field scope, strict positivity, and constructor branch-binder arity.
- [x] Add proof-relevant TypedIndexArguments, AdmissibleField, and AdmissibleFieldTelescope relations, with soundness/completeness theorems connecting the executable checks to those relations.
- [x] Add constructor/family admission soundness theorems and eliminator-profile binder-count soundness.
- [x] Instantiate the restricted declaration checker for Empty, Unit, Nat, List, indexed Vec, and Type-valued Identity.
- [x] Prove that all six initial declarations pass the checker and that their generated motive/branch binder profiles have the declared arities; explicitly prove that Empty's motive binds the scrutinee despite having no constructor branches.
- [x] Add structural-decrease results for the named Nat, List-tail, and indexed-Vec predecessor measures.
- [x] Prove the Nat variable-rule weakening base case (M017) under one well-formed context extension.
- [x] Prove newest- and older-variable substitution base cases for the closed Nat type (M018), together with the supporting de Bruijn substitution equations.
- [x] Expand PyProof.lean's axiom-dependency report to include the new declaration checker, soundness theorems, Empty motive arity, and M017/M018 base cases. Lean's built-in dependencies are recorded explicitly; the new bounded results are not all axiom-free.
- [x] Correct the initial-family shape inventory so indices are not misclassified as constructor fields; do not claim the finite certificate is a general declaration checker.
- [x] Extend the Lean axiom-dependency report for the Phase 02 rule and bounded metatheory modules.
- [x] Repair literal escaped newline defects in the affected documentation indexes.
- [x] Extend controlled-document validation to the Phase 02 TODO, specification, report, and ADR files.
- [x] Update the Lean research README and Phase 02 evidence report to distinguish rule mechanization from metatheory and acceptance.
- [x] Run exact-head Lean 4.37.0 Phase 02, Phase 01 regression, documentation-validation, and PR-audit workflows successfully with proof-bearing source revision 41fa68ce71227a24459a6f35d5aadd559970c42f and final full-repository CI snapshot at PR head 7d02079c3aaa807c64e7cef6a3360e521241d1a1.

## Remaining mandatory mathematical work

- [ ] Complete M017 by proving weakening preservation for every Phase 02 type-formation and typing constructor, including Π/Σ/identity binders, eliminators, indexed motives/branches, primitive types, and context-validity premises. The current Nat-variable weakening proof is one base case only.
- [ ] Complete M018 by proving substitution preservation for every Phase 02 type-formation and typing constructor, including dependent codomains, pairs/projections, identity motives, all inductive eliminators, and their branch binders. The newest/older Nat-variable results are base cases only.
- [ ] Discharge M002 after the complete M017/M018 families and all required context-validity subresults are proved and linked.
- [ ] Complete M004 for the exact supported Phase 02 declaration language: prove that each admitted declaration's generated dependent eliminator is derivable/type-correct in Derives, and prove the interaction of result-index formation, positivity and recursor branch substitution. Decide whether the present restricted grammar is the final accepted Phase 02 scope or whether a wider grammar is required. The current checker validates parameter/index scoping, field telescopes, typed recursive arguments, positivity and binder counts for its grammar; its recursor profile theorem is not yet a generated-eliminator typing theorem.
- [ ] Complete M003/M021 with integrated universe admissibility/consistency under the final accepted impredicativity, cumulativity, Σ, identity, large-elimination, and inductive-closure rules. Sort inversion and non-self-formation are necessary bounded subresults, not an integrated consistency proof.
- [ ] Review the Phase 03 boundary: prove the interaction of Type-valued Empty and Phase 03 proposition-valued Falsity is coherent without conflating the two.
- [ ] Obtain eligible independent mathematical review of the exact PR head, including all new declaration and preservation results, binder scopes, axioms, and the stated exclusions. No GitHub review submission currently records this independent review.
- [ ] Reconcile the Phase 00 and Phase 01 entry-gate dispositions with the Phase Acceptance Criteria.
- [ ] Obtain maintainer disposition of ADR-PYP-003 and OPEN-PYP-003.
- [ ] Obtain the Project Maintainer's explicit Phase 02 acceptance decision after all mandatory theorem, independent-review, and governance gates close.

## Result boundary

The declared initial Phase 02 rules are represented by an object-level context-indexed Derives relation and a one-step Computation relation. The new bounded metatheory includes object-level sort inversion, a typed restricted inductive declaration checker with proof-relevant soundness results, checked declaration and recursor binder profiles for six initial families, the corrected Empty motive arity, and Nat-variable weakening/substitution base cases. The declaration checker is deliberately narrower than a general inductive declaration language; its recursor profile result validates binder counts but does not yet prove generated-eliminator typing. The M017/M018 base cases are not complete preservation inductions. The universe non-self-containment results are not a consistency proof for the integrated USDT calculus. Lean is a research checker for these artifacts, not the PyProof product kernel.

USDT-M002, M003, M004, M017, M018, and M021 therefore remain In progress. Phase 02 remains In Review; it is not Accepted or Conditionally Accepted. Phase 03 may inspect this work as provisional research only and must not rely on it as an accepted foundation while the entry and exit gates remain open.
