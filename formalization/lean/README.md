# PyProof Phase 01 research formalization

**Status:** Research-only; not the PyProof product kernel and not an approved complete USDT calculus.

## Pinned toolchain

- Lean 4.37.0 in \`lean-toolchain\`
- Lean core/Std only; no Mathlib dependency
- Reproduction:

      cd formalization/lean
      lean --version
      lake build
      lake env lean PyProof.lean

## Modules

| Module | Scope | Claim boundary |
|---|---|---|
| \`PyProof/CoreSyntax.lean\` | Mutually indexed type/term syntax; de Bruijn renaming and substitution; typed local contexts; namespace-sensitive global lookup; lookup rules required by \`JudgmentFamily\`; declaration formation; proof-carrying syntactic values; M001/M024 structural theorems | Structural syntax, lookup and well-formedness only; full calculus rules and general weakening remain later-phase obligations |
| \`PyProof.lean\` | Axiom-dependency report for the named lookup and M001/M024 theorems | Reports dependencies; not an independent mathematical review |

## Formalization boundary

The AST context indices ensure that local variable references are drawn from the current finite context depth. Context extension stores a declaration type in its preceding context, and local variable lookup weakens that type into the extended context.

Global environments are newest-first. \`TypeNameLookup\` and \`TermNameLookup\` are separate, namespace-sensitive relations. Their skip rules can cross a declaration only when its tagged global name differs from the requested tagged name, preventing a matching older declaration from being selected over a newer one. \`TermNameLookup\` records the environment preceding the declaration because the declaration's type must be checked in that prior environment.

Two Lean theorems extract formation information from a well-formed global environment:
- \`typeNameLookupSortWellFormed\` establishes that a looked-up type name has a well-formed declared sort.
- \`termNameLookupTypeWellFormed\` establishes that a looked-up term name has a declared type formed in the environment preceding that declaration.

The unified \`JudgmentFamily\` requires both \`globalTypeFormation\` and \`globalTermTyping\` fields. These fields connect namespace-sensitive global lookup to the same common type-formation and typing relations used for local terms. A term-global typing instance must provide formation of the closed declared type after it has been renamed into the target context. This is an explicit premise: the formalization does **not** assume the still-open general weakening theorem USDT-M017.

The identity eliminator's carrier is an inferred typing annotation, not a separately stored core-term argument. Its type is inferred from the witness's identity type, while the motive and endpoints are checked against the same carrier.

\`RuntimeResult.value\` now carries \`Value n\`, which pairs an expression with a proof of \`SyntacticValue\`. The value predicate admits lambda abstractions, Boolean and integer literals, pairs of values, reflexivity proofs over values, dynamic packages of values, descriptors of values, and evidence tokens whose subject and descriptor are values. Arbitrary unevaluated expressions cannot inhabit the value result constructor.

The functions for renaming and substitution are definitions. They are not proofs of identity, composition, weakening preservation, or substitution preservation. USDT-M017 and USDT-M018 remain open.

No full calculus soundness, type safety, normalization, confluence, decidability, universe consistency, logical consistency, STT embedding, stateful dynamic safety, Python semantic correspondence, or Rust implementation correctness is claimed. Lean is a research checker for this Phase 01 artifact only; it is not selected as the PyProof product kernel and does not close OPEN-PYP-004 project-wide.

## Exact-head verification and axiom dependencies

The corrected source compiled on commit \`81c3fe70cab0c504935b59e7f6b0f82872012f06\` using Lean 4.37.0. The exact-head workflow passed the pinned toolchain check, unfinished-proof-placeholder guard, \`lake build\`, and \`lake env lean PyProof.lean\`.

| Theorem | Lean-reported dependencies |
|---|---|
| \`typeNameLookupSortWellFormed\` | \`propext\`, \`Classical.choice\`, \`Quot.sound\` |
| \`termNameLookupTypeWellFormed\` | \`propext\`, \`Classical.choice\`, \`Quot.sound\` |
| \`usdtM001_typingJudgmentIsWellFormed\` | \`propext\`, \`Classical.choice\`, \`Quot.sound\` |
| \`usdtM001_proofJudgmentIsWellFormed\` | \`propext\`, \`Classical.choice\`, \`Quot.sound\` |
| \`usdtM024_contextExtensionPreservesWF\` | \`propext\` |
| \`usdtM024_contextLookupWeakening\` | \`propext\` |
| M024 declaration/environment formation theorems | \`propext\`, \`Classical.choice\`, \`Quot.sound\` |

No project-specific axioms or unfinished proof placeholders are declared. Lean's built-in dependencies remain part of the trust record; these theorems are not described as axiom-free.

The final exact-head CI runs were:
- Lean formalization: [run #51919560958](https://github.com/KaiArsano/Pyproof/actions/runs/51919560958) — success.
- Documentation validation: [run #51919560964](https://github.com/KaiArsano/Pyproof/actions/runs/51919560964) — success.
- PR inventory and evidence audit: [run #51919560966](https://github.com/KaiArsano/Pyproof/actions/runs/51919560966) — success.

These results verify compilation and repository checks. They do not constitute the second independent mathematical review, full calculus soundness, or maintainer acceptance.
