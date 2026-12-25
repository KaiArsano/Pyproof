# PyProof Research and Engineering Risk Register

| Field | Value |
|---|---|
| Document ID | REG-PYP-RISKS-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Material threats to mathematical coherence, assurance, semantic fidelity, and project governance |
| Created | 2026-12-14 |
| Updated | 2026-12-20 |

Risk ratings are qualitative planning judgments, not measured probabilities.

| ID | Risk | Likelihood / impact | Early indicator | Mitigation and response | Owner | Status |
|---|---|---|---|---|---|---|
| RISK-PYP-001 | Required properties of the unified calculus conflict (for example, gradual guarantees, normalization, and dependent universe closure). | Medium / Critical | No-go results or incompatible proof obligations in prior art. | The Phase 00 review records the GCIC/GRIP/GDTL trade-offs. Keep graduality a separate open decision; do not promise incompatible properties. | Project Maintainer | Open |
| RISK-PYP-002 | Metatheory proof evidence is not reproducible or hides axioms/admissions. | Medium / Critical | Unpinned toolchain, unexplained imports, admitted declarations, missing proof artifact. | Apply the [Verification Protocol](verification-protocol.md), pin tools and dependencies, run clean checks, audit assumptions independently. | Project Maintainer | Open |
| RISK-PYP-003 | Abstract calculus soundness is mistaken for Rust checker correctness. | Medium / Critical | Product claims omit the implementation trust assumption. | Apply approved ADR-PYP-001; enumerate the TCB; require independent audit and conformance evidence; scope claims precisely. | Project Maintainer | Open |
| RISK-PYP-004 | Dynamic refinement evidence becomes invalid after mutation through an alias. | High / High | Refinement rules refer to mutable objects before heap/alias semantics exist. | Keep Phase 04 state-independent rules provisional; prove state-sensitive validity only after Phase 05. | Project Maintainer | Open |
| RISK-PYP-005 | Python model targets an ambiguous baseline or the hosted runtime binary is not adequately tied to the pinned source release. | Medium / High | Tests use different versions/build modes, the hosted runner kernel/provider varies between runs, or a hosted distribution is assumed to come from a particular source commit without provenance evidence. | Pin the 3.15.3 source release and archive checksum; record each hosted runtime profile and GIL mode; distinguish the stable CPython/sysconfig profile from variable host identity; retain the explicit source-to-binary provenance caveat and require stronger provenance or a source build before making that stronger claim. | Project Maintainer | Open |
| RISK-PYP-006 | Threading or free-threaded Python behavior is implicitly treated as covered. | Medium / High | Race or interleaving behavior appears in examples without a concurrency model. | Explicitly classify all thread modes as unmodeled in the initial subset; no thread behavior claim until a later model and proofs exist. | Project Maintainer | Open |
| RISK-PYP-007 | Python floating-point semantics are abstracted as exact real arithmetic. | Medium / High | Proof examples silently replace binary floating-point operations with mathematical reals. | Keep floats unmodeled in the initial slice; define a CPython float model and distinguish exact arithmetic, IEEE-754 behavior, and platform contracts before float claims. | Project Maintainer | Open |
| RISK-PYP-008 | Phase acceptance proceeds with prerequisite evidence or reviews missing. | Medium / High | Broad terms such as "sufficiently stable", incomplete theorem mapping, missing maintainer dispositions, or absent reviewer where a phase specifically requires one. | Use explicit phase entry/exit gates; record each pending approval, required independent review where applicable, and downstream restrictions. Do not carry a phase forward as an accepted foundation until its own stated criteria are met. | Project Maintainer | Open |
| RISK-PYP-009 | A single maintainer's self-review is represented as independent verification. | High / High | No named external verifier for a foundational gate. | Disclose authorship conflicts; invite an eligible external reviewer; keep the independent gate open until that reviewer records their own assessment. | Project Maintainer | Open |
| RISK-PYP-010 | CI success is interpreted as proof or approval. | Medium / High | Heuristic PR audit returns green despite unresolved evidence gaps. | Label CI as documentation/heuristic/test evidence only; make the PR and phase report state unresolved mathematical and external-review obligations. | Project Maintainer | Open |
| RISK-PYP-011 | Prior-art coverage is too narrow to support novelty or architecture choices. | Medium / Medium | Related theories, tools, or formal semantics are omitted from review. | Maintain the [Prior-Art Scope](prior-art.md) and [Phase 00 Prior-Art Review](phase-00-prior-art-review.md); inspect closest full texts and current implementations before a novelty claim. | Project Maintainer | Open |
| RISK-PYP-012 | Prototype code accidentally becomes part of the trusted kernel without specification review. | Low / High | Spike code is reused without a new proof and assurance gate. | Keep the first vertical slice disposable, isolated, explicitly untrusted, and excluded from release/TCB. | Project Maintainer | Open |
| RISK-PYP-013 | The CPython release tag's authenticity is overstated. | Low / High | Git tag verification metadata reports unsigned while documentation implies a verified signature. | Record the tag/commit and official source archive SHA-256 separately; validate the release attestation/checksum chain in the reference-build procedure. | Project Maintainer | Open |
| RISK-PYP-014 | The pilot's syntax-only certificate is mistaken for proof that its runtime preconditions hold. | Medium / High | Certificate accepted although function globals or builtins have been shadowed or resource assumptions fail. | Put environment/resource assumptions in the certificate; test a shadowed-global counterexample; state that the translator does not enforce runtime preconditions. | Project Maintainer | Mitigated in Phase 00 docs and pilot revision; retain for future reuse review |

## Review triggers

Reassess this register when a core calculus decision changes, a theorem fails, a new Python feature enters scope, kernel trust assumptions change, an independent audit finds a material issue, or a release boundary is proposed.
