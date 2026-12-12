# PyProof Governance

PyProof adopts and tailors the Software Development Specification Framework (SDSF) in [uzairjaved-prog/Spec](https://github.com/uzairjaved-prog/Spec).

The project maintains three distinct layers:

1. General Framework Specification (GFS): how PyProof specifications are governed.
2. Software Specification (SS): what PyProof is and how it must work.
3. Team Coordination Specification (TCS): who owns work and how development is coordinated.

The authoritative project-specific GFS is [docs/00-general-framework-specification.md](docs/00-general-framework-specification.md). The SS catalogue is [docs/software-specification/README.md](docs/software-specification/README.md), and the TCS is [docs/team-coordination-specification/README.md](docs/team-coordination-specification/README.md).

This repository is tailored for a currently single-maintainer research project. The tailoring combines related coordination topics into one TCS document; it does not omit their responsibilities. As the project grows, documents and ownership records may be split through recorded change control.

All controlled documents must distinguish Draft, In Review, Approved, Superseded, and Retired status. A document's presence does not imply approval, and a successful CI run does not validate its mathematical claims.

See [traceability and integration](docs/governance/traceability-and-integration.md) and [adoption and tailoring](docs/governance/adoption-and-tailoring-guide.md).
