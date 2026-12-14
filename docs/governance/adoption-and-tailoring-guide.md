# Adoption and Tailoring Guide

**Document ID:** GOV-PYP-TAILOR-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Tailoring SDSF to PyProof's current size, risk, and research stage  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Apply the Software Development Specification Framework proportionately without reducing required mathematical, security, or verification assurance.

## 2. Project context

PyProof is currently a single-maintainer, high-complexity research and software project. It includes a unified type-theory research programme, a custom proof kernel, a Python semantic model, and a future Python package.

The mathematical and trust-boundary risks justify separate product specification areas and explicit proof/evidence registers. A multi-team organization does not yet exist.

## 3. Tailoring decisions

| Area | Decision | Rationale | Replacement location / review trigger |
|---|---|---|---|
| GFS | One project-specific GFS | Common governance needs one source of truth | docs/00-general-framework-specification.md |
| Thirteen SS areas | Kept separately identifiable | Product, research, security, verification, and operations change independently | docs/software-specification/; review as scope grows |
| Twenty-three TCS areas | Combined into one TCS with all areas retained | One current maintainer; avoid fictitious teams and empty charters | docs/team-coordination-specification/README.md |
| Team charters | Deferred until real teams exist | No team structure should be invented | Create when stable teams/workstreams form |
| Source-code tree | Deferred | Mathematical and architecture boundaries are not yet settled | SS-13 and later ADR |
| Novelty work | Optional, tracked separately | Correctness is mandatory; novelty is not | docs/research/novelty-register.md |

## 4. Authoritative adoption sequence

1. Establish product context, GFS tailoring, requirements, research questions, risks, and initial Python semantic scope (Phase 00).
2. Specify and review unified syntax, dependent rules, the exact STT/HOL boundary, dynamic rules, state/effects, conversion, and integrated metatheory (Phases 01–07).
3. Specify Python semantic correspondence for the declared versioned subset, then program logic and verification-condition soundness (Phases 08–09).
4. Approve the kernel specification, TCB, proof-object format, and implementation-assurance decision (Phase 10).
5. Implement and independently assess the Rust checker against its formal specification and conformance suite (Phase 11).
6. Use USDT and build the kernel-checked foundational mathematical library (Phase 12).
7. Implement the Python frontend, progressive verification/incremental evidence features where accepted, and package/release integration (Phase 13).

High-level logical architecture, security constraints, and technical risks may be recorded during Phase 00. Stable module boundaries and implementation contracts must not be frozen ahead of the mathematical and TCB specifications. The sequence may iterate, but each phase's accepted-entry prerequisites in the [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md) are authoritative.

## 5. Document lifecycle

Draft: being prepared and not a binding baseline.  
In Review: awaiting feedback or approval.  
Approved: accepted for its stated scope and version.  
Superseded: replaced by a newer approved version.  
Retired: no longer maintained or used.

## 6. Review triggers

Review affected specifications when product scope, mathematical rules, universes, dynamic semantics, Python coverage, architecture, TCB, interfaces, dependency choices, security risks, project roles, release scope, or acceptance criteria change.

## 7. Tailoring record

This guide is the authoritative initial tailoring record. Any additional tailoring must identify the area, change, rationale, replacement location, risks, owner, approver, and review trigger.
