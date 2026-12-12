# PyProof Agent Registry

**Document ID:** AGENT-PYP-REGISTRY-001  
**Status:** Draft

## Purpose
These profiles define repeatable AI-agent task roles. They do not assert that separate human teams or autonomous agents currently exist. PyProof remains a single-maintainer project under its current TCS. The repository-root [AGENTS.md](../AGENTS.md) applies to every profile.

## Profiles
| Agent | Profile | Responsibility |
|---|---|---|
| Project Coordinator | [project-coordinator](project-coordinator/AGENTS.md) | Task orchestration, dependencies, handovers |
| Specification Steward | [specification-steward](specification-steward/AGENTS.md) | SDSF-aligned specifications and traceability |
| Literature Researcher | [literature-researcher](literature-researcher/AGENTS.md) | Prior art and research synthesis |
| USDT Theory Researcher | [usdt-theory](usdt-theory/AGENTS.md) | Unified calculus definitions and alternatives |
| Formal Proof Researcher | [formal-proof](formal-proof/AGENTS.md) | Metatheory and proof obligations |
| Python Semantics Researcher | [python-semantics](python-semantics/AGENTS.md) | Python semantics and correspondence |
| Program Verification Researcher | [program-verification](program-verification/AGENTS.md) | Contracts, verification conditions, program logic |
| Kernel Architect | [kernel-architecture](kernel-architecture/AGENTS.md) | Trusted computing base and kernel boundaries |
| Rust Kernel Engineer | [rust-kernel](rust-kernel/AGENTS.md) | Rust implementation after specification gates |
| Mathematical Library Engineer | [mathematical-library](mathematical-library/AGENTS.md) | Kernel-checked foundational library |
| Python Integration Engineer | [python-integration](python-integration/AGENTS.md) | Python frontend, runtime bridge, API |
| Testing and Conformance Engineer | [testing-conformance](testing-conformance/AGENTS.md) | Tests, conformance, regression evidence |
| Security Reviewer | [security-reviewer](security-reviewer/AGENTS.md) | Threat analysis and security review |
| CI and Repository Engineer | [ci-repository](ci-repository/AGENTS.md) | GitHub Actions and repository automation |
| Pull Request Reviewer | [pr-reviewer](pr-reviewer/AGENTS.md) | Change review against scope and evidence |
| Independent Auditor | [independent-auditor](independent-auditor/AGENTS.md) | Independent assessment of claims and evidence |

## Assignment and independence
Assign only profiles relevant to a task. Multiple profiles may contribute, but each needs a bounded deliverable. The coordinator integrates work; it does not replace specialist review. A PR review is not automatically an independent mathematical audit. An auditor must not have authored or materially produced the work audited. One person or tool may perform multiple roles, but conflicts must be disclosed.

Profiles are Draft until reviewed under repository governance. Update this registry when profiles are added, renamed, or retired.
