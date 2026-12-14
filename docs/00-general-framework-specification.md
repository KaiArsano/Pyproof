# General Framework Specification (GFS)

**Document ID:** GFS-PYP-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** Specification governance for the PyProof product and project  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

This document tailors the General Framework Specification rules from the Software Development Specification Framework (SDSF) in the separate [Spec repository](https://github.com/uzairjaved-prog/Spec). It governs how PyProof creates, organizes, interprets, reviews, approves, maintains, and changes its specifications and controlled records.

This GFS does not define PyProof product behaviour. Those requirements belong to the Software Specification (SS). Organizational responsibilities belong to the Team Coordination Specification (TCS).

## 2. Scope

The GFS establishes project terminology, specification relationships, document metadata, normative language, identifiers, ownership, approval, traceability, change control, tailoring, and conflict handling.

The authoritative framework source is [uzairjaved-prog/Spec](https://github.com/uzairjaved-prog/Spec). This document is the PyProof-specific tailoring record. If the framework evolves, the project must assess the impact and record any adopted changes rather than silently assuming that the external repository changed this baseline.

## 3. Three-layer framework

### 3.1 General Framework Specification

The GFS defines project-wide documentation and governance rules.

### 3.2 Software Specification

The SS defines PyProof: product purpose, requirements, user-facing behaviour, architecture, technologies, interfaces, security, verification, deployment, exception handling, execution, decisions, and source structure. Its catalogue is [docs/software-specification/README.md](software-specification/README.md).

### 3.3 Team Coordination Specification

The TCS defines roles, responsibilities, decision authority, work management, communication, dependencies, unexpected work, quality acceptance, audit, and organizational evolution. Its tailored baseline is [docs/team-coordination-specification/README.md](team-coordination-specification/README.md).

The three layers must link to one another without duplicating authoritative statements in conflicting forms.

## 4. Normative language

- **MUST / MUST NOT:** mandatory within the stated scope unless an approved exception is recorded.
- **SHOULD / SHOULD NOT:** recommended; a material deviation should have a documented rationale.
- **MAY:** optional.
- **OWNER:** person or role accountable for maintaining an item or outcome.
- **CONTRIBUTOR:** person or role supplying work or input.
- **REVIEWER:** person or role examining a change or deliverable.
- **APPROVER:** authority accepting a defined decision or baseline.
- **INDEPENDENT VERIFIER:** reviewer who evaluates evidence independently of the claim's author or producing implementation.

Normative words apply only within their stated document scope. They do not create external legal or regulatory obligations.

## 5. Foundational principles

### 5.1 One source of truth

Every approved requirement, specification baseline, interface contract, decision, ownership assignment, and verification record must have one identifiable authoritative location. Other documents should link to it.

### 5.2 Separation of concerns

Product requirements belong in the SS. Organizational responsibilities belong in the TCS. Documentation governance belongs in the GFS. Cross-cutting relationships must be linked.

### 5.3 Traceability

Significant goals and requirements should be traceable to architecture, software components, tasks, PRs, tests or proof evidence, and releases as applicable. See [Traceability and Integration](governance/traceability-and-integration.md).

### 5.4 Stable software boundaries

Source structure must follow stable product and technical responsibilities, not temporary worker or team names. Team ownership is recorded separately.

### 5.5 Accountable ownership

Every significant document, requirement, decision, deliverable, component, and verification result must have an owner. A contributor is not automatically the approver or independent verifier.

### 5.6 Controlled autonomy

Contributors may work within assigned scope. Changes to shared mathematical rules, core interfaces, kernel trust boundaries, security controls, or approved requirements require the applicable review and change procedure.

### 5.7 Proportional governance

Controls must reflect the project's high mathematical assurance requirements while avoiding empty paperwork. A single maintainer may hold multiple roles, but authoring, approval, and independent verification remain conceptually distinct.

## 6. Specification quality

A controlled specification SHOULD state purpose, scope, owner, status, assumptions, open questions, dependencies, verification criteria, exclusions, and change history.

A specification MUST distinguish approved requirements; proposals and design alternatives; assumptions; conjectures; established mathematical results; executable test evidence; and independent audit conclusions.

An unresolved assumption MUST NOT be presented as an approved requirement or proven theorem.

## 7. Document metadata and lifecycle

Controlled specifications SHOULD include title, stable document ID, version, status, owner, contributors, approver, scope, created date, updated date, and related documents.

Allowed statuses:

- Draft
- In Review
- Approved
- Superseded
- Retired

Draft is not an approved baseline. In Review is awaiting decision. Approved applies only to the stated scope and version. Superseded identifies a replacement. Retired means no longer maintained or used.

A document's existence or a passing documentation workflow does not establish that it is complete, correct, or approved.

ADR metadata MUST use one of the GFS lifecycle statuses above. The decision disposition is a separate field with the values Pending, Accepted, or Rejected; a disposition of Accepted is not a document lifecycle status. Proposed is a decision disposition, not a GFS document status.

## 8. Stable identifiers

Use stable identifiers that do not encode mutable file paths or team names. Initial prefixes:

| Prefix | Use |
|---|---|
| PROD-PYP | Product goals |
| REQ-PYP | Product requirements |
| GFS-PYP / SS-PYP / TCS-PYP / GOV-PYP | Framework, software, team-coordination, and governance documents |
| PLAN-PYP | Research plans and phase plans |
| DOC-PYP | Documentation indexes and controlled glossaries |
| AGENT-PYP | Agent instructions and profiles |
| REG-PYP | Research and evidence registers |
| USDT | Mathematical definitions, rules, and theorems |
| PYSEM | Python semantic requirements and rules |
| PVER | Program-verification obligations |
| KERN | Kernel and implementation-assurance obligations |
| ARCH-PYP | Architecture elements and decisions |
| MOD-PYP | Software components |
| API-PYP | Public or internal interfaces |
| SEC-PYP | Security requirements |
| TEST-PYP | Tests and verification evidence |
| TASK-PYP / MILESTONE-PYP | Work items and milestone records |
| OPEN-PYP | Tracked open research questions |
| DEC-PYP | Architecture and governance decisions |
| RISK-PYP | Risks |
| NOV-PYP | Optional novelty candidates |

Identifiers remain stable when wording or file paths change. Retired IDs must not be silently reused.

## 9. Ownership and approval

The current accountable owner is the Project Maintainer. The same person may temporarily hold product, architecture, research coordination, and release responsibilities.

Independent verification must be recorded separately. Self-review or automated testing is not independent verification.

When additional contributors or teams are introduced, the TCS must identify their purpose, authority, interfaces, and deliverable ownership.

## 10. Review and change control

A material change to an Approved specification SHOULD record the proposed change, rationale, affected requirements and components, compatibility impact, risks, reviewers, approver, implementation approach, verification evidence, and effective version.

Changes to draft specifications can evolve through PR review, but material assumptions and unresolved design choices must remain visible.

## 11. Tailoring

PyProof tailors SDSF proportionately:

- The thirteen SS specification areas remain separately identifiable because the project has substantial mathematical, semantic, security, and verification complexity.
- The twenty-three TCS coordination areas are combined into one controlled TCS baseline while the project has one maintainer. Their responsibilities are not omitted.
- Detailed team charters are deferred until actual teams or stable workstreams exist.
- Source-code directories are deferred until the mathematical and architecture specifications justify them.
- Optional novelty research is recorded separately and is not a prerequisite for correctness or phase acceptance.

The rationale and review triggers are recorded in [Adoption and Tailoring](governance/adoption-and-tailoring-guide.md).

## 12. Conflict handling

If specifications conflict, identify the exact statements, statuses, owners, affected requirements, and consequences. Record a decision, update affected documents, and preserve the previous approved baseline where needed. Do not silently ignore a conflict.

## 13. Minimum adoption and compliance

PyProof must maintain product scope, requirements, architecture, technical and security constraints, a verification strategy, ownership, change handling, and traceability.

PR automation checks repository conventions and evidence presence. It does not decide mathematical truth or replace specialist review.

## 14. Related documents

- [Software Specification catalogue](software-specification/README.md)
- [Team Coordination Specification](team-coordination-specification/README.md)
- [Traceability and Integration](governance/traceability-and-integration.md)
- [Adoption and Tailoring](governance/adoption-and-tailoring-guide.md)
- [Mathematical Work Plan](plans/mathematical-work-plan.md)
