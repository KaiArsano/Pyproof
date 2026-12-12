# Testing and Verification Specification

**Document ID:** SS-PYP-08  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Mathematical, kernel, semantics, and quality contributors  
**Approver:** Project Maintainer  
**Scope:** Verification of requirements, USDT mathematics, Rust implementation, Python correspondence, and releases  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Define how PyProof will distinguish mathematical proofs, implementation tests, semantic conformance, security evidence, and independent review.

## 2. Evidence classes

| Evidence | What it supports | What it does not establish alone |
|---|---|---|
| Mathematical proof | A theorem under stated rules and assumptions | Correctness of the Rust implementation |
| Kernel-checked proof object | A proposition in the implemented USDT kernel | Python correspondence |
| Rust unit/integration test | Observed implementation behaviour on test cases | Universal correctness |
| Differential test | Agreement across implementations for tested cases | Agreement for all inputs |
| Property-based/fuzz test | Behaviour across generated inputs | Mathematical soundness |
| Python conformance test | Agreement on selected Python behaviours | Full CPython equivalence |
| Runtime trace | Facts about an observed execution | Universal invariant |
| Independent audit | Review of specified evidence and scope | Unexamined claims outside its scope |

## 3. Required validation layers

### 3.1 Mathematical validation

The calculus requires formal proofs of the results listed in the proof register and phase acceptance criteria.

### 3.2 Kernel validation

The Rust kernel requires positive and negative proof-object tests, substitution and conversion tests, malformed-input rejection, property-based testing, regression tests, and independent conformance checks.

### 3.3 Python semantic validation

For each supported behaviour, tests must compare the formal model with the specified Python implementation/version. Differences, unspecified behaviour, and unsupported constructs must be documented.

### 3.4 Program verification validation

Verification-condition generation must be validated against the formal program logic. Counterexamples must correspond to actual violating executions under the modeled semantics.

### 3.5 Release validation

Release acceptance must include supported-platform builds, clean installation checks, dependency review, package tests, and artifact provenance.

## 4. Mandatory distinctions

A passing test suite is not a proof. A proof in USDT is not automatically a proof about CPython. A generated proof term is not accepted until checked by the trusted kernel. A runtime trace can suggest an invariant but cannot establish its universal validity.

## 5. Acceptance

Each claim must identify its evidence class, assumptions, coverage, reviewer, and result. The PR audit is repository hygiene and evidence inventory only; it is not a semantic or mathematical verifier.
