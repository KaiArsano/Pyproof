# Functional and Non-Functional Requirements Specification

**Document ID:** SS-PYP-02  
**Version:** 0.2.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** PyProof product requirements and quality constraints  
**Created:** 2026-12-12  
**Updated:** 2026-12-14

## 1. Requirement conventions

All requirements below are proposed requirements. Their status is Draft until reviewed and approved. The accountable owner for every initial requirement is the Project Maintainer; future reassignment must be recorded. Priority uses MUST, SHOULD, and MAY as defined by the GFS. Each rationale identifies the product or assurance need. Verification intent is not evidence that the requirement has already been satisfied.

## 2. Functional requirements

| ID | Requirement | Priority | Owner | Rationale | Verification intent | Status |
|---|---|---|---|---|---|---|
| REQ-PYP-001 | USDT MUST provide one coherent calculus incorporating STT, DTT, and dynamic typing as first-class capabilities. | MUST | Project Maintainer | This is the defining mathematical objective of the project. | Formal syntax, judgments, interaction rules, and metatheory | Draft |
| REQ-PYP-002 | The project MUST develop and maintain its own Rust proof kernel. | MUST | Project Maintainer | PyProof requires a project-controlled proof-validation boundary. | Architecture review, TCB specification, and kernel conformance evidence | Draft |
| REQ-PYP-003 | The kernel MUST validate proof objects independently of proof search and tracing. | MUST | Project Maintainer | Untrusted proof discovery must not certify its own output. | Positive/negative proof-object tests and trust-boundary audit | Draft |
| REQ-PYP-004 | Dynamic values, runtime type information, and type refinement MUST have explicit formal semantics. | MUST | Project Maintainer | Dynamic computation must be native to USDT, not an unmodelled escape hatch. | Dynamic theory and preservation/safety results | Draft |
| REQ-PYP-005 | Python semantics MUST be modelled for every behavior on which a verification claim depends. | MUST | Project Maintainer | A theorem about an abstraction alone does not establish a claim about Python execution. | Versioned semantic correspondence evidence | Draft |
| REQ-PYP-006 | Ordinary Python use MUST NOT require rewriting the program into a separate user-facing language. | MUST | Project Maintainer | The integration must remain usable by ordinary Python developers. | API and compatibility demonstrations | Draft |
| REQ-PYP-007 | The system MUST distinguish proven, incomplete, unchecked, counterexample, and unsupported outcomes. | MUST | Project Maintainer | Users must not confuse tests, partial checks, and formal proof. | Result-state specification and tests | Draft |
| REQ-PYP-008 | Runtime traces and bounded tests MUST NOT independently establish universal proof status. | MUST | Project Maintainer | Finite observations do not establish arbitrary program properties. | Trust-boundary review and negative tests | Draft |
| REQ-PYP-009 | External operations and assumptions MUST be visible in verification results. | MUST | Project Maintainer | Proof claims depend on explicit contracts and environment assumptions. | Contract-boundary tests and result-format audit | Draft |
| REQ-PYP-010 | Mathematical library results MUST be checked by the USDT kernel. | MUST | Project Maintainer | The foundational library must use the project's proof authority. | Proof dependency and axiom audit | Draft |
| REQ-PYP-011 | The system SHOULD support progressive verification of programs containing both verified and dynamic regions. | SHOULD | Project Maintainer | This supports incremental adoption without removing dynamic Python behavior. | Mixed-semantics examples and soundness obligations in Phase 09/13 | Draft |
| REQ-PYP-012 | The system SHOULD support incremental verification and reuse of previously validated evidence. | SHOULD | Project Maintainer | Reuse can reduce repeated checking, provided cache validity is sound. | Cache identity/invalidation design, soundness conditions, and correctness/performance tests | Draft |

## 3. Non-functional requirements

| ID | Requirement | Priority | Owner | Rationale | Verification intent | Status |
|---|---|---|---|---|---|---|
| REQ-PYP-013 | The trusted kernel SHOULD remain small and clearly separated from elaboration, automation, and runtime tooling. | SHOULD | Project Maintainer | A smaller TCB is easier to inspect and validate. | TCB inventory and architecture audit | Draft |
| REQ-PYP-014 | Kernel input parsing MUST reject malformed or invalid proof objects safely. | MUST | Project Maintainer | Untrusted inputs must not result in false success or unsafe behavior. | Fuzzing, malformed-input, and negative tests | Draft |
| REQ-PYP-015 | All published proof guarantees MUST identify assumptions and semantic coverage. | MUST | Project Maintainer | Claims must be scoped to the evidence that supports them. | Documentation and result-format audit | Draft |
| REQ-PYP-016 | The Rust implementation MUST document unsafe code and justify every unsafe boundary. | MUST | Project Maintainer | Unsafe code affects the kernel's implementation trust basis. | Source review and safety audit | Draft |
| REQ-PYP-017 | Build and release artifacts SHOULD be reproducible to the extent supported by the selected toolchain. | SHOULD | Project Maintainer | Reproduction supports audit and continuity. | Pinned toolchain and reproducibility checks | Draft |
| REQ-PYP-018 | The package SHOULD support common maintained Python environments selected by the release specification. | SHOULD | Project Maintainer | Python compatibility is part of practical usability. | Declared platform/version CI matrix | Draft |
| REQ-PYP-019 | CI MUST NOT expose secrets to untrusted pull-request code. | MUST | Project Maintainer | Repository automation must protect credentials and maintainers. | Workflow permission and event-context security review | Draft |
| REQ-PYP-020 | Verification resource limits and interruption behavior MUST be specified. | MUST | Project Maintainer | Resource exhaustion must not be reported as successful proof. | Resource-limit and fail-closed tests | Draft |

## 4. Product-goal traceability

The authoritative goals are in the [General Product Specification](01-general-product-specification.md).

| Product goal | Supporting requirements | Primary delivery / evidence |
|---|---|---|
| PROD-PYP-001 — unified STT-DTT-dynamic theory | REQ-PYP-001, REQ-PYP-004 | Phases 01–07; USDT theorem register |
| PROD-PYP-002 — Rust proof kernel | REQ-PYP-002, REQ-PYP-003, REQ-PYP-013, REQ-PYP-014, REQ-PYP-016 | Phases 10–11; TCB and conformance audit |
| PROD-PYP-003 — justified Python semantics | REQ-PYP-005, REQ-PYP-009, REQ-PYP-015 | Phases 00 and 08; coverage and correspondence evidence |
| PROD-PYP-004 — ordinary Python compatibility | REQ-PYP-006 | Phases 08 and 13; source and API compatibility tests |
| PROD-PYP-005 — progressive verification and transparent outcomes | REQ-PYP-007, REQ-PYP-008, REQ-PYP-011, REQ-PYP-012 | Phases 09 and 13; result semantics, mixed-region and incremental-checking evidence |
| PROD-PYP-006 — reusable mathematical/Python library | REQ-PYP-010, REQ-PYP-017, REQ-PYP-018, REQ-PYP-020 | Phases 12–13; checked library, reproducible package and release tests |

REQ-PYP-011 and REQ-PYP-012 are SHOULD requirements and do not block initial mathematical research. They do require explicit architecture and implementation milestones before the corresponding product capability may be claimed.

## 5. Constraints and semantic target

The kernel implementation language is Rust. Python is the first integration target. No external proof assistant is designated as the PyProof trusted kernel. External proof assistants may be used to mechanize and independently check abstract metatheory under the [Verification Protocol](../research/verification-protocol.md).

The initial semantic reference snapshot is Python Language Reference 3.15 and CPython 3.15.3, subject to approval at the Phase 00 gate. The first feasibility subset excludes concurrency, thread interleavings, free-threaded execution, arbitrary native extensions, and unsupported reflective or mutable behavior. Excluded features must remain visibly unsupported until their semantics are modeled and reviewed.

## 6. Open questions

See the authoritative [Open-Question Register](../research/open-questions.md), including:
- precise calculus and universe policy;
- whether gradual typing is a required property or optional extension;
- exact STT/HOL source fragment and classical/extensional principles;
- Python patch/build/platform baseline and concurrency coverage;
- proof-object and serialization formats;
- kernel implementation assurance target;
- FFI, native extensions, incremental checking, and cache validity.

## 7. Acceptance

A requirement is accepted only when its owner, scope, rationale, source, verification method, status, and the associated evidence satisfy the approved acceptance criteria. Requirements must link to product goals, relevant architecture, theorem IDs, implementation milestones, and evidence where applicable.
