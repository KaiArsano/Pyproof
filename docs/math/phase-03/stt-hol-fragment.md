# Phase 03 — STT and higher-order logic integration

| Field | Value |
|---|---|
| Document ID | SPEC-PYP-USDT-PHASE03-001 |
| Version | 0.3.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Selected simple type theory / higher-order logic fragment, its inclusion in USDT, logical assumptions, and theorem boundaries |
| Created | 2026-12-28 |
| Updated | 2026-12-29 |
| Baseline commit | 5124988a9e77da2c6a4c57d952942a4bc86c2701 |

## 1. Purpose and disposition

Phase 03 equips the one shared USDT syntax and judgment framework with a selected simple-type-theoretic and higher-order logical fragment. It does not create a second syntax tree or product kernel. The source fragment has its own inductively generated formation and typing relation, STTDerives, over the shared context-indexed AST and judgment indices. This keeps the syntax unified while making source derivations independent from target Derives typing derivations.

**Disposition: corrected source calculus and mechanized preservation artifact submitted for review. Phase 03 is not Accepted or Conditionally Accepted.** The object-level propositional rules remain in the common `Derives` relation. `SourceSTT.lean` now defines independent source formation and typing derivations, and `sttEmbeddingPreservesDerivations` proves preservation by induction over those source constructors. The translation is identity because source and target deliberately share the AST; no target typing derivation is supplied as a source premise. The conservativity limitation is documented under M006 and has been approved by the Project Maintainer as the project's selected scope.

The Project Maintainer has confirmed that Phases 00, 01, and 02 are complete and reviewed. That maintainer decision satisfies the Phase 03 entry foundation for this review. Older Phase 02 report and proof-register fields that still say In Review or In progress are historical metadata requiring synchronization; they are not a Phase 03 entry blocker and are not reopened by this submission.

## 2. Selected fragment

The selected fragment is an **intensional, intuitionistic, Church-style higher-order simple type theory** embedded in the common language. It supports quantification over arbitrary well-formed data types, including function types, but does not assume function extensionality or classical principles. This is a deliberately explicit base choice; an extensional or classical variant would be a separately named extension with its own assumptions and proof obligations.

### 2.1 Simple types and non-dependent constructions

Let (A,B) be types in the same context. A non-dependent function type is the dependent product whose codomain is the weakening of (B):

[
A\to B \;:=\; \Pi(x:A).\operatorname{wk}(B).
]

A non-dependent product type is the dependent sum whose codomain is the weakening of (B):

[
A\times B \;:=\; \Sigma(x:A).\operatorname{wk}(B).
]

The binder is semantically unused in the codomain. These are abbreviations over the existing `TypeExpr.pi` and `TypeExpr.sigma` constructors, not new type formers or kernels. Higher-order functions arise because a function type may itself occur as a domain or codomain, and quantification may range over such function types.

The source calculus includes declared global type names and the built-in `Bool` and `Int` data types. Global names are admitted only through the source `globalType` rule and `TypeNameLookup`; their actual sort is checked by the derivation relation. `Nat`, `String`, and the remaining DTT/dynamic constructors are not part of this selected STT source fragment in this revision.

## 3. Propositions, Boolean data, and proof terms

### 3.1 Prop/Bool separation

`Prop` is a sort of propositions. `Bool : Type₀` is a data type with values `true` and `false`. A Boolean expression is not a proposition, and neither Boolean literal is a proof. There is no implicit coercion

[
\mathsf{Bool}\longrightarrow\mathsf{Prop}.
]

A proposition about a Boolean value must be constructed explicitly, for example by a proposition-valued equality to `true`. This preserves the difference between computing a Boolean result and proving a proposition. The Phase 03 rules never treat a successful Boolean test as proof evidence.

### 3.2 Proposition constructors

The common type-expression syntax supplies these proposition constructors:

| Constructor | Interpretation |
|---|---|
| `truth` | Truth, \(\top\) |
| `falsity` | Falsity, \(\bot\) |
| `conjunction P Q` | \(P\land Q\) |
| `disjunction P Q` | \(P\lor Q\) |
| `implication P Q` | \(P\Rightarrow Q\) |
| `equivalence P Q` | \(P\Leftrightarrow Q\) |
| `universal A P` | \(\forall x:A.\,P(x)\) |
| `existential A P` | \(\exists x:A.\,P(x)\) |
| `propositionalEquality A a b` | \(a =_A b\), as a proposition |

A proposition is well formed only when its sub-propositions are formed in `Prop`. A quantified predicate is checked under a context extended by a value of its domain.

### 3.3 Quantifiers and impredicativity

The quantifier domain must be data-valued:

[
\frac{\Gamma\vdash A:\mathsf{Type}_i
\qquad \Gamma,x:A\vdash P:\mathsf{Prop}}
{\Gamma\vdash \forall x:A.P:\mathsf{Prop}}
\qquad
\frac{\Gamma\vdash A:\mathsf{Type}_i
\qquad \Gamma,x:A\vdash P:\mathsf{Prop}}
{\Gamma\vdash \exists x:A.P:\mathsf{Prop}}.
]

Universal quantification follows the Phase 02 impredicative `Π`-into-`Prop` sort policy: a Type-valued domain and a Prop-valued predicate produce a proposition. The shared AST retains a distinct `universal` constructor and a corresponding source/target typing rule; the rule has the same sort-closure policy as impredicative Π, rather than being definitionally identified with `pi`. Existential quantification is a proposition constructor; it is not identified with the data-valued `Σ` type.

No quantifier over a proposition-as-data is introduced. The exact universe hierarchy remains subject to ADR-PYP-003 and its Phase 02 obligations.

### 3.4 Introduction and elimination

The object-level relation includes:
- Truth introduction and Prop-valued Truth elimination.
- Conjunction introduction by a proof pair and elimination by projections.
- Disjunction introduction by left/right injections and elimination by two proof branches.
- Implication introduction by abstraction and elimination by application.
- Equivalence introduction by a pair of implications and elimination by projections.
- Universal introduction by abstraction and elimination by application.
- Existential introduction by a witness/proof pair and elimination through the existing dependent-pair elimination construction, with a Prop-valued motive.
- Falsity elimination into a proposition.

The existential and Falsity rules deliberately prohibit elimination from an arbitrary proof of `Prop` into an arbitrary data type in `Type_i`. No unrestricted Prop-to-Type elimination is added by Phase 03.

The term reductions for Truth and disjunction are recorded in the existing one-step computation relation. Existential elimination uses the already specified pair/projection and beta reductions; equality elimination uses the existing J computation rule. A reduction relation is not a normalization or confluence theorem.

## 4. Equality and extensionality policy

The common syntax contains two distinct equality notions:

1. `identity A a b` is the Type-valued dependent identity type from Phase 02.
2. `propositionalEquality A a b` is a Prop-valued equality predicate for the selected HOL fragment.

The latter has reflexivity and a J-style eliminator, with its motive restricted to `Prop`. Definitional equality remains the conversion relation assigned to Phase 06; it is not either equality proposition.

The base fragment does **not** assume:
- function extensionality;
- propositional extensionality;
- proof irrelevance;
- UIP/K;
- equality reflection.

Consequently, extensionally equal functions are not identified merely because they agree at every argument. Any extension that adopts such an identification must name the axiom or rule, update the assumption register, and prove the corresponding soundness/consistency obligations.

## 5. Classical-principle policy

The base fragment is intuitionistic. In particular:
- excluded middle is not a rule and is not an assumption;
- choice is not a rule and is not an assumption;
- double-negation elimination is not added;
- classical reasoning may be explored only as a named extension, with its assumptions and dependent theorem obligations listed separately.

The logical-assumption register in `formalization/lean/PyProof/Phase03STT.lean` records excluded middle and choice as optional named-extension candidates, and function extensionality, propositional extensionality, proof irrelevance, and UIP/K as not adopted. The register is policy metadata; it does not insert Lean axioms into the object calculus.

Lean's built-in axiom dependencies reported for earlier research theorems (such as `propext`, `Classical.choice`, and `Quot.sound`) belong to the host proof assistant's trust record. They must not be described as USDT object-language principles.

## 6. Embedding into the unified calculus

The source fragment uses the common context-indexed `TypeExpr` and `Expr` AST. Its syntax classifiers are split by sort:

- `STTDataTypeFragment` describes the selected data types, including declared atoms, Bool, Int, non-dependent Π, and non-dependent Σ.
- `STTPropositionFragment` describes Truth, Falsity, the logical connectives, Type-domain quantification with Prop-valued predicates, and Prop-valued equality over a data carrier.
- `STTTypeFragment` combines the data and proposition classifiers. These classifiers describe permitted syntax shapes; by themselves they do not prove declaration lookup, sort formation, or endpoint typing. Those requirements are enforced by `STTDerives`.

`STTDerives` is an independent inductive source formation/typing relation. Its typing constructors take source `STTDerives` premises, not target `Derives` typing proofs. The only target-side boundary premise is a validated global environment (`Derives (.environmentWF environment)`) used to establish the empty source context. Local contexts, type formation, term typing, proof introduction/elimination, and source computation are independently represented.

`STTTermFragment` identifies terms that have a source STT typing derivation. The type and term translations are identity functions because the fragment is represented over the same AST:

\[
\llbracket A\rrbracket=A,
\qquad
\llbracket t\rrbracket=t.
\]

`sttEmbeddingPreservesDerivations` proves, by induction over every `STTDerives` constructor, that a source judgment maps to the corresponding target `Derives` judgment. `sttEmbeddingPreservesTyping` is the typing specialization. `sttEmbeddingPreservesComputation` separately preserves the source Truth/disjunction computation steps represented in `STTComputation`.

This is no longer the previous conditional wrapper: a target typing derivation is not a field of the source derivation and is not an input to the preservation theorem. The Lean 4.37.0 Phase 03 workflow passed for code snapshot `2abb2d7b6a55b6f21be454c4ea57340ca46e7c6a` (run [#52464016097](https://github.com/KaiArsano/Pyproof/actions/runs/52464016097)). The named preservation theorem reports Lean host dependencies `propext`, `Classical.choice`, and `Quot.sound`; these arise in the host proof-assistant trust boundary and are not object-language axioms of the STT calculus.

## 7. Conservativity: exact result and limitation

No conservativity or reflection theorem is claimed.

The M005 result now establishes derivation preservation for the independently generated source STT/HOL derivations. It does **not** establish conservativity: it does not show that adding the Phase 03 logical constructors or other USDT features cannot prove new propositions expressible in a frozen earlier DTT-only fragment. A stronger conservativity theorem would require:
- a precisely frozen source and target comparison language;
- a conversion/normalization theorem for the relevant fragment (Phase 06);
- integrated logical and universe admissibility results under the selected foundation (Phase 07);
- an explicit account of the added Prop rules and their elimination restrictions;
- an independent conservativity argument or a counter-result.

This is the documented-limitation route explicitly allowed by the Phase Acceptance Criteria. **The Project Maintainer approved this exact M006 scope and limitation on 2026-12-29.** M006 is therefore conditionally satisfied by the documented-limitation route; it is not a conservativity or reflection theorem. No counterexample or conservativity proof is claimed. The restriction is that neither this phase nor downstream documentation may claim conservativity without a separate theorem and review.

## 8. Theorem and requirement crosswalk

| Plan item | Artifact / rule | Evidence class | Result and limitation |
|---|---|---|---|
| Non-dependent functions/products | `TypeExpr.pi/sigma` with weakened constant codomain; `STTDataTypeFragment.function/product` | Formal specification and Lean type-level predicate | Defined as abbreviations; no separate constructors |
| Higher-order functions/quantification | Non-dependent Π/Σ plus `universal`/`existential`; `STTDerives` formation and typing rules | Independent source derivations and target rule mappings | Function-domain quantification is admitted; source typing preservation is proved by induction |
| Prop/Bool relationship | Phase 03 Prop formation vs Phase 02 Bool data rules | Object-level inference rules | Explicit separation; no implicit coercion |
| Classical status | Logical assumption register and ADR-PYP-004 | Decision proposal | Intuitionistic base; no classical axiom adopted |
| Equality/extensionality | Prop equality with J; distinct Type identity; no funext/propext/UIP | Object-level rules and specification | Intensional equality only |
| Embedding/preservation | `SourceSTT.STTDerives`, `sttEmbeddingPreservesDerivations`, `sttEmbeddingPreservesTyping` | Lean 4.37.0 mechanized metatheory; source induction over all constructors | Independent source derivation system and non-circular same-AST preservation proved; independent review pending |
| Conservativity | Section 7 and open M006 | Explicit limitation | No proof or counter-result claimed |

## 9. Assumptions, exclusions, dependencies, and risks

- The universe policy and impredicative Π-into-Prop rule use the Phase 02 selected hierarchy; ADR-PYP-003 remains a separate governance record requiring maintainer disposition.
- The selected STT/HOL fragment is intentionally intuitionistic and intensional.
- No choice, excluded middle, extensionality, proof irrelevance, UIP/K, or equality reflection is silently included.
- No unrestricted Prop elimination into Type is included.
- Full conversion, normalization, confluence, and decidability belong to Phase 06.
- Integrated logical consistency and soundness belong to Phase 07.
- The Project Maintainer's Phase 00–02 completion/review decision is authoritative for entry. Any remaining legacy status labels in older reports/registers are documentation synchronization items, not Phase 03 entry blockers.
- A successful Lean build checks only the named declarations under Lean 4.37.0; it is not independent mathematical review or proof of calculus consistency.

## 10. Acceptance decision

**Phase 03: In Review; not Accepted and not Conditionally Accepted.**

The Project Maintainer has approved ADR-PYP-004 v0.2.0 and the exact documented-limitation route for M006 on 2026-12-29. These governance decisions settle the base logical policy and M006's bounded claim; they do not constitute independent verification of M005. **Phase 03 remains In Review, not Accepted**, because the mandatory eligible independent mathematical review of the exact source/target rule mapping and axiom report is still outstanding. No classical extension is adopted, so no extension-soundness theorem is due for this base fragment. The maintainer-confirmed Phase 00–02 entry foundation is satisfied; stale historical labels are synchronization work only.

## 11. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial Phase 03 STT/HOL fragment, propositional rules, identity inclusion, assumption policy, and explicit conservativity boundary |
| 0.2.0 | 2026-12-29 | Added independent `STTDerives`, sort-disciplined source classifiers, rule-by-rule typing/derivation preservation, source computation preservation, and maintainer-confirmed Phase 00–02 entry synchronization |
| 0.3.0 | 2026-12-29 | Recorded Project Maintainer approval of ADR-PYP-004 and M006's documented-limitation route; retained the independent-review gate for Phase 03 acceptance |
