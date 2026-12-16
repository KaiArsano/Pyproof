# Phase 00 — Initial literature and prior-art review

| Field | Value |
|---|---|
| Document ID | REG-PYP-LIT-REVIEW-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Initial source review for Phase 00 USDT baseline |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |

## Review question

What existing foundations and tools constrain the design of one calculus integrating simple type theory, dependent types and first-class dynamic typing, with Python as the initial language target?

This is a scoped initial review, not an exhaustive systematic review and not a novelty claim. It prioritizes primary papers and original formal systems.

### Church — A Formulation of the Simple Theory of Types (1940)

Church's source formulation generates simple types from the individual type iota, truth type o and function construction A -> B.

**Relevance:** precise starting point for higher-order functions and truth-valued predicates.

**Limit:** no dependent products, dependent pairs, universe hierarchy or native dynamic runtime semantics. The PyProof source fragment is a declared subset, not every historical or modern HOL variant.

Primary source: https://doi.org/10.2307/2266170

### Dependent type theory and the Calculus of Inductive Constructions

Dependent products and sums allow types to depend on terms. Identity types and indexed inductives support proof/data constructions. A cumulative universe hierarchy prevents an unrestricted self-containing universe.

**Relevance:** Π can subsume simple function types, while Σ, identity and indexed families support dependent constructions.

**Limit:** universe, cumulativity, impredicativity, inductive-elimination and conversion rules must be selected and proved for USDT. Familiar notation does not transfer metatheory.

Further Phase 02 source review must cover Martin-Löf type theory, Calculus of Constructions and Calculus of Inductive Constructions.

### Lennon-Bertrand, Maillard, Tabareau and Tanter — Gradualizing the Calculus of Inductive Constructions (2020)

The paper proves a no-go result for its studied formal setting: graduality conflicts with retaining both normalization and closure of universes under dependent products. It studies compromises in a parameterized gradual CIC and develops their metatheory.

**Relevance:** graduality is not a harmless add-on to a dependent calculus. It justifies keeping gradual guarantees out of mandatory USDT core until trade-offs are selected.

**Limit:** this theorem concerns the paper's formal setting and assumptions. It is not a universal impossibility theorem for every dynamic dependent theory.

Primary source: https://arxiv.org/abs/2011.10618

### Maillard, Lennon-Bertrand, Tabareau and Tanter — A Reasonably Gradual Type Theory (GRIP, 2022)

GRIP extends a cast calculus for gradual dependent types. It separates an impure/gradual sort, where error and unknown terms occur, from strict propositions used for consistent reasoning. It internalizes precision and studies exception handling. The authors report a Coq model and Agda prototype; the paper also identifies challenges including general indexed inductive families and equality.

**Relevance:** important reference if USDT later adds a gradual extension.

**Limit:** rules and guarantees do not transfer automatically. The stated open challenges warn against assuming general indexed equality support.

Primary source: https://arxiv.org/abs/2209.00975

### Politz et al. — Python: The Full Monty (OOPSLA 2013)

The paper presents a small-step operational semantics for a core Python language and a source translation to that core. It reports conformance testing of translation composed with evaluation against the primary Python implementation.

**Relevance:** PyProof should define a versioned operational model and source translation, and separately test conformance to selected CPython.

**Limit:** its core and tested feature coverage are not identical to all current Python versions. It is a methodology/source reference, not a ready-made semantics for CPython 3.15.3.

Primary source: https://cs.brown.edu/people/sk/Publications/Papers/Published/pmmwplck-python-full-monty/

### Eilers and Müller — Nagini: A Static Verifier for Python (CAV 2018)

Nagini is a modular verifier for statically typed concurrent Python 3 on Viper. Its paper describes verification of memory safety, functional properties, termination, deadlock freedom and I/O behavior within its model and supported discipline.

**Relevance:** substantial Python verification can be built around explicit typing and permission/contract models.

**Limit:** statically typed supported programs and Viper's model are not arbitrary ordinary dynamic Python.

Primary source: https://doi.org/10.1007/978-3-319-96145-3_33

### Farias et al. — ESBMC-Python (2024)

The paper describes processing Python ASTs, inferring/adding type information, translating to an intermediate representation and producing SMT formulas for a bounded model checker.

**Relevance:** translation, intermediate representations, type inference and SMT-backed verification.

**Limit:** bounded model checking establishes properties only within its encoding and bounds, not automatically an unbounded proof of all executions.

Primary source: https://arxiv.org/abs/2407.03472

### Lwin — VeriPy (2026 preprint)

The preprint describes contracts, invariants and proof hooks in Python comments, translation to Dafny or Lean artifacts, admitted executable bodies, explicit dependency models and relational compatibility checks.

**Relevance:** source-level contract alignment and update compatibility. Admitted bodies and modeled dependencies must be assumptions, not silently claimed proofs.

**Limit:** inspect its semantics, implementation, supported subset and evaluation before detailed comparison. It does not establish USDT's unified type-theoretic objective.

Primary source: https://arxiv.org/abs/2610.02814

## Comparative summary

| Work | Foundation / method | Relevance | Does not establish |
|---|---|---|---|
| Church STT | Simple typed lambda calculus / HOL | Exact source fragment | Dependent or native dynamic theory |
| MLTT / CIC | Dependent types, universes, inductives | Π/Σ/identity | USDT-specific universe/dynamic soundness |
| GCIC | Gradual dependent CIC variants | Graduality trade-off | Universal prohibition for every USDT design |
| GRIP | Gradual calculus with strict propositions | Possible future extension | Automatic transfer of guarantees |
| Python: The Full Monty | Tested small-step Python semantics | Operational semantics/conformance | Complete modern CPython semantics |
| Nagini | Static Python verification over Viper | Contract/permission model | Arbitrary unannotated dynamic Python |
| ESBMC-Python | Bounded model checking/SMT | Translation/BMC comparison | Unbounded universal proof |
| VeriPy | Source-preserving contracts/proof hooks | Source alignment/compatibility | Unified type-theoretic foundation |

## Research gaps

1. No reviewed source licenses assuming STT, DTT and native dynamic typing already form the desired single calculus.
2. The relationship among object-language Prop, computational Bool, DTT identity and HOL equality needs explicit definitions.
3. Universe cumulativity and impredicative Prop must be evaluated with Π/Σ closure, normalization and consistency.
4. Runtime checks need valid evidence rules; mutation/aliasing need state-aware validity.
5. Python support must be feature-indexed; finite conformance cannot justify arbitrary Python correctness.
6. Native extensions, reflection, async, threads and free-threaded execution require models or exclusions.
7. Implementation assurance and abstract-calculus soundness remain separate.

## Search limits

This is an initial review of named primary sources and directly relevant tool families, not an exhaustive systematic search across all gradual dependent type theories, HOL encodings, Python semantics or current verifiers. Reopen Phase 00 if closer competing work or contrary results are identified. No novelty, priority or superiority claim is made.
