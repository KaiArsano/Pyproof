# Data and Interface Specification

**Document ID:** SS-PYP-06  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Kernel, elaboration, and Python integration contributors  
**Approver:** Project Maintainer  
**Scope:** USDT terms, proof objects, Python contracts, and component interfaces  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Define the data and interface decisions required to connect USDT, its kernel, and Python without committing prematurely to a binary format or ABI.

## 2. Logical data categories

The architecture is expected to distinguish:

- terms, types, contexts, universes, declarations, and proof terms;
- runtime values, type descriptors, object identities, heap references, and effect outcomes;
- Python source spans, syntax nodes, contracts, and semantic correspondences;
- verification conditions, proof candidates, checked results, assumptions, and diagnostics;
- library declarations, dependencies, axioms, versions, and provenance.

These are logical categories. Their concrete representation remains open.

## 3. Interface principles

1. Core proof objects must have an unambiguous, versioned interpretation.
2. The trusted checker must validate all untrusted input.
3. The interface must not allow callers to assert a result status directly.
4. Source mappings and assumption provenance must survive translation.
5. Malformed, oversized, cyclic where prohibited, or resource-exhausting inputs must be handled explicitly.
6. Public APIs and serialized formats require compatibility and versioning rules.

## 4. Python boundary

The Python-facing API should preserve ordinary Python authoring. Contracts, runtime evidence, and verification configuration must have explicit semantics. The design must distinguish Python object identity and heap state from variable bindings and static type information.

## 5. Native interface

An in-process native interface is not yet selected. C ABI, Rust/Python extension mechanisms, subprocess execution, and other integration options must be evaluated against safety, portability, performance, and operational complexity.

## 6. Open questions

- Core term and proof-object encoding.
- Stable declaration and theorem identifiers.
- Source-span model.
- Dynamic type descriptor representation.
- Heap and object identity representation.
- Error and exception schema.
- ABI and memory ownership.
- Compatibility and migration policy.

## 7. Acceptance

Every published interface must have a contract covering purpose, inputs, outputs, errors, validation, ownership, versioning, security, and tests.
