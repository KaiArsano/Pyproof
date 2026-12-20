# Phase 00 — Disposable Pilot Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-PILOT-001 |
| Version | 0.1.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-20 |
| Pilot | MILESTONE-PYP-001 |
| Source | experiments/phase00-pilot |

## 1. Purpose and verdict

The pilot is a disposable feasibility spike for one ordinary Python function. It exercises parsing, syntactic subset rejection, a candidate derivation record, a separate structural checker, and finite runtime behavior tests.

**Pilot result: Partial pass for the narrow experiment on the locally available interpreter.** The candidate certificate was emitted and accepted, and all eight tests passed on CPython 3.13.5. The test environment did not contain CPython 3.15.3, and direct GitHub cloning was unavailable because the environment could not resolve github.com. The checked files were manually reconstructed in a temporary local directory from repository content retrieved through the GitHub connector. Therefore this is not a clean-checkout reproduction of the branch's exact bytes and not a CPython 3.15.3 reference run.

The pilot does not complete the CPython-specific milestone exit evidence. OPEN-PYP-006 and OPEN-PYP-009 remain In Progress.

## 2. Scope exercised

The source is exactly:

~~~
def increment(x):
    if type(x) is int:
        return x + 1
    else:
        raise TypeError("increment expects an int")
~~~

The source validator accepts only one synchronous function named increment, one positional parameter named x, one exact type(x) is int guard, one x + 1 return, and one fixed TypeError raise. It rejects a nearby alternative using isinstance(x, int).

The candidate derivation records:
- a dynamic input x;
- the exact built-in integer branch;
- the integer literal 1;
- built-in integer addition;
- the explicit false-branch TypeError.

The certificate contains a SHA-256 digest of the source. The separate checker reparses the source, checks the exact expected AST form, recomputes the digest, and compares the entire candidate certificate with its fixed expected structure.

## 3. Explicit assumptions

The certificate is conditional on the following environment/resource assumptions:

1. The names type, int, and TypeError resolve through the function's global/builtins lookup to their standard built-in objects; none is shadowed.
2. The builtins namespace is unmodified.
3. Integer addition completes without resource exhaustion.
4. No asynchronous external interruption or process-level failure is included in the modeled outcomes.
5. Execution is sequential; concurrent mutation of the function's globals or builtins is not modeled.

The translator does not inspect the module's live global namespace and does not enforce these assumptions. The new shadowing test demonstrates why this matters: replacing the function-global name type with a function that always returns false causes an integer input to take the error branch.

The certificate's TypeError effect annotation applies only within the stated model. It is not an exhaustive account of all possible Python exceptions or operating-system/process outcomes.

## 4. Reproduction record

### 4.1 Environment and method

- Local interpreter: CPython 3.13.5.
- Working directory: temporary directory under /tmp/pyproof-phase00/experiments/phase00-pilot.
- Source acquisition: file contents retrieved through the repository connector and manually reassembled into the temporary directory.
- Git clone: attempted from the branch, but failed because this execution environment could not resolve github.com.
- Reference interpreter: CPython 3.15.3 was not available in this local environment.
- Clean-checkout reproduction of the exact branch tree: not performed.

The local reassembly is adequate to exercise the candidate behavior and test logic, but it is not a substitute for running the exact committed files from a clean checkout. The PR's CI and a CPython 3.15.3 execution remain required closure evidence.

### 4.2 Commands

~~~sh
python3 --version
python3 translator.py increment.py > certificate.json
python3 checker.py increment.py certificate.json
python3 -m unittest -v
~~~

### 4.3 Results

Interpreter:

~~~text
Python 3.13.5
~~~

Certificate checker:

~~~text
PILOT CERTIFICATE ACCEPTED (structural prototype only; not a USDT kernel proof)
~~~

Test suite:

~~~text
Ran 8 tests in 0.002s

OK
~~~

All eight tests passed:

| Test | Result | Evidence boundary |
|---|---|---|
| Exact candidate certificate accepted | Pass | The checker accepted the fixed structural record for this source. |
| Tampered rule rejected | Pass | Structural tampering was detected. |
| Changed source rejected | Pass | The digest/source-shape mismatch was detected. |
| Unsupported isinstance form rejected | Pass | The narrow source-shape gate worked. |
| Integer 41 returns 42 | Pass | One finite runtime observation. |
| String input raises the specified TypeError | Pass | One finite runtime observation. |
| bool is rejected | Pass | Confirms exact type guard rejects a bool value in this test. |
| Shadowed global type name violates the precondition | Pass | Demonstrates that environment assumptions are not enforced by syntax validation. |

## 5. Technical assessment

### 5.1 What the pilot supports

The experiment demonstrates that a deliberately small syntax fragment can be recognized, translated into a candidate structured record, and checked by a second program that independently reparses the source rather than trusting the translator's AST result.

It also demonstrates a narrow execution behavior under the locally tested interpreter and environment.

### 5.2 What it does not support

The experiment does not establish:
- a formal syntax or typing judgment for USDT;
- soundness, normalization, consistency, decidability, or any other metatheorem;
- correctness of a proof object or the future Rust kernel;
- semantic correspondence between the model and CPython 3.15.3;
- arbitrary-precision integer correctness or resource-failure behavior;
- correctness under modified globals/builtins, custom classes, custom operators, mutation, aliasing, reflection, native extensions, generators, async, threads, or free-threaded execution;
- any universal statement about all Python programs or all executions.

The checker is structural: it validates a fixed source form, digest, assumptions list, and sequence of strings. It does not interpret or derive a general typing judgment. It is not an independent mathematical verifier and must not be presented as one.

### 5.3 Pilot-to-product boundary

All pilot files remain disposable research code. They must not be copied into the Rust TCB, treated as the USDT kernel, or used as the trusted mathematical library. Any later reuse requires new formal rules, a reviewed interface, security analysis, and independent verification appropriate to the claim.

## 6. Required closure work

1. Run the exact committed source on CPython 3.15.3 from a clean checkout.
2. Record the full interpreter build profile: operating system, architecture, ABI, compiler, configure arguments, build features, GIL mode, linked libraries, and build/configuration output.
3. Re-run the translator, checker, and all tests in that exact profile.
4. Record CPython comparison evidence for each claimed pilot outcome.
5. Keep the environmental assumptions visible and ensure later formal semantics either enforce them, model them, or state them as explicit contracts.
6. Obtain eligible independent review of the pilot claim and its boundary. The author or agent that produced the pilot cannot independently verify it.

## 7. Related documents

- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Initial Milestones](../plans/milestones.md)
- [Open Questions](open-questions.md)
- [Risk Register](risk-register.md)
- [Verification Protocol](verification-protocol.md)
