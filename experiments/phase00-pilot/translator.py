#!/usr/bin/env python3
"""Untrusted Phase 00 translator for one deliberately tiny Python subset."""
from __future__ import annotations

import argparse
import ast
import hashlib
import json
from pathlib import Path
from typing import Any

FORMAT = "pyproof-phase00-certificate-v1"
ASSUMPTIONS = [
    "x : Dyn",
    "the names type, int, and TypeError resolve through function-global/builtins lookup to the standard builtins; none is shadowed",
    "the builtins namespace is unmodified, and integer addition completes without resource exhaustion or external interruption",
]


class UnsupportedSubset(ValueError):
    """Raised when source is outside the pilot's single-function subset."""


def _is_name(node: ast.AST, identifier: str) -> bool:
    return isinstance(node, ast.Name) and node.id == identifier


def _is_exact_int_guard(node: ast.AST) -> bool:
    return (
        isinstance(node, ast.Compare)
        and isinstance(node.left, ast.Call)
        and _is_name(node.left.func, "type")
        and len(node.left.args) == 1
        and _is_name(node.left.args[0], "x")
        and not node.left.keywords
        and len(node.ops) == 1
        and isinstance(node.ops[0], ast.Is)
        and len(node.comparators) == 1
        and _is_name(node.comparators[0], "int")
    )


def validate_subset(source: str) -> None:
    try:
        module = ast.parse(source)
    except SyntaxError as exc:
        raise UnsupportedSubset(f"Python syntax error: {exc}") from exc

    if len(module.body) != 1 or not isinstance(module.body[0], ast.FunctionDef):
        raise UnsupportedSubset("expected exactly one synchronous function definition")
    function = module.body[0]
    args = function.args
    if (
        function.name != "increment"
        or len(args.posonlyargs) != 0
        or len(args.args) != 1
        or args.args[0].arg != "x"
        or args.vararg is not None
        or args.kwonlyargs
        or args.kwarg is not None
        or args.defaults
        or args.kw_defaults
        or function.decorator_list
        or function.returns is not None
        or getattr(function, "type_params", [])
        or len(function.body) != 1
        or not isinstance(function.body[0], ast.If)
    ):
        raise UnsupportedSubset("function signature or body is outside the pilot subset")

    branch = function.body[0]
    if not _is_exact_int_guard(branch.test) or len(branch.body) != 1 or len(branch.orelse) != 1:
        raise UnsupportedSubset("expected exact 'type(x) is int' guard with one branch per path")
    result = branch.body[0]
    if not (
        isinstance(result, ast.Return)
        and isinstance(result.value, ast.BinOp)
        and _is_name(result.value.left, "x")
        and isinstance(result.value.op, ast.Add)
        and isinstance(result.value.right, ast.Constant)
        and type(result.value.right.value) is int
        and result.value.right.value == 1
    ):
        raise UnsupportedSubset("true branch must return x + 1")

    failure = branch.orelse[0]
    if not (
        isinstance(failure, ast.Raise)
        and isinstance(failure.exc, ast.Call)
        and _is_name(failure.exc.func, "TypeError")
        and len(failure.exc.args) == 1
        and isinstance(failure.exc.args[0], ast.Constant)
        and type(failure.exc.args[0].value) is str
        and failure.exc.args[0].value == "increment expects an int"
        and not failure.exc.keywords
    ):
        raise UnsupportedSubset("false branch must raise the pilot's explicit TypeError")


def translate(source: str) -> dict[str, Any]:
    """Emit a conditional candidate derivation record, not a formal proof."""
    validate_subset(source)
    digest = hashlib.sha256(source.encode("utf-8")).hexdigest()
    return {
        "format": FORMAT,
        "source_sha256": digest,
        "function": "increment",
        "assumptions": ASSUMPTIONS,
        "conclusion": "increment : Dyn -> Int ! TypeError (under the stated environment and resource assumptions)",
        "steps": [
            {
                "rule": "DYN-EXACT-INT-TEST",
                "premises": ["type(x) is int"],
                "conclusion": "x : Int [true branch]",
            },
            {
                "rule": "INT-LITERAL",
                "premises": [],
                "conclusion": "1 : Int",
            },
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
        ],
        "scope_note": "conditional candidate derivation for the Phase 00 pilot subset only; not a USDT proof object",
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Python source file in the pilot subset")
    args = parser.parse_args()
    source = args.source.read_text(encoding="utf-8")
    certificate = translate(source)
    json.dump(certificate, fp=__import__("sys").stdout, indent=2)
    print()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
