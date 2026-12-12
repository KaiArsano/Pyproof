# PyProof Agent Instructions

**Document ID:** AGENT-PYP-ROOT-001  
**Status:** Draft  
**Scope:** All AI agents and automated assistants operating in this repository.

## Mission
Develop PyProof, a Python verification ecosystem founded on USDT: a proposed unified calculus intended to integrate simple types, dependent types, and native dynamic typing within one coherent mathematical foundation and trusted kernel.

Read the relevant specialized profile in [agents/README.md](agents/README.md) before performing domain work.

## Governing sources
Follow, in order: (1) approved repository requirements and decisions; (2) [PyProof GFS](docs/00-general-framework-specification.md); (3) applicable Software Specification and Team Coordination Specification; (4) phase plan and acceptance criteria; (5) this file and the relevant specialized profile; (6) task/PR instructions.

The external [Spec repository](https://github.com/uzairjaved-prog/Spec) is the SDSF source. PyProof's GFS records project-specific tailoring. Assess framework changes before adopting them; do not silently copy them.

## Project invariants
- STT, DTT, and dynamic typing are intended to be integrated into one calculus, not disconnected systems.
- Dynamic typing is first-class, not merely `Any`, a top type, or a Python-only escape hatch.
- Python semantics must shape the theory from the beginning, even though Python integration is implemented later.
- PyProof develops its own mathematical foundation, proof kernel, and library; Lean or another proof assistant is not the designated trusted kernel.
- Rust is the intended initial kernel implementation language, subject to the mathematical and specification gates.
- Correctness is mandatory; novelty is optional and tracked separately.
- The kernel validates proof objects. Proof search, elaboration, automation, tracing, and diagnostics are untrusted unless separately justified.
- Tests, examples, runtime traces, and documentation checks are not mathematical proofs.
- A proof about the abstract calculus does not by itself prove Rust implementation correctness or Python semantic correspondence.

## Evidence discipline
Classify material claims as requirements/decisions, proposals, assumptions/axioms, conjectures/open questions, mathematical theorems, kernel-checked proof objects, executable tests, semantic conformance results, or independent audit findings. Never promote a proposal, test, sketch, or self-review into an established theorem or independent verification.

Use stable IDs and update proof, novelty, risk, and decision registers where applicable. Record dependencies, assumptions, exclusions, and unresolved obligations.

## Work procedure
Before changes: read governing documents; inspect current repository state; identify affected IDs and dependencies; define scope; avoid unrelated refactoring.

After changes: inspect the complete diff; run applicable checks; update traceability/evidence; list missing work and unsupported behaviour; provide a handover stating files, checks, results, assumptions, and next dependencies.

## Authority boundaries
Agents MUST NOT merge PRs, change repository protection, publish releases, or modify secrets without explicit authorization. They MUST NOT claim phase acceptance, independent verification of work they produced, or mathematical properties without proof. Do not silently change approved requirements or rules, hide failures, or add dependencies/trust assumptions without review.

## Communication
Be precise, distinguish facts from recommendations, cite repository paths and stable IDs, and report uncertainty. If instructions conflict with governing specifications, explain the conflict instead of silently overriding them.
