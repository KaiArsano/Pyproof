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

Where applicable, a significant product capability should be traceable through:

Product goal → requirement → mathematical definition or architecture element → component/interface → task/issue → pull request → test or proof evidence → phase acceptance → release/operations record.

Not every small change requires a separate record for every step. The links must be sufficient to establish rationale, ownership, impact, and verification.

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
| Source and rationale | Why the requirement exists |
| Owner | Accountable owner |
| Specification | Authoritative requirement location |
| Architecture/component | Design element that satisfies it |
| Task/PR | Implementation or research work |
| Verification | Test, proof, audit, or review evidence |
| Status | Draft, approved, implemented, verified, deferred, or retired |
| Assumptions | Conditions on which the claim depends |
| Related decision | ADR or approved change |

## 7. PR integration

A PR should identify affected IDs and update the authoritative documents. The PR audit inventories changed files and checks for likely missing companion evidence. It is heuristic and does not validate mathematical correctness.

## 8. Change impact assessment

For a material change, determine affected requirements, theorem dependencies, semantic coverage, interfaces, components, tests, proof records, phases, security controls, and release assumptions. Obtain required review before merging.

## 9. Acceptance

A significant capability is traceable when its rationale, owner, authoritative requirement, implementation or research work, and relevant verification evidence can be found without relying on undocumented conversation history.
