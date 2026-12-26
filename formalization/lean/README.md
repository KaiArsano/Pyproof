# PyProof Phase 01 research formalization

**Status:** Research-only; not the PyProof product kernel and not an approved complete USDT calculus.

## Pinned toolchain

- Lean 4.37.0 in lean-toolchain
- Lean core/Std only; no Mathlib dependency
- Reproduction: lake build, then lake env lean PyProof.lean

## Modules

| Module | Scope | Claim boundary |
|---|---|---|
| PyProof/CoreSyntax.lean | Mutually indexed type/term syntax; de Bruijn renaming and substitution; typed contexts and lookup; declaration forms; judgment-family signatures; structural well-formedness; M001/M024 theorems | Structural syntax and formation interfaces only; later calculus inference rules are not implemented here |
| PyProof.lean | Reports axiom dependencies for each named Phase 01 structural theorem | Axiom report only; not an independent mathematical review |

## Formalization boundary

The AST context indices ensure local variable references are drawn from the current finite context depth. Context well-formedness requires each extension type to be formed in the preceding context. Global declaration well-formedness requires names to be fresh and declarations to be checked against the preceding environment. The definition and theorem cases require their body/proof typing premises.

The functions for renaming and substitution are definitions. They are not proofs of identity, composition, weakening preservation, or substitution preservation. USDT-M017 and USDT-M018 remain open.

The JudgmentFamily structure gives shared signatures for type formation, typing, proposition recognition, both definitional equalities, pure reduction, evaluation, dynamic compatibility, runtime refinement, evidence validity, and evidence-indexed typing. It intentionally contains no axioms or constructors for those semantic relations. The corresponding rule families are allocated in the Phase 01 specification.

No full calculus soundness, type safety, normalization, confluence, decidability, universe consistency, logical consistency, STT embedding, stateful dynamic safety, Python semantic correspondence, or Rust implementation correctness is claimed.

Lean is a research checker for this Phase 01 artifact only. It is not selected as the PyProof product kernel and does not close OPEN-PYP-004 project-wide.
