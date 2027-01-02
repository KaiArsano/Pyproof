#!/usr/bin/env python3
"""Validate required PyProof specification files, metadata, IDs, and local links."""
from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]
ALLOWED_STATUSES = {"Draft", "In Review", "Approved", "Superseded", "Retired"}
REQUIRED_FILES = [
    "README.md",
    "GOVERNANCE.md",
    "docs/00-general-framework-specification.md",
    "docs/software-specification/README.md",
    "docs/software-specification/01-general-product-specification.md",
    "docs/software-specification/02-functional-and-non-functional-requirements.md",
    "docs/software-specification/03-ui-ux-and-design-specification.md",
    "docs/software-specification/04-architecture-and-system-design-specification.md",
    "docs/software-specification/05-technical-specification.md",
    "docs/software-specification/06-data-and-interface-specification.md",
    "docs/software-specification/07-security-and-privacy-specification.md",
    "docs/software-specification/08-testing-and-verification-specification.md",
    "docs/software-specification/09-deployment-and-operations-specification.md",
    "docs/software-specification/10-situation-and-exception-handling-specification.md",
    "docs/software-specification/11-project-execution-and-task-specification.md",
    "docs/software-specification/12-decision-and-change-management-specification.md",
    "docs/software-specification/13-software-structure-specification.md",
    "docs/team-coordination-specification/README.md",
    "docs/governance/traceability-and-integration.md",
    "docs/governance/adoption-and-tailoring-guide.md",
    "docs/plans/mathematical-work-plan.md",
    "docs/plans/phase-acceptance-criteria.md",
    "docs/plans/phase-00-todo.md",
    "docs/plans/phase-02-todo.md",
    "docs/math/phase-02/dependent-core.md",
    "docs/math/phase-02/phase-report.md",
    "docs/decisions/ADR-PYP-003-universe-hierarchy.md",
    "docs/plans/phase-03-todo.md",
    "docs/math/phase-03/stt-hol-fragment.md",
    "docs/math/phase-03/phase-report.md",
    "docs/decisions/ADR-PYP-004-logical-foundation.md",
    "docs/plans/phase-04-todo.md",
    "docs/math/phase-04/native-dynamic-theory.md",
    "docs/math/phase-04/phase-report.md",
    "docs/decisions/ADR-PYP-005-dynamic-compatibility.md",
    "docs/research/phase-00-requirements-and-scope.md",
    "docs/research/phase-00-prior-art-review.md",
    "docs/research/phase-00-pilot-report.md",
    "docs/research/phase-00-report.md",
    "docs/decisions/ADR-PYP-002-graduality-policy.md",
    "docs/research/proof-register.md",
    "docs/research/novelty-register.md",
    "docs/plans/milestones.md",
    "docs/research/verification-protocol.md",
    "docs/research/glossary.md",
    "docs/research/open-questions.md",
    "docs/research/risk-register.md",
    "docs/research/prior-art.md",
    "docs/decisions/ADR-PYP-001-kernel-assurance.md",
    "experiments/phase00-pilot/README.md",
    "experiments/phase00-pilot/increment.py",
    "experiments/phase00-pilot/translator.py",
    "experiments/phase00-pilot/checker.py",
    "experiments/phase00-pilot/test_pilot.py",
]

LINK_RE = re.compile(r"\]\(([^)]+)\)")
BOLD_META = {
    "Document ID": re.compile(r"^\*\*Document ID:\*\*\s*(.+?)\s*$", re.MULTILINE),
    "Status": re.compile(r"^\*\*Status:\*\*\s*(.+?)\s*$", re.MULTILINE),
}
TABLE_META = {
    "Document ID": re.compile(r"^\|\s*Document ID\s*\|\s*([^|]+?)\s*\|\s*$", re.MULTILINE),
    "Status": re.compile(r"^\|\s*Status\s*\|\s*([^|]+?)\s*\|\s*$", re.MULTILINE),
}


def metadata_value(text: str, key: str) -> str | None:
    for pattern in (BOLD_META[key], TABLE_META[key]):
        match = pattern.search(text)
        if match:
            return match.group(1).strip().strip("`")
    return None


def check_local_links(path: Path, text: str) -> list[str]:
    errors = []
    for raw in LINK_RE.findall(text):
        target = raw.strip().split(maxsplit=1)[0].strip("<>")
        parsed = urlsplit(target)
        if parsed.scheme or parsed.netloc or not parsed.path:
            continue
        decoded = unquote(parsed.path)
        candidate = (path.parent / decoded).resolve()
        if not candidate.exists():
            errors.append(f"{path.relative_to(ROOT)}: broken local link: {target}")
        elif candidate.is_dir() and not (candidate / "README.md").exists():
            errors.append(
                f"{path.relative_to(ROOT)}: directory link has no README.md: {target}"
            )
    return errors


def main() -> int:
    errors: list[str] = []
    for relative in REQUIRED_FILES:
        if not (ROOT / relative).is_file():
            errors.append(f"Required file is missing: {relative}")

    ids: dict[str, str] = {}
    controlled = [
        ROOT / "docs/00-general-framework-specification.md",
        ROOT / "docs/team-coordination-specification/README.md",
        *sorted((ROOT / "docs/software-specification").glob("*.md")),
        ROOT / "docs/plans/mathematical-work-plan.md",
        ROOT / "docs/plans/phase-acceptance-criteria.md",
        ROOT / "docs/plans/phase-00-todo.md",
        ROOT / "docs/plans/phase-02-todo.md",
        ROOT / "docs/math/phase-02/dependent-core.md",
        ROOT / "docs/math/phase-02/phase-report.md",
        ROOT / "docs/decisions/ADR-PYP-003-universe-hierarchy.md",
        ROOT / "docs/plans/phase-03-todo.md",
        ROOT / "docs/math/phase-03/stt-hol-fragment.md",
        ROOT / "docs/math/phase-03/phase-report.md",
        ROOT / "docs/decisions/ADR-PYP-004-logical-foundation.md",
        ROOT / "docs/plans/phase-04-todo.md",
        ROOT / "docs/math/phase-04/native-dynamic-theory.md",
        ROOT / "docs/math/phase-04/phase-report.md",
        ROOT / "docs/decisions/ADR-PYP-005-dynamic-compatibility.md",
        ROOT / "docs/research/phase-00-requirements-and-scope.md",
        ROOT / "docs/research/phase-00-prior-art-review.md",
        ROOT / "docs/research/phase-00-pilot-report.md",
        ROOT / "docs/research/phase-00-report.md",
        ROOT / "docs/plans/milestones.md",
        ROOT / "docs/research/proof-register.md",
        ROOT / "docs/research/novelty-register.md",
        ROOT / "docs/research/verification-protocol.md",
        ROOT / "docs/research/glossary.md",
        ROOT / "docs/research/open-questions.md",
        ROOT / "docs/research/risk-register.md",
        ROOT / "docs/research/prior-art.md",
        ROOT / "docs/decisions/ADR-PYP-001-kernel-assurance.md",
        ROOT / "docs/decisions/ADR-PYP-002-graduality-policy.md",
    ]

    root_link_files = (
        "README.md",
        "CONTRIBUTING.md",
        "AGENTS.md",
        "GOVERNANCE.md",
        "SECURITY.md",
        "SUPPORT.md",
    )
    link_paths = [
        *(ROOT / relative for relative in root_link_files if (ROOT / relative).is_file()),
        *sorted((ROOT / "docs").rglob("*.md")),
        ROOT / "experiments/phase00-pilot/README.md",
    ]
    for path in link_paths:
        if not path.is_file():
            continue
        text = path.read_text(encoding="utf-8")
        errors.extend(check_local_links(path, text))

    for path in controlled:
        if not path.is_file():
            continue
        if path.name == "README.md" and path.parent.name == "software-specification":
            continue
        text = path.read_text(encoding="utf-8")
        doc_id = metadata_value(text, "Document ID")
        status = metadata_value(text, "Status")
        relative = str(path.relative_to(ROOT))
        if not doc_id:
            errors.append(f"{relative}: missing Document ID metadata.")
        elif doc_id in ids:
            errors.append(f"{relative}: duplicate Document ID {doc_id}; first used in {ids[doc_id]}.")
        else:
            ids[doc_id] = relative
        if not status:
            errors.append(f"{relative}: missing Status metadata.")
        elif status not in ALLOWED_STATUSES:
            errors.append(
                f"{relative}: invalid Status {status!r}; "
                f"allowed: {', '.join(sorted(ALLOWED_STATUSES))}."
            )

    if errors:
        for error in errors:
            print(f"ERROR: {error}")
        print(f"Documentation validation failed with {len(errors)} issue(s).")
        return 1

    print(
        f"Documentation validation passed. Checked {len(REQUIRED_FILES)} required files, "
        f"{len(ids)} unique controlled document IDs, and local links."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
