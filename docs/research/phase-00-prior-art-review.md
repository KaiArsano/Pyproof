# Phase 00 — Prior-Art and Literature Review

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-PRIORART-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Research date | 2026-12-25 |
| Scope | Initial prior-art review for Stage I / Phase 00 |
| Related register | prior-art.md |
| Related plan | ../plans/mathematical-work-plan.md |

## 1. Research question and method

**Research question:** What established type theories, semantic models, and Python verification systems constrain the design of a unified calculus that combines STT, DTT, and first-class dynamic typing, and what evidence boundaries must PyProof preserve?

The review used scholarly search across five areas: gradual dependent type theory; higher-order/dependent logic; dynamic typing, refinements, and blame; Python language/implementation semantics; and Python verification plus object/effect calculi. It records 16 sources. The selected full-text checks include the arXiv papers ESBMC-Python (arXiv:2407.03472), VeriPy (arXiv:2610.02814), and PyFlow (arXiv:2608.07026). Other entries are explicitly described at metadata/abstract level; an abstract-level record is not treated as evidence for theorem details that the abstract does not state.

**Evidence limit:** This is an initial Phase 00 scoping review, not a systematic literature review. Full text was not available or examined for every item. The review does not establish exhaustive coverage, validate every current tool implementation, or support a novelty claim. Before claiming novelty or selecting a calculus rule, the closest primary papers and current project artifacts must be examined in full.

## 2. Main themes and design implications

### 2.1 Graduality is a separate design axis in dependent type theory

The Gradual CIC work identifies a no-go trade-off involving graduality, normalization, and closure of universes under dependent products. It studies parameterized compromises rather than treating every desirable property as simultaneously available. GRIP develops another design point: internal precision and exception handling, graduality for a defined class of terms, normalization, and conservativity with respect to CIC. GDTL distinguishes compile-time normalization from runtime execution and uses approximate but total normalization at the former stage while allowing runtime failure or divergence.

**Implication:** PyProof must not define first-class dynamic typing as synonymous with gradual typing. If graduality is adopted, the project must state which guarantees it retains and which are restricted. A no-gradual dynamic core and a restricted gradual extension remain legitimate alternatives. No result from GCIC, GRIP, or GDTL can be imported without matching the exact syntax, operational semantics, universes, and assumptions.

### 2.2 Higher-order and dependent capabilities have existing integration strategies

Dependently-Typed Higher-Order Logic (DHOL) extends the style of HOL with term-dependent types and translates problems to HOL for use by HOL theorem provers. This is an important comparison for proof automation and the HOL boundary, but a translation to HOL is not automatically evidence that PyProof's intended one-calculus STT/DTT/dynamic integration has been achieved. The exact source fragment and preservation/conservativity properties still matter.

**Implication:** The Phase 03 work must state the source HOL fragment and its translation precisely. It must distinguish a translation that enables existing automation from a native unified calculus and prove the property it claims.

### 2.3 Dynamic typing and refinement have established calculus foundations

Henglein's dynamically typed A-calculus gives a formal account of dynamic type tagging and check/untag coercions. System D combines syntactic subtyping with logical implication and nested refinements to reason about runtime type tests, higher-order functions, polymorphism, and dictionaries.

**Implication:** Dynamic typing must be specified through explicit values, observations, evidence, compatibility/refinement rules, and failure semantics. PyProof must compare against explicit dynamic coercions and refinement logic rather than merely introducing a symbol named Dyn. The project objective of making dynamic typing first-class does not itself establish novelty.

### 2.4 Python semantics is a substantial independent obligation

Python: The Full Monty gives a small-step operational semantics and a translation from Python source to a core language, with conformance testing against the primary Python implementation. Köhl's executable structural operational semantics work develops a framework for formalizing Python semantics and deriving interpreters, with an operational model intended to support environment interaction and concurrency.

**Implication:** Python source translation cannot be assumed faithful because generated USDT terms type-check. PyProof needs feature-by-feature semantics and correspondence evidence. Tests against CPython are useful conformance evidence but are not substitutes for a mathematical simulation/refinement theorem. Python's version, implementation, build, and platform must be stated.

### 2.5 Python verification systems solve different, bounded problems

- Nagini is an automated modular verifier for statically typed concurrent Python 3 built on Viper. The paper's abstract reports memory-safety, functional, termination, deadlock-freedom, and input/output properties for its declared approach. Its existence shows that Python verification is not an empty landscape; it does not establish coverage of arbitrary dynamic Python.
- ESBMC-Python is described as a bounded model checker: a front-end processes Python, enriches type information, translates to an intermediate representation, and generates SMT formulas. Its bounded nature and front-end assumptions must remain explicit; a bounded result is not automatically an unbounded universal proof.
- VeriPy is a 2026 source-preserving verification and compatibility workflow. The abstract describes contracts and proof hooks encoded into Dafny or Lean artifacts while executable bodies remain admitted and dependencies are modeled. Its source is a recent preprint record in this search; peer-review status was not independently verified. The workflow's guarantees must be separated from guarantees about admitted bodies.
- PyVeritas (2025) proposes LLM-assisted translation from Python to C followed by bounded model checking. Its evaluation is empirical evidence about that pipeline and benchmark set, not proof that arbitrary generated translations preserve Python semantics.
- PyFlow (2026) is an inter-procedural static-analysis framework rather than a dependent type theory or proof kernel. Its abstract emphasizes dynamic dispatch, metaprogramming, descriptors, and exception behavior as challenges for Python analysis.

**Implication:** PyProof's intended distinction is not simply “Python verification.” Its claims must be scoped across (i) the abstract calculus, (ii) Python-to-USDT semantic correspondence, (iii) program-logic soundness, and (iv) proof-kernel implementation assurance. A successful backend check or benchmark result cannot bridge those claims by itself.

### 2.6 Object identity, mutation, and effects must be modeled explicitly

Middleweight Java demonstrates a compact imperative object calculus with object identity, field assignment, constructors, block structure, operational semantics, and type-safety results. An Effectful Object Calculus provides a more recent type-and-effect treatment of object-oriented computation and effect handling.

**Implication:** These are methodological comparators, not Python semantic substitutes. They reinforce that later PyProof phases need a store/heap or equivalent state representation, object identity, aliasing, mutation, and effects before state-sensitive refinement claims can be made.

## 3. Source notes

Each item records the exact bibliographic record returned by the scholarly index and the limited claim used in this Phase 00 review. The links point to the SciSpace paper records.

### 3.1 Gradual and dependent type theory

1. **Meven Lennon-Bertrand, Kenji Maillard, and Nicolas Tabareau (2022), “Gradualizing the Calculus of Inductive Constructions,” ACM Transactions on Programming Languages and Systems, DOI 10.1145/3495528.**  
   Source: https://scispace.com/papers/gradualizing-the-calculus-of-inductive-constructions-hwin7pbo  
   Reviewed: bibliographic metadata and abstract. Used claim: the paper identifies a no-go trade-off involving graduality, normalization, and universe closure under dependent products, and studies alternative compromises through GCIC. Limitation: this claim is specific to the studied CIC gradualizations; it is a design constraint to investigate, not a theorem about USDT.

2. **Kenji Maillard, Meven Lennon-Bertrand, Nicolas Tabareau, and Éric Tanter (2022), “A reasonably gradual type theory,” Proceedings of the ACM on Programming Languages, DOI 10.1145/3547655.**  
   Source: https://scispace.com/papers/a-reasonably-gradual-type-theory-1pyqnpqr  
   Reviewed: bibliographic metadata and abstract. Used claim: GRIP addresses issues in gradual CIC with internal precision and general exception handling and reports normalization/conservativity for a defined class of terms; the abstract reports a Coq model and Agda prototype. Limitation: the scope and side conditions require full-text review before importing any design lesson as a formal rule.

3. **Joseph Eremondi, Éric Tanter, and Ronald Garcia (2019 preprint; retrieved record updated 2022), “Approximate Normalization for Gradual Dependent Types,” DOI 10.48550/arXiv.1906.06469.**  
   Source: https://scispace.com/papers/approximate-normalization-for-gradual-dependent-types-6uakkwrfuvw7  
   Reviewed: metadata and abstract. Used claim: GDTL separates total approximate compile-time normalization from runtime execution that may fail or diverge and reports decidable type checking and gradual guarantees for its language. Limitation: these are language-specific results and do not prove any corresponding USDT property.

4. **Colin Rothgang, Florian Rabe, and Christoph Benzmüller (2025), “Dependently-Typed Higher-Order Logic,” ACM Transactions on Computational Logic, DOI 10.1145/3771725.**  
   Source: https://scispace.com/papers/dependently-typed-higher-order-logic-jgpamvnhlsf9  
   Reviewed: metadata and abstract. Used claim: DHOL extends HOL with term-dependent types and translates to HOL for existing provers. Limitation: a source-to-HOL translation must be examined for its exact expressivity, soundness/completeness scope, and preservation guarantees; it is not automatically a native unified STT/DTT/dynamic kernel.

### 3.2 Dynamic typing and refinement

5. **Fritz Henglein (1994), “Dynamic Typing: Syntax and Proof Theory,” *Science of Computer Programming* 22(3), 197–230 (June 1994), DOI 10.1016/0167-6423(94)00004-2.**
   Primary records: [ScienceDirect](https://www.sciencedirect.com/science/article/pii/0167642394000042); [University of Copenhagen research profile](https://researchprofiles.ku.dk/en/publications/dynamic-typing-syntax-and-proof-theory/).
   Reviewed: bibliographic metadata and abstract. Used claim: Henglein's dynamically typed lambda-calculus models run-time type tagging and explicit check/untag coercions, and studies safe and minimal completions under stated conditions. Limitation: the calculus predates modern Python semantics and does not settle USDT's dependent or object-state interactions.

6. **Ravi Chugh, Patrick M. Rondon, and Ranjit Jhala (2012), “Nested refinements: a logic for duck typing,” Symposium on Principles of Programming Languages, DOI 10.1145/2103621.2103686.**  
   Source: https://scispace.com/papers/nested-refinements-a-logic-for-duck-typing-qu5istfk4v  
   Reviewed: metadata and abstract. Used claim: System D combines SMT logical implication with syntactic subtyping and uses nested refinements for dynamic-language constructs including runtime tests and dictionaries; the abstract reports a soundness proof. Limitation: it is not a full dependent type theory or an account of every Python runtime feature.

### 3.3 Dependent types with dynamic values and blame

7. **Jakub Zalewski, James McKinna, J. Garrett Morris, and Philip Wadler (2020), “λdB: Blame tracking at higher fidelity.”**  
   Source: https://scispace.com/papers/ldb-blame-tracking-at-higher-fidelity-3xks1lig6e  
   Reviewed: bibliographic metadata and abstract. Used claim: λdB is a dependent blame calculus supporting dependent functions, predicate refinement at arbitrary types, a dynamic type, and an operational account of blame safety using a witness-based subtyping technique. Limitation: this is a particular gradual/blame calculus; it is not a Python semantics, does not settle PyProof's target STT fragment or kernel, and does not establish that its properties transfer to USDT.

### 3.4 Python language and implementation semantics

8. **Joe Gibbs Politz, Alejandro Martinez, Mae Milano, Sumner Warren, Daniel Patterson, Junsong Li, Anand Chitipothu, and Shriram Krishnamurthi (2013), “Python: The Full Monty,” Proceedings of the 2013 ACM SIGPLAN International Conference on Object-Oriented Programming Systems, Languages, and Applications (OOPSLA '13), DOI 10.1145/2509136.2509536.**
   Primary author record: [Mae Milano's publication page](https://www.cs.princeton.edu/~mpmilano/publication/python/).
   Reviewed: bibliographic metadata and abstract. Used claim: the paper presents a small-step core semantics and a source-to-core translation, and reports conformance testing of the composition against the primary Python implementation. Limitation: the reported testing supports confidence for the paper's covered version/features; it is not a theorem of full Python equivalence and does not establish conformance to CPython 3.15.3.

9. **Maximilian A. Köhl (2021), “An Executable Structural Operational Formal Semantics for Python,” arXiv preprint.**  
   Source: https://scispace.com/papers/an-executable-structural-operational-formal-semantics-for-38js4wa0ch  
   Reviewed: metadata and abstract. Used claim: the work develops a framework for formal Python SOS and interpreter derivation, with a semantics designed to support environment interaction and concurrency. Limitation: the exact version coverage and the degree of implementation correspondence must be checked in the full thesis/preprint.

### 3.5 Python verification and analysis

10. **Marco Eilers and Peter Müller (2018), “Nagini: A Static Verifier for Python,” Computer Aided Verification, DOI 10.1007/978-3-319-96145-3_33.**  
   Source: https://scispace.com/papers/nagini-a-static-verifier-for-python-58odq0rizu  
   Reviewed: metadata and abstract. Used claim: Nagini verifies specified properties of statically typed concurrent Python 3 using Viper. Limitation: paper-level claims are scoped to Nagini's supported language/specification and backend; this is not unrestricted dynamic Python coverage.

11. **Bruno Farias, Rafael Menezes, Eddie B. de Lima Filho, Youcheng Sun, and Lucas C. Cordeiro (2024), “ESBMC-Python: A Bounded Model Checker for Python Programs,” *Proceedings of the ACM SIGSOFT International Symposium on Software Testing and Analysis (ISSTA '24)*, 1836–1840, DOI 10.1145/3650212.3685304; preprint arXiv:2407.03472.**
   Primary publication records: [ACM DOI](https://doi.org/10.1145/3650212.3685304); [ISSTA 2024 tool-demonstration page](https://2024.issta.org/details/issta-ecoop-2024-tool-demonstrations/6/ESBMC-Python-A-Bounded-Model-Checker-for-Python-Programs); [arXiv preprint](https://arxiv.org/abs/2407.03472).
   Reviewed: full text. Used claim: the front end transforms Python ASTs, enriches type information, lowers statements to ESBMC's intermediate representation, and sends bounded verification conditions to SMT solvers. The paper's example explicitly bounds recursive exploration with an unwind limit. Limitation: a successful bounded run establishes a property only for the modeled inputs/paths and configured bounds under the tool's translation assumptions; it is not an unbounded proof of all Python executions or a theorem about unrestricted dynamic Python.

12. **Naing Oo Lwin (2026), “VeriPy: Source-Preserving Verification and Compatibility Checking for Python Components,” arXiv:2610.02814v1 (submitted 2 October 2026; arXiv comments state “Accepted to NeurIPS 2026 VeriCodeGen”).**
   Primary record: [official arXiv entry](https://arxiv.org/abs/2610.02814).
   Reviewed: full text and current arXiv metadata. Used claim: the workflow places specifications/proof hooks in source comments and generates Dafny/Lean artifacts while executable function bodies may remain admitted and dependencies are modeled. Its backwards-compatibility product compares a declared callable boundary: old admitted inputs must also be admitted by the new version, and returned values or modeled exception tags must agree. Limitation: the paper explicitly excludes messages, tracebacks, object identity, resource use, and concurrent interference from its observation relation; mutable-buffer products are not admitted by the evaluated implementation. The acceptance note is recorded as an arXiv comment; this entry does not imply acceptance to the main NeurIPS research track or a whole-program Python equivalence result.

13. **Pedro Orvalho and Marta Kwiatkowska (2025), “PyVeritas: On Verifying Python via LLM-Based Transpilation and Bounded Model Checking for C,” DOI 10.48550/arXiv.2508.08171.**  
    Source: https://scispace.com/papers/pyveritas-on-verifying-python-via-llm-based-transpilation-h9cf345v7qwn  
    Reviewed: metadata and abstract. Used claim: the proposal uses LLM-assisted Python-to-C translation followed by bounded model checking and empirical evaluation on two Python benchmarks. Limitation: benchmark translation accuracy does not prove semantic equivalence for arbitrary programs; the translation boundary is a central assurance obligation.

14. **Peisen Yao, Zinan Gu, and Haoxiang Yan (2026), “PyFlow: An Inter-procedural Static Analysis Framework for Python,” arXiv:2608.07026v2 (revised 3 December 2026).**
   Primary record: [official arXiv v2 entry](https://arxiv.org/abs/2608.07026v2).
   Reviewed: full text, version 2. Used claim: PyFlow provides a generic IFDS-based interprocedural static-analysis framework and demonstrates it with a taint-analysis implementation. Limitation: static dataflow analysis is not a proof assistant, type theory, semantic correspondence proof, or trusted proof kernel; its precision and soundness are limited by its abstract domains and modeling choices.

### 3.6 Object calculi and effects

15. **Gavin Bierman, Matthew Parkinson, and Andrew M. Pitts (2003), “MJ: An Imperative Core Calculus for Java and Java with Effects.”**  
    Source: https://scispace.com/papers/mj-an-imperative-core-calculus-for-java-and-java-with-3b20fxy17f  
    Reviewed: metadata and abstract. Used claim: a compact imperative object calculus captures object identity, field assignment, constructors, operational semantics, and type-safety/effect results. Limitation: it is a Java calculus; it informs state-model design but cannot stand in for Python's object model.

16. **Francesco Dagnino, Paola Giannini, and Elena Zucca (2025), “An Effectful Object Calculus,” DOI 10.4230/LIPIcs.ECOOP.2025.8.**  
    Source: https://scispace.com/papers/an-effectful-object-calculus-8vs9pcbcsxkn  
    Reviewed: metadata and abstract. Used claim: an object calculus with algebraic effect handling and a type-and-effect system is accompanied by soundness results. Limitation: the formal language and effect model differ from Python; exact transfer requires a separate derivation.

## 4. Comparison against the PyProof objective

| Area | Established approach observed | Constraint for PyProof |
|---|---|---|
| STT + DTT | HOL extensions and translations, including DHOL | Define the exact STT fragment and prove preservation; translation to HOL does not alone satisfy the single-calculus goal. |
| Dynamic typing | Explicit Dyn/coercions and refinement-based systems | Give dynamic values, descriptors, evidence, and failure semantics a precise shared calculus account. |
| Gradual dependent typing | GCIC, GRIP, and GDTL trade different guarantees | Keep graduality optional until an explicit choice and theorem-level trade-off analysis are complete. |
| Python semantics | Small-step semantics, translation to core, executable SOS | Version and feature-index the model and prove correspondence; tests are supplementary evidence. |
| Python verification | Viper-backed verification, bounded model checking, source-preserving proof workflows, LLM transpilation, static analysis | Distinguish proof from bounded evidence, admitted code, front-end translation validity, and implementation trust. |
| State and effects | Imperative object calculi and effect systems | Phase 05 must model heap, identity, aliases, mutation, and effects before state-sensitive refinement is accepted. |

## 5. Novelty and research-gap disposition

No novelty claim is made. The reviewed work demonstrates substantial prior art in each neighboring area. This initial review does not establish whether a single calculus satisfying PyProof's precise combination of requirements already exists, nor whether a proposed construction would be novel. A later novelty submission must compare the closest full papers and artifacts and specify a precise difference in syntax, semantics, theorem, algorithm, or assurance result. Optional novelty remains separate from correctness and phase acceptance.

The review is sufficient to constrain Phase 00 design discussions, not to support a publication novelty claim or to close every OPEN-PYP research question.



## 6. Follow-up research required

- Read full texts for the closest gradual dependent type theory works before choosing graduality or a universe policy.
- Verify the exact DHOL translation and its theorem statements before selecting an STT integration method.
- Inspect current Nagini, ESBMC-Python, and VeriPy repositories/documentation before making implementation-level comparisons.
- Expand formal Python semantics research to cover version-specific behavior, exception behavior, descriptors, object identity, and runtime configuration.
- Add any directly competing research uncovered by those full-text and repository reviews.
- Record the exact reviewed version/date for every external implementation comparison.

## 7. Related documents

- [Initial prior-art scope index](prior-art.md)
- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Novelty Register](novelty-register.md)
