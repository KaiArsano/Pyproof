# Stage I — Phase 03 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE03-REPORT-001 |
| Version | 0.7.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2027-01-02 |
| Phase | Stage I / Phase 03 — STT and higher-order logic integration |
| Baseline commit | 5124988a9e77da2c6a4c57d952942a4bc86c2701 |
| Working branch | research/phase03-stt-hol-2026-12 |
| Formalization | Phase02Rules.lean, SourceSTT.lean, Phase03STT.lean, PyProof.lean; Lean 4.37.0 |
| Review PR | [#10 — Stage I Phase 03](https://github.com/KaiArsano/Pyproof/pull/10) |

## 1. Executive disposition

**Phase 03 deliverables are submitted for review; Phase 03 is not Accepted and is not Conditionally Accepted.**

This submission defines the selected intuitionistic/intensional STT/HOL fragment over the shared USDT AST, adds object-level logical formation/typing/computation rules, and adds a separate source inference system in `SourceSTT.lean`. `STTDerives` has independent source formation and typing constructors; no target typing derivation is included in a source derivation. The identity embedding is now accompanied by a Lean induction proof mapping every source derivation rule to a target `Derives` rule.

M005 is mechanized at code snapshot `2abb2d7b6a55b6f21be454c4ea57340ca46e7c6a`: the Phase 03 Lean workflow passed (run [#52464016097](https://github.com/KaiArsano/Pyproof/actions/runs/52464016097)), as did Phase 01 and Phase 02 regressions. The source/target theorem is still awaiting eligible independent mathematical review. M006 has a precise documented limitation, explicitly approved by the Project Maintainer on 2026-12-29; the plan permits this route in lieu of a conservativity theorem. ADR-PYP-004 v0.2.0's intuitionistic/intensional policy was also approved on 2026-12-29. No classical extension is adopted.

The Project Maintainer has confirmed Phases 00, 01, and 02 complete and reviewed. That decision satisfies the Phase 03 entry foundation. Older Phase 02 status/report fields that still say In Review or In progress are documentation synchronization issues, not outstanding Phase 03 entry blockers; this PR does not reopen those phases.

## 2. Scope and deliverables

- `docs/math/phase-03/stt-hol-fragment.md`: exact selected fragment, non-dependent Π/Σ encoding, Prop/Bool separation, quantifier policy, proof-term/elimination rules, equality policy, assumptions, embedding boundary, and conservativity limitation.
- `formalization/lean/PyProof/Phase02Rules.lean`: new Phase 03 propositional formation and typing constructors in the existing common `Derives` relation; Truth and disjunction computation rules.
- `formalization/lean/PyProof/SourceSTT.lean`: sort-disciplined source data/proposition classifiers, independent `STTDerives` formation/typing relation, source term classifier, identity translation, rule-by-rule derivation-preservation induction, source computation relation and preservation, and logical-assumption register.
- `formalization/lean/PyProof/Phase03STT.lean`: public Phase 03 module wrapper and identity simp theorems.
- `formalization/lean/PyProof.lean`: axiom-dependency reporting for the Phase 03 inclusion artifact.
- `formalization/lean/README.md`: updated module boundaries and limitations.
- `docs/plans/phase-03-todo.md`: phase execution checklist.
- `.github/workflows/phase03-formalization.yml`: pinned Lean 4.37.0 validation workflow.
- Documentation indexes, validation allowlists, proof register, and open-question register updates.

No Rust kernel, Python frontend, implementation trust-base, or product feature is added.

## 3. Required-result assessment

| Required result | Assessment |
|---|---|
| Non-dependent function/product constructions | Defined as Π/Σ with a weakened constant codomain; no duplicate constructors |
| Higher-order functions and quantification | Common Π/application plus universal quantification over Type-valued domains; quantified predicates are Prop-valued |
| Propositions and types | Prop-valued proposition constructors are formed and distinguished from data types |
| Boolean/propositional relationship | Bool is data in Type₀; no Boolean-to-Prop coercion; explicit equality is required for propositions about Boolean values |
| Classical principles | Base calculus intuitionistic; excluded middle and choice are not assumed; future extension must be named |
| Functional/propositional extensionality | Not assumed; UIP/K, proof irrelevance, and equality reflection also not assumed |
| STT embedding | Identity inclusion over shared AST with independent `STTDerives` source formation/typing relation |
| Typing/derivation preservation | `sttEmbeddingPreservesDerivations` inducts over every independent source constructor; `sttEmbeddingPreservesTyping` is its typing specialization; M005 is Mechanized metatheory pending independent review |
| Conservativity | Exact limitation documented and approved by the Project Maintainer on 2026-12-29; no conservativity proof or counter-result is claimed; M006 is Conditionally accepted through the documented-limitation route |

## 4. Mechanization and verification

Lean research toolchain remains pinned to 4.37.0 and uses Lean core/Std only. The PR workflow checks the pinned version, rejects `sorry`/`admit` placeholders, builds the library, and runs the axiom report.

The latest fully CI-verified Phase 03 PR snapshot before this report-only correction is `1bd9b1bf616f6467f756991e995c2dca257ec16c`; the STT source proof code remains unchanged from `194b0ec19ccfe2e297271c4fbfe448a952521cac`. On snapshot `1bd9b1bf616f6467f756991e995c2dca257ec16c`, Phase 03 Lean [#53290664170](https://github.com/KaiArsano/Pyproof/actions/runs/53290664170), Phase 02 regression [#53290664181](https://github.com/KaiArsano/Pyproof/actions/runs/53290664181), Phase 01 regression [#53290664198](https://github.com/KaiArsano/Pyproof/actions/runs/53290664198), documentation validation [#53290664169](https://github.com/KaiArsano/Pyproof/actions/runs/53290664169), and PR audit [#53290664197](https://github.com/KaiArsano/Pyproof/actions/runs/53290664197) all passed. This correction changes only evidence documentation and does not modify the STT formalization. These checks establish compilation/reproducibility and the named axiom report only; they do not establish full calculus soundness, independent mathematical review, or phase acceptance.

No independent verifier has reviewed this authored evidence in this report. The authoring/reviewing agent cannot count its own work as independent review.

## 5. Proof register mapping

- **USDT-M005 — Mechanized metatheory:** `SourceSTT.STTDerives` is an independent source formation/typing relation over the common AST. `sttEmbeddingPreservesDerivations` proves by induction over its source constructors that each source judgment yields the corresponding target `Derives` judgment; no target typing derivation is an input. The Lean 4.37.0 report lists host dependencies `propext`, `Classical.choice`, and `Quot.sound`. Independent mathematical review remains due.
- **USDT-M006 — Conditionally accepted by documented limitation:** no conservativity/reflection theorem or counter-result is claimed. The exact boundary and no-overclaim restriction are documented in the Phase 03 specification. The Project Maintainer approved this route and its exact scope on 2026-12-29; a later conservativity claim requires a separate theorem and review.
- **USDT-M020 — Base-policy decision approved; no extension active:** ADR-PYP-004 v0.2.0 adopts an intuitionistic/intensional base. No classical or extensional extension is adopted; a future extension requires explicit axiom registration and separate soundness/consistency results.

Phases 00–02 are complete and reviewed by explicit maintainer decision. Any older Phase 02 report/proof-register statuses that conflict with that decision are historical metadata awaiting synchronization; they are not Phase 03 entry blockers. This PR does not re-open or reclassify Phase 02 theorem evidence.

## 6. Assumptions, exclusions, and downstream restrictions

- ADR-PYP-003 (universe hierarchy) is a separate decision record; this Phase 03 approval does not silently revise it.
- ADR-PYP-002 (gradual typing) is still Pending; this phase makes no gradual typing claim.
- Prop elimination is restricted to Prop in the new Truth/Falsity/disjunction/existential rules.
- No full Prop/Type consistency, STT conservativity, normalization, confluence, algorithmic conversion, or calculus soundness is claimed.
- Phase 04 dynamic rules and Phase 05 state/alias/effect safety are not implied by this PR.
- PR should not be merged as accepted mathematics until independent review and maintainer approval are recorded.

## 7. Acceptance decision

**Decision: In Review — no acceptance requested or implied by this report.**

The Project Maintainer has approved the Phase 03 base logical policy (ADR-PYP-004) and the exact M006 documented-limitation route on 2026-12-29. **Phase 03 remains In Review, not Accepted**, because an eligible independent mathematical reviewer has not yet examined the exact source/target mapping, specification, and axiom report. M005 is mechanized and awaits that review. The maintainer-confirmed Phase 00–02 entry foundation is satisfied; historical status synchronization is not an acceptance blocker. The authoring agent cannot count its own work as independent verification.

## 8. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial report of Phase 03 rules, embedding scope, theorem status, and acceptance limitations |
| 0.2.0 | 2026-12-29 | Replaced conditional inclusion with independent source calculus and mechanized preservation; corrected Phase 00–02 entry-status wording and exact-head CI evidence |
| 0.3.0 | 2026-12-29 | Recorded Project Maintainer approval of ADR-PYP-004 and M006's documented-limitation route; retained the mandatory independent-review gate |
| 0.4.0 | 2027-01-02 | Updated exact-head code and CI evidence to PR #10 code-bearing head `194b0ec`; clarified current independent-review status |
| 0.5.0 | 2027-01-02 | Recorded documentation-only PR head `da608e2` and its successful regression/validation run set |
| 0.6.0 | 2027-01-02 | Corrected PR #10 head to `85ae699` and refreshed exact-head run references |
| 0.7.0 | 2027-01-02 | Reconciled the evidence record with the latest Phase 03 code-unchanged PR snapshot `1bd9b1b` and its passing checks |
