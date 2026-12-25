# Phase 00 — Disposable Pilot Report

| Field | Value |
|---|---|
| Document ID | REG-PYP-PHASE00-PILOT-001 |
| Version | 0.2.0 |
| Status | In Review |
| Owner | Project Maintainer |
| Report date | 2026-12-20 |
| Pilot | MILESTONE-PYP-001 |
| Source | experiments/phase00-pilot |

## 1. Purpose and verdict

The pilot is a disposable feasibility spike for one ordinary Python function. It exercises parsing, syntactic subset rejection, a candidate derivation record, a separate structural checker, and finite runtime behavior tests.

**Pilot result: Pass for the declared narrow experiment on the CPython 3.15.3 hosted reference profile.** The current PR #7 GitHub Actions run [#18](https://github.com/KaiArsano/Pyproof/actions/runs/51729521831) checked out merge commit 65bdb2f2f7299ef30a42f9c9f4a28bbadc49977f, installed CPython 3.15.3, recorded the runtime/build profile, generated and accepted the candidate certificate, and passed all eight tests. A separate local reproduction on manually reconstructed source files also passed all eight tests on CPython 3.13.5. The 3.13.5 run is supplemental only; the target-version result is the PR #7 CPython 3.15.3 CI run.

The CPython 3.15.3 run closes the Phase 00 pilot execution obligation (OPEN-PYP-009). The full runtime profile is recorded in Phase 00 Requirements and Scope. The hosted interpreter was installed as a prebuilt actions/python-versions artifact; CI did not compile it from the pinned upstream CPython source commit, so this report does not claim independent source-to-binary provenance or a reproducible source build.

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
- Reference interpreter in local tool environment: CPython 3.15.3 was not available.
- Exact PR merge tree: reproduced by GitHub Actions on a clean checkout of merge commit d05094beaedd33ec66725bf35e0801e07b2e9dd3.
- Current PR #7 target CI run: [workflow run #18](https://github.com/KaiArsano/Pyproof/actions/runs/51729521831), job 159915035257; the run checked out merge commit 65bdb2f2f7299ef30a42f9c9f4a28bbadc49977f and passed all eight tests.
- The current PR #7 run is the target-version evidence for this reviewed branch; it is not a source-build reproducibility or Python semantic-correspondence proof.

The local 3.13.5 reconstruction remains secondary evidence. The CI run is the exact-PR-tree CPython 3.15.3 result.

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

The same eight tests also passed in the CPython 3.15.3 GitHub Actions job. The target-version job recorded the interpreter/build profile and completed certificate generation/check before running the tests.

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

### 4.4 CPython 3.15.3 CI build profile

The successful Actions job recorded:

- CPython 3.15.3, version string 3.15.3 (main, Dec 9 2026, 00:30:24) [GCC 13.3.0];
- Ubuntu 24.04.5 LTS, runner image ubuntu-24.04 version 20261129.29.1;
- x86_64 / X64, glibc 2.39; the first hosted runner reported an Azure kernel string (7.0.0-1020-azure), while the final rerun reported an AWS kernel string (7.0.0-1018-aws);
- GCC 13.3.0, SOABI=cpython-315-x86_64-linux-gnu, MULTIARCH=x86_64-linux-gnu;
- CONFIG_ARGS: shared build, optimizations, and loadable SQLite extensions; hosted prefix/RPATH;
- CFLAGS: -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall;
- LDFLAGS: hosted-toolcache RPATH;
- Py_GIL_DISABLED=0, Py_DEBUG=0, WITH_PYMALLOC=1.

The workflow used the immutable actions/setup-python v7.1.0 commit pin and downloaded the hosted artifact python-3.15.3-linux-24.04-x64.tar.gz from the actions/python-versions release 3.15.3-48195386273. Both runs recorded the same Python version string, ABI, GCC, glibc version, CFLAGS, configure arguments, GIL/debug/pymalloc settings. The host kernel/provider string varied, demonstrating that the ubuntu-24.04 hosted runner is not an immutable VM image. The source commit and archive checksum for upstream CPython 3.15.3 are separately pinned in the scope dossier. These runs did not prove that the hosted binary is built from that exact source commit.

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

## 6. Remaining follow-up work

1. Independently assess the provenance of the hosted CPython distribution relative to the pinned upstream source release before making a source-to-binary reproducibility claim.
2. Extend CPython comparison evidence beyond the finite pilot examples before making broader feature-level semantic correspondence claims.
3. Keep the environmental assumptions visible and ensure later formal semantics either enforce them, model them, or state them as explicit contracts.
4. Optional non-gating assurance follow-up: an eligible external reviewer may independently assess the pilot claim and its boundary for additional assurance. This is not a Phase 00 exit condition in the current criteria draft. The author or agent that produced the pilot cannot independently verify it.

## 7. Related documents

- [Phase 00 Requirements and Scope](phase-00-requirements-and-scope.md)
- [Phase 00 Prior-Art Review](phase-00-prior-art-review.md)
- [Initial Milestones](../plans/milestones.md)
- [Open Questions](open-questions.md)
- [Risk Register](risk-register.md)
- [Verification Protocol](verification-protocol.md)
