# Stage I — Phase 02 Completion and Gate Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE02-REPORT-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-27 |
| Phase | Stage I / Phase 02 — Dependent type foundation |
| Baseline commit | 360c2cfc1eb1c6a93c38cf144d05645afcc09219 |
| Working branch | research/phase02-dependent-foundation-2026-12 |
| Formalization source | formalization/lean/PyProof/DependentCore.lean; Lean 4.37.0 |
| Review PR | [#9 — Stage I Phase 02](https://github.com/KaiArsano/Pyproof/pull/9) |

## 1. Executive disposition

This submission provides a detailed candidate specification for the dependent core of the unified USDT calculus, a proposed universe-hierarchy decision record, a bounded Lean 4.37.0 reference formalization, an axiom-dependency report, a theorem/requirement crosswalk, and a Phase 02 work tracker.

**Disposition: Phase 02 deliverables submitted for review; Phase 02 is not Accepted and is not Conditionally Accepted.**

The required mathematical outputs have not all been gained. In particular, the current Lean artifact does not encode the full context-indexed USDT formation/typing derivation system and does not prove the general weakening and substitution theorems, object-level universe consistency/admissibility, or general inductive-definition admissibility. It checks selected algebraic and host-theory reference constructions only. The specification deliberately records these gaps rather than describing compilation as proof of the proposed calculus.

Phase 00 and Phase 01 PRs #7 and #8 are merged, but their repository gate reports and the governing plan/criteria remain In Review with maintainer dispositions pending. Phase 02 is therefore advanced as provisional research only. This report does not override the Phase Acceptance Criteria entry gate that Phase 01 must be accepted before Phase 02 acceptance.

## 2. Scope and deliverables

The branch adds or updates:

- `docs/math/phase-02/dependent-core.md`: candidate universe rules, Π/Σ/identity formation and typing, eliminators, computation equations, initial inductive families, positivity restrictions, termination policy, and theorem assessment.
- `docs/decisions/ADR-PYP-003-universe-hierarchy.md`: proposed universe and closure policy; decision disposition remains Pending.
- `formalization/lean/PyProof/DependentCore.lean`: bounded reference formalization for the sort algebra, host Π/Σ/identity examples, indexed vectors, a strict-positivity certificate grammar, a well-foundedness certificate interface, and syntax-level de Bruijn equations.
- `formalization/lean/PyProof.lean`: axiom-dependency report for the named Phase 01 structural and Phase 02 reference theorems.
- `docs/plans/phase-02-todo.md`: work tracker with outstanding proof and acceptance tasks.
- A Phase 02 Lean workflow, documentation-index updates, controlled-document validation coverage, and theorem/open-question register updates.

No Rust kernel, product implementation, Python frontend, or product trusted-computing-base change is introduced.

## 3. Candidate mathematical design

### 3.1 Universe policy

The proposal is:

- `Prop : Type₀` and `Typeᵢ : Typeᵢ₊₁`; no self-containing universe is admitted.
- Type universes are cumulative by level inclusion, and cumulativity is separate from definitional equality.
- Π into Prop is impredicative; Π into Type uses the maximum of the domain rank and codomain level.
- Data-valued Σ is predicative and uses the maximum of its Type-valued domain and codomain levels. No Σ-into-Prop or Prop-domain Σ rule is included in the base proposal.
- Identity over a Type-valued carrier remains in that carrier's Type universe. UIP/K, general proof irrelevance, and extensionality are not assumed.
- The named Type-valued initial inductives are proposed to have large elimination into Prop or Type, subject to admissibility. Elimination restrictions for inductives whose result sort is Prop are deferred to Phase 03.

These are candidate design decisions, not accepted project governance. OPEN-PYP-003 remains open pending maintainer disposition of ADR-PYP-003 and the required metatheory.

### 3.2 Dependent core and inductive fragment

The specification gives Π introduction/application and β; Σ introduction/projections, a derived dependent Σ eliminator using the existing projection/substitution syntax, projection computation, and a candidate Σ-η conversion; identity reflexivity/J and the J computation rule; and constructor, dependent-eliminator, and computation rules for Type-valued Empty, Unit, Nat, List, and indexed Vec. The Type-valued `Empty` constructor is explicitly distinguished from proposition-valued `Falsity`, whose elimination is Phase 03 work. It also supplies the formation/typing boundary for primitive Bool and Int terms, including the existing non-dependent Boolean conditional.

The rule inventory uses the Phase 01 context-indexed AST and records the binder depths of each dependent motive and recursive branch. It does not introduce a separate DTT syntax or kernel. Proposition-valued inductives and their elimination restrictions remain Phase 03 work.

### 3.3 Admissibility and termination policy

The initial positivity discipline accepts only explicitly described shapes. Recursive occurrences in function domains are rejected; unsupported constructors require a separate variance/positivity rule and proof. Parameters must be uniform in the initial fragment, indices must be well formed, and each recursor must expose structurally decreasing recursive arguments. Unrestricted fixpoints and arbitrary non-terminating type-level definitions are excluded.

The Lean `ConstructorShape` development formalizes only its small certificate grammar. `TerminationCertificate` stores a well-founded relation and proof, but it is not a general recursive-definition checker and does not prove normalization of the full conversion system.

## 4. Required-result assessment

The distinction in this table is deliberate: “specified” means a candidate rule set is written; “partially checked” means a Lean reference result covers only the listed subclaim; neither means the corresponding mandatory theorem has been established.

| Plan requirement | Evidence in this submission | Result gained? |
|---|---|---|
| Universe hierarchy and universe formation rules | Explicit candidate Prop/Type hierarchy and formation policy; Lean sort algebra checks the encoded successor/closure functions | **Partially.** Candidate rules are specified and small algebraic consequences checked; object-level universe admissibility/consistency is not proved. |
| Dependent Π types | Formation/intro/application rules and β equation; host-level Lean Π example and β lemma | **Partially.** Specification and host example exist; no complete object-level derivation system or soundness proof. |
| Dependent Σ types | Predicative formation, introduction, projections, derived dependent elimination through projections/substitution, projection computation, and candidate Σ-η; host-level Lean Σ examples/projection lemmas | **Partially.** Candidate rules are specified and host projections checked; Σ-η/conversion and object-level derivation/metatheory are unproved. |
| Identity types and eliminator | Type-valued identity formation, reflexivity, J, motive binder order and β equation; host-level transport/J examples | **Partially.** Host construction checks; object-level typing/derivation and interaction with Phase 03 equality are not proved. |
| Inductive types and indexed families | Candidate rules for Empty, Unit, Nat, List and Vec; a host-level indexed Vec example | **Partially.** The finite family specification exists; a general object-level inductive declaration checker and indexed-family admissibility theorem do not. |
| Introduction, elimination and computation rules | Candidate rules for the listed Phase 02 constructors/eliminators; β/projection/J/iota equations | **Specified, not fully mechanized.** Rules are not implemented as a complete derivation relation and not proved sound. |
| Substitution and context rules | Phase 01 renaming/substitution functions reused; syntax-level weakening and newest/older-variable substitution equations checked | **Not gained as a theorem.** M017/M018 judgment-preservation is unproved. |
| Positivity/admissibility conditions | Explicit restricted shape grammar and a Lean proof rejecting recursive occurrences in function domains | **Partially.** The certificate grammar is checked; general inductive admissibility and generated-eliminator soundness are unproved. |
| Termination conditions for type-level recursion | Structural-recursion policy and a well-foundedness certificate interface; arbitrary fixpoints excluded | **Partially.** Conditions are specified; no general termination/normalization theorem or effective checker is provided. |

### 4.1 Proof-register disposition

| Theorem ID | Required result | Current submission evidence | Current status |
|---|---|---|---|
| USDT-M002 | Context and substitution properties for typing judgments | Candidate rules and syntax functions only; no general derivation preservation | In progress |
| USDT-M003 | Universe hierarchy consistency/admissibility | Candidate hierarchy and bounded sort algebra only | In progress |
| USDT-M004 | Inductive positivity, formation and admissibility | Restricted positivity certificates only | In progress |
| USDT-M017 | Weakening | Syntax-level variable weakening equation only | In progress |
| USDT-M018 | Substitution preservation | Syntax-level newest/older variable equations only | In progress |
| USDT-M021 | Universe formation, cumulativity, impredicativity and inductive closure admissibility | Candidate rule inventory and bounded sort algebra only | In progress |

None of these rows is promoted to Mechanized metatheory by this submission. The exact requirements and dependencies remain in [Proof Register](../../research/proof-register.md).

## 5. Formalization and verification evidence

The Phase 02 research module imports `PyProof.CoreSyntax` and uses the repository-pinned Lean 4.37.0 toolchain with Lean core/Std only. It is not the PyProof product kernel and does not settle the project-wide proof-assistant choice in OPEN-PYP-004.

The module's claim boundaries are:

- `SortFormation`, `piResultSort`, `sigmaResultSort`, `identityResultSort`, and `CumulativeSort`: bounded formalization of the proposed sort algebra, not a consistency theorem for object-level USDT.
- `PiType`, `SigmaType`, `Identity`, `identityJ`, and `identityTransport`: selected host-theory dependent constructions and computation examples, not a derivation-preserving interpretation of the full USDT rules. The candidate object-level Σ-η conversion and derived eliminator are not proved by these host examples.
- `ConstructorShape`, `RecFree`, `HasRecursiveOccurrence`, and `StrictlyPositive`: a restricted certificate grammar, not a complete parser/admissibility checker.
- `TerminationCertificate`: well-foundedness evidence interface, not a general object-language recursion mechanism or normalization proof.
- `weakenVariable`, `substituteNewestVariable`, and `substituteOlderVariable`: syntax equations, not weakening/substitution preservation for typing judgments.

**Verified exact PR head:** `2134b18a5d359f0f6de997277b4d6604a27f9f60`.

| Check | Run | Result |
|---|---:|---|
| Phase 02 Lean 4.37.0 research formalization | [#52088690965](https://github.com/KaiArsano/Pyproof/actions/runs/52088690965) | **Success** |
| Phase 01 structural formalization regression | [#52088690968](https://github.com/KaiArsano/Pyproof/actions/runs/52088690968) | **Success** |
| Controlled documentation validation | [#52088691099](https://github.com/KaiArsano/Pyproof/actions/runs/52088691099) | **Success** |
| PR inventory and evidence audit | [#52088690997](https://github.com/KaiArsano/Pyproof/actions/runs/52088690997) | **Success** |

The Lean job verified Lean 4.37.0, passed the unfinished-proof-placeholder guard, completed `lake build`, and ran `lake env lean PyProof.lean`. The expanded axiom report found:

- No Lean-reported axiom dependencies for the named sort-formation/successor/Π-closure lemmas; the Type-valued identity formation lemmas; the Π β, Σ projection β, identity transport/J β, strict-positivity exclusion, and well-foundedness-certificate theorems.
- `propext` and `Classical.choice` on the three Sigma closure/no-Prop closure theorems and the Type cumulativity/Prop-exclusion theorems.
- `propext` on the indexed-vector map identity/composition lemmas and syntax-level weakening/substitution equations.
- The Phase 01 lookup/M001/M024 theorem outputs continue to report Lean built-ins `propext`, `Classical.choice`, and `Quot.sound` as listed in the earlier Phase 01 report.

The placeholder scan found no `sorry` or `admit` in the `PyProof` formalization directory. The output is a tool-generated axiom dependency report, not a proof of the mathematical soundness of the candidate USDT rules. All listed dependencies are Lean's built-in axioms; this submission adds no project-declared axioms. The exact named theorem dependencies are preserved in the workflow log linked above.

A successful build establishes reproducibility and type-checking of these Lean declarations only. It does not prove the outstanding USDT-M002/M003/M004/M017/M018/M021 obligations and is not independent mathematical review or phase acceptance.

## 6. Dependencies, assumptions, and exclusions

- Phase 00 and Phase 01 repository gate reports remain In Review. The user-provided statement that those phases are complete does not itself record the outstanding maintainer dispositions in the repository.
- ADR-PYP-003 is In Review / Pending. OPEN-PYP-003 remains open.
- OPEN-PYP-004 remains open; Lean 4.37.0 is pinned for this research artifact only.
- The Phase 03 STT/HOL specification owns the Boolean/proposition relationship, Prop-valued inductives, classical assumptions, extensionality, and the logical equality relationship.
- Phase 06 owns full conversion, normalization, confluence/correctness, and decidability.
- Phase 07 owns integrated metatheory and logical consistency.
- Phase 04/05 dynamic, heap, mutation, aliasing, and effect-sensitive semantics are not established here.
- No Python-to-USDT correspondence, Rust implementation assurance, full type safety, novelty, or product-readiness claim follows from this work.

## 7. Acceptance and downstream restrictions

**Decision: In Review; not Accepted and not Conditionally Accepted.**

Phase 02 can be accepted only after:
1. the Phase 00/Phase 01 entry foundations and current governance documents are dispositioned under the Phase Acceptance Criteria;
2. the maintainer accepts or rejects ADR-PYP-003;
3. a context-indexed object-level typing/formation derivation system is supplied for the declared rules;
4. USDT-M002, M017, and M018 are proved for all applicable Phase 02 constructors and judgments;
5. USDT-M003 and M021 universe admissibility/consistency obligations are proved under explicit assumptions;
6. USDT-M004 general inductive admissibility is proved for the declared family/constructor language;
7. an eligible independent verifier reviews the exact formalization, claims, assumptions, axiom report, and PR head; and
8. the Project Maintainer records the explicit phase decision.

Until those conditions are met, this specification and Lean artifact are provisional research material. They must not be cited as an accepted foundation for Phase 03–07 or for a future product kernel.

## 8. Handover

- Baseline: `360c2cfc1eb1c6a93c38cf144d05645afcc09219`.
- Branch: `research/phase02-dependent-foundation-2026-12`.
- Formalization: `formalization/lean/PyProof/DependentCore.lean`.
- Specification: `docs/math/phase-02/dependent-core.md`.
- Decision proposal: `docs/decisions/ADR-PYP-003-universe-hierarchy.md`.
- Work tracker: `docs/plans/phase-02-todo.md`.
- No merge or phase acceptance is requested by the automation; maintainer review and decision remain required.

## 9. Change history

| Version | Date | Change |
|---|---|---|
| 0.1.0 | 2026-12-27 | Initial Phase 02 completion/gate report with requirement-by-requirement result assessment and evidence boundaries |
