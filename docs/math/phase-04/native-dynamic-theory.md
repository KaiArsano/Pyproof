# Phase 04 — Native dynamic type theory

| Field | Value |
|---|---|
| Document ID | SPEC-PYP-USDT-PHASE04-001 |
| Version | 0.7.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | First-class dynamic values, exact runtime descriptors, casts, evidence, and the state-independent immutable fragment |
| Created | 2026-12-28 |
| Updated | 2027-01-02 |
| Dependency | Phase 03 STT/HOL submission; Phase 05 state/alias semantics not yet available |

## 1. Purpose and disposition

Phase 04 gives dynamic values an internal type-theoretic representation. A dynamic value is not merely an external boundary or a synonym for a universal top type. It is a package that retains the declared type of its payload, exposes an inspectable descriptor, and supports explicit tests, partial casts, and evidence-backed refinement.

**Disposition: Provisional formalization submitted for review. Phase 04 is not Accepted or Conditionally Accepted.** The current artifact addresses the state-independent immutable-value fragment. It does not claim mutation-safe refinement, complete dependent-index precision, a full dynamic soundness theorem, or gradual typing.

Phases 00–02 have been confirmed complete and reviewed by the Project Maintainer. Phase 03 PR #10 remains In Review pending eligible independent mathematical review. Phase 03 must be accepted before Phase 04's final integration and acceptance; stale Phase 02 report labels are not treated as a blocker.

## 2. Core design

### 2.1 First-class dynamic package

For a type (A) and a value (v:A), the package constructor is written:

[
\operatorname{pack}(A,v):\mathsf{Dyn}.
]

In the shared syntax this is `Expr.dynamicPack A v`, with a typing rule requiring:
- a well-formed local context;
- a derivation that (A:\mathsf{Type}_i);
- a derivation that (v:A).

The package retains (A) rather than erasing it. It is a value constructor in the common AST and can hold any type admitted by the calculus, including dependent/indexed types and function types.

This is not a universal top type rule. There is no general subtyping rule (mathsf{Dyn}<:A), nor an implicit coercion from (mathsf{Dyn}) to an arbitrary target type.

### 2.2 Runtime descriptor and identity

`Expr.descriptorOf value` inspects a syntactic dynamic value. For a package `dynamicPack A v`, the descriptor expression is tied to that exact package expression. The `RuntimeDescriptorFor` relation records:

[
\operatorname{descriptorOf}(\operatorname{pack}(A,v))
\rightsquigarrow (\operatorname{pack}(A,v),A).
]

The descriptor does not discard the declared type or silently widen it. Descriptor equality is package-sensitive: a descriptor is evidence about the package from which it was obtained, not a reusable proof for any unrelated value.

The state-independent model intentionally has no heap object identity, pointer identity, alias graph, descriptor invalidation, or mutation. Those require Phase 05.

### 2.3 Tests return Boolean data

A general dynamic type test has the form:

[
\operatorname{isType}(d,A):\mathsf{Bool}.
]

For a well-formed package storing declared type (B), it returns `true` exactly when (B=A), and `false` when (B\ne A). A value that is not a valid dynamic package yields `invalidDescriptor`.

The exact built-in test uses the explicit `BuiltinTypeTag` vocabulary. The current mapping covers Boolean, integer, and named global types. The string tag is reserved but CoreSyntax does not yet provide a primitive String type. In particular:

[
\operatorname{tag}(\mathsf{Bool})\ne
\operatorname{tag}(\mathsf{Int}).
]

A successful Boolean observation is still a Boolean value. It is not a proof term, runtime refinement certificate, or derivation in `Derives`. No inference rule converts `true` from a type test into an arbitrary proposition.

### 2.4 Casts and failure

A dynamic cast has the form:

[
\operatorname{cast}(\operatorname{pack}(B,v),A).
]

For syntactic values in the state-independent fragment:

| Condition | Runtime result |
|---|---|
| (B=A) | `RuntimeResult.value v` |
| (B\ne A) | `RuntimeResult.dynamicFailure .failedCast` |
| Subject is not a valid dynamic package | `RuntimeResult.dynamicFailure .invalidDescriptor` |

The typing rule gives the cast expression the requested target type because the expression is partial: failure is represented in `RuntimeResult`, not by pretending that a failed cast returned a value of the target type. The success theorem records that a value result requires exact equality of the stored and requested type expressions.

A successful cast is still an execution result. It does not by itself create a proof term in the logic or discharge a theorem about unrelated values.

## 3. Exact compatibility policy and graduality boundary

The Phase 04 base proposal defines dynamic compatibility as exact equality of the stored and requested type expressions:

[
A\approx_{\mathrm{dyn}}B
\quad\text{iff}\quad A=B.
]

The Lean definition is `ExactDynamicCompatibility`. It is reflexive, symmetric, and transitive. The dynamic evaluation constructors for general type tests and casts use this named relation (and its negation) directly, rather than duplicating raw equality premises. The compatibility relation is deliberately separate from:
- gradual precision;
- gradual consistency;
- unknown-type consistency;
- cast insertion or blame semantics;
- static/dynamic gradual guarantees.

The existing ADR-PYP-002 recommendation to treat gradual typing as a possible optional extension is still **Pending**. This Phase 04 submission does not approve that ADR or adopt gradual guarantees. It keeps first-class dynamic values mandatory while making no claim that a gradual extension has been proved.

The exact relation is intentionally conservative. Type aliases, definitional conversion, and normalization are not expanded here; Phase 06 must define the conversion boundary before descriptor matching can claim alias-insensitive equivalence.

## 4. Evidence-backed refinement

### 4.1 Runtime refinement premise

The object-level `runtimeRefinement` judgment is generated only for a syntactic package with:
- a derivation of the payload at its declared type;
- a well-formed declared type;
- a syntactic-value certificate for the payload;
- a typing derivation for the package;
- a typing derivation for the descriptor of that same package.

The result binds the exact package, descriptor, and declared type. It cannot be obtained from a Boolean result alone.

### 4.2 Evidence token

A proof-relevant token has type:

[
\mathsf{Evidence}(d,A)
]

where (d) is the exact dynamic subject and (A) is the proposed refinement target. The token rule requires a `runtimeRefinement` derivation, a dynamic typing derivation for the subject, a descriptor typing derivation, and syntactic-value certificates.

An `evidenceValidity` judgment requires both the runtime-refinement premise and the evidence-token typing derivation. A `refinedTyping` judgment is then available only for the corresponding target-typed dynamic cast, and only through that evidence-validity judgment.

The theorem `acceptedRefinementProducesTypedEvidence` proves that when a `RefinementValidation` result is accepted, and the corresponding context, runtime-refinement, subject/descriptor typing, and evidence-type formation premises are derivable, the returned evidence-token expression is derivable at `Evidence(subject,target)`. The theorem requires the explicit runtime-refinement derivation; it does not derive runtime evidence from a Boolean type test. The direct bridge theorem `acceptedRefinementValidationDerivesRuntimeRefinement` proves that, for the exact immutable package/descriptor pair, an accepted `RefinementValidation` result (hence `RuntimeDescriptorFor` provenance), together with context well-formedness, declared-type formation and payload typing, yields the object-level `runtimeRefinement` judgment. `acceptedRefinementValidationProducesTypedEvidence` then derives the typing of the evidence-token result without taking `Derives runtimeRefinement` as an independent premise. These are state-independent results only. The inversion theorems in `Phase04Dynamic.lean` make the remaining evidence dependencies explicit:
- `evidenceValidityRequiresRuntimeRefinement`;
- `refinedTypingRequiresRuntimeEvidence`;
The `RefinementValidation.accepted` and `RefinementValidation.rejected` constructors encode the provenance premise and its negation directly in the relation.

Consequently, an observed Boolean `true`, a descriptor expression with no package provenance, or an arbitrary user-constructed token cannot be treated as a refinement proof.

### 4.3 Failure of refinement validation

The `RefinementValidation` relation accepts a token only when `RuntimeDescriptorFor` relates the descriptor to the same subject and target. If provenance does not match, the explicit result is `dynamicFailure .failedRefinement`. This is independent of cast failure (`failedCast`) and malformed descriptor failure (`invalidDescriptor`).

## 5. Interaction with dependent and higher-order types

The package constructor accepts the general `TypeExpr` grammar. The stored type can therefore be:
- a simple type such as `Bool`, `Int`, or `Nat`;
- a dependent vector type whose length is represented by an expression;
- a dependent identity or indexed type;
- a dependent product or sum;
- a function type with a dependent codomain.

A lambda is a syntactic value and a Pi-typed function can be packed as a dynamic value. An exact cast back to its stored Pi type returns the lambda value; ordinary application typing then governs its use.

For indexed values, the descriptor preserves the full type expression, including its index expression. The current base relation requires exact equality of that whole type expression. It does not solve unknown indices, widen indexed families, or prove an index-unification algorithm. This is a deliberate boundary, not a claim that partially known dependent indices are fully solved. The richer unknown-index interaction remains an open Phase 04 theorem/design obligation and must not be advertised as complete.

### 5.1 Bounded descriptor-pattern matching

The Lean module adds a separate `DynamicTypePattern` language so an unknown index is not confused with an ordinary object-language variable. It supports:
- `exact A`, which matches only the exact type expression (A);
- `vectorIndex A`, which matches `Vector A length` for any one whole length expression and returns that expression as the binding.

`dynamicTypePatternMatchSound` proves that every successful match reconstructs the original `TypeExpr` when the binding is instantiated. This is a structural descriptor-pattern result only. It does not implement unification, casts, evidence production, nested pattern holes, partially known element types, multiple unknown indices, or a gradual precision/consistency relation. General dependent-index solving remains open.

## 6. State-independent scope and Phase 05 boundary

The current operational relation applies only to syntactic values and immutable packages. It models:
- descriptor inspection;
- exact dynamic type tests;
- exact built-in type tests;
- casts with explicit success and failure outcomes;
- evidence validation with provenance success/failure.

It does **not** model:
- mutable heap locations or object references;
- aliasing and updates through aliases;
- mutation after a descriptor has been read;
- stale evidence invalidation across state transitions;
- callbacks, exceptions beyond the stated dynamic failure cases, concurrency, or arbitrary effectful operations;
- preservation across heap transitions.

A variable rebinding is not treated as changing the declared type of an existing package. Any claim that evidence remains valid after mutation or through aliases belongs to Phase 05/07 and is not included here.

## 7. Theorem and requirement crosswalk

| Plan item | Artifact | Evidence and current result |
|---|---|---|
| First-class dynamic values | `phase04DynamicTypeFormation`, `phase04DynamicPackageTyping` | Object-level package formation and typing rules in the shared `Derives` relation |
| Descriptor inspection and identity | `phase04DescriptorTypeFormation`, `phase04DescriptorInspectionTyping`, `RuntimeDescriptorFor` | Descriptor tied to a syntactic package; no mutable object identity claim |
| Runtime type test | `phase04DynamicTypeTestTyping`, `DynamicEvaluation.typeTestMatches/typeTestDoesNotMatch` | Returns Bool; positive test has exact-equality inversion theorem, not a proof term |
| Built-in tests | `builtinTagOfType`, `phase04ExactBuiltinTypeTestTyping` | Bool/Int/global tags; Boolean and integer tags are distinct; String remains reserved |
| Cast and failure | `phase04DynamicCastTyping`, `DynamicEvaluation.castMatches/castDoesNotMatch/castInvalidDescriptor` | Partial result semantics; successful cast implies exact descriptor equality |
| Immutable refinement | `phase04RuntimeRefinement`, `phase04EvidenceTokenTyping`, `phase04EvidenceValidity`, `phase04RefinedTyping`, `successfulCastPreservesTyping`, `acceptedRefinementProducesTypedEvidence`, `acceptedRefinementValidationDerivesRuntimeRefinement`, `acceptedRefinementValidationProducesTypedEvidence` | The successful-cast preservation theorem takes context well-formedness, declared-type formation, payload typing, and successful exact-match evaluation. The evidence theorem requires explicit valid refinement and evidence-typing premises. Lean 4.37.0 exact-head CI passes. General M007 progress/preservation/soundness remains open |
| Compatibility | `ExactDynamicCompatibility` | Exact equality relation proved reflexive/symmetric/transitive and used directly in operational type-test/cast match and mismatch premises; no gradual guarantee or separate consistency relation is adopted |
| Dependent/indexed interaction | General `TypeExpr` package parameter; `DynamicTypePattern.vectorIndex`; `dynamicTypePatternMatchSound` | Full declared index is retained; one whole vector-length expression may be bound and reconstructed soundly. Nested/partial indices, multiple unknowns, unification, and integrated cast/evidence matching remain open |
| Higher-order interaction | General Pi/lambda syntax and typing | Pi-typed lambdas may be packaged and exactly cast; no alias or mutation theorem |
| Failure semantics | `RuntimeResult` outcomes | `failedCast`, `invalidDescriptor`, and `failedRefinement` are distinct |

## 8. Proof status

- **USDT-M007 — In progress.** The checked results include successful-cast typing preservation, bounded vector-index pattern reconstruction, and a direct accepted-validation-to-runtime-refinement/evidence bridge for immutable packages. This closes the identified missing bridge for that fragment but does not establish general dynamic progress/preservation/soundness, a total dependent-index solver, or safety for mutable state.
- **USDT-M008 — In progress.** The base relation is exact descriptor equality and has reflexivity, symmetry, and transitivity results. No gradual precision/consistency relation or gradual guarantee is adopted. Project Maintainer disposition of ADR-PYP-005 and the exact compatibility scope remains pending; ADR-PYP-002 remains pending.
- Phase 05 state-sensitive safety and Phase 07 integrated soundness/consistency remain outstanding.
- Phase 06 conversion/normalization is needed before claims about aliases, definitional equality, and descriptor canonicalization.
- Phase 03 independent review and acceptance remain prerequisites for Phase 04 final integration and acceptance; Phases 00–02 completion and maintainer review are confirmed.

## 9. Acceptance decision

**Phase 04: In Review — not Accepted and not Conditionally Accepted.**

The state-independent specification and formalization are submitted for technical review. Exact-head CI passes on the current code snapshot. Acceptance still requires eligible independent mathematical review of the rules and proof obligations, maintainer disposition of ADR-PYP-005, Phase 03 acceptance, completion or accepted scoping of the remaining M007/M008 obligations, and explicit Project Maintainer approval.

## 10. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial native dynamic value, descriptor, cast, exact compatibility, evidence, failure, and state-independent boundary specification |
| 0.2.0 | 2027-01-02 | Corrected the Phase 00–02 entry-gate status and documented the targeted successful-cast typing-preservation theorem |
| 0.3.0 | 2027-01-02 | Recorded exact-head CI success and the theorem's true premises and Lean host dependencies |
| 0.4.0 | 2027-01-02 | Added a bounded dependent-vector descriptor pattern and typed accepted-refinement result; clarified that full index solving and general dynamic soundness remain open |
| 0.5.0 | 2027-01-02 | Added the direct immutable validation-to-refinement/evidence bridge and made operational rules use `ExactDynamicCompatibility` |
| 0.6.0 | 2027-01-02 | Updated the final PR #11 exact-head verification snapshot and workflow references |
| 0.7.0 | 2027-01-02 | Synchronized specification verification metadata to the latest passing exact-head snapshot |
