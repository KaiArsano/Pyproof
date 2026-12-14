# PyProof Prior-Art Scope and Initial Research Anchors

| Field | Value |
|---|---|
| Document ID | REG-PYP-PRIORART-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Prior-art research relevant to unified type theory, dynamic/dependent typing, Python semantics, and Python verification |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |

## 1. Purpose and limits

This document defines a minimum prior-art scope. It is not an exhaustive literature review and does not claim novelty for USDT. The Phase 00 review must compare assumptions, semantic coverage, trust boundaries, proof guarantees, supported language versions, and limitations rather than comparing names or feature lists alone.

The project objective remains one unified calculus incorporating STT, DTT, and first-class dynamic typing, with its own Rust proof kernel and Python as the first integration target.

## 2. Initial research anchors

| Work | Area | What PyProof must compare |
|---|---|---|
| [Nagini](https://github.com/marcoeilers/nagini) | Static verification of Python using the Viper infrastructure | Supported Python subset, restrictions on dynamic object behavior and magic-method overrides, contract logic, trusted backend, and proof boundary. |
| [ESBMC-Python](https://arxiv.org/abs/2407.03472) | Bounded model checking for Python programs | Translation to an intermediate representation, SMT-based bounded reasoning, loop bounds, type inference/annotations, and what is or is not a universal proof. |
| [VeriPy](https://arxiv.org/abs/2610.02814) | Source-preserving verification and compatibility checking for Python components | Contract/proof-hook workflow, use of external provers, explicit dependency models, relational compatibility checks, and the limits of admitted executable bodies. |
| [Python: The Full Monty](https://cs.brown.edu/~sk/Publications/Papers/Published/pmmwplck-python-full-monty/) | Formal modeling and conformance-oriented study of Python/CPython semantics | How a reference semantics is related to an implementation, how conformance evidence is collected, and why the two claims are separate. |
| [Gradualizing the Calculus of Inductive Constructions](https://arxiv.org/abs/2011.10618) | Gradual dependent type theory | The trade-off between graduality, normalization, and dependent-product universe closure; which property a candidate design must weaken or restrict. |
| [GRIP](https://arxiv.org/abs/2209.00975) | Gradual refinement of a dependent type theory | How a restricted gradual design preserves selected metatheoretic properties and what guarantees it gives up. |

These anchors are research leads. Their inclusion does not mean their systems are interchangeable with USDT or that every result transfers to PyProof.

## 3. Required comparison dimensions

For each relevant work, record:

1. Formal language and type-theory foundation.
2. Whether dynamic typing is native, gradual, annotation-driven, or a boundary.
3. Whether dependent types and simple-type/HOL capabilities are included.
4. Operational model: values, heap, aliasing, mutation, exceptions, effects, scheduling, and divergence.
5. Python version and implementation target, if any.
6. Soundness theorem and exact assumptions.
7. Treatment of unsupported constructs, native extensions, and reflection.
8. Trusted computing base and implementation-assurance claims.
9. Evidence artifact, reproducibility, and independent review.
10. Differences from the proposed USDT objective.

## 4. Python verifier scope

The Phase 00 survey MUST include static verification systems (including Nagini), bounded/model-checking systems (including ESBMC-Python), source-preserving and proof-assistant-integrated systems (including VeriPy), and formal Python/CPython semantics work. The survey MUST also search for newer or directly competing tools before Phase 00 is accepted.

The existence of other Python verifiers is not itself a reason to abandon PyProof. It constrains the novelty claim and helps identify where semantic coverage, logic, and trust assumptions differ.

## 5. Review process

For each anchor, maintain a short source note with bibliographic details, version/date, reviewed sections, claims used, limitations, and reviewer. A later publication or repository change may require an update. Do not cite a tool's marketing description as a soundness result.
