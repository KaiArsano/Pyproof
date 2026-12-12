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

## 4. Adoption sequence

1. Establish GFS tailoring and product context.
2. Approve product goals and requirements.
3. Specify architecture, technical constraints, data/interfaces, and security.
4. Define testing, verification, and exception behaviour.
5. Establish phase plan, proof register, and decision process.
6. Validate the mathematical foundation.
7. Implement and validate the kernel.
8. Use USDT and build its foundational library.
9. Implement the Python semantic and verification integration.
10. Build, test, and release the Python library.

The sequence may iterate. A later discovery may require revisiting earlier specifications.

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
