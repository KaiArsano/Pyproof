# Stage I — Phase 03 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE03-REPORT-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-28 |
| Phase | Stage I / Phase 03 — STT and higher-order logic integration |
| Baseline commit | 5124988a9e77da2c6a4c57d952942a4bc86c2701 |
| Working branch | research/phase03-stt-hol-2026-12 |
| Formalization | Phase02Rules.lean, Phase03STT.lean, PyProof.lean; Lean 4.37.0 |
| Review PR | To be populated after PR creation |

## 1. Executive disposition

**Phase 03 deliverables are submitted for review; Phase 03 is not Accepted and is not Conditionally Accepted.**

This submission defines the selected intuitionistic/intensional STT/HOL fragment over the shared USDT syntax, adds object-level formation and typing rules for the logical constructors, adds Truth/disjunction proof computation, records classical and extensionality assumptions, and supplies an initial identity-inclusion formalization.

The principal mathematical limitation is explicit: the current inclusion theorem is conditional on a typing derivation already represented in the common `Derives` relation. It does not yet establish a non-circular translation from an independently formalized source STT derivation system. M005 therefore remains In progress. M006 has a precise documented conservativity limitation, but no proof or counter-result. No classical extension is adopted, and no claim is made that its future soundness obligations have been discharged.

The Phase 02 report on the base commit still states that Phase 02 is not accepted and records mandatory obligations M002/M003/M004/M017/M018/M021 as unresolved or in progress. This PR follows the maintainer's instruction to proceed after Phase 02 completion but does not silently change those records. Under the current acceptance-criteria document, that discrepancy must be reconciled before Phase 03 can be accepted.

## 2. Scope and deliverables

- `docs/math/phase-03/stt-hol-fragment.md`: exact selected fragment, non-dependent Π/Σ encoding, Prop/Bool separation, quantifier policy, proof-term/elimination rules, equality policy, assumptions, embedding boundary, and conservativity limitation.
- `formalization/lean/PyProof/Phase02Rules.lean`: new Phase 03 propositional formation and typing constructors in the existing common `Derives` relation; Truth and disjunction computation rules.
- `formalization/lean/PyProof/Phase03STT.lean`: fragment predicate over the common AST, identity embedding, conditional derivation-preservation theorem, and explicit logical-assumption register.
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
| STT embedding | Identity inclusion into shared AST with a certified fragment predicate |
| Typing/derivation preservation | Conditional same-AST inclusion theorem; a separate source derivation calculus is not yet encoded, so M005 remains In progress |
| Conservativity | Exact limitation documented; no conservativity proof or counter-result; M006 remains In progress |

## 4. Mechanization and verification

Lean research toolchain remains pinned to 4.37.0 and uses Lean core/Std only. The PR workflow checks the pinned version, rejects `sorry`/`admit` placeholders, builds the library, and runs the axiom report.

**The workflow result must be read from the exact final PR head after it is opened.** A source change and a green workflow establish compilation/reproducibility only. They do not establish the truth of the calculus, type safety, normalization, logical consistency, conservativity, independent mathematical review, or phase acceptance.

No independent verifier has reviewed this authored evidence in this report. The authoring/reviewing agent cannot count its own work as independent review.

## 5. Proof register mapping

- **USDT-M005 — In progress:** `Phase03STT.sttEmbeddingPreservesTyping` establishes identity inclusion only for a fragment typing derivation already packaged as a common `Derives` proof. Independent source derivation and general translation induction remain due.
- **USDT-M006 — In progress:** the non-conservativity claim is not proved or refuted. The specification records the exact unproved conservativity boundary and its Phase 06/07 prerequisites.
- **USDT-M020 — Proposed / not discharged:** the base fragment adopts no classical extension. A future named extension requires explicit axiom registration and separate soundness/consistency results.

Phase 02 obligations M002/M003/M004/M017/M018/M021 remain outside this PR and must not be reclassified by it.

## 6. Assumptions, exclusions, and downstream restrictions

- ADR-PYP-003 (universe hierarchy) is still Pending on the baseline; use of its proposed Π-into-Prop rule is provisional.
- ADR-PYP-002 (gradual typing) is still Pending; this phase makes no gradual typing claim.
- Prop elimination is restricted to Prop in the new Truth/Falsity/disjunction/existential rules.
- No full Prop/Type consistency, STT conservativity, normalization, confluence, algorithmic conversion, or calculus soundness is claimed.
- Phase 04 dynamic rules and Phase 05 state/alias/effect safety are not implied by this PR.
- PR should not be merged as accepted mathematics until independent review and maintainer approval are recorded.

## 7. Acceptance decision

**Decision: In Review — no acceptance requested or implied by this report.**

Required next evidence: final-head Lean and documentation workflows; independent mathematical review of the exact source/specification/axiom record; M005 strengthening; maintainer decision on the M006 limitation; reconciliation of the Phase 02 entry gate; and explicit maintainer approval.

## 8. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial report of Phase 03 rules, embedding scope, theorem status, and acceptance limitations |
