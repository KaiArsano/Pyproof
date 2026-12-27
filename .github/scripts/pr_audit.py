#!/usr/bin/env python3
"""Deterministic, read-only PR inventory and evidence audit.

This script reports changed areas and likely missing companion evidence. It does
not prove mathematical correctness, execute untrusted project code, or make
semantic judgments about the correctness of a proposed theory.
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path

REQUIRED_SECTIONS = (
    "## Summary",
    "## Change classification",
    "## Traceability",
    "## Verification evidence",
    "## Risks and compatibility",
    "## Checklist",
)

AREA_RULES = (
    ("USDT specification", ("docs/usdt/", "docs/math/", "docs/plans/", "docs/research/")),
    ("Python semantics", ("docs/python-semantics/", "python/")),
    ("verification", ("docs/verification/", "crates/pyproof-verification/")),
    ("Rust/kernel", ("crates/",)),
    ("tests", ("tests/",)),
    ("experimental pilot", ("experiments/",)),
    ("CI/repository governance", (".github/", ".gitignore", ".editorconfig", ".gitattributes")),
    ("product specification", ("docs/software-specification/",)),
    ("team coordination", ("docs/team-coordination-specification/", "CONTRIBUTING.md")),
)


def read_event() -> dict:
    event_path = os.environ.get("GITHUB_EVENT_PATH")
    if not event_path:
        return {}
    return json.loads(Path(event_path).read_text(encoding="utf-8"))


def changed_files(base_ref: str) -> list[str]:
    base = f"origin/{base_ref}"
    subprocess.run(
        ["git", "rev-parse", "--verify", base],
        check=True,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
        text=True,
    )
    result = subprocess.run(
        ["git", "diff", "--name-only", "--diff-filter=ACDMRT", f"{base}...HEAD"],
        check=True,
        capture_output=True,
        text=True,
    )
    return sorted({line.strip() for line in result.stdout.splitlines() if line.strip()})


def append_summary(markdown: str) -> None:
    summary_path = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary_path:
        with open(summary_path, "a", encoding="utf-8") as handle:
            handle.write(markdown + "\n")


def main() -> int:
    event = read_event()
    pr = event.get("pull_request", {})
    title = str(pr.get("title", "")).strip()
    body = str(pr.get("body") or "")
    base_ref = os.environ.get("GITHUB_BASE_REF", "").strip()

    if not base_ref:
        print("::error::GITHUB_BASE_REF is unavailable for a pull-request audit.")
        return 1

    try:
        files = changed_files(base_ref)
    except subprocess.CalledProcessError as exc:
        detail = (exc.stderr or str(exc)).strip()
        print(f"::error::Unable to calculate the PR diff: {detail}")
        return 1

    warnings: list[str] = []
    if not title:
        warnings.append("PR title is empty.")
    for heading in REQUIRED_SECTIONS:
        if heading.casefold() not in body.casefold():
            warnings.append(f"PR description is missing the section: {heading}")

    categories = []
    for label, prefixes in AREA_RULES:
        if any(path.startswith(prefixes) for path in files):
            categories.append(label)

    has_tests = any(
        path.startswith("tests/") or
        (path.startswith("experiments/phase00-pilot/") and path.endswith("test_pilot.py"))
        for path in files
    )
    has_rust = any(path.startswith("crates/") for path in files)
    has_python = any(
        path.startswith(("python/", "experiments/phase00-pilot/"))
        and path.endswith(".py")
        for path in files
    )
    has_math_spec = any(
        path.startswith(("docs/usdt/", "docs/plans/", "docs/research/"))
        for path in files
    )
    has_proof_register = "docs/research/proof-register.md" in files

    if has_math_spec and not has_proof_register:
        warnings.append(
            "USDT/planning specifications changed without a proof-register change. "
            "Confirm whether proof obligations or their status are affected."
        )
    if (has_rust or has_python) and not has_tests:
        warnings.append(
            "Executable Rust/Python paths changed without a test-path change. "
            "Explain why tests are unnecessary or add appropriate evidence."
        )
    if any(path.startswith(".github/scripts/") for path in files):
        warnings.append(
            "CI audit/validation scripts changed. Review the complete script diff, "
            "their callers, path coverage, failure behavior, and whether the scripts "
            "can suppress or misreport their own checks."
        )
    if any(path.startswith(".github/workflows/") for path in files):
        warnings.append(
            "Workflow files changed. Review permissions, event context, action pinning, "
            "secret exposure, and whether the change can suppress its own checks."
        )
    if "SECURITY.md" in files:
        warnings.append("Security policy changed; review its impact.")

    lines = [
        "## PR audit",
        "",
        f"**Title:** {title or '(missing)'}",
        f"**Changed files:** {len(files)}",
        f"**Detected areas:** {', '.join(categories) if categories else 'Unclassified / repository metadata'}",
        "",
        "### Changed-file inventory",
    ]
    lines.extend([f"- {path}" for path in files] or ["- No changed files detected."])
    lines.extend(["", "### Evidence and completeness findings"])
    lines.extend([f"- WARNING: {item}" for item in warnings] or ["- No heuristic completeness warnings detected."])
    lines.extend([
        "",
        "### Audit boundary",
        "",
        "This report inventories changes and checks PR-description/evidence conventions. "
        "It does not establish theorem validity, USDT soundness, Python semantic correspondence, "
        "implementation correctness, or phase acceptance. Warnings are intentionally non-blocking; "
        "a green audit job is not approval and must be reviewed by the maintainer.",
        "",
    ])

    report = "\n".join(lines)
    print(report)
    append_summary(report)
    for warning in warnings:
        print(f"::warning::{warning}")

    print("PR inventory and evidence audit completed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
