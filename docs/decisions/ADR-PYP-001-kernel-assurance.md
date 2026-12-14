# ADR-PYP-001: Initial Rust Kernel Implementation Assurance

| Field | Value |
|---|---|
| Document ID | DEC-PYP-ADR-001 |
| Version | 0.2.0 |
| Status | Approved |
| Decision disposition | Accepted |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Date | 2026-12-14 |
| Related requirements | REQ-PYP-002, REQ-PYP-003, REQ-PYP-013, REQ-PYP-014, REQ-PYP-016 |
| Related specifications | ../software-specification/04-architecture-and-system-design-specification.md; ../software-specification/08-testing-and-verification-specification.md; ../plans/mathematical-work-plan.md |

## 1. Context

PyProof requires a project-owned Rust kernel to validate USDT proof objects. Abstract-calculus soundness and executable-checker correctness are separate claims. A proof of the former does not prove that Rust code implements the rules correctly.

The project must state whether the Rust checker itself is required to have a formal implementation-correctness proof or is an explicitly trusted implementation component supported by other assurance evidence.

## 2. Decision drivers

- Preserve a small project-owned Rust proof checker as the product proof authority.
- Avoid implying that unit tests or abstract-calculus proofs establish Rust implementation correctness.
- Make the TCB, implementation assumptions, and product claims auditable.
- Keep the required assurance level achievable and proportionate to the current research stage.
- Permit a future stronger implementation proof without making an uncompleted proof an implicit present claim.

## 3. Options considered

### Option A — Formally verified Rust implementation required for initial acceptance

The executable checker must have a formal proof that it implements the specified calculus. This offers a stronger assurance claim but requires a separate formal model of the implementation, a proof method/toolchain, and maintenance of the refinement relation as code evolves.

### Option B — Explicit trusted Rust component with independent assurance evidence

The Rust checker is declared part of the TCB. Its assurance consists of a precise specification, small scope, dependency/unsafe-code inventory, independent source audit, conformance tests against the reference model, adversarial and regression testing, and documented residual risks. The project does not claim the Rust source is formally verified.

### Option C — Staged assurance

Use Option B as the initial release gate while tracking a formal implementation-correctness proof as a future strengthening objective. If a future proof is completed, update the TCB statement and claims through a reviewed ADR revision.

## 4. Accepted decision

**The Project Maintainer approves Option C — staged assurance.** The Rust checker is an explicitly trusted TCB component for the initial implementation and must satisfy the independent assurance evidence listed in the Verification Protocol. Formal verification of the Rust implementation is a future strengthening objective, not a requirement silently presumed satisfied.

The Rust kernel remains the only product proof validator. External proof assistants may check abstract metatheory but do not replace it.

## 5. Rationale

This decision separates the mathematical theorem about USDT from the engineering claim that the Rust executable follows its specification. It creates a concrete, reviewable implementation gate without overstating what tests establish. It also keeps the future possibility of formally verifying the Rust implementation open.

## 6. Consequences

- Phase 10 must enumerate the TCB, reference specification, failure behavior, resource policy, and conformance obligations.
- Phase 11 must provide independent source/unsafe-code review, conformance evidence, negative/adversarial tests, and residual-risk documentation.
- Product and release documentation must describe the Rust checker as a trusted component supported by the recorded assurance evidence, not as formally verified.
- A future formal implementation proof may strengthen the claim but must be recorded separately through a reviewed ADR revision.
- The accepted target does not waive mathematical soundness, kernel conformance, independent review, or phase-acceptance criteria.

## 7. Verification and review

This ADR records the maintainer's architecture/assurance decision; it does not certify an implementation that has not yet been built or audited.

An eligible independent reviewer must examine the adequacy of the assurance package and the eventual Rust implementation before the relevant implementation-assurance and phase-acceptance gates can pass. The reviewer must be independent of the implementation work; AI agents do not count as independent reviewers by default.

Approval of this ADR does not itself constitute an audit of a future Rust implementation, a proof of the Rust code, or acceptance of Phase 10 or Phase 11.

## 8. Related records

- [Verification Protocol](../research/verification-protocol.md)
- [Risk Register](../research/risk-register.md)
- [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md)
- [Proof Register](../research/proof-register.md)
