# PyProof Phase 01–04 research formalization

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
| `PyProof/DependentCore.lean` | Phase 02 sort algebra, host-level Π/Σ/identity and indexed-vector examples, restricted positivity certificates, termination-certificate interface, and syntax-level weakening/substitution equations | Reference constructions and sort-policy encoding; not the full Phase 02 metatheory |
| `PyProof/Phase02Rules.lean` | Shared object-level Judgment/Derives relation; Phase 02 dependent core plus Phase 03 propositional formation, connectives, quantifiers, equality, and proof computation | Rule declarations compile when the Phase 03 workflow passes; general preservation, normalization, consistency, and soundness remain unproved |
| `PyProof/Phase02Meta.lean` | Object-level universe inversion; typed restricted inductive declaration/checker language; proof-relevant index/field telescopes and checker-soundness theorems; initial Empty/Unit/Nat/List/Vec/Identity declarations and eliminator binder profiles; M017/M018 Nat variable-rule base cases; positivity and structural-decrease results | Bounded metatheory only: no complete integrated universe consistency, no arbitrary inductive declaration language, no generated-eliminator typing theorem, and no universal M017/M018 preservation induction |
| `PyProof/SourceSTT.lean` | Sort-disciplined source data/proposition classifiers; independent `STTDerives` formation and typing relation over the shared AST; source term classifier; identity embedding; rule-by-rule derivation/typing preservation; source Truth/disjunction computation and its preservation; explicit logical assumption register | M005 is mechanized by induction over source constructors; exact Lean host dependencies are listed in `PyProof.lean`. The source system shares syntax but not target typing derivations |
| `PyProof/Phase03STT.lean` | Public Phase 03 wrapper and identity simp lemmas for the source-to-target embedding | Identity on the common AST is not itself the preservation proof; `SourceSTT.sttEmbeddingPreservesDerivations` supplies that proof. M006 follows the documented-limitation route approved by the Project Maintainer on 2026-12-29 |
| `PyProof/Phase04Dynamic.lean` | Exact dynamic compatibility; descriptor provenance; immutable-value tests/casts; refinement/evidence validation; cast typing preservation; direct accepted-validation-to-runtime-refinement/evidence-typing bridge; exact and bounded vector-index descriptor patterns | Vector matching supports only one unknown whole length expression. General dynamic progress/preservation, arbitrary dependent-index unification, heap/state safety and gradual guarantees remain unproved or pending |
| `PyProof.lean` | Axiom-dependency report for named Phase 01–04 artifacts | Reports dependencies; not an independent mathematical review |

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

No full calculus soundness, type safety, normalization, confluence, decidability, universe consistency, logical consistency, or Rust implementation correctness is claimed. The selected STT source embedding and M005 typing/derivation preservation are mechanized in `SourceSTT.lean`; this does not prove conservativity (M006), which remains a documented limitation pending maintainer acceptance, or replace independent mathematical review.

## Phase 02 formalization boundary

The Phase 02 development is split across three modules:

- PyProof/DependentCore.lean defines the candidate sort algebra and selected host-level Π/Σ/identity and indexed-vector reference constructions.
- PyProof/Phase02Rules.lean defines the shared object-level Judgment index and inductive Derives relation for context formation, type formation, and term typing over the existing Phase 01 AST. It includes the declared Phase 02 rules for sort formation/cumulativity, Π, Σ, identity/J, the initial Empty/Unit/Nat/List/Vec families, global references, variables, functions, pairs/projections, and Bool/Int primitives. Computation contains the selected β, projection, J, iota, and Boolean one-step rules.
- PyProof/Phase02Meta.lean contains bounded universe inversion/metatheory, a universe-aware fixed-family declaration checker, proof-relevant checker soundness, positivity certificates, structural-decrease results, and variable-rule M017/M018 subcases.

The declaration checker records a fixed InitialFamily tag, parameter arity, parameter universe levels, family result universe level, index telescope, constructor signatures, and branch binder counts. The family tag fixes parameter/index signatures for the six named families. The checker verifies parameter-level arity/bounds, typed index scopes, uniform recursive parameters, left-to-right field telescope scope, recursive result-index typing, positivity, constructor-name uniqueness, the Empty-only nullary-constructor policy, and branch-binder arity. Proof-relevant relations connect successful Boolean checks to typed index arguments, admissible field telescopes, and constructor/family admission.

List, Vec, and Type-valued Identity declarations are instantiated at every natural-number Type level u with parameter and result levels u. Empty, Unit and Nat remain at Type₀. Negative regression examples reject malformed family tags/signatures, parameter universe metadata, recursive indices/parameters, positivity, duplicate names, branch arity, and Empty constructor configurations.

This is a fixed six-family initial language, not an extensible parser for arbitrary USDT declarations. Arbitrary dependent index expressions, mutual/nested families, richer variance declarations, and user-defined inductive families are not supported. The recursor profile validates binder counts; it does not prove that each generated eliminator is derivable and type-safe in Derives.

The dependent Σ eliminator is encoded as a derived term using the existing first/second projections and capture-avoiding substitution. Its result motive is instantiated at the projection-expanded pair. The separate Σ-η step is present in Computation, but this relation is not a full definitional-equality algorithm.

Bounded preservation subcases are present:
- m017WeakeningVariableRule handles the variable constructor for an arbitrary type when the weakened type-formation judgment is supplied; m017WeakeningNaturalVariable is the closed-Nat instance.
- m018SubstitutionNewestVariableRule and m018SubstitutionOlderVariableRule handle arbitrary-type variable cases when the relevant type-substitution equality is supplied; the closed-Nat cases discharge this condition.

These are variable-rule cases, not derivations of their general side conditions and not induction over all Derives constructors. M017, M018, and M002 remain open.

Claim boundaries are important:

- Derives supplies the declared object-level inference rules; it does not prove derivation-preserving weakening/substitution for all judgments or soundness of every computation rule.
- Sort inversion, strict growth, and parameter/result universe bounds for the fixed initial family set are local results, not integrated calculus consistency/admissibility theorems (M003/M021).
- The fixed-family checker and negative tests do not establish an arbitrary user-defined inductive declaration language; generated-eliminator typing/admissibility remains open (M004).
- The M017/M018 variable-rule subcases rely on explicit premises as stated above; universal preservation over all formation/typing rules, binders and eliminators is open (M002/M017/M018).
- Nat/List/Vec decrease lemmas are bounded structural-measure facts, not a general object-language recursion checker or normalization theorem.
- Computation is one-step only; it is not a contextual closure, confluence result, normalization theorem, or decidable conversion algorithm. Σ-η still requires the conversion relationship to be formalized.

Lean 4.37.0 is a research checker for these artifacts only. It is not the PyProof product Rust kernel and does not settle OPEN-PYP-004 project-wide.

## Phase 02 exact-head verification and axiom dependencies (2026-12-28)

**CI-verified full repository snapshot:** 78a77eb546be5fbee7ec659cea08a97e36b3a05f.

| Check | Run | Result |
|---|---:|---|
| Phase 02 Lean 4.37.0 formalization | [#52278085981](https://github.com/KaiArsano/Pyproof/actions/runs/52278085981) | Success |
| Phase 01 regression | [#52278085921](https://github.com/KaiArsano/Pyproof/actions/runs/52278085921) | Success |
| Documentation validation | [#52278085884](https://github.com/KaiArsano/Pyproof/actions/runs/52278085884) | Success |
| PR audit | [#52278085971](https://github.com/KaiArsano/Pyproof/actions/runs/52278085971) | Success |

The Phase 02 workflow verifies the pinned Lean 4.37.0 toolchain, rejects unfinished proof placeholders, builds CoreSyntax, DependentCore, Phase02Rules, and Phase02Meta, and emits the full axiom-dependency report.

| Theorem family | Lean-reported dependencies |
|---|---|
| Parameter-level admission soundness and symbolic universe-bound reflexivity | propext |
| Universe-polymorphic List/Vec/Identity declaration admission | propext, Classical.choice, Quot.sound |
| Universe-polymorphic eliminator-profile admission | propext |
| Malformed-declaration rejection suite | propext, Classical.choice |
| Typed index, field telescope, constructor/family admission soundness | propext, Classical.choice |
| Eliminator-profile soundness | propext |
| Generic-type M017/M018 variable-rule cases | propext |
| Object-level local sort inversion/positivity soundness | propext |
| noTypeSelfFormation, noPropSelfFormation, sortFormationStrictGrowth, initialFamiliesStrictlyPositive, initialFamilyAdmissible, Empty motive-arity results and Nat/List/Vec decrease | No Lean axiom dependencies |
| typeCumulativeTransitive | propext, Classical.choice |

These are Lean built-in axiom dependencies. No project-declared axiom or unfinished proof placeholder is introduced. A successful build checks the named declarations under Lean 4.37.0; it does not prove full USDT calculus soundness/consistency or phase acceptance.


## Phase 03 formalization boundary

The Phase 03 rules extend the existing object-level `Derives` relation and
reuse the single shared AST. `SourceSTT.lean` additionally defines an
independent source relation, `STTDerives`, with its own context formation,
type formation, term typing, and logical proof rules. Source typing rules
have source `STTDerives` premises; they do not assume a target typing proof.
Only the validated global-environment premise is shared at the empty-context
boundary.

`STTDataTypeFragment` and `STTPropositionFragment` distinguish data-valued
and Prop-valued type forms. Connectives require Prop operands; quantifiers
require Type-valued domains and Prop-valued predicates; proposition-valued
equality requires a Type-valued carrier. The actual source derivation relation
checks global declaration sorts and equality endpoint typing. `Bool` and
`Int` are data in Type; no Boolean-to-proposition coercion is introduced.

Non-dependent function/product types are Π/Σ with weakened constant
codomains. Higher-order functions and quantification over function types are
supported. Existential and Falsity elimination are restricted to Prop, so no
unrestricted Prop-to-Type elimination rule is added.

`sttEmbeddingPreservesDerivations` proves the rule-by-rule translation by
induction over all `STTDerives` constructors; `sttEmbeddingPreservesTyping`
is its typing specialization. The source Truth/disjunction computation
steps are separately preserved by `sttEmbeddingPreservesComputation`.
M005 is mechanized but still requires eligible independent mathematical
review. Lean reports `propext`, `Classical.choice`, and `Quot.sound` for the
preservation theorem as host dependencies; they are not USDT object-language
axioms. No conservativity theorem is claimed for M006; the specification
records the permitted documented-limitation route, pending maintainer
acceptance.

The base logical policy is intuitionistic and intensional, adopted in approved ADR-PYP-004 v0.2.0 (2026-12-29). Excluded middle and choice are
only candidates for future named extensions; function extensionality,
propositional extensionality, proof irrelevance, and UIP/K are not adopted.


## Phase 03 exact-head verification (2027-01-02)

The current Phase 03 PR #10 code-bearing snapshot is `b52c91ade5064ed11f752ec8d02d3eb53a8c0a77`. Exact-head checks passed: Phase 03 Lean #53291012115, Phase 02 #53291012121, Phase 01 #53291012170, docs #53291012165, and PR audit #53291012152. The source proof code remains unchanged from `194b0ec19ccfe2e297271c4fbfe448a952521cac`. Any subsequent documentation-only correction does not change that source snapshot. M005 remains mechanized and pending eligible independent mathematical review. M006's documented-limitation route was approved by the Project Maintainer on 2026-12-29.

## Phase 04 exact-head verification

The integrated Phase 04 source uses `ExactDynamicCompatibility` explicitly in operational type-test/cast cases. `acceptedRefinementValidationDerivesRuntimeRefinement` constructs the object-level refinement judgment from accepted `RuntimeDescriptorFor` provenance plus context, type-formation and payload-typing premises; `acceptedRefinementValidationProducesTypedEvidence` builds the evidence typing result without assuming an independent runtime-refinement derivation. These results are scoped to immutable package values. The latest PR #11 code snapshot before this README update is `ce87ed9828ee3c86466724352e85108eddb3f7d4`; it passed Phase 04 Lean #53291691837, Phase 03/02/01 regressions #53291691818/#53291691927/#53291691803, docs #53291691909 and audit #53291691805. Host dependencies for both direct bridge theorems are `propext`, `Classical.choice`, `Quot.sound`. General M007 soundness, arbitrary dependent-index unification, and the maintainer's M008 policy disposition remain open.
