# Situation and Exception Handling Specification

**Document ID:** SS-PYP-10  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Contributors:** Python semantics and runtime contributors  
**Approver:** Project Maintainer  
**Scope:** Exceptional, unsupported, and uncertain situations in PyProof  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Define how PyProof represents and reports conditions that prevent a complete verification claim.

## 2. Required distinctions

- A counterexample is a validated violating execution under the modeled semantics.
- An incomplete result means one or more required proof obligations remain unresolved.
- An unsupported result means the required semantics or construct is not covered.
- An unchecked result means no formal proof was performed.
- A runtime exception is an execution outcome, not automatically a counterexample to every postcondition.
- A resource limit means the requested computation was stopped without implying validity or invalidity.
- An external contract is an assumption unless its implementation correspondence is established.

## 3. Dynamic and Python failures

Dynamic cast/refinement failure, missing attributes, method-dispatch errors, user exceptions, iterator exhaustion, generator termination, coroutine failure, and native-extension failure require explicit semantics and reporting.

The system must not conflate a type mismatch, failed contract, unsupported operation, and internal kernel error.

## 4. Kernel errors

Malformed proof objects, invalid declarations, failed conversion checks, resource exhaustion, and internal implementation errors must fail closed. A failure in the checker must never produce a successful proof status.

## 5. Diagnostics

Reports should identify the source location, obligation, relevant assumptions, failure class, and semantic coverage. A counterexample report must identify whether a concrete execution witness exists.

## 6. Acceptance

Each exception class must have a documented model, API representation, testing strategy, and effect on verification status.
