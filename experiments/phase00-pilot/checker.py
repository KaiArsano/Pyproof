#!/usr/bin/env python3
"""Separate, untrusted structural checker for the Phase 00 pilot certificate."""
from __future__ import annotations

import argparse
import ast
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

FORMAT = "pyproof-phase00-certificate-v1"
ASSUMPTIONS = [
    "x : Dyn",
    "the names type, int, and TypeError resolve through function-global/builtins lookup to the standard builtins; none is shadowed",
    "the builtins namespace is unmodified, and integer addition completes without resource exhaustion or external interruption",
]
EXPECTED_STEPS = [
    {
        "rule": "DYN-EXACT-INT-TEST",
        "premises": ["type(x) is int"],
        "conclusion": "x : Int [true branch]",
    },
    {"rule": "INT-LITERAL", "premises": [], "conclusion": "1 : Int"},
    {
        "rule": "INT-ADD",
        "premises": ["x : Int [true branch]", "1 : Int"],
        "conclusion": "x + 1 : Int",
    },
    {
        "rule": "DYN-FAILURE",
        "premises": ["type(x) is not int [false branch]"],
        "conclusion": "raises TypeError",
    },
]


class CertificateError(ValueError):
    """Raised when the candidate certificate is not valid for this pilot."""


def _is_name(node: ast.AST, identifier: str) -> bool:
    return isinstance(node, ast.Name) and node.id == identifier


def _source_has_expected_shape(source: str) -> bool:
    """Re-check the exact source shape separately; do not trust translator output."""
    try:
        module = ast.parse(source)
    except SyntaxError:
        return False
    if len(module.body) != 1 or not isinstance(module.body[0], ast.FunctionDef):
        return False
    fn = module.body[0]
    args = fn.args
    if not (
        fn.name == "increment"
        and not args.posonlyargs
        and len(args.args) == 1
        and args.args[0].arg == "x"
        and args.vararg is None
        and not args.kwonlyargs
        and args.kwarg is None
        and not args.defaults
        and not args.kw_defaults
        and not fn.decorator_list
        and fn.returns is None
        and not getattr(fn, "type_params", [])
        and len(fn.body) == 1
        and isinstance(fn.body[0], ast.If)
    ):
        return False
    branch = fn.body[0]
    guard = branch.test
    if not (
        isinstance(guard, ast.Compare)
        and isinstance(guard.left, ast.Call)
        and _is_name(guard.left.func, "type")
        and len(guard.left.args) == 1
        and _is_name(guard.left.args[0], "x")
        and not guard.left.keywords
        and len(guard.ops) == 1
        and isinstance(guard.ops[0], ast.Is)
        and len(guard.comparators) == 1
        and _is_name(guard.comparators[0], "int")
        and len(branch.body) == 1
        and len(branch.orelse) == 1
    ):
        return False
    ret = branch.body[0]
    if not (
        isinstance(ret, ast.Return)
        and isinstance(ret.value, ast.BinOp)
        and _is_name(ret.value.left, "x")
        and isinstance(ret.value.op, ast.Add)
        and isinstance(ret.value.right, ast.Constant)
        and type(ret.value.right.value) is int
        and ret.value.right.value == 1
    ):
        return False
    failure = branch.orelse[0]
    return (
        isinstance(failure, ast.Raise)
        and isinstance(failure.exc, ast.Call)
        and _is_name(failure.exc.func, "TypeError")
        and len(failure.exc.args) == 1
        and isinstance(failure.exc.args[0], ast.Constant)
        and type(failure.exc.args[0].value) is str
        and failure.exc.args[0].value == "increment expects an int"
        and not failure.exc.keywords
    )


def check(source: str, certificate: dict[str, Any]) -> None:
    if not _source_has_expected_shape(source):
        raise CertificateError("source is not the exact pilot function")
    expected = {
        "format": FORMAT,
        "source_sha256": hashlib.sha256(source.encode("utf-8")).hexdigest(),
        "function": "increment",
        "assumptions": ASSUMPTIONS,
        "conclusion": "increment : Dyn -> Int ! TypeError (under the stated environment and resource assumptions)",
        "steps": EXPECTED_STEPS,
        "scope_note": "conditional candidate derivation for the Phase 00 pilot subset only; not a USDT proof object",
    }
    if certificate != expected:
        raise CertificateError("certificate fields, source digest, or rule sequence do not match")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("certificate", type=Path)
    args = parser.parse_args()
    try:
        source = args.source.read_text(encoding="utf-8")
        certificate = json.loads(args.certificate.read_text(encoding="utf-8"))
        if not isinstance(certificate, dict):
            raise CertificateError("certificate root must be an object")
        check(source, certificate)
    except (OSError, json.JSONDecodeError, CertificateError) as exc:
        print(f"REJECTED: {exc}", file=sys.stderr)
        return 1
    print("PILOT CERTIFICATE ACCEPTED (structural prototype only; not a USDT kernel proof)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
