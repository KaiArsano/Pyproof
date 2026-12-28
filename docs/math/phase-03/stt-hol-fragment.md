# Phase 03 — STT and higher-order logic integration

| Field | Value |
|---|---|
| Document ID | SPEC-PYP-USDT-PHASE03-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Selected simple type theory / higher-order logic fragment, its inclusion in USDT, logical assumptions, and theorem boundaries |
| Created | 2026-12-28 |
| Updated | 2026-12-28 |
| Baseline commit | 5124988a9e77da2c6a4c57d952942a4bc86c2701 |

## 1. Purpose and disposition

Phase 03 equips the one shared USDT syntax and judgment relation with a selected simple-type-theoretic and higher-order logical fragment. It must not create an independent HOL kernel. A source fragment is represented as a certified sublanguage of the shared syntax, and its terms are checked by the common typing relation.

**Disposition: rule specification and initial Lean inclusion artifact submitted for review. Phase 03 is not Accepted or Conditionally Accepted.** The object-level propositional rules and their principal proof-term constructors have been added to the common `Derives` relation. The Lean inclusion certificate is deliberately narrower than a complete derivation-preserving translation from an independently specified source calculus; this limitation is recorded under M005. Conservativity is not proved; its exact boundary is recorded under M006.

The Phase 02 repository gate currently says Phase 02 is not accepted and records M002/M003/M004/M017/M018/M021 as open or in progress. This submission proceeds on the Project Maintainer's instruction that Phases 00–02 are complete, but it does not overwrite or silently reinterpret that still-open Phase 02 gate. Accordingly, the Phase 03 rules are provisional until the Phase 02 entry record and required theorem obligations are reconciled.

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

The initial atoms include declared type names and the initial built-in `Bool`, `Int`, and `Nat` types. Further atoms enter through well-formed global declarations; an undeclared name is not an atom by mere spelling.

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

Universal quantification reuses the Phase 02 impredicative `Π`-into-`Prop` policy. This specification does not introduce a second impredicative rule. Existential quantification is a proposition constructor; it is not identified with the data-valued `Σ` type.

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

The source fragment is represented by the `STTTypeFragment` predicate over the shared context-indexed `TypeExpr` syntax. The translation is the identity inclusion:

[
\llbracket A\rrbracket=A,
\qquad
\llbracket t\rrbracket=t.
]

In particular:
- a source function type maps to a non-dependent `Π` type;
- a source product maps to a non-dependent `Σ` type;
- logical constructors map to the matching shared `TypeExpr` constructors;
- proof terms map to the matching shared `Expr` constructors;
- source variables retain their de Bruijn indices and context depth.

The proof artifact records a source-fragment type certificate and a common `Derives` typing derivation, then proves that the identity embedding preserves that derivation. This is a precise inclusion result for the *already represented common derivations*. It is not yet a source-to-target theorem for an independent STT derivation calculus. Therefore M005 remains **In progress** pending an independent source derivation system and a non-circular induction that maps each source rule to a target rule.

The shared rule system itself adds Phase 03 formation and typing constructors for the proposition fragment. No additional Lean type theory or proof kernel is introduced.

## 7. Conservativity: exact result and limitation

No conservativity or reflection theorem is claimed.

The current result establishes only that a derivation already represented in the selected shared-AST fragment remains a derivation under the identity inclusion. It does **not** establish that adding the Phase 03 logical constructors or other USDT features cannot prove new propositions expressible in an earlier DTT-only fragment. That stronger claim requires:
- a precisely frozen source and target language;
- a conversion/normalization theorem for the relevant fragment (Phase 06);
- integrated logical and universe consistency/admissibility results (Phase 07 and unresolved Phase 02 obligations);
- an explicit account of the added Prop rules and their elimination restrictions;
- an independent conservativity argument or a counter-result.

This is the documented limitation required by the Phase Acceptance Criteria. M006 remains In progress as a theorem obligation; there is no counterexample or conservativity proof in this submission.

## 8. Theorem and requirement crosswalk

| Plan item | Artifact / rule | Evidence class | Result and limitation |
|---|---|---|---|
| Non-dependent functions/products | `TypeExpr.pi/sigma` with weakened constant codomain; `STTTypeFragment.function/product` | Formal specification and Lean type-level predicate | Defined as abbreviations; no separate constructors |
| Higher-order functions/quantification | Common Π/application plus `universal` formation/introduction/elimination | Object-level inference rules | Function-domain quantification is admitted; no independent source system proof |
| Prop/Bool relationship | Phase 03 Prop formation vs Phase 02 Bool data rules | Object-level inference rules | Explicit separation; no implicit coercion |
| Classical status | Logical assumption register and ADR-PYP-004 | Decision proposal | Intuitionistic base; no classical axiom adopted |
| Equality/extensionality | Prop equality with J; distinct Type identity; no funext/propext/UIP | Object-level rules and specification | Intensional equality only |
| Embedding/preservation | `Phase03STT.sttEmbeddingPreservesTyping` | Mechanized same-AST inclusion theorem | Conditional inclusion; M005 not complete |
| Conservativity | Section 7 and open M006 | Explicit limitation | No proof or counter-result claimed |

## 9. Assumptions, exclusions, dependencies, and risks

- The universe policy and impredicative Π-into-Prop rule depend on pending ADR-PYP-003 and open Phase 02 obligations.
- The selected STT/HOL fragment is intentionally intuitionistic and intensional.
- No choice, excluded middle, extensionality, proof irrelevance, UIP/K, or equality reflection is silently included.
- No unrestricted Prop elimination into Type is included.
- Full conversion, normalization, confluence, and decidability belong to Phase 06.
- Integrated logical consistency and soundness belong to Phase 07.
- General weakening/substitution and universe/inductive admissibility remain separate open Phase 02 obligations.
- A successful Lean build checks only the named declarations under Lean 4.37.0; it is not independent mathematical review or proof of calculus consistency.

## 10. Acceptance decision

**Phase 03: In Review; not Accepted and not Conditionally Accepted.**

The phase-specific rules, specification, assumption policy, and initial inclusion artifact are submitted. Acceptance remains gated by reconciliation of the Phase 02 entry foundation; a strengthened M005 source-derivation preservation proof; a conservativity proof or maintainer-accepted exact limitation under M006; any adopted classical-extension result under M020 (none is adopted in this base); eligible independent mathematical review; and the Project Maintainer's explicit decision.

## 11. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial Phase 03 STT/HOL fragment, propositional rules, identity inclusion, assumption policy, and explicit conservativity boundary |
