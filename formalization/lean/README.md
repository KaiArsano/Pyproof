# USDT research formalization (Lean 4)

**Purpose:** Mechanize bounded models and selected lemmas for review before the PyProof product kernel exists.

**Status:** Research-only. This project is not the PyProof product kernel, not an approved calculus definition, and not a proof that full USDT is sound.

## Toolchain

The exact Lean version is pinned in lean-toolchain:
- Lean 4.37.0
- no Mathlib dependency in this initial package
- Lean core language and kernel only

Reproduce:

~~~sh
cd formalization/lean
lake --version
lean --version
lake build
lake env lean PyProof.lean
~~~

## Modules

| Module | Purpose | Claim boundary |
|---|---|---|
| PyProof/CoreSyntax.lean | Mutually recursive AST for common types/expressions and judgment constructors | Syntax representation only; no type checker or inference rules proved |
| PyProof/DependentCore.lean | Π/Σ aliases, indexed identity, transport and computation examples; selected Vec/Even families | Host Lean dependent-type examples; not USDT universe/inductive admissibility |
| PyProof/STT.lean | Typed Church-style simple syntax, environments, interpretation and beta equation | Model of source fragment in Lean; not yet a derivation-preserving embedding into final USDT |
| PyProof.lean | Root imports and explicit axiom reports | Makes assumptions visible to CI |

## Axiom discipline

PyProof.STT.excludedMiddle, functionExtensionality and propositionExtensionality are intentional assumptions corresponding to the selected classical extensional-HOL profile. They are not proved theorems. The root module prints their axiom dependencies.

No sorry, admit, hidden oracle or undocumented postulate may discharge a mandatory result. The three named logical assumptions are the only intentional axioms in the initial STT model; their downstream consequences remain conditional on them.

## Evidence boundary

A successful lake build establishes that checked declarations are accepted by Lean 4.37.0's kernel in the scope of imports and axioms. It does not establish that all proposed USDT rules are encoded, the object-level universe policy is admissible, the formalization faithfully captures an approved USDT definition, the full STT embedding preserves derivations, conservativity/logical consistency is proved, or a Rust implementation is correct.

Every extension must add theorem IDs, exact assumptions, a readable derivation note and clean-check evidence.
