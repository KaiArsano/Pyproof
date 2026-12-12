# PyProof Mathematical Work Plan

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-MATH-001 |
| Version | 0.1.0 |
| Status | Draft |
| Owner | Project Maintainer |
| Contributors | Theory, semantics, kernel, and Python integration contributors |
| Approver | Project Maintainer |
| Scope | Mathematical research and validation programme for USDT and PyProof |
| Created | 2026-12-12 |
| Updated | 2026-12-12 |

## 1. Purpose

This plan defines the mathematical work required to create USDT and the later verification foundations of PyProof. It specifies what each phase must establish, what it must not assume or do prematurely, its outputs, and its dependencies.

## 2. Foundational project direction

USDT is intended to be one unified type theory and computational foundation incorporating:

1. Simple Type Theory (STT) capabilities;
2. Dependent Type Theory (DTT) capabilities;
3. Dynamic typing and dynamic computation as first-class capabilities.

These are not three independent kernels or three loosely coupled proof engines. The objective is one coherent syntax, typing framework, conversion system, logical foundation, and trusted Rust kernel.

Python is the first major integration target. Python's dynamic behaviour is a foundational design constraint from Phase 00, not a feature to be added after the calculus is complete.

PyProof intends to develop its own mathematical foundation, proof kernel, and library. An external proof assistant is not the designated trusted kernel.

## 3. Governing research sequence

The work follows four major stages.

### Stage I — Formal mathematics

Specify the unified calculus, computational semantics, dynamic type system, conversion, metatheory, Python correspondence, and program logic.

### Stage II — Mathematical verification through implementation

Implement the specified rules in Rust and verify that the implementation conforms to the formal specification. Tests support this work but do not replace the mathematical proofs or implementation correspondence.

### Stage III — Use and develop USDT

Use the validated calculus and kernel to construct mathematical examples, prove foundational theorems, exercise dynamic/static/dependent interactions, and develop the foundational library.

### Stage IV — Python integration and PyProof library

Build the Python semantic frontend, verification-condition generation, contracts, runtime integration, proof reporting, Python-facing mathematical libraries, and distribution.

Python requirements must influence Stage I even though the Python implementation belongs to Stage IV.

## 4. Research rules

- A mathematical result is established only when its assumptions and proof are recorded and checked according to the designated verification process.
- An implementation test is not a proof of a universal theorem.
- A proof about the abstract calculus is not automatically a proof about its Rust implementation.
- A proof in USDT is not automatically a proof about Python execution; semantic correspondence is separately required.
- Runtime observations and candidate invariants are evidence for exploration, not formal proof.
- Unsupported semantics must not be silently treated as proven.
- Assumptions, axioms, oracles, and external contracts must be explicit and auditable.
- Optional novelty is never a substitute for mandatory correctness.

## 5. Phase 00 — Requirements, prior art, and mathematical research framing

**Purpose:** Establish the requirements and research landscape that constrain the calculus.

### Must establish

- Exact intended meaning and scope of STT, DTT, and dynamic typing.
- Python behaviours that must be expressible and the initial semantic coverage target.
- Requirements for one calculus, one typing framework, one conversion relation, and one kernel.
- Prior work on gradual/dependent typing, higher-order logic with dependent types, dynamic semantics, object calculi, effects, and Python formalization.
- Known theoretical trade-offs, including decidability, normalization, extensionality, classical principles, and runtime divergence.
- A glossary, requirement catalogue, open-question register, risk register, and literature review method.

### Must not

- Claim novelty before prior-art analysis.
- Choose calculus rules solely for implementation convenience.
- Equate dynamic typing with a single Any or top type.
- Present unresolved design proposals as approved mathematical rules.
- Begin the trusted Rust kernel before the core rules are specified.

### Outputs

USDT requirements, terminology, prior-art review, open questions, assumptions, risks, and phase decision.

## 6. Phase 01 — Unified syntax and judgments

**Purpose:** Define the common language and formal judgments of USDT.

### Must establish

- A single grammar for expressions, types, propositions, proof terms, declarations, dynamic values, and runtime evidence.
- Well-formed contexts and declaration environments.
- Unified type-formation and typing judgments.
- Definitional equality and propositional equality as distinct concepts.
- Evaluation and runtime-result judgments.
- Dynamic consistency/refinement judgments and their interaction with ordinary typing.
- Binding, scope, substitution, and source-level correspondence requirements.

### Must not

- Define separate STT and DTT kernels.
- Conflate type equality with logical equivalence.
- Treat runtime type observations as proof terms without a rule establishing their validity.
- Leave interactions between static, dependent, and dynamic judgments implicit.

### Outputs

Formal grammar, judgment catalogue, inference-rule inventory, and well-formedness requirements.

## 7. Phase 02 — Dependent type foundation

**Purpose:** Specify the dependent core and its computational behaviour.

### Must establish

- Universe hierarchy and universe formation rules.
- Dependent function types (Π).
- Dependent pair types (Σ).
- Identity types and their eliminator.
- Inductive types and indexed families.
- Introduction, elimination, and computation rules.
- Substitution and context rules.
- Positivity and admissibility requirements for inductive definitions.
- Termination conditions for recursive definitions used by type-level computation.

### Must not

- Allow unrestricted self-containing universes.
- Accept arbitrary non-terminating type-level definitions.
- Treat propositional equality as definitional equality.
- Accept inductive declarations without admissibility conditions.

### Outputs

DTT fragment, typing derivations, computation rules, and supporting metatheory obligations.

## 8. Phase 03 — STT and higher-order logic integration

**Purpose:** Make the selected STT fragment a genuine fragment of the unified calculus.

### Must establish

- Non-dependent function and product constructions.
- Higher-order functions and quantification.
- Propositions and their relationship to types.
- The selected logical interpretation of Boolean and propositional reasoning.
- Classical principles and their status: derivable, axiomatic, or provided by a named extension.
- Functional and propositional extensionality policy.
- A translation/embedding of the selected STT fragment into USDT.
- Preservation of typing and derivations under the embedding.
- Conservativity conditions and proof, where attainable under the chosen logic.

### Must not

- Assume excluded middle, choice, or extensionality follows automatically from DTT.
- Claim all HOL variants are equivalent.
- Add classical axioms without recording their consequences.
- Sacrifice decidability without an explicit design decision and analysis.

### Outputs

STT fragment specification, embedding, preservation results, logical assumption register, and conservativity result or documented limitation.

## 9. Phase 04 — Native dynamic type theory

**Purpose:** Make dynamic typing expressible and usable inside USDT.

### Must establish

- Dynamic values and their relationship to underlying types.
- Runtime type descriptors and identity.
- Dynamic type construction and inspection.
- Dynamic compatibility and consistency relations.
- Runtime checking, casts, and refinement evidence.
- Interaction between dynamic values and dependent types, including indexed data and partially known indices.
- Interaction between dynamic values and simple higher-order functions.
- Type precision, gradual information, and sound movement between less precise and more precise information.
- Failure semantics for invalid casts, refinements, and dynamic operations.
- The relationship between variable bindings, object identity, object type, and mutable object state.

A tagged dependent package such as a dependent sum may be studied as one possible representation of a dynamic value, but it is not by itself a complete dynamic theory or a pre-approved design.

### Must not

- Reduce the entire dynamic system to Any, a top type, or an external boundary.
- Infer proofs from observations alone.
- Silently refine a type without valid runtime evidence.
- Conflate rebinding a variable with changing the type of an existing object.
- Assume that gradual guarantees from prior work automatically hold for the proposed calculus.

### Outputs

Dynamic syntax, typing and operational rules, precision/consistency relations, failure rules, and dynamic safety obligations.

## 10. Phase 05 — Computation, state, object identity, and effects

**Purpose:** Establish computation semantics capable of representing realistic programming behaviour.

### Must establish

- Evaluation strategy and operational semantics.
- State and heap model.
- Locations, references, object identity, and aliasing.
- Mutation and state transition rules.
- Exception and abnormal-result semantics.
- Effects needed for I/O, external calls, and dynamic operations.
- Rules for iteration, suspension, generators, and asynchronous computation where included in the target semantics.
- Reflection and dynamic attribute operations where included.
- A distinction between total type-level computation and runtime computation that may fail, diverge, or perform effects.

### Must not

- Model arbitrary mutable objects as pure immutable values without a state relation.
- Assume runtime execution terminates.
- Execute arbitrary runtime effects as part of definitional equality.
- Treat an external side effect as verified solely by its interface signature.

### Outputs

Operational semantics, state/effect model, evaluation outcomes, and associated safety obligations.

## 11. Phase 06 — Conversion, normalization, and type-checking theory

**Purpose:** Define the computational equality and checking procedures required by USDT.

### Must establish

- Beta, delta, iota, and zeta reduction policy.
- Eta policy and its scope.
- Definitional equality judgment.
- Propositional equality relationship.
- Normalization strategy or an alternative conversion-decision method.
- Termination conditions for type-level computation.
- Decidability results for the selected kernel fragment.
- Dynamic conversion and runtime checking boundaries.
- Resource and fuel semantics for optional computations.
- Which optional extensions alter decidability or normalization properties.

### Must not

- Execute arbitrary Python during kernel conversion.
- Conflate proof search with type checking.
- Claim global decidability without proof.
- Hide nontermination behind timeouts and report it as success.
- Silently make undecidable extensions part of the mandatory kernel.

### Outputs

Conversion specification, algorithmic checking specification, normalization results, decidability boundary, and documented limits.

## 12. Phase 07 — Unified metatheory and logical soundness

**Purpose:** Prove the mandatory correctness properties of the entire calculus.

### Must establish

As required by the chosen formal system:

- Context and formation validity.
- Weakening and substitution.
- Canonical forms.
- Subject reduction and type preservation.
- Progress with explicit treatment of exceptions, dynamic failures, and divergence.
- Confluence or the required alternative conversion correctness property.
- Termination/normalization for the relevant type-level fragment.
- Consistency of the selected logical foundation.
- Soundness of STT embedding.
- Soundness of dynamic refinement and compatibility rules.
- Admissibility of inductive definitions and eliminators.
- Soundness of classical extensions under their stated assumptions.

### Must not

- Use tests as substitutes for mathematical proofs.
- Assume type preservation alone proves consistency.
- Hide axioms or trusted oracles.
- Claim the Rust implementation is verified merely because the abstract calculus is sound.

### Outputs

USDT metatheory, complete theorem dependency record, assumptions/axiom register, and independent mathematical review.

## 13. Phase 08 — Python semantic correspondence

**Purpose:** Specify and justify the relationship between Python execution and its USDT model.

### Must establish

For each claimed supported behaviour:

- Source syntax and evaluation rules.
- Name binding and object identity.
- Runtime types and type inspection.
- Attributes, descriptors, and dynamic lookup.
- Class construction, inheritance, and method resolution.
- Operator overloading and dispatch.
- Mutable state and aliasing.
- Exceptions and control flow.
- Iterators, generators, and asynchronous computation as included.
- Reflection and metaprogramming as included.
- Native and third-party extension boundaries.
- Source-to-USDT translation.
- A simulation, correspondence, or refinement theorem sufficient for the claims made.

Semantic coverage must be classified as exact semantics, sound abstraction, explicit contract boundary, or unmodelled behaviour.

### Must not

- Claim full CPython equivalence from a subset model.
- Assume a translated expression is faithful because it type-checks.
- Treat external function signatures as proof of implementation behaviour.
- Make unsupported constructs disappear silently.

### Outputs

Python semantic model, coverage catalogue, correspondence theorem(s), assumptions, version scope, and conformance requirements.

## 14. Phase 09 — Program verification logic

**Purpose:** Establish the logic that turns Python specifications into mathematical obligations.

### Must establish

- Precondition and postcondition logic.
- Function contracts and composition.
- Verification-condition generation rules.
- Loop invariants and termination variants.
- State, heap, alias, and frame reasoning appropriate to the semantics.
- Dynamic operation obligations and runtime evidence.
- Exception-aware contract semantics.
- Counterexample validity conditions.
- Treatment of external contracts and assumptions.
- Soundness theorem connecting discharged obligations to program properties under the Python semantic correspondence.

### Must not

- Treat bounded testing or fuzzing as universal proof.
- Accept inferred invariants without proof.
- Assert termination without a valid argument or an explicit nontermination result.
- Trust third-party contracts without recording assumptions.
- Mark a program proven while required obligations remain open.

### Outputs

Program logic, verification-condition rules, soundness results, and proof-debt model.

## 15. Phase 10 — Kernel, proof-object, and implementation correspondence specification

**Purpose:** Specify the executable checker and the relationship it must maintain with the formal calculus before coding the kernel.

### Must establish

- TCB inventory and explicit trust assumptions.
- Core proof-object grammar.
- Trusted checking judgments.
- Declaration and library validation.
- Error handling and fail-closed behaviour.
- Resource bounds and malformed-input policy.
- Serialization and versioning requirements.
- Reference conformance model or test oracle.
- Rust implementation obligations.
- Independent implementation audit criteria.

### Must not

- Allow automation to certify its own proof objects.
- Let UI, Python decorators, traces, or reporting components assign PROVEN status directly.
- Add unreviewed axioms or trusted plugins.
- Make implementation convenience change the formal inference rules silently.

### Outputs

Kernel specification, proof-object format specification, TCB statement, conformance suite design, and Rust implementation acceptance criteria.

## 16. Phase 11 — Rust implementation and mathematical conformance

**Purpose:** Implement the specified mathematics and verify the executable engine against it.

### Must establish

- Rust syntax and term representations conform to the formal grammar.
- Context, environment, and substitution operations conform to their definitions.
- Type formation and checking implement the specified rules.
- Conversion and normalization implement the approved equality.
- Proof-object checking rejects invalid objects.
- Universe and inductive checks implement admissibility rules.
- Dynamic type checks and evidence enforce the formal rules.
- The executable checker conforms to the reference model and conformance suite.
- Memory safety and unsafe boundaries are reviewed.
- Known divergence, resource limits, and unsupported cases fail without producing a false success.

The implementation should be tested with positive cases, negative cases, generated inputs, adversarial inputs, regression tests, and independent differential validation where possible.

### Must not

- Claim formal verification of the Rust code without an actual implementation-correctness proof.
- Infer soundness from unit tests alone.
- Merge untrusted proof search into the trusted checker.
- Accept an implementation deviation without updating its specification and impact record.

### Outputs

Rust kernel, conformance evidence, tests, TCB inventory, correspondence report, and independent implementation audit.

## 17. Phase 12 — Use USDT and build the foundational mathematical library

**Purpose:** Demonstrate the validated theory in actual mathematical use and establish reusable theorem infrastructure.

### Must establish

- Core logic and equality library.
- Natural, integer, rational, and other selected arithmetic foundations.
- Functions, relations, products, sums, and inductive structures.
- Algebraic and order structures.
- Collections and indexed structures.
- Dynamic value and state/effect examples.
- Reusable proof patterns and library dependency tracking.
- Axiom and provenance audit for library declarations.
- Examples covering STT, DTT, and dynamic interaction within the same kernel.

Every theorem claimed as established must be checked by the USDT kernel.

### Must not

- Accept unverified library theorems as foundational.
- Hide axioms in convenience modules.
- Build every branch of mathematics before core foundations are stable.
- Confuse examples with proof of the whole theory.

### Outputs

USDT foundational library, checked theorem corpus, example suite, and library acceptance report.

## 18. Phase 13 — Python integration and PyProof library

**Purpose:** Build the Python-facing verification ecosystem on the validated USDT foundation.

### Must establish

- Python source frontend and source-span preservation.
- Python semantic translation for the declared coverage.
- Contracts and verification-condition generation.
- Runtime type evidence and dynamic refinement integration.
- Runtime instrumentation where required.
- Proof-object transfer and kernel validation.
- Diagnostics that distinguish proof, test, counterexample, incomplete, unchecked, and unsupported results.
- Explicit assumptions and external boundaries.
- Mathematical Python-facing APIs and verified structures.
- Packaging, installation, compatibility, and release tests.

### Must not

- Require Python developers to rewrite their programs in a new user language.
- Claim universal support for unsupported Python behaviours.
- Treat traces as proofs.
- Allow a result formatter or Python frontend to manufacture a PROVEN status.
- Hide semantic assumptions or unverified external operations.

### Outputs

PyProof Python package, documented APIs, examples, conformance suite, mathematical integration library, and release acceptance evidence.

## 19. Optional novelty track

Original mathematical results are encouraged but are not mandatory phase gates. Candidate areas are tracked separately in the [Novelty Register](../research/novelty-register.md).

A novelty claim requires prior-art comparison, a precise contribution statement, a theorem or construction where applicable, a proof, and independent review. A phase may be correct and accepted without a novel result.

## 20. Phase dependencies and iteration

The phases have dependency order, but research is iterative. A later result may reveal an inconsistency or missing rule in an earlier phase. Such findings must reopen affected documents and proof obligations. Downstream work must not treat a reopened result as an approved foundation.

## 21. Related documents

- [Phase Acceptance Criteria](phase-acceptance-criteria.md)
- [Proof Register](../research/proof-register.md)
- [Novelty Register](../research/novelty-register.md)
- [Testing and Verification Specification](../software-specification/08-testing-and-verification-specification.md)
