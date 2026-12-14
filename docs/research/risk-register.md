# PyProof Research and Engineering Risk Register

| Field | Value |
|---|---|
| Document ID | REG-PYP-RISKS-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Material threats to mathematical coherence, assurance, semantic fidelity, and project governance |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |

Risk ratings are qualitative planning judgments, not measured probabilities.

| ID | Risk | Likelihood / impact | Early indicator | Mitigation and response | Owner | Status |
|---|---|---|---|---|---|---|
| RISK-PYP-001 | Required properties of the unified calculus conflict (for example, gradual guarantees, normalization, and dependent universe closure). | Medium / Critical | No-go results or incompatible proof obligations in prior art. | Make trade-offs explicit in Phase 00; compare restricted designs; do not promise incompatible properties. | Project Maintainer | Open |
| RISK-PYP-002 | Metatheory proof evidence is not reproducible or hides axioms/admissions. | Medium / Critical | Unpinned toolchain, unexplained imports, admitted declarations, missing proof artifact. | Apply the [Verification Protocol](verification-protocol.md), pin tools and dependencies, run clean checks, audit assumptions independently. | Project Maintainer | Open |
| RISK-PYP-003 | Abstract calculus soundness is mistaken for Rust checker correctness. | Medium / Critical | Product claims omit the implementation trust assumption. | Approve the kernel assurance ADR; enumerate the TCB; require independent audit and conformance evidence; scope claims precisely. | Project Maintainer | Open |
| RISK-PYP-004 | Dynamic refinement evidence becomes invalid after mutation through an alias. | High / High | Refinement rules refer to mutable objects before heap/alias semantics exist. | Keep Phase 04 state-independent rules provisional; prove state-sensitive validity only after Phase 05. | Project Maintainer | Open |
| RISK-PYP-005 | Python model targets an ambiguous or moving interpreter baseline. | Medium / High | Tests use different versions/build modes without an explicit semantic label. | Freeze Python 3.15 / CPython 3.15.3 snapshot in Phase 00; record configuration and patch updates through change control. | Project Maintainer | Open |
| RISK-PYP-006 | Threading or free-threaded Python behavior is implicitly treated as covered. | Medium / High | Race or interleaving behavior appears in examples without a concurrency model. | Explicitly classify concurrency as out of initial scope; no claim for thread behavior until a later model and proofs exist. | Project Maintainer | Open |
| RISK-PYP-007 | Python floating-point semantics are abstracted as exact real arithmetic. | Medium / High | Proof examples silently replace binary floating-point operations with mathematical reals. | Define a CPython float model and separate exact arithmetic, IEEE-754 behavior, and platform contracts. | Project Maintainer | Open |
| RISK-PYP-008 | Phase acceptance can proceed with prerequisite proofs or reviews missing. | Medium / High | Broad terms such as "sufficiently stable" or incomplete theorem mapping. | Use explicit entry/exit gates and the phase-to-evidence matrix; conditional acceptance must restrict downstream use. | Project Maintainer | Open |
| RISK-PYP-009 | A single maintainer's self-review is represented as independent verification. | High / High | No named external verifier for a foundational gate. | Recruit qualified external reviewers; record conflicts; keep gates unaccepted when mandatory independent review is unavailable. | Project Maintainer | Open |
| RISK-PYP-010 | CI success is interpreted as proof or approval. | Medium / High | Heuristic PR audit returns green despite unresolved evidence gaps. | Label CI checks as documentation/heuristic inventory; make the PR and phase decision record state the remaining obligations. | Project Maintainer | Open |
| RISK-PYP-011 | Prior-art coverage is too narrow to support novelty or architecture choices. | Medium / Medium | Related verifiers or formal semantics are omitted from review. | Maintain the [Prior-Art Scope](prior-art.md), compare closest tools and their coverage, and keep novelty optional. | Project Maintainer | Open |
| RISK-PYP-012 | Prototype code accidentally becomes part of the trusted kernel without specification review. | Low / High | Spike code is reused without a new proof and assurance gate. | Keep the first vertical slice disposable, isolated, explicitly untrusted, and excluded from release/TCB. | Project Maintainer | Open |

## Review triggers

Reassess this register when a core calculus decision changes, a theorem fails, a new Python feature enters scope, kernel trust assumptions change, an independent audit finds a material issue, or a release boundary is proposed.
