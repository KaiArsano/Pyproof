# Decision and Change Management Specification

**Document ID:** SS-PYP-12  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Affected research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** Product, mathematical, architectural, interface, and governance decisions  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Control decisions and changes that affect PyProof requirements, USDT rules, proof trust, Python semantics, interfaces, architecture, technical dependencies, security, or delivery.

## 2. Decision records

Material decisions should use the [ADR template](../decisions/ADR-template.md) and include context, options, decision, rationale, consequences, affected requirements, evidence, and status.

## 3. Change classification

- Mathematical rule or metatheory change.
- Python semantic model or coverage change.
- Kernel trust-boundary change.
- Public API or proof-object format change.
- Architecture or dependency change.
- Security, privacy, or build pipeline change.
- Research plan or phase acceptance change.
- Documentation-only correction.

## 4. Impact assessment

A change must identify affected requirements, formal definitions, theorem dependencies, semantic coverage, source components, interfaces, tests, proof-register entries, library declarations, owners, and release implications as relevant.

A change to an approved mathematical rule requires re-evaluation of dependent theorems and implementation correspondence.

## 5. Approval and history

Draft specifications may be revised through PR review. Approved baselines require an explicit decision and version update. Superseded records remain available for traceability.

## 6. Emergency changes

Urgent security or integrity fixes may use an expedited PR process, but the project must record the reason, scope, verification, and retrospective review.

## 7. Acceptance

A material change is accepted when its rationale, impact, approval, implementation, and verification are recorded.
