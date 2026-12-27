# Stage I — Phase 01 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE01-REPORT-001 |
| Version | 0.4.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-27 |
| Phase | Stage I / Phase 01 — Unified syntax and judgments |
| Base commit | f4169d5b2416815ba300151916c67b67a80d2563 |
| Working branch | research/phase01-unified-judgments-2026-12 |
| Formalization commit | 0a5227eb1acc22313fb1a69f871aeb8d5d238212 |
| Verified code/specification revision | 0a5227eb1acc22313fb1a69f871aeb8d5d238212 |
| Review PR | [#8 — Stage I Phase 01: unified syntax and structural judgments](https://github.com/KaiArsano/Pyproof/pull/8) |

## 1. Executive disposition

The Phase 01 deliverables now include one mutually scoped syntax for type expressions and terms; typed local contexts and de Bruijn lookup; namespace-sensitive global type/term declaration lookup; mandatory global lookup fields in the unified JudgmentFamily; declaration and global-environment formation; a common judgment catalogue for typing, conversion, propositions, evaluation, dynamic compatibility, runtime refinement, evidence validity, and refined typing; structural inference rules; Python source-lowering requirements; a syntactic-value result boundary; and a pinned Lean 4.37.0 research formalization.

**Disposition: the independent review's technical findings have been corrected in the specification and Lean formalization; the corrected source compiles under the pinned Lean toolchain. Independent second-pass review and formal phase acceptance remain pending.** The checked scope is the shared syntax, judgment interfaces, well-formed contexts/declarations/environments, explicit global-name lookup, and the conditional structural results listed below. It is not a completed typing calculus or a proof of the later-phase rule families.

## 2. Baseline and Phase 00 dependency

The work is based on main commit f4169d5b2416815ba300151916c67b67a80d2563, which contains the merge of PR #7.

The task instruction identifies Phase 00 as completed. The repository's gate records at this baseline are not synchronized with that instruction: docs/research/phase-00-report.md remains In Review with formal maintainer disposition pending, and ADR-PYP-002 plus the Mathematical Work Plan and Phase Acceptance Criteria are also marked In Review. The Phase Acceptance Criteria table requires Phase 00 to be reviewed before Phase 01 acceptance. This Phase 01 work therefore proceeds as specification/formalization work and does not silently convert Phase 00 records or decisions to Approved.

The hosted CPython 3.15.3 pilot and its finite test evidence remain limited to the declared subset. They do not establish Python-to-USDT semantic correspondence.

## 3. Deliverables

1. docs/math/phase-01/unified-calculus.md defines the shared grammar, contexts, declarations, judgment signatures, structural inference rules, rule-family phase allocation, source correspondence, and theorem limits.
2. formalization/lean/PyProof/CoreSyntax.lean defines the mutually indexed grammar, de Bruijn renaming and substitution, typed contexts and lookup, distinct TypeNameLookup and TermNameLookup relations, declaration-scope tracking, mandatory globalTypeFormation/globalTermTyping fields in JudgmentFamily, proof-carrying syntactic values, structural well-formedness, and M001/M024 theorems.
3. formalization/lean/PyProof.lean reports axiom dependencies for each named Phase 01 structural theorem.
4. formalization/lean/lean-toolchain pins Lean 4.37.0; the package uses Lean core/Std only and has no Mathlib dependency.
5. .github/workflows/phase01-formalization.yml reproduces the pinned formalization build on pull requests.
6. docs/plans/phase-01-todo.md records completed work and remaining acceptance actions.

## 4. Required result assessment

### USDT-M001 — Syntax, contexts, declarations, and judgments are well formed

**Assessment: mechanized at the Phase 01 structural/specification boundary; independent review pending.**

The syntax is indexed by context depth, and each local variable occurrence is a finite index into that depth. Binder bodies and dependent motives have explicit scope indices. The formalization provides one context type, one declaration language, and one common judgment-family interface. Well-formed typing and proof judgments package a well-formed global environment, a well-formed local context, result-type formation, and the relevant typing premises. Global type names and global term names now have separate namespace-sensitive lookup relations; the JudgmentFamily structure requires lookup-to-formation and lookup-to-typing fields, so a concrete instance cannot omit those connections.

Boundary: `JudgmentFamily` predicates are interfaces. Their complete calculus inference rules are deliberately allocated to Phases 02–06. The two M001 theorems package explicit well-formedness premises with already-given typing/proof premises; they do not derive typing rules, show arbitrary judgments derivable, or establish soundness of arbitrary relations supplied to the interface.

### Grammar completeness — resolved at the syntax level

**Assessment: complete shared syntax inventory for the Phase 01 grammar; introduction/elimination typing and computation rules remain deferred.**

The review's missing-constructor examples are covered by explicit Expr constructors and mirrored in the mathematical specification:

| Type/proposition | Introduction syntax | Elimination syntax |
|---|---|---|
| Unit | unitLiteral | unitElim |
| Nat | naturalZero, naturalSucc | naturalElim |
| List | listNil, listCons | listElim |
| Vec | vectorNil, vectorCons | vectorElim |
| Truth | truthIntro | truthElim |
| Falsity / Empty | No introduction form | emptyElim into an explicitly supplied target type |
| Disjunction | disjunctionLeft, disjunctionRight | disjunctionElim |

The rest of the shared grammar is covered by existing common forms: Boolean literals and conditional; integer literals and addition; lambda/application for products and implications/quantification; pair/projections for dependent pairs, conjunction, and existential witnesses; and reflexivity/identity elimination for identity syntax. The mathematical specification records these encodings and the exact motive/branch binder depths for the dependent eliminators.

This closes the syntax-completeness finding without claiming the calculus rules are complete. The new constructors are AST forms only: their typing, admissibility, and computation rules remain Phase 02/03 work. Renaming and substitution traverse the new forms with the declared binder lifts; the successful pinned Lean build checks that the mutual syntax and transformations are exhaustive and well typed.

### USDT-M024 — Context extension, declaration formation, and environment well-formedness are preserved

**Assessment: conditional structural lemmas compile under Lean 4.37.0; independent review pending.**

The compiled Lean source contains theorem declarations for:
- type-name lookup returning the declared sort of a type parameter/definition and, in a well-formed environment, a well-formed sort;
- term-name lookup returning the closed declared type of a term parameter/definition/assumption/theorem, together with the environment preceding that declaration, and, in a well-formed environment, formation of that type in the preceding environment;
- context extension preserving `ContextWellFormed` when the new type is formed in the preceding context and its sort is well formed;
- lookup of an existing variable being weakened when a binder is appended;
- each of the six declaration forms being well formed from its explicit formation, provenance, typing, or proposition premises;
- extending a well-formed global environment with a fresh, well-formed declaration preserving environment well-formedness.

Boundary: these are conditional structural theorems. They do not prove the type-formation or typing premises, substitution preservation, or semantic soundness of later rule families.

## 5. Verification evidence

Reproduce locally with:

    cd formalization/lean
    lean --version
    lake build
    lake env lean PyProof.lean

The completed Phase 01 term grammar and Lean source compiled on exact code/specification revision `0a5227eb1acc22313fb1a69f871aeb8d5d238212`. After synchronizing the specification and gate documents, all checks passed again on the final PR head `0a5227eb1acc22313fb1a69f871aeb8d5d238212`:

| Check | Result | Run |
|---|---|---|
| Lean 4.37.0 structural formalization (`lake build` and `lake env lean PyProof.lean`) | Success | [#52085309358](https://github.com/KaiArsano/Pyproof/actions/runs/52085309358) |
| Documentation validation | Success | [#52085309377](https://github.com/KaiArsano/Pyproof/actions/runs/52085309377) |
| PR inventory and evidence audit | Success | [#52085309407](https://github.com/KaiArsano/Pyproof/actions/runs/52085309407) |

The Lean job used Lean 4.37.0 with Lean core/Std only and no Mathlib dependency. The axiom report for the named theorems was:

| Theorem | Lean-reported dependencies |
|---|---|
| `typeNameLookupSortWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `termNameLookupTypeWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM001_typingJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM001_proofJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_contextExtensionPreservesWF` | `propext` |
| `usdtM024_contextLookupWeakening` | `propext` |
| `usdtM024_typeParameterFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_typeDefinitionFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_termParameterFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_definitionDeclarationFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_assumptionFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_theoremDeclarationFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_environmentExtensionPreservesWF` | `propext`, `Classical.choice`, `Quot.sound` |

No project-declared axioms or unfinished proof placeholders are present in the formalization. The listed dependencies are Lean's reported built-in axioms and must remain visible in the trust record; the results are therefore not described as axiom-free. The correction process also exposed and resolved a declaration-scope error in the first global lookup lemma and an adjacent Lean documentation-comment error. The declaration-scope fix now records the preceding environment in TermNameLookup, and the theorem proves type formation in that preceding environment. The final exact-head run includes the two new lookup theorems in the axiom audit. A successful build does not independently review the mathematics, establish the correctness of later-phase USDT rules, or satisfy maintainer acceptance.

The independent verification report supplied for the prior PR head identified the global-lookup gap, identity-carrier notation discrepancy, and unrestricted runtime value constructor. This revision addresses those findings. A second independent inspection of the exact corrected head has not yet been recorded; CI compilation is not a substitute for that review.

## 6. Requirement and theorem traceability

| Item | Evidence |
|---|---|
| Phase 01 plan: complete shared grammar | unified-calculus.md, Sections 3–4; CoreSyntax.lean; introduction/elimination syntax inventory above |
| Phase 01 plan: well-formed contexts/declarations | unified-calculus.md, Sections 5–8; ContextWellFormed, DeclarationWellFormed, EnvironmentWellFormed |
| Phase 01 plan: global type/term declaration lookup | TypeNameLookup, TermNameLookup, typeNameLookupSortWellFormed, termNameLookupTypeWellFormed, JudgmentFamily.globalTypeFormation/globalTermTyping |
| Phase 01 plan: unified formation/typing judgments | JudgmentFamily.typeFormation and .typing; one common context and syntax |
| Phase 01 plan: distinct equality notions | TypeExpr.identity, TypeExpr.propositionalEquality, logical equivalence, type/term definitional equality |
| Phase 01 plan: evaluation/runtime results | RuntimeResult, Value, SyntacticValue, evaluation, and pureStep |
| Phase 01 plan: dynamic consistency/refinement | dynamicCompatibility, runtimeRefinement, runtimeEvidenceValidity, refinedTyping |
| Phase 01 plan: binding/scope/substitution/source correspondence | indexed syntax, ContextLookup, renaming/substitution, source-lowering table |
| USDT-M001 | Structural syntax/judgment formation declarations and well-formed judgment theorems |
| USDT-M024 | Context, declaration, lookup, and global-environment preservation theorems |

USDT-M017 and USDT-M018 remain Not started. The existence of renaming/substitution functions is not a proof of weakening or substitution preservation. The Lean result is mechanized structural evidence, not independent review or final phase acceptance.

## 7. Assumptions, exclusions, and remaining decisions

- Phase 00's maintainer disposition and project-wide governance status remain as recorded in the baseline documents; this PR does not alter them.
- OPEN-PYP-001 graduality approval remains pending.
- OPEN-PYP-002 STT/HOL choices remain open.
- OPEN-PYP-003 universe policy remains open.
- OPEN-PYP-004 project-wide selection of an external research proof assistant remains open; Lean 4.37.0 is used here as a version-pinned research tool only.
- State-aware refinement remains a Phase 05 obligation.
- No Rust code, proof kernel, Python frontend, or product implementation is introduced.

## 8. Review and acceptance

- **Author:** AI-assisted specification/formalization preparation; maintainer authorship attribution is pending.
- **Reviewer:** The prior independent verifier supplied the correction report; second-pass review of the corrected commit is pending.
- **Independent verifier:** The supplied report reviewed the previous commit and identified the corrected items; it has not yet signed off on this revision.
- **Approver:** Project Maintainer; approval pending.
- **Permitted downstream use:** The grammar, judgment interfaces, structural context/declaration model, and theorem statements may be used as provisional Phase 01 research artifacts. Later phases must not treat universe, STT, dynamic, operational, conversion, or substitution-preservation rules as accepted foundations.
- **Acceptance conditions:** Review the exact PR head and formalization; reconcile the Phase 00 entry status; approve applicable governing documents/decisions; record a Phase 01 decision against the current acceptance criteria.

## 9. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-26 | Initial Phase 01 completion and gate report |
| 0.2.0 | 2026-12-26 | Recorded initial exact-head CI success and axiom dependencies |
| 0.3.0 | 2026-12-26 | Addressed independent-review findings on global declaration lookup, identity-eliminator carrier notation, and syntactic runtime values; recorded corrected exact-head CI and lookup theorem axiom dependencies |
| 0.4.0 | 2026-12-27 | Completed and checked missing Unit/Nat/List/Vec and logical term syntax, recorded dependent binder scopes, and synchronized evidence to the exact grammar-complete code/specification revision |


## 10. Evidence synchronization note

The exact-head checks listed in Section 5 are tied to code/specification revision 0a5227eb1acc22313fb1a69f871aeb8d5d238212. The subsequent evidence-synchronization commit changes only the report, work tracker, proof register, and research README; it does not modify CoreSyntax.lean or the authoritative grammar. Any CI checks on that documentation-only follow-up are separately visible on PR #8. This separation keeps the artifact revision and the evidence-record revision explicit rather than attributing a workflow run to a different source SHA.
