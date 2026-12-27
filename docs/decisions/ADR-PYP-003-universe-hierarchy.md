# ADR-PYP-003 — Proposed universe hierarchy and dependent-core closure

| Field | Value |
|---|---|
| Document ID | ADR-PYP-003 |
| Version | 0.1.0 |
| Status | In Review |
| Decision disposition | Pending |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Created | 2026-12-27 |
| Scope | Object-level universe formation, cumulativity, Π/Σ closure, and dependent identity |

## 1. Context

Phase 01 defines the shared syntax and judgment interfaces but deliberately leaves the object-level universe policy open. Phase 02 must make the universe rules explicit before the calculus can be used as a foundation for later conversion, logical integration, or kernel specification.

The proposal must avoid a self-containing universe, state exactly where impredicativity is permitted, distinguish cumulativity from definitional equality, and state which dependent constructions are data-valued. The Phase 02 specification is in [dependent-core.md](../math/phase-02/dependent-core.md).

## 2. Decision status

**No decision has yet been accepted.** This ADR records a proposed baseline for maintainer review. The Project Maintainer must explicitly accept or reject it and record identity, date, and rationale. Until that action, OPEN-PYP-003 remains open and no Phase 02 acceptance may depend on treating this proposal as approved.

## 3. Proposed policy

### 3.1 Sort formation

The candidate sorts are:

`Prop` and `Type_i` for natural-number levels i, with:

[
rac{}{mathsf{Prop}:mathsf{Type}_0}
qquad
rac{}{mathsf{Type}_i:mathsf{Type}_{i+1}}.
]

There is no `Prop : Prop` or `Type_i : Type_i` rule.

### 3.2 Cumulativity

Type universes are cumulative:

[
rac{Gammadash A:mathsf{Type}_iqquad ile j}
     {Gammadash A:mathsf{Type}_j}.
]

Cumulativity is a separate typing/formation principle, not definitional equality. The proposal does not cumulate Prop into Type.

### 3.3 Π closure

For a domain A in any formed sort, a Type-valued codomain B : Type_j yields a Π type in Type_max(ℓ(s_A),j), where ℓ(Prop)=0 and ℓ(Type_i)=i. A proposition-valued codomain yields Prop:

[
rac{Gammadash A:s_Aqquad
      Gamma,x:Adash P:mathsf{Prop}}
     {Gammadash Pi(x:A).P:mathsf{Prop}}.
]

This is the sole proposed impredicative closure rule.

### 3.4 Σ closure

A data-valued dependent pair is formed only when both domain and codomain are Type-valued:

[
rac{Gammadash A:mathsf{Type}_iqquad
      Gamma,x:Adash B:mathsf{Type}_j}
     {GammadashSigma(x:A).B:mathsf{Type}_{max(i,j)}}.
]

No impredicative Σ-into-Prop rule and no Σ rule over a Prop-valued domain are included in the base fragment. Logical existential quantification is handled in the Phase 03 proposition language.

### 3.5 Identity

For a Type-valued carrier A : Type_i, `Id_A(a,b)` is Type_i. Identity elimination is J with an explicit reflexivity computation rule. UIP/K, general proof irrelevance, and function/propositional extensionality are not assumed.

## 4. Alternatives considered

| Alternative | Disposition | Reason |
|---|---|---|
| Every `Type_i` self-contains | Rejected | Violates the intended predicative hierarchy and creates the known universe inconsistency risk. |
| Predicative Prop | Deferred / not proposed | It would be a materially different logical foundation and would change the required quantifier closure and STT integration. |
| Impredicative Π into Prop, predicative Type hierarchy | Proposed | Gives a conventional proposition-level quantifier while keeping data universes stratified; its admissibility still needs a whole-calculus argument. |
| Impredicative Σ into Prop | Rejected for the base proposal | Logical existential is kept distinct from data-valued dependent pairs; the restricted rule avoids silently adding a second impredicative closure mechanism. |
| Cumulativity as definitional equality | Rejected | It conflates a universe inclusion principle with computational conversion. |
| UIP/K or proof irrelevance as built-in | Not adopted | These principles require separate logical decisions and must not be inferred from J. |

## 5. Consequences

If accepted, the policy fixes the target sort of the Phase 02 Π, Σ, and identity formation rules and constrains Phase 03 logical integration. It does not itself establish consistency, normalization, decidability, or admissibility of arbitrary inductive definitions.

The policy requires, at minimum:

- a formal universe-formation and cumulative-typing system;
- admissibility of the Π/Σ closure rules;
- a proof or precise admissibility argument for large elimination of the named Type-valued initial families into Prop and Type_j;
- an explicit restriction for eliminating proofs from Prop into Type when Phase 03 defines propositional inductives;
- an object-level metatheory establishing the selected universe properties under exact assumptions;
- a clear account of the interaction with inductive closure and conversion.

The full proof obligations remain USDT-M003 and USDT-M021. Positivity and inductive admissibility remain USDT-M004. The Lean reference module proves only bounded sort-algebra facts and does not discharge those obligations.

## 6. Dependencies and affected records

- [Mathematical Work Plan](../plans/mathematical-work-plan.md), Phase 02.
- [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md), Phase 02 exit.
- [Phase 02 dependent-core specification](../math/phase-02/dependent-core.md).
- [USDT proof register](../research/proof-register.md): M003, M004, M021.
- [Open-question register](../research/open-questions.md): OPEN-PYP-003.
- Phase 03 must define the Prop eliminator restriction and logical relationship of identity/equality before final integration.

## 7. Disposition record

| Field | Value |
|---|---|
| Decision | Pending |
| Decided by | Not recorded |
| Date | Not recorded |
| Rationale | Awaiting maintainer review |

No downstream document may treat this ADR as Approved until the disposition record is completed.

## 8. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-27 | Initial proposed universe hierarchy for Phase 02 review |
