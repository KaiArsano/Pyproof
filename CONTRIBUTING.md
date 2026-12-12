# Contributing to PyProof

**Document ID:** TCS-PYP-CONTRIB-001  
**Version:** 0.1.1  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Contributions to the PyProof repository  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Contribution principles

Contributions must preserve the distinction between mathematical claims, specifications, executable implementations, tests, and independent verification evidence.

Do not describe an assumption, conjecture, experiment, bounded test, or unverified translation as a theorem or proof.

## 2. License and third-party material

PyProof is made available under the Apache License, Version 2.0. See the repository-root [LICENSE](LICENSE) file.

Unless you explicitly state otherwise when intentionally submitting a contribution for inclusion, the contribution is submitted under the terms of Apache License 2.0, as described in Section 5 of that license. Do not submit material that you do not have the right to contribute.

Identify third-party code, text, figures, datasets, generated assets, and other included material. Preserve required notices and provide the applicable license or source information. Do not assume that material found online is free to redistribute.

## 3. AI-assisted contributions

AI-assisted work is permitted when the contributor remains responsible for the submission. In the pull request description, disclose which AI tools or agent roles materially contributed and what they did.

Contributors must review generated code, mathematical arguments, citations, and documentation; verify sources; and run the applicable checks. AI output is not proof, test evidence, or independent review merely because an AI system produced it. Do not submit generated material whose correctness, provenance, or licensing you cannot reasonably assess.

Never provide secrets, access tokens, private user data, or confidential information to an AI service that is not authorized to receive it.

## 4. Branch and pull-request workflow

1. Update local main from the remote.
2. Create a focused branch from main.
3. Make small, logically related commits.
4. Push the branch and open a pull request against main.
5. Review the PR audit and applicable validation checks.
6. Resolve review comments and update affected specifications.
7. Merge only after required checks pass and the change is reviewed.
8. Prefer squash merging for focused changes.

Do not push substantive work directly to main. Do not force-push shared branches unless an explicitly approved recovery procedure requires it.

Recommended branch prefixes: setup/, docs/, research/, spec/, kernel/, python/, test/, fix/, license/.

## 5. Commit conventions

Use concise subjects, for example: "docs: establish USDT mathematical work plan", "spec: define dynamic typing requirements", or "test: add conversion regression cases".

Commits should represent one coherent change.

## 6. Pull-request requirements

A PR should explain what changed and why; affected requirements or decisions; affected files, components and interfaces; verification performed; what remains unverified; and risks or compatibility effects.

Use the repository PR template. If a section is not applicable, explain why. Include AI-use disclosure when applicable.

## 7. Mathematical and proof contributions

A mathematical contribution must identify definitions, assumptions, theorem statements, proof dependencies, and status. Proofs must be checkable by the designated proof-validation process once that process exists.

A proof-register entry must not be marked established merely because a proof sketch, test, script, or document has been added.

## 8. Tests and evidence

Add or update tests when a change affects executable behaviour. Mathematical specifications should identify affected proof obligations and whether the proof register or acceptance criteria need an update.

The PR audit reports missing evidence heuristically. A clean PR audit is not a mathematical correctness certification.

## 9. Documentation and change control

Changes to approved requirements, architecture, interfaces, security controls, or verification claims require impact assessment and an appropriate decision record. Draft documents may evolve through PR review, but unresolved assumptions must remain visible.

## 10. Current project roles

PyProof currently has one project maintainer. The maintainer may hold multiple roles. Authoring, review, approval, and independent verification remain conceptually distinct. Where no independent reviewer has assessed a claim, record that fact explicitly.
