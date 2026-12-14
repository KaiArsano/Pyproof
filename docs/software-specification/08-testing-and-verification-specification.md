# Testing and Verification Specification

**Document ID:** SS-PYP-08  
**Version:** 0.2.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Mathematical, kernel, semantics, and quality contributors  
**Approver:** Project Maintainer  
**Scope:** Verification of requirements, USDT mathematics, Rust implementation, Python correspondence, and releases  
**Created:** 2026-12-12  
**Updated:** 2026-12-14

## 1. Purpose

Define how PyProof distinguishes mathematical derivations, mechanized metatheory, USDT-kernel proof objects, implementation tests, Python semantic conformance, and independent review.

The authoritative procedure for checking mathematical derivations before the Rust kernel exists is the [Mathematical Verification Protocol](../research/verification-protocol.md).

## 2. Evidence classes

| Evidence | What it supports | What it does not establish alone |
|---|---|---|
| Human mathematical derivation | A reasoned proof argument under stated rules and assumptions | Mechanical checking or implementation correctness |
| Mechanized metatheory | A proof checked by a pinned external proof assistant | Acceptance by the PyProof Rust kernel or Python correspondence |
| USDT-kernel-checked proof object | A proposition accepted by the implemented USDT kernel | Correctness of the Rust implementation or Python correspondence |
| Rust unit/integration test | Observed implementation behavior on test cases | Universal correctness |
| Differential test | Agreement across implementations for tested cases | Agreement for all inputs |
| Property-based/fuzz test | Behavior across generated inputs | Mathematical soundness |
| Python conformance test | Agreement on selected Python behaviors/configuration | Full CPython equivalence |
| Runtime trace | Facts about an observed execution | Universal invariant |
| Independent audit | Review of specified evidence and scope | Unexamined claims outside its scope |

## 3. Required validation layers

### 3.1 Mathematical validation before the USDT kernel

- External proof assistants MAY formalize and check abstract USDT metatheory.
- Each result MUST pin the toolchain, imported libraries, axioms, assumptions, artifact commit, and reproducible command.
- No hidden admission, oracle, axiom, or postulate may discharge a mandatory theorem.
- A proof assistant used for research formalization is not the PyProof product kernel.
- If a result has only a paper derivation, it must remain identified as such; it must not be represented as mechanized or kernel checked.
- Foundational results require independent review and reproduction according to the Verification Protocol.

### 3.2 Rust kernel validation

The proposed initial assurance target is an explicitly trusted Rust component, subject to approval of ADR-PYP-001 before Phase 10 acceptance. The Rust source is not claimed as formally verified unless a separate implementation-correctness proof exists.

Required evidence includes:
- TCB and dependency inventory;
- executable reference specification and conformance suite;
- positive, negative, malformed-input, adversarial, property-based, and regression tests;
- independent source and unsafe-code review;
- differential validation where an independent implementation is available;
- fail-closed behavior for unsupported or resource-exhausted checks;
- residual risk and implementation-assurance statement.

The Rust kernel remains the only product authority for accepting PyProof proof objects.

### 3.3 Python semantic validation

The initial reference snapshot is Python Language Reference 3.15 and CPython 3.15.3, subject to Phase 00 approval. For each claimed behavior, tests compare the formal model with the declared Python implementation/version/configuration. Differences, unspecified behavior, build-specific behavior, and unsupported constructs must be documented.

The initial semantic slice excludes concurrent interleavings and free-threaded execution. GIL-enabled thread behavior is not covered merely because the reference build uses the GIL. These features require separate semantic models, proof obligations, and conformance evidence before support is claimed.

### 3.4 Program verification validation

Verification-condition generation must be validated against the formal program logic. Counterexamples must correspond to actual violating executions under the modeled semantics. Mixed static/dynamic regions and incremental evidence reuse require their own soundness and invalidation obligations.

### 3.5 Release validation

Release acceptance must include supported-platform builds, clean installation checks, dependency review, package tests, artifact provenance, and transparent scope statements.

## 4. Mandatory distinctions

A passing test suite is not a proof. A proof in USDT is not automatically a proof about CPython. A generated proof term is not accepted until checked by the Rust USDT kernel. A mechanized metatheory result in an external assistant is not a PyProof proof object. A runtime trace can suggest an invariant but cannot establish its universal validity. A green CI check does not approve a phase.

## 5. Review independence

The author or agent that materially generated a result cannot act as its independent verifier. Foundational mathematical, kernel, and Python-correspondence claims require an external reviewer who records the exact scope, commit, tools, methods, assumptions, limitations, and outcome. If no reviewer is available, the phase remains unaccepted where the gate requires independence.

## 6. Acceptance

Each claim must identify its evidence class, assumptions, semantic coverage, artifact/version, reviewer, and result. The PR audit is repository hygiene and evidence inventory only; warnings are non-blocking and a clean report is not mathematical, semantic, or implementation approval.
