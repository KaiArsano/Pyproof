# Team Coordination Specification (TCS)

**Document ID:** TCS-PYP-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Current and future research and engineering contributors  
**Approver:** Project Maintainer  
**Scope:** Organization, responsibility, authority, work coordination, and continuity for PyProof  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose and boundary

The TCS defines who builds and maintains PyProof, how responsibilities and authority are allocated, how work is coordinated, and how the project responds to unexpected work.

The Software Specification defines the product and its technical requirements. The GFS defines common specification governance. This TCS does not redefine product requirements or mathematical rules.

## 2. Current organizational context

PyProof currently operates as a single-maintainer research project. One person may hold multiple responsibilities, but accountability, review, approval, and independent verification remain distinct concepts.

No unformed teams, reporting lines, or staffing commitments are implied by this document. Additional contributors or teams will be added through a reviewed TCS change and appropriate charters.

## 3. Roles and authority

| Role | Current arrangement | Authority and boundary |
|---|---|---|
| Project Maintainer | One current accountable maintainer | Project scope, repository governance, and baseline approval |
| Product/Research Owner | Held by Project Maintainer | Maintains product goals, research priorities, and phase plan |
| Theory Owner | Held by Project Maintainer pending contributors | Coordinates formal calculus and theorem records |
| Kernel/Architecture Owner | Held by Project Maintainer pending contributors | Maintains architecture and TCB decisions |
| Python Semantics Owner | Held by Project Maintainer pending contributors | Coordinates Python semantic coverage |
| Contributor | Added when work is assigned or accepted | Works within issue/PR scope and approved contracts |
| Reviewer | Assigned according to change risk and availability | Examines a defined change; review scope must be recorded |
| Independent Verifier | Must be independent of the claim's author or producing implementation | Assesses the stated evidence and scope; must not be inferred from automated CI |

A role label does not imply a separate team or additional person.

## 4. Baseline coordination areas

The TCS retains all twenty-three SDSF coordination areas, grouped below for a proportionate single-maintainer project. They may be split into subordinate specifications when ownership, risk, or scale makes that useful.

### Part I — Organizational Structure

1. Organizational architecture: current structure is a single-maintainer project; future workstreams require explicit scope and ownership.
2. Team formation: teams are created only when real contributors and stable responsibilities exist.
3. Team charters: each future team must have a charter covering purpose, boundaries, responsibilities, authority, owned components, dependencies, reviews, communication, and continuity.

### Part II — Responsibilities and Accountability

4. Responsibility allocation: every significant requirement, component, document, task, and deliverable has an accountable owner.
5. Role and authority: approval, review, implementation, and independent verification are distinct responsibilities even when temporarily held by one person.
6. Deliverable ownership: every accepted deliverable has acceptance criteria and a maintenance owner.

### Part III — Work Management

7. Task management: significant work is tracked with stable TASK-PYP identifiers or linked GitHub issues.
8. Work planning and scheduling: the phase plan and acceptance criteria govern sequencing; dates are not represented as commitments unless explicitly approved.
9. Workload and resources: work allocation must account for dependency and specialist review needs; no assumed worker capacity is treated as fact.

### Part IV — Coordination and Communication

10. Inter-workstream coordination: shared mathematical rules, core interfaces, and TCB changes require coordinated review.
11. Communication: repository issues, PRs, controlled documents, and decision records are authoritative persistent channels.
12. Meetings and reviews: reviews are held when they produce a defined decision or evidence record; unnecessary ceremony is not required.

### Part V — Decision Making and Change Management

13. Decision making: material decisions use an ADR or an explicit decision section in the owning specification.
14. Change management: changes are assessed for effects on requirements, mathematics, architecture, interfaces, tests, and proofs.
15. Conflict resolution: conflicting specifications or technical proposals are recorded and resolved by the designated authority; no silent override is permitted.

### Part VI — Unexpected Work and Exceptional Situations

16. Unexpected work: newly discovered mathematical gaps, semantic limitations, vulnerabilities, bugs, or dependency problems are recorded, assessed, assigned, and verified.
17. Incident and escalation: security or integrity incidents use the Security Policy and are escalated to the Project Maintainer.
18. Blockers and dependency failure: affected work is recorded; alternative work may proceed only where it does not invalidate a dependent result.
19. Unavailability and continuity: critical records, decisions, build instructions, and evidence must remain in the repository so work can be transferred.

### Part VII — Quality, Compliance and Governance

20. Development process compliance: contributors follow GFS, applicable SS documents, and PR controls; deviations require a recorded rationale.
21. Cross-workstream quality and acceptance: shared deliverables are accepted against published contracts and acceptance criteria.
22. Audit and accountability: decisions, approvals, verification evidence, findings, and corrective actions are retained with appropriate privacy safeguards.

### Part VIII — Project Evolution

23. Project scaling and organizational evolution: when stable teams or specialist roles appear, the TCS, charters, ownership map, and decision authority are revised.

## 5. Work intake and unexpected work

Unexpected work follows this sequence: record the issue and evidence; identify affected requirements and components; assess urgency and risk; assign an accountable owner; identify dependencies; select a response; update plans and specifications; verify the resolution; and close the record with evidence.

High-risk kernel, proof-soundness, or semantic-correspondence findings take precedence over feature expansion.

## 6. Review and acceptance

PRs are the normal change-integration mechanism. Automated checks report change inventory and evidence gaps. The maintainer reviews the diff and required evidence. Independent verification is requested or commissioned for claims whose assurance requires it.

## 7. Independent-review route and availability

PyProof currently has no named external independent verifier recorded in this repository. The Project Maintainer must seek a qualified reviewer for foundational mathematical results, kernel implementation assurance, and Python semantic correspondence before the relevant acceptance gate.

The reviewer is selected for the specific scope and competence required; no agent profile, automated workflow, or second AI output is presumed independent. The review record must identify the reviewer, relevant competence, exact commit and claim, evidence inspected, reproduction performed, assumptions, limitations, and verdict.

If a reviewer cannot be obtained, work may continue as research. A conditionally accepted result must explicitly state that the independent-review obligation is open and restrict downstream use. A phase requiring an independent review must remain unaccepted until the required review is complete.

## 8. Ownership map

The current code/document ownership map is maintained in [ownership-map.md](ownership-map.md). It must be updated when stable components or teams are introduced.

## 9. Tailoring and review triggers

This single TCS combines the twenty-three coordination areas because the project currently has one maintainer. Separate charters and sub-specifications will be added when multiple teams, specialist authorities, external contributors, or operational responsibilities make them necessary. The tailoring is reviewed when project staffing, risk, or integration complexity materially changes.

## 10. Related documents

- [GFS](../00-general-framework-specification.md)
- [Software Specification](../software-specification/README.md)
- [Traceability and Integration](../governance/traceability-and-integration.md)
- [Adoption and Tailoring](../governance/adoption-and-tailoring-guide.md)
- [Contributing](../../CONTRIBUTING.md)
