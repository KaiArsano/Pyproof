# Software Structure Specification

**Document ID:** SS-PYP-13  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Architecture and component contributors  
**Approver:** Project Maintainer  
**Scope:** PyProof repository and future source-code organization  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Define the repository's stable documentation and software boundaries. This document explains why areas exist and the rules governing future modules; it is not merely a folder listing.

## 2. Current repository structure

The initial repository contains root governance and contribution documents; GitHub Actions workflows and deterministic audit scripts; GFS, SS, and TCS documents; governance, research plans, milestones, research registers, decision records, and audit records.

The repository is still documentation-first. High-level logical component names may be discussed during research, but stable source directories, crate boundaries, serialization contracts, and implementation APIs are intentionally deferred until the calculus, operational semantics, conversion rules, and TCB are specified. This keeps software structure downstream of the mathematical foundation rather than using a premature architecture to constrain it.

## 3. Proposed future source domains

The following are provisional domains, not a frozen crate design:

- USDT syntax and core representation;
- trusted kernel and proof validation;
- elaboration and inference;
- conversion and normalization;
- runtime and dynamic semantics;
- mathematical library;
- Python frontend and semantic model;
- program verification and verification-condition generation;
- Python bridge and reporting;
- conformance, kernel, and regression tests.

Exact package and crate boundaries will be approved through an architecture change after the formal calculus, operational semantics, conversion boundary, Python correspondence interfaces, and TCB are defined. Phase 10 may then turn these logical domains into an implementation structure.

## 4. Dependency principles

The trusted kernel must not depend on proof search, tracing, diagnostics, or Python convenience APIs. Untrusted components may produce candidate terms and obligations, but the kernel validates the proof objects. Shared core interfaces must be versioned and documented. The dependency sequence is governed by the [Mathematical Work Plan](../plans/mathematical-work-plan.md): early architecture is provisional, while stable code boundaries follow the formal rules and the Phase 10 kernel specification.

Circular dependencies between stable software components SHOULD be avoided. Public interfaces must document inputs, outputs, errors, ownership, and compatibility.

## 5. Code ownership

Source paths are organized around stable technical domains. The TCS ownership map records accountable maintainers separately from the folder hierarchy.

## 6. Acceptance

A future source structure is approved when component responsibilities, dependency direction, trust boundaries, module contracts, ownership, and relevant tests are defined.
