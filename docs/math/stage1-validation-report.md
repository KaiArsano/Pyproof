# Stage I validation report — Phases 00–03

| Field | Value |
|---|---|
| Document ID | REP-PYP-STAGE1-VALIDATION-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Reproducible validation of the provisional Phase 00–03 research artifacts |
| Created | 2026-12-16 |
| Validated source commit | `00dbf1d9583f2ad7101440c276c4f29d6a241494` |
| Baseline commit | `42e3323369252209edfdf8ebbc1d22e3601af6ff` |

## 1. Executive result

The submitted research artifacts pass the configured automated checks on the validated source commit.

**Result: CI validation passed. Stage I phase acceptance has not been granted.**

The automated checks establish that the pilot and bounded Lean research package execute/build under the pinned reference environments. They do not establish the full USDT calculus, prove the outstanding metatheorems, or replace independent mathematical review.

## 2. Reproducible validation

### 2.1 Python pilot

- Workflow: [Stage I mathematical validation, run 49739925816](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816)
- Runner: Ubuntu 24.04, x86-64.
- Interpreter: CPython 3.15.3.
- SOABI: `cpython-315-x86_64-linux-gnu`.
- `Py_GIL_DISABLED=0` (GIL-enabled build).
- The workflow recorded implementation, platform, machine, SOABI, configuration arguments, compiler and C flags.
- Existing translator/checker structural certificate run: passed.
- Existing unit tests: 7 passed, 0 failed.

The pilot tests the exact-shape increment example only. Its candidate certificate is accepted by a structural research checker. The checker is not a USDT proof checker, and a finite test suite does not establish semantic correctness for all executions or all Python programs.

### 2.2 Lean research formalization

- Toolchain: Lean 4.37.0.
- Lean commit: `8ace68f13a4e75a6379035dc8cb6366221ca8c1d`.
- Lake package: `formalization/lean`.
- Dependencies: no Mathlib dependency in the initial package.
- Workflow: [Stage I mathematical validation, run 49739925816](https://github.com/KaiArsano/Pyproof/actions/runs/49739925816).
- Build: passed, 11 jobs completed.
- Root axiom-report command: passed.

Axiom report:
| Declaration | Lean-reported axiom dependency |
|---|---|
| `PyProof.DependentCore.identityTransport` | None |
| `PyProof.DependentCore.piBeta` | None |
| `PyProof.STT.beta` | None |
| `PyProof.STT.excludedMiddle` | `PyProof.STT.excludedMiddle` only |
| `PyProof.STT.functionExtensionality` | `PyProof.STT.functionExtensionality` only |
| `PyProof.STT.propositionExtensionality` | `PyProof.STT.propositionExtensionality` only |

The three logical axioms are explicit assumptions of the selected extensional-classical STT profile; they are not proved theorems. The Lean build checks the supplied syntax, dependent examples and intrinsically typed STT model. It does not prove the object-level USDT universe policy, general inductive admissibility, context/substitution metatheory, the complete STT derivation-preservation theorem, or conservativity.

### 2.3 Repository validation

- [Documentation validation, run 49739925631](https://github.com/KaiArsano/Pyproof/actions/runs/49739925631): passed; controlled-document metadata and local-link validation.
- [PR audit, run 49739925602](https://github.com/KaiArsano/Pyproof/actions/runs/49739925602): passed.

## 3. Phase-by-phase result and remaining acceptance work

| Phase | Result delivered | Remaining mandatory work | Disposition |
|---|---|---|---|
| 00 | Requirements baseline, Python coverage boundary, prior-art review, pilot audit; CPython 3.15.3 pilot run and 7 tests pass | Maintainer approval of ADR-PYP-002; eligible independent review; long-term open questions remain explicitly scoped | Conditionally accepted for research-baseline drafting only |
| 01 | Unified syntax proposal, judgment catalogue, binding/context design, Lean AST compiled | Complete context-indexed derivation rules; formal context formation and binding/substitution/weakening results; independent review | Conditional syntax-baseline development only |
| 02 | Proposed universe policy; Π/Σ/identity/J and inductive rules; Lean host-theory examples compile | Formalize the object-level USDT universe/typing rules; prove universe admissibility, weakening/substitution and general inductive admissibility; independent review | Conditional specification/formalization only |
| 03 | Exact Church-style STT source fragment; Prop/Bool boundary; named logical assumptions; typed Lean source model and beta semantics checked | Complete target USDT derivation relation and prove the selected embedding preserves derivations; resolve equality mapping; conservativity remains unproved; independent review | Conditional source-fragment/interpretation development only |

## 4. Mandatory proof obligations not discharged

The automated runs do not discharge:
- USDT-M001: context-indexed formation/derivation well-formedness.
- USDT-M002, M017, M018: general dependent typing, weakening and substitution.
- USDT-M003, M021: object-level universe and cumulativity/impredicativity admissibility.
- USDT-M004: general positivity/inductive admissibility.
- USDT-M005: derivation-preserving STT embedding into USDT.
- USDT-M006: conservativity theorem (only the limitation is documented).
- USDT-M020: logical-extension soundness/consistency.

These entries remain at their current Proposed/In progress statuses in the proof register.

## 5. Assumptions, exclusions and trust boundary

1. The Python pilot assumes the standard, unmodified builtins/global environment and covers only the exact increment example.
2. Mutation, aliases, classes, descriptors, operator dispatch, reflection, native extensions, generators, asynchronous behavior, OS-thread interleavings, free-threaded execution and floating point are not covered by the pilot.
3. Lean 4.37.0 is an external research checker. It is not the PyProof product kernel.
4. The three named STT logical assumptions remain explicit axioms in the model.
5. The Rust kernel assurance target in ADR-PYP-001 is unchanged.
6. No independent verifier is recorded for this submission.

## 6. Phase gate decision

No phase is marked fully Accepted. Green CI is necessary reproducibility evidence for these artifacts, not a mathematical review or approval. The draft PR remains open for maintainer and independent mathematical review. Downstream work may use the Phase 00–03 specifications only as provisional design inputs, subject to the phase-specific restrictions above.

## 7. Reproduction

From a clean checkout of the validated source commit:

```sh
cd formalization/lean
# Install the pinned Lean toolchain declared by lean-toolchain.
lake update
lake build
lake env lean PyProof.lean
```

The Phase 00 pilot is executed by the CI workflow using CPython 3.15.3; the workflow logs include the exact environment report and test output.

## 8. Review record

- Authoring and implementation work: AI-assisted repository contribution.
- Maintainer: repository maintainer approval pending.
- Independent verifier: not yet assigned/recorded.
- Decision: CI validated; phases remain conditionally accepted only within the scopes above.
