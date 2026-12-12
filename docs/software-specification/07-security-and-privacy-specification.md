# Security and Privacy Specification

**Document ID:** SS-PYP-07  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Kernel, platform, and security reviewers  
**Approver:** Project Maintainer  
**Scope:** PyProof repository, build pipeline, kernel, Python runtime integration, and future distribution  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Security objectives

PyProof must preserve proof-validation integrity, isolate untrusted proof generation from trusted checking, protect developer source and data, resist malformed input, and make its trust boundaries auditable.

## 2. Assets

- kernel source and released binaries;
- mathematical definitions, proofs, and axiom registry;
- Python source and contract inputs;
- proof objects and serialized declarations;
- build credentials and release-signing material;
- dependency and toolchain provenance;
- user data, local paths, and diagnostic output.

## 3. Threats and controls

| Threat | Required control |
|---|---|
| Invalid proof object | Kernel validation; reject malformed terms |
| Buggy proof search | Proof search is untrusted; all proof objects checked |
| Unsound translation | Separate Python-semantic correspondence evidence |
| Malicious Python input | Isolated parsing/evaluation policy and resource limits |
| Resource exhaustion | Limits for parsing, normalization, elaboration, proof search, and runtime checks |
| Native memory unsafety | Minimize unsafe code; document and audit boundaries |
| Dependency compromise | Pin and review dependencies; record provenance |
| CI secret exposure | Least privilege; no secrets in untrusted PR workflows |
| Information leakage | Avoid recording source or proof inputs unnecessarily; redact sensitive diagnostics |
| Supply-chain compromise | Review build actions, toolchains, artifacts, and release process |

## 4. Privacy requirements

The initial product should not transmit user source, proofs, or runtime values to an external service by default. Any future remote service, telemetry, or hosted processing requires an explicit design decision and disclosure. Local processing is preferred where practical.

## 5. Trust and assurance

The kernel TCB, semantic correspondence assumptions, runtime enforcement mechanisms, build chain, and release artifacts must be tracked separately. A passing test or security scan does not by itself prove the kernel sound.

## 6. Open questions

The detailed threat model, sandboxing strategy, native extension policy, release signing, telemetry policy, vulnerability disclosure workflow, and supported deployment configurations require further specification.

## 7. Acceptance

Security requirements must be traceable to architecture, code controls, tests, review evidence, and operational procedures. Unresolved risks must remain in the project risk record.
