# Phase 02 — Dependent type foundation

| Field | Value |
|---|---|
| Document ID | SPEC-PYP-USDT-PHASE02-001 |
| Version | 0.4.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Candidate universe hierarchy, Π/Σ/identity rules, initial inductive families, computation, admissibility, and Phase 02 proof obligations |
| Created | 2026-12-27 |
| Updated | 2026-12-28 |
| Baseline commit | 360c2cfc1eb1c6a93c38cf144d05645afcc09219 |

## 1. Objective and disposition

Phase 02 supplies the dependent core of the single USDT syntax defined in [Phase 01](../phase-01/unified-calculus.md). It does not create a separate DTT kernel: the same TypeExpr, Expr, Context, de Bruijn discipline, global environment, and ordinary typing relation remain authoritative.

**Disposition: candidate specification, object-level rule formalization, and bounded metatheory submitted for review; Phase 02 is not accepted.** The shared Phase 01 AST is equipped with a context-indexed Judgment/Derives relation, one-step Computation, and incremental global-environment formation. Every local context is rooted in a validated global environment; declarations are checked against the preceding validated environment. Lean 4.37.0 also proves object-level sort inversion/non-self-formation, typed declaration-checker soundness for a restricted inductive grammar, exact canonical constructor and universe signatures for the six named initial families, declaration and eliminator binder-profile checks, and Nat-variable weakening/substitution base cases. General weakening/substitution preservation, integrated universe consistency/admissibility, and generated-eliminator typing/admissibility remain unproved.

The Project Maintainer confirmed on 2026-12-28 that Phase 00 and Phase 01 are complete and maintainer-reviewed. Their merged PRs and that maintainer disposition satisfy the Phase 02 entry foundation; stale In Review labels in historical reports are a records-synchronization issue, not an outstanding Phase 02 entry blocker.

## 2. Design decisions proposed for review

The following is the recommended base fragment, not an approved project decision.

1. Prop is impredicative. A dependent product with any well-formed domain and a proposition-valued codomain is again in Prop.
2. Type₀, Type₁, … form a predicative, cumulative hierarchy with Typeᵢ : Typeᵢ₊₁.
3. A Type-valued dependent product is in Type_max(i,j) when its domain and codomain are in Typeᵢ and Typeⱼ.
4. Data-valued dependent sums are predicative and require a Type-valued domain and codomain. No impredicative Σ-into-Prop rule is included.
5. Dependent identity over a Type-valued carrier remains in that carrier's universe. UIP/K, proof irrelevance, and function extensionality are not assumed.
6. Type-valued initial inductives may eliminate into Prop or any Typeⱼ, subject to the exact motive formation rule. Propositional inductive declarations and their elimination restrictions are allocated to Phase 03.
7. The mandatory type-level computation fragment uses structural recursion over declared inductive arguments. General well-founded recursion is a candidate only when an effective conversion procedure and normalization result are supplied in Phase 06. Unrestricted fixpoints and non-terminating type-level computation are excluded.

These choices are recorded in [ADR-PYP-003](../../decisions/ADR-PYP-003-universe-hierarchy.md). OPEN-PYP-003 remains open until the maintainer accepts or rejects the proposal.

## 3. Universe hierarchy

### 3.1 Sorts and formation

Let the object-level sorts be:

\[
s ::= \mathsf{Prop} \mid \mathsf{Type}_i \qquad i\in\mathbb N.
\]

The sort-formation rules are:

\[
\frac{}{\Gamma\vdash \mathsf{Prop}:\mathsf{Type}_0}
\quad(\textsc{U-Prop})
\qquad
\frac{}{\Gamma\vdash \mathsf{Type}_i:\mathsf{Type}_{i+1}}
\quad(\textsc{U-Type})
\]

For universe expressions themselves, the selected sort relation also permits strictly increasing cumulativity:

\[
\frac{i<j}{\mathsf{Type}_i:\mathsf{Type}_j}
\quad(\textsc{U-Cum-Sort}).
\]

This strict rule is distinct from ordinary type cumulativity in Section 3.2, which allows a term/type already formed in Typeᵢ to be viewed in Typeⱼ when i≤j. No rule gives Typeᵢ : Typeᵢ, and no rule gives Prop : Prop. The hierarchy is therefore not a self-containing universe. The strict successor step is part of the syntax of the formation rules, not a convention inferred from notation.

### 3.2 Cumulativity

Cumulativity is a separate sort inclusion, not definitional equality. The corresponding type-formation rule is:

\[
\frac{\Delta;\Gamma\vdash A:\mathsf{Type}_i\qquad i\le j}
     {\Delta;\Gamma\vdash A:\mathsf{Type}_j}
\quad(\textsc{Cum-Type}).
\]

The proposal does not cumulate a proposition P:Prop into Typeᵢ. Prop remains cumulative to itself. Cumulativity is a separate formation principle and must never be represented as definitional equality of universe expressions.

### 3.3 Dependent products

For a domain A in any formed sort s_A and a Type-valued codomain:

\[
\frac{
  \Gamma\vdash A:s_A
  \qquad
  \Gamma,x:A\vdash B:\mathsf{Type}_j
}{
  \Gamma\vdash \Pi(x:A).B:
  \mathsf{Type}_{\max(\ell(s_A),j)}
}
\quad(\textsc{Pi-Type})
\]

where \(\ell(\mathsf{Prop})=0\) and \(\ell(\mathsf{Type}_i)=i\).

For a proposition-valued codomain:

\[
\frac{
  \Gamma\vdash A:s_A
  \qquad
  \Gamma,x:A\vdash P:\mathsf{Prop}
}{
  \Gamma\vdash \Pi(x:A).P:\mathsf{Prop}
}
\quad(\textsc{Pi-Prop})
\]

Pi-Prop is the only proposed impredicative closure rule. It does not make Type-valued Π impredicative and does not add an impredicative data-valued Σ rule.

### 3.4 Dependent sums

For data-valued pairs:

\[
\frac{
  \Gamma\vdash A:\mathsf{Type}_i
  \qquad
  \Gamma,x:A\vdash B:\mathsf{Type}_j
}{
  \Gamma\vdash \Sigma(x:A).B:\mathsf{Type}_{\max(i,j)}
}
\quad(\textsc{Sigma-Type})
\]

The absence of a rule for a Prop domain or Prop codomain is deliberate. Logical existential quantification is a proposition constructor and belongs to the Phase 03 logical fragment; it is not silently identified with data-valued dependent pairs.

### 3.5 Identity types

For a Type-valued carrier:

\[
\frac{
  \Gamma\vdash A:\mathsf{Type}_i
  \qquad
  \Gamma\vdash a:A
  \qquad
  \Gamma\vdash b:A
}{
  \Gamma\vdash \operatorname{Id}_A(a,b):\mathsf{Type}_i
}
\quad(\textsc{Id-Form})
\]

Identity is not definitional equality. Its proof terms are governed by the explicit introduction and J-elimination rules in Section 5. UIP/K, proof irrelevance, and function extensionality are not consequences of these rules and are not assumed.

### 3.6 Universe-rule consequences and limits

The proposed rules imply:

- Prop : Type₀, and Typeᵢ : Typeᵢ₊₁.
- Type-valued Π uses the maximum of the domain/codomain levels.
- Π into Prop is impredicative.
- Type-valued Σ uses the maximum of its two Type levels and is predicative.
- Id_A(a,b) is in the same Type universe as A.
- Type cumulativity is monotone and transitive.
- There is no Prop-to-Type cumulativity rule and no same-level universe formation rule.

These are algebraic consequences of the proposed rules. They are **not** by themselves a consistency theorem for the integrated calculus. In particular, the consistency of the full calculus depends on its elimination rules, inductive closure, conversion relation, and any later STT/logical extensions.

## 4. Type formation and term typing

### Global environment formation and context entry

The Phase 02 derivation relation includes an explicit judgment \(\operatorname{EnvWF}(\Delta)\). The empty environment is valid. A non-empty environment is validated from its tail, and each new declaration is checked only against that already-validated preceding environment. Namespace-qualified global names must be fresh.

Type parameters carry a non-empty source reference and a formed sort; type definitions carry a body formed in the preceding environment; term parameters carry a formed type and source reference; definitions carry a formed type and a value typed in the preceding environment; assumptions carry a formed type and an explicit non-empty assumption identifier; and theorem declarations require a proposition formed in Prop together with a proof typed in the preceding environment. Assumptions remain explicit trusted premises rather than definitions with fabricated proofs.

The local-context base rule requires \(\operatorname{EnvWF}(\Delta)\). Every non-empty local context is then derived by extending a validated context with a well-formed domain. The theorem `contextWFImpliesEnvironmentWF` extracts this invariant from any context-formation derivation. Consequently, a raw or malformed global environment cannot be used as the basis of a Phase 02 typing derivation merely because a matching name appears in its lookup relation.

Fix a validated global environment Δ and a well-formed local context Γ. The common judgments are those of Phase 01:

\[
\Delta;\Gamma\vdash A:s
\qquad
\Delta;\Gamma\vdash t:A.
\]

The rules below are the Phase 02 rule family. They are stated over the existing syntax; notation is mathematical sugar for the corresponding TypeExpr and Expr constructors.

### 4.1 Base data types

The initial Type₀ data types are:

\[
\mathsf{Empty},\ \mathsf{Unit},\ \mathsf{Bool},\
\mathsf{Int},\ \mathsf{Nat} : \mathsf{Type}_0.
\]

Their constant-formation rules are included in the Phase 02 fragment:

\[
\frac{}{\Delta;\Gamma\vdash C:\mathsf{Type}_0}
\qquad
(C\in\{\mathsf{Empty},\mathsf{Unit},\mathsf{Bool},\mathsf{Int},\mathsf{Nat}\}).
\]

The primitive Boolean and integer literals have these typing rules:

\[
\frac{}{\Gamma\vdash \mathsf{true}:\mathsf{Bool}}
\qquad
\frac{}{\Gamma\vdash \mathsf{false}:\mathsf{Bool}}
\qquad
\frac{}{\Gamma\vdash \underline{k}:\mathsf{Int}}
\quad(k\in\mathbb Z).
\]

Integer addition is typed by:

\[
\frac{\Gamma\vdash m:\mathsf{Int}\qquad
      \Gamma\vdash n:\mathsf{Int}}
     {\Gamma\vdash\mathsf{intAdd}(m,n):\mathsf{Int}}.
\]

The existing `conditional` term is a non-dependent Boolean eliminator:

\[
\frac{
  \Gamma\vdash c:\mathsf{Bool}\qquad
  \Gamma\vdash t:A\qquad
  \Gamma\vdash f:A
}{
  \Gamma\vdash \mathsf{if}\ c\ \mathsf{then}\ t\ \mathsf{else}\ f:A
}.
\]

Its computation rules are:

\[
\mathsf{if}\ \mathsf{true}\ \mathsf{then}\ t\ \mathsf{else}\ f
\longrightarrow t,
\qquad
\mathsf{if}\ \mathsf{false}\ \mathsf{then}\ t\ \mathsf{else}\ f
\longrightarrow f.
\]

The Phase 01 AST has no dependent Boolean motive, so this phase does not claim dependent Bool elimination. A future demand for dependent Boolean pattern matching must add syntax and reopen the relevant Phase 01 grammar item instead of pretending the current conditional supplies it. Integer arithmetic's runtime reduction and resource behavior belong to later operational-semantics work; this typing rule does not establish Python integer correspondence.

### 4.2 Π introduction and elimination

\[
\frac{
  \Gamma\vdash A:s_A
  \qquad
  \Gamma,x:A\vdash t:B
  \qquad
  \Gamma,x:A\vdash B:s_B
}{
  \Gamma\vdash \lambda(x:A).t:\Pi(x:A).B
}
\quad(\textsc{Pi-Intro})
\]

\[
\frac{
  \Gamma\vdash f:\Pi(x:A).B
  \qquad
  \Gamma\vdash a:A
}{
  \Gamma\vdash f\,a:B[a/x]
}
\quad(\textsc{Pi-Elim})
\]

The β-computation rule is:

\[
(\lambda(x:A).t)\,a \longrightarrow_\beta t[a/x].
\]

The body uses one additional context slot. Substitution is capture-avoiding and is the Phase 01 de Bruijn substitution function, not name-based textual replacement.

### 4.3 Σ introduction and elimination

\[
\frac{
  \Gamma\vdash a:A
  \qquad
  \Gamma\vdash b:B[a/x]
}{
  \Gamma\vdash \langle a,b\rangle:\Sigma(x:A).B
}
\quad(\textsc{Sigma-Intro})
\]

\[
\frac{\Gamma\vdash p:\Sigma(x:A).B}
     {\Gamma\vdash \pi_1(p):A}
\quad(\textsc{Sigma-Fst})
\qquad
\frac{\Gamma\vdash p:\Sigma(x:A).B}
     {\Gamma\vdash \pi_2(p):B[\pi_1(p)/x]}
\quad(\textsc{Sigma-Snd})
\]

The projection computation rules are:

\[
\pi_1(\langle a,b\rangle)\longrightarrow a
\qquad
\pi_2(\langle a,b\rangle)\longrightarrow b.
\]

The first projection's type is the domain. The second projection's type depends on the first projection; it is not simply the uninstantiated codomain.

The existing pair/projection syntax supports a dependent Σ eliminator as a derived rule:

\[
\frac{
\begin{array}{c}
\Gamma,p:\Sigma(x:A).B\vdash C:s_P\\
\Gamma,x:A,y:B[x]\vdash d:C[\langle x,y\rangle/p]\\
\Gamma\vdash q:\Sigma(x:A).B
\end{array}
}{
\Gamma\vdash
d[\pi_1(q)/x,\pi_2(q)/y]:C[q]
}
\quad(\textsc{Sigma-Elim-Derived})
\]

The displayed substitution is simultaneous and capture-avoiding. Before conversion, its type is \(C[\langle\pi_1(q),\pi_2(q)\rangle/p]\). The Σ-η equation in Section 6 converts this to \(C[q]\). Thus no extra AST constructor is silently assumed: the eliminator is expressed using the Phase 01 pair, projection, and substitution operations. The η premise is part of the candidate conversion policy and remains a Phase 06 proof/decidability obligation.

### 4.4 Identity introduction and J elimination

\[
\frac{\Gamma\vdash a:A}
     {\Gamma\vdash \mathsf{refl}(a):\operatorname{Id}_A(a,a)}
\quad(\textsc{Id-Refl})
\]

For the existing identityElim constructor, the motive binder order is exactly:

\[
\Gamma,\ x:A,\ y:A,\ p:\operatorname{Id}_A(x,y).
\]

The reflexivity branch is checked in Γ,x:A. The motive sort s_P may be Prop or Type_j under the Phase 02 large-elimination policy. The carrier A is inferred from the witness type; it is not an additional core AST argument.

\[
\frac{
\begin{array}{c}
\Gamma\vdash A:\mathsf{Type}_i\\
\Gamma,x:A,y:A,p:\operatorname{Id}_A(x,y)\vdash P:s_P\\
\Gamma,x:A\vdash d:P[x,x,\mathsf{refl}(x)]\\
\Gamma\vdash a:A \qquad \Gamma\vdash b:A\\
\Gamma\vdash e:\operatorname{Id}_A(a,b)
\end{array}
}{
\Gamma\vdash
\mathsf{J}(P,d,a,b,e):P[a,b,e]
}
\quad(\textsc{Id-J})
\]

Its computation rule is:

\[
\mathsf{J}(P,d,a,a,\mathsf{refl}(a))
\longrightarrow_\iota d[a/x].
\]

No rule identifies all identity proofs, and no K/UIP principle is introduced. The relation to the separate propositionalEquality constructor in Phase 01 remains a Phase 03 logical-design obligation.

## 5. Initial inductive families

The Phase 02 initial Type-valued fragment comprises Empty, Unit, Nat, List A, and indexed Vec A n, together with the Type-valued identity family. Bool and Int remain primitive computational base types as described above.

In the eliminator rules below, s_P ranges over Prop or Type_j, as allowed by the large-elimination policy in Section 7.4. The motive's sort and the branch types must be checked in their indicated extended contexts; s_P is not an implicit permission to eliminate a Prop-valued inductive into arbitrary Type.

### 5.1 Empty

Here Empty denotes the Type-valued `TypeExpr.emptyType` constructor, formed in Type₀. It is distinct from the proposition-valued Falsity constructor `TypeExpr.falsity` : Prop. Phase 02 specifies elimination for Type-valued Empty. The use of the shared `emptyElim` term with a Falsity proof is part of the Phase 03 proposition rules and is not covered by this Phase 02 rule.

There is no introduction rule for Type-valued Empty. Elimination is:

\[
\frac{
  \Gamma\vdash e:\mathsf{Empty}
  \qquad
  \Gamma\vdash C:s
}{
  \Gamma\vdash \mathsf{emptyElim}(C,e):C
}
\quad(\textsc{Empty-Elim})
\]

The target may be a well-formed proposition or Type. The rule does not create an inhabitant of Empty.

The dependent recursor motive binds the eliminated scrutinee even though Empty has no constructor branches. The formal eliminator profile therefore has one motive binder and an empty branch list; this arity is checked in Phase02Meta.

### 5.2 Unit

\[
\frac{}{\Gamma\vdash \star:\mathsf{Unit}}
\quad(\textsc{Unit-Intro})
\]

For a motive P under one Unit binder, formed at any permitted sort s_P, and a branch d:P[star/u]:

\[
\frac{
  \Gamma,u:\mathsf{Unit}\vdash P:s_P
  \qquad
  \Gamma\vdash d:P[\star/u]
  \qquad
  \Gamma\vdash u:\mathsf{Unit}
}{
  \Gamma\vdash \mathsf{unitElim}(P,d,u):P[u]
}
\quad(\textsc{Unit-Elim})
\]

\[
\mathsf{unitElim}(P,d,\star)\longrightarrow_\iota d.
\]

The one-case motive and branch binder depths match the Phase 01 unitElim AST.

### 5.3 Natural numbers

\[
\frac{}{\Gamma\vdash 0_N:\mathsf{Nat}}
\quad(\textsc{Nat-Zero})
\qquad
\frac{\Gamma\vdash n:\mathsf{Nat}}
     {\Gamma\vdash \mathsf{succ}(n):\mathsf{Nat}}
\quad(\textsc{Nat-Succ})
\]

The dependent motive lives under one binder n:Nat and is formed at any permitted sort s_P. The successor branch lives under n:Nat followed by ih:P[n], so the newest variable is the induction hypothesis.

\[
\frac{
\begin{array}{c}
\Gamma,n:\mathsf{Nat}\vdash P:s_P\\
\Gamma\vdash z:P[0_N/n]\\
\Gamma,n:\mathsf{Nat},ih:P[n]\vdash s:P[\mathsf{succ}(n)/n]\\
\Gamma\vdash k:\mathsf{Nat}
\end{array}
}{
\Gamma\vdash \mathsf{natElim}(P,z,s,k):P[k]
}
\quad(\textsc{Nat-Elim})
\]

The computation rules are:

\[
\mathsf{natElim}(P,z,s,0_N)\longrightarrow_\iota z
\]

\[
\mathsf{natElim}(P,z,s,\mathsf{succ}(n))
\longrightarrow_\iota
s[n,\mathsf{natElim}(P,z,s,n)].
\]

The latter substitution fills the two branch binders with the predecessor and recursive result in the order recorded in Phase 01.

### 5.4 Lists

If Γ⊢A:Typeᵢ, then:

\[
\Gamma\vdash \mathsf{List}(A):\mathsf{Type}_i.
\]

\[
\frac{}{\Gamma\vdash \mathsf{nil}_A:\mathsf{List}(A)}
\quad(\textsc{List-Nil})
\]

\[
\frac{
  \Gamma\vdash a:A
  \qquad
  \Gamma\vdash xs:\mathsf{List}(A)
}{
  \Gamma\vdash \mathsf{cons}_A(a,xs):\mathsf{List}(A)
}
\quad(\textsc{List-Cons})
\]

The motive binds one list and is formed at any permitted sort s_P. The cons branch binds, in order, head:A, tail:List A, and ih:P(tail):

\[
\frac{
\begin{array}{c}
\Gamma,xs:\mathsf{List}(A)\vdash P:s_P\\
\Gamma\vdash z:P[\mathsf{nil}_A/xs]\\
\Gamma,a:A,xs:\mathsf{List}(A),ih:P[xs]\vdash
c:P[\mathsf{cons}_A(a,xs)/xs]\\
\Gamma\vdash \ell:\mathsf{List}(A)
\end{array}
}{
\Gamma\vdash \mathsf{listElim}_A(P,z,c,\ell):P[\ell/xs]
}
\quad(\textsc{List-Elim})
\]

\[
\mathsf{listElim}_A(P,z,c,\mathsf{nil}_A)\longrightarrow_\iota z
\]

\[
\mathsf{listElim}_A(P,z,c,\mathsf{cons}_A(a,xs))
\longrightarrow_\iota
c[a,xs,\mathsf{listElim}_A(P,z,c,xs)].
\]

The recursive call is on the proper tail subterm.

### 5.5 Indexed vectors

For Γ⊢A:Typeᵢ and n:Nat:

\[
\Gamma\vdash \mathsf{Vec}(A,n):\mathsf{Type}_i.
\]

\[
\frac{}{\Gamma\vdash \mathsf{vnil}_A:\mathsf{Vec}(A,0_N)}
\quad(\textsc{Vec-Nil})
\]

\[
\frac{
  \Gamma\vdash a:A
  \qquad
  \Gamma\vdash xs:\mathsf{Vec}(A,n)
}{
  \Gamma\vdash
  \mathsf{vcons}_A(a,xs):\mathsf{Vec}(A,\mathsf{succ}(n))
}
\quad(\textsc{Vec-Cons})
\]

The motive binds n:Nat and then v:Vec A n, is formed at any permitted sort s_P, and has the vector as its newest variable. The cons branch binds, in order, predecessor length, head, tail, and induction hypothesis:

\[
\frac{
\begin{array}{c}
\Gamma,n:\mathsf{Nat},v:\mathsf{Vec}(A,n)\vdash
P:s_P\\
\Gamma\vdash z:P[0_N,\mathsf{vnil}_A]\\
\Gamma,n:\mathsf{Nat},a:A,xs:\mathsf{Vec}(A,n),
ih:P[n,xs]\vdash
c:P[\mathsf{succ}(n),\mathsf{vcons}_A(a,xs)]\\
\Gamma\vdash v:\mathsf{Vec}(A,k)
\end{array}
}{
\Gamma\vdash \mathsf{vecElim}_A(P,z,c,v):P[k,v]
}
\quad(\textsc{Vec-Elim})
\]

\[
\mathsf{vecElim}_A(P,z,c,\mathsf{vnil}_A)\longrightarrow_\iota z
\]

\[
\mathsf{vecElim}_A(P,z,c,\mathsf{vcons}_A(a,xs))
\longrightarrow_\iota
c[n,a,xs,\mathsf{vecElim}_A(P,z,c,xs)].
\]

The scrutinee determines its index. No duplicate explicit length argument is permitted. The vector constructor and eliminator binder counts agree with the Phase 01 AST: two motive binders and four cons-branch binders.

## 6. Computation and conversion boundary

The Phase 02 computation inventory is:

| Family | Computation |
|---|---|
| Π | β: application of a lambda substitutes the argument into the body |
| Σ | first/second projections of a pair reduce to the corresponding component; the η conversion ⟨π₁(p),π₂(p)⟩ ≡ p supports the derived dependent eliminator |
| Identity | J on reflexivity reduces to its reflexivity branch |
| Unit | the unique constructor reduces the dependent eliminator to its branch |
| Nat | zero reduces to the zero branch; successor reduces to the step with predecessor and recursive result |
| List | nil reduces to the nil branch; cons reduces to the cons branch with head, tail, recursive result |
| Vec | vnil reduces to the nil branch; vcons reduces to the step with predecessor index, head, tail, recursive result |
| Bool | if true and if false reduce to the selected branch |

These are computation/conversion rules for the named constructs. In particular, Σ-η is a candidate definitional equality used to derive dependent pair elimination from the existing AST. These rules are not a complete definition of the Phase 06 definitional-equality algorithm. The exact closure under reduction, the remaining δ/ζ/η policy, confluence argument, normalization theorem, and decision procedure remain Phase 06 obligations. Type-level computation is total; arbitrary Python execution, mutation, I/O, exceptions, or runtime side effects are not conversion steps.

## 7. Inductive admissibility and positivity

### 7.1 Declaration shape

An admissible declaration must record:
- its name and result universe;
- its uniform parameter arity and parameter types;
- its index arity and declared index types;
- constructor names and left-to-right field telescopes;
- recursive family arguments and constructor result indices;
- the constructor branch telescope and dependent motive binder count;
- the generated introduction/elimination rules and computation equations;
- the elimination universe policy;
- the structural recursive argument(s) used by each recursor.

Parameters must be uniform across recursive constructor occurrences in the initial fragment. Index arguments must have the declared index types. Constructor-local index binders may be used only in their own scope; earlier constructor fields may be referenced by later field types and result indices, but later fields may not be used prematurely. A constructor may not smuggle in an unrelated result family or ill-typed index.

The executable checker now formalizes a restricted version of this record in Phase02Meta.lean: IndexType, IndexTerm, FieldType, ConstructorDeclaration, InductiveDeclaration, and EliminatorProfile. The canonical constructor telescopes are defined once by initialConstructorDeclarations and reused by both the checker and the six reference declarations, preventing the examples and admission policy from drifting apart.

The InductiveDeclaration record includes a fixed InitialFamily tag, parameter arity, parameter universe levels, result universe level, index telescope, constructor telescope, and constructor branch data. The checker verifies:

- parameter-level telescope arity and the exact universe policy: Empty, Unit, and Nat are fixed at Type₀; List, Vec, and Identity have their single parameter at exactly the family result level;
- the family tag fixes the supported parameter and index arities/types: Empty, Unit, and Nat have no parameters or indices; List has one parameter and no indices; Vec has one parameter and one Nat index; Identity has one carrier parameter and two endpoints indexed by that carrier;
- each family tag fixes its exact canonical constructor telescope. Constructor names, field types, recursive arguments, result indices, and branch binder counts cannot be changed while retaining the same family tag;
- the constructor list is empty if and only if the family tag is Type-valued Empty, so the exception cannot be enabled by an arbitrary caller Boolean;
- constructor names are unique;
- recursive occurrences use the complete uniform parameter telescope and typed index arguments;
- field scopes are checked left-to-right; result indices have the declared types; recursive occurrences satisfy the strict-positivity checker; and branch-binder counts agree with the constructor fields and recursive induction hypotheses.

Proof-relevant TypedIndexArguments, AdmissibleField, and AdmissibleFieldTelescope relations are linked to the executable tests by soundness/completeness results. inductiveDeclarationIsAdmissibleSound additionally extracts the parameter-universe bounds, the family-tag signature condition, the Empty-only nullary policy, constructor-name uniqueness, and constructor admission from a successful declaration check.

initialDeclarationAtLevel provides universe-polymorphic List, Vec, and Type-valued Identity declarations for every natural-number Type level u; their family result level and carrier/element parameter level are both u. Empty, Unit, and Nat remain at Type₀. levelPolymorphicInitialDeclarationsAdmissible and levelPolymorphicInitialProfilesAdmissible prove that these examples pass the checker and binder-profile check at every u.

This is an explicit finite built-in-family language, not an extensible parser for arbitrary USDT declarations. It currently supports natural-number and declared-parameter index types, local-index/earlier-field/zero/successor index expressions, and the field constructors listed in Phase02Meta.lean. Arbitrary dependent index expressions, mutually recursive or nested families, and richer variance declarations remain excluded. Negative regression examples reject nonuniform recursive parameters, ill-typed recursive indices, negative recursive positions, bad branch arities, duplicate constructor names, noncanonical constructor sets, wrong family/index signatures, parameter/result universe mismatches, invalid fixed-family result levels, and invalid Empty constructor configurations.

### 7.2 Strict positivity

The initial positivity grammar distinguishes parameter occurrences from occurrences of the family currently being defined. The admissible positive forms include the recursive family itself, parameter/base shapes, products, sums, lists, vectors, and function types whose domain is recursion-free and whose codomain is strictly positive.

For a function field D→C, the recursive family may not occur in D; it may occur strictly positively in C. Thus:

\[
\frac{\operatorname{RecFree}(D)\qquad \operatorname{StrictPos}(C)}
     {\operatorname{StrictPos}(D\to C)}
\]

A declaration with a recursive occurrence in a function domain is rejected. An occurrence under an unsupported type constructor is not presumed positive: that constructor needs an explicit variance/positivity rule and a corresponding proof.

The Lean artifact defines ConstructorShape, RecFree, HasRecursiveOccurrence, and StrictlyPositive. recFreeShapeCheckSound and positiveShapeCheckSound prove that successful structural Boolean checks entail the corresponding certificate predicates. This is a syntax-directed certificate discipline for the declared grammar, not a general checker for arbitrary USDT declarations.

### 7.3 Initial family declarations and checked profiles

The initial declarations have these shapes:

| Family | Parameters / indices | Recursive occurrence | Admissibility condition |
|---|---|---|---|
| Empty | no parameters or indices | none | no constructors; elimination motive still binds the scrutinee |
| Unit | no parameters or indices | none | one nullary constructor |
| Nat | no parameters or indices | Nat in successor field | predecessor is the recursive argument |
| List A | one uniform parameter A | List A in the cons tail | recursive occurrence uses the same A; tail is a strict subterm |
| Vec A n | uniform A; one Nat index n | Vec A n in the cons tail | recursive occurrence uses uniform A and predecessor index; constructor result index is successor |
| Identity A a b | carrier parameter A; two indices of type A | no recursive field | reflexivity constructor returns equal endpoints |

The checked initialDeclaration function gives explicit constructor/parameter/index signatures for these six families. initialDeclarationsAdmissible proves that each passes the restricted declaration checker. initialEliminatorProfilesAdmissible proves that the profile's branch binder counts agree with the field and recursive-hypothesis telescopes and that the motive binds all family indices followed by the scrutinee.

The Empty case is important: a family can have zero constructors while its eliminator still has a motive with one scrutinee binder. The checker now distinguishes an empty branch telescope from an empty motive telescope.

These results provide bounded M004 evidence for the six initial declarations and the specific restricted grammar. They do not establish arbitrary indexed-family admissibility or the typing/soundness of each generated eliminator in the full Derives relation.

### 7.4 Generated eliminators and remaining obligation

The candidate large-elimination policy allows the motive for a Type-valued initial family to be formed in Prop or any Type_j, subject to the formation and positivity conditions. Each constructor branch must inhabit the motive instantiated at that constructor.

The current mechanized EliminatorProfile checks only the motive/branch binder arities associated with the declaration. It does not yet construct the complete dependent eliminator type and prove that its motive, constructor branches, induction hypotheses, and computation equations are derivable in Derives. M004 therefore remains In progress until that generated-eliminator typing/admissibility result is proved for every declaration admitted by the final language.

### 7.5 Phase 03 boundary

This large-elimination policy is not permission to eliminate an arbitrary proof of a proposition into arbitrary data. The allowed elimination rules for inductive declarations whose result sort is Prop, including the Phase 01 Truth/Falsity/disjunction syntax, are allocated to Phase 03. Phase 03 must specify the exact Prop-elimination restriction and its interaction with the STT/HOL fragment, proof-irrelevance choices, and consistency obligations.

## 8. Termination of type-level recursive definitions

The mandatory base fragment permits recursive definitions only when recursive calls are structurally decreasing on a designated inductive argument. For Nat, a successor branch receives its predecessor; for List, the cons branch receives the tail; for Vec, the cons branch receives the predecessor-indexed tail. Recursive calls on the original argument, a larger argument, or an unrelated runtime value are not accepted as structural recursion.

A future well-founded extension must provide a relation R and a proof that R is well founded, together with a proof that every recursive call decreases according to R. The Lean artifact records this requirement as TerminationCertificate. The record is a certificate interface; it does not add a general object-language fixpoint or prove that arbitrary well-founded definitions are compatible with a decidable conversion algorithm.

No unrestricted fix, general recursion, Python evaluation, effects, or runtime divergence is admitted during type formation. Phase 06 must prove normalization/termination for the exact type-level fragment used by conversion and state any restrictions needed to retain decidable checking.

## 9. Context, weakening, and substitution obligations

The Phase 01 context discipline remains authoritative. An extended context stores the newest variable's type in the preceding context. All binder instantiations use the existing capture-avoiding substituteTop and substituteTypeTop operations, with the binder counts in Phase 01.

### 9.1 Weakening (USDT-M017)

For a well-formed context extension and a derivable judgment:

\[
\frac{
  \Gamma\ \mathsf{wf}
  \qquad
  \Gamma\vdash A:s
  \qquad
  \Delta;\Gamma\vdash t:T
}{
  \Delta;\Gamma,x:A\vdash
  \operatorname{wk}(t):\operatorname{wk}(T)
}
\]

The corresponding type-formation weakening result is required as well. This is a theorem about all specified Phase 02 judgments, not merely the fact that the syntax-renaming function exists.

The current mechanization includes m017WeakeningVariableRule: the variable constructor is preserved for an arbitrary type when its weakened type-formation judgment is supplied. m017WeakeningNaturalVariable derives that premise for the closed Nat type and gives a concrete instance. These are variable-rule cases only; they are not an induction over every Derives constructor or the full M017 theorem.

### 9.2 Substitution (USDT-M018)

For a well-formed context and a typed replacement:

\[
\frac{
  \Delta;\Gamma\vdash a:A
  \qquad
  \Delta;\Gamma,x:A\vdash t:T
}{
  \Delta;\Gamma\vdash
  t[a/x]:T[a/x]
}
\]

The type-formation version must also be proved. The proof must cover dependent codomains, pair components, identity motives, indexed motive/branch binders, and recursive eliminators. The result is not established by testing a few substitutions or by defining the substitution function.

The current mechanization includes m018SubstitutionNewestVariableRule and m018SubstitutionOlderVariableRule for arbitrary variable types, but each assumes the exact type-substitution equality needed for the target typing judgment. The closed Nat type has the required equality by computation, giving m018SubstitutionNewestNaturalVariable and m018SubstitutionOlderNaturalVariable. These remain variable-rule cases; the side condition is not yet proved for all types and the derivation induction across every Phase 02 constructor remains open.

### 9.3 Combined context/substitution property (USDT-M002)

USDT-M002 is the summary obligation that the selected typing judgments satisfy their context and substitution properties. It is discharged only when the required weakening and substitution families (including the type-formation cases and all Phase 02 constructors) are proved and cross-referenced. M017 and M018 remain separately tracked obligations.

The object-level Derives relation is formalized, and bounded variable-rule preservation cases are now checked. General judgment-preserving weakening/substitution across every formation and typing constructor—including dependent motives, eliminators, and context-validity premises—has not been proved. M017, M018, and M002 therefore remain open.

## 10. Formalization and evidence boundary

The research formalization uses the existing Phase 01 syntax and the pinned Lean 4.37.0 toolchain, with Lean core/Std only.

| Formal component | What it checks | What it does not establish |
|---|---|---|
| SortFormation, piResultSort, sigmaResultSort, identityResultSort, CumulativeSort | Sort successor, strict sort cumulativity, proposed Π/Σ/identity level arithmetic, and ordinary type cumulativity | Consistency/admissibility of the complete object calculus |
| Phase02Rules.Judgment and Derives | Context-indexed context formation, type formation, and typing rules for the declared Phase 02 fragment over the Phase 01 AST | General weakening/substitution preservation, soundness of every typing rule, or completeness for extensions outside the declared fragment |
| Phase02Rules.Computation | Selected β, projection/Σ-η, J, Unit/Nat/List/Vec iota, and Boolean one-step rules | Full definitional equality, conversion algorithm, confluence, or normalization |
| Phase02Rules.sigmaEliminateTerm / sigmaEliminateType | Derived dependent Σ elimination using existing pair projections and capture-avoiding substitution | A complete definitional-equality proof equating the projection-expanded pair with the scrutinee |
| Phase02Meta.sortFormationStrictGrowth, noTypeSelfFormation, noPropSelfFormation | Strict sort growth and exclusion of self-containing Type/Prop sorts | Global consistency of the integrated calculus |
| Phase02Meta.initialFamiliesStrictlyPositive / initialFamilyAdmissible | Positivity certificates for the exact finite constructor-field inventory of Empty, Unit, Nat, List, Vec, and Type-valued Identity | A parser, executable declaration decision procedure, arbitrary indexed/mutual family admissibility, or generated-eliminator soundness |
| Phase02Meta Nat/List/Vec decrease lemmas | Named structural-measure decrease facts | A general object-language recursion checker or normalization proof |
| PiType, SigmaType, Identity, identityJ, identityTransport | Host-level dependent constructions and β/projection/J/transport examples | A derivation-preserving interpretation of every USDT typing rule |
| ConstructorShape, RecFree, HasRecursiveOccurrence, StrictlyPositive | The restricted strict-positivity certificate grammar | A checker for arbitrary inductive declarations |
| TerminationCertificate | A well-foundedness witness interface | General recursive definitions, normalization, or decidable conversion |
| weakenVariable, substituteNewestVariable, substituteOlderVariable | Basic de Bruijn action equations | Derivation-preserving weakening/substitution |

Reproduction:

    cd formalization/lean
    lean --version
    lake build
    lake env lean PyProof.lean

Lean is an external research checker for these artifacts only. It is not the PyProof product kernel, and this Phase 02 use does not settle the project-wide proof-assistant decision in OPEN-PYP-004.

## 11. Theorem and requirement mapping

| Required result | Phase 02 evidence | Assessment |
|---|---|---|
| Universe hierarchy and formation | Sections 2–3; SortFormation, Derives.sortFormation, strict-growth and no-self-formation theorems | Local stratification mechanized; full integrated consistency/admissibility pending |
| Dependent Π | Sections 3.3 and 4.2; Derives formation/introduction/application and Computation β rule | Object-level rules compiled; M002/M017/M018 and computation soundness pending |
| Dependent Σ | Sections 3.4 and 4.3; Derives formation/pair/projections/derived eliminator and Computation projection/η rules | Object-level rules compiled; η as full conversion and derivation preservation remain open |
| Identity and J | Sections 3.5 and 4.4; Derives identity formation/reflexivity/J and Computation J rule | Object-level rules compiled; preservation and Phase 03 equality integration remain open |
| Inductive types and indexed families | Sections 5 and 7; Derives rules, universe-aware fixed-family checker, proof-relevant checker soundness, negative tests, and initial motive/branch profiles | Six fixed family tags pass at stated universe levels; arbitrary declarations and generated-eliminator typing/admissibility remain incomplete |
| Introduction/elimination/computation | Sections 4–6; Derives and Computation relations | Declared rules are mechanized; full soundness, confluence, and conversion remain later metatheory |
| Substitution and context rules | Section 9; Derives judgments, syntax operations, arbitrary-type variable-rule cases with explicit premises, and closed-Nat M017/M018 instances | Universal M017/M018 induction over all Phase 02 constructors remains open |
| Positivity/admissibility | Section 7; universe-aware family metadata, typed field/index telescope checks, family-tag signature, Empty-only nullary rule, negative tests, and positivity soundness | Fixed built-in family grammar is checked; generated-eliminator typing and arbitrary family declarations remain open (M004) |
| Type-level termination | Section 8 and TerminationCertificate | Structural/well-founded conditions specified; normalization proof is Phase 06 |

Mandatory proof-register rows are USDT-M002, M003, M004, M017, M018, and M021. Their statuses are updated in the Proof Register; none is promoted to Mechanized metatheory merely because the reference module builds.

## 12. Assumptions, open questions, and exclusions

- OPEN-PYP-003: the universe hierarchy is proposed but awaits maintainer acceptance and its full admissibility/consistency argument.
- OPEN-PYP-004: Lean 4.37.0 is pinned only for this research artifact; the project-wide research proof-assistant decision remains open.
- The Phase 00 and Phase 01 reports remain In Review; the Phase 02 work is provisional until those entry gates are reconciled.
- Phase 03 owns propositional connectives, quantifiers, Boolean/proposition interpretation, STT embedding, classical principles, and the relationship between the DTT identity family and the STT equality constructor.
- Phase 06 owns the complete conversion algorithm, normalization, confluence/correctness, and decidability boundary.
- Phase 07 owns integrated metatheory, logical consistency, and full soundness.
- Phase 04/05 dynamic, state, aliasing, mutation, and runtime-effect rules are not added here.
- The initial positivity certificate grammar is not a complete user-defined inductive declaration language. Unsupported constructors are rejected or remain unmodeled; they are not assumed positive.

## 13. Acceptance decision and downstream restriction

**Phase 02 status: In Review; not Accepted and not Conditionally Accepted.**

The candidate specification and bounded formalization can be reviewed and used as provisional research material. They cannot yet be treated as the accepted foundation for Phase 03, Phase 04, conversion, the Rust kernel, or product claims.

Acceptance requires, at minimum:

1. reconciliation and acceptance of the required Phase 00/Phase 01 entry foundations under the current Phase Acceptance Criteria;
2. maintainer disposition of ADR-PYP-003 and OPEN-PYP-003;
3. the complete object-level Derives/Computation relations for the declared initial Phase 02 fragment are supplied; [x]
4. proofs of USDT-M002, USDT-M017, and USDT-M018 for all Phase 02 constructors;
5. the universe admissibility/consistency results required by USDT-M003 and M021;
6. a general inductive admissibility result for the declared inductive language under USDT-M004;
7. eligible independent mathematical review of the exact PR head, source, assumptions, and axiom report;
8. the maintainer's explicit phase decision.

The current submission supplies item 3 and bounded subresults for items 4 and 6, but does not satisfy items 1, 4–7. Therefore it does not claim the required mathematical results have all been gained.

## 14. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-27 | Initial Phase 02 dependent-core proposal, rule inventory, bounded Lean reference model, theorem mapping, and explicit acceptance boundary |
| 0.2.0 | 2026-12-28 | Added object-level derivation/computation relations and bounded universe/initial-family metatheory |
| 0.3.0 | 2026-12-28 | Added typed restricted declaration/index checking, checker soundness, initial recursor profiles including Empty motive arity, and bounded Nat-variable preservation cases |
| 0.4.0 | 2026-12-28 | Added family parameter/result universe metadata, universe-polymorphic initial List/Vec/Identity declarations, exact family-tag/index signatures, Empty-only nullary policy, negative checker tests, and arbitrary-type variable-rule subcases with explicit premises |
