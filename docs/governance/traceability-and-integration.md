# Traceability and Integration

**Document ID:** GOV-PYP-TRACE-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Traceability across PyProof requirements, mathematics, architecture, code, and evidence  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Maintain traceability so a reviewer can answer why a requirement exists, what design and components satisfy it, who owns the work, and what evidence supports its acceptance.

## 2. Traceability chain

Each significant product capability must be traceable through:

Product goal → requirement (with owner, rationale, priority, status, and verification intent) → mathematical definition/theorem or architecture element → component/interface → task/milestone → PR → proof/test/audit evidence → independent review → phase acceptance → release record.

The requirement owner and rationale are mandatory fields. The Project Maintainer is the initial accountable owner unless a reviewed record reassigns it. Verification intent describes the expected evidence; it does not assert that the evidence exists.

### 2.1 Product goal mapping

The [Functional and Non-Functional Requirements](../software-specification/02-functional-and-non-functional-requirements.md) document contains the authoritative PROD-PYP-to-REQ-PYP mapping. Changes to goals or requirements must update that table and the affected architecture, theorem, implementation, and evidence records.

### 2.2 Mathematical result mapping

Every mandatory theorem must have this chain:

Requirement / research question → exact theorem statement and USDT ID → proof artifact and toolchain → dependencies and assumptions → independent review → phase-gate decision.

The [Proof Register](../research/proof-register.md) is the summary inventory. Broad theorem families must be refined into separately identifiable statements where they have distinct proof dependencies or acceptance conditions.

## 3. Identifier families

See the GFS for the authoritative identifier prefixes. IDs remain stable when document paths change.

## 4. Mathematical traceability

A mathematical definition or theorem should link to its requirement or research question; prior definitions and assumptions; the formal specification section; proof-register entry; proof artifact or proof-checking result when available; implementation component that realizes the rule; and independent audit, if performed.

A theorem's status must not be inferred from the existence of an implementation test.

## 5. Python semantic traceability

A Python construct or behaviour should link to the relevant Python language or implementation semantics; the USDT semantic representation; correspondence or simulation claim; supported-version and scope statement; conformance tests; and proof obligations that depend on the model.

Unmodelled behaviour must be identified as such.

## 6. Requirement-to-evidence record

| Field | Meaning |
|---|---|
| Requirement ID | Stable requirement identifier |
| Product goal | Product goal supported by the requirement |
| Source and rationale | Why the requirement exists and where it originates |
| Owner | Accountable owner |
| Specification | Authoritative requirement location |
| Architecture/component | Design element that satisfies it |
| Theorem / decision | Relevant mathematical obligation or ADR |
| Task/milestone/PR | Research or implementation work |
| Verification | Test, proof, conformance, audit, or review evidence |
| Independent reviewer | Person and recorded scope, or explicit not-yet-available status |
| Status | Draft, approved, implemented, verified, deferred, or retired |
| Assumptions | Conditions on which the claim depends |

### 6.1 Initial capability realization

- REQ-PYP-011 (progressive verification) is designed in Phase 09 and exposed in Phase 13. Acceptance requires sound obligations for the mixed verified/dynamic boundary and tests of the declared feature scope.
- REQ-PYP-012 (incremental verification) is designed in Phase 10 (evidence identity, dependency validity, invalidation) and implemented in Phase 13. Acceptance requires correctness tests for source, assumptions, kernel-version, and dependency changes; cached evidence cannot be reused after a validity condition changes.

Both are SHOULD requirements. They do not block initial mathematical research, but the product must not claim either capability before the linked milestones and evidence exist.

## 7. PR integration

A PR should identify affected IDs and update the authoritative documents. The PR audit inventories changed files and checks for likely missing companion evidence. It is heuristic and does not validate mathematical correctness.

## 8. Change impact assessment

For a material change, determine affected requirements, theorem dependencies, semantic coverage, interfaces, components, tests, proof records, phases, security controls, and release assumptions. Obtain required review before merging.

## 9. Acceptance

A significant capability is traceable when its rationale, owner, authoritative requirement, implementation or research work, and relevant verification evidence can be found without relying on undocumented conversation history.
