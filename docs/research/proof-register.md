# USDT and PyProof Proof Register

**Document ID:** REG-PYP-PROOFS-001  
**Version:** 0.3.1  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Mandatory mathematical, semantic, program-verification, and kernel-assurance obligations  
**Created:** 2026-12-12  
**Updated:** 2026-12-28

## 1. Purpose

This register is the summary-level theorem and assurance inventory. It is not itself a proof. Each obligation must be refined into exact statements, assumptions, dependencies, artifacts, and independent-review records before its status changes.

## 2. Status vocabulary

- **Not started** — no proof or implementation evidence submitted.
- **In progress** — work exists but required evidence is incomplete.
- **Proposed** — a candidate statement, rule, or assurance argument awaits review.
- **Mechanized metatheory** — a theorem is checked by a pinned external proof assistant under the [Verification Protocol](verification-protocol.md); this is not USDT-kernel validation.
- **USDT-kernel checked** — a proof object is accepted by the specified Rust kernel version.
- **Independently reviewed** — an eligible verifier examined the stated artifact and scope.
- **Conditionally accepted** — accepted only with explicit open obligations and restrictions.
- **Rejected** — the statement or evidence failed review.
- **Superseded** — replaced while retaining traceability.

Status must identify the artifact commit, checker/tool version, assumptions, and review scope. "Mechanized metatheory", "USDT-kernel checked", and "Independently reviewed" are distinct evidence claims.

## 3. Mandatory USDT mathematical obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Artifact / reviewer | Status |
|---|---|---:|---|---|---|---|
| USDT-M001 | Syntax, contexts, declarations, and judgments are well formed under the selected grammar. | 01 | Phase 00 requirements | Complete shared term grammar, formal syntax, declaration lookup, mandatory judgment interfaces, and formation evidence | Lean 4.37.0; exact code/specification revision 0a5227eb1acc22313fb1a69f871aeb8d5d238212; Lean run #52085309358; second reviewer pending | Mechanized metatheory |
| USDT-M002 | Typing judgments satisfy the selected context and substitution properties. | 02 | M001, M017, M018 | Complete context-indexed derivation rules and general weakening/substitution preservation for the declared Phase 02 judgments | Phase02Rules.Derives encodes the declared judgments. A general-type variable-rule weakening case is proved assuming weakened type formation, and newest/older variable substitution cases are proved assuming the required type-substitution equality; closed-Nat instances discharge these premises. The inductions over all derivation constructors and type-formation judgments remain absent | In progress |
| USDT-M003 | The selected universe hierarchy satisfies its stated consistency/admissibility conditions. | 02 | M001, M021 | Exact universe rules plus object-level admissibility/consistency metatheory for the integrated calculus | Object-level sort inversion, strict non-self-formation, and local parameter-level bounds in the restricted family checker are mechanized. Integrated calculus consistency/admissibility and ADR-PYP-003 disposition remain open | In progress |
| USDT-M004 | Inductive definitions and eliminators satisfy positivity, formation, and admissibility conditions. | 02 | M001, M021 | Formal general positivity/admissibility result for the declared inductive language and generated eliminators | The fixed six-family checker now validates family-tag-specific parameter/index signatures, parameter/result universe levels, uniform recursive parameters, typed recursive indices, left-to-right field telescopes, strict positivity, unique constructor names, Empty-only nullary policy, and branch-binder arity; it has proof-relevant soundness and negative regression cases. List/Vec/Identity are checked at arbitrary Type levels. Generated-eliminator derivability/type safety and arbitrary user-defined families remain open | In progress |
| USDT-M005 | The selected STT embedding preserves typing and derivations. | 03 | M001–M004, M020 | Independent source derivation system; rule-by-rule translation/preservation proof | `SourceSTT.STTDerives` supplies independent source formation/typing rules over the shared AST; `sttEmbeddingPreservesDerivations` proves preservation by induction over every source constructor and `sttEmbeddingPreservesTyping` specializes it. No target typing derivation is an input; the validated global-environment premise is shared at the empty-context boundary. Current PR #10 code-bearing snapshot `b52c91ade5064ed11f752ec8d02d3eb53a8c0a77`; Phase 03 Lean #53291012115; Phase 01/02 regressions #53291012170/#53291012121; docs #53291012165; PR audit #53291012152; source proof remains unchanged from `194b0ec19ccfe2e297271c4fbfe448a952521cac`; host dependencies: `propext`, `Classical.choice`, `Quot.sound`. Independent mathematical review pending | Mechanized metatheory |
| USDT-M006 | The selected STT fragment is conservative under the declared translation/logic, or its precise limitation/counter-result is documented. | 03 | M005, M020 | Conservativity/reflection proof or explicit scope limitation/counter-result | No conservativity/reflection theorem or counter-result is claimed. The Phase 03 specification records the comparison scope and no-overclaim restriction. The Project Maintainer approved this documented-limitation route and exact scope on 2026-12-29; any future conservativity claim requires a separate theorem and review | Conditionally accepted |
| USDT-M007 | State-independent dynamic refinement is justified by valid runtime evidence. | 04 | M001–M004 | Typing and operational safety proof for the immutable/state-independent fragment | Latest passing PR #11 head before this proof-register-only update: `ce87ed9828ee3c86466724352e85108eddb3f7d4`; Phase 04 Lean #53291691837, Phase 03/02/01 regressions #53291691818/#53291691927/#53291691803, docs #53291691909, audit #53291691805. `successfulCastPreservesTyping` proves successful exact-match payload typing; `acceptedRefinementValidationDerivesRuntimeRefinement` derives the object-level refinement judgment from accepted descriptor provenance plus context/type/payload premises; `acceptedRefinementValidationProducesTypedEvidence` derives typed evidence without separately assuming runtime refinement; `dynamicTypePatternMatchSound` remains limited to one whole vector-length wildcard. Host dependencies: cast preservation `propext`, `Classical.choice`, `Quot.sound`; vector pattern `propext`, `Classical.choice`; the generic and direct accepted-evidence/refinement theorems `propext`, `Classical.choice`, `Quot.sound`. The specific immutable validation bridge finding is addressed. General dynamic progress/preservation, full dynamic soundness, arbitrary dependent-index matching, and heap/state safety remain open; independent review pending | In progress |
| USDT-M008 | Dynamic precision/compatibility rules preserve the guarantees actually adopted by the design. Gradual guarantees are conditional on an approved graduality decision. | 04 | M007, OPEN-PYP-001 | Formal results for the selected relation; no unstated gradual guarantee | `ExactDynamicCompatibility` is exact type-expression equality, has reflexivity/symmetry/transitivity results, and is now used directly by operational test/cast match and mismatch cases. The relation is not gradual consistency; ADR-PYP-005 remains Pending and the Project Maintainer's disposition is required. No precision ordering or gradual guarantee is adopted | In progress |
| USDT-M009 | State and effect transitions preserve the selected typing guarantees. | 05 | M007, heap/alias rules | Operational metatheory | TBD | Not started |
| USDT-M010 | Type-level normalization/termination holds for the precisely named fragment. | 06 | M001–M009 as applicable | Formal proof with exact fragment boundary | TBD | Not started |
| USDT-M011 | The algorithmic conversion/checking procedure is sound and complete for the specified judgment, or its exact one-sided guarantee is stated. | 06 | M001–M010 | Algorithmic correspondence proof | TBD | Not started |
| USDT-M012 | Subject reduction / type preservation holds for the integrated operational semantics. | 07 | M001–M011, M018, M022 | Formal proof | TBD | Not started |
| USDT-M013 | Progress holds with exact permitted outcomes: value, explicit exception/dynamic failure, or another evaluation step. | 07 | M001–M009, M019, M023 | Formal proof; divergence defined as an infinite sequence | TBD | Not started |
| USDT-M014 | Reduction is confluent or the named alternative conversion-correctness property holds. | 07 | M010–M011 | Formal proof | TBD | Not started |
| USDT-M015 | The selected logical foundation is consistent under explicitly stated assumptions. This is distinct from universe admissibility. | 07 | M003, M020 | Relative/absolute consistency argument with assumption register | TBD | Not started |
| USDT-M016 | The integrated dynamic extension is sound for the exact adopted rules and semantics. | 07 | M007–M009, M022, M023 | Formal proof over integrated operational semantics | TBD | Not started |
| USDT-M017 | Weakening is admissible for the specified judgments. | 02/07 | M001 | Separate theorem and proof for type formation and typing across all Phase 02 constructors | m017WeakeningVariableRule proves the Derives variable constructor for an arbitrary type when its weakened type-formation judgment is supplied; m017WeakeningNaturalVariable derives this premise for closed Nat. The type-formation weakening induction and all other typing constructors/binders/eliminators remain unproved | In progress |
| USDT-M018 | Substitution preserves well-formedness and typing for the specified judgments. | 02/07 | M001, M017 | Separate theorem and proof for type formation and typing across all Phase 02 constructors | m018SubstitutionNewestVariableRule and m018SubstitutionOlderVariableRule prove the arbitrary-type variable cases under an explicit type-substitution equality premise; the closed-Nat instances discharge that premise. The equality for arbitrary dependent types and substitution induction across all typing/type-formation constructors and binders remain unproved | In progress |
| USDT-M019 | Canonical forms holds for each relevant type/value constructor and permitted runtime outcome. | 07 | M001–M004, M007, M009 | Constructor-by-constructor theorem family | TBD | Not started |
| USDT-M020 | Classical principles and extensions preserve the declared logical properties under their explicit assumptions. | 03/07 | Selected STT/logical policy | Explicit assumption inventory and separate soundness/consistency result per adopted extension | ADR-PYP-004 v0.2.0's intuitionistic/intensional base was approved by the Project Maintainer on 2026-12-29. No classical or extensional extension is adopted; no extension-soundness theorem is due for the current base. Any future extension reopens this obligation | Conditionally accepted |
| USDT-M021 | Universe formation, cumulativity, impredicativity, and inductive closure are admissible for the selected hierarchy. | 02 | M001 | Exact rule inventory and universe admissibility metatheory | Strict object-level sort formation and the restricted initial-family parameter/result-level bounds are mechanized; the full integrated hierarchy, cumulativity/impredicativity admissibility, and inductive-closure admissibility/consistency remain open | In progress |
| USDT-M022 | Runtime refinement evidence remains valid or is invalidated soundly across heap updates, aliases, and state transitions. | 05/07 | M007, M009, heap/alias semantics | State-aware preservation/refinement proof | TBD | Not started |
| USDT-M023 | Exception and dynamic-failure transitions preserve the declared typing and progress outcomes. | 05/07 | M007, M009, M019 | Formal operational result | TBD | Not started |
| USDT-M024 | Context extension, declaration formation, and environment well-formedness are preserved by the core judgments. | 01/02 | M001 | Separate formation and preservation lemmas | Lean 4.37.0; exact code/specification revision 0a5227eb1acc22313fb1a69f871aeb8d5d238212; Lean run #52085309358; conditional structural scope; second reviewer pending | Mechanized metatheory |

Rows M017–M024 are separate theorem-level obligations, not optional restatements. Additional lemmas discovered from the inference-rule inventory must receive new IDs.

## 4. Python semantic correspondence obligations

A single broad Python theorem is not sufficient for every language feature. Each supported feature must create a row or linked sub-register entry using this template:

| Field | Required content |
|---|---|
| Feature ID | PYSEM-Mxxx plus a stable feature suffix if needed |
| CPython baseline | Version, patch release, build configuration, platform, and relevant flags |
| Python construct | Exact syntax and runtime behavior claimed |
| USDT model | Formal values, state, effects, exceptions, and evaluation rules |
| Translation | Source-to-USDT rule and source-location mapping |
| Claim | Exact simulation, correspondence, or refinement statement |
| Assumptions | Native contracts, external calls, environment, and excluded behaviors |
| Conformance | Reference tests and corpus, separately from proof |
| Artifact/review | Formal artifact, reproducible command, and independent reviewer |
| Status | Not started until the evidence is complete |

| ID | Claim / obligation | Phase | Required evidence | Status |
|---|---|---:|---|---|
| PYSEM-M001 | The declared Python-to-USDT translation preserves the modeled execution meaning for each claimed feature. | 08 | Feature-indexed simulation/correspondence proofs | Not started |
| PYSEM-M002 | The claimed Python construct coverage matches the versioned coverage catalogue. | 08 | Coverage catalogue and CPython conformance evidence | Not started |
| PYSEM-M003 | Each supported Python feature has an explicit semantic, translation, and proof obligation record. | 08 | Completed per-feature template rows; unsupported features excluded from claims | Not started |

The initial reference snapshot is Python Language Reference 3.15 / CPython 3.15.3. Concurrency, thread interleavings, and free-threaded execution remain excluded from the initial subset unless a later reviewed model adds them.

## 5. Program-verification obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Status |
|---|---|---:|---|---|---|
| PVER-M001 | Verification-condition generation is sound for the declared program logic and Python subset. | 09 | PYSEM rows for used features, USDT metatheory | Formal soundness proof | Not started |
| PVER-M002 | A reported counterexample denotes a valid violating execution in the modeled semantics. | 09 | Python model and exception/state rules | Formal definition, validation tests, and correspondence evidence | Not started |

## 6. Kernel and implementation-assurance obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Status |
|---|---|---:|---|---|---|
| KERN-M001 | The Rust checker implements the specified syntax, typing, conversion, and proof-object checking rules within its declared scope. | 11 | Phase 10 specification; relevant USDT results | Reference-model correspondence/conformance evidence, tests, and implementation report | Not started |
| KERN-M002 | Invalid, malformed, unsupported, or resource-exhausted proof objects cannot produce a successful validation result. | 11 | KERN-M001 | Fail-closed argument, negative/adversarial tests, and audit | Not started |
| KERN-M003 | The Rust checker TCB and its residual implementation trust assumptions are accurately stated and independently assessed. | 10/11 | ADR-PYP-001, Phase 10 TCB specification | TCB/dependency inventory, source/unsafe-code audit, conformance report, and residual-risk record | Not started |

KERN-M003 is an implementation-assurance obligation, not a theorem that the Rust code is formally verified. If the assurance target changes, update this row and ADR-PYP-001.

## 7. Per-claim evidence record

Before changing any entry from Not started, record:

- exact theorem/property statement or implementation claim;
- definitions, assumptions, scope, and exclusions;
- source specification and stable section;
- proof artifact or implementation evidence;
- checker/tool/kernel version and reproducible command;
- dependencies, axioms, imports, and trust assumptions;
- tests, explicitly distinguished from proof;
- independent review scope, reviewer, and result;
- limitations, open obligations, and phase decision.

## 8. Axiom and assumption discipline

Every axiom, postulate, trusted external theorem, native contract, runtime oracle, platform assumption, or semantic abstraction must be listed and linked to dependent results. No hidden axiom is permitted.

## 9. Register change control

A new claim receives a stable ID. Existing IDs are not reused. Corrections to statements or dependencies must be recorded with rationale. A superseded claim remains traceable to its replacement. A phase cannot be accepted while a mandatory row is omitted from its gate or silently grouped under a vague summary.


## 10. Phase 01 register update (2026-12-26)

The independent review report identified a global declaration-lookup gap, an identity-eliminator carrier discrepancy, and an unrestricted RuntimeResult.value payload. The corrected PR head `81c3fe70cab0c504935b59e7f6b0f82872012f06` adds namespace-sensitive TypeNameLookup/TermNameLookup, tracks the declaration's preceding environment, requires globalTypeFormation/globalTermTyping fields in JudgmentFamily, clarifies the identity carrier as an inferred typing annotation, and makes RuntimeResult.value carry a proof-restricted Value. Exact-head CI passed on final PR head `2676fe39fb598af1d66083bcdd13a779ec6bcc1d`: Lean [#51919878998](https://github.com/KaiArsano/Pyproof/actions/runs/51919878998), documentation [#51919879092](https://github.com/KaiArsano/Pyproof/actions/runs/51919879092), and PR audit [#51919879056](https://github.com/KaiArsano/Pyproof/actions/runs/51919879056). The expanded axiom audit includes `typeNameLookupSortWellFormed` and `termNameLookupTypeWellFormed`; both report Lean built-in `propext`, `Classical.choice`, and `Quot.sound`. Existing M001/M024 results also compile; M024 context extension and lookup weakening report `propext`, while the declaration/environment formation results report `propext`, `Classical.choice`, and `Quot.sound`. No project-specific axioms or unfinished proof placeholders are declared. M001 and M024 are recorded as **Mechanized metatheory** only at this structural scope; second independent review, maintainer acceptance, and Phase 00 disposition remain pending. M017/M018 and the general weakening/substitution preservation theorems remain open.


## 11. Phase 01 grammar-completeness update (2026-12-27)

The second independent verification confirmed that the prior global lookup, identity-carrier, and runtime-value corrections were present, and identified missing term syntax corresponding to Unit, Nat, List, Vec, Truth, Falsity elimination, and disjunction. The formal specification and Lean AST now include:

- Unit value and dependent elimination;
- natural zero/successor and dependent natural elimination;
- list nil/cons and dependent list elimination;
- vector nil/cons and indexed dependent vector elimination;
- Truth introduction/elimination;
- Empty/Falsity elimination to an explicit target type;
- left/right disjunction introduction and dependent elimination.

The motive and branch contexts are indexed by their binder arities; renameExpr and substituteExpr traverse these constructors with the matching lifts. The exact code/specification revision is 0a5227eb1acc22313fb1a69f871aeb8d5d238212. Its exact-head CI passed: Lean 4.37.0 [#52085309358](https://github.com/KaiArsano/Pyproof/actions/runs/52085309358), documentation validation [#52085309377](https://github.com/KaiArsano/Pyproof/actions/runs/52085309377), and PR audit [#52085309407](https://github.com/KaiArsano/Pyproof/actions/runs/52085309407).

This is a syntax-completeness correction, not a claim that the new constructors' typing, computation, or admissibility rules are complete. Those rules remain allocated to Phases 02/03. USDT-M001/M024 remain mechanized structural evidence at their stated scope; independent review, Phase 00 disposition, and maintainer approval remain pending. USDT-M017/M018 remain open.


## 12. Phase 02 candidate reference formalization update (2026-12-27)

The Phase 02 branch adds `formalization/lean/PyProof/DependentCore.lean` under Lean 4.37.0. It checks a proposed sort-algebra encoding, selected host-level Π/Σ/identity and indexed-vector examples, a restricted strict-positivity certificate language, a well-foundedness-certificate interface, and a few syntax-level de Bruijn weakening/substitution equations. `PyProof.lean` reports the axiom dependencies of the named reference results. The artifact does not encode a context-indexed USDT derivation system, a complete object-level universe calculus, or a general inductive declaration checker.

Accordingly, M002/M003/M004/M017/M018/M021 are **In progress**, not Mechanized metatheory. A successful Lean build will establish only that the stated Lean declarations type-check under the pinned toolchain. It will not establish object-level USDT consistency, general positivity/admissibility, or judgment-wide weakening/substitution. The Phase 02 specification and gate report contain the claim-by-claim limitations and required closure evidence. Independent review and maintainer disposition remain pending.


## 13. Phase 02 object-level rule and bounded metatheory update (2026-12-28)

The earlier candidate-only Phase 02 entry is superseded by the formalization source revision 41fa68ce71227a24459a6f35d5aadd559970c42f. The final full-repository verification snapshot was PR head 7d02079c3aaa807c64e7cef6a3360e521241d1a1. The branch now contains:

- formalization/lean/PyProof/Phase02Rules.lean: a context-indexed object-level Judgment/Derives relation for the declared Phase 02 initial fragment, plus the listed one-step Computation rules.
- formalization/lean/PyProof/Phase02Meta.lean: proofs of strict universe-sort growth, no Type/Prop self-formation, finite initial-family positivity certificates, and Nat/List/Vec structural-decrease properties.
- formalization/lean/PyProof.lean: an expanded axiom-dependency inventory for these named results.

The exact-head runs all passed: Phase 02 Lean [#52243443875](https://github.com/KaiArsano/Pyproof/actions/runs/52243443875), Phase 01 regression [#52243443961](https://github.com/KaiArsano/Pyproof/actions/runs/52243443961), documentation validation [#52243443862](https://github.com/KaiArsano/Pyproof/actions/runs/52243443862), and PR audit [#52243443879](https://github.com/KaiArsano/Pyproof/actions/runs/52243443879).

The named Phase 02 results noTypeSelfFormation, noPropSelfFormation, sortFormationStrictGrowth, initialFamiliesStrictlyPositive, initialFamilyAdmissible, and the Nat/List/Vec strict-decrease theorems report no Lean axiom dependencies. The Type-cumulativity transitivity theorem reports built-in propext and Classical.choice. These results are bounded and do not prove full integrated calculus consistency, general inductive declaration admissibility, derivation-preserving weakening/substitution, or full normalization.

Accordingly, USDT-M002/M003/M004/M017/M018/M021 remain **In progress**. The object-level derivation relation is now present, but M017/M018/M002 require separate proofs for every applicable judgment constructor. M003/M021 require full accepted-universe admissibility/consistency; M004 requires the general supported declaration language and generated-eliminator admissibility. Independent review and maintainer acceptance remain pending. The earlier Phase 02 exact-head note is retained below as historical evidence and is not the current-head record.

## 16. Phase 02 final documentation/CI snapshot (2026-12-28)

Full repository snapshot `78a77eb546be5fbee7ec659cea08a97e36b3a05f` passed all four exact-head checks:
- Phase 02 Lean 4.37.0: [#52278085981](https://github.com/KaiArsano/Pyproof/actions/runs/52278085981) — success.
- Phase 01 regression: [#52278085921](https://github.com/KaiArsano/Pyproof/actions/runs/52278085921) — success.
- Documentation validation: [#52278085884](https://github.com/KaiArsano/Pyproof/actions/runs/52278085884) — success.
- PR audit: [#52278085971](https://github.com/KaiArsano/Pyproof/actions/runs/52278085971) — success.

This snapshot includes the fixed six-family universe-aware declaration checker, family-tag-specific parameter/index signatures, parameter/result universe bounds, the Empty-only nullary policy, negative declaration tests, all-level List/Vec/Identity admission, generic variable-rule M017/M018 cases with explicit premises, the expanded Lean axiom report, and synchronized Phase 02 specification, TODO, README, open-question register, and gate report.

All six mandatory theorem IDs M002, M003, M004, M017, M018, and M021 remain In progress. Independent mathematical review and maintainer acceptance remain pending. The CI result is not an acceptance decision.

## 15. Phase 02 universe-aware fixed-family checker and rule-case update (2026-12-28)

The current full PR/repository head at the time of this note is `a77c99102acacb202eb0b891ddefa8201430cbfa`. All four exact-head workflows passed:

- Phase 02 Lean 4.37.0: [#52276679391](https://github.com/KaiArsano/Pyproof/actions/runs/52276679391) — success.
- Phase 01 regression: [#52276679358](https://github.com/KaiArsano/Pyproof/actions/runs/52276679358) — success.
- Documentation validation: [#52276679386](https://github.com/KaiArsano/Pyproof/actions/runs/52276679386) — success.
- PR audit: [#52276679447](https://github.com/KaiArsano/Pyproof/actions/runs/52276679447) — success.

The declaration checker now tags the six supported built-in families and rejects declarations whose parameter/index telescope disagrees with that tag. It checks parameter-level telescope arity and upper bounds against the family result level, requires an empty constructor list exactly for the Type-valued Empty family, rejects duplicate constructor names, and retains the recursive-parameter/index/telescope/positivity/branch checks. List, Vec, and Type-valued Identity declarations are accepted at every natural-number Type level; Empty, Unit and Nat remain at Type₀. Negative examples exercise malformed family signatures, parameter levels, constructor names, recursive arguments, positivity positions, branch arities, and Empty policy.

The M017/M018 progress is now more accurately decomposed:
- m017WeakeningVariableRule is a derivation rule case for arbitrary variable types, provided the weakened type-formation judgment is supplied. m017WeakeningNaturalVariable is the closed-Nat instance.
- m018SubstitutionNewestVariableRule and m018SubstitutionOlderVariableRule are arbitrary-type variable rule cases, provided the required equality between the substituted type and target type is supplied. The closed-Nat examples discharge that equality.
These do not prove the supplied premises generally and do not supply the induction over the full Derives relation. M002, M017 and M018 remain In progress.

The current exact-head axiom output reports built-in dependencies:
- parameter-level checker soundness, family/index/telescope/declaration checker soundness, and index-argument checker soundness use propext and/or Classical.choice as emitted by Lean;
- universe-polymorphic initial declaration admission reports propext, Classical.choice, and Quot.sound;
- universe-polymorphic motive/branch profile checking reports propext;
- malformed-declaration rejection reports propext and Classical.choice;
- generic M017/M018 variable-rule cases report propext;
- no project-declared axiom or unfinished-proof placeholder is introduced.
The authoritative per-theorem inventory is formalization/lean/PyProof.lean and the current Phase 02 CI log.

M004 remains incomplete because the checker is for a fixed initial-family set, not arbitrary user-defined/mutual/nested declarations; more importantly, motive/branch binder profiles do not prove every generated eliminator is derivable and type-safe in Derives. M003/M021 remain incomplete because this bounded family-level policy and local sort inversion are not integrated consistency/admissibility proofs. Independent review, Phase 00/01 gate disposition, ADR-PYP-003 maintainer disposition, and Phase 02 acceptance remain pending.

## 14. Phase 02 typed inductive checker and preservation base-case update (2026-12-28)

The current proof-bearing formalization source revision is c5d03661f2f305b8d09518c684009fd029b33683. Exact-head CI passed on that source revision:

- Phase 02 Lean 4.37.0: [#52271203625](https://github.com/KaiArsano/Pyproof/actions/runs/52271203625) — success.
- Phase 01 regression: [#52271203619](https://github.com/KaiArsano/Pyproof/actions/runs/52271203619) — success.
- Documentation validation: [#52271203602](https://github.com/KaiArsano/Pyproof/actions/runs/52271203602) — success.
- PR inventory and evidence audit: [#52271203618](https://github.com/KaiArsano/Pyproof/actions/runs/52271203618) — success.

Phase02Meta now contains a typed restricted declaration language, executable checks for family parameters/index types, constructor-local index binders, uniform recursive parameters, recursive index argument typing, left-to-right field telescopes, result-index typing, strict positivity, and branch-binder arity. Proof-relevant relations connect these checks to soundness theorems. The six named initial declarations (Empty, Unit, Nat, List, Vec, and Type-valued Identity) pass this checker and their motive/branch binder profiles are verified. The Empty motive has one scrutinee binder despite an empty constructor-branch list.

M017/M018 are advanced by the following checked Nat variable-rule base cases:
- m017WeakeningNaturalVariable — one-step context extension for a Nat variable.
- m018SubstitutionNewestNaturalVariable and m018SubstitutionOlderNaturalVariable — substitution of/around newest and older Nat variables.
These are not the general M017/M018 preservation inductions over all Phase 02 constructors. M002 consequently remains open.

The expanded axiom report shows that these new results do depend on Lean built-ins: the typed index/telescope/declaration soundness theorems report propext and Classical.choice; recursor-profile soundness reports propext; the Nat M017/M018 base cases report propext. The initial motive-profile result and Empty scrutinee-motive theorem report no axioms. The full axiom inventory is in formalization/lean/PyProof.lean and the exact-head Phase 02 workflow log. No project-declared axiom or unfinished proof placeholder is added.

M003/M021 remain open because integrated universe/inductive-closure admissibility and consistency are not established. M004 remains open because this is a restricted finite declaration grammar and profile binder-count checking, not yet a proof that each generated dependent eliminator is derivable and admissible in Derives for every declaration in the language. M017/M018/M002 remain In progress pending the general inductions. Independent review, ADR-PYP-003 disposition, Phase 00/01 entry-gate disposition, and maintainer acceptance remain pending.

Phase 02 exact-head check note (2026-12-27): On PR #9 head `2134b18a5d359f0f6de997277b4d6604a27f9f60`, Lean 4.37.0 workflow #52088690965 passed `lake build`, the no-`sorry`/`admit` guard, and the expanded `#print axioms` report. Documentation validation #52088691099, PR audit #52088690997, and the Phase 01 formalization regression #52088690968 also passed. The detailed Phase 02 axiom inventory is in [the Phase 02 gate report](../math/phase-02/phase-report.md). These are reproducibility checks, not independent verification or discharge of the open theorem obligations.

## 17. Phase 02 canonical-family and validated-environment update (2026-12-28)

This entry supersedes earlier Phase 02 notes where the fixed-family checker was described as binding only the family parameter/index telescope, and where Phase 00/01 maintainer dispositions were described as outstanding entry prerequisites.

The Phase 02 declaration checker now fixes the **exact canonical constructor list** for each of Empty, Unit, Nat, List, Vec, and Type-valued Identity. The checker and the six reference declarations share `initialConstructorDeclarations`, avoiding separate constructor inventories. It also enforces the chosen universe policy: Empty, Unit, and Nat remain at Type₀; List, Vec, and Identity have their one parameter at exactly the family result level. Negative regression cases reject altered constructor sets, a List parameter/result-level mismatch, and a Nat declaration placed above Type₀. The theorem `InductiveDeclaration.familySignatureCanonicalConstructors` extracts the canonical-list invariant and reports the Lean built-in dependency `propext`.

The object-level rule system now includes `Judgment.environmentWF` and incremental `Derives` environment constructors. The empty environment is the base; each declaration is checked against the already validated preceding environment, with namespace freshness and declaration-specific formation/typing premises. Type parameters and term parameters require non-empty source references; assumptions require a non-empty assumption identifier; definitions require a typed value; theorem declarations require a Prop-formed proposition and a proof. The local-context base rule requires `Derives (.environmentWF environment)`, and `contextWFImpliesEnvironmentWF` proves every derivable local context is backed by a validated global environment.

The context-invariant theorem reports Lean built-in dependencies `propext`, `Classical.choice`, and `Quot.sound`. It does not use a project-declared axiom. The exact Phase 02 build also passed the no-`sorry`/`admit` guard.

Exact code-and-axiom-head verification on `12f4245c5e230ee7f76a2e491c7eb880e16fb788` passed:
- Phase 02 Lean 4.37.0: [#52281388600](https://github.com/KaiArsano/Pyproof/actions/runs/52281388600) — success.
- Phase 01 regression: [#52281388443](https://github.com/KaiArsano/Pyproof/actions/runs/52281388443) — success.
- Documentation validation: [#52281388465](https://github.com/KaiArsano/Pyproof/actions/runs/52281388465) — success.
- PR audit: [#52281388452](https://github.com/KaiArsano/Pyproof/actions/runs/52281388452) — success.

The Project Maintainer confirmed on 2026-12-28 that Phase 00 and Phase 01 are complete and maintainer-reviewed. That entry prerequisite is treated as satisfied; the older repository status labels are synchronization work and not a Phase 02 entry blocker. This does not decide ADR-PYP-003, independently verify Phase 02, or accept Phase 02.

USDT-M002, M003, M004, M017, M018, and M021 remain In progress. In particular, the complete weakening/substitution inductions, integrated universe/inductive-closure admissibility and consistency, and generated-eliminator typing are not established by these bounded additions.


## 13. Initial Phase 03 STT/HOL submission (2026-12-28; superseded by 2026-12-29 revision)

The initial Phase 03 branch added proposition-valued formation and typing rules to the shared object-level `Derives` relation: Truth/Falsity, conjunction, disjunction, implication, equivalence, Type-domain universal/existential quantification, and Prop-valued equality. Truth and disjunction reductions were added to the existing `Computation` relation. Boolean values remained `Bool : Type₀` data and were not implicitly propositions.

At initial submission, the selected logical policy was proposed as intuitionistic and intensional. This proposal has since been approved in ADR-PYP-004 v0.2.0 by the Project Maintainer on 2026-12-29. Excluded middle and choice are not base assumptions; function/propositional extensionality, proof irrelevance, UIP/K, and equality reflection are not adopted.

The initial `Phase03STT.lean` identity-inclusion wrapper was conditional on a source-fragment derivation already represented by `Derives` and did not complete M005. That artifact has been superseded by `SourceSTT.STTDerives` and `sttEmbeddingPreservesDerivations`, which establish independent source formation/typing rules and rule-by-rule preservation by induction. M005 is now Mechanized metatheory at source code snapshot `2abb2d7b6a55b6f21be454c4ea57340ca46e7c6a` (Lean run #52464016097), pending eligible independent mathematical review. M006's exact documented-limitation route was approved by the Project Maintainer on 2026-12-29; no conservativity/reflection theorem or counter-result is claimed. No USDT consistency or future classical-extension soundness result is claimed.
