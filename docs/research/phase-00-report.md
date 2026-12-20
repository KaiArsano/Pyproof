# Stage I — Phase 00 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-REPORT-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-20 |
| Phase | Stage I / Phase 00 — Requirements, prior art, and mathematical research framing |
| Base commit | 42e3323369252209edfdf8ebbc1d22e3601af6ff |
| Working branch | research/stage-1-mathematics-phase-00 |
| Branch head recorded for this report | f3b270c00b63853d8e13a6d3d91030845355e898 |

## 1. Executive disposition

The Phase 00 research/documentation work package has been prepared, the governing records have been updated, and the narrow pilot has been exercised on the locally available interpreter.

**Formal Phase 00 acceptance: NOT YET ACCEPTED.**

This is not a rejection of the research direction. The remaining mandatory evidence is identifiable and bounded:

1. The Python 3.15.3 source snapshot is pinned, but the canonical reference build tuple and a CPython 3.15.3 pilot execution record are not yet available.
2. The pilot source logic was exercised locally on CPython 3.13.5 from a manually reconstructed temporary copy. The exact branch files have not been run from a clean checkout under CPython 3.15.3.
3. The required independent review has not been performed by an eligible reviewer. The authoring agent's second-pass review is explicitly non-independent.

The repository's Phase Acceptance Criteria make independent review a formal gate. Accordingly, this report does not declare Phase 00 Accepted or independently verified. Work against later phases may continue only as provisional exploration, with no claim that Phase 00 is an accepted foundation.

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

The complete build tuple has not yet been recorded. OS and version, architecture/ABI, C library, compiler, configure/build flags, build features, linked libraries, GIL mode, runtime flags, and binary/configuration evidence remain due. OPEN-PYP-006 remains In Progress.

### 2.3 Prior art

The [Phase 00 Prior-Art Review](phase-00-prior-art-review.md) records 15 scholarly source records across:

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

On local CPython 3.13.5, a manually reconstructed copy of the retrieved pilot files:
- emitted a candidate certificate;
- was accepted by the separate structural checker;
- passed all eight tests, including the shadowed-global precondition test.

The environment could not resolve github.com for a clean clone, and CPython 3.15.3 was not installed locally. Therefore this is partial experimental evidence only. It does not satisfy the reference-target run required to close the pilot milestone.

The pilot's assumptions were clarified in the source and README. In particular, the names type, int, and TypeError must resolve to the standard builtins; the builtins namespace must remain unchanged; and integer addition must complete without resource exhaustion or external interruption. The checker remains a structural prototype, not an interpreter, a general type checker, a mathematical proof checker, or an independent verifier.

## 3. Repository records updated

The branch updates these existing records:

- README: links the Stage I Phase 00 evidence package.
- Mathematical Work Plan: links the exact scope, prior-art, pilot, and checklist deliverables; updates the Python source baseline and Phase 00 dependency evidence.
- Phase Acceptance Criteria: strengthens Phase 00 exit evidence and records the independent-review gate.
- Glossary: distinguishes pilot-supported, contracted, unmodeled, source snapshot, build profile, and runtime type/refinement terminology.
- Open-Question Register: records the pinned source snapshot, unresolved build/pilot reproduction, graduality/STT/universe questions, closed initial concurrency classification, and CPython integer-resource question.
- Risk Register: records source-tag authenticity, incomplete build profile, independent-review conflict, and pilot-precondition risks.
- Prior-Art Scope: indexes the new literature review.
- Pilot README, translator, checker, and tests: clarify and encode the pilot's conditional assumptions and add the shadowed-global test.

New Phase 00 records:

- docs/plans/phase-00-todo.md
- docs/research/phase-00-requirements-and-scope.md
- docs/research/phase-00-prior-art-review.md
- docs/research/phase-00-pilot-report.md
- docs/research/phase-00-report.md

No USDT theorem status was changed: Phase 00 produced requirements, literature, and finite experimental evidence, not a proved USDT theorem.

## 4. Separate review pass and findings

A second review pass was performed against the work plan, phase criteria, root and specialized agent instructions, product requirements, proof register, verification protocol, glossary, open questions, risks, prior-art index, pilot code, and the new Phase 00 records.

Findings recorded or corrected in this pass:

1. **Dynamic typing and gradual typing were at risk of being conflated.** The scope now states the distinction and keeps graduality open.
2. **The Python target was underspecified at build level.** The release source is pinned, but the report explicitly leaves the complete executable build profile outstanding.
3. **The Python pilot's environment assumptions were underspecified.** The source, certificate, and README now mention function-global/builtins name resolution and resource/external-interruption conditions.
4. **The candidate certificate effect annotation could be overread.** Its conclusion is explicitly conditional on the stated environment/resource assumptions.
5. **The test suite had no explicit demonstration of global-name shadowing.** A test now demonstrates that a shadowed global type name violates the intended environment precondition.
6. **Pilot evidence could be mistaken for proof.** The checker is described as structural and untrusted; the report separates finite tests, a candidate certificate, CPython correspondence, USDT proof, and independent review.
7. **The prior-art index was too narrow for the stated research scope.** It now points to the 15-record initial review and discloses the abstract-level coverage.

### Independence disclosure

This review pass was performed by the same AI agent that materially authored and modified the work. It is **not independent verification** under AGENTS.md, agents/independent-auditor/AGENTS.md, the Verification Protocol, or the Phase Acceptance Criteria. No external reviewer is named or presumed to have reviewed the branch.

## 5. Open acceptance obligations

| ID | Open obligation | Evidence needed to close | Permitted work until closure |
|---|---|---|---|
| GATE-P00-01 / OPEN-PYP-006 | CPython reference build profile | A reproducible 3.15.3 build record with OS/architecture/ABI, compiler, configure flags, GIL mode, linked libraries, and configuration output. | Source-level requirements and provisional design only. |
| GATE-P00-02 / OPEN-PYP-009 | Exact pilot reproduction at reference target | Clean checkout of the exact branch files, CPython 3.15.3 run, commands, test output, and CPython comparison evidence. | Local tests remain finite, non-reference evidence. |
| GATE-P00-03 | Independent mathematical/specification review | Eligible reviewer different from the authoring agent; reviewer must inspect the exact commit, sources, assumptions, scope, and test/CI evidence and record a verdict and limitations. | Phase 00 remains unaccepted; later work is exploratory only. |
| GATE-P00-04 / OPEN-PYP-001 | Graduality decision | Maintainer-approved decision identifying whether graduality is core, optional, or extension-only and exactly which guarantees are intended. | No gradual guarantees may be claimed or required of the core. |
| GATE-P00-05 / OPEN-PYP-002 and OPEN-PYP-003 | STT/HOL fragment and universe policy | Separate reviewed decisions before the relevant Phase 02 and Phase 03 acceptance gates. | No final embedding or universe claims. |

The prior-art review also requires deeper full-text and current-implementation examination before any novelty claim. This is a research follow-up, not a mandatory theorem result.

## 6. Phase decision

**Decision: In Review / Not Accepted.**

The documentation and preliminary research deliverables are ready for maintainer and external review. The Phase 00 acceptance gate remains open because the exact reference build/pilot reproduction and eligible independent verification are missing. No theorem, soundness, Python correspondence, or implementation-correctness claim is made by this report.

Downstream restriction: Phases 01–13 may be explored provisionally where dependencies permit, but must not treat Phase 00 as an accepted foundation. The phase plan and proof register remain authoritative for later entry/exit gates. This report itself does not approve later phases or close the open research decisions.

## 7. Handover

- Branch: research/stage-1-mathematics-phase-00
- Base: main at 42e3323369252209edfdf8ebbc1d22e3601af6ff
- Reported branch head at report preparation: f3b270c00b63853d8e13a6d3d91030845355e898
- TODO: docs/plans/phase-00-todo.md
- Evidence records: the four Phase 00 research reports linked above
- CI: not yet assessed in this report; GitHub pull-request workflows must run against the exact branch tree and be inspected. A green documentation or PR-inventory workflow is not a mathematical acceptance decision.
- Requested review: an eligible external reviewer should independently assess the scope, prior-art limitations, pilot conditions, release baseline, and this gate report.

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
