# Phase 03 — Simple Type Theory and higher-order logic integration

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE-03-RESULT-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Selected Church-style STT/HOL fragment and proposed USDT interpretation |
| Created | 2026-12-16 |
| Updated | 2026-12-16 |
| Baseline commit | `42e3323369252209edfdf8ebbc1d22e3601af6ff` (`main`) |

## 1. Objective and disposition

Phase 03 specifies a genuine STT fragment and relates it to the common USDT calculus. It must not claim every HOL presentation is equivalent or silently import classical principles.

**Disposition: conditionally ready for review; not accepted.** The source fragment and semantic interpretation are explicit. A Lean formalization provides typed syntax and denotation in Lean's dependent type theory and checks a beta-semantic theorem. This is not a complete derivation-preserving embedding into final USDT because its complete derivation system is still being specified. No conservativity theorem is claimed.

## 2. Selected source fragment

\[
A,B ::= \iota \mid o \mid A\to B.
\]

- iota is the individual/base type.
- o is the logical proposition/truth type.
- A -> B is a simple function type.

There is no type-variable quantification in this initial fragment. Quantifier constants are indexed by each simple type.

### 2.1 Terms and constants

The core term language includes typed variables, lambda-abstraction and application, top and bottom, conjunction, disjunction, implication and negation, and:

\[
\forall_A:(A\to o)\to o,\quad
\exists_A:(A\to o)\to o,\quad
=_A:A\to A\to o.
\]

The selected logic is classical extensional higher-order predicate logic over this simple-type grammar. o is not the programming-language Bool type.

### 2.2 Explicit logical extensions

Excluded middle:

\[
\mathsf{EM}:\forall P:o.\ P\lor\neg P.
\]

Function extensionality:

\[
\mathsf{FunExt}:
(\forall x:A.\ f(x)=_B g(x))
\Rightarrow f=_{A\to B}g.
\]

Propositional extensionality:

\[
\mathsf{PropExt}:
(P\leftrightarrow Q)\Rightarrow P=_o Q.
\]

These are named assumptions/extensions, not derived rules. Hilbert choice, description operators and polymorphic type quantification are excluded. Adding them requires a separate decision and consistency analysis.

## 3. Proposed interpretation into USDT

Let I be the selected USDT individual type. Interpret simple types recursively:

\[
\begin{aligned}
\llbracket\iota\rrbracket &= I,\\
\llbracket o\rrbracket &= \mathsf{Prop},\\
\llbracket A\to B\rrbracket
&=\Pi(\_:\llbracket A\rrbracket).\llbracket B\rrbracket.
\end{aligned}
\]

The last line is a non-dependent instance of the unified dependent product. Simple functions therefore do not require a second function kernel.

\[
\begin{aligned}
\llbracket x\rrbracket_\rho&=\rho(x),\\
\llbracket\lambda x:A.t\rrbracket_\rho
&=\lambda x:\llbracket A\rrbracket.\llbracket t\rrbracket_{\rho[x]},\\
\llbracket f\,a\rrbracket_\rho
&=\llbracket f\rrbracket_\rho(\llbracket a\rrbracket_\rho).
\end{aligned}
\]

Logical constants are interpreted in Prop: top/bottom map to True/False; connectives map to logical connectives; forall/exists map to dependent quantification; source equality maps to a named Prop-valued equality predicate at the interpreted simple type.

The target dependent identity type Id_A(a,b) and the Prop-valued equality predicate used by HOL must not be identified without a specified map and proof. Host proof-assistant equality does not settle USDT's equality design.

## 4. Embedding obligations

The intended syntactic translation has the shape:

\[
E(A\to B)=\Pi(\_:E(A)).E(B),
\quad E(\lambda x.t)=\lambda x:E(A).E(t),
\quad E(f\,a)=E(f)\,E(a).
\]

Target derivation preservation:

\[
\Gamma\vdash_{\mathrm{STT}}t:A
\Longrightarrow
E(\Gamma)\vdash_{\mathrm{USDT}}E(t):E(A).
\]

To prove it, the source derivation relation, complete target derivation relation, translation on contexts/terms/constants and treatment of every logical axiom must be fixed.

The Lean model makes source terms intrinsically type-indexed and interprets them into Lean types. This validates the denotation type of that AST and its beta-computation behavior; it is not a substitute for the full theorem above.

## 4.1 Requirement and theorem traceability

| Requirement | Phase 03 contribution | Theorem / result ID |
|---|---|---|
| REQ-USDT-001 | STT functions are interpreted as non-dependent instances of unified Π | USDT-M005 |
| REQ-USDT-003 | Exact STT fragment, logical vocabulary and explicit classical/extensional assumptions | USDT-M005, M006, M020 |
| REQ-USDT-005 | Distinguish HOL equality from target dependent identity | USDT-M005, M020 |
| REQ-EVID-001 | Distinguish a checked semantic model from derivation preservation and conservativity | USDT-M005, M006, M020 |

## 5. Conservativity boundary

No conservativity theorem is claimed.

A full conservative-extension result requires the exact source proposition language, exact target theory and added axioms, translation and source/target derivability, relationship between source/target propositions, and treatment of dependent elimination, universes and extensionality.

Those prerequisites are incomplete. The result here is an explicit limitation: the interpretation is a design and semantic model, not a proof that USDT derives no new theorems in the embedded simple fragment. This is not a counterexample; it is an unproved obligation.

## 6. Lean formalization

formalization/lean/PyProof/STT.lean contains the source simple-type grammar, typed contexts/variables/terms, logical constants and type-indexed quantifiers, interpretation into Lean types/propositions/functions, a beta-semantic theorem, and named axioms for excluded middle/extensionality.

The root module uses Lean's axiom report commands. These axioms are assumptions, not proved results. Lean is a research checker, not PyProof's product kernel.

## 7. Theorem mapping and status

| ID | Required result | Current evidence |
|---|---|---|
| USDT-M005 | STT embedding preserves typing/derivations | In progress: typed source AST and semantic interpretation; full USDT derivation-preservation proof not supplied |
| USDT-M006 | Conservativity or precise limitation/counter-result | Explicit limitation documented; no proof and no counterexample claimed |
| USDT-M020 | Classical extension properties under recorded assumptions | Named assumptions in Lean; extension metatheory pending |

## 8. Phase 03 gate

**Current disposition: Conditionally Accepted for source-fragment and interpretation development only.**

Conditions: maintainer approves source fragment and named assumptions; source and target derivation systems exist; derivation preservation is proved; conservativity limitation remains explicit; eligible independent verifier reviews assumptions and proof correspondence. Lean CI has confirmed compilation of the typed source AST, its interpretation and the beta-semantic theorem.

A Lean semantic model does not mean the final USDT calculus is complete, consistent, conservative or sound.

## 9. Validation result

Lean 4.37.0 successfully compiled `PyProof.STT`. The beta-semantic theorem is axiom-free. The root axiom report shows:
- excluded middle depends only on the named `PyProof.STT.excludedMiddle` assumption;
- function extensionality depends only on `PyProof.STT.functionExtensionality`;
- propositional extensionality depends only on `PyProof.STT.propositionExtensionality`.

No hidden extra axiom appears in those three named declarations. This validates the bounded Lean model and its declared axiom boundary. It does not prove source-to-USDT derivation preservation because the target USDT derivation relation is not yet implemented; it does not prove conservativity. See [validation run #19](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816). Phase 03 remains conditional and is not accepted.


## 10. Review and conditional-acceptance record

- **Accountable owner for closure:** Project Maintainer.
- **Authoring record:** AI-assisted specification/formalization preparation; maintainer attribution is pending.
- **Reviewer:** Not assigned/recorded.
- **Independent verifier:** Not assigned/recorded; no independent review is claimed.
- **Approver:** Project Maintainer; approval pending.
- **Permitted downstream use:** The selected source fragment and interpretation may guide provisional integration work. The target calculus must not claim to embed STT until derivation preservation is proved.
- **Closure conditions:** Phases 01–02 must be accepted; equality/Prop mappings and assumptions must be fixed; USDT-M005 must be proved; USDT-M006 must retain its explicit limitation until resolved; USDT-M020 assumptions/results must be audited; independent verification must be recorded.
