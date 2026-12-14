# PyProof Initial Milestones

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-MILESTONES-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Scope | Bounded intermediate deliverables for the Phase 00–13 research and implementation programme |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |

## 1. Purpose

The thirteen phases are research areas, not single indivisible tasks. These milestones provide reviewable intermediate outcomes without replacing or renumbering the Phase 00–13 structure. Estimates are planning estimates only; they are not delivery promises or phase-acceptance evidence.

## 2. First milestone: disposable end-to-end feasibility slice

**ID:** MILESTONE-PYP-001  
**Name:** Dynamic-input integer increment pilot  
**Target window:** Phase 00 research, with a formal statement refined in Phase 01  
**Initial estimate:** Small-to-medium, approximately 3–5 focused maintainer-days after the relevant mini-semantics are agreed; high uncertainty. Re-estimate after the first design review.

### Bounded source case

Use an ordinary unannotated Python function with an explicit runtime guard:

~~~python
def increment(x):
    if type(x) is int:
        return x + 1
    else:
        raise TypeError("increment expects an int")
~~~

The disposable prototype is in [experiments/phase00-pilot](../../experiments/phase00-pilot/README.md). It explores a single dynamic input, the exact built-in int runtime test, the refined integer branch, integer addition, and the explicitly modeled failure branch. Its candidate certificate is accepted only by a tiny structural research checker; it is explicitly not a USDT proof object or product-kernel result.

### Included

- Python 3.15 language syntax and a CPython 3.15.3 reference run.
- One function, one parameter, one conditional, exact-type guard, one integer addition, and one exception outcome.
- A written miniature source semantics and translation mapping.
- A small disposable prototype that emits a candidate proof/checking artifact.
- A separately implemented prototype checker or pinned external proof assistant to check the candidate result.
- Positive and negative examples, including a non-integer input.
- A comparison between the modeled outcome and the declared CPython reference behavior.

### Excluded

- Mutation, aliasing, descriptors, custom classes, overridden operators, arbitrary reflection, native extensions, threads, free-threaded execution, async execution, and general control flow.
- Any claim about all Python programs, all integers in an unbounded machine representation, all CPython platforms, or production-kernel correctness.
- Reuse of prototype code in the Rust TCB without a new specification, review, and implementation-assurance gate.

### Exit evidence

A short report must provide source, assumptions, formal model, translation, proof/check artifact, pinned tool version, reproducible command, positive and negative results, CPython comparison, known mismatches, and a go/no-go recommendation. A failed or inconclusive pilot is a valid result and must not be hidden.

The pilot is a feasibility experiment only. It does not establish Phase 00, Phase 01, calculus soundness, or a PyProof release.

## 3. Subsequent milestone gates

| Milestone | Target phase(s) | Minimum independently reviewable result | Estimate |
|---|---|---|---|
| MILESTONE-PYP-002: Calculus core | 01–02 | Stable syntax/judgments and one reviewed dependent fragment with explicit universes and formation rules | Large; decompose by rule family |
| MILESTONE-PYP-003: STT boundary | 03 | Exact source fragment, translation, preservation result, and conservativity result or documented limitation | Medium–large |
| MILESTONE-PYP-004: Dynamic/state core | 04–05 | Runtime evidence rules first, then heap/alias-aware preservation and refinement results | Large |
| MILESTONE-PYP-005: Conversion/metatheory | 06–07 | Exact conversion algorithm, decidability boundary, and theorem-by-theorem metatheory review | Very large; separate each theorem family |
| MILESTONE-PYP-006: Python correspondence slice | 08–09 | One supported subset with explicit CPython correspondence and sound verification-condition rules | Large; feature-gated |
| MILESTONE-PYP-007: Trusted checker | 10–11 | TCB specification, assurance decision, Rust implementation, conformance evidence, and independent source audit | Large; implementation estimate deferred until Phase 10 |
| MILESTONE-PYP-008: Library and integration | 12–13 | Checked foundational examples and a Python-facing package with explicit semantic coverage | Large; staged release |

## 4. Re-estimation and acceptance

Re-estimate a milestone when a dependency changes, a proof obligation expands, a reference implementation changes, or a prototype falsifies an assumption. Milestone completion is not phase acceptance; the phase gate and independent-review requirements still apply.

## 5. Related documents

- [Mathematical Work Plan](mathematical-work-plan.md)
- [Phase Acceptance Criteria](phase-acceptance-criteria.md)
- [Open Questions](../research/open-questions.md)
- [Risk Register](../research/risk-register.md)
