# USDT and PyProof Proof Register

**Document ID:** REG-PYP-PROOFS-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Mandatory mathematical and implementation-correctness obligations  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Purpose

Track mandatory claims that must be established for USDT and PyProof. This register is a work ledger, not a proof. All entries begin as Not started.

## 2. Status vocabulary

- Not started
- In progress
- Proposed
- Proved (paper)
- Kernel checked
- Independently reviewed
- Conditionally accepted
- Rejected
- Superseded

A status must identify the evidence and scope. "Proved (paper)" is not the same as "Kernel checked"; neither by itself proves Python correspondence.

## 3. Mandatory mathematical obligations

| ID | Claim / obligation | Phase | Required evidence | Status |
|---|---|---:|---|---|
| USDT-M001 | Well-formedness of syntax and contexts | 01 | Formal rules and proof | Not started |
| USDT-M002 | Typing and substitution properties | 02 | Formal proof | Not started |
| USDT-M003 | Universe consistency and admissibility | 02 | Formal rules and metatheory | Not started |
| USDT-M004 | Admissibility of inductive definitions and elimination | 02 | Positivity/formation proof | Not started |
| USDT-M005 | Selected STT embedding preserves typing and derivations | 03 | Embedding and preservation proof | Not started |
| USDT-M006 | Stated conservativity result for the selected STT fragment | 03 | Formal proof or documented counter-result | Not started |
| USDT-M007 | Dynamic refinement is justified by runtime evidence | 04 | Typing and operational safety proof | Not started |
| USDT-M008 | Dynamic compatibility/precision rules preserve stated guarantees | 04 | Formal gradual/safety results | Not started |
| USDT-M009 | State and effect transitions preserve the selected typing guarantees | 05 | Operational metatheory | Not started |
| USDT-M010 | Type-level conversion/normalization has its stated termination properties | 06 | Formal proof | Not started |
| USDT-M011 | Conversion algorithm is correct for the specified judgment | 06 | Algorithmic correspondence proof | Not started |
| USDT-M012 | Subject reduction / type preservation | 07 | Formal proof | Not started |
| USDT-M013 | Progress with explicit runtime outcomes | 07 | Formal proof | Not started |
| USDT-M014 | Confluence or required conversion correctness property | 07 | Formal proof | Not started |
| USDT-M015 | Consistency of the selected logical foundation | 07 | Relative/absolute consistency argument with assumptions | Not started |
| USDT-M016 | Soundness of the dynamic extension | 07 | Formal proof | Not started |
| PYSEM-M001 | Python-to-USDT translation preserves relevant execution meaning | 08 | Correspondence/simulation proof | Not started |
| PYSEM-M002 | Claimed Python construct coverage matches the stated semantics | 08 | Coverage catalogue and conformance evidence | Not started |
| PVER-M001 | Verification-condition generation is sound for the program logic | 09 | Formal soundness proof | Not started |
| PVER-M002 | Counterexample classification denotes a valid violating execution | 09 | Formal definition and validation evidence | Not started |
| KERN-M001 | Rust checker conforms to the specified kernel rules | 11 | Implementation correspondence/conformance evidence | Not started |
| KERN-M002 | Invalid proof objects cannot receive successful validation | 11 | Formal argument plus negative/adversarial tests | Not started |

## 4. Per-claim evidence record

Before changing an entry from Not started, record:

- exact theorem or property statement;
- definitions and assumptions;
- source specification and stable section;
- proof artifact or derivation;
- kernel/checker version where applicable;
- dependencies and axioms;
- test evidence, clearly distinguished from proof;
- independent review scope and result;
- limitations and unresolved obligations.

## 5. Axiom and assumption discipline

Every axiom, postulate, trusted external theorem, native contract, or semantic assumption must be listed and linked to dependent results. No hidden axiom is permitted.

## 6. Register change control

A new claim receives a stable ID. Existing IDs are not reused. Corrections to statements or dependencies must be recorded with rationale. A superseded claim remains traceable to its replacement.
