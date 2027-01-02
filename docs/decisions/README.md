# Decision Records

**Document ID:** GOV-PYP-DEC-INDEX-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Index and process for PyProof architecture, mathematical, technical, and governance decisions  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

This directory stores decisions that materially affect PyProof requirements, USDT rules, proof trust, architecture, interfaces, dependencies, security, and delivery.

## 2. When to create an ADR

Create a decision record when a choice changes the mathematical calculus or logical assumptions; changes the trusted computing base; changes Python semantic coverage; changes an API, proof-object format, or compatibility contract; changes architecture or a major dependency; changes security/privacy or release controls; or resolves a material conflict between specifications.

Minor implementation details may be recorded in the owning issue or PR when they do not affect stable interfaces or approved requirements.

## 3. Lifecycle

The document lifecycle follows the GFS: Draft → In Review → Approved → Superseded or Retired. The separate **Decision disposition** field uses Pending, Accepted, or Rejected. "Proposed" may describe an option in prose but is not a lifecycle status or decision disposition.

An ADR records a decision; it does not replace the detailed specification that governs the resulting behavior. A Draft ADR with Pending disposition is a proposal, not an approved decision.

## 4. Current decisions and proposals

- [ADR-PYP-001 — Kernel assurance target](ADR-PYP-001-kernel-assurance.md)
- [ADR-PYP-002 — Gradual typing policy](ADR-PYP-002-graduality-policy.md) — In Review; decision disposition Pending.
- [ADR-PYP-003 — Proposed universe hierarchy](ADR-PYP-003-universe-hierarchy.md) — In Review; decision disposition Pending.
- [ADR-PYP-004 — Base logical foundation](ADR-PYP-004-logical-foundation.md) — Approved by the Project Maintainer on 2026-12-29.
- [ADR-PYP-005 — Dynamic compatibility](ADR-PYP-005-dynamic-compatibility.md) — In Review; decision disposition Pending.

## 5. Template

Use [ADR Template](ADR-template.md).
