# PyProof Mathematical Work Plan

| Field | Value |
|---|---|
| Document ID | PLAN-PYP-MATH-001 |
| Version | 0.3.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Contributors | Theory, semantics, kernel, and Python integration contributors |
| Approver | Project Maintainer |
| Scope | Mathematical research and validation programme for USDT and PyProof |
| Created | 2026-12-12 |
| Updated | 2026-12-25 |

## 1. Purpose

This plan defines the mathematical work required to create USDT and the later verification foundations of PyProof. It specifies what each phase must establish, what it must not assume or do prematurely, its outputs, and its dependencies.

**Governance status:** This revision is In Review, not Approved. The Project Maintainer must approve or reject this plan revision before it is treated as formally approved project governance.

## 2. Foundational project direction

USDT is intended to be one unified type theory and computational foundation incorporating:

1. Simple Type Theory (STT) capabilities;
2. Dependent Type Theory (DTT) capabilities;
3. Dynamic typing and dynamic computation as first-class capabilities.

These are not three independent kernels or three loosely coupled proof engines. The objective is one coherent syntax, typing framework, conversion system, logical foundation, and trusted Rust kernel.

Python is the first major integration target. Python's dynamic behaviour is a foundational design constraint from Phase 00, not a feature to be added after the calculus is complete.

PyProof intends to develop its own mathematical foundation, proof kernel, and library. An external proof assistant is not the designated trusted kernel.

## 3. Governing research sequence

The authoritative order is research requirements and scope, formal calculus, metatheory, semantic correspondence and program logic, kernel specification and implementation, then library and Python-facing integration. Architecture may be explored early, but module boundaries and implementation contracts remain provisional until the mathematical and trust boundaries are established.

### Stage I — Requirements and formal mathematics

Phase 00 fixes the research constraints, Python reference target, prior-art scope, open questions, and risks. Phases 01–07 specify and establish the unified calculus, its operational and conversion semantics, and its mandatory metatheory.

### Stage II — Python semantic correspondence and program logic

Phases 08–09 define the supported Python semantics, the relation between that semantics and USDT, and the soundness obligations for generated verification conditions. The Python model is not inferred from syntax translation alone.

### Stage III — Kernel specification and implementation

Phases 10–11 specify and implement the Rust proof checker. The implementation assurance target is recorded separately from abstract-calculus soundness. The proposed initial target is a small, explicitly trusted Rust component supported by independent conformance testing and source audit; see the [Verification Protocol](../research/verification-protocol.md) and ADR-PYP-001.

### Stage IV — Use USDT and integrate Python

Phases 12–13 build the checked mathematical library and the Python-facing verification ecosystem on the validated calculus, declared implementation trust base, and proved semantic correspondence.

Python requirements constrain Stage I even though the Python frontend and package belong to Stage IV. The stage sequence is authoritative; parallel experiments may proceed only with provisional status and may not be used as accepted foundations.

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

**Purpose:** Establish the requirements and research landscape that constrain the calculus before any foundational rule is treated as approved.

### Must establish

- Exact intended meaning and scope of STT, DTT, and first-class dynamic typing.
- A clear distinction between dynamic typing and gradual typing. Dynamic typing is mandatory; gradual typing is not presumed mandatory until an explicit research decision is recorded.
- A trade-off analysis for the interaction among dependent products/universes, normalization, decidability, and any proposed gradual guarantees. The analysis must identify which property is required, restricted, optional, or left open; incompatible properties must not all be promised without a theorem.
- Initial Python semantic target: Python Language Reference 3.15.3 and CPython 3.15.3. Pin the release tag, peeled source commit, and official source archive checksum; record the exact reference build tuple, GIL mode, and patch-update policy. The pinned source and the still-open build/reproduction obligations are recorded in [Phase 00 Requirements and Scope](../research/phase-00-requirements-and-scope.md).
- Initial Python subset for the first feasibility slice: plain function definitions; local bindings; integer literals; exact built-in integer type guards; integer addition; conditional branches; returns; and an explicitly modeled exception outcome.
- A versioned initial coverage matrix classifying the narrow pilot constructs and each named exclusion as pilot-supported, contracted, or unmodeled. Mutation, aliasing, descriptors, reflection/metaprogramming, custom operator dispatch, native extensions, generators, async, OS-thread interleavings, GIL-enabled threaded programs, and free-threaded execution must not be silently included. See [Phase 00 Requirements and Scope](../research/phase-00-requirements-and-scope.md).
- An initial prior-art and literature review covering gradual/dependent type theory, HOL/DTT integration, dynamic typing and refinement, object/effect calculi, formal Python semantics, and Python verification systems including Nagini, ESBMC-Python, VeriPy, PyVeritas, and PyFlow. The review must disclose abstract-only source review and is not a novelty claim. See [Phase 00 Prior-Art Review](../research/phase-00-prior-art-review.md) and the [Prior-Art Scope](../research/prior-art.md).
- Research deliverables for the exact STT source fragment, proposition/Boolean distinction, quantifiers, equality, extensionality, classical principles, universe hierarchy, cumulativity, and impredicativity. Final embeddings must wait for these choices.
- The disposable end-to-end feasibility pilot in [Initial Milestones](milestones.md), including its source/environment assumptions, reproduced commands, result record, and explicit product/TCB exclusion. See [Phase 00 Pilot Report](../research/phase-00-pilot-report.md). It is experimental and must not become product kernel code by default.
- A [Glossary](../research/glossary.md), [Open-Question Register](../research/open-questions.md), [Risk Register](../research/risk-register.md), [Prior-Art Scope](../research/prior-art.md), [requirements-to-evidence map](../research/phase-00-requirements-and-scope.md), and literature review method.

### Must not

- Claim novelty before prior-art analysis.
- Choose calculus rules solely for implementation convenience.
- Equate dynamic typing with a single Any or top type.
- Treat gradual guarantees as mandatory or proved before the graduality decision is recorded.
- Present unresolved design proposals as approved mathematical rules.
- Claim full Python or CPython coverage from the initial subset.
- Begin the trusted Rust kernel before the core rules and TCB specification are sufficiently stable.

### Outputs

USDT requirements and mathematical framing; Python 3.15.3 / CPython 3.15.3 source snapshot and build/reproduction record; initial coverage matrix; terminology; prior-art review; open questions; assumptions; risks; pilot evidence report; requirement-to-evidence map; and a Phase 00 completion report and decision. The authoritative work tracker is [Phase 00 TODO](phase-00-todo.md).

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

**Purpose:** Make dynamic typing expressible and usable inside USDT without prematurely proving claims that depend on mutable-state semantics.

### Must establish

- Dynamic values and their relationship to underlying types.
- Runtime type descriptors and identity.
- Dynamic type construction and inspection.
- Dynamic compatibility and consistency relations, with their exact meaning distinguished from gradual typing.
- Runtime checking, casts, and refinement evidence.
- Interaction between dynamic values and dependent types, including indexed data and partially known indices.
- Interaction between dynamic values and simple higher-order functions.
- Failure semantics for invalid casts, refinements, and dynamic operations.
- Provisional rules for state-independent values and immutable refinement evidence.
- A precise research decision on whether gradual typing is mandatory, optional, or an extension. Until that decision is approved, gradual guarantees are conditional research obligations, not base-calculus requirements.

### Must not

- Reduce the entire dynamic system to Any, a top type, or an external boundary.
- Infer proofs from observations alone.
- Silently refine a type without valid runtime evidence.
- Conflate rebinding a variable with changing the type of an existing object.
- Claim mutation-safe refinement before the Phase 05 heap, aliasing, and state-transition model is established.
- Assume that gradual guarantees from prior work automatically hold for the proposed calculus.

### Outputs

Dynamic syntax, provisional typing and operational rules, evidence rules, precision/consistency design alternatives, failure rules, and theorem statements split between state-independent Phase 04 results and state-sensitive Phase 05/07 obligations.

## 10. Phase 05 — Computation, state, object identity, and effects

**Purpose:** Establish computation semantics capable of representing realistic programming behaviour and discharge obligations that cannot be validly proved using a state-free model.

### Must establish

- Evaluation strategy and operational semantics.
- State and heap model.
- Locations, references, object identity, aliasing, and object lifetime assumptions.
- Mutation and state-transition rules.
- The validity or invalidation of runtime refinement evidence across mutation and aliasing.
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
- Accept Phase 04 state-dependent dynamic-safety claims until the relevant state and aliasing obligations have been proved.

### Outputs

Operational semantics, state/effect model, evaluation outcomes, state-aware refinement theorem statements, and the evidence needed for Phase 07 proofs.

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

**Purpose:** Prove the mandatory correctness properties of the integrated calculus, with each theorem separately identifiable and traceable.

### Must establish

As required by the selected formal system, with theorem IDs and proof artifacts in the [Proof Register](../research/proof-register.md):

- Context formation and well-formedness.
- Weakening and substitution as separately identifiable results.
- Formation validity and canonical forms.
- Subject reduction and type preservation.
- Progress: a well-typed closed term is a value, an explicitly permitted exceptional/dynamic-failure outcome, or can take a step. Divergence is an infinite execution sequence, not a terminal case in the progress theorem.
- Confluence or the precisely stated alternative conversion-correctness property.
- Termination/normalization for the relevant type-level fragment.
- Universe formation, cumulativity/admissibility, and universe consistency under the exact selected hierarchy.
- Logical consistency of the selected logical foundation, stated separately from universe consistency.
- Soundness of the selected STT embedding.
- Soundness of dynamic refinement and compatibility rules.
- State-aware validity of refinement evidence across transitions and aliases.
- Admissibility of inductive definitions and eliminators.
- Soundness of classical extensions under their explicitly recorded assumptions.
- Any conditional gradual results only if the corresponding gradual design is adopted.

### Must not

- Use tests as substitutes for mathematical proofs.
- Assume type preservation alone proves consistency.
- Hide axioms or trusted oracles.
- Treat a universe admissibility result as a proof of logical consistency.
- Claim the Rust implementation is verified merely because the abstract calculus is sound.

### Outputs

USDT metatheory, theorem-by-theorem dependency map, proof artifacts checked under the [Verification Protocol](../research/verification-protocol.md), assumption/axiom register, and independent mathematical review.

## 13. Phase 08 — Python semantic correspondence

**Purpose:** Specify and justify the relationship between Python execution and its USDT model for a declared, versioned subset.

### Must establish

- Initial semantic baseline from Phase 00: Python Language Reference 3.15.3 and CPython 3.15.3 source snapshot, with the reference build tuple, GIL mode, and patch-update policy recorded in [Phase 00 Requirements and Scope](../research/phase-00-requirements-and-scope.md).
- A coverage catalogue distinguishing language-defined behaviour, CPython-specific behaviour, platform/build behaviour, and native-extension contracts.
- For every claimed supported behaviour: source syntax and evaluation rules; name binding and identity; runtime types; attributes/descriptors and dynamic lookup; classes, inheritance, and method resolution; operator dispatch; state and aliasing; exceptions and control flow; generators and async computation where included; reflection; native/third-party boundaries.
- Explicit classification of concurrency, thread scheduling, GIL-enabled shared state, and free-threaded execution. The initial slice excludes concurrent interleavings and free-threaded execution; later support requires a separate semantic model and proofs.
- A per-feature obligation linking Python construct, CPython observation/conformance tests, USDT model, translation rule, theorem ID, assumptions, and supported version.
- Source-to-USDT translation and a simulation, correspondence, or refinement theorem sufficient for each claim.
- A separate statement of what is language-level semantics and what is CPython implementation conformance. Do not collapse these into one theorem.

Semantic coverage must be classified as exact semantics, sound abstraction, explicit contract boundary, or unmodelled behaviour.

### Must not

- Claim full CPython equivalence from a subset model.
- Assume a translated expression is faithful because it type-checks.
- Treat external function signatures as proof of implementation behaviour.
- Make unsupported constructs disappear silently.
- Treat tests of a GIL-enabled build as proof of free-threaded or race-free semantics.

### Outputs

Python semantic model, versioned coverage catalogue, feature-level correspondence obligations, theorem artifacts, assumptions, and conformance requirements.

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

**Purpose:** Implement the specified mathematics and produce the implementation-assurance evidence required by the approved kernel trust decision.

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
- The TCB, dependency inventory, independent source audit, test results, residual risks, and implementation-assurance statement are recorded.

The implementation should be tested with positive cases, negative cases, generated inputs, adversarial inputs, regression tests, and independent differential validation where possible. These checks support the stated trust assumption; they are not an implementation-correctness proof.

### Must not

- Claim formal verification of the Rust code without an actual implementation-correctness proof.
- Infer soundness from unit tests alone.
- Merge untrusted proof search into the trusted checker.
- Accept an implementation deviation without updating its specification and impact record.
- Describe the Rust checker as formally verified under the proposed initial assurance target.

### Outputs

Rust kernel, conformance evidence, tests, TCB inventory, implementation-assurance report, unsafe-code review, and independent implementation audit.

## 17. Phase 12 — Use USDT and build the foundational mathematical library

**Purpose:** Demonstrate the validated theory in actual mathematical use and establish reusable theorem infrastructure.

### Must establish

- Core logic and equality library.
- Natural, integer, rational, and selected arithmetic foundations.
- Explicit treatment of Python/USDT floating-point values: the CPython float model for the frozen reference build, including rounding, signed zero, infinities, NaNs, comparisons, and any platform-dependent boundaries. Do not substitute exact real arithmetic for floating-point semantics without a stated abstraction theorem.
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
- Claim floating-point properties from rational or real-number proofs alone.

### Outputs

USDT foundational library, checked theorem corpus, arithmetic and floating-point model, example suite, and library acceptance report.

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

The phase numbers remain 00–13. The following gates govern which work may be treated as an accepted foundation:

| Phase | Required accepted foundation before final acceptance |
|---|---|
| 00 | Phase 00 requirements and scope; proposed Python Language Reference 3.15 / CPython 3.15.3 source snapshot pinned by tag, commit, and archive checksum; recorded hosted reference build profile and target-version pilot evidence; versioned coverage matrix; graduality/dependent-universe trade-off analysis and a maintainer-reviewable decision record; prior-art review with evidence limits; open questions, assumptions, risks, glossary, requirements-to-evidence traceability, pilot report, and Phase 00 completion report |
| 01 | Phase 00 |
| 02 | Phase 01; universe design questions resolved sufficiently for the declared fragment |
| 03 | Phases 01–02; exact STT/HOL source fragment and logical policy specified |
| 04 | Phases 01–03 for integrated rules; state-independent dynamic rules may be explored earlier |
| 05 | Provisional Phase 04 dynamic rules and Phase 01 syntax |
| 06 | Phases 01–05, because conversion must be stated against the selected type and computation rules |
| 07 | Phases 01–06 accepted; every mandatory theorem listed in the proof register has an explicit status and artifact |
| 08 | Phases 05–07 accepted for each semantic fragment being related to Python |
| 09 | Phase 08 correspondence obligations for each feature used by the program logic |
| 10 | Phases 06–07 accepted, verification protocol in force, and ADR-PYP-001 approved |
| 11 | Phase 10 approved; all required mathematical rules and relevant audits available |
| 12 | Phases 07 and 11 accepted for the theorem and kernel capabilities used by the library |
| 13 | Phases 08–11 accepted for the Python features and proof interfaces used by the released integration |

A later phase may conduct exploratory work against provisional rules, but it MUST label that work provisional. A phase cannot treat an unapproved dependency as an accepted foundation. "Sufficiently stable" is not an acceptance criterion.

The author, reviewer, independent verifier, and approver roles must be recorded separately. When an independent reviewer is unavailable, the phase remains unaccepted where independent review is mandatory; conditional acceptance may only permit explicitly restricted exploratory downstream work.

A later result may reveal an inconsistency or missing rule in an earlier phase. Such findings must reopen affected documents and proof obligations. Downstream work must not treat a reopened result as an approved foundation.

## 21. Related documents

- [Phase Acceptance Criteria](phase-acceptance-criteria.md)
- [Proof Register](../research/proof-register.md)
- [Verification Protocol](../research/verification-protocol.md)
- [Glossary](../research/glossary.md)
- [Open-Question Register](../research/open-questions.md)
- [Risk Register](../research/risk-register.md)
- [Prior-Art Scope](../research/prior-art.md)
- [Initial Milestones](milestones.md)
- [Novelty Register](../research/novelty-register.md)
- [Testing and Verification Specification](../software-specification/08-testing-and-verification-specification.md)
