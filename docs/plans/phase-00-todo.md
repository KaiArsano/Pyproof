# Stage I — Phase 00 Completion Checklist

| Field | Value |
|---|---|
| Document ID | TASK-PYP-PHASE00-001 |
| Status | In Progress |
| Owner | Project Maintainer |
| Scope | Stage I mathematical Phase 00: requirements, prior art, and research framing |
| Baseline | main at branch creation |
| Working branch | research/stage-1-mathematics-phase-00 |

This checklist operationalizes Phase 00 of the [Mathematical Work Plan](mathematical-work-plan.md) and the [Phase Acceptance Criteria](phase-acceptance-criteria.md). It is a work tracker, not an acceptance decision. Items are complete only when the linked artifact and its evidence have been inspected.

## A. Scope, requirements, and baseline

- [ ] **P00-01 — Reconcile governing requirements.** Check the README, General Framework Specification, product requirements, mathematical work plan, milestone plan, phase criteria, and relevant decisions for conflicts. Preserve the single-calculus objective: STT, DTT, and native dynamic typing are first-class parts of USDT.
- [ ] **P00-02 — Define the three typing capabilities.** State the intended scope and boundaries of STT, DTT, and dynamic typing. Explicitly distinguish dynamic typing from gradual typing, the type Any, and a top type.
- [ ] **P00-03 — Freeze the Python reference proposal.** Verify the proposed Python Language Reference 3.15 / CPython 3.15.3 snapshot against official release records. Record the exact source tag/commit, build configuration, platform assumptions, GIL mode, and patch-update/change-control policy. Do not claim a reproducible build configuration that has not been pinned.
- [ ] **P00-04 — Define the initial feasibility subset.** Specify plain function definitions, local bindings, integer literals, exact built-in integer guards, integer addition, conditional branches, returns, and explicit exception outcomes. State the precise builtins/environment assumptions.
- [ ] **P00-05 — Publish a Python coverage matrix.** Classify each in-scope and named out-of-scope feature as supported, contracted, or unmodeled. Explicitly address mutation, aliases, descriptors, reflection/metaprogramming, custom operator dispatch, native extensions, generators, async, OS-thread interleavings, GIL-enabled threading, and free-threaded execution.
- [ ] **P00-06 — Resolve the Phase 00 floating-point scope statement.** State whether floating-point semantics are outside the initial feasibility slice and record the deferred obligations for CPython float representation, rounding, signed zero, infinities, NaNs, comparisons, and platform dependence.

## B. Mathematical design constraints and decisions

- [ ] **P00-07 — Analyse graduality separately.** Compare mandatory, optional, and extension-only gradual typing. Record what is decided and what remains open; first-class dynamic typing remains mandatory.
- [ ] **P00-08 — Analyse the dependent/universe/normalization trade-off.** Compare the selected alternatives for dependent products and universes, normalization, decidability, and gradual guarantees. Do not promise mutually incompatible properties absent a theorem. Separate requirements, restrictions, optional properties, and open questions.
- [ ] **P00-09 — Record STT/HOL source-fragment questions.** Identify the exact decisions still required for types, propositions versus Booleans, quantifiers, connectives, equality, extensionality, classical principles, and the intended embedding target. Do not prematurely choose the Phase 03 embedding.
- [ ] **P00-10 — Record universe research questions.** Identify hierarchy, formation, cumulativity, impredicativity, dependent product and pair closure, and admissibility decisions that must precede Phase 02.
- [ ] **P00-11 — Maintain assumptions and dependencies.** Label requirements, decisions, assumptions, proposals, conjectures, test observations, and theorem obligations separately. Map Phase 00 decisions/questions to affected later phases and proof-register IDs.

## C. Prior-art and literature review

- [ ] **P00-12 — Review the relevant theory literature.** Cover gradual/dependent type theory, higher-order logic with dependent types, dynamic semantics, object calculi, effects, and relevant metatheory. Compare assumptions and guarantees, not just terminology.
- [ ] **P00-13 — Review Python semantics and verification work.** Include formal Python/CPython semantics and the required verifier classes: Nagini, ESBMC-Python, and VeriPy. Search for newer or directly competing work. Distinguish language semantics from CPython-specific behavior and bounded testing from universal proof.
- [ ] **P00-14 — Add source notes and references.** For each relied-upon source record title, authors, year/version, venue or official repository, URL/DOI, reviewed material, the precise claim used, limitations, and review date. Do not infer novelty from an incomplete survey.

## D. Disposable feasibility pilot

- [ ] **P00-15 — Inspect and reproduce the pilot.** Inspect the parser/translator, checker, sample program, and tests. Run the documented commands where an execution environment is available; otherwise record that execution was not reproduced. Check source digest binding, unsupported-syntax rejection, exact-int behavior (including bool), exception behavior, certificate tampering, and changed-source rejection.
- [ ] **P00-16 — Write the pilot report.** Record exact environment/commands/results, assumptions about standard builtins and globals, supported syntax, observed limitations, and the fact that the pilot is disposable and untrusted. Do not treat tests or candidate certificates as USDT proofs or product-kernel evidence.

## E. Traceability and Phase 00 exit dossier

- [ ] **P00-17 — Update the glossary.** Align terms with the scope and preserve provisional status for terms lacking an approved formal definition.
- [ ] **P00-18 — Update the open-question register.** Close only questions for which a documented decision and supporting evidence exist. Assign owners and due gates to remaining questions.
- [ ] **P00-19 — Update the risk register.** Reassess baseline drift, incompatible metatheoretic goals, semantic overclaiming, unmodeled Python behavior, and pilot-to-product leakage.
- [ ] **P00-20 — Complete requirements-to-evidence traceability.** Map the requirements and research questions to the Phase 00 artifacts, evidence, later theorem obligations, owners, and acceptance state.
- [ ] **P00-21 — Prepare the Phase 00 report and decision record.** State scope, baseline commit, artifact inventory, completed evidence, assumptions, exclusions, risks, unresolved questions, downstream restrictions, and explicit verdict.
- [ ] **P00-22 — Perform a separate review pass.** Review the finished diff against the plan and acceptance criteria. Disclose that a review by the same agent that authored/materially shaped the work is not an eligible independent verification. Keep the formal independent-review gate open until an eligible external reviewer records their own assessment.

## Completion rule

Phase 00 is not **Accepted** merely because these checkboxes are checked or CI is green. The phase verdict must follow the repository's acceptance criteria. Any unresolved mandatory evidence or unavailable eligible independent reviewer must be stated explicitly and must restrict downstream work to provisional exploration as required by the governing documents.
