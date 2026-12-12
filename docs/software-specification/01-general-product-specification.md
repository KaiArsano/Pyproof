# General Product Specification

**Document ID:** SS-PYP-01  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** PyProof product and its USDT foundation  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

PyProof is intended to be a Python verification system built on an original mathematical foundation named USDT: Unified Simple-Dependent-Dynamic Type Theory.

USDT is intended to place simple type theory (STT), dependent type theory (DTT), and dynamic typing within one coherent type theory and one trusted kernel. Python is the first major integration target. The project aims to let developers retain ordinary Python programming while progressively obtaining mathematically justified guarantees.

## 2. Problem and intended outcome

Conventional Python annotations and runtime checks do not by themselves provide general mathematical proofs about program behaviour. A verification system must connect Python's actual execution semantics to a formal representation and validate proof objects against a trusted foundation.

PyProof intends to provide that connection while treating dynamic behaviour as a first-class design requirement.

## 3. Intended users

- Python developers seeking stronger guarantees about their programs;
- researchers working on type theory, semantics, and program verification;
- developers of mathematical and scientific Python libraries;
- contributors extending the USDT kernel, library, or Python semantic coverage.

## 4. Product goals

| ID | Goal |
|---|---|
| PROD-PYP-001 | Establish an original unified STT-DTT-dynamic type theory. |
| PROD-PYP-002 | Provide a small trusted proof kernel implemented in Rust. |
| PROD-PYP-003 | Model Python semantics faithfully enough to justify claimed verification results. |
| PROD-PYP-004 | Allow ordinary Python code to be used without mandatory translation into a new user language. |
| PROD-PYP-005 | Provide progressive verification, explicit assumptions, and transparent proof status. |
| PROD-PYP-006 | Build a reusable mathematical and Python-facing verification library. |

## 5. Scope

The project includes mathematical specification, formal metatheory, Rust kernel implementation, foundational library, Python semantic modelling, Python integration, proof validation, testing, and package distribution.

## 6. Non-goals and exclusions

The initial project does not claim to replace Python, CPython, or the Python ecosystem. It is not initially a general-purpose optimizing compiler, a graphical IDE, or an automatic prover for every property of every program. Complete verification of arbitrary Python programs is not a project acceptance condition.

The project must not weaken its mathematical foundation merely to simplify one frontend. Unsupported behaviour must be reported honestly rather than treated as proven.

## 7. Constraints and assumptions

The chosen implementation language for the kernel is Rust. The project intends to develop its own calculus, kernel, and mathematical library rather than depend on Lean or another external proof assistant as the trust foundation.

The precise calculus, dynamic semantics, Python coverage, proof-object encoding, runtime bridge, and package interfaces are not yet approved.

## 8. Success measures

Success requires a coherent formal specification, required metatheory, a validated kernel implementation, demonstrated Python-to-USDT correspondence for claimed coverage, proof objects accepted by the kernel, and a useful Python API with transparent limitations.

## 9. Related specifications

See the [requirements specification](02-functional-and-non-functional-requirements.md), [architecture specification](04-architecture-and-system-design-specification.md), [mathematical work plan](../plans/mathematical-work-plan.md), and [phase acceptance criteria](../plans/phase-acceptance-criteria.md).
