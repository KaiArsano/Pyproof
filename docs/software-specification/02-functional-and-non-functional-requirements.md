# Functional and Non-Functional Requirements Specification

**Document ID:** SS-PYP-02  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** PyProof product requirements and quality constraints  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Requirement conventions

All requirements below are proposed requirements. Their status is Draft until reviewed and approved. Priority uses MUST, SHOULD, and MAY as defined by the GFS.

## 2. Functional requirements

| ID | Requirement | Priority | Verification intent |
|---|---|---|---|
| REQ-PYP-001 | USDT MUST provide one coherent calculus incorporating STT, DTT, and dynamic typing as first-class capabilities. | MUST | Formal syntax, judgments, interaction rules, metatheory |
| REQ-PYP-002 | The project MUST develop and maintain its own Rust proof kernel. | MUST | Architecture review and kernel conformance evidence |
| REQ-PYP-003 | The kernel MUST validate proof objects independently of proof search and tracing. | MUST | Positive and negative proof-object tests |
| REQ-PYP-004 | Dynamic values, runtime type information, and type refinement MUST have explicit formal semantics. | MUST | Dynamic theory and preservation/safety results |
| REQ-PYP-005 | Python semantics MUST be modelled for every behaviour on which a verification claim depends. | MUST | Semantic correspondence evidence |
| REQ-PYP-006 | Ordinary Python use MUST NOT require rewriting the program into a separate user-facing language. | MUST | API and compatibility demonstrations |
| REQ-PYP-007 | The system MUST distinguish proven, incomplete, unchecked, counterexample, and unsupported outcomes. | MUST | Result-state tests and specification review |
| REQ-PYP-008 | Runtime traces and bounded tests MUST NOT independently establish universal proof status. | MUST | Trust-boundary review and negative tests |
| REQ-PYP-009 | External operations and assumptions MUST be visible in verification results. | MUST | Contract-boundary tests |
| REQ-PYP-010 | Mathematical library results MUST be checked by the USDT kernel. | MUST | Proof dependency and axiom audit |
| REQ-PYP-011 | The system SHOULD support progressive verification of programs containing both verified and dynamic regions. | SHOULD | Mixed-semantics examples |
| REQ-PYP-012 | The system SHOULD support incremental verification and reuse of previously validated evidence. | SHOULD | Performance and correctness tests |

## 3. Non-functional requirements

| ID | Requirement | Priority | Verification intent |
|---|---|---|---|
| REQ-PYP-013 | The trusted kernel SHOULD remain small and clearly separated from elaboration, automation, and runtime tooling. | SHOULD | TCB inventory |
| REQ-PYP-014 | Kernel input parsing MUST reject malformed or invalid proof objects safely. | MUST | Fuzzing and negative tests |
| REQ-PYP-015 | All published proof guarantees MUST identify assumptions and semantic coverage. | MUST | Documentation and result-format audit |
| REQ-PYP-016 | The Rust implementation MUST document unsafe code and justify every unsafe boundary. | MUST | Code review and safety audit |
| REQ-PYP-017 | Build and release artifacts SHOULD be reproducible to the extent supported by the selected toolchain. | SHOULD | Reproducibility checks |
| REQ-PYP-018 | The package SHOULD support common maintained Python environments selected by the release specification. | SHOULD | Platform CI matrix |
| REQ-PYP-019 | CI MUST NOT expose secrets to untrusted pull-request code. | MUST | Workflow security review |
| REQ-PYP-020 | Verification resource limits and interruption behaviour MUST be specified. | MUST | Resource-limit tests |

## 4. Constraints

The kernel implementation language is Rust. Python is the first integration target. The initial documentation and research process follows the project's tailored SDSF. No external proof assistant is designated as the trusted kernel.

## 5. Open questions

- Exact calculus and universe policy.
- Classical and extensional principles.
- Dynamic type and object semantics.
- Compile-time normalization and runtime computation boundary.
- Python version and implementation coverage.
- Proof-object and serialization formats.
- FFI and packaging strategy.
- Resource limits and incremental checking.

## 6. Acceptance

A requirement is accepted only when its owner, scope, rationale, and verification method are recorded and the associated evidence satisfies the approved acceptance criteria.
