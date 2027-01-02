# Phase 03 TODO — STT and higher-order logic integration

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-PHASE03-TODO-001 |
| Version | 0.6.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Stage I Phase 03 work tracker |
| Created | 2026-12-28 |
| Updated | 2027-01-02 |

This checklist is subordinate to the [Mathematical Work Plan](mathematical-work-plan.md) and [Phase Acceptance Criteria](phase-acceptance-criteria.md). Completing code or documentation tasks does not by itself accept the phase.

## Work checklist

- [x] Read the Phase 03 plan, acceptance criteria, Phase 01/02 specifications, proof register, open questions, and verification protocol.
- [x] Define a non-dependent function type as Π with a weakened constant codomain.
- [x] Define a non-dependent product type as Σ with a weakened constant codomain.
- [x] Select a source fragment with higher-order function domains and quantification.
- [x] Define the Prop/Bool distinction, logical constructors, quantifiers, and proposition-valued equality.
- [x] State the elimination boundary for propositions; no unrestricted Prop-to-Type elimination.
- [x] Record classical, choice, extensionality, proof-irrelevance, and UIP/K status.
- [x] Add Phase 03 object-level formation and proof-term rules to the common Derives relation.
- [x] Add Truth and disjunction proof-computation cases.
- [x] Add a Lean source-fragment predicate and identity inclusion into the shared AST.
- [x] Define an independent, sort-disciplined source STT/HOL formation and typing relation over the shared AST.
- [x] Prove non-circular, rule-by-rule derivation and typing preservation by induction over every source inference constructor.
- [x] Prove preservation for the source Truth/disjunction computation cases included in the source fragment.
- [x] Document that no conservativity theorem is claimed and identify its prerequisites.
- [x] Add the Phase 03 proof-register mapping, report, indexes, and pinned Lean CI workflow.
- [x] Formalize an independent source STT/HOL derivation relation and prove a non-circular derivation-preserving translation for every source rule (M005); Lean 4.37.0 source proof code is unchanged from `194b0ec19ccfe2e297271c4fbfe448a952521cac`; latest CI-verified PR #10 snapshot `1bd9b1bf616f6467f756991e995c2dca257ec16c` passes Phase 03 #53290664170, Phase 01/02 regressions #53290664198/#53290664181, docs #53290664169, and PR audit #53290664197; source proof remains unchanged from `194b0ec19ccfe2e297271c4fbfe448a952521cac`.
- [x] Obtain maintainer acceptance of the exact documented limitation and scope for M006 (2026-12-29); no conservativity/reflection theorem or counter-result is claimed, and no future conservativity claim is permitted without a separate theorem and review.
- [x] Confirm that no classical extension is adopted by this base fragment; M020 extension-soundness work is conditional on a future adoption.
- [x] Apply the maintainer-confirmed Phase 00–02 completion/review decision as the Phase 03 entry foundation. Remaining historical report/register labels are documentation synchronization items, not Phase 03 blockers.
- [ ] Obtain eligible independent mathematical review of the exact source/target mapping, specification and axiom report. M005 is mechanized; its independent verification remains a mandatory phase-acceptance gate.
- [x] Record Project Maintainer approval of ADR-PYP-004 and the M006 documented-limitation route (2026-12-29).
- [ ] Record final Phase 03 acceptance only after the mandatory eligible independent mathematical review.

## Evidence boundary

The M005 source proof uses the shared AST and judgment indices, but source typing premises are exclusively `STTDerives`; the sole target-side premise is validation of the global environment for the empty context. The theorem does not consume an already-derived target typing judgment.



A passing Lean build checks the independent source derivation relation and preservation theorem under Lean 4.37.0. M005 is mechanized but still requires eligible independent mathematical review. M006's exact documented-limitation route was approved by the Project Maintainer on 2026-12-29; a conservativity theorem is not claimed. Phase 03 itself remains In Review until eligible independent mathematical review is recorded. CI is not a consistency proof or phase acceptance.
