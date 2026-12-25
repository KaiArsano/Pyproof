# Phase 00 — Requirements, Mathematical Framing, and Python Scope

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-SCOPE-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Research date | 2026-12-25 |
| Scope | Stage I / Phase 00 only |
| Related plan | ../plans/mathematical-work-plan.md |
| Related acceptance criteria | ../plans/phase-acceptance-criteria.md |

## 1. Purpose and status

This document records the Phase 00 research constraints and provisional scope that must be available before USDT rules are treated as accepted. It does not define the complete calculus, select the final STT fragment, approve a universe hierarchy, prove metatheory, or claim Python correspondence.

The project objective remains one coherent calculus and one future trusted proof-validation kernel. STT, DTT, and dynamic typing are not separate systems to be joined by a shallow bridge. Dynamic typing is a first-class requirement. Gradual typing is a separate optional design question.

The status “In Review” is deliberate. The CPython 3.15.3 source release is pinned, and the exact PR merge tree was exercised on CPython 3.15.3 in GitHub Actions. The initial runtime profile is recorded below. The hosted interpreter was downloaded as a prebuilt binary distribution; this evidence does not assert that the binary was rebuilt from the pinned CPython source commit or that source-to-binary provenance was independently established.

## 2. Research requirements and boundaries

### 2.1 Single-calculus objective

USDT is intended to have one syntax, one coherent set of contexts and judgments, one conversion framework, and one proof-object validation boundary. Its intended capabilities are:

| Capability | Phase 00 requirement | Decisions deliberately deferred |
|---|---|---|
| Simple Type Theory (STT) | Preserve a meaningful non-dependent higher-order fragment, not merely first-order annotations. | Exact source calculus/HOL fragment, products, functions, propositions, Booleans, quantifiers, equality, extensionality, and classical principles. |
| Dependent Type Theory (DTT) | Permit types and propositions to depend on terms where the selected rules justify it. | Universe hierarchy, Π/Σ formation, identity types, inductive families, positivity, cumulativity, and impredicativity. |
| Dynamic typing | Treat runtime values and their runtime type information as explicit semantic objects; provide principled runtime inspection, checking, and evidence-producing refinement. | Exact syntax, descriptor identity, consistency/compatibility relation, casts, evidence lifetime, and failure rules. These are formal calculus obligations, not settled by this requirements document. |

Dynamic typing MUST NOT be defined merely as an unexamined top type or a catch-all Any that bypasses the common typing and evidence framework. A runtime observation becomes refinement evidence only if a later formal rule establishes why that observation is valid in the modeled environment.

### 2.2 Dynamic typing versus gradual typing

Dynamic typing concerns runtime values, runtime type information, and operations whose behavior depends on that information. Gradual typing concerns precision changes between more- and less-precise static descriptions and the guarantees expected when precision changes.

They are not synonyms. A calculus may require first-class dynamic values without adopting gradual typing or gradual guarantees. Therefore:

- First-class dynamic typing remains mandatory under REQ-PYP-001 and REQ-PYP-004.
- Gradual typing is **not a mandatory base-calculus requirement** in the current research recommendation.
- The proposed disposition is to keep gradual typing available only as a possible, separately justified extension after the core calculus and its universe/conversion boundaries are specified.
- No precision order, gradual consistency relation, gradual cast, or static/dynamic gradual guarantee is part of the current base-calculus requirements.
- No gradual guarantee may be asserted until its exact semantics and theorem have been accepted and proved.

**Decision proposal:** [ADR-PYP-002 — Gradual Typing Policy](../decisions/ADR-PYP-002-graduality-policy.md) recommends an optional extension rather than a mandatory core feature or a permanent prohibition. Its document status is In Review and its decision disposition is Pending. This recommendation is not an approved mathematical rule. OPEN-PYP-001 remains open until the Project Maintainer records an Accepted or Rejected disposition. The literature and trade-off analysis are recorded in [the Phase 00 prior-art review](phase-00-prior-art-review.md).

## 3. Python reference target

### 3.1 Release snapshot

The proposed reference target is:

| Layer | Frozen reference |
|---|---|
| Language specification | Python Language Reference 3.15.3 documentation: https://docs.python.org/3.15/reference/ |
| Implementation | CPython 3.15.3 |
| Release date | 2026-12-08 |
| CPython annotated tag | v3.15.3 |
| Annotated tag object | fc794b278040b2d6dc305aa53c4e02c6981017f0 |
| Commit peeled from tag | 3c3c05ec04b647b404a16fc93ec6ab8bd2e1e2d3 |
| Official XZ source archive | https://www.python.org/ftp/python/3.15.3/Python-3.15.3.tar.xz |
| Official XZ archive SHA-256 | 56662f9aa410e0477977b21dcda5f81884e5e0083c915e7259d2f4ccde4fb1a8 |

The official release page records 8 December 2026 as the release date and publishes the source archive checksum. The CPython Git tag API identifies the annotated tag and peeled commit above. The GitHub tag metadata reports the tag as unsigned; the source archive checksum is therefore recorded as an additional integrity pin, not as a claim that the Git tag has a verified signature.

Primary release records:
- Python 3.15.3 release page: https://www.python.org/downloads/release/python-3153/
- Python documentation by version: https://www.python.org/doc/versions/
- CPython tag: https://github.com/python/cpython/tree/v3.15.3
- CPython peeled commit: https://github.com/python/cpython/commit/3c3c05ec04b647b404a16fc93ec6ab8bd2e1e2d3

### 3.2 Build profile and reproduction status

The source release snapshot is pinned. The current PR #7 reference execution profile was captured by [CPython 3.15.3 pilot workflow run #18](https://github.com/KaiArsano/Pyproof/actions/runs/51729521831), which checked out the PR merge commit 65bdb2f2f7299ef30a42f9c9f4a28bbadc49977f and installed the hosted CPython distribution using the immutable actions/setup-python v7.1.0 action pin. The recorded run profile is:

| Field | Captured value |
|---|---|
| PR merge commit checked out | 65bdb2f2f7299ef30a42f9c9f4a28bbadc49977f |
| Workflow run / job | PR #7 run 18 (51729521831) / 159915035257 |
| CPython | 3.15.3 (main, Dec 9 2026, 00:30:24) [GCC 13.3.0] |
| Distribution asset | actions/python-versions release asset 3.15.3-48195386273, python-3.15.3-linux-24.04-x64.tar.gz |
| Runner image | ubuntu-24.04, Ubuntu 24.04.5 LTS, image 20261129.29.1 |
| Architecture / ABI | x86_64 / SOABI cpython-315-x86_64-linux-gnu / MULTIARCH x86_64-linux-gnu |
| System library | glibc 2.39 |
| Compiler | GCC 13.3.0 |
| Configure arguments | --enable-shared --enable-optimizations --enable-loadable-sqlite-extensions; hostedtoolcache prefix and RPATH |
| Build flags | CFLAGS: -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall |
| Link flags | -Wl,--rpath=/opt/hostedtoolcache/Python/3.15.3/x64/lib |
| GIL / debug / pymalloc | Py_GIL_DISABLED=0 (GIL enabled); Py_DEBUG=0; WITH_PYMALLOC=1 |
| Platform string | Linux-7.0.0-1020-azure-x86_64-with-glibc2.39 |

The PR #7 run confirms the declared CPython/sysconfig profile on the current review branch. The runner image and platform string identify the hosted execution environment for this run; they do not create a fixed reproducible machine identity. The hosted interpreter is a prebuilt distribution downloaded by setup-python, not a source build performed by PyProof. The run does not independently prove that this binary was compiled from the pinned CPython Git commit.

This is a recorded hosted-binary execution profile, not a source build performed by PyProof. The setup-python action and exact hosted artifact version identify what CI installed, but the run does not independently prove that this binary was compiled from the pinned CPython Git commit. A later source-build/provenance check is required before making a stronger source-to-binary reproducibility claim.

For any broader CPython-specific correspondence claim or source-build provenance claim, later work must additionally record and review all configuration dimensions relevant to that claim, including:

For any broader CPython-specific correspondence claim or source-build provenance claim, later work must additionally record and review all configuration dimensions relevant to that claim, including:

- operating system and exact version, architecture, ABI, endianness, and C library;
- compiler name/version and relevant compiler/linker flags;
- configure arguments, generated configuration headers, and build mode;
- whether PGO, LTO, JIT, tail-call interpreter, or other optional build features are enabled;
- GIL-enabled versus free-threaded build and the exact runtime flags;
- linked library versions and relevant environment configuration;
- the interpreter's build/configuration report and checksums of the resulting artifacts.

For the initial sequential feasibility profile, the intended execution mode is a GIL-enabled CPython build. This is a scope choice, not a claim that GIL-enabled Python has no concurrency. Thread scheduling and interleavings remain outside the initial modeled subset. Free-threaded execution is unmodeled.

Patch-update policy:
1. The pinned 3.15.3 snapshot is immutable for a given Phase 00 evidence record.
2. A later 3.15.x patch release does not silently replace the baseline.
3. A proposed patch update must record the old and new source revisions, release notes, changed semantic areas, rebuilt configuration, and re-run conformance evidence.
4. A security-critical update may justify expedited review, but it still creates a new labeled evidence baseline; old evidence is not silently transferred.

OPEN-PYP-006 is closed for the declared Phase 00 hosted CPython 3.15.3 pilot profile: version, runner image, architecture/ABI, compiler/configuration fields, GIL mode, and exact run are recorded. The source-to-binary provenance caveat remains an explicit risk; no stronger reproducible-source-build claim is made. Broader platform and build variants remain outside this profile.

## 4. Initial feasibility subset

The first feasibility slice is intentionally narrow:

~~~
def increment(x):
    if type(x) is int:
        return x + 1
    else:
        raise TypeError("increment expects an int")
~~~

The pilot accepts only this exact abstract-syntax-tree shape: one synchronous function named increment, one positional parameter named x, one if statement with the exact guard type(x) is int, one return x + 1 in the true branch, and one explicit TypeError raise with the fixed message in the false branch. It is not a general Python frontend.

The intended modeled outcomes are:
- If the guard evaluates true under the stated environment assumptions, the exact built-in integer value is incremented using built-in integer addition.
- If the guard evaluates false, the function raises the modeled TypeError.
- bool is a subclass of int in Python, but the exact identity test type(x) is int rejects Boolean values. The pilot has a finite test for this case.

### 4.1 Pilot environment assumptions

The candidate derivation is valid only under explicit environmental assumptions:

1. In the function's global/builtins name lookup, type, int, and TypeError resolve to the standard built-in objects.
2. The relevant builtins namespace is not modified.
3. Integer addition completes without resource exhaustion; asynchronous external interruption and process-level failure are outside the pilot outcome model.
4. The source is evaluated in the ordinary sequential execution model; no concurrent mutation of the function's globals or builtins is modeled.

The prototype does not establish that these conditions hold for an arbitrary module. They are preconditions of the experiment, not properties proved by the translator.

The certificate's abbreviated effect annotation TypeError is only an annotation for this restricted model under those assumptions. It is not a complete enumeration of every exception or process outcome that an actual Python execution could encounter.

## 5. Initial Python coverage matrix

“Pilot-supported” means only that the exact narrow experiment contains the construct. It does not mean the feature is generally supported by PyProof or that semantic correspondence has been proved.

| Feature or behavior | Phase 00 classification | Scope and reason |
|---|---|---|
| One plain synchronous function definition | Pilot-supported | Exact increment(x) AST shape only. |
| One positional local parameter | Pilot-supported | Parameter x; no defaults, annotations, decorators, variadic parameters, keyword-only parameters, or type parameters. |
| Integer literal 1 | Pilot-supported | Only the literal used in the fixed return expression. |
| Exact built-in integer test | Pilot-supported | Only type(x) is int; isinstance is deliberately not accepted. |
| Built-in integer addition | Contracted | Exact built-in int values only; no overloaded operation. Requires sufficient resources and the ordinary builtins environment. |
| Conditional branching and return | Pilot-supported | One if, one return branch, one raise branch. |
| Explicit TypeError outcome | Pilot-supported | Only the fixed false-branch raise and modeled outcome. |
| Name lookup and builtins | Contracted | Names type, int, and TypeError must resolve to unmodified builtins; shadowing and mutation are excluded. |
| Booleans | Pilot-tested negative case | True is rejected by the exact type guard; this is one finite regression test. |
| Arbitrary integer values and resource limits | Contracted / incomplete | Python integers are not restricted to machine-word arithmetic; the pilot does not model memory exhaustion or prove arbitrary-size behavior. |
| Local rebinding beyond parameter use | Unmodeled | No general assignment or rebinding rules. |
| Mutable objects and mutation | Unmodeled | No heap semantics or object mutation. |
| Aliasing and object lifetime | Unmodeled | No alias or lifetime model. |
| Classes, inheritance, descriptors, attribute lookup | Unmodeled | The pilot has no object-model semantics. |
| Custom operator dispatch / special methods | Unmodeled | Exact built-in int guard excludes user-defined operand types in the intended environment. |
| Reflection, eval, exec, dynamic code generation | Unmodeled | No reflective semantics or translation. |
| Exceptions other than the explicit TypeError | Unmodeled | No general exception semantics; resource and external interruption outcomes are excluded by contract. |
| Floating-point values and operations | Unmodeled | Not part of the initial feasibility slice; exact CPython float semantics remain future work. |
| Native extensions, FFI, C API contracts | Unmodeled | No native boundary is represented. |
| Iterators, generators, coroutines, async/await | Unmodeled | No suspension or scheduling semantics. |
| OS threads and concurrent interleavings | Unmodeled | The experiment is sequential and has no concurrency model. |
| GIL-enabled threaded programs | Unmodeled | A GIL-enabled build does not justify a no-concurrency claim. |
| Free-threaded CPython | Unmodeled | Requires a distinct memory/interleaving model and separate evidence. |
| File, network, process, clock, and other external effects | Unmodeled | No I/O or environmental contracts are modeled. |

The matrix is a statement of Phase 00 scope and exclusions. It is not an implemented feature matrix for a released product.

## 6. Mathematical design constraints

### 6.1 Gradual dependent types, normalization, and universes

The Gradualizing the Calculus of Inductive Constructions (GCIC) paper proves a no-go result for a particular gradualization of CIC: its “fire triangle” concerns graduality, normalization, and closure of universes under dependent products. The result is a trade-off among those three properties in the studied setting; it is not a theorem that every dynamic type system must sacrifice normalization, nor does it by itself settle USDT's decidability. GCIC presents parameterized compromises that relax one edge of that triangle.

GRIP demonstrates a different design point: for a carefully defined class of terms it combines graduality with normalization and conservativity with respect to CIC, using internal precision and a controlled treatment of unknown terms and universe levels. GDTL instead separates approximate-but-total compile-time normalization from exact runtime execution, which may fail or diverge. The dependent blame calculus λdB further shows that dynamic values, dependent functions, arbitrary-type predicate refinements, and blame safety can coexist in one specific calculus; it does not establish a direct transfer to USDT or Python.

Consequences for PyProof:

- Do not require gradual guarantees, normalization, and dependent-product universe closure simultaneously without identifying the exact language fragment and proving the relevant theorem.
- Keep first-class dynamic values and runtime type evidence in the mandatory core requirements.
- Treat gradual typing as a possible extension, not a synonym for dynamic typing or an assumed base requirement; see the pending [ADR-PYP-002](../decisions/ADR-PYP-002-graduality-policy.md).
- State separately the guarantees for type-level normalization, type-checking decidability, and runtime execution/failure/divergence.
- Do not infer that a result proved for CIC, GRIP, GDTL, or λdB transfers automatically to USDT.

OPEN-PYP-001 remains open pending maintainer disposition of ADR-PYP-002.

### 6.2 STT/HOL source fragment

The following choices must be made before the Phase 03 embedding is specified: the exact source type and term grammar; Boolean versus proposition interpretation; quantifier and connective vocabulary; equality; function and propositional extensionality; classical principles; and the preservation and conservativity target. Work on these items may compare candidate logics but must not silently define the accepted embedding.

### 6.3 Universe policy

The following must be specified before Phase 02 acceptance: universe levels and hierarchy; universe formation; Π/Σ closure; cumulativity; impredicativity; inductive family closure; positivity/admissibility; and exact consistency/admissibility claims. Universe consistency and logical consistency are distinct obligations in the proof register.

### 6.4 Computation and state boundaries

The Phase 00 feasibility subset does not settle the later heap, identity, aliasing, mutation, effects, or exception semantics. State-sensitive validity of refinement evidence belongs to Phases 05 and 07. The project must not prove a mutation-safe refinement rule using a state-free model and then apply it to mutable Python objects.

## 7. Requirements and evidence traceability

| Requirement / question | Phase 00 artifact | Later obligation or gate |
|---|---|---|
| REQ-PYP-001 — one unified calculus | Sections 2 and 6; prior-art review | Phases 01–07; USDT-M001 through USDT-M024 as applicable |
| REQ-PYP-004 — explicit dynamic semantics | Sections 2 and 4 | Phase 04; USDT-M007 and USDT-M008, followed by integrated soundness obligations |
| REQ-PYP-005 — Python semantic coverage | Sections 3–5 | Phase 08; PYSEM-M001 through PYSEM-M003 |
| REQ-PYP-008 — tests do not establish universal proof | Pilot report and verification-protocol classification | All later theorem and implementation claims |
| REQ-PYP-009 — assumptions and external operations visible | Sections 4.1 and 5 | Phases 05, 08, 09, 10 |
| OPEN-PYP-001 — graduality | Section 6.1 and prior-art review | Phase 00 decision; refine by Phase 04 |
| OPEN-PYP-002 — STT/HOL source | Section 6.2 | Before Phase 03 acceptance |
| OPEN-PYP-003 — universe hierarchy | Section 6.3 | Before Phase 02 acceptance |
| OPEN-PYP-006 — Python baseline | Section 3 | Phase 00 exit after build profile is recorded |
| OPEN-PYP-007 — concurrency | Section 5 | Feature-specific model before any Phase 08 concurrency claim |
| OPEN-PYP-008 — floating-point target | Section 5 | Exact float model before claims using floats |
| OPEN-PYP-009 — feasibility pilot | Pilot report | Phase 00 / Phase 01 research gate |

## 8. Phase 00 decisions and unresolved work

Recorded outcomes:
- The project requires one unified calculus with STT, DTT, and first-class dynamic typing.
- Gradual typing is distinct and is not presumed mandatory.
- The reference language/runtime release snapshot is pinned to Python Language Reference 3.15.3 and CPython 3.15.3.
- The first pilot scope is exactly the bounded integer-increment example above.
- The feature coverage and exclusions are explicit.
- The pilot is disposable and does not define the product kernel or prove USDT.

Still unresolved:
- Approved decision on gradual typing.
- Exact STT/HOL fragment and logical policy.
- Universe hierarchy and admissibility policy.
- A source-build/provenance check tying the hosted CPython distribution to the pinned upstream source revision, if a stronger source-to-binary reproducibility claim is required.
- Long-term Python concurrency, native-extension, reflection, async, and floating-point scope.
- Optional non-gating assurance follow-up: invite an eligible external independent reviewer to assess the Phase 00 evidence if additional assurance is desired. This is not an exit condition in the current Phase 00 criteria draft; see the Phase 00 report. The authoring-agent consistency pass is not independent verification.

## 9. Related documents

- [Mathematical Work Plan](../plans/mathematical-work-plan.md)
- [Phase Acceptance Criteria](../plans/phase-acceptance-criteria.md)
- [Phase 00 TODO](../plans/phase-00-todo.md)
- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Phase 00 Pilot Report](phase-00-pilot-report.md)
- [Phase 00 Completion Report](phase-00-report.md)
- [Glossary](glossary.md)
- [Open Questions](open-questions.md)
- [Risk Register](risk-register.md)
- [Proof Register](proof-register.md)
