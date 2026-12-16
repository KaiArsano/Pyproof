# Phase 01 — Unified syntax and judgments

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE-01-RESULT-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Proposed common syntax and judgment framework for USDT |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |
| Baseline commit | `42e3323369252209edfdf8ebbc1d22e3601af6ff` (`main`) |

## 1. Objective and disposition

Phase 01 establishes one language and one judgment vocabulary for the theory. The grammar below is a baseline proposal grounded in the proposed Phase 00 decisions, not an approved inference system.

**Disposition: conditionally ready for review; not accepted.** A mutually recursive syntax AST is provided in formalization/lean/PyProof/CoreSyntax.lean. It checks the shape of the proposed syntax only; it does not implement a type checker or prove typing rules.

## 2. Design constraints

- One shared type/term language hosts STT, DTT, propositions, dynamic values and runtime evidence.
- Simple function types are non-dependent instances of Π-types.
- Dependent products, dependent pairs and identity types are native constructions, not a second kernel.
- Dynamic constructors belong to the grammar from the start. Their typing and runtime rules are supplied in Phase 04 and state-sensitive rules in Phase 05.
- Variable binding uses de Bruijn indices in the formal AST. Mathematical notation may use named binders, with capture-avoiding substitution defined explicitly.
- Propositional equality, definitional equality, logical equivalence, dynamic compatibility and logical consistency are distinct relations.

## 3. Sorts and type expressions

Candidate sort syntax:

\[
s ::= \mathsf{Prop}\mid\mathsf{Type}_i,\quad i\in\mathbb N.
\]

Candidate type grammar:

\[
\begin{aligned}
A,B ::= {}&
x \mid \mathsf{Type}_i \mid \mathsf{Prop}\\
&\mid \Pi(x:A).B
\mid \Sigma(x:A).B\\
&\mid \operatorname{Id}_A(t,u)
\mid \mathsf{Empty}
\mid \mathsf{Unit}
\mid \mathsf{Bool}
\mid \mathsf{Nat}\\
&\mid \mathsf{List}(A)
\mid \mathsf{Vec}(A,n)\\
&\mid \mathsf{Dyn}
\mid \mathsf{Descriptor}
\mid \mathsf{Evidence}(t,A).
\end{aligned}
\]

Evidence and dynamic forms are reserved syntax. Their authoritative formation conditions are deferred to Phase 04. A descriptor is not assumed to be a proof of the described type.

## 4. Term expressions

\[
\begin{aligned}
t,u ::= {}&
x
\mid \lambda(x:A).t
\mid t\,u\\
&\mid (t,u)
\mid \pi_1(t)
\mid \pi_2(t)\\
&\mid \mathsf{refl}
\mid \mathsf{J}(\ldots)\\
&\mid \mathsf{true}
\mid \mathsf{false}
\mid \mathsf{if}(t,u,v)\\
&\mid \mathsf{packDyn}(A,t)
\mid \mathsf{typeOf}(t)\\
&\mid \mathsf{typeTest}(t,A)
\mid \mathsf{cast}(t,A)
\mid \mathsf{raise}(t).
\end{aligned}
\]

The grammar is extensible for later heap/effect semantics. It does not imply that all constructors are available at every phase.

## 5. Contexts and binding

\[
\Gamma ::= \cdot \mid \Gamma,x:A.
\]

A context extension is permitted only when the declared type is well formed in the preceding context.

In the formal AST, index 0 denotes the most recently introduced binder; context extension shifts free-variable indices; substitution must avoid capture; and each substitution theorem states its context and typing hypotheses.

For named notation, \(t[u/x]\) denotes capture-avoiding substitution. The de Bruijn AST requires corresponding lift/shift and substitution functions before those operations can be used in a proof.

## 6. Judgment catalogue

These are separate judgment forms. Phase 01 assigns their syntax; later phases define and prove their rules.

| Judgment | Intended meaning |
|---|---|
| \(\Gamma\ \mathsf{wf}\) | Context is well formed |
| \(\Gamma\vdash A:s\) | Type/proposition formation at sort s |
| \(\Gamma\vdash t:A\) | Term typing |
| \(\Gamma\vdash A\equiv B:s\) | Definitional equality of types |
| \(\Gamma\vdash t\equiv u:A\) | Definitional equality of terms |
| \(\Gamma\vdash p:P\) | Proof term of proposition P |
| \(t\longrightarrow t'\) | State-free computation step, where applicable |
| \(\langle t,\sigma\rangle\longrightarrow\langle t',\sigma'\rangle\) | Runtime state transition, defined in Phase 05 |
| \(A\approx B\) | Dynamic compatibility candidate; distinct from equality |
| \(\Gamma;\sigma\vdash\epsilon:\operatorname{Evidence}(v,A)\) | State-aware runtime evidence, defined after Phase 05 state model |
| \(\Gamma;\sigma\vdash v\rightsquigarrow A\) | Runtime refinement judgment, rules in Phase 04/05 |

State-free signatures do not authorize state-sensitive refinements. Runtime observations are not proofs unless a later evidence rule establishes validity.

## 7. Core rule schemas

These are initial shared schemas to specialize after the universe and Prop policy is approved.

### 7.1 Context extension and variables

\[
\frac{\Gamma\vdash A:s\qquad \Gamma\ \mathsf{wf}}
{\Gamma,x:A\ \mathsf{wf}}
\qquad
\frac{x:A\in\Gamma}{\Gamma\vdash x:A}.
\]

Context lookup must enforce that every declaration type is well formed in the context prefix where it was introduced.

### 7.2 Dependent function types

\[
\frac{\Gamma\vdash A:s_1\qquad
\Gamma,x:A\vdash B:s_2}
{\Gamma\vdash\Pi(x:A).B:s}.
\]

The exact result sort s is fixed by Phase 02. Introduction and elimination:

\[
\frac{\Gamma,x:A\vdash t:B}
{\Gamma\vdash\lambda(x:A).t:\Pi(x:A).B}
\qquad
\frac{\Gamma\vdash f:\Pi(x:A).B\quad\Gamma\vdash a:A}
{\Gamma\vdash f\,a:B[a/x]}.
\]

Beta computation:

\[
(\lambda(x:A).t)\,a\longrightarrow t[a/x].
\]

### 7.3 Dependent pairs

\[
\frac{\Gamma\vdash A:s_1\qquad\Gamma,x:A\vdash B:s_2}
{\Gamma\vdash\Sigma(x:A).B:s_\Sigma}
\qquad
\frac{\Gamma\vdash a:A\qquad\Gamma\vdash b:B[a/x]}
{\Gamma\vdash(a,b):\Sigma(x:A).B}.
\]

The projections and the dependent type of the second projection are specified in Phase 02.

### 7.4 Equality layers

- Definitional equality is generated only by selected computation/conversion rules and their congruence closure.
- Propositional identity is an identity type with its own constructors and eliminator.
- Logical equivalence is not definitional equality.
- Dynamic compatibility \(A\approx B\) is not equality.
- Consistency of a relation between types is not logical consistency of the proof system.

### 7.5 Dynamic syntax boundary

Dyn, packing, descriptor observation, type tests, casts and evidence are in the common grammar. Their rules must specify the runtime observation, environment assumptions, success/failure behavior, validity of refinement evidence, and distinction between rebinding and object mutation. State-sensitive validity remains a Phase 05 obligation.

## 8. Formalization and proof obligations

The formal syntax module is formalization/lean/PyProof/CoreSyntax.lean. It provides mutually recursive ASTs for types and expressions plus data constructors for judgment families.

It does not yet implement context well-formedness rules, a type checker/derivation relation, de Bruijn substitution and its correctness proof, conversion or operational semantics, or dynamic evidence rules.

| ID | Required result | Current evidence/status |
|---|---|---|
| USDT-M001 | Syntax, contexts, declarations and judgments well formed | Proposed grammar/AST; Lean 4.37.0 build passed on source commit `00dbf1d`; no derivation theorem yet |
| USDT-M024 | Context extension/declaration formation preserved | Rule schema specified; proof not established |

The next formal task is to define context-indexed derivations and prove weakening/substitution for the common static fragment before dynamic rules are admitted.

## 8.1 Requirement and theorem traceability

| Requirement | Phase 01 contribution | Theorem / result ID |
|---|---|---|
| REQ-USDT-001 | One grammar and shared judgments for simple, dependent, logical and reserved dynamic constructs | USDT-M001 |
| REQ-USDT-005 | Explicitly separate equality and compatibility judgments | USDT-M001 |
| REQ-EVID-001 | Distinguish syntax representation and CI checking from a proved derivation system | USDT-M001, USDT-M024 |

USDT-M001 and USDT-M024 remain in progress because the current Lean module represents syntax and judgment forms but does not provide a derivation relation or prove context formation. Weakening and substitution are prerequisite work tracked by USDT-M017/M018.


## 9. Phase 01 gate

**Current disposition: Conditionally Accepted for syntax-baseline development only.**

Conditions: maintainer accepts the grammar; context formation and a context-indexed derivation relation are formalized; weakening/substitution are proved; an independent verifier checks grammar/rule correspondence. The Lean AST compilation condition is satisfied by [Stage I validation #19](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816). The AST still does not implement a type checker or prove the rules. No claim of type safety, decidability, normalization or dynamic soundness follows from the AST.


## 11. Review and conditional-acceptance record

- **Accountable owner for closure:** Project Maintainer.
- **Authoring record:** AI-assisted specification/formalization preparation; maintainer attribution is pending.
- **Reviewer:** Not assigned/recorded.
- **Independent verifier:** Not assigned/recorded; no independent review is claimed.
- **Approver:** Project Maintainer; approval pending.
- **Permitted downstream use:** Grammar and syntax AST may be used as provisional design material only. No later phase may rely on unproved typing, context or substitution properties as accepted foundations.
- **Closure conditions:** Phase 00 must be accepted; complete inference/context rules and context-indexed derivations must be supplied; USDT-M001/M024 must be discharged for the declared scope; required independent review must be recorded.

## 10. Validation result

Lean 4.37.0 successfully built `PyProof.CoreSyntax` as part of an 11-job Lake build. This checks the mutually recursive syntax and judgment data representation. It does not check a declarative inference system, context validity, binding/substitution, conversion, or runtime semantics. USDT-M001 and USDT-M024 therefore remain In progress / proof pending; Phase 01 is not accepted.

