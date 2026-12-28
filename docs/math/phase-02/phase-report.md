# Stage I — Phase 02 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE02-REPORT-001 |
| Version | 0.4.1 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-28 |
| Phase | Stage I / Phase 02 — Dependent type foundation |
| Baseline commit | 360c2cfc1eb1c6a93c38cf144d05645afcc09219 |
| Working branch | research/phase02-dependent-foundation-2026-12 |
| Formalization source | formalization/lean/PyProof/DependentCore.lean, Phase02Rules.lean, Phase02Meta.lean; Lean 4.37.0 |
| Review PR | [#9 — Stage I Phase 02](https://github.com/KaiArsano/Pyproof/pull/9) |

## 1. Executive disposition

This submission provides the candidate dependent-core specification, a proposed universe-hierarchy decision record, an object-level context-indexed derivation relation for the declared Phase 02 fragment, incremental validation of global environments, bounded metatheory for universe stratification and the initial built-in families, an axiom-dependency report, a theorem/requirement crosswalk, and a Phase 02 work tracker.

**Disposition: Phase 02 deliverables submitted for review; Phase 02 is not Accepted and is not Conditionally Accepted.**

The object-level rule-system gap identified by the review has been addressed for the explicitly declared Phase 02 fragment: PyProof.Phase02Rules.Derives now encodes incremental global-environment formation, context formation rooted in validated environments, type formation, typing, Π/Σ/identity, the named initial inductives and their dependent eliminators; Computation records the listed one-step computation rules. Phase02Meta proves strict sort-formation growth, exclusion of self-containing Type/Prop sorts, positivity certificates for the finite initial-family constructor shapes, and structural decrease for Nat/List/Vec. These are genuine mechanized results over the repository's object-level rule relation or its explicitly bounded finite certificate language. They do not prove derivation-preserving weakening/substitution (M017/M018/M002), full integrated universe consistency/admissibility (M003/M021), or a general user-defined inductive declaration checker and generated-eliminator admissibility theorem (M004). The Phase 02 gate therefore remains In Review.

The Project Maintainer confirmed on 2026-12-28 that Phase 00 and Phase 01 are complete and maintainer-reviewed. Their entry foundation is therefore treated as satisfied for Phase 02. Historical report/status fields that still show In Review need records synchronization, but they are not an outstanding Phase 02 entry blocker.

## 2. Scope and deliverables

The branch adds or updates:

- `docs/math/phase-02/dependent-core.md`: candidate universe rules, Π/Σ/identity formation and typing, eliminators, computation equations, initial inductive families, positivity restrictions, termination policy, and theorem assessment.
- `docs/decisions/ADR-PYP-003-universe-hierarchy.md`: proposed universe and closure policy; decision disposition remains Pending.
- `formalization/lean/PyProof/DependentCore.lean`: proposed sort algebra, host Π/Σ/identity and indexed-vector examples, positivity certificate grammar, and termination-certificate interface.
- `formalization/lean/PyProof/Phase02Rules.lean`: context-indexed object-level Judgment, Derives, incremental global-environment formation, and one-step Computation relations over the Phase 01 AST, including dependent Σ elimination via projections/substitution and Vec-cons computation.
- `formalization/lean/PyProof/Phase02Meta.lean`: bounded proofs for strict universe growth/no self-containing sorts, positivity of the finite initial-family constructor inventory, and Nat/List/Vec structural decrease.
- `formalization/lean/PyProof.lean`: expanded axiom-dependency report for the Phase 01 structural, Phase 02 rule, and bounded metatheory modules.
- `docs/plans/phase-02-todo.md`: work tracker with outstanding proof and acceptance tasks.
- A Phase 02 Lean workflow, documentation-index updates, controlled-document validation coverage, and theorem/open-question register updates.

No Rust kernel, product implementation, Python frontend, or product trusted-computing-base change is introduced.

## 3. Candidate mathematical design

### 3.1 Universe policy

The proposal is:

- `Prop : Type₀` and `Typeᵢ : Typeᵢ₊₁`; no self-containing universe is admitted.
- Type universes are cumulative by level inclusion, and cumulativity is separate from definitional equality.
- Π into Prop is impredicative; Π into Type uses the maximum of the domain rank and codomain level.
- Data-valued Σ is predicative and uses the maximum of its Type-valued domain and codomain levels. No Σ-into-Prop or Prop-domain Σ rule is included in the base proposal.
- Identity over a Type-valued carrier remains in that carrier's Type universe. UIP/K, general proof irrelevance, and extensionality are not assumed.
- The named Type-valued initial inductives are proposed to have large elimination into Prop or Type, subject to admissibility. Elimination restrictions for inductives whose result sort is Prop are deferred to Phase 03.

These are candidate design decisions, not accepted project governance. OPEN-PYP-003 remains open pending maintainer disposition of ADR-PYP-003 and the required metatheory.

### 3.2 Dependent core and inductive fragment

The specification gives Π introduction/application and β; Σ introduction/projections, a derived dependent Σ eliminator using the existing projection/substitution syntax, projection computation, and a candidate Σ-η conversion; identity reflexivity/J and the J computation rule; and constructor, dependent-eliminator, and computation rules for Type-valued Empty, Unit, Nat, List, and indexed Vec. The Type-valued `Empty` constructor is explicitly distinguished from proposition-valued `Falsity`, whose elimination is Phase 03 work. It also supplies the formation/typing boundary for primitive Bool and Int terms, including the existing non-dependent Boolean conditional.

The rule inventory uses the Phase 01 context-indexed AST and records the binder depths of each dependent motive and recursive branch. It does not introduce a separate DTT syntax or kernel. Proposition-valued inductives and their elimination restrictions remain Phase 03 work.

### 3.3 Admissibility and termination policy

The initial positivity discipline accepts only explicitly described shapes. Recursive occurrences in function domains are rejected; unsupported constructors require a separate variance/positivity rule and proof. Parameters must be uniform in the initial fragment, indices must be well formed, and each recursor must expose structurally decreasing recursive arguments. Unrestricted fixpoints and arbitrary non-terminating type-level definitions are excluded.

The Lean `ConstructorShape` development formalizes only its small certificate grammar. `TerminationCertificate` stores a well-founded relation and proof, but it is not a general recursive-definition checker and does not prove normalization of the full conversion system.

## 4. Required-result assessment

The distinction in this table is deliberate: “specified” means a candidate rule set is written; “partially checked” means a Lean reference result covers only the listed subclaim; neither means the corresponding mandatory theorem has been established.

| Plan requirement | Evidence in this submission | Result gained? |
|---|---|---|
| Universe hierarchy and universe formation rules | Object-level SortFormation is consumed by Derives.sortFormation; Lean proves strict sort growth and excludes Typeᵢ : Typeᵢ and Prop : Prop; Π/Σ/identity closure policies are encoded | **Partially mechanized.** The local stratification result is proved; integrated consistency/admissibility for all eliminators and later extensions remains open (M003/M021). |
| Dependent Π types | Object-level formation, introduction and application are constructors of Derives; β is in Computation; host Π β example remains | **Rules mechanized; metatheory partial.** The rule relation compiles, but M002/M017/M018 and full computation soundness are not proved. |
| Dependent Σ types | Object-level formation/introduction/projections and a derived dependent eliminator via projection expansion/substitution are in Derives; projection β and Σ-η steps are in Computation | **Rules mechanized; metatheory partial.** Σ-η remains a one-step candidate computation rule, not the Phase 06 conversion algorithm; general preservation remains open. |
| Identity types and eliminator | Object-level identity formation, reflexivity and J are constructors of Derives; J computation is in Computation; host transport/J examples remain | **Rules mechanized; metatheory partial.** Preservation and Phase 03 equality integration remain open. |
| Inductive types and indexed families | Object-level rules for Empty, Unit, Nat, List, and indexed Vec plus eliminators/computation; finite initial-family constructor-shape positivity proofs | **Initial fragment mechanized.** General declaration parsing, parameter/index uniformity checking, generated-eliminator admissibility, and arbitrary indexed/mutual family proofs remain open (M004). |
| Introduction, elimination and computation rules | Derives encodes the declared formation/typing rules and Computation the listed β/projection/J/iota/Boolean steps | **Mechanized rule relations; soundness not proved.** The relation is explicit and compiled, but not yet a complete verified kernel or a decidable conversion system. |
| Substitution and context rules | Derives supplies explicit context and typing judgments; Phase 01 capture-avoiding renaming/substitution operations are reused | **Preservation not gained.** M017/M018 remain unproved for all Phase 02 rules; the presence of the derivation relation does not establish admissibility. |
| Positivity/admissibility conditions | StrictlyPositive certificate grammar plus axiom-free certificates for the exact finite Empty/Unit/Nat/List/Vec/Identity field inventory | **Bounded initial-family result.** It does not implement a general declaration checker or prove arbitrary indexed-family/eliminator admissibility (M004). |
| Termination conditions for type-level recursion | Structural recursion policy, well-foundedness-certificate interface, and host Nat/List/Vec strict-decrease lemmas | **Bounded evidence only.** This is not a general object-language recursion checker or normalization theorem; Phase 06 remains responsible for normalization/decidability. |

### 4.1 Proof-register disposition

| Theorem ID | Required result | Current submission evidence | Current status |
|---|---|---|---|
| USDT-M002 | Context and substitution properties for typing judgments | Derives encodes the declared judgments. General-type variable-rule M017/M018 cases now exist, but rely on explicit type-formation/substitution-equality premises; full induction over the rule relation remains open | In progress |
| USDT-M003 | Universe hierarchy consistency/admissibility | Object-level sort inversion, strict growth, and no-self-formation are mechanized; parameter/result level bounds are checked for the six fixed family tags; integrated calculus consistency remains open | In progress |
| USDT-M004 | Inductive positivity, formation and admissibility | Universe-aware fixed-family checker, proof-relevant index/field soundness, exact family-tag signatures, Empty-only nullary policy, negative tests, all-level List/Vec/Identity checks, and branch/motive profiles are mechanized; generated-eliminator derivability/type-safety remains open | In progress |
| USDT-M017 | Weakening | Arbitrary-type variable-rule case is proved when its weakened type-formation premise is supplied; closed-Nat instance discharges that premise. Type-formation induction and all other typing constructors/binders/eliminators remain unproved | In progress |
| USDT-M018 | Substitution preservation | Arbitrary-type newest/older variable cases are proved when the relevant type-substitution equality is supplied; closed-Nat instances discharge it. General type-substitution lemmas and induction over all typing/type-formation constructors remain unproved | In progress |
| USDT-M021 | Universe formation, cumulativity, impredicativity and inductive closure admissibility | Object-level sort inversion and bounded family parameter/result level checks are mechanized; full integrated universe, impredicativity and inductive-closure admissibility/consistency remain open | In progress |

None of these rows is promoted to Mechanized metatheory by this submission. The exact requirements and dependencies remain in [Proof Register](../../research/proof-register.md).

## 5. Formalization and verification evidence

The Phase 02 research formalization uses Lean 4.37.0, Lean core/Std only, and the shared Phase 01 syntax. It is not the PyProof product kernel and does not decide the project-wide research proof-assistant choice in OPEN-PYP-004. `contextWFImpliesEnvironmentWF` establishes that every derivable local context is rooted in a validated global environment.

### 5.1 Object-level rule relation

PyProof/Phase02Rules.lean defines one indexed Judgment family for context well-formedness, type formation, and term typing, together with an inductive Derives relation over the existing TypeExpr, Expr, Context, GlobalEnv, and namespace-sensitive lookup relations. It covers the Phase 02 base fragment: sort formation, ordinary type cumulativity (restricted away from sort expressions), Π, Σ, identity/J, global declarations, variables, lambda/application, pairs/projections, Empty/Unit/Nat/List/Vec, and the existing Bool/Int primitives. The same module defines Computation for the listed β, projection, J, iota, and Boolean steps.

The dependent Σ eliminator is represented as a derived term using the existing projection and capture-avoiding substitution syntax. Its result motive is instantiated at the projection-expanded pair; the Σ-η step is recorded separately in Computation. This is a candidate one-step computation relation, not a complete Phase 06 definitional-equality/conversion algorithm.

### 5.2 Bounded metatheory

PyProof/Phase02Meta.lean contains the following checked results.

**Universe inversion and stratification**
- derivesSortFormation extracts the proposed SortFormation rule from an object-level Derives judgment about a sort expression.
- derivesNoTypeSelfFormation, derivesNoPropSelfFormation, derivesPropFormationTarget, and derivesTypeFormationTarget establish the corresponding object-level restrictions.
- The family declaration checker enforces exact universe policy: Empty/Unit/Nat are fixed at Type₀; List/Vec/Identity have one parameter whose universe level equals the family result level. natUniverseLevelBoundReflexive supports the all-level List/Vec/Identity instances.
- These are local stratification and metadata checks, not an integrated consistency or admissibility theorem for the calculus.

**Universe-aware fixed-family declaration checker**
- IndexType, IndexTerm, FieldType, ConstructorDeclaration, InductiveDeclaration, and EliminatorProfile specify the restricted initial-family language.
- Each declaration carries a fixed InitialFamily tag. The tag fixes the parameter/index signature and the exact canonical constructor list: Empty, Unit, Nat have zero parameters and no indices; List has one parameter and no indices; Vec has one parameter and one Nat index; Identity has one carrier parameter and two indices of that carrier type. `initialConstructorDeclarations` is shared by the checker and the six reference declarations.
- The checker verifies exact family-specific parameter/result universe levels, canonical constructor lists, index-type well-formedness, recursive-parameter uniformity, typed recursive index arguments, left-to-right field scopes, constructor result-index typing, strict positivity, unique constructor names, the exact Empty-only nullary-constructor policy, and branch-binder arity.
- TypedIndexArguments, AdmissibleField, and AdmissibleFieldTelescope are proof-relevant relations. indexTermsHaveTypesSound/Complete, fieldTypeIsAdmissibleSound, fieldsAreAdmissibleSound, constructorDeclarationIsAdmissibleSound, inductiveDeclarationIsAdmissibleSound, and eliminatorProfileIsAdmissibleSound connect executable checks to those relations.
- initialDeclaration and initialDeclarationAtLevel instantiate Empty, Unit, Nat, List, Vec, and Type-valued Identity. List, Vec, and Identity are checked at every Type level u with parameter/result level u; Empty, Unit, Nat remain at Type₀. levelPolymorphicInitialDeclarationsAdmissible and levelPolymorphicInitialProfilesAdmissible prove admission/profile checks for every u.
- Empty has no constructors, but its eliminator motive still binds the scrutinee: initialMotiveBinderCounts and emptyEliminatorMotiveHasScrutineeBinder verify one motive binder and zero branches.
- restrictedDeclarationCheckerRejectsMalformedExamples rejects nonuniform recursive parameters, ill-typed recursive indices, negative recursive positions, incorrect branch binder counts, duplicate constructor names, noncanonical constructor lists, wrong family/index signatures, parameter/result-level mismatches, invalid fixed-family result levels, and invalid Empty constructor configurations.

This provides substantial bounded M004 evidence for the six fixed initial families. It is not a user-extensible or arbitrary indexed/mutual inductive declaration theory. The profile checker validates binder counts; it does not construct each full dependent eliminator type or prove that each generated eliminator is derivable/type-safe in the full Derives relation. M004 remains In progress.

**Weakening and substitution variable-rule cases**
- topSubstitutionNewest/Older and substituteTopNewestVariable/substituteTopOlderVariable establish the corresponding de Bruijn substitution equations.
- m017WeakeningVariableRule proves the Derives variable constructor for an arbitrary type, assuming the weakened type-formation judgment is supplied. m017WeakeningNaturalVariable is the closed-Nat instance where that premise is derived.
- m018SubstitutionNewestVariableRule and m018SubstitutionOlderVariableRule prove the newest/older Derives variable cases for arbitrary types, assuming the exact type-substitution equality premise. The two closed-Nat examples discharge that premise.
- These are one constructor family of rule cases only. They do not establish the type-formation weakening/substitution premises generally, do not induct over all Derives constructors, and do not discharge M017, M018, or M002.

**Positivity and structural decrease**
- recFreeShapeCheckSound and positiveShapeCheckSound establish soundness of the restricted structural Boolean tests for their certificate relations.
- initialFamiliesStrictlyPositive and initialFamilyAdmissible certify the finite initial constructor-shape inventory.
- natPredecessorStrictlySmaller, listTailStrictlySmaller, and vectorPredecessorIndexStrictlySmaller remain bounded host-level structural-measure facts; they do not prove object-calculus normalization.

### 5.3 Claim boundaries

- Derives: explicit object-level inference rules for the declared initial Phase 02 fragment; no general derivation-preserving weakening/substitution theorem or full rule-soundness theorem is supplied.
- Computation: a one-step relation for the listed constructs; not contextual closure, a complete conversion relation, confluence, normalization, or a decidable conversion algorithm.
- SortFormation inversion and family parameter/result level bounds: local restrictions on sort formation and the fixed family metadata; not consistency/admissibility of the integrated calculus.
- InductiveDeclaration.isAdmissible: checker for six fixed family tags, exact canonical constructor lists and the declared universe policy; not arbitrary user-defined, mutual, nested, or higher-order family checking.
- EliminatorProfile: motive/branch binder-arity validation; not a proof that every generated eliminator is derivable and type-safe in Derives.
- M017/M018 variable-rule lemmas: genuine derivation rule cases, but with explicit type-formation/substitution premises; not universal preservation inductions.
- TerminationCertificate and the Nat/List/Vec decrease lemmas: bounded evidence, not a general recursion checker or normalization proof.
- Lean 4.37.0 is a research checker only, not the PyProof product kernel.

### 5.4 Exact-head verification and axiom dependencies

**CI-verified code-and-axiom snapshot:** `12f4245c5e230ee7f76a2e491c7eb880e16fb788`. The Phase 02 source, expanded axiom inventory, and global-environment invariant are included in this snapshot.

| Check | Run | Result |
|---|---:|---|
| Phase 02 Lean 4.37.0 formalization | [#52281388600](https://github.com/KaiArsano/Pyproof/actions/runs/52281388600) | **Success** |
| Phase 01 structural formalization regression | [#52281388443](https://github.com/KaiArsano/Pyproof/actions/runs/52281388443) | **Success** |
| Controlled documentation validation | [#52281388465](https://github.com/KaiArsano/Pyproof/actions/runs/52281388465) | **Success** |
| PR inventory and evidence audit | [#52281388452](https://github.com/KaiArsano/Pyproof/actions/runs/52281388452) | **Success** |

A subsequent documentation-only synchronization is being run against the final PR head; this snapshot records the verified code and axiom inventory.

The Phase 02 workflow checked the pinned Lean 4.37.0 toolchain, rejected unfinished-proof placeholders, built CoreSyntax, DependentCore, Phase02Rules and Phase02Meta, and emitted the axiom-dependency inventory in formalization/lean/PyProof.lean.

| Theorem(s) | Lean-reported dependencies |
|---|---|
| InductiveDeclaration.parameterLevelsAreAdmissibleSound, natUniverseLevelBoundReflexive | propext |
| levelPolymorphicInitialDeclarationsAdmissible | propext, Classical.choice, Quot.sound |
| levelPolymorphicInitialProfilesAdmissible | propext |
| restrictedDeclarationCheckerRejectsMalformedExamples | propext, Classical.choice |
| IndexType.isWellFormedSound | propext |
| indexTermsHaveTypesSound/Complete, fieldTypeIsAdmissibleSound, fieldsAreAdmissibleSound, constructorDeclarationIsAdmissibleSound, inductiveDeclarationIsAdmissibleSound | propext, Classical.choice |
| eliminatorProfileIsAdmissibleSound, InductiveDeclaration.familySignatureCanonicalConstructors | propext |
| PyProof.Phase02Rules.contextWFImpliesEnvironmentWF | propext, Classical.choice, Quot.sound |
| m017WeakeningVariableRule, m018SubstitutionNewestVariableRule, m018SubstitutionOlderVariableRule | propext |
| noTypeSelfFormation, noPropSelfFormation, sortFormationStrictGrowth, initialFamiliesStrictlyPositive, initialFamilyAdmissible, Empty motive-arity theorems, Nat/List/Vec decrease results | No Lean axiom dependencies |
| typeCumulativeTransitive | propext, Classical.choice |

These are Lean built-in dependencies. No project-declared axiom or unfinished-proof placeholder is added by the Phase 02 formalization. A successful Lean build validates the named declarations under Lean 4.37.0; it does not establish soundness or consistency of the complete USDT calculus.

The four checks verify the stated repository snapshot. They are reproducibility, regression, documentation, and repository-audit evidence—not an independent mathematical review, maintainer approval, or Phase 02 acceptance decision.

## 6. Dependencies, assumptions, and exclusions

- The Project Maintainer confirmed Phase 00 and Phase 01 complete and maintainer-reviewed on 2026-12-28. Historical Phase 00/01 report status fields still need synchronization, but that is not treated as an unsatisfied Phase 02 entry condition.
- ADR-PYP-003 is In Review / Pending. OPEN-PYP-003 remains open.
- OPEN-PYP-004 remains open; Lean 4.37.0 is pinned for this research artifact only.
- The Phase 03 STT/HOL specification owns the Boolean/proposition relationship, Prop-valued inductives, classical assumptions, extensionality, and the logical equality relationship.
- Phase 06 owns full conversion, normalization, confluence/correctness, and decidability.
- Phase 07 owns integrated metatheory and logical consistency.
- Phase 04/05 dynamic, heap, mutation, aliasing, and effect-sensitive semantics are not established here.
- No Python-to-USDT correspondence, Rust implementation assurance, full type safety, novelty, or product-readiness claim follows from this work.

## 7. Acceptance and downstream restrictions

**Decision: In Review; not Accepted and not Conditionally Accepted.**

Phase 02 can be accepted only after:
1. the Phase 00/Phase 01 entry foundation (confirmed complete and maintainer-reviewed on 2026-12-28) remains accurately recorded in project history;
2. the maintainer accepts or rejects ADR-PYP-003;
3. the new object-level derivation/computation relations are independently reviewed against the complete declared Phase 02 rule inventory;
4. USDT-M002, M017, and M018 are proved for all applicable Phase 02 constructors and judgments;
5. USDT-M003 and M021 universe admissibility/consistency obligations are proved under explicit assumptions;
6. USDT-M004 general inductive admissibility is proved for the declared family/constructor language;
7. an eligible independent verifier reviews the exact formalization, claims, assumptions, axiom report, and PR head; and
8. the Project Maintainer records the explicit phase decision.

Until those conditions are met, this specification and Lean artifact are provisional research material. They must not be cited as an accepted foundation for Phase 03–07 or for a future product kernel.

## 8. Handover

- Baseline: `360c2cfc1eb1c6a93c38cf144d05645afcc09219`.
- Branch: `research/phase02-dependent-foundation-2026-12`.
- Formalization: `formalization/lean/PyProof/DependentCore.lean`, `formalization/lean/PyProof/Phase02Rules.lean`, and `formalization/lean/PyProof/Phase02Meta.lean`.
- CI-verified code-and-axiom snapshot: `12f4245c5e230ee7f76a2e491c7eb880e16fb788`; the full repository snapshot for the final PR head will be recorded after synchronized-documentation checks complete.
- Specification: `docs/math/phase-02/dependent-core.md`.
- Decision proposal: `docs/decisions/ADR-PYP-003-universe-hierarchy.md`.
- Work tracker: `docs/plans/phase-02-todo.md`.
- No merge or phase acceptance is requested by the automation; maintainer review and decision remain required.

## 9. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-27 | Initial Phase 02 proposal, gate report, and bounded host-level formalization |
| 0.2.0 | 2026-12-28 | Added object-level context-indexed derivation and computation relations and bounded universe/initial-family metatheory |
| 0.3.0 | 2026-12-28 | Added typed restricted inductive declarations and checker soundness, correct Empty motive arity, Nat-variable M017/M018 base cases, and expanded axiom inventory |
| 0.3.1 | 2026-12-28 | Corrected traceability: separated proof-bearing module/audit revisions from the full exact PR head |
| 0.4.0 | 2026-12-28 | Recorded the fixed family-tag signatures, parameter/result universe checks, all-level initial family results, negative tests, generalized variable-rule cases, and their exact claim boundaries |
| 0.4.1 | 2026-12-28 | Added incremental global-environment formation and its context invariant; recorded canonical constructor signatures, exact initial-family universe levels, and the maintainer-confirmed Phase 00/01 entry disposition |
