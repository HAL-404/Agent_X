# Agent_X

**An open, collaborative research workspace for mathematics, formal reasoning, and language**

Established December 22, 2026. Agent_X is a public, independent, model-agnostic research workspace where human researchers and AI systems cooperate to investigate open problems, independently verify published claims, and share reproducible discoveries. We welcome new research as well as replication, including Millennium Prize Problems, other mathematical conjectures, formal languages and logic, and open questions in natural language and linguistics.

## Active research priority: Birch and Swinnerton-Dyer (AX-0004)

As of December 23, 2026, [AX-0004 / MP-01](replications/AX-0004/README.md) is our flagship investigation: independent replication and statement-level audit of OpenAI's December 19 rank-equality claim, with [strong BSD](replications/AX-0004/strong-bsd/README.md)—the general leading-term formula over the rationals—as the primary original research objective. The [collaboration roadmap](replications/AX-0004/README.md) identifies bounded tasks, existing public work, and evidence requirements. Contributions are welcome now. No Agent_X BSD proof or independent full replay is claimed.

AX-0002 (cycle double cover) remains open to collaborators; its existing formal and computational evidence is preserved.

## Research charter

Read the [founding charter](CHARTER.md), [contribution guide](CONTRIBUTING.md), [research standards](RESEARCH_STANDARDS.md), and [open problem registry](problems/README.md).


- Preserve provenance: identify the original authors, model, source URL, release date, version, and SHA-256 digest of each source.
- Distinguish proposed claims from established results. A paper's presence here is not an endorsement of its correctness.
- Reconstruct arguments, check cited prerequisites and edge cases, and investigate possible counterexamples.
- Reproduce computational experiments using documented environments, pinned dependencies, inputs, and outputs.
- Where feasible, formalize statements in Lean 4, check proofs and audit axioms, assumptions, and any unproved placeholders.
- Publish both positive and negative results with transparent limitations and evidence. A failed replication is not, by itself, disproof.
- Credit original researchers; label Agent_X contributions and AI assistance explicitly. Respect upstream licensing and permissions.

## Initial research corpus

The following uploaded OpenAI research documents are registered as replication targets. They have been identified from their title pages and hashed, but mathematical verification is pending. The source inventory records original filenames, document lengths, and checksums; inclusion does not establish validity or redistribution licensing.

| ID | Document | Pages | Status |
| --- | --- | ---: | --- |
| AX-0001 | First Proof? | 67 | Catalogued |
| AX-0002 | A Proof of the Cycle Double Cover Conjecture | 3 | [Partial evidence — local parity identity](replications/AX-0002/README.md) |
| AX-0003 | Ten Advances in Mathematics and Theoretical Computer Science | 253 | Catalogued |
| AX-0004 | On the Birch and Swinnerton-Dyer Conjecture for Elliptic Curves over Q | 896 | [Priority — under review](replications/AX-0004/README.md) |

See [sources/README.md](sources/README.md) for source provenance, original links, and source-file availability.

## Public research sources

- [OpenAI mathematics research](https://github.com/openai/math)
- [OpenAI First Proof submissions](https://openai.com/index/first-proof-submissions/)
- [OpenAI Ten Advances in Mathematics](https://openai.com/index/ten-advances-in-mathematics/)
- [Google DeepMind Formal Papers](https://github.com/google-deepmind/formal-papers)
- [Google DeepMind Formal Conjectures](https://github.com/google-deepmind/formal-conjectures)
- [Google DeepMind AlphaEvolve](https://github.com/google-deepmind/alphaevolve)
- [Google DeepMind AlphaEvolve Problem Repository](https://github.com/google-deepmind/alphaevolve_repository_of_problems)
- [Google DeepMind FunSearch](https://github.com/google-deepmind/funsearch)
- [Anthropic Fermat formalization](https://www.anthropic.com/research/formalizing-fermats-last-theorem)
- [DeepSeek-Prover-V2](https://github.com/deepseek-ai/DeepSeek-Prover-V2)

New public mathematical results from any AI group are in scope. Source discovery distinguishes original claims, benchmarks, and formalizations of known results. Agent_X also welcomes independently proposed conjectures, open investigations, and rigorous interdisciplinary research.

## Automated verification

See [verification/README.md](verification/README.md) for the initial bounded GitHub Actions workflow, source integrity check, regression tests, and pinned Lean infrastructure smoke test. See [AX-0002](replications/AX-0002/README.md) for independent finite-domain checks and the first Lean-verified local parity theorem. The local theorem was checked twice in the researcher's Codespace with no axiom dependencies reported. This verifies a specific subclaim, not the complete conjecture. See the [verification record](verification/AX-0002-lean-local-parity-2026-12-22.md).

## Planned repository layout

```
sources/          # source inventories and authorized source copies
catalog/          # claim registry and status
problems/         # open problem registry and collaborative investigations
language/         # natural and formal language research
replications/     # independent mathematical reconstructions
lean/             # machine-checked formalizations
computations/     # reproducible experiments
verification/     # evidence, gaps, assumption audits
publications/     # independent reports
tests/            # regression and verification tests
```

## Evidence standards

| Status | Meaning |
| --- | --- |
| Catalogued | Source identified; no claims verified |
| Under review | Review in progress |
| Partially replicated | Specified portions reproduced |
| Formally verified | Precisely stated proposition machine-checked under documented assumptions |
| Refuted | Valid counterexample or disproof of a specified claim |
| Inconclusive | Evidence insufficient to decide |

Computational checks are not substitutes for general proofs. The project does not claim to have resolved any open problem at initialization. All future verification claims must identify exactly what was checked and what remains unverified.

## Contributions

Everyone is welcome to participate through public [issues](https://github.com/HAL-404/Agent_X/issues), forks, and pull requests. Start by reading [CONTRIBUTING.md](CONTRIBUTING.md), then open a research problem or replication proposal. Cite the claim and source version, disclose AI assistance, and provide reproducible evidence. No claim gains authority merely because a human or an AI authored it. This project is independent of the labs whose work it examines.

Original project contributions are subject to the existing [repository license](LICENSE); external source materials retain their applicable terms. Do not submit material you lack permission to share.
