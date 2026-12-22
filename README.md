# Agent_X

**Independent, model-agnostic verification of AI-generated mathematical research**

Established December 22, 2026. Agent_X is a public research initiative that independently examines mathematical results released by AI research groups. Its sole mission is to discover, catalogue, replicate, verify, and publish evidence about these results, irrespective of their source.

## Research charter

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
| AX-0002 | A Proof of the Cycle Double Cover Conjecture | 3 | Catalogued |
| AX-0003 | Ten Advances in Mathematics and Theoretical Computer Science | 253 | Catalogued |
| AX-0004 | On the Birch and Swinnerton-Dyer Conjecture for Elliptic Curves over Q | 896 | Catalogued |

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

New public mathematical results from any AI group are in scope. Source discovery will distinguish original mathematical claims from benchmarks and formalizations of known results.

## Planned repository layout

```
sources/          # source inventories and authorized source copies
catalog/          # claim registry and status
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

Corrections, independent replications, and formal proof contributions are welcome through issues and pull requests. Cite the claim and source version, and provide reproducible evidence. This project is independent of the labs whose work it examines.
