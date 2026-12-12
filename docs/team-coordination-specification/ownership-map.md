# PyProof Ownership Map

**Document ID:** TCS-PYP-OWN-001  
**Version:** 0.1.0  
**Status:** Draft  
**Owner:** Project Maintainer  
**Scope:** Accountable ownership for current PyProof deliverables  
**Created:** 2026-12-12  
**Updated:** 2026-12-12

## 1. Current ownership

| Area | Accountable owner | Contributors | Approval / review notes |
|---|---|---|---|
| Project scope and product requirements | Project Maintainer | Future contributors | Maintainer approves baseline |
| USDT mathematical specification | Project Maintainer | Theory contributors | Independent verification must be recorded separately |
| Python semantic model | Project Maintainer | Semantics contributors | Requires conformance evidence |
| Rust kernel architecture | Project Maintainer | Kernel contributors | TCB changes require explicit review |
| Mathematical library | Project Maintainer | Library contributors | Theorems must be kernel-checked |
| Python API and integration | Project Maintainer | Python contributors | Must follow semantic correspondence requirements |
| CI and repository governance | Project Maintainer | Repository contributors | Workflow changes require security review |
| Independent audit | Assigned per audit | Independent reviewer | Must not be inferred from authoring or CI |

## 2. Ownership rules

Ownership is assigned to a role, not to a temporary branch or team name. Shared components must have one accountable owner even when multiple contributors participate.

An owner is responsible for keeping the authoritative specification, interface contract, tests, and maintenance record current.

## 3. Future teams

No future team is assumed to exist. When a team is formed, create a charter using the TCS requirements and update this map with its scope, authority, dependencies, deliverables, and acceptance criteria.
