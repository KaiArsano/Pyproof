# Stage I — Phase 00 Completion Checklist

| Field | Value |
|---|---|
| Document ID | TASK-PYP-PHASE00-001 |
| Status | In Progress |
| Owner | Project Maintainer |
| Scope | Stage I mathematical Phase 00: requirements, prior art, and research framing |
| Baseline | main at branch creation |
| Working branch | research/stage-1-mathematics-phase-00 |

This checklist operationalizes Phase 00 of the [Mathematical Work Plan](mathematical-work-plan.md) and the [Phase Acceptance Criteria](phase-acceptance-criteria.md). It is a work tracker, not an acceptance decision. Checked items indicate that the corresponding documentation/research work package was completed; unchecked items are outstanding acceptance evidence.

## A. Scope, requirements, and baseline

- [x] **P00-01 — Reconcile governing requirements.** Read the README, General Framework Specification, product requirements, mathematical work plan, milestone plan, phase criteria, ADR-PYP-001, and role instructions. Preserved the one-calculus objective and the distinct product/kernel assurance boundary.
- [x] **P00-02 — Define the three typing capabilities.** Recorded the requirements-level scope and boundaries of STT, DTT, and first-class dynamic typing. Explicitly distinguished dynamic typing from gradual typing, Any, and a top type. Final calculus rules remain deferred to later phases.
- [x] **P00-03 — Freeze and record the Python reference build profile.** Pinned Python Language Reference 3.15.3 / CPython 3.15.3, tag, peeled source commit, and official source archive SHA-256. Captured the hosted CPython 3.15.3 runtime profile (Ubuntu 24.04.5, x86_64, glibc 2.39, GCC 13.3.0, build flags/configuration, GIL/debug/pymalloc settings) from the successful PR workflow. The hosted binary was not rebuilt from the pinned upstream source commit; source-to-binary provenance remains a disclosed follow-up.
- [x] **P00-04 — Define the initial feasibility subset.** Specified the exact single-function AST shape and the global/builtins/resource preconditions for the increment pilot.
- [x] **P00-05 — Publish a Python coverage matrix.** Classified pilot-supported, contracted, and unmodeled behavior, including mutation, aliases, descriptors, reflection, custom operator dispatch, native extensions, generators, async, thread interleavings, GIL-enabled threads, and free-threaded execution.
- [x] **P00-06 — Resolve the initial floating-point scope.** Classified floating-point as unmodeled in the pilot and recorded deferred CPython float obligations; this does not close the long-term float model question.

## B. Mathematical design constraints and decisions

- [x] **P00-07 — Analyse graduality separately.** Compared mandatory, optional, and extension-only graduality against GCIC, GRIP, GDTL, and dependent blame-calculus prior art. Recorded the research recommendation to keep graduality outside the mandatory base core and permit it only as a possible later extension in [ADR-PYP-002](../decisions/ADR-PYP-002-graduality-policy.md). The ADR is In Review / Pending maintainer approval; OPEN-PYP-001 remains open until disposition.
- [x] **P00-08 — Analyse the dependent/universe/normalization trade-off.** Reviewed GCIC, GRIP, and GDTL at abstract level and recorded that no incompatible combination of guarantees may be promised without an exact design and theorem. No calculus choice is claimed.
- [x] **P00-09 — Record STT/HOL source-fragment questions.** Recorded the remaining choices for terms/types, propositions versus Booleans, quantifiers, equality, extensionality, classical principles, and preservation.
- [x] **P00-10 — Record universe research questions.** Recorded hierarchy, formation, cumulativity, impredicativity, Π/Σ closure, inductive admissibility, and consistency dependencies.
- [x] **P00-11 — Maintain assumptions and dependencies.** Added a Phase 00 requirement-to-evidence crosswalk to later phases and proof-register obligations. Open design decisions remain labeled open.

## C. Prior-art and literature review

- [x] **P00-12 — Review relevant theory literature.** Covered gradual/dependent type theory, higher-order/dependent logic, dynamic semantics/refinement/blame, object calculi, effects, and related metatheory across 16 records. Selected papers were checked in full text; foundational theory sources not examined in full remain explicitly labeled metadata/abstract-level. Full-text comparison remains required before novelty claims.
- [x] **P00-13 — Review Python semantics and verification work.** Included Python: The Full Monty, executable Python SOS, Nagini, ESBMC-Python, VeriPy, PyVeritas, and PyFlow. Full-text checks of ESBMC-Python, VeriPy, and PyFlow document bounded model-checking, admitted-body/callable-scope, and static-analysis limits respectively. These are not conflated with semantic correspondence or universal proofs.
- [x] **P00-14 — Add source notes and references.** Recorded authors, years, venues/DOIs where returned, source links, abstract-level claims, limitations, and the fact that the review is not exhaustive.

## D. Disposable feasibility pilot

- [x] **P00-15 — Reproduce the exact pilot at the reference target.** GitHub Actions ran clean PR merge checkouts on CPython 3.15.3 in two successful runs: initial run 50620634155 (job 156197246787) and final-branch rerun 50621143201 (job 156198867045). Both accepted the candidate certificate and passed all eight tests. The separate local CPython 3.13.5 reconstruction also passed; CI is the reference-target evidence. The hosted runner kernel/provider string varied between runs and is recorded in the reports.
- [x] **P00-16 — Write the pilot report.** Recorded commands, local environment, test results, global/builtins assumptions, resource conditions, supported syntax, limitations, and the explicit non-proof/non-product boundary.

## E. Traceability and Phase 00 exit dossier

- [x] **P00-17 — Update the glossary.** Added the Phase 00 scope classifications, reference snapshot/build distinction, and dynamic evidence terminology; provisional status is retained.
- [x] **P00-18 — Update the open-question register.** Closed only the Rust assurance target decision and initial concurrency-scope classification; recorded partial/in-progress baseline and pilot questions and added the integer-resource question.
- [x] **P00-19 — Update the risk register.** Recorded baseline/build risk, unsigned source-tag metadata, independent-review risk, prototype assumption leakage, and existing mathematical/semantic risks.
- [x] **P00-20 — Complete requirements-to-evidence traceability.** Linked requirements and open questions to Phase 00 scope, prior-art, pilot evidence, and later theorem/semantic obligations.
- [x] **P00-21 — Prepare the Phase 00 report and decision record.** Prepared the evidence inventory and gate report, and created [ADR-PYP-002](../decisions/ADR-PYP-002-graduality-policy.md) as a maintainer-reviewable recommendation with Pending disposition.
- [x] **P00-22 — Perform a separate authoring-agent consistency pass.** The same agent that materially shaped the package checked the branch scope, assumptions, test evidence, and current Phase 00 criteria. This is a non-independent consistency check only, not independent verification. The current Phase Acceptance Criteria do not impose an external independent-verifier gate for Phase 00; independent reviewers remain mandatory for later gates where those criteria require them. The Project Maintainer still must assess and approve the Phase 00 report and pending decisions.

## Completion rule

The Phase 00 research/documentation and pilot work package is prepared. All P00-01 through P00-22 work items have corresponding artifacts or disclosed review evidence, including the CPython 3.15.3 hosted-profile execution and its limitations. This checklist does not itself accept the phase.

Formal Phase 00 acceptance remains **pending maintainer review and disposition** of (1) the proposed graduality policy in ADR-PYP-002 and (2) the proposed Python 3.15.3 / CPython 3.15.3 reference baseline, together with the Phase 00 completion report. The current Phase Acceptance Criteria do not require a separate external independent-verifier review for this requirements/research phase; this authoring-agent consistency pass is nevertheless not described as independent. The hosted interpreter was a prebuilt distribution, so source-to-binary provenance remains a follow-up limitation and no reproducible source-build claim is made.



The research/documentation and pilot work package is prepared, including the CPython 3.15.3 reference-profile run. The formal Phase 00 gate is still **not Accepted** because P00-22's second-pass review was performed by the authoring agent and does not satisfy the required eligible independent review. The hosted runtime profile is recorded, but the binary's provenance relative to the pinned upstream source commit remains a disclosed limitation. Until an eligible external reviewer assesses the exact evidence, later phases may proceed only as clearly labeled exploratory work and may not treat Phase 00 as an accepted foundation.
