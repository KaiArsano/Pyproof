# Phase 00 disposable Python-to-certificate pilot

**Status:** Experimental, untrusted research prototype. It is not part of PyProof's product, Rust TCB, accepted USDT calculus, or proof library.

## Purpose

Exercise one narrow end-to-end path for an ordinary unannotated Python function:

1. Parse the Python source and reject constructs outside the declared subset.
2. Emit a candidate derivation certificate for the dynamic input, exact built-in integer guard, integer addition, and explicit `TypeError` branch.
3. Pass the original source and certificate to a separate checker that independently re-parses the source and validates the fixed rule sequence and source digest.
4. Run finite behavior tests for an integer, a string, and `bool` (a subclass of `int`, but rejected by `type(x) is int`).

The candidate derivation assumes the standard, unmodified builtins `type`, `int`, and `TypeError`; it does not model hostile module globals or a modified builtins namespace.

This is a feasibility spike, not a formalization of USDT. The certificate checker is deliberately a tiny structural checker, not the future Rust proof kernel. Passing these tests does not establish calculus soundness, CPython correspondence, arbitrary integer correctness, or universal program correctness.

## Supported source

Only the exact one-function shape in [`increment.py`](increment.py) is supported:

- synchronous `increment(x)` with no annotations, decorators, defaults, or extra parameters;
- `if type(x) is int`;
- true branch `return x + 1`;
- false branch `raise TypeError("increment expects an int")`.

Mutation, aliases, custom classes, overloaded operators, descriptors, reflection, native extensions, threads, free-threaded execution, generators, async execution, and general control flow are outside this pilot.

## Run

Use a supported Python interpreter with the standard library only:

~~~sh
python translator.py increment.py > certificate.json
python checker.py increment.py certificate.json
python -m unittest -v
~~~

Expected checker message:

`PILOT CERTIFICATE ACCEPTED (structural prototype only; not a USDT kernel proof)`

The tests deliberately include tampered-certificate and changed-source rejection cases. Runtime behavior tests are finite observations, not proof evidence.

## Trust and reuse restrictions

- All files in this directory are disposable experiment code.
- Do not import or copy this code into the Rust kernel or product package.
- Do not describe the candidate certificate as a USDT proof object.
- Do not count this pilot as Phase 00 or Phase 01 acceptance.
- Any reuse requires a new mathematical specification, architecture decision, security review, and independent verification appropriate to the claimed result.
