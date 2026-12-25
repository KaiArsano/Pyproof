# Stage I — Phase 00 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-REPORT-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-25 |
| Phase | Stage I / Phase 00 — Requirements, prior art, and mathematical research framing |
| Base commit | 42e3323369252209edfdf8ebbc1d22e3601af6ff |
| Working branch | research/phase00-finalization-2026-12 |
| Review PR | [#7 — Stage I Phase 00 finalization](https://github.com/KaiArsano/Pyproof/pull/7) |

## 1. Executive disposition

The Phase 00 research/documentation package and disposable feasibility pilot have been prepared against the current Stage I Phase 00 plan. The exact PR merge tree was run on CPython 3.15.3 in GitHub Actions; the previously recorded target run accepted the candidate structural certificate and passed all eight pilot tests. The requirements, versioned scope, reference build profile, literature review, open-question/risk/glossary updates, traceability, and gate report are recorded.

**Formal Phase 00 acceptance: PENDING MAINTAINER DISPOSITION.**

The current main-branch Phase Acceptance Criteria do not impose an eligible external independent-verifier gate on Phase 00. The authoring-agent consistency pass described below is not independent verification and is not presented as such. Two Phase 00 decisions still require the Project Maintainer's disposition: (1) the graduality recommendation in ADR-PYP-002 and (2) approval or rejection of the proposed Python 3.15.3 / CPython 3.15.3 reference baseline. The hosted CPython binary was installed as a prebuilt distribution rather than built from the pinned upstream source commit; this remains a provenance limitation, not a basis for claiming source-build reproducibility.

Until the maintainer records those decisions and accepts the gate report, Phase 00 remains In Review and Phase 01 cannot treat it as an accepted foundation. Later independent-review gates remain applicable to foundational theorem, kernel, and Python-correspondence work as specified by the repository criteria.

## 2. Scope completed

The work followed the Stage I / Phase 00 section of the Mathematical Work Plan and the Phase Acceptance Criteria. The canonical checklist is [phase-00-todo.md](../plans/phase-00-todo.md).

### 2.1 Requirements and mathematical framing

The new [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md) document:

- preserves the objective of one coherent calculus with STT, DTT, and first-class dynamic typing;
- distinguishes dynamic typing from gradual typing, a top type, and an unexamined Any escape hatch;
- records which details are requirements and which exact formal choices remain deferred;
- records the Python release snapshot, pilot subset, global/builtins/resource assumptions, and explicit coverage matrix;
- identifies the design obligations for graduality, dependent universes, normalization, decidability, the STT/HOL fragment, state, and effects;
- provides a requirement/question-to-phase evidence crosswalk.

The document does not define the complete calculus, prove a theorem, choose a final universe hierarchy, or claim Python semantic correspondence.

### 2.2 Python source snapshot

The official Python release record identifies Python 3.15.3 as released on 8 December 2026. The scope document records:

- Language Reference: Python 3.15.3 documentation;
- CPython version: 3.15.3;
- annotated tag: v3.15.3;
- annotated tag object: fc794b278040b2d6dc305aa53c4e02c6981017f0;
- peeled source commit: 3c3c05ec04b647b404a16fc93ec6ab8bd2e1e2d3;
- official XZ source archive SHA-256: 56662f9aa410e0477977b21dcda5f81884e5e0083c915e7259d2f4ccde4fb1a8.

The GitHub tag metadata reports the tag as unsigned. The archive checksum is recorded as an additional source-integrity pin; it is not represented as a verified tag signature.

Primary release records:
- https://www.python.org/downloads/release/python-3153/
- https://www.python.org/doc/versions/
- https://github.com/python/cpython/tree/v3.15.3
- https://github.com/python/cpython/commit/3c3c05ec04b647b404a16fc93ec6ab8bd2e1e2d3

The initial hosted execution profile is now recorded from PR #6 workflow runs 50620634155 and 50621143201, including Ubuntu 24.04.5, image 20261129.29.1, x86_64, glibc 2.39, GCC 13.3.0, ABI fields, configure/build flags, and GIL/debug/pymalloc settings. The CPython/sysconfig profile remained the same, while the hosted runner platform string varied from an Azure-backed to an AWS-backed host. OPEN-PYP-006 is closed for this declared hosted pilot profile. The hosted binary was not built by the project from the pinned upstream source commit; source-to-binary provenance remains a disclosed follow-up and no stronger source-build reproducibility claim is made.

### 2.3 Prior art

The [Phase 00 Prior-Art Review](phase-00-prior-art-review.md) records 16 scholarly source records across:

- gradual dependent type theory and the interaction of graduality, normalization, and dependent-product universe closure;
- restricted gradual dependent type theory and approximate normalization;
- dependently typed higher-order logic;
- explicit dynamic typing and refinement logics;
- executable/formal Python semantics and source-to-core conformance;
- Python verifiers and analysis systems including Nagini, ESBMC-Python, VeriPy, PyVeritas, and PyFlow;
- object identity, mutation, and effects in adjacent object calculi.

The source notes state what was reviewed and the limitations. Much of the review is based on metadata and abstracts, not complete full-text examination. It is an initial design-constraint review, not a systematic review, novelty result, or publication-ready related-work chapter. The existing [Prior-Art Scope](prior-art.md) now serves as its index.

### 2.4 Disposable pilot

The [Phase 00 Pilot Report](phase-00-pilot-report.md) records the local reproduction boundary and the experiment's limits.

On local CPython 3.13.5, a manually reconstructed copy of the retrieved pilot files emitted and checked the candidate certificate and passed all eight tests. More importantly, PR #6's CPython 3.15.3 workflow passed on both the initial and final branch revisions. The final-branch run checked out merge commit 38bece8905d32feddc486ca4161df7bd63489b0a, recorded the hosted interpreter/build profile, accepted the candidate certificate, and passed all eight tests. The final target-version run is recorded at https://github.com/KaiArsano/Pyproof/actions/runs/50621143201 (job 156198867045); the earlier successful run is 50620634155 (job 156197246787). This closes OPEN-PYP-009 for the declared pilot subset. These are finite experiment results, not a semantic correspondence theorem.

The pilot's assumptions were clarified in the source and README. In particular, the names type, int, and TypeError must resolve to the standard builtins; the builtins namespace must remain unchanged; and integer addition must complete without resource exhaustion or external interruption. The checker remains a structural prototype, not an interpreter, a general type checker, a mathematical proof checker, or an independent verifier.

## 3. Repository records updated

The branch updates these existing records:

- README: links the Stage I Phase 00 evidence package.
- Mathematical Work Plan: links the exact scope, prior-art, pilot, and checklist deliverables; updates the Python source baseline and Phase 00 dependency evidence.
- Phase Acceptance Criteria: makes Phase 00 evidence requirements explicit without adding an external independent-verifier gate not present in the current main-branch criteria.
- Glossary: distinguishes pilot-supported, contracted, unmodeled, source snapshot, build profile, and runtime type/refinement terminology.
- Open-Question Register: records the pinned source snapshot, unresolved build/pilot reproduction, graduality/STT/universe questions, closed initial concurrency classification, and CPython integer-resource question.
- Risk Register: records source-tag authenticity, hosted binary/source provenance, independent-review conflict, and pilot-precondition risks.
- Prior-Art Scope: indexes the new literature review.
- Pilot README, translator, checker, and tests: clarify and encode the pilot's conditional assumptions and add the shadowed-global test.

New Phase 00 records:

- docs/plans/phase-00-todo.md
- docs/research/phase-00-requirements-and-scope.md
- docs/research/phase-00-prior-art-review.md
- docs/research/phase-00-pilot-report.md
- docs/research/phase-00-report.md
- docs/decisions/ADR-PYP-002-graduality-policy.md

No USDT theorem status was changed: Phase 00 produced requirements, literature, and finite experimental evidence, not a proved USDT theorem.

## 4. Separate review pass and findings

A second review pass was performed against the work plan, phase criteria, root and specialized agent instructions, product requirements, proof register, verification protocol, glossary, open questions, risks, prior-art index, pilot code, and the new Phase 00 records.

Findings recorded or corrected in this pass:

1. **Dynamic typing and gradual typing were at risk of being conflated.** The scope now states the distinction and keeps graduality open.
2. **The Python target was underspecified at build level.** The release source and hosted execution profile are now recorded. The remaining distinction between the hosted binary and the pinned upstream source commit is explicitly disclosed.
3. **The Python pilot's environment assumptions were underspecified.** The source, certificate, and README now mention function-global/builtins name resolution and resource/external-interruption conditions.
4. **The candidate certificate effect annotation could be overread.** Its conclusion is explicitly conditional on the stated environment/resource assumptions.
5. **The test suite had no explicit demonstration of global-name shadowing.** A test now demonstrates that a shadowed global type name violates the intended environment precondition.
6. **Pilot evidence could be mistaken for proof.** The checker is described as structural and untrusted; the report separates finite tests, a candidate certificate, CPython correspondence, USDT proof, and independent review.
7. **The prior-art index was too narrow for the stated research scope.** It now points to the 16-record initial review and discloses which full-text checks were performed.
8. **The former checklist overstated the Phase 00 review gate.** Current main-branch Phase Acceptance Criteria require an independent verifier only where specified; this Phase 00 requirements/research gate does not add that external-verifier requirement. The maintainer decision remains pending instead.

### Review-role disclosure

This consistency pass was performed by the same AI agent that materially authored and modified the work. It is **not independent verification**. The distinction is recorded to prevent self-review being overstated. Under the current Phase Acceptance Criteria, an eligible independent verifier is not a separate Phase 00 exit requirement; later theorem, kernel, and Python-correspondence gates retain their applicable independent-review requirements.

## 5. Open acceptance obligations

| ID | Open obligation | Evidence needed to close | Permitted work until closure |
|---|---|---|---|
| GATE-P00-01 | Maintainer disposition of ADR-PYP-002 | The Project Maintainer records Accepted or Rejected, approver identity, date, and rationale for the recommended optional-extension policy. | No gradual casts, precision relation, or gradual guarantees are treated as mandatory base-calculus rules until the decision is approved. |
| GATE-P00-02 | Python reference-baseline approval | The Project Maintainer approves or rejects the proposed Python Language Reference 3.15 / CPython 3.15.3 snapshot and its recorded build profile for the declared initial pilot. | The 3.15.3 record remains a proposed research baseline, not an approved project target, until disposition. |
| Follow-up / OPEN-PYP-006 provenance caveat | Hosted binary source provenance | Tie the hosted CPython 3.15.3 binary to the pinned upstream source commit or perform a reproducible source build before making a source-to-binary reproducibility claim. | This remains a disclosed follow-up; the existing evidence supports only the recorded hosted-binary execution profile. |

The prior-art review also requires deeper full-text and current-implementation examination before any novelty claim. This is a research follow-up, not a mandatory theorem result.

## 6. Phase decision

**Decision recommendation: remain In Review pending maintainer disposition; do not mark Phase 00 Accepted yet.**

The documentation, prior-art, and pilot deliverables are prepared for maintainer review. The declared CPython 3.15.3 runtime profile and target-version pilot execution are recorded; the historic PR #6 workflow evidence reports all eight pilot tests passing. The remaining Phase 00 gate items are the Project Maintainer's decisions on ADR-PYP-002 and the proposed Python reference baseline, followed by acceptance or rejection of this report. A separate external independent-verifier review is not a Phase 00 requirement in the current main-branch criteria. No theorem, soundness, Python semantic correspondence, or implementation-correctness claim is made.

Downstream restriction: Phase 01 may not treat Phase 00 as an accepted foundation until the Phase 00 gate is approved. Other later-phase exploration may occur only provisionally and subject to the explicit dependencies in the work plan. The hosted-binary source-provenance limitation remains disclosed; it does not justify a source-build reproducibility claim.

## 7. Handover

- Branch: research/phase00-finalization-2026-12
- Base: main at 42e3323369252209edfdf8ebbc1d22e3601af6ff
- Review PR: https://github.com/KaiArsano/Pyproof/pull/7
- CPython 3.15.3 pilot run: https://github.com/KaiArsano/Pyproof/actions/runs/50620634155
- TODO: docs/plans/phase-00-todo.md
- Evidence records: the four Phase 00 research reports linked above
- CI evidence on the PR #7 head at commit `7867e8ebfc28ee9e43dbbbc78bf5a1e5f132c44f`: [Documentation validation run #48](https://github.com/KaiArsano/Pyproof/actions/runs/51729276972) passed and checked 42 required files, 32 unique controlled document IDs, and local links. [CPython 3.15.3 pilot run #17](https://github.com/KaiArsano/Pyproof/actions/runs/51729253389) passed: the hosted interpreter check succeeded, the candidate structural certificate was accepted, and all eight unit tests passed. [PR inventory/evidence audit run #42](https://github.com/KaiArsano/Pyproof/actions/runs/51729276964) completed successfully. Its non-blocking prompts about the unchanged proof register and changed validation/workflow files were reviewed: no theorem/proof object or theorem status changed, and the scripts/workflow were inspected for required-file coverage, failure behavior, read-only permissions, event scope, immutable action pins, secret exposure, and non-suppressing triggers. Run #42 also reported missing standard headings in the PR description; those headings and the change/traceability/verification/risk/checklist records were added to the PR description before the follow-up audit. Workflow checks are documentation, inventory, and finite-test evidence only—not mathematical acceptance or Python semantic correspondence.
- Requested maintainer action: review ADR-PYP-002 and the proposed Python reference baseline; record both dispositions and then accept, conditionally accept, or reject the Phase 00 report. A separate external independent-verifier review is not a Phase 00 exit requirement under the current criteria.

## 8. Related documents

- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
- [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md)
- [Phase 00 TODO](../plans/phase-00-todo.md)
- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Phase 00 Pilot Report](phase-00-pilot-report.md)
- [Open Questions](open-questions.md)
- [Risk Register](risk-register.md)
- [Verification Protocol](verification-protocol.md)
