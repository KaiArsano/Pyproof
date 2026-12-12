# Project Execution and Task Specification

**Document ID:** SS-PYP-11  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** PyProof research phases, implementation milestones, and work tracking  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Translate the product requirements into a phase-gated research and engineering programme.

## 2. Authoritative work plan

The detailed phase plan is [Mathematical Work Plan](../plans/mathematical-work-plan.md). Completion requirements are in [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md). The [Proof Register](../research/proof-register.md) tracks mandatory mathematical claims; the [Novelty Register](../research/novelty-register.md) tracks optional research contributions.

## 3. Governing sequence

1. Formal mathematical specification.
2. Mathematical metatheory and independent review.
3. Rust implementation of the specified mathematics and kernel.
4. Implementation-to-specification validation.
5. Experimental use of USDT and development of its foundational library.
6. Python semantic integration and program verification.
7. Python-facing PyProof library and distribution.

Python requirements influence the mathematics from Phase 00; the Python implementation is not started before the relevant semantics and interfaces are sufficiently specified.

## 4. Phase control

Each phase must define purpose, inputs, required results, prohibited shortcuts, outputs, dependencies, and exit criteria. A phase may be conditionally complete only when every outstanding obligation is explicitly recorded and the next phase does not rely on it as an established result.

## 5. Optional novelty

Novel results are encouraged but are not mandatory phase gates. Correctness, soundness, and correspondence requirements remain mandatory regardless of novelty.

## 6. Work-item records

Significant tasks should use stable TASK-PYP identifiers and link to requirements, documents, decisions, components, PRs, and verification evidence as applicable.

## 7. Acceptance

A phase is accepted only through the criteria in the phase acceptance document and a recorded review decision.
