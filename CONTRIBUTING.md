# Contributing to PyProof

**Document ID:** TCS-PYP-CONTRIB-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Contributions to the PyProof repository  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Contribution principles

Contributions must preserve the distinction between mathematical claims, specifications, executable implementations, tests, and independent verification evidence.

Do not describe an assumption, conjecture, experiment, bounded test, or unverified translation as a theorem or proof.

## 2. Branch and pull-request workflow

After the repository bootstrap:

1. Update local main from the remote.
2. Create a focused branch from main.
3. Make small, logically related commits.
4. Push the branch and open a pull request against main.
5. Review the PR audit and applicable validation checks.
6. Resolve review comments and update affected specifications.
7. Merge only after required checks pass and the change is reviewed.
8. Prefer squash merging for focused changes.

Do not push substantive work directly to main. Do not force-push shared branches unless an explicitly approved recovery procedure requires it.

Recommended branch prefixes: setup/, docs/, research/, spec/, kernel/, python/, test/, fix/.

## 3. Commit conventions

Use concise subjects, for example: "docs: establish USDT mathematical work plan", "spec: define dynamic typing requirements", or "test: add conversion regression cases".

Commits should represent one coherent change.

## 4. Pull-request requirements

A PR should explain what changed and why; affected requirements or decisions; affected files, components and interfaces; verification performed; what remains unverified; and risks or compatibility effects.

Use the repository PR template. If a section is not applicable, explain why.

## 5. Mathematical and proof contributions

A mathematical contribution must identify definitions, assumptions, theorem statements, proof dependencies, and status. Proofs must be checkable by the designated proof-validation process once that process exists.

A proof-register entry must not be marked established merely because a proof sketch, test, script, or document has been added.

## 6. Tests and evidence

Add or update tests when a change affects executable behaviour. Mathematical specifications should identify affected proof obligations and whether the proof register or acceptance criteria need an update.

The PR audit reports missing evidence heuristically. A clean PR audit is not a mathematical correctness certification.

## 7. Documentation and change control

Changes to approved requirements, architecture, interfaces, security controls, or verification claims require impact assessment and an appropriate decision record. Draft documents may evolve through PR review, but unresolved assumptions must remain visible.

## 8. Current project roles

PyProof currently has one project maintainer. The maintainer may hold multiple roles. Authoring, review, approval, and independent verification remain conceptually distinct. Where no independent reviewer has assessed a claim, record that fact explicitly.
