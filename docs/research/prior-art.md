# PyProof Prior-Art Scope and Initial Research Anchors

| Field | Value |
|---|---|
| Document ID | REG-PYP-PRIORART-001 |
| Version | 0.3.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Prior-art research relevant to unified type theory, dynamic/dependent typing, Python semantics, and Python verification |
| Created | 2026-12-14 |
| Updated | 2026-12-25 |

## 1. Purpose and limits

This document is the index and minimum scope for related-work research. It is not an exhaustive literature review and does not claim novelty for USDT. The Phase 00 synthesis is [Phase 00 — Prior-Art and Literature Review](phase-00-prior-art-review.md). That document records the research question, method, compared areas, source notes, evidence limits, and follow-up requirements.

The reviewed material includes abstract-level scholarly records across gradual/dependent type theory, HOL/DTT integration, dynamic typing and refinement, formal Python semantics, Python verification, and object/effect calculi. The full text and current implementation were not inspected for every source. A future novelty claim must examine the closest full papers and artifacts.

The project objective remains one unified calculus incorporating STT, DTT, and first-class dynamic typing, with its own Rust proof kernel and Python as the first integration target.

## 2. Initial research anchors

| Work | Area | What PyProof must compare |
|---|---|---|
| [Gradualizing the Calculus of Inductive Constructions](https://scispace.com/papers/gradualizing-the-calculus-of-inductive-constructions-hwin7pbo) | Gradual dependent type theory | The graduality/normalization/dependent-product-universe trade-off and the exact compromise each variant chooses. |
| [A reasonably gradual type theory (GRIP)](https://scispace.com/papers/a-reasonably-gradual-type-theory-1pyqnpqr) | Restricted gradual dependent type theory | Its normalizing/conservative fragment, internal precision, and the limits of its graduality result. |
| [Approximate Normalization for Gradual Dependent Types](https://scispace.com/papers/approximate-normalization-for-gradual-dependent-types-6uakkwrfuvw7) | Gradual dependent programming | Separation of compile-time normalization from failing/diverging runtime execution. |
| [Dependently-Typed Higher-Order Logic](https://scispace.com/papers/dependently-typed-higher-order-logic-jgpamvnhlsf9) | HOL/DTT integration | Exact source fragment, translation to HOL, preservation result, and relationship to a native unified calculus. |
| [Dynamic Typing: Syntax and Proof Theory](https://doi.org/10.1016/0167-6423(94)00004-2) | Dynamic type calculus | *Science of Computer Programming* 22(3), 197–230; runtime tagging, check/untag coercions, and safety assumptions. |
| [Nested refinements: a logic for duck typing](https://scispace.com/papers/nested-refinements-a-logic-for-duck-typing-qu5istfk4v) | Dynamic-language refinement typing | Runtime tests, higher-order/dictionary reasoning, refinement logic, and soundness boundary. |
| [λdB: Blame tracking at higher fidelity](https://scispace.com/papers/ldb-blame-tracking-at-higher-fidelity-3xks1lig6e) | Dependent types with dynamic values and blame | Dependent functions, refinements at arbitrary types, dynamic values, and the scope of blame-safety results. |
| [Python: The Full Monty](https://www.cs.princeton.edu/~mpmilano/publication/python/) | Python operational semantics | Correct author list includes Mae Milano; OOPSLA '13, DOI 10.1145/2509136.2509536; source-to-core translation and conformance testing. |
| [An Executable Structural Operational Formal Semantics for Python](https://scispace.com/papers/an-executable-structural-operational-formal-semantics-for-38js4wa0ch) | Python executable formal semantics | Operational semantics, environment interactions, concurrency intentions, and version scope. |
| [Nagini: A Static Verifier for Python](https://scispace.com/papers/nagini-a-static-verifier-for-python-58odq0rizu) | Static verification of Python | Statically typed/concurrent subset, Viper trust boundary, and property guarantees. |
| [ESBMC-Python](https://doi.org/10.1145/3650212.3685304) | Bounded model checking | ISSTA '24 proceedings, pp. 1836–1840; preprint arXiv:2407.03472; front-end translation, inferred types, bounds, SMT encoding, and limits of universal claims. |
| [VeriPy](https://arxiv.org/abs/2610.02814) | Source-preserving verification | NeurIPS 2026 VeriCodeGen acceptance is stated in the arXiv comments; proof hooks, generated artifacts, admitted executable bodies, and dependency models. |
| [PyVeritas](https://scispace.com/papers/pyveritas-on-verifying-python-via-llm-based-transpilation-h9cf345v7qwn) | LLM-assisted verification pipeline | Translation accuracy, C/CBMC boundary, benchmark scope, and limits of bounded verification. |
| [PyFlow](https://arxiv.org/abs/2608.07026v2) | Inter-procedural Python static analysis | Current v2 author order: Peisen Yao, Zinan Gu, Haoxiang Yan; dynamic dispatch, descriptors, exceptions, and distinction between analysis and proof. |
| [MJ: An Imperative Core Calculus for Java and Java with Effects](https://scispace.com/papers/mj-an-imperative-core-calculus-for-java-and-java-with-3b20fxy17f) | Imperative object calculus | Object identity, mutation, operational semantics, and type-safety method; not a Python substitute. |
| [An Effectful Object Calculus](https://scispace.com/papers/an-effectful-object-calculus-8vs9pcbcsxkn) | Object and effect systems | Effect semantics/handlers and soundness method; language-specific differences from Python. |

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

## 4. Python verifier and semantics scope

The Phase 00 survey includes static verification (Nagini), bounded/model checking (ESBMC-Python), source-preserving and proof-assistant-integrated verification (VeriPy), Python source translation/semantics, and newer approaches such as PyVeritas and PyFlow. The survey must continue to search for newer or directly competing tools before any novelty claim.

The existence of other Python verifiers is not itself a reason to abandon PyProof. It constrains novelty and helps identify where semantic coverage, logic, and trust assumptions differ. In particular, bounded model checking, admitted executable bodies, source-to-core conformance tests, abstract interpretation, and a formal semantic correspondence theorem are different kinds of evidence.

## 5. Review process

For each relied-upon source, retain title, authors, year/version, venue or official repository, DOI/URL, reviewed sections, exact claim used, limitations, and review date. The detailed Phase 00 review currently relies on metadata and abstracts for many sources; full-text review remains a follow-up before any publication or novelty assertion. Do not cite a tool's marketing description as a soundness result.

## Related documents

- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Novelty Register](novelty-register.md)
- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
