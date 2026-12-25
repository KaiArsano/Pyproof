# ADR-PYP-002: Gradual Typing Policy

| Field | Value |
|---|---|
| Document ID | DEC-PYP-ADR-002 |
| Version | 0.1.0 |
| Status | In Review |
| Decision disposition | Pending |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Date | 2026-12-25 |
| Related requirements | REQ-PYP-001, REQ-PYP-004 |
| Related specifications | [Mathematical Work Plan](../plans/mathematical-work-plan.md); [Phase 00 Requirements and Scope](../research/phase-00-requirements-and-scope.md); [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md) |

## 1. Context

PyProof's objective is a single USDT calculus that integrates meaningful simple-type-theory capabilities, dependent-type-theory capabilities, and first-class dynamic values and runtime type information. The requirement for dynamic typing does not logically imply gradual typing.

Gradual typing introduces additional concepts and obligations, potentially including a precision relation, gradual consistency, cast semantics, blame/failure behavior, and static/dynamic gradual guarantees. In a dependent setting these choices interact with type-level computation, dependent products, universe formation, normalization, decidability, and the logical soundness boundary. The current Phase 00 literature review records GCIC, GRIP, GDTL, and the dependent blame calculus λdB as relevant but non-transferable comparisons.

This ADR is a research recommendation for maintainer review. It does not introduce inference rules or approve a gradual calculus.

## 2. Decision drivers

- Preserve first-class dynamic typing as a mandatory requirement.
- Do not conflate dynamic values/runtime checks with a precision-based gradual type discipline.
- Avoid assuming simultaneous satisfaction of graduality, normalization, and full dependent-product universe closure without an exact theorem and matching design.
- Keep the mandatory core's metatheoretic goals and proof obligations explicit.
- Preserve room for a later gradual extension if a precise design can justify its guarantees.
- Avoid foreclosing a research direction before the relevant calculus and universe choices exist.

## 3. Options considered

### A. Make gradual typing mandatory in the base calculus

This would require precision, consistency, cast/blame, and gradual-guarantee machinery to be part of the mandatory design from the outset. It risks importing unresolved metatheoretic obligations before the STT/DTT/dynamic core is defined. The GCIC no-go result is a warning about one studied CIC setting; it is not by itself a universal impossibility theorem for all candidate USDT designs.

### B. Treat gradual typing as a possible optional extension — recommended

Keep first-class dynamic values and runtime type information in the mandatory core. Do not require gradual precision/casts or static/dynamic gradual guarantees in the base calculus. Permit a later optional gradual extension only after its syntax, semantics, universe interactions, normalization/decidability boundary, and blame/failure behavior are stated and the claimed properties are proved.

### C. Permanently prohibit gradual typing

This avoids the extra graduality proof obligations but prematurely rules out a potentially useful extension. The current literature does not justify a blanket prohibition.

## 4. Decision

**Recommended disposition: Option B — optional extension, not a mandatory base-calculus feature.**

**Approval state: Pending.** The Project Maintainer must record Accepted or Rejected, with rationale and date, before this recommendation becomes an approved project decision. Until then, no gradual precision relation, gradual consistency relation, cast system, or gradual guarantee is assumed by the mandatory USDT core.

## 5. Rationale

The GCIC paper establishes a no-go trade-off in its studied gradualization of CIC among graduality, normalization, and universe closure under dependent products. It parameterizes compromises rather than claiming one design has every property. GRIP shows that a carefully controlled class of terms can recover graduality alongside normalization and conservativity with respect to CIC; that result depends on its own syntax, internal precision, universe treatment, and restrictions. GDTL separates approximate but total compile-time normalization from exact runtime execution that may fail or diverge. λdB provides a dependent blame calculus with dynamic values and a blame-safety account, but its results are specific to that language.

Together, these works support careful comparison and an optional-extension policy. They do not prove the proposed USDT calculus, settle the final universe hierarchy, or show that all gradual guarantees are achievable for PyProof.

## 6. Consequences

### Positive

- First-class dynamic typing remains a non-optional project requirement.
- The base-calculus work can define dynamic values, runtime descriptors, inspection, evidence, and failure rules without prematurely committing to gradual precision semantics.
- Later research can evaluate a gradual extension against explicit theorem and universe constraints.

### Negative or uncertain

- A future user-facing gradual typing experience would require additional design and proof work and may remain unsupported.
- Phase 04 must distinguish dynamic consistency/refinement from gradual consistency/precision if an extension is pursued.
- The exact effect of graduality on type-checking decidability, normalization, and universe closure remains language-specific and unresolved until formally specified.

## 7. Verification and review

The literature comparison is documented in [Phase 00 — Prior-Art and Literature Review](../research/phase-00-prior-art-review.md). It is a scoping review, not an exhaustive survey or novelty proof. The GCIC, GRIP, GDTL, and λdB results must not be imported as USDT theorems.

The authoring agent materially prepared this proposal and cannot independently verify it. The Project Maintainer is the approver and must review the options and consequences. Current Phase 00 acceptance criteria do not impose a separate external independent-verifier requirement for this requirements/research decision; later foundational theorem, kernel, and Python-correspondence gates retain their own independent-review rules.

## 8. Related records

- [Open question OPEN-PYP-001](../research/open-questions.md)
- [Phase 00 requirements and scope](../research/phase-00-requirements-and-scope.md)
- [Phase 00 completion report](../research/phase-00-report.md)
- [Prior-art scope index](../research/prior-art.md)

## 9. Change history

| Version | Date | Change | Approval |
|---|---|---|---|
| 0.1.0 | 2026-12-25 | Initial research recommendation: optional extension, pending maintainer decision | Pending |
