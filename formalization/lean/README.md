# PyProof Phase 01–02 research formalization

**Status:** Research-only; not the PyProof product kernel and not an approved complete USDT calculus.

## Pinned toolchain

- Lean 4.37.0 in `lean-toolchain`
- Lean core/Std only; no Mathlib dependency
- Reproduction:

      cd formalization/lean
      lean --version
      lake build
      lake env lean PyProof.lean

## Modules

| Module | Scope | Claim boundary |
|---|---|---|
| `PyProof/CoreSyntax.lean` | Mutually indexed type/term syntax including Unit/Nat/List/Vec and propositional constructors with dependent eliminators; de Bruijn renaming/substitution; typed local contexts; namespace-sensitive global lookup; lookup rules required by `JudgmentFamily`; declaration formation; proof-carrying syntactic values; M001/M024 structural theorems | Structural syntax, lookup and well-formedness only; full calculus rules and general weakening remain later-phase obligations |
| `PyProof/DependentCore.lean` | Phase 02 sort algebra, host-level Π/Σ/identity and indexed-vector examples, restricted positivity certificates, termination-certificate interface, and syntax-level weakening/substitution equations | Reference formalization only; not the object-level Phase 02 derivation system or M002/M003/M004/M017/M018/M021 proofs |\n| `PyProof.lean` | Axiom-dependency report for the Phase 01 structural and Phase 02 reference theorems | Reports dependencies; not an independent mathematical review |

## Formalization boundary

The AST context indices ensure that local variable references are drawn from the current finite context depth. Context extension stores a declaration type in its preceding context, and local variable lookup weakens that type into the extended context.

Global environments are newest-first. `TypeNameLookup` and `TermNameLookup` are separate, namespace-sensitive relations. Their skip rules can cross a declaration only when its tagged global name differs from the requested tagged name, preventing a matching older declaration from being selected over a newer one. `TermNameLookup` records the environment preceding the declaration because the declaration's type must be checked in that prior environment.

Two Lean theorems extract formation information from a well-formed global environment:
- `typeNameLookupSortWellFormed` establishes that a looked-up type name has a well-formed declared sort.
- `termNameLookupTypeWellFormed` establishes that a looked-up term name has a declared type formed in the environment preceding that declaration.

The unified `JudgmentFamily` requires both `globalTypeFormation` and `globalTermTyping` fields. These fields connect namespace-sensitive global lookup to the same common type-formation and typing relations used for local terms. A term-global typing instance must provide formation of the closed declared type after it has been renamed into the target context. This is an explicit premise: the formalization does **not** assume the still-open general weakening theorem USDT-M017.

The identity eliminator's carrier is an inferred typing annotation, not a separately stored core-term argument. Its type is inferred from the witness's identity type, while the motive and endpoints are checked against the same carrier.

`RuntimeResult.value` now carries `Value n`, which pairs an expression with a proof of `SyntacticValue`. The value predicate admits lambda abstractions; Unit values; natural zero/successor values; Boolean and integer literals; recursively formed list/vector values; Truth introduction; disjunction injections containing values; pairs; reflexivity proofs; dynamic packages; descriptors; and evidence tokens with value subjects/descriptors. Eliminators, arbitrary applications, and other unevaluated expressions are not admitted merely by having an Expr constructor. Arbitrary unevaluated expressions cannot inhabit the value result constructor.

The functions for renaming and substitution are definitions. They are not proofs of identity, composition, weakening preservation, or substitution preservation. USDT-M017 and USDT-M018 remain open.

No full calculus soundness, type safety, normalization, confluence, decidability, universe consistency, logical consistency, STT embedding, stateful dynamic safety, Python semantic correspondence, or Rust implementation correctness is claimed.

## Phase 02 formalization boundary

`PyProof/DependentCore.lean` imports the existing Phase 01 syntax and checks bounded candidate rules and constructions. `SortFormation`, the `piResultSort`/`sigmaResultSort`/`identityResultSort` functions, and `CumulativeSort` formalize the proposed sort algebra. `PiType`, `SigmaType`, and the host `Identity` family provide Lean-host examples of computation and transport. The `ConstructorShape` certificate grammar excludes recursive occurrences in function domains; it is not a parser or complete positivity checker for arbitrary inductive declarations. `TerminationCertificate` contains a well-founded relation proof but does not itself define a recursive object-language term. The weakening/substitution lemmas concern syntax expressions only.

The Phase 02 report and proof register keep USDT-M002/M003/M004/M017/M018/M021 open or in progress: no object-level consistency or general typing-preservation theorem is claimed. The module remains research-only under Lean 4.37.0; it is not the product Rust kernel. Lean 4.37.0 is pinned for the Phase 01 and Phase 02 research artifacts only; it is not selected as the PyProof product kernel and does not close OPEN-PYP-004 project-wide.

## Exact-head verification and axiom dependencies

The grammar-complete source compiled on exact code/specification revision `0a5227eb1acc22313fb1a69f871aeb8d5d238212` using Lean 4.37.0. The exact-head workflow passed the pinned toolchain check, unfinished-proof-placeholder guard, `lake build`, and `lake env lean PyProof.lean`.

| Theorem | Lean-reported dependencies |
|---|---|
| `typeNameLookupSortWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `termNameLookupTypeWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM001_typingJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM001_proofJudgmentIsWellFormed` | `propext`, `Classical.choice`, `Quot.sound` |
| `usdtM024_contextExtensionPreservesWF` | `propext` |
| `usdtM024_contextLookupWeakening` | `propext` |
| M024 declaration/environment formation theorems | `propext`, `Classical.choice`, `Quot.sound` |

No project-specific axioms or unfinished proof placeholders are declared. Lean's built-in dependencies remain part of the trust record; these theorems are not described as axiom-free.

The final PR-head CI runs were:
- Lean formalization: [run #52085309358](https://github.com/KaiArsano/Pyproof/actions/runs/52085309358) — success.
- Documentation validation: [run #52085309377](https://github.com/KaiArsano/Pyproof/actions/runs/52085309377) — success.
- PR inventory and evidence audit: [run #52085309407](https://github.com/KaiArsano/Pyproof/actions/runs/52085309407) — success.

These results verify compilation and repository checks. They do not constitute the second independent mathematical review, full calculus soundness, or maintainer acceptance.


## Complete Phase 01 term grammar

The shared term AST includes syntax corresponding to each type/proposition constructor in the Phase 01 specification. In addition to the pre-existing lambda/application, pair/projection, identity, Boolean, integer, and dynamic forms, the grammar contains:

| Family | Core syntax |
|---|---|
| Unit | unitLiteral, unitElim |
| Nat | naturalZero, naturalSucc, naturalElim |
| List | listNil, listCons, listElim |
| Vec | vectorNil, vectorCons, vectorElim |
| Truth | truthIntro, truthElim |
| Falsity/Empty | emptyElim (no introduction form) |
| Disjunction | disjunctionLeft, disjunctionRight, disjunctionElim |

The vector motive binds a length and vector (two binders), and its cons branch binds predecessor length, head, tail, and induction hypothesis (four binders). The list cons branch binds head, tail, and induction hypothesis (three); the natural successor branch binds predecessor and induction hypothesis (two). Unit/Truth motives bind one value/proof; the disjunction motive and each branch bind one proof. These arities are reflected in both renaming and capture-avoiding substitution. The grammar adds no typing, positivity/admissibility, or computation rules; those remain Phase 02/03 obligations. Conjunction uses pair/projection; implication and universal quantification use lambda/application; existential uses pair/projection; equivalence is represented by a pair of implications.
