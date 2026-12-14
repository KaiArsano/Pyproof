# PyProof Mathematical Verification Protocol

| Field | Value |
|---|---|
| Document ID | REG-PYP-VERIFICATION-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Reproducible verification of USDT metatheory, proof objects, and implementation evidence |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |

## 1. Purpose and authority

This protocol defines how a mathematical derivation is checked before the USDT kernel exists, how accepted metatheory evidence is reproduced, and how the future Rust kernel becomes the final authority for PyProof proof objects.

It preserves two distinct roles:

1. **Research/formalization checker:** an external proof assistant may formalize and check metatheorems about the abstract USDT calculus before the Rust kernel exists.
2. **Product proof validator:** after implementation, only the designated USDT Rust kernel decides whether a submitted USDT proof object is accepted by PyProof.

An external assistant is permitted as a research and independent-checking instrument. It is not the PyProof runtime kernel, does not define USDT by itself, and does not replace the future Rust checker.

## 2. Permitted formalization tools

Lean 4, Rocq/Coq, Agda, Isabelle, or another proof assistant MAY be used to mechanize the abstract calculus and its metatheory. The chosen tool for a particular result must be recorded before the result is submitted for review.

A proof artifact MUST pin or record:

- proof assistant name and exact version;
- compiler/runtime and package-manager versions where relevant;
- project configuration and dependency lockfile;
- exact source revision and reproducible command;
- imported libraries and their versions;
- axioms, postulates, oracles, unsafe extensions, and admitted declarations;
- the formal statement and its mapping to the corresponding USDT theorem ID;
- the checker output from a clean reproducible run.

The assistant's own kernel is part of the research-checking trust basis and must be identified. A proof assistant MUST NOT be silently treated as part of PyProof's product TCB.

## 3. Evidence classes and claim states

The following evidence classes are distinct:

| Class | Meaning | Permitted claim |
|---|---|---|
| Mathematical derivation | Human-readable definitions, assumptions, and proof argument | Proposed proof; not yet mechanically checked |
| Mechanized metatheory | Formal proof checked by a pinned external proof assistant | Checked metatheory in the named assistant and scope |
| USDT-kernel proof object | Proof object accepted by the implemented Rust kernel | Kernel checked in the named kernel version |
| Executable test | Finite observations on selected inputs | Tested behaviour only |
| Semantic conformance | Agreement on a declared implementation/version corpus | Conformance on the stated corpus |
| Independent review | An eligible reviewer examined the specified evidence | Reviewed only within the recorded scope |

A paper proof, a test, a successful build, or an AI-generated derivation is not a kernel-checked result. A mechanized external proof is not a USDT-kernel-checked proof object.

Until the USDT proof checker exists, a theorem may be recorded as **Mechanized metatheory** only when its external proof artifact and reproducibility record pass the procedure below. Otherwise it remains Proposed or In progress.

## 4. Required proof artifact package

Each mandatory theorem submission MUST provide:

1. Exact theorem statement, definitions, context, assumptions, and scope.
2. Stable theorem ID from the [Proof Register](proof-register.md).
3. Formal source file(s), project manifest, pinned toolchain, and dependency lock.
4. A clean-checkout command that checks the artifact without network-dependent source mutation.
5. A machine-readable or documented axiom/admission report.
6. A dependency map to earlier definitions and theorems.
7. A readable derivation note explaining the formal encoding and any non-obvious modelling choices.
8. A result record identifying tool output, commit, date, and limitations.

No unrecorded axiom, oracle, admitted proof, postulate, or equivalent escape hatch may discharge a mandatory theorem. Explicit assumptions may appear only when listed in the assumption register and reflected in the theorem statement; they are not evidence of an unconditional result.

## 5. Independent verification procedure

The theorem author or agent prepares the artifact but MUST NOT label their own check independent.

An independent verifier MUST:

- be different from the author and anyone who materially generated or approved the proof under review;
- inspect the exact commit, statement, assumptions, imports, and proof dependencies;
- reproduce the check from a clean checkout where feasible;
- inspect axiom/admission output and verify that no hidden escape hatch proves the theorem;
- compare the formal theorem statement with the intended USDT claim;
- record what was and was not inspected, tools, outcome, and unresolved issues.

For foundational results, independent verification is a phase gate. Automated CI is reproducibility evidence, not an independent reviewer.

## 6. If an independent reviewer is unavailable

The project MUST seek a qualified external reviewer for foundational mathematical, kernel, and Python-correspondence claims. No reviewer is invented or presumed to exist.

If no eligible reviewer is available, the work may continue as exploration and may receive **Conditionally Accepted** status only with a named owner, explicit open obligation, and restrictions on downstream use. It MUST NOT be described as independently verified or used to justify a final soundness, kernel, or Python-correctness claim. Any phase whose gate requires independent review remains unaccepted.

## 7. Rust kernel assurance boundary

The initial implementation assurance target is an explicitly documented trusted Rust component, not a formally verified Rust program. This is a declared trust assumption, not a claim that testing proves implementation correctness.

Before Phase 10 approval, ADR-PYP-001 must confirm this target or replace it with a stronger one. Under the proposed initial target, Phase 11 MUST include:

- a small, enumerated TCB and dependency inventory;
- a reference specification and independent conformance suite;
- positive, negative, malformed-input, adversarial, property-based, and regression tests;
- independent source and unsafe-code review;
- differential validation where an independent implementation is available;
- fail-closed behavior for unsupported, malformed, or resource-exhausted checks;
- explicit residual risks and an implementation-assurance statement.

The release documentation MUST say that the Rust checker is trusted and independently assessed, not formally verified, unless an implementation-correctness proof is later completed. Formal verification of the Rust implementation is a future assurance improvement, not an implicit property of abstract-calculus soundness.

## 8. Result recording and change control

Every verification record MUST include theorem ID, artifact commit, toolchain, command, evidence class, result, assumptions, independent reviewer, and limitations.

Changes to definitions, inference rules, toolchains, imported libraries, assumptions, or theorem statements require impact analysis. Affected proof artifacts and phase decisions must be reopened. An old result is not silently carried across a changed statement.

## 9. Related documents

- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
- [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md)
- [Proof Register](proof-register.md)
- [Risk Register](risk-register.md)
- [Open Questions](open-questions.md)
- [Testing and Verification Specification](../software-specification/08-testing-and-verification-specification.md)
