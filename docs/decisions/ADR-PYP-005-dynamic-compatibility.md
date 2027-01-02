# ADR-PYP-005 — Dynamic compatibility and descriptor identity

| Field | Value |
|---|---|
| Document ID | DEC-PYP-ADR-005 |
| Version | 0.1.0 |
| Status | In Review |
| Decision disposition | Pending |
| Owner | Project Maintainer |
| Approver | Project Maintainer |
| Date | 2026-12-28 |
| Scope | Phase 04 runtime descriptor equality, casts, and evidence provenance |

## 1. Context

USDT requires first-class dynamic values and runtime type information. It does not follow that the base calculus must also adopt gradual typing, gradual precision, or gradual consistency. The dynamic design must say how a descriptor is compared with a requested target and how that observation relates to proof-relevant refinement evidence.

ADR-PYP-002 recommends optional gradual typing, but it remains In Review / Pending. This ADR addresses the mandatory base dynamic layer only; it does not approve or reject the optional gradual extension.

## 2. Options

1. **Exact descriptor equality in the mandatory base.** A cast succeeds only when the stored declared TypeExpr equals the requested target. Type tests return Bool. Refinement evidence additionally requires descriptor/package provenance.
2. Precision-based gradual compatibility in the mandatory base. This requires a precision ordering, gradual consistency, cast/blame semantics, and separate gradual guarantees.
3. An opaque universal dynamic top type. This risks erasing the declared type information needed for dependent/indexed interaction and proof-relevant evidence.

## 3. Recommended proposal

**Recommend Option 1.** The base relation is:

[
A\approx_{\mathrm{dyn}}B\quad\Longleftrightarrow\quad A=B.
]

The package retains its exact declared type. A general runtime test returns Bool and does not itself create proof evidence. A cast may fail. A refinement certificate can only be formed from a valid descriptor for the exact package and exact target. The current model supports only immutable syntactic values; heap/alias/mutation semantics are deferred to Phase 05.

## 4. Consequences

- First-class dynamic typing remains mandatory.
- The base type relation is distinct from gradual consistency and precision.
- The Phase 04 rules do not assume static/dynamic gradual guarantees.
- A later gradual extension must be separately named, specify precision/consistency and failure/blame behavior, and prove its own properties.
- Exact type alias equivalence and conversion are deferred to Phase 06; current descriptor comparison uses the declared TypeExpr representation.
- Dependent index expressions are retained as part of the descriptor. The exact relation does not solve unknown indices or widen indexed families.
- Evidence cannot remain valid across mutation by assumption; Phase 05/07 must prove any such claim.

## 5. Decision status

**Decision disposition: Pending.** The Project Maintainer must accept or reject this recommendation with date and rationale. Until then, this is a reviewable proposal and the formalization is provisional.

The authoring agent materially prepared this ADR and cannot independently approve or review it.

## 6. Related records

- [Phase 04 native dynamic specification](../math/phase-04/native-dynamic-theory.md)
- [Phase 04 gate report](../math/phase-04/phase-report.md)
- [ADR-PYP-002 gradual typing policy](ADR-PYP-002-graduality-policy.md)
- [USDT-M007 / USDT-M008](../research/proof-register.md)
