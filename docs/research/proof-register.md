# USDT and PyProof Proof Register

**Document ID:** REG-PYP-PROOFS-001  
**Version:** 0.3.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Mandatory mathematical, semantic, program-verification and kernel-assurance obligations  
**Created:** 2026-12-12  
**Updated:** 2026-12-16

## 1. Purpose

This register is the summary-level theorem and assurance inventory. It is not itself a proof. Each obligation must be refined into exact statements, assumptions, dependencies, artifacts and independent-review records.

A specification or candidate Lean source may justify Proposed or In progress; it does not justify Mechanized metatheory until a pinned clean check and axiom/admission audit are recorded.

## 2. Status vocabulary

- **Not started** — no result artifact submitted.
- **In progress** — scoped work or formalization exists, but evidence is incomplete.
- **Proposed** — candidate rule or theorem statement awaits approval or proof.
- **Mechanized metatheory** — checked by a pinned external proof assistant; not USDT-kernel validation.
- **USDT-kernel checked** — proof object accepted by the specified Rust kernel.
- **Independently reviewed** — eligible verifier examined the exact artifact and scope.
- **Conditionally accepted** — accepted only with explicit obligations/restrictions.
- **Rejected** — statement or evidence failed review.
- **Superseded** — replaced while retaining traceability.

## 3. Mandatory USDT mathematical obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Artifact / reviewer | Status |
|---|---|---:|---|---|---|---|
| USDT-M001 | Syntax, contexts, declarations and judgments well formed under selected grammar. | 01 | Phase 00 | Formal grammar, context-indexed rules and formation proof | Phase 01 specification/CoreSyntax AST; reviewer pending | In progress |
| USDT-M002 | Typing judgments satisfy selected context and substitution properties. | 02 | M001, M017, M018 | Formal statements and proofs | Phase 02 specification; proofs pending | Proposed |
| USDT-M003 | Selected universe hierarchy satisfies stated admissibility conditions. | 02 | M001, M021 | Exact universe rules and metatheory | Proposed hierarchy; proof pending | Proposed |
| USDT-M004 | Inductive definitions/eliminators satisfy positivity, formation and admissibility. | 02 | M001, M021 | Formal admissibility proof | Lean sample inductives only; general proof pending | Proposed |
| USDT-M005 | Selected STT embedding preserves typing and derivations. | 03 | M001–M004, M020 | Embedding and preservation proof | Typed source model in STT.lean; full proof pending | In progress |
| USDT-M006 | Selected STT fragment is conservative, or precise limitation/counter-result documented. | 03 | M005, M020 | Formal proof or explicit limitation/counter-result | Explicit unproved limitation; no counterexample claimed | Proposed |
| USDT-M007 | State-independent dynamic refinement justified by valid runtime evidence. | 04 | M001–M004 | Typing and operational safety proof | Not yet in scope | Not started |
| USDT-M008 | Dynamic precision/compatibility rules preserve adopted guarantees; gradual guarantees conditional on decision. | 04 | M007, OPEN-PYP-001 | Formal results | Not yet in scope | Not started |
| USDT-M009 | State/effect transitions preserve selected typing guarantees. | 05 | M007, heap/alias rules | Operational metatheory | Not yet in scope | Not started |
| USDT-M010 | Type-level normalization/termination holds for named fragment. | 06 | M001–M009 as applicable | Formal proof | Not yet in scope | Not started |
| USDT-M011 | Algorithmic conversion/checking is sound and complete, or exact one-sided guarantee stated. | 06 | M001–M010 | Algorithmic correspondence | Not yet in scope | Not started |
| USDT-M012 | Subject reduction/type preservation holds for integrated operational semantics. | 07 | M001–M011, M018, M022 | Formal proof | Not yet in scope | Not started |
| USDT-M013 | Progress holds with exact outcomes value, explicit exception/dynamic failure or step. | 07 | M001–M009, M019, M023 | Formal proof; divergence is infinite sequence | Not yet in scope | Not started |
| USDT-M014 | Reduction confluent or named alternative conversion-correctness property holds. | 07 | M010–M011 | Formal proof | Not yet in scope | Not started |
| USDT-M015 | Selected logical foundation consistent under explicit assumptions; distinct from universe admissibility. | 07 | M003, M020 | Consistency argument and assumption register | Not yet in scope | Not started |
| USDT-M016 | Integrated dynamic extension sound for adopted rules and semantics. | 07 | M007–M009, M022, M023 | Formal proof | Not yet in scope | Not started |
| USDT-M017 | Weakening admissible for specified judgments. | 02/07 | M001 | Separate theorem and proof | Context-indexed derivation calculus pending | Proposed |
| USDT-M018 | Substitution preserves well-formedness and typing. | 02/07 | M001, M017 | Separate theorem and proof | Context-indexed derivation calculus pending | Proposed |
| USDT-M019 | Canonical forms for relevant type/value constructors and runtime outcomes. | 07 | M001–M004, M007, M009 | Constructor-by-constructor theorem family | Not yet in scope | Not started |
| USDT-M020 | Classical principles/extensions preserve declared properties under explicit assumptions. | 03/07 | STT/logical policy | Soundness/consistency per extension | Named assumptions in STT.lean; metatheory pending | Proposed |
| USDT-M021 | Universe formation, cumulativity, impredicativity and inductive closure admissible. | 02 | M001 | Exact rules and universe metatheory | Proposed policy; proof pending | Proposed |
| USDT-M022 | Refinement evidence remains valid or is invalidated soundly across heap updates, aliases and transitions. | 05/07 | M007, M009, heap/alias rules | State-aware preservation/refinement proof | Not yet in scope | Not started |
| USDT-M023 | Exception/dynamic-failure transitions preserve declared typing/progress outcomes. | 05/07 | M007, M009, M019 | Formal operational result | Not yet in scope | Not started |
| USDT-M024 | Context extension, declaration formation and environment well-formedness preserved. | 01/02 | M001 | Formation and preservation lemmas | Phase 01 schemas; theorem pending | In progress |

Additional lemmas receive new stable IDs. Existing IDs are not reused.

## 4. Python semantic correspondence obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Status |
|---|---|---:|---|---|---|
| PYSEM-M001 | Python-to-USDT translation preserves modeled execution for each claimed feature. | 08 | USDT metatheory and per-feature semantics | Feature-indexed correspondence proofs | Not started |
| PYSEM-M002 | Claimed Python coverage matches a versioned catalogue. | 08 | Reference baseline | Catalogue and CPython conformance | Not started |
| PYSEM-M003 | Each supported feature has explicit semantics, translation and proof obligation. | 08 | Phase 08 | Complete per-feature records | Not started |

The initial reference snapshot is Python Language Reference 3.15 / CPython 3.15.3. Concurrency and free-threaded execution remain excluded unless later modeled and reviewed.

## 5. Program-verification obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Status |
|---|---|---:|---|---|---|
| PVER-M001 | Verification-condition generation sound for declared logic/Python subset. | 09 | PYSEM rows; USDT metatheory | Formal soundness proof | Not started |
| PVER-M002 | Reported counterexample denotes valid violating execution. | 09 | Python model and exception/state rules | Formal definition, tests and correspondence evidence | Not started |

## 6. Kernel and implementation-assurance obligations

| ID | Claim / obligation | Phase | Dependencies | Required evidence | Status |
|---|---|---:|---|---|---|
| KERN-M001 | Rust checker implements specified syntax, typing, conversion and proof-object checking. | 11 | Phase 10 and relevant USDT results | Reference correspondence, conformance and report | Not started |
| KERN-M002 | Invalid/malformed/unsupported/resource-exhausted proof objects cannot validate. | 11 | KERN-M001 | Fail-closed argument, negative tests and audit | Not started |
| KERN-M003 | Rust TCB and residual trust assumptions accurately stated and independently assessed. | 10/11 | ADR-PYP-001 | TCB/dependency inventory, source audit, conformance report and risks | Not started |

KERN-M003 is implementation assurance, not a theorem that Rust code is formally verified.

## 7. Axiom and assumption discipline

Every axiom, postulate, trusted external theorem, native contract, runtime oracle, platform assumption or semantic abstraction must be listed and linked to dependent results. The three named logical assumptions in STT formalization are source-profile assumptions; they must not discharge a consistency theorem.

Before changing status, record exact claim, definitions, assumptions, scope, specification, artifact, toolchain, clean-check command, imports, axioms/admissions, reviewer, limitations and phase decision.

## 8. Stage I validation snapshot

The following CI evidence applies to source commit `00dbf1d9583f2ad7101440c276c4f29d6a241494`:
- Stage I validation: [run 49739925816](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816) — passed; CPython 3.15.3 pilot structural check and 7 tests; Lean 4.37.0 Lake build and axiom report.
- Documentation validation: [run 49739925631](https://github.com/KaiArsano/Pyproof/actions/runs/49739925631) — passed; controlled-document metadata and local links.
- PR audit: [run 49739925602](https://github.com/KaiArsano/Pyproof/actions/runs/49739925602) — passed.

Evidence class: executable tests, document validation, and Lean-kernel checking of the bounded research declarations. This is not a USDT-kernel proof object and does not discharge USDT-M001 through USDT-M006 or USDT-M017/M018/M020/M021. The corresponding statuses above remain unchanged where their actual mathematical obligations are still open. No independent reviewer has been recorded; phase acceptance is not inferred from green CI.

