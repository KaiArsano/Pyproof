# Phase 01 — Unified syntax and judgments

| Field | Value |
|---|---|
| Document ID | SPEC-PYP-USDT-PHASE01-001 |
| Version | 0.2.2 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Shared syntax, contexts, declarations, judgment interfaces, structural formation rules, and Phase 01 proof obligations |
| Created | 2026-12-16 |
| Updated | 2026-12-27 |
| Baseline commit | f4169d5b2416815ba300151916c67b67a80d2563 |

## 1. Objective and scope

Phase 01 specifies one syntax and one judgment vocabulary for USDT. The same syntax, local contexts, global declaration environment, and ordinary typing relation must host simple-type-theoretic, dependent-type-theoretic, propositional, and dynamic constructs. A construct is not a separate kernel merely because its formation or operational rules are supplied in a later phase.

This specification supersedes the provisional Phase 01 draft prepared on the closed, unmerged PR #5 branch. This revision includes context-indexed well-formedness, declaration formation and environment extension, explicit namespace-sensitive global declaration lookup, and a pinned Lean research artifact with a syntactic-value boundary.

**Disposition: unified syntax and structural judgment interface prepared; maintainer acceptance pending.** The judgment predicates in this phase are interfaces. Their complete inference rules are allocated to the phases identified in the rule inventory. This document does not claim those later rules have already been defined or proved.

Phase 01 does not select a universe hierarchy, settle the exact STT/HOL fragment, make gradual typing mandatory, define full dynamic semantics, define a heap, or prove type safety. Those choices are explicitly assigned to later phases and open decisions.

## 2. Design invariants

1. One mutually scoped type-expression/term-expression grammar and one context discipline are used throughout.
2. A non-dependent function type is a dependent product whose codomain does not use the newly bound variable. No separate STT function kernel is introduced.
3. Dependent products, dependent pairs, and identity types are native constructors in the shared grammar.
4. Propositions and proof terms use the same syntax and ordinary typing framework. A proof term is an expression whose type is recognized by the proposition judgment; Phase 03 fixes the logical interpretation.
5. Dynamic values, descriptors, tests, casts, and evidence are present in the grammar from the start. Their semantic and typing rules are not inferred from their syntax.
6. Local variables use de Bruijn indices in the formal representation. Binder names are source/debugging hints only and do not determine binding.
7. Global type names and global term names occupy explicit namespaces, are resolved by distinct lookup relations, and are introduced by declarations in a checked environment.
8. Definitional equality, propositional identity/equality, logical equivalence, dynamic compatibility, runtime refinement, and logical consistency are distinct notions.
9. An observation or descriptor is not a proof term. Refined typing may consume only separately validated runtime evidence.
10. Python source correspondence is recorded at the binding/lowering boundary. The initial source subset does not imply that mutation, aliasing, descriptors, reflection, native extensions, generators, async, or concurrency are modelled.

## 3. Sort and type-expression grammar

Let names range over source identifiers and global names. Let \(i\in\mathbb N\).

\[
s ::= \mathsf{Prop}\mid\mathsf{Type}_i
\]

The following is the Phase 01 grammar. It identifies syntax, not the formation or admissibility rules of every constructor.

\[
\begin{aligned}
A,B ::= {}&
  X \mid s \mid [t] \\
 &\mid \Pi(x:A).B \mid \Sigma(x:A).B
 \mid \operatorname{Id}_A(t,u)\\
 &\mid \mathsf{Empty}\mid\mathsf{Unit}\mid\mathsf{Bool}
 \mid\mathsf{Int}\mid\mathsf{Nat}\\
 &\mid \mathsf{List}(A)\mid\mathsf{Vec}(A,n)\\
 &\mid \top_P\mid\bot_P\mid A\wedge B\mid A\vee B
 \mid A\Rightarrow B\mid A\Leftrightarrow B\\
 &\mid \forall(x:A).P\mid\exists(x:A).P
 \mid \operatorname{Eq}_A(t,u)\\
 &\mid \mathsf{Dyn}\mid\mathsf{Descriptor}
 \mid \mathsf{Evidence}(t,A).
\end{aligned}
\]

Here, \(X\) is a declared global type name, and \([t]\) is a term used in a type position. The formation judgment decides whether that term actually denotes a type. The explicit \(\operatorname{Id}\) constructor is the dependent identity type; \(\operatorname{Eq}\) reserves proposition-valued equality syntax for the selected STT fragment. Their relationship is a Phase 02/03 decision, not an identification made by notation.

The logical constructors are syntax in the shared type-expression category. Phase 03 determines their introduction/elimination rules, their relation to \(\mathsf{Prop}\), and whether particular connectives are definable or primitive. This grammar does not assert proof irrelevance, excluded middle, choice, propositional extensionality, or function extensionality.

The universe notation is intentionally abstract at this phase. Phase 02 must choose the hierarchy, formation levels, cumulativity, impredicativity, and exact closure rules for \(\Pi\) and \(\Sigma\). No self-containing universe rule is implied here.

## 4. Term-expression grammar

\[
\begin{aligned}
t,u ::= {}&
 x_i \mid c
 \mid \lambda(x:A).t \mid t\,u
 \mid \mathsf{let}\ x=t\ \mathsf{in}\ u\\
 &\mid \langle t,u\rangle \mid \pi_1(t)\mid\pi_2(t)\\
 &\mid \mathsf{refl}(t)\mid
   \mathsf{J}(A,P,d,a,b,p)\\
 &\mid \mathsf{true}\mid\mathsf{false}
 \mid \mathsf{if}\ t\ \mathsf{then}\ u\ \mathsf{else}\ v\\
 &\mid \underline{k}\mid \mathsf{intAdd}(t,u)\\
 &\mid \star_U \mid \mathsf{unitElim}(P,d,u)\\
 &\mid 0_N\mid \mathsf{succ}(t)\mid \mathsf{natElim}(P,z,s,t)\\
 &\mid \mathsf{nil}_A\mid \mathsf{cons}_A(t,u)
 \mid \mathsf{listElim}_A(P,n,c,\ell)\\
 &\mid \mathsf{vnil}_A\mid \mathsf{vcons}_A(t,u)
 \mid \mathsf{vecElim}_A(P,n,c,v)\\
 &\mid \top_I\mid \mathsf{truthElim}(P,d,p)
 \mid \mathsf{emptyElim}(A,p)\\
 &\mid \mathsf{inl}_B(p)\mid\mathsf{inr}_A(q)
 \mid \mathsf{orElim}(P,l,r,p)\\
 &\mid \mathsf{packDyn}(A,t)\mid\mathsf{typeOf}(t)\\
 &\mid \mathsf{typeTest}(t,A)
 \mid \mathsf{exactBuiltinTest}(t,\tau)
 \mid \mathsf{cast}(t,A)\\
 &\mid \mathsf{evidenceToken}(t,A,\delta)
 \mid \mathsf{raise}(t).
\end{aligned}
\]

- \(x_i\) is a local variable indexed by a finite de Bruijn index; \(c\) is a declared global term name.
- \(k\in\mathbb Z\) is a mathematical integer literal. Correspondence to finite-resource CPython execution remains conditional on the Phase 00 resource contract and later Python semantics work.
- Natural numbers have a dedicated inductive term syntax: \(0_N\) and \(\mathsf{succ}(t)\). They are not encoded by reusing the integer-literal constructor.
- \(\mathsf{nil}_A\) and \(\mathsf{cons}_A\) introduce lists. \(\mathsf{listElim}_A\) is dependent on its list scrutinee; its motive binds one list, and its cons branch binds a head, a tail, and the induction hypothesis for that tail.
- \(\mathsf{vnil}_A\) and \(\mathsf{vcons}_A\) introduce vectors. \(\mathsf{vecElim}_A\) is indexed: its motive binds a natural length and a vector at that length; its cons branch binds the predecessor length, head, tail, and induction hypothesis. The vector scrutinee determines the index, so the core eliminator does not store a duplicate length argument.
- \(\star_U\) is the Unit introduction form; \(\mathsf{unitElim}\) is its dependent eliminator. \(\top_I\) introduces Truth, while \(\mathsf{truthElim}\) supplies its single-case elimination form. Empty has no introduction form; \(\mathsf{emptyElim}\) eliminates an impossible term into an explicitly supplied target type.
- \(\mathsf{inl}_B\) and \(\mathsf{inr}_A\) introduce disjunctions; \(\mathsf{orElim}\) eliminates them with one proof binder in each branch. Conjunction uses the existing pair/projection syntax. Implication and universal quantification use lambda/application; existential quantification uses pair/projection. Equivalence is represented by a pair of implications.
- \(\tau\) is an exact built-in descriptor tag. An exact integer guard must not silently treat Python's Boolean subtype as an exact integer.
- \(\mathsf{J}_{A}\) reserves the identity eliminator. Its motive lives under binders \(x:A\), \(y:A\), and \(p:\operatorname{Id}_A(x,y)\); its reflexivity branch lives under \(x:A\). The carrier \(A\) is an implicit typing annotation, not a separate core-term argument: the Phase 02 typing rule infers it from the witness type \(\operatorname{Id}_{A}(a,b)\) and checks both endpoints against it. A source-level annotation may be supplied to guide elaboration but is erased from the core AST. The Lean constructor therefore stores the motive, reflexivity branch, endpoints, and witness, but not a redundant carrier field.

All expressions can serve as proof terms only when ordinary typing assigns them a proposition recognized by the proposition judgment. There is no separate proof engine or disconnected HOL expression language.

## 5. Contexts, scope, and binding

A local context is a typed sequence:

\[
\Gamma ::= \cdot \mid \Gamma,x:A.
\]

In the formal representation, a context of depth \(n\) is indexed by \(n\). Extending a context from depth \(n\) to \(n+1\) stores the new variable's type in the preceding depth. A term in that context uses an index in \(\mathrm{Fin}(n)\). A dependent type body under one binder has depth \(n+1\); the identity eliminator's motive has depth \(n+3\).

The context-lookup judgment includes weakening of the stored type into the extended context:

\[
\frac{\Gamma(i)=A}
 {\Gamma,x:B\vdash x_{i+1}:\operatorname{wk}(A)}
\qquad
\frac{}{\Gamma,x:A\vdash x_0:\operatorname{wk}(A)}.
\]

Here, \(\operatorname{wk}\) maps every old index \(i\) to \(i+1\). The newest declaration's type is scoped in \(\Gamma\), not in the context that contains the declaration itself.

For named source notation, \(t[u/x]\) means capture-avoiding substitution. The formal functions \(\operatorname{rename}\), \(\operatorname{wk}\), \(\operatorname{subst}\), and top substitution are defined on the mutually scoped AST. Substitution under one binder lifts the substitution by mapping the new index to itself and weakening every substituted term. The identity motive lifts three times; Unit/Truth motives lift once; the natural motive lifts once and its successor branch twice; the list motive lifts once and its cons branch three times; the vector motive lifts twice and its cons branch four times; and the disjunction motive and each branch lift once. These counts follow the binder arities specified in the term grammar.

The formalization defines these syntax transformations. It does **not** yet prove their identity, composition, typing-preservation, or substitution lemmas. Those are separate obligations, not consequences of function definitions.

Binder-name hints are not semantic identifiers. Source-name resolution selects the nearest visible binding, then lowers it to the corresponding de Bruijn index. Shadowing therefore changes the resolved index rather than creating ambiguous variable identity.

## 6. Declarations and global environments

The declaration grammar is:

\[
\begin{aligned}
d ::= {}&
  \mathsf{typeParameter}\ X:s\ [\mathsf{sourceRef}]\\
 &\mid \mathsf{typeDefinition}\ X:=A:s\\
 &\mid \mathsf{termParameter}\ c:A\ [\mathsf{sourceRef}]\\
 &\mid \mathsf{definition}\ c:A:=t\\
 &\mid \mathsf{assumption}\ a:A\ [\mathsf{assumptionId}]\\
 &\mid \mathsf{theorem}\ q:P:=p.
\end{aligned}
\]

The global environment is a sequence \(\Delta\) of declarations. Each declaration is closed with respect to the local context, and its type/body may refer only to earlier declarations in \(\Delta\). A global name consists of a namespace tag and a name, so a type name and a term name are not accidentally conflated. Names must be fresh in their namespace.

A parameter is an explicitly sourced abstract symbol. An assumption is an explicitly registered logical assumption. An assumption is never disguised as a definition or theorem. A theorem declaration requires a proposition judgment and a term with that proposition as its type. This phase does not approve any new axiom or logical principle.

The formal declaration rules require a non-empty provenance identifier for parameters and a non-empty assumption-register identifier for assumptions. The project's assumption register remains authoritative for the meaning and consequences of an assumption.

### Global declaration lookup

The environment is stored newest-first: extending \(\Delta\) by \(d\) produces \(d::\Delta\). Lookup is namespace-sensitive and searches from the head. A lookup may skip a head declaration only when its tagged global name differs from the requested tagged name. Thus a type name and a term name with the same spelling remain distinct, while an older declaration cannot shadow a newer declaration in the same namespace.

\[
\mathsf{TypeNameLookup}(\Delta,X,s)
\]
holds when \(X\) is declared by a type parameter or type definition at sort \(s\). It returns the declared sort, not merely a Boolean membership result.

\[
\mathsf{TermNameLookup}(\Delta,c,A)
\]
holds when \(c\) is declared by a term parameter, definition, assumption, or theorem with closed declared type \(A\). For theorem declarations, \(A\) is the proposition being proved.

The Lean relations are TypeNameLookup and TermNameLookup. From EnvironmentWellFormed, the formalization derives that a type-name lookup returns a well-formed declared sort and that a term-name lookup returns a type formed in the environment preceding that declaration. The mandatory JudgmentFamily.globalTypeFormation and JudgmentFamily.globalTermTyping fields connect those lookups directly to the shared type-formation and typing judgments. Thus a concrete JudgmentFamily instance cannot omit global declaration lookup rules. In a non-empty local context, term-name typing carries formation of the weakened closed declared type as an explicit premise; deriving that premise uniformly is part of USDT-M017, which remains open.


## 7. Unified judgment catalogue

Fix a global environment \(\Delta\), a local context \(\Gamma\), and the shared syntax above.

| Judgment | Meaning | Boundary |
|---|---|---|
| \(\Gamma\ \mathsf{wf}\) | Local context is well formed | Every extension is typed in its preceding context |
| \(\Delta\ \mathsf{envwf}\) | Global declaration environment is well formed | Fresh names; declarations checked against the preceding environment |
| \(\mathsf{TypeNameLookup}(\Delta,X,s)\) | Type-name declaration lookup | Returns the sort of a type parameter/definition in the checked environment |
| \(\mathsf{TermNameLookup}(\Delta,c,A)\) | Term-name declaration lookup | Returns the closed declared type of a parameter/definition/assumption/theorem |
| \(\Delta;\Gamma\vdash A:s\) | Type formation | One relation for all type constructors |
| \(\Delta;\Gamma\vdash t:A\) | Ordinary typing | One relation for STT, DTT, propositions, and dynamic terms |
| \(\Delta;\Gamma\vdash P\ \mathsf{prop}\) | Proposition recognition | Does not assume propositions are proof-irrelevant |
| \(\Delta;\Gamma\vdash A\equiv B:s\) | Definitional equality of types | Conversion relation; rules are specified in Phase 06 |
| \(\Delta;\Gamma\vdash t\equiv u:A\) | Definitional equality of terms | Not logical equivalence or propositional equality |
| \(\Delta;\Gamma\vdash t\Downarrow r\) | Evaluation to a finite runtime result | State-free interface only; Phase 05 adds store/effects |
| \(\Delta\vdash t\longrightarrow t'\) | Pure computation step | No heap transition is implied |
| \(\Delta;\Gamma\vdash A\approx_D B\) | Dynamic compatibility/consistency | Not definitional equality and not gradual consistency |
| \(\Delta;\Gamma\vdash t\rightsquigarrow A\) | Runtime refinement candidate | Requires a justified evidence discipline |
| \(\Delta;\Gamma\vdash \epsilon\ \mathsf{validFor}\ (t,A)\) | Runtime evidence validity | Separate from proof-term typing |
| \(\Delta;\Gamma;\epsilon\vdash t:A\) | Evidence-indexed refined typing | Requires a valid-evidence premise |

A proof judgment is ordinary typing paired with proposition recognition:

\[
\Delta;\Gamma\vdash p:P
\quad\text{and}\quad
\Delta;\Gamma\vdash P\ \mathsf{prop}.
\]

This makes proofs terms of the shared calculus without presupposing the final \(\mathsf{Prop}/\mathsf{Type}\) policy.

The judgment catalogue has one global/local environment pair and one type/term grammar. The same type-formation and typing relations are used at every layer. There is no independent STT, DTT, or dynamic kernel.

## 8. Structural inference-rule inventory

The following structural rules belong to Phase 01. Side conditions are explicit.

### 8.1 Local contexts

\[
\frac{}{\cdot\ \mathsf{wf}}
\quad(\mathrm{C\text{-}Empty})
\qquad
\frac{\Gamma\ \mathsf{wf}\quad
      \Delta;\Gamma\vdash A:s\quad
      s\ \mathsf{wf}}
     {\Gamma,x:A\ \mathsf{wf}}
\quad(\mathrm{C\text{-}Extend})
\]

For de Bruijn lookup:

\[
\frac{}{\Gamma,x:A\vdash x_0:\operatorname{wk}(A)}
\quad(\mathrm{Var\text{-}Here})
\qquad
\frac{\Gamma\vdash x_i:A}
     {\Gamma,x:B\vdash x_{i+1}:\operatorname{wk}(A)}
\quad(\mathrm{Var\text{-}There})
\]

These are context-lookup rules, not the general typing-weakening theorem USDT-M017.

### 8.2 Global declaration environments

\[
\frac{}{\cdot\ \mathsf{envwf}}
\quad(\mathrm{E\text{-}Empty})
\]

\[
\frac{\Delta\ \mathsf{envwf}\quad
      \operatorname{name}(d)\notin\operatorname{names}(\Delta)\quad
      \Delta\vdash d\ \mathsf{declwf}}
     {d::\Delta\ \mathsf{envwf}}
\quad(\mathrm{E\text{-}Extend})
\]

The declaration-formation inventory is:

| Rule family | Premises / meaning |
|---|---|
| D-Type-Parameter | The declared sort is well formed; a non-empty source reference is recorded |
| D-Type-Definition | The body is formed at the declared sort in the preceding environment |
| D-Term-Parameter | The type is formed in the preceding environment; a source reference is recorded |
| D-Definition | The type is formed and the closed body has that type in the preceding environment |
| D-Assumption | The type is formed and a non-empty assumption-register ID is recorded |
| D-Theorem | The proposition is formed and recognized as a proposition; the closed proof term has that proposition as its type |

The formal relation DeclarationWellFormed gives these six cases. EnvironmentWellFormed adds freshness and the preceding-environment requirement. These are structural declaration rules; they do not prove a universe policy, a type-checker algorithm, or logical consistency.

### 8.3 Global name rules

The lookup relations feed the same formation and typing judgments, not separate global namespaces or typing systems:

\[
\frac{
  \Delta\ \mathsf{envwf}
  \qquad \mathsf{TypeNameLookup}(\Delta,X,s)
  \qquad s\ \mathsf{wf}
}{
  \Delta;\Gamma\vdash X:s
}
\quad(\mathrm{G\text{-}Type})
\]

\[
\frac{
  \Delta\ \mathsf{envwf}
  \qquad \Gamma\ \mathsf{wf}
  \qquad \mathsf{TermNameLookup}(\Delta,c,A)
  \qquad \Delta;\Gamma\vdash \uparrow_{\Gamma}A:s
}{
  \Delta;\Gamma\vdash c:\uparrow_{\Gamma}A
}
\quad(\mathrm{G\text{-}Term})
\]

Here \(\uparrow_{\Gamma}A\) denotes the closed declaration type \(A\) renamed into the local context \(\Gamma\). The formation premise in G-Term is deliberate: declaration well-formedness establishes formation at the empty context, while the general weakening theorem needed to transfer that formation into an arbitrary context is USDT-M017. The Lean JudgmentFamily requires globalTypeFormation and globalTermTyping fields, so these lookup rules are part of the unified judgment interface rather than an optional companion structure. The term field does not claim M017 has already been proved.


## 9. Non-structural rule families and phase allocation

Phase 01 records the signatures and dependencies of all judgment families without prematurely fixing their later semantics.

| Rule family | Shared interface | Defining phase |
|---|---|---|
| Sort/type formation | \(\Delta;\Gamma\vdash A:s\) | Phase 02 for universes and dependent constructors; Phase 03 for selected logic |
| Variables/global constants | ContextLookup, TypeNameLookup, and TermNameLookup; JudgmentFamily.globalTypeFormation and JudgmentFamily.globalTermTyping connect global lookup to shared formation/typing | Phase 01 structural lookup interfaces; complete calculus rules and context transport are completed with Phases 02/03 and M017 |
| \(\Pi\) introduction/elimination | Lambda/application at a dependent function type | Phase 02 |
| \(\Sigma\) introduction/elimination | Pair and dependent projections | Phase 02 |
| Identity introduction/elimination | Reflexivity and J | Phase 02 |
| Proposition/proof rules | Truth, falsity, connectives, quantifiers, and equality | Phase 03 |
| Dynamic package/descriptor/test/cast | Dynamic values and runtime descriptors | Phase 04 |
| Evidence and refinement | Evidence validity and refined typing | Phase 04; state/alias validity in Phase 05 |
| Computation/evaluation | Pure step and finite runtime result interfaces | Phase 05 |
| Definitional equality/conversion | Type and term conversion | Phase 06 |
| Metatheory | Weakening, substitution, preservation, progress, and related results | Phases 02 and 07 |

There is no rule from \(A\approx_D B\) to ordinary typing. There is no rule from \(\mathsf{typeTest}(t,A)\) to a proposition proof. A refinement-typing rule can consume valid evidence only after Phase 04 defines the evidence source and its soundness obligation. State- or alias-sensitive evidence remains pending Phase 05.

## 10. Evaluation outcomes and divergence

The finite runtime-result grammar is:

\[
r ::= \mathsf{value}(v)
\mid \mathsf{exception}(e)
\mid \mathsf{dynamicFailure}(k)
\mid \mathsf{resourceFailure}(q).
\]

A finite evaluation judgment relates a term to one of these results. An exception or dynamic failure is not silently reclassified as a value. Resource failure is retained because the Python reference environment is finite even though mathematical integer syntax is unbounded.

The value parameter \(v\) is restricted to the syntactic value grammar:

\[
\begin{aligned}
v ::= {}& \lambda(x:A).t \mid \mathsf{true}\mid\mathsf{false}
\mid \underline{k} \mid \langle v_1,v_2\rangle\\
&\mid \mathsf{refl}(v)\mid\mathsf{packDyn}(A,v)
\mid \mathsf{descriptorOf}(v)
\mid \mathsf{evidenceToken}(v,A,d),
\end{aligned}
\]

where \(d\) is also a syntactic value. The Lean predicate SyntacticValue describes precisely these terminal expression forms, and Value n pairs an expression with a proof that it satisfies that predicate. Consequently RuntimeResult.value cannot contain an arbitrary unevaluated expression. The operational semantics in Phase 05 must still establish that evaluation returns such a value when it returns normally.


Divergence is **not** a finite runtime-result constructor. It is an infinite execution sequence. The pure-step judgment is not a heap semantics; Phase 05 must add a store, object identity, mutation, aliasing, and effects before stateful Python behaviour is claimed.

## 11. Initial Python source correspondence

The Phase 00 pilot subset constrains the source-lowering boundary. For this narrow slice, the correspondence design is:

| Python source construct | Core representation |
|---|---|
| Function definition | Global definition with nested lambda terms |
| Local assignment/binding | Let expression with a fresh binder |
| Integer literal | Integer literal term |
| Integer addition | Integer-add term, under the stated Python/resource contract |
| Conditional branch | Conditional expression |
| Exact built-in integer guard | Exact built-in type-test term, not a gradual cast |
| Return statement | Normal result of the enclosing function body |
| Explicit exception path | Raise term and exception runtime result |

Source identifiers are resolved under Python scope/name-binding rules, then translated to de Bruijn indices. The lowering record must preserve source spans for diagnostics and traceability. A source return is a control-flow construct whose returned expression becomes the function's normal result; it is not an unrestricted non-local jump in this core grammar.

This is a correspondence requirement, not a proof of Python semantics. The exact supported behaviour, global/builtins assumptions, exception behaviour, integer resource boundary, and excluded constructs remain those in Phase 00. Mutation, aliasing, custom operator dispatch, descriptors, reflection, native extensions, generators, async, and concurrency are not included by implication.

## 12. Phase 01 theorem obligations and proof boundary

| ID | Required result | Evidence in this submission | Limitation / status |
|---|---|---|---|
| USDT-M001 | Syntax, contexts, declarations, and judgments are well formed under the selected grammar | Mutually indexed Lean syntax; finite de Bruijn variables; typed context and lookup; type/term namespace-sensitive global lookup; JudgmentFamily.globalTypeFormation and JudgmentFamily.globalTermTyping; explicit declaration forms; syntactic Value; unified judgment signatures; well-formed judgment packaging | Structural lookup and rule interfaces are formalized. Full calculus rules and the general term-type weakening premise remain phase-specific; independent review pending |
| USDT-M024 | Context extension, declaration formation, and environment well-formedness are preserved by core judgments | Lean theorems for context extension, lookup weakening, declaration formation from explicit premises, and fresh environment extension | Structural conditional theorems; they do not prove their formation/typing premises. Review pending |

The Lean artifact defines renaming, weakening, substitution, and top substitution on scoped syntax. It does not prove substitution preservation. USDT-M017 and USDT-M018 remain separate Phase 02/07 obligations and are not discharged by defining these functions.

The research formalization is pinned to Lean 4.37.0 with no Mathlib dependency. Lean is used as an external research proof checker for this artifact only. It is not the PyProof product kernel and is not thereby approved as the permanent project proof-assistant policy; OPEN-PYP-004 remains open.

## 13. Assumptions, open questions, and exclusions

- The Phase 00 pilot's initial Python baseline and coverage matrix constrain source examples; the pilot is not a semantic proof.
- OPEN-PYP-001 remains pending maintainer disposition. The mandatory grammar contains first-class dynamic constructs, not gradual precision/cast guarantees.
- OPEN-PYP-002 remains open: the selected STT/HOL fragment, Boolean/proposition relationship, extensionality, and classical policy are not fixed by this syntax.
- OPEN-PYP-003 remains open: universe levels, cumulativity, impredicativity, and dependent-product closure belong to Phase 02.
- OPEN-PYP-004 remains open as a project-wide proof-tool decision. Lean 4.37.0 is only the pinned toolchain for this Phase 01 research artifact.
- State-aware runtime evidence is not validated before Phase 05.
- No normalization, confluence, decidability, logical consistency, full type safety, Python correspondence, kernel implementation correctness, or novelty claim is made.

## 14. Related records

- [Mathematical Work Plan](../../plans/mathematical-work-plan.md)
- [Phase Acceptance Criteria](../../plans/phase-acceptance-criteria.md)
- [Phase 01 TODO](../../plans/phase-01-todo.md)
- [Proof Register](../../research/proof-register.md)
- [Open-Question Register](../../research/open-questions.md)
- [Phase 00 requirements and scope](../../research/phase-00-requirements-and-scope.md)
- [Verification Protocol](../../research/verification-protocol.md)
- [Lean 4 formalization README](../../../formalization/lean/README.md)

## 15. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-16 | Provisional grammar and judgment catalogue; AST only |
| 0.2.0 | 2026-12-26 | Recast against current plan/criteria; added scoped syntax, declarations, judgment interfaces, structural rules, source boundary, and explicit proof limits |
| 0.2.1 | 2026-12-26 | Added namespace-sensitive global declaration lookup and its shared-judgment rule interface; clarified inferred identity carrier; restricted runtime results to syntactic values |
| 0.2.2 | 2026-12-27 | Completed the shared term grammar for Unit, Nat, List, Vec, Truth, Falsity, and disjunction with matching dependent eliminator syntax; specified binder scopes and preserved Phase 02/03 rule allocation |
