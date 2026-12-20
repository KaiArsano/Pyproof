# Phase 00 disposable Python-to-certificate pilot

**Status:** Experimental, untrusted research prototype. It is not part of PyProof's product, Rust TCB, accepted USDT calculus, or proof library.

## Purpose

Exercise one narrow end-to-end path for an ordinary unannotated Python function:

1. Parse the Python source and reject constructs outside the declared subset.
2. Emit a conditional candidate derivation certificate for the dynamic input, exact built-in integer guard, integer addition, and explicit TypeError branch.
3. Pass the original source and certificate to a separate checker that re-parses the source and validates the fixed rule sequence and source digest.
4. Run finite behavior tests for an integer, a string, and bool (a subclass of int, but rejected by type(x) is int).

The candidate derivation has explicit environment and resource preconditions:

- The names type, int, and TypeError must resolve through the function's global/builtins lookup to the standard built-in objects; none may be shadowed.
- The builtins namespace must remain unmodified.
- Integer addition must complete without resource exhaustion or external interruption.
- The execution model is sequential; concurrent mutation of globals or builtins is excluded.

The translator does not inspect the runtime module namespace or establish these preconditions. They are assumptions of the experiment, not facts proved by the candidate certificate. The TypeError effect annotation is valid only within this restricted model; it is not an exhaustive statement of all possible Python or process outcomes.

This is a feasibility spike, not a formalization of USDT. The separate certificate checker is deliberately a tiny structural checker, not the future Rust proof kernel or an independent mathematical verifier. Passing these tests does not establish calculus soundness, CPython correspondence, arbitrary integer correctness, or universal program correctness.

## Supported source

Only the exact one-function shape in [increment.py](increment.py) is supported:

- synchronous increment(x) with no annotations, decorators, defaults, or extra parameters;
- if type(x) is int;
- true branch return x + 1;
- false branch raise TypeError("increment expects an int").

Mutation, aliases, custom classes, overloaded operators, descriptors, reflection, native extensions, threads, free-threaded execution, generators, async execution, floating-point operations, and general control flow are outside this pilot.

## Run

Use a Python interpreter with the standard library only:

~~~sh
python translator.py increment.py > certificate.json
python checker.py increment.py certificate.json
python -m unittest -v
~~~

Expected checker message:

PILOT CERTIFICATE ACCEPTED (structural prototype only; not a USDT kernel proof)

The tests include positive behavior, the bool subclass boundary, rejection of unsupported source, rejection of tampered certificates, rejection of changed source, and an explicit demonstration that a shadowed global name violates the environment precondition. Runtime behavior tests are finite observations, not proof evidence.

## Trust and reuse restrictions

- All files in this directory are disposable experiment code.
- Do not import or copy this code into the Rust kernel or product package.
- Do not describe the candidate certificate as a USDT proof object.
- Do not count this pilot as Phase 00 or Phase 01 acceptance.
- Any reuse requires a new mathematical specification, architecture decision, security review, and independent verification appropriate to the claimed result.
