# USDT Mathematical Foundations

| Field | Value |
|---|---|
| Document ID | DOC-PYP-MATH-INDEX-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Mathematical specification and evidence index for USDT |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |

This directory contains detailed mathematical results and phase reports for USDT. The repository's [Mathematical Work Plan](../plans/mathematical-work-plan.md), [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md), [Proof Register](../research/proof-register.md), and [Verification Protocol](../research/verification-protocol.md) remain authoritative for project sequencing and evidence status.

## Stage I — Requirements and formal mathematics

| Phase | Specification / report | Principal result |
|---|---|---|
| 00 | [Research framing and baseline](phase-00/phase-report.md) | Requirements, explicit scope, design proposals, pilot audit and prior-art findings |
| 01 | [Unified syntax and judgments](phase-01/unified-calculus.md) | One proposed syntax and judgment family for static, dependent, logical and dynamic constructs |
| 02 | [Dependent type foundation](phase-02/dependent-core.md) | Universe policy proposal, Π/Σ/identity rules, inductive fragment and proof obligations |
| 03 | [STT/HOL integration](phase-03/stt-integration.md) | Exact source fragment, target interpretation, logical assumptions and proof boundary |

## Validation evidence

- [Stage I validation report](stage1-validation-report.md): CPython 3.15.3 pilot, Lean 4.37.0 build, axiom report, documentation validation and PR audit.

## Formalization evidence

The [Lean research formalization](../../formalization/lean/README.md) is a mechanization aid for the abstract theory. It is not the PyProof product kernel and does not, by itself, establish that the proposed USDT rules have been accepted or proved.

A proposal is not an approved decision. A Lean file that compiles is checked only within its stated model and assumptions. Tests do not establish universal mathematical theorems. Foundational phases remain subject to independent verification and maintainer acceptance.
