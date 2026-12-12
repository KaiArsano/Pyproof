# PyProof Phase Acceptance Criteria

**Document ID:** PLAN-PYP-ACCEPT-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Approver:** Project Maintainer  
**Scope:** Entry, exit, evidence, and approval criteria for the PyProof mathematical and engineering phases  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

This document makes phase completion auditable. A phase is not complete because its planned files exist. Its required results, evidence, dependencies, and open obligations must be reviewed.

## 2. Common acceptance rules

Every phase must provide:

1. A phase report identifying scope and changes.
2. The authoritative specification documents.
3. Stable requirement and result IDs.
4. Evidence appropriate to the claim.
5. A list of assumptions, axioms, open questions, and exclusions.
6. A dependency and impact assessment.
7. A review decision: Accepted, Conditionally Accepted, or Rejected.

A conditional acceptance must list obligations, owners, and restrictions on downstream use. It cannot be used to imply an unproven result.

## 3. Phase criteria

| Phase | Entry condition | Required exit evidence | Must not be accepted on |
|---|---|---|---|
| 00 Requirements and prior art | Project direction recorded | Requirements, glossary, prior-art review, risks, open questions, coverage goals | Unreferenced novelty claims or undocumented assumptions |
| 01 Syntax and judgments | Phase 00 reviewed | Complete grammar, unified judgments, binding and context rules | Separate incompatible STT/DTT/dynamic systems |
| 02 DTT foundation | Phase 01 stable | Π, Σ, identity, universes, inductives, formation and computation rules | Informal examples alone |
| 03 STT integration | Phases 01–02 stable | Selected STT fragment, embedding, preservation and logical policy | Encoding functions/products alone without higher-order/logical treatment |
| 04 Dynamic theory | Core syntax and dependent rules available | Dynamic values, runtime type evidence, refinement, compatibility and safety obligations | Treating dynamic typing as Any or an external escape hatch |
| 05 Computation/state/effects | Initial dynamic rules available | Operational semantics for state, identity, effects, failures and selected runtime constructs | Pure-function-only model presented as general Python semantics |
| 06 Conversion/normalization | Core type and computation rules available | Conversion specification, algorithm, termination/decidability boundary | Unstated conversion assumptions or timeout-as-success |
| 07 Metatheory | Phases 01–06 sufficiently stable | Proofs of required soundness, preservation, progress, consistency, admissibility, and normalization claims | Tests or proof sketches alone |
| 08 Python correspondence | USDT operational model defined | Python coverage catalogue, source translation, correspondence proof(s), assumptions, conformance plan | Type-checking a translation without proving its semantic relevance |
| 09 Program logic | Python semantic model available | Contract, verification-condition, loop/state rules and soundness result | Bounded testing as universal proof |
| 10 Kernel specification | Calculus and proof rules approved | TCB and proof-object spec, failure/resource policy, conformance design | Implementation-first rules or hidden trusted oracles |
| 11 Rust implementation | Phase 10 approved; relevant math accepted | Rust conformance evidence, negative tests, differential validation, safety review, audit | Unit tests alone or claims of formal verification without proof |
| 12 USDT use/library | Kernel validation adequate for intended claims | Checked foundational theorems, examples, dependency and axiom audit | Unchecked library assertions |
| 13 Python library | Relevant semantics, logic, and kernel interfaces validated | Python integration tests, correspondence evidence, API docs, transparent result semantics, package acceptance | Passing examples without semantic guarantees |

## 4. Evidence classes

Evidence must identify whether it is a mathematical proof, kernel-checked proof object, executable test, semantic conformance result, differential or property-based test, independent audit, assumption or external contract, or proposal/research note.

These classes are not interchangeable.

## 5. Independent review

The author of a mathematical result must not describe their own review as independent verification. An independent verifier must state what was reviewed, what was not reviewed, assumptions, tools, and outcome.

## 6. Phase reopening

A phase must be reopened when a material change invalidates its rules, dependencies, proof assumptions, semantic coverage, or evidence. Downstream documents must be updated and any affected acceptance decision reconsidered.

## 7. Optional novelty

Novelty is not an exit requirement. The absence of a novel theorem must not block acceptance when all mandatory requirements are satisfied. Optional novelty claims are reviewed separately.
