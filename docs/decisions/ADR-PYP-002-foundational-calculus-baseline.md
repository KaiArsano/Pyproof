# ADR-PYP-002 — Proposed foundational calculus baseline

| Field | Value |
|---|---|
| Document ID | DEC-PYP-ADR-002 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Scope | Proposed mathematical baseline for USDT Phases 00–03 |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |

**Decision disposition:** Proposed — maintainer approval required.

## Context

Phases 00–03 need explicit decisions about native dynamic typing, graduality, universe policy, the STT/HOL source fragment, classical principles and research formalization. Leaving these implicit makes the dependent and logical rules underdetermined.

## Proposed decisions

1. USDT remains one calculus integrating STT, DTT and first-class dynamic typing.
2. Native dynamic typing is mandatory. Gradual typing is an optional future extension and is not a prerequisite of the core.
3. The universe baseline is predicative cumulative Type_i, with no Type_i : Type_i; an explicitly impredicative Prop sort is proposed, including Prop-valued dependent products.
4. The STT source fragment uses simple types iota, o and A -> B, higher-order lambda/application, logical connectives, quantifiers indexed by simple type and equality.
5. o maps to a proposition sort, not computational Bool. The selected extensional-HOL profile names excluded middle, function extensionality and propositional extensionality as explicit assumptions/extensions.
6. Choice, description, type-variable quantification and arbitrary HOL variants are excluded from the initial source fragment.
7. Lean 4.37.0 is proposed for research mechanization. It is not the PyProof product kernel or part of its product TCB.
8. Python Language Reference 3.15 and CPython 3.15.3 are proposed as the initial reference target. The exact CI environment and patch-update policy must be recorded.

## Rationale

Gradual-dependent-type literature shows a real trade-off between graduality, normalization and dependent-product universe closure in particular formal settings. Avoiding mandatory graduality lets the project first establish a non-gradual dependent foundation while still requiring native dynamic runtime values and evidence. A future gradual extension remains possible but must carry its own assumptions and theorem obligations.

The simple source fragment keeps STT integration auditable. It does not assert that every HOL variant or every classical axiom is available by default.

The universe proposal distinguishes the predicative data hierarchy from the impredicative proposition policy. That policy is a mathematical commitment whose consistency/admissibility must be investigated; this ADR does not prove it.

## Consequences

Positive:
- One unified Π-based account can represent simple function types and dependent functions.
- Dynamic values are not postponed or reduced to an Any-like boundary.
- Graduality guarantees are not promised before a compatible formal design is established.
- Classical assumptions and universe commitments are visible and traceable.

Costs and risks:
- Impredicative Prop requires explicit universe and consistency analysis.
- HOL equality and extensionality must be mapped and proved carefully.
- Exact source-to-USDT embedding and conservativity remain proof obligations.
- Lean mechanization must be reproduced with a pinned toolchain and audited assumptions.

## Evidence and status

Supporting material: Phase 00 report and literature review, Phase 01 syntax, Phase 02 dependent core, Phase 03 STT integration, and formalization/lean.

This decision remains Proposed. No maintainer approval is inferred from the ADR's existence. The Lean files check a bounded host-language model and examples; they do not prove the full USDT metatheory.

## Review triggers

Reopen if a proof obligation fails for the proposed universe/Prop policy, the STT source or logical assumptions change, a gradual extension is considered for the core, the Python baseline changes, a closer prior-art result alters a design assumption, or an independent reviewer identifies an incompatibility.
