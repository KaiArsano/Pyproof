# Stage I — Phase 01 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE01-REPORT-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-26 |
| Phase | Stage I / Phase 01 — Unified syntax and judgments |
| Base commit | f4169d5b2416815ba300151916c67b67a80d2563 |
| Working branch | research/phase01-unified-judgments-2026-12 |
| Formalization commit | 89f42a336aa361131e59fb0990c2967e32a0bf2d |
| Review PR | [#8 — Stage I Phase 01: unified syntax and structural judgments](https://github.com/KaiArsano/Pyproof/pull/8) |

## 1. Executive disposition

The Phase 01 deliverables have been prepared for review: one mutually scoped syntax for type expressions and terms; typed local contexts and de Bruijn lookup; declaration and global-environment formation; a common judgment catalogue for typing, conversion, propositions, evaluation, dynamic compatibility, runtime refinement, evidence validity, and refined typing; structural inference rules; Python source-lowering requirements; and a pinned Lean 4.37.0 research formalization.

**Disposition: the Phase 01 specification and structural proof artifacts are implemented and compile under the pinned Lean toolchain; independent mathematical review and formal phase acceptance remain pending.** The checked scope is the shared syntax, judgment interfaces, well-formed contexts/declarations/environments, and the conditional structural results listed below. It is not a completed typing calculus or a proof of the later-phase rule families.

## 2. Baseline and Phase 00 dependency

The work is based on main commit f4169d5b2416815ba300151916c67b67a80d2563, which contains the merge of PR #7.

The task instruction identifies Phase 00 as completed. The repository's gate records at this baseline are not synchronized with that instruction: docs/research/phase-00-report.md remains In Review with formal maintainer disposition pending, and ADR-PYP-002 plus the Mathematical Work Plan and Phase Acceptance Criteria are also marked In Review. The Phase Acceptance Criteria table requires Phase 00 to be reviewed before Phase 01 acceptance. This Phase 01 work therefore proceeds as specification/formalization work and does not silently convert Phase 00 records or decisions to Approved.

The hosted CPython 3.15.3 pilot and its finite test evidence remain limited to the declared subset. They do not establish Python-to-USDT semantic correspondence.

## 3. Deliverables

1. docs/math/phase-01/unified-calculus.md defines the shared grammar, contexts, declarations, judgment signatures, structural inference rules, rule-family phase allocation, source correspondence, and theorem limits.
2. formalization/lean/PyProof/CoreSyntax.lean defines the mutually indexed grammar, de Bruijn renaming and substitution, typed contexts and lookup, declaration forms, judgment-family signatures, structural well-formedness, and M001/M024 theorems.
3. formalization/lean/PyProof.lean reports axiom dependencies for each named Phase 01 structural theorem.
4. formalization/lean/lean-toolchain pins Lean 4.37.0; the package uses Lean core/Std only and has no Mathlib dependency.
5. .github/workflows/phase01-formalization.yml reproduces the pinned formalization build on pull requests.
6. docs/plans/phase-01-todo.md records completed work and remaining acceptance actions.

## 4. Required result assessment

### USDT-M001 — Syntax, contexts, declarations, and judgments are well formed

**Assessment: mechanized at the Phase 01 structural/specification boundary; independent review pending.**

The syntax is indexed by context depth, and each local variable occurrence is a finite index into that depth. Binder bodies and dependent motives have explicit scope indices. The formalization provides one context type, one declaration language, and one common judgment-family interface. Well-formed typing and proof judgments package a well-formed global environment, a well-formed local context, result-type formation, and the relevant typing premises.

Boundary: `JudgmentFamily` predicates are interfaces. Their complete calculus inference rules are deliberately allocated to Phases 02–06. The two M001 theorems package explicit well-formedness premises with already-given typing/proof premises; they do not derive typing rules, show arbitrary judgments derivable, or establish soundness of arbitrary relations supplied to the interface.

### USDT-M024 — Context extension, declaration formation, and environment well-formedness are preserved

**Assessment: conditional structural lemmas compile under Lean 4.37.0; independent review pending.**

The compiled Lean source contains theorem declarations for:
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

The final exact-head checks passed on commit `89f42a336aa361131e59fb0990c2967e32a0bf2d`:

| Check | Result | Run |
|---|---|---|
| Lean 4.37.0 structural formalization (`lake build` and `lake env lean PyProof.lean`) | Success | [#51907425438](https://github.com/KaiArsano/Pyproof/actions/runs/51907425438) |
| Documentation validation | Success | [#51907425443](https://github.com/KaiArsano/Pyproof/actions/runs/51907425443) |
| PR inventory and evidence audit | Success | [#51907425416](https://github.com/KaiArsano/Pyproof/actions/runs/51907425416) |

The Lean job used Lean 4.37.0 with Lean core/Std only and no Mathlib dependency. The axiom report for the named theorems was:

| Theorem | Lean-reported dependencies |
|---|---|
| `usdtM001_typingJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM001_proofJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_contextExtensionPreservesWF` | None reported |
| `usdtM024_contextLookupWeakening` | `propext` |
| `usdtM024_typeParameterFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_typeDefinitionFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_termParameterFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_definitionDeclarationFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_assumptionFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_theoremDeclarationFormation` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_environmentExtensionPreservesWF` | `propext`, `Classical.choice`, `Quot.sound` |

No project-declared axioms or unfinished proof placeholders are present in the formalization. The listed dependencies are Lean's reported built-in axioms and must remain visible in the trust record; the results are therefore not described as axiom-free. The initial runs exposed a transient bootstrap HTTP 503, a placeholder-check false positive in a comment, and a reserved-identifier parse error; the workflow/source were corrected, and the final exact-head run passed. A successful build does not independently review the mathematics, establish the correctness of later-phase USDT rules, or satisfy maintainer acceptance.

The authoring agent performed an internal consistency pass against the current plan, Phase Acceptance Criteria, proof register, open questions, Phase 00 scope, root agent instructions, and the USDT Theory/Formal Proof agent profiles. This is **not independent verification** because the authoring agent produced the formalization.

## 6. Requirement and theorem traceability

| Item | Evidence |
|---|---|
| Phase 01 plan: one grammar | unified-calculus.md, Sections 3–4; CoreSyntax.lean |
| Phase 01 plan: well-formed contexts/declarations | unified-calculus.md, Sections 5–8; ContextWellFormed, DeclarationWellFormed, EnvironmentWellFormed |
| Phase 01 plan: unified formation/typing judgments | JudgmentFamily.typeFormation and .typing; one common context and syntax |
| Phase 01 plan: distinct equality notions | TypeExpr.identity, TypeExpr.propositionalEquality, logical equivalence, type/term definitional equality |
| Phase 01 plan: evaluation/runtime results | RuntimeResult, evaluation, and pureStep |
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
- **Reviewer:** Not assigned.
- **Independent verifier:** Not assigned; no independent review is claimed.
- **Approver:** Project Maintainer; approval pending.
- **Permitted downstream use:** The grammar, judgment interfaces, structural context/declaration model, and theorem statements may be used as provisional Phase 01 research artifacts. Later phases must not treat universe, STT, dynamic, operational, conversion, or substitution-preservation rules as accepted foundations.
- **Acceptance conditions:** Review the exact PR head and formalization; reconcile the Phase 00 entry status; approve applicable governing documents/decisions; record a Phase 01 decision against the current acceptance criteria.

## 9. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-26 | Initial Phase 01 completion and gate report |
| 0.2.0 | 2026-12-26 | Recorded final exact-head CI success, Lean axiom dependencies, and the remaining independent-review/Phase 00 gate conditions |
