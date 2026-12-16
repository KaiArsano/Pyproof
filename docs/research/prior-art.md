# PyProof Prior-Art Scope and Initial Research Anchors

| Field | Value |
|---|---|
| Document ID | REG-PYP-PRIORART-001 |
| Version | 0.2.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Prior art relevant to unified type theory, dynamic/dependent typing, Python semantics and Python verification |
| Created | 2026-12-14 |
| Updated | 2026-12-16 |

## 1. Purpose and limits

This register defines the research landscape that constrains USDT. It is not an exhaustive systematic review and does not claim novelty. Detailed source notes and comparison are in [Phase 00 Literature Review](phase-00-literature-review.md).

USDT remains the intended single calculus integrating STT, DTT and first-class dynamic typing, with an independently specified Rust proof kernel and Python as the first integration target.

## 2. Initial primary-source anchors

| Work | Area | Comparison required |
|---|---|---|
| [Church, A Formulation of the Simple Theory of Types (1940)](https://doi.org/10.2307/2266170) | Simple type theory / higher-order logic | Simple type grammar, function types, truth type, lambda-conversion and logical assumptions |
| [Martin-Löf type theory and Calculus of Inductive Constructions](https://coq.inria.fr/doc/) | Dependent type theory | Π/Σ, identity, universes, inductives, conversion and consistency assumptions |
| [Gradualizing the Calculus of Inductive Constructions (2020)](https://arxiv.org/abs/2011.10618) | Gradual dependent type theory | Trade-off among graduality, normalization and universe closure under dependent products |
| [A Reasonably Gradual Type Theory / GRIP (2022)](https://arxiv.org/abs/2209.00975) | Gradual dependent type theory | Separate gradual and strict proposition sorts, precision, exceptions and indexed-inductive limitations |
| [Python: The Full Monty (OOPSLA 2013)](https://cs.brown.edu/people/sk/Publications/Papers/Published/pmmwplck-python-full-monty/) | Formal Python semantics | Small-step semantics, source translation and implementation conformance |
| [Nagini (CAV 2018)](https://doi.org/10.1007/978-3-319-96145-3_33) | Static Python verification | Supported typed subset, Viper backend, concurrency and permission/contract model |
| [ESBMC-Python (2024)](https://arxiv.org/abs/2407.03472) | Bounded model checking | AST/IR/SMT pipeline, bounds, type inference and bounded-vs-unbounded claims |
| [VeriPy (2026 preprint)](https://arxiv.org/abs/2610.02814) | Source-preserving verification and compatibility | Python contracts/proof hooks, admitted bodies, dependency models and update compatibility |

## 3. Required comparison dimensions

For every source record its exact formal language/type theory, status of dynamic typing, STT/DTT coverage, runtime model, Python version, soundness hypotheses, unsupported constructs, trust base, reproducibility and concrete differences from USDT.

## 4. Phase 00 finding

STT gives an explicit source fragment but not DTT/dynamic integration. Dependent theories provide constructors but their universes, inductive rules and conversion properties must be re-established. Gradual dependent typing has nontrivial metatheoretic trade-offs. Python verifiers demonstrate useful methods but use different subsets and proof boundaries. Formal Python semantics supports per-feature semantics and conformance rather than claims based on syntax translation alone.

See [the full literature review](phase-00-literature-review.md).

## 5. Review process

For new work add a source note with bibliographic details, version/date, reviewed material, claims used, limitations and reviewer. Do not use marketing material as proof of soundness or infer novelty from a short search.
