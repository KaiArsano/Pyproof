# Architecture and System Design Specification

**Document ID:** SS-PYP-04  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Theory, kernel, semantics, and Python integration contributors  
**Approver:** Project Maintainer  
**Scope:** Logical architecture of PyProof and USDT  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Describe the intended logical architecture without prematurely fixing implementation details that depend on unresolved mathematical results.

## 2. Architectural principles

1. USDT is one calculus with one unified typing and conversion foundation.
2. STT, DTT, and dynamic typing are first-class capabilities, not separate kernels.
3. The proof kernel is the trusted proof-validation boundary.
4. Elaboration, proof search, tracing, falsification, parsing, reporting, and automation are outside the trusted kernel unless a specific component is explicitly added to the TCB through reviewed change control.
5. Python semantics must be justified independently of the correctness of a translated USDT expression.
6. External operations must carry explicit contracts or remain unverified boundaries.
7. Stable component contracts precede parallel implementation.

## 3. Logical components

| Component | Responsibility | Trust expectation |
|---|---|---|
| USDT syntax and core representation | Represent terms, types, contexts, declarations, and proof terms | Governed by kernel specification |
| USDT kernel | Check typing, conversion, declarations, and proof objects | Trusted |
| Elaboration and inference | Translate convenient syntax into core terms | Untrusted; output checked |
| Normalization/conversion support | Compute or compare expressions under specified rules | Trusted only to the extent included in kernel |
| Mathematical library | Reusable definitions and theorem objects | Theorems kernel-checked |
| Python frontend | Parse and locate Python constructs | Not trusted to establish semantic correctness |
| Python semantic model | Describe relevant Python execution | Requires correspondence evidence |
| Verification-condition generation | Produce obligations from program specifications | Untrusted generator; obligations/proofs checked |
| Automation and proof search | Discover candidate proofs | Untrusted |
| Runtime instrumentation | Observe execution and enforce runtime checks | Evidence only, not universal proof |
| Reporting | Present status, assumptions, and diagnostics | Not a proof authority |

## 4. Trust boundary

The trusted computing base and the semantic correspondence boundary must be documented separately. A small kernel does not automatically make the whole Python verification claim sound: the translation and semantic model also need justification.

A proof object accepted by the kernel proves a proposition in USDT. A separate correspondence result is required before that proposition can be used to claim a property of a Python execution.

### 4.1 Rust checker implementation assurance

The proposed initial assurance target is a deliberately small, explicitly trusted Rust component. The project does not claim that the Rust implementation is formally verified merely because the abstract calculus is sound or the tests pass.

Before Phase 10 is accepted, [ADR-PYP-001](../decisions/ADR-PYP-001-kernel-assurance.md) must be approved. Under the proposed target, the checker is supported by a precise executable specification, a narrow TCB, independent conformance suite, positive/negative/adversarial tests, source and unsafe-code audit, and residual-risk statement. A formal implementation-correctness proof would be a stronger future assurance target and must be claimed only when completed.

The product proof authority remains the Rust USDT kernel. External proof assistants may check abstract metatheory under the [Verification Protocol](../research/verification-protocol.md), but they are not substitutes for the PyProof product checker.

## 5. Proposed high-level flow

Python source and contracts are parsed; relevant semantics are represented; verification conditions are generated; candidate proofs may be discovered by untrusted automation; proof objects are checked by the USDT kernel; the result is mapped back to Python source locations with assumptions and coverage.

This is a logical flow, not an approved ABI or serialization format.

## 6. Architecture decisions still open

- Concrete calculus and conversion algorithm.
- Core term representation and universe encoding.
- Dynamic object and heap model.
- Python implementation/version coverage.
- Elaboration and proof-object serialization.
- Runtime instrumentation strategy.
- In-process versus out-of-process bridge.
- Incremental checking and caching.
- Trust boundaries for native extensions.

## 7. Requirement realization milestones

- **REQ-PYP-011 — progressive verification:** the program-logic model in Phase 09 must distinguish statically verified regions, dynamic regions, and the boundary obligations between them. Phase 13 may implement progressive user workflows only after the relevant soundness result and semantic correspondence are accepted. The first release may defer this SHOULD capability if the deferral is recorded.
- **REQ-PYP-012 — incremental verification:** Phase 10 must specify stable identity/versioning of proof objects and the assumptions under which cached evidence remains valid. Phase 13 must implement cache invalidation and dependency-aware reuse only after those validity conditions are specified. Tests must include changed source, changed assumptions, changed kernel version, and changed dependency inputs. A performance cache MUST NOT upgrade an unchecked result to proven.

These are product requirements, not architecture assertions already satisfied. Their design and implementation evidence must be linked in the relevant phase report.

## 8. Acceptance

An architecture baseline must identify components, responsibilities, trust boundaries, dependency direction, public contracts, and unresolved risks. It must remain consistent with the mathematical specification.
