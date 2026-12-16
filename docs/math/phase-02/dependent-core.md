# Phase 02 — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE-02-RESULT-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Candidate dependent fragment, universe policy and inductive discipline |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |
| Baseline commit | `42e3323369252209edfdf8ebbc1d22e3601af6ff` (`main`) |

## 1. Objective and disposition

Phase 02 specifies the dependent core shared by the unified language, STT fragment and later dynamic layer.

**Disposition: conditionally ready for review; not accepted.** The rules below form a candidate baseline. A Lean library checks generic Π/Σ/identity constructions and selected indexed examples using Lean's own type theory. It does not yet mechanize or prove admissibility of the proposed USDT universe hierarchy or general inductive declarations.

## 2. Proposed universe policy

\[
s ::= \mathsf{Prop}\mid\mathsf{Type}_i,\quad i\in\mathbb N.
\]

Universe formation:

\[
\frac{}{\Gamma\vdash\mathsf{Type}_i:\mathsf{Type}_{i+1}}
\qquad
\frac{}{\Gamma\vdash\mathsf{Prop}:\mathsf{Type}_0}.
\]

No rule of the form \(\mathsf{Type}_i:\mathsf{Type}_i\) is admitted.

### 2.1 Cumulativity

\[
\frac{\Gamma\vdash A:\mathsf{Type}_i\qquad i\le j}
{\Gamma\vdash A:\mathsf{Type}_j}.
\]

The final calculus must define whether cumulativity is a typing rule or a separate subtyping-like judgment. This proposal uses cumulative typing, not definitional equality.

### 2.2 Dependent products

For a predicative codomain:

\[
\frac{\Gamma\vdash A:\mathsf{Type}_i
\qquad\Gamma,x:A\vdash B:\mathsf{Type}_j}
{\Gamma\vdash\Pi(x:A).B:\mathsf{Type}_{\max(i,j)}}.
\]

For a proposition-valued codomain, the baseline proposes explicitly impredicative Prop:

\[
\frac{\Gamma\vdash A:\mathsf{Type}_i
\qquad\Gamma,x:A\vdash P:\mathsf{Prop}}
{\Gamma\vdash\Pi(x:A).P:\mathsf{Prop}}.
\]

This is a specific impredicativity commitment for propositions. It must be included in universe admissibility and consistency analysis, not hidden in a generic max-level formula.

### 2.3 Dependent sums

For data-valued dependent pairs:

\[
\frac{\Gamma\vdash A:\mathsf{Type}_i
\qquad\Gamma,x:A\vdash B:\mathsf{Type}_j}
{\Gamma\vdash\Sigma(x:A).B:\mathsf{Type}_{\max(i,j)}}.
\]

The initial rules do not add general impredicative Σ-closure into Prop. Logical existential quantification is a Prop constructor, distinct from data-valued dependent pairs.

### 2.4 Identity types

For \(A:\mathsf{Type}_i\) and \(a,b:A\):

\[
\frac{\Gamma\vdash A:\mathsf{Type}_i\quad
\Gamma\vdash a:A\quad\Gamma\vdash b:A}
{\Gamma\vdash\operatorname{Id}_A(a,b):\mathsf{Type}_i}.
\]

Identity is not definitionally equal to its endpoints. Its eliminator is an explicit rule. Its relationship to the Prop-valued equality needed by STT is a separate obligation.

The initial core does not assume UIP/K, proof irrelevance for arbitrary identity proofs, or function extensionality.

## 3. Introduction, elimination and computation

### 3.1 Π abstraction and application

\[
\frac{\Gamma,x:A\vdash t:B}
{\Gamma\vdash\lambda x.t:\Pi(x:A).B}
\qquad
\frac{\Gamma\vdash f:\Pi(x:A).B\quad\Gamma\vdash a:A}
{\Gamma\vdash f\,a:B[a/x]}.
\]

\[
(\lambda x.t)\,a\longrightarrow_\beta t[a/x].
\]

Substitution is capture avoiding and must be implemented for the de Bruijn representation.

### 3.2 Σ introduction and projections

\[
\frac{\Gamma\vdash a:A\quad\Gamma\vdash b:B[a/x]}
{\Gamma\vdash\langle a,b\rangle:\Sigma(x:A).B}.
\]

\[
\frac{\Gamma\vdash p:\Sigma(x:A).B}
{\Gamma\vdash\pi_1(p):A}
\qquad
\frac{\Gamma\vdash p:\Sigma(x:A).B}
{\Gamma\vdash\pi_2(p):B[\pi_1(p)/x]}.
\]

\[
\pi_1(\langle a,b\rangle)\longrightarrow a,
\qquad
\pi_2(\langle a,b\rangle)\longrightarrow b.
\]

A full eliminator may be given by dependent pattern matching; its motive and substitution conditions must be explicit.

### 3.3 Identity introduction and J

\[
\frac{\Gamma\vdash a:A}
{\Gamma\vdash\mathsf{refl}_a:\operatorname{Id}_A(a,a)}.
\]

For a motive \(P(x,y,p)\) and reflexivity branch \(d(x)\), the J eliminator has intended type \(J(P,d,x,y,p):P(x,y,p)\), under the hypothesis that \(d(x)\) inhabits \(P(x,x,\mathsf{refl}_x)\).

\[
J(P,d,x,x,\mathsf{refl}_x)\longrightarrow d(x).
\]

The binder order and context notation must be normalized in the formal rule inventory. J is not an axiom of uniqueness of identity proofs.

## 4. Initial inductive fragment

The intended strictly-positive fragment contains Empty, Unit, Bool, Nat, List A, indexed vectors Vec(A,n), and identity types.

\[
\operatorname{Vec}(A,0)
\qquad
\operatorname{cons}:A\to\operatorname{Vec}(A,n)
\to\operatorname{Vec}(A,n+1).
\]

### 4.1 Admissibility requirements

An inductive declaration is admissible only after checking:
1. Every recursive occurrence is strictly positive.
2. Indices and parameters are well formed.
3. Constructor result indices are well formed.
4. Elimination respects the declared sort/large-elimination policy.
5. Generated recursors satisfy computation rules.
6. Type-level recursive definitions are structurally or well-foundedly terminating in the selected fragment.

The initial design excludes negative occurrences, unrestricted recursive type equations and general non-terminating type-level fixpoints.

The Lean examples Vec and Even are checked by Lean's own kernel. This is evidence about those Lean declarations only, not a general theorem about a future USDT inductive declaration checker.

## 5. Formalization artifact

formalization/lean/PyProof/DependentCore.lean provides generic Π/Σ aliases, an indexed identity family, identity transport, Π beta and Σ projection lemmas, and sample indexed families Vec and Even.

The package has no Mathlib dependency. Lean's universe-polymorphic Type u is the host metatheoretic system for these examples; it is not a mechanization of the proposed object-level Type_i rules.

## 6. Theorem mapping and status

| ID | Required result | Current result |
|---|---|---|
| USDT-M002 | Typing context/substitution properties | Proposed; no derivation calculus or general substitution proof |
| USDT-M003 | Universe hierarchy admissibility/consistency | Proposed hierarchy; no USDT universe metatheory |
| USDT-M004 | Positivity and inductive admissibility | Proposed restrictions and Lean samples; no general USDT admissibility theorem |
| USDT-M017 | Weakening | Proposed obligation; not proved |
| USDT-M018 | Substitution | Proposed obligation; not proved |
| USDT-M021 | Universe/cumulativity/inductive closure admissibility | Proposed policy; not proved |

These rows must not be changed to Mechanized metatheory merely because example declarations compile.

## 6.1 Requirement and theorem traceability

| Requirement | Phase 02 contribution | Theorem / result ID |
|---|---|---|
| REQ-USDT-002 | Π, Σ, identity, universe and indexed-inductive core | USDT-M002, M003, M004, M017, M018, M021 |
| REQ-EVID-001 | Explicit distinction between Lean host examples and USDT object-theory metatheory | USDT-M003, M004, M021 |

The Lean model currently establishes selected host-theory examples only. The object-level universe and inductive obligations remain Proposed until the USDT derivation rules and required metatheory are encoded and checked.


## 7. Phase 02 gate

**Current disposition: Conditionally Accepted for continued specification/formalization only.**

Conditions: maintainer approves the Prop/Type_i and Π/Σ policy; complete universe/cumulativity rules are formalized in the object calculus; a context-indexed derivation system is supplied; weakening/substitution are proved; universe and inductive admissibility arguments are completed; an eligible independent verifier reviews the artifacts.

No general normalization, logical consistency, inductive admissibility or type-safety theorem is claimed here.


## 9. Review and conditional-acceptance record

- **Accountable owner for closure:** Project Maintainer.
- **Authoring record:** AI-assisted specification/formalization preparation; maintainer attribution is pending.
- **Reviewer:** Not assigned/recorded.
- **Independent verifier:** Not assigned/recorded; no independent review is claimed.
- **Approver:** Project Maintainer; approval pending.
- **Permitted downstream use:** The Π/Σ/identity and universe rules are candidate specifications only. They cannot be used as accepted foundations for conversion, dynamic-soundness or kernel claims.
- **Closure conditions:** Phase 01 must be accepted; the complete object-level universe/typing rules must be formalized; USDT-M002/M003/M004/M017/M018/M021 must be proved for the declared fragment; required independent review must be recorded.

## 8. Validation result

Lean 4.37.0 successfully compiled `PyProof.DependentCore` in the 11-job Lake build. The axiom report lists `identityTransport` and `piBeta` as axiom-free; the Σ projection lemmas and the concrete `Vec`/`Even` declarations also compiled. These are bounded constructions in Lean's host type theory. They do not prove the proposed object-level `Type_i` hierarchy, its impredicative Prop rule, cumulative Π/Σ formation, a general positivity checker, or universe consistency. [Validation run #19](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816). Phase 02 remains conditional and is not accepted.

