# Stage I — Phase 00 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-REPORT-001 |
| Version | 0.3.1 |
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

The Phase Acceptance Criteria revision in this PR is **In Review and not yet approved**. Its Phase 00 row does not make external independent review a separate mandatory exit condition; an eligible external review is retained as a non-gating assurance follow-up for additional confidence. The authoring-agent consistency pass described below is not independent verification. The Project Maintainer must still (1) accept or reject the graduality recommendation in ADR-PYP-002, (2) approve or reject the proposed Python 3.15.3 / CPython 3.15.3 reference baseline, (3) approve or reject the revised Mathematical Work Plan and Phase Acceptance Criteria as governing documents, and (4) accept, conditionally accept, or reject this Phase 00 report. The hosted CPython binary was installed as a prebuilt distribution rather than built from the pinned upstream source commit; this remains a provenance limitation, not a basis for claiming source-build reproducibility.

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

The current PR #7 hosted execution profile is recorded from [CPython 3.15.3 pilot run #23](https://github.com/KaiArsano/Pyproof/actions/runs/51732651875), job 159925022016. It checked out merge commit ad8bef15725ae69b26f04d1a6f33bfd541e3d6a8 and recorded Ubuntu 24.04.5, image 20261129.29.1, x86_64, glibc 2.39, GCC 13.3.0, ABI fields, configure/build flags, and GIL/debug/pymalloc settings. The hosted platform string was Linux-7.0.0-1020-azure-x86_64-with-glibc2.39. OPEN-PYP-006 remains closed only for this declared hosted pilot profile. The hosted binary was not built by the project from the pinned upstream source commit; source-to-binary provenance remains a disclosed follow-up and no stronger source-build reproducibility claim is made.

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

On local CPython 3.13.5, a manually reconstructed copy of the retrieved pilot files emitted and checked the candidate certificate and passed all eight tests. The current PR #7 [CPython 3.15.3 workflow run #23](https://github.com/KaiArsano/Pyproof/actions/runs/51732651875), job 159925022016, checked out merge commit ad8bef15725ae69b26f04d1a6f33bfd541e3d6a8, recorded the hosted interpreter/build profile, accepted the candidate certificate, and passed all eight tests. This closes OPEN-PYP-009 for the declared pilot subset. These are finite experiment results, not a semantic correspondence theorem.

The pilot's assumptions were clarified in the source and README. In particular, the names type, int, and TypeError must resolve to the standard builtins; the builtins namespace must remain unchanged; and integer addition must complete without resource exhaustion or external interruption. The checker remains a structural prototype, not an interpreter, a general type checker, a mathematical proof checker, or an independent verifier.

## 3. Repository records updated

The branch updates these existing records:

- README: links the Stage I Phase 00 evidence package.
- Mathematical Work Plan: updates the Phase 00 evidence/plan crosswalk and is marked In Review pending maintainer governance approval.
- Phase Acceptance Criteria: records a non-gating external-review follow-up for Phase 00 and is marked In Review pending maintainer approval.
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
8. **The former checklist overstated the Phase 00 review gate.** The revised Phase Acceptance Criteria now identify external independent review as an optional, non-gating Phase 00 assurance follow-up; the authoring-agent check remains explicitly non-independent.
9. **The independent literature review found five bibliographic corrections.** Henglein's venue is *Science of Computer Programming* 22(3), pp. 197–230; “Python: The Full Monty” lists Mae Milano; ESBMC-Python's ISSTA '24 proceedings citation and DOI are included; VeriPy's arXiv acceptance note for NeurIPS 2026 VeriCodeGen is recorded; and PyFlow's author order and v2 date are corrected to the current arXiv record.
10. **The governing documents' review state was previously unclear.** The Mathematical Work Plan and Phase Acceptance Criteria are now marked In Review, not Approved; maintainer approval is an explicit open obligation.

### Review-role disclosure

This consistency pass was performed by the same AI agent that materially authored and modified the work. It is **not independent verification**. A separate read-only independent review of PR #7 revision 801d9830a832ae5a6c0469fb8a490275fbeec58e was subsequently supplied to the Project Maintainer; this revision records the requested corrections. The Phase Acceptance Criteria revision in this PR treats external independent review for Phase 00 as a non-gating assurance follow-up. Later theorem, kernel, and Python-correspondence gates retain their applicable independent-review requirements.

## 5. Open acceptance obligations

| ID | Open obligation | Evidence needed to close | Permitted work until closure |
|---|---|---|---|
| GATE-P00-01 | Maintainer disposition of ADR-PYP-002 | The Project Maintainer records Accepted or Rejected, approver identity, date, and rationale for the recommended optional-extension policy. | No gradual casts, precision relation, or gradual guarantees are treated as mandatory base-calculus rules until the decision is approved. |
| GATE-P00-02 | Python reference-baseline approval | The Project Maintainer approves or rejects the proposed Python Language Reference 3.15 / CPython 3.15.3 snapshot and its recorded build profile for the declared initial pilot. | The 3.15.3 record remains a proposed research baseline, not an approved project target, until disposition. |
| GATE-P00-03 | Governing plan and acceptance-criteria approval | The Project Maintainer approves or rejects the In Review revisions of the Mathematical Work Plan and Phase Acceptance Criteria, recording approver, date, and approved versions or rejection rationale. | Until approved, the revised plan and criteria are proposals under review and must not be described as approved governance. |
| Follow-up / OPEN-PYP-006 provenance caveat | Hosted binary source provenance | Tie the hosted CPython 3.15.3 binary to the pinned upstream source commit or perform a reproducible source build before making a source-to-binary reproducibility claim. | This remains a disclosed follow-up; the existing evidence supports only the recorded hosted-binary execution profile. |

The prior-art review also requires deeper full-text and current-implementation examination before any novelty claim. This is a research follow-up, not a mandatory theorem result.

## 6. Phase decision

**Decision recommendation: remain In Review pending maintainer disposition; do not mark Phase 00 Accepted yet.**

The documentation, prior-art, and pilot deliverables are prepared for maintainer review. The current PR #7 pilot run #23 reports CPython 3.15.3, candidate-certificate acceptance by the structural prototype, and all eight tests passing. The remaining formal actions are the Project Maintainer's disposition of ADR-PYP-002, approval or rejection of the Python reference baseline, approval or rejection of the two revised governing documents, and acceptance, conditional acceptance, or rejection of this report. An external independent review remains a non-gating assurance follow-up for Phase 00 under the criteria revision proposed here. No theorem, soundness, Python semantic correspondence, or implementation-correctness claim is made.

Downstream restriction: Phase 01 may not treat Phase 00 as an accepted foundation until the Phase 00 gate is approved. The revised plan and phase criteria also remain proposals until maintainer approval. Other later-phase exploration may occur only provisionally and subject to the explicit dependencies in the work plan. The hosted-binary source-provenance limitation remains disclosed; it does not justify a source-build reproducibility claim.

## 7. Handover

- Branch: research/phase00-finalization-2026-12
- Base: main at 42e3323369252209edfdf8ebbc1d22e3601af6ff
- Review PR: https://github.com/KaiArsano/Pyproof/pull/7
- CPython 3.15.3 pilot: [PR #7 workflow run #23](https://github.com/KaiArsano/Pyproof/actions/runs/51732651875), job 159925022016; all eight tests passed on merge commit ad8bef15725ae69b26f04d1a6f33bfd541e3d6a8.
- Documentation validation: [run #57](https://github.com/KaiArsano/Pyproof/actions/runs/51732741312), job 159925304740; 42 required files, 32 unique controlled-document IDs, and local links checked.
- PR inventory/evidence audit: [run #51](https://github.com/KaiArsano/Pyproof/actions/runs/51732741307), job 159925304584; completed successfully with non-blocking prompts about the intentionally unchanged proof register and changed CI validator/workflow. The proof register was not changed because this PR adds no formal theorem or proof artifact and changes no theorem status. The validator and workflow were manually checked for required-file coverage, failure behavior, read-only permissions, event/path scope, immutable action pins, and secret exposure.
- All three jobs checked out the same generated PR merge commit `ad8bef15725ae69b26f04d1a6f33bfd541e3d6a8`, which merges PR head `97364b61ae190112117b94e71e89aed7f057f01a` into base `42e3323369252209edfdf8ebbc1d22e3601af6ff`. The workflow-run metadata identifies PR head `97364b61ae190112117b94e71e89aed7f057f01a`; the job checkout logs identify the exact tested merge commit. These checks demonstrate documentation integrity, finite target-version tests, and change inventory; they do not establish mathematical acceptance, USDT soundness, or Python semantic correspondence.
- Requested maintainer action: decide ADR-PYP-002 and the Python baseline; approve or reject the In Review Mathematical Work Plan and Phase Acceptance Criteria; and then record acceptance, conditional acceptance, or rejection of this Phase 00 report. External independent review remains an optional, non-gating assurance follow-up for Phase 00.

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
