# PyProof

PyProof is a research project to build a Python verification system on an original mathematical foundation: **USDT (Unified Simple-Dependent-Dynamic Type Theory)**.

USDT is intended to integrate simple type theory (STT), dependent type theory (DTT), and dynamic typing within one coherent calculus and one trusted proof kernel. Python is the first major programming-language integration target; ordinary Python compatibility and faithful treatment of dynamic behaviour are foundational requirements.

## Project status

**Status:** Research and specification bootstrap  
**Implementation status:** Not started  
**Foundational theory:** Under specification

No mathematical soundness, Python-semantic coverage, or implementation-correctness claim is made by this repository bootstrap.

## Start here

- [Contributing guide](CONTRIBUTING.md)
- [Support and project questions](SUPPORT.md)
- [Security policy](SECURITY.md)
- [Governance](GOVERNANCE.md)
- [Agent instructions](AGENTS.md) and [agent registry](agents/README.md)
- [Changelog](CHANGELOG.md)

## Specification framework

Project documentation follows the Software Development Specification Framework (SDSF) maintained in [uzairjaved-prog/Spec](https://github.com/uzairjaved-prog/Spec), tailored for PyProof:

- [General Framework Specification](docs/00-general-framework-specification.md)
- [Software Specification catalogue](docs/software-specification/README.md)
- [Team Coordination Specification](docs/team-coordination-specification/README.md)
- [Mathematical Work Plan](docs/plans/mathematical-work-plan.md)
- [Phase Acceptance Criteria](docs/plans/phase-acceptance-criteria.md)
- [Stage I Phase 00 TODO](docs/plans/phase-00-todo.md)
- [Phase 00 Requirements and Python Scope](docs/research/phase-00-requirements-and-scope.md)
- [Phase 00 Prior-Art Review](docs/research/phase-00-prior-art-review.md)
- [Phase 00 Pilot Report](docs/research/phase-00-pilot-report.md)
- [Phase 00 Completion Report](docs/research/phase-00-report.md)
- [ADR-PYP-002 — Gradual Typing Policy (Pending)](docs/decisions/ADR-PYP-002-graduality-policy.md)
- [Traceability and Integration](docs/governance/traceability-and-integration.md)

## Governing principles

1. Mathematics and formal specifications precede foundational implementation.
2. STT, DTT, and dynamic typing are first-class capabilities of one unified theory.
3. Python's real runtime semantics must be modelled; unsupported behaviour must never be silently treated as proven.
4. Proof discovery, runtime testing, and trusted proof validation are distinct activities.
5. Mandatory correctness results are not conditional on producing a novel theorem.
6. Material changes are made through pull requests and checked against the repository's documented requirements.

## Current scope

The initial work establishes the specification, research governance, traceability, and safe contribution workflow. Rust kernel and Python package source directories will be introduced when their interfaces and boundaries are sufficiently justified by the mathematical and software specifications.

## License

Unless a file or third-party component states otherwise, PyProof materials in this repository are made available under the [Apache License, Version 2.0](LICENSE). The license does not grant general permission to use project names or trademarks; see the license terms.

## Repository status

All specifications begin as Draft unless explicitly marked otherwise. A document's existence does not mean its requirements have been approved or its mathematical claims have been established.
