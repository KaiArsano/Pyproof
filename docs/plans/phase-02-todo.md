# Phase 02 TODO — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE02-TODO-001 |
| Version | 0.4.3 |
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
- [x] Add explicit global-environment well-formedness rules for type/term parameters, definitions, assumptions, and theorems; require the checked environment before deriving an empty local context.
- [x] Prove and axiom-audit `contextWFImpliesEnvironmentWF`, extracting validated global-environment formation from every derivable local context.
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

- [x] Add family identity tags to the restricted declaration checker and bind each tag to the exact parameter/index telescope of Empty, Unit, Nat, List, Vec, or Type-valued Identity.
- [x] Bind each fixed initial-family tag to its exact canonical constructor telescope; reject alternate constructor sets even when their individual fields happen to pass the restricted positivity/typing checks.
- [x] Enforce the selected initial-family universe policy: Empty/Unit/Nat remain at Type₀, while List/Vec/Identity parameter and result levels agree exactly.
- [x] Replace the caller-controlled empty-constructor flag with the invariant that a declaration has an empty constructor list if and only if its family tag is Type-valued Empty.
- [x] Record parameter universe levels and family result universe level; check exact parameter-level arity and parameter-level ≤ result-level.
- [x] Add universe-polymorphic List, Vec, and Type-valued Identity declarations for every Type level and prove declaration/profile admission for all levels.
- [x] Add negative regression tests for wrong family/index signatures, forbidden empty constructors, constructors on Empty, duplicate constructor names, incorrect parameter-level arity/bounds, nonuniform recursive parameters, typed-index mismatches, negative recursive positions, and branch binder-count errors.
- [x] Add negative regression tests for noncanonical constructor lists, a List parameter/result-universe mismatch, and a fixed Nat declaration placed above Type₀.
- [x] Prove and audit natUniverseLevelBoundReflexive, supporting symbolic parameter/result universe-level bounds.
- [x] Record the current full-head CI snapshot and per-theorem Lean axiom dependencies in the Phase 02 report and Lean README.
- [x] Generalize the M017 variable-rule case to arbitrary types with the weakened type-formation judgment as an explicit premise; retain the closed-Nat instance.
- [x] Generalize M018 newest/older variable-rule cases to arbitrary types with an explicit type-substitution equality premise; retain the closed-Nat instances.
- [x] Extend the axiom-dependency report to include universe-polymorphic declarations, the family-tag checker, negative tests, and generic variable-rule cases; record Lean built-ins reported by the exact-head build.

- [x] Prove the Nat variable-rule weakening base case (M017) under one well-formed context extension.
- [x] Prove newest- and older-variable substitution base cases for the closed Nat type (M018), together with the supporting de Bruijn substitution equations.
- [x] Expand PyProof.lean's axiom-dependency report to include the new declaration checker, soundness theorems, Empty motive arity, and M017/M018 base cases. Lean's built-in dependencies are recorded explicitly; the new bounded results are not all axiom-free.
- [x] Correct the initial-family shape inventory so indices are not misclassified as constructor fields; do not claim the finite certificate is a general declaration checker.
- [x] Extend the Lean axiom-dependency report for the Phase 02 rule and bounded metatheory modules.
- [x] Repair literal escaped newline defects in the affected documentation indexes.
- [x] Extend controlled-document validation to the Phase 02 TODO, specification, report, and ADR files.
- [x] Update the Lean research README and Phase 02 evidence report to distinguish rule mechanization from metatheory and acceptance.
- [x] Run exact-head Lean 4.37.0 Phase 02, Phase 01 regression, documentation-validation, and PR-audit workflows successfully on full repository snapshot 78a77eb546be5fbee7ec659cea08a97e36b3a05f (Phase 02 #52278085981; Phase 01 #52278085921; docs #52278085884; PR audit #52278085971).
- [x] Enforce canonical constructor telescopes and exact initial-family universe-level policy; exact-head CI passed on `bd9367bddaab39b709551769640c55d4f89c0ed5` (Phase 02 #52280293638; Phase 01 #52280293650; docs #52280293634; PR audit #52280293675).
- [x] Require validated global environments before context formation; exact code/axiom-head CI passed on `12f4245c5e230ee7f76a2e491c7eb880e16fb788` (Phase 02 #52281388600; Phase 01 #52281388443; docs #52281388465; PR audit #52281388452).

## Remaining mandatory mathematical work

- [ ] Complete M017 by proving type-formation weakening and term-typing weakening across every applicable Phase 02 Derives constructor, with a correct context insertion/renaming discipline under every dependent binder, motive, branch, and eliminator.
- [ ] Complete M018 by proving type-formation substitution and term-typing substitution across every applicable Phase 02 Derives constructor, including dependent codomains, pairs/projections, identity motives, indexed inductive eliminators, and recursive induction hypotheses. Prove the required type-substitution side conditions generally rather than assuming them.
- [ ] Discharge M002 after full M017/M018 and all required context-validity lemmas are proved and cross-referenced.
- [ ] Complete M004 by proving that each accepted fixed-family declaration's generated dependent eliminator is derivable and type-correct in Derives, with constructor branches and recursive hypotheses instantiated at the appropriate result indices. Decide whether this six-family scope is the accepted Phase 02 target or whether a wider grammar is required.
- [ ] Complete M003/M021 with integrated universe admissibility/consistency under the final accepted impredicativity, cumulativity, Σ, identity, large-elimination, and inductive-closure rules. The current sort inversion and parameter/result-level checks are necessary bounded results, not a consistency proof.
- [ ] Specify and verify interaction between Type-valued Empty in Phase 02 and proposition-valued Falsity/Truth/disjunction in Phase 03.
- [ ] Obtain eligible independent mathematical review of the exact full PR head, including the derivation rules, all binder/index conventions, family checker, axiom dependencies, and remaining exclusions.
- [x] Record the Project Maintainer's 2026-12-28 confirmation that Phase 00 and Phase 01 are complete and maintainer-reviewed; do not treat stale report status fields as an unsatisfied Phase 02 entry gate. Synchronize the historical gate records separately.
- [ ] Obtain the maintainer's explicit disposition of ADR-PYP-003 / OPEN-PYP-003.
- [ ] Obtain the Project Maintainer's explicit Phase 02 acceptance decision after all theorem, independent-review, and governance gates close.

## Result boundary

The declared initial Phase 02 rules are represented by an object-level context-indexed Derives relation and a one-step Computation relation. `Derives.environmentWF` validates global declarations incrementally, and `contextEmpty` requires that validated environment; `contextWFImpliesEnvironmentWF` proves the resulting context invariant. The new bounded metatheory includes object-level sort inversion; a universe-aware fixed-family declaration checker with exact family-tag constructor signatures, exact parameter/result universe policy, typed telescopes, positivity, unique names and the Empty-only nullary policy; negative checker tests; all-level admission checks for List/Vec/Identity; and arbitrary-type variable-rule cases for M017/M018 under explicit premises, alongside closed-Nat instances.

This is not a general user-defined inductive declaration system; it does not prove generated-eliminator typing. The generic M017/M018 variable-rule theorems do not prove their type-formation/substitution premises in general and do not constitute induction over all Derives constructors. The universe non-self-containment results and family-level checks are not a consistency proof for the integrated USDT calculus. Lean is a research checker for these artifacts, not the PyProof product kernel.

USDT-M002, M003, M004, M017, M018, and M021 therefore remain In progress. Phase 02 remains In Review; it is not Accepted or Conditionally Accepted. Phase 03 may inspect this work as provisional research only and must not rely on it as an accepted foundation while the mandatory mathematical, independent-review, and ADR/phase-decision gates remain open. The Phase 00/01 entry prerequisite is treated as satisfied on the Project Maintainer's 2026-12-28 confirmation; stale status fields are a records-synchronization task, not a Phase 02 entry blocker.
