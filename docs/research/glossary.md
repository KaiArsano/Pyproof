# PyProof and USDT Research Glossary

| Field | Value |
|---|---|
| Document ID | DOC-PYP-GLOSSARY-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Scope | Controlled terminology for the USDT and PyProof research programme |
| Created | 2026-12-14 |
| Updated | 2026-12-20 |

Terms are provisional unless their governing mathematical definitions have been accepted. The glossary prevents informal wording from being mistaken for a formal definition.

| Term | Project meaning / boundary |
|---|---|
| **USDT** | Unified Simple-Dependent-Dynamic Type Theory: the intended single calculus integrating STT, DTT, and first-class dynamic typing. The calculus is not yet fully specified. |
| **STT** | Simple Type Theory. The precise source fragment and logical interpretation to be embedded in USDT remain an explicit Phase 00 research decision. |
| **DTT** | Dependent Type Theory: types may depend on terms, subject to the selected formation, conversion, and universe rules. |
| **Dynamic typing** | Runtime values and type information are first-class parts of the theory. It is not synonymous with Any, a top type, gradual typing, or an unmodelled escape hatch. |
| **Gradual typing** | A design family concerning movement between more- and less-precise type information and associated guarantees. It is distinct from dynamic typing and is not yet a mandatory USDT property. |
| **Type precision** | An ordering or relation that compares the information carried by type descriptions. The exact relation must be defined if adopted. |
| **Consistency relation** | A relation that may describe compatibility between type descriptions. It is not definitional equality and must not be conflated with logical consistency. |
| **Runtime type descriptor** | The formal representation of runtime type identity/information. Its syntax and equality rules are Phase 04 obligations. |
| **Refinement evidence** | A formally justified witness or rule authorizing a more precise view of a dynamic value. A mere observation is not proof unless the semantics justify it. |
| **Definitional equality / conversion** | The equality judgment used by the type checker under specified computational rules. It is distinct from propositional equality. |
| **Propositional equality** | A proposition or type expressing equality within the logic; it is not automatically interchangeable with definitional equality. |
| **Type-level computation** | Computation permitted while forming or checking types. Its termination and normalization guarantees are part of the calculus obligations. |
| **Runtime computation** | Program execution, which may mutate state, raise exceptions, perform effects, or diverge. Runtime termination is not assumed. |
| **Heap / location / identity** | The model of allocated objects, references to them, and identity across aliases. The concrete formalization is a Phase 05 deliverable. |
| **Canonical forms** | A theorem describing the possible value forms of a closed well-typed term of a specified type. |
| **Progress** | A theorem that a well-typed closed term is a value, an explicitly permitted outcome, or can take a step. |
| **Divergence** | An infinite execution sequence. It is not a terminal branch or an exception case in the ordinary progress statement. |
| **Universe admissibility/consistency** | Properties of the universe formation and cumulativity rules. They do not by themselves prove consistency of the selected logical foundation. |
| **Logical consistency** | Absence of a derivation of contradiction in the explicitly selected logical foundation, under stated assumptions. |
| **Proof object** | A syntactic object checked by the USDT kernel as evidence of a proposition in USDT. The pilot's candidate certificate is not a USDT proof object. |
| **TCB** | Trusted Computing Base: the components and assumptions whose correctness is relied upon for the stated validation claim. |
| **Semantic correspondence** | A formal relation, such as simulation or refinement, connecting the Python reference semantics and the USDT model for the declared subset. |
| **Conformance test** | A finite test comparing a model or implementation with a reference implementation. It supports only the tested corpus and configuration. |
| **Pilot-supported** | Present only in the exact Phase 00 experimental subset. It is not a general PyProof product support or semantic-correspondence claim. |
| **Contracted behavior** | Behavior represented only under explicit environment or resource assumptions. The conditions and their enforcement status must be recorded. |
| **Unmodeled behavior** | Behavior for which the current model makes no correctness claim. It must not be silently accepted or treated as supported. |
| **Reference source snapshot** | A version/tag/commit and source archive checksum selected as the semantic implementation target. It does not by itself identify a reproducible executable build. |
| **Reference build profile** | The OS, architecture, ABI, compiler, configuration flags, linked libraries, GIL mode, and other settings needed to identify a particular executable. |
| **GIL-enabled execution** | A CPython build/configuration using the Global Interpreter Lock. It does not mean the language has no threads; the initial PyProof subset still excludes concurrent interleavings. |
| **Free-threaded execution** | A CPython build configured to run without the GIL. It is outside the initial semantic subset until separately modeled and verified. |

## Related documents

- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Phase 00 Pilot Report](phase-00-pilot-report.md)
- [Open Questions](open-questions.md)
- [Verification Protocol](verification-protocol.md)
