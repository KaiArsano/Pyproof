# Technical Specification

**Document ID:** SS-PYP-05  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Kernel and platform contributors  
**Approver:** Project Maintainer  
**Scope:** Languages, platforms, build and technical constraints  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Approved project direction

- Rust is the selected implementation language for the custom USDT kernel.
- Python is the first programming-language integration target.
- PyProof intends to implement its own calculus, trusted kernel, and foundational mathematical library.
- Lean 4 or another external proof assistant is not the designated trusted kernel for PyProof.

These are project direction decisions, not a completed technical design.

## 2. Technical decisions not yet approved

The following remain open until supported by the mathematical and architecture specifications:

- Rust edition and minimum supported toolchain.
- Workspace and crate boundaries.
- Term arena, interning, reference, and memory representation.
- Normalization-by-evaluation or alternative conversion implementation.
- Parser and elaborator technologies.
- Python parser and interpreter compatibility strategy.
- Native bridge, ABI, and memory ownership.
- Serialization and cache formats.
- Wheel-building and platform matrix.
- Dependency policy and licensing review.

## 3. Implementation constraints

The kernel should minimize unsafe Rust and external dependencies. Any unsafe code must have a documented safety justification and tests. Third-party packages used in the trusted path require explicit dependency and supply-chain review.

## 4. Build and reproducibility

Build commands, toolchain pins, dependency locks, build provenance, and release reproducibility requirements will be established before the first distributable release.

## 5. Acceptance

A technical choice is accepted only when its rationale, alternatives, impact on the TCB, compatibility effects, and implementation obligations are recorded in a decision record.
