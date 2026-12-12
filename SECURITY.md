# Security Policy

**Document ID:** SEC-PYP-001  
**Version:** 0.1.1  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** PyProof repository, research artifacts, future USDT kernel and Python integration  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Reporting

Do not publish exploit details for a vulnerability that could affect users before maintainers have had an opportunity to assess it. Use GitHub's private vulnerability reporting facility if enabled for this repository. Otherwise contact the repository owner through a private channel.

Do not include secrets, credentials, private user data, or sensitive proof inputs in public issues or pull requests.

## 2. Security priorities

PyProof must treat the following as security-sensitive: the trusted kernel and proof-object parser; runtime type evidence and dynamic refinement; Python-to-USDT translation; native extensions and FFI; dependency and build supply chains; untrusted Python source and proof objects; and denial-of-service risks from normalization and proof search.

## 3. Trust boundary

Proof search, tracing, falsification, elaboration, parsers, formatters, and automation must not certify their own output. The trusted checker validates proof objects and enforces the formal kernel rules.

A passing test suite or PR audit does not establish kernel soundness.

## 4. CI security

Workflows must use least-privilege permissions, avoid exposing secrets to untrusted pull-request code, pin third-party Actions to full commit SHAs, and avoid executing pull-request code in privileged event contexts.

## 5. AI-assisted development

AI tools and agent profiles may assist research, documentation, implementation, and review preparation. When AI materially contributes to a submitted artifact, the pull request must disclose the tool or agent role and the work it performed.

AI-generated output must be checked by the responsible contributor. AI assistance does not constitute independent review, mathematical proof, security assurance, or source verification. Do not provide secrets, credentials, private user data, or non-public vulnerability details to an AI service unless it is explicitly authorized to receive them.

## 6. Current status

This policy establishes project requirements; it does not claim that a kernel, Python frontend, native bridge, release pipeline, or independent security audit currently exists.
