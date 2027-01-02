# ADR-PYP-004 — Base logical foundation and extensionality policy

| Field | Value |
|---|---|
| Document ID | DEC-PYP-ADR-004 |
| Version | 0.2.0 |
| Status | Approved |
| Decision disposition | Approved by Project Maintainer |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Date | 2026-12-29 |
| Scope | Phase 03 source logic, classical principles, equality, and extensionality |

## 1. Context

Phase 03 must state exactly which simple type theory / higher-order logic fragment is integrated into USDT. The calculus already distinguishes the data sort hierarchy from propositions, and it has a Type-valued dependent identity constructor. The Phase 03 design must not silently identify Boolean computation with proof, import classical principles, or assume extensionality from dependent function types.

## 2. Options

1. **Intuitionistic and intensional base; named classical/extensional extensions only.** Keep classical principles and extensionality out of the mandatory core. Add any later extension through a named, explicit assumption/rule set and separate proof obligations.
2. Classical HOL as the mandatory base. This imports excluded middle and potentially choice; it also requires a clear account of the consistency and relationship to the existing dependent core.
3. Extensional HOL as the mandatory base. This requires explicit function/propositional extensionality rules and a proof of their compatibility with the chosen identity and conversion theories.

## 3. Recommended proposal

**Recommend Option 1.** The mandatory base is intuitionistic and intensional:
- excluded middle and choice are not assumptions;
- double-negation elimination is not a primitive rule;
- function extensionality and propositional extensionality are not assumed;
- proof irrelevance and UIP/K are not assumed;
- definitional equality, Type-valued identity, and Prop-valued equality remain distinct;
- classical or extensional variants may be named optional extensions only after their axioms, semantics, and soundness/consistency obligations are recorded.

The selected higher-order fragment may quantify over function types and use higher-order functions without identifying functions extensionally. That is an intensional higher-order logic, not a claim of full extensional HOL.

## 4. Boolean and proposition separation

`Bool` remains a data type in `Type₀`. `true` and `false` are Boolean data values, not proofs. Propositions inhabit `Prop`. A proposition about a Boolean expression requires an explicit proposition former (for example, Prop-valued equality); no implicit Bool-to-Prop conversion is provided.

## 5. Consequences

- The Phase 03 base logic is constructive/intuitionistic and does not silently use the law of excluded middle or choice.
- The proof register must not treat a Lean built-in `Classical.choice` dependency as an object-language USDT axiom.
- Function/propositional extensionality, proof irrelevance, UIP/K, and equality reflection require separate named decisions and results.
- Phase 07 must prove soundness/consistency of any later adopted logical extension under its explicit assumptions.
- This proposal does not itself prove consistency of the Phase 03/USDT calculus.

## 6. Maintainer decision and review

**Decision disposition: Approved by the Project Maintainer on 2026-12-29.** Option 1 is adopted: the mandatory Phase 03 base is intuitionistic and intensional. Excluded middle, choice, double-negation elimination, function extensionality, propositional extensionality, proof irrelevance, and UIP/K are not adopted as base assumptions or rules. The distinction between definitional equality, Type-valued identity, and Prop-valued equality is retained. Any future classical or extensional extension must be named, have its assumptions and semantic consequences recorded, and satisfy separate soundness/consistency obligations before use.

This approval settles the governance choice for the Phase 03 base; it does not prove consistency of USDT, discharge M020 for any future extension, independently verify M005, or by itself accept Phase 03 as a whole. The mandatory independent mathematical review of the source-to-target preservation evidence remains outstanding.

The authoring agent materially contributed this proposal and cannot count its own work as independent review.

## 7. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-28 | Initial logical-foundation proposal |
| 0.2.0 | 2026-12-29 | Project Maintainer approved the intuitionistic/intensional base and documented future-extension conditions |

## 7. Related records

- [Phase 03 STT/HOL specification](../math/phase-03/stt-hol-fragment.md)
- [Phase 03 gate report](../math/phase-03/phase-report.md)
- [USDT-M005, M006, M020](../research/proof-register.md)
- [OPEN-PYP-002](../research/open-questions.md)
