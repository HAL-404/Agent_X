# Strong BSD: source register and access log

December 23, 2026. We record public source links and pinned revisions rather than copying external repositories into Agent_X. Access does not establish validity, permission to redistribute, or complete reading. The register is a living inventory, not an exhaustive literature search.

## Core mathematical inputs

| Source | Pinned material and scope | Access / assessment |
| --- | --- | --- |
| OpenAI | [December rank and related claims](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/386.md) | Upstream scope reviewed; external comparator verification reported; no Agent_X independent replay |
| OpenAI | [Exact BSD from low Selmer corank (Oct 7)](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026) | README and manuscript introduction, extraction and central comparison sections read through GitHub; claim restricted to corank 0 or 1 |
| OpenAI | [Two-primary formula in Selmer corank at most one](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-two-primary-Birch-Swinnerton-Dyer-formula-in-Selmer-corank-at-most-one-October-6-2026) | Identified companion; detailed audit pending |
| OpenAI | [Selmer converse at every prime](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026) | Identified companion; detailed audit pending |
| Andrew Sutherland (MIT) | [Exports and checks](https://math.mit.edu/~drew/openai-bsd/index.html) at OpenAI pin above | External results, not a verification of the general strong formula over Q |
| Google DeepMind / Formal Conjectures authors | [BSD.lean](https://github.com/google-deepmind/formal-conjectures/blob/5f2098d5aa4410777edbbc2d49b5b8671eec7835/FormalConjectures/Millennium/BSD.lean) | Source read; strong and weak statements are explicit research-open placeholders with sorry; helper lemmas are not a proof of BSD |
| stokes | [BSD.lean, 42b8470](https://github.com/stokes/formal-conjectures/blob/42b8470ae757a1fe539da4f4643c42fea5c1c54d/FormalConjectures/Millennium/BSD.lean) | Source read; normalized-limit bridge and quotient definitions, not a completed theorem |
| Burns, Kurihara, Sano | [On derivatives of Kato's Euler system](https://arxiv.org/abs/1910.07404), [published article](https://www.jstage.jst.go.jp/article/jmath/76/3/76_855/_article/-char/en) | Established research connecting higher-rank derivatives and p-primary BSD, with hypotheses and conjectural inputs; full theorem-level audit pending |
| Andrew Wiles / CMI | [Official description](https://www.claymath.org/millennium/birch-and-swinnerton-dyer-conjecture/) | Reference for precise problem statement |

## Other public investigations

| Source | Artifact | Status |
| --- | --- | --- |
| Owen P. Kent (GitHub handle owenpkent) | [Experiment plan](https://github.com/owenpkent/birch-swinnerton-dyer/blob/0e9519aaeb5c8b8c524f95925eecb970d86bc5b1/experiments/PLAN.md) | Read; reports higher-rank numerical checks and negative results; no general proof accepted |
| anaxia-research | [Higher-rank literature survey](https://github.com/anaxia-research/The-Birch-and-Swinnerton-Dyer-BSD-conjecture/blob/6efdd389e1c71dca5417dd6e2fa418455b479b16/literature/06_rank_two_and_higher.md) | Read; historical leads only; status language predates December OpenAI claims and must be checked against newer evidence |
| Morgan Petrik / MilitantAI | [Manuscript and claim ledger index](https://github.com/MilitantAI/Birch-Swinnerton-Dyer/blob/aa7bbd4e0985e8e97f1698720ea595de582ca1af/README.md) | Read README; proposed proof unverified; finite checks do not prove universal claims; license not established |
| Joseph Robert Escamilla | [Preprint index](https://github.com/JEsca1997/Birch-Swinnerton-Dyer/blob/3901934f4e5f7d694f87a0192269760443c8074e/README.md) | Read README; proposed proof unverified; author states CC BY-NC 4.0 and separate patent notice; link-only pending rights review |

## Computational and formal infrastructure

- [SageMath Sha module](https://github.com/sagemath/sage/blob/592a6a7341d3063dfc135deed2946b029a629eb5/src/sage/schemes/elliptic_curves/sha_tate.py): source accessible. Treat analytic Sha as predicted, not independently measured group order.
- [Cremona elliptic curve database](https://github.com/JohnCremona/ecdata/blob/6fedd3ab463a70e52061ebc0b04832ad19fd2e01/README.md): data repository README reviewed, Artistic-2.0 license; source for benchmark curves and BSD quantities.
- [LMFDB source](https://github.com/LMFDB/lmfdb/tree/b436861df799c5641710a85bab2b76c4a207e7ae): metadata accessible; [data dictionary](https://github.com/LMFDB/lmfdb-inventory/blob/master/db-elliptic_curves.md) identifies numerical regulator and leading-coefficient conventions; data provenance and independence require audit.
- [Mathlib4](https://github.com/leanprover-community/mathlib4): metadata accessible; for OpenAI reproduction use the upstream pinned versions, not the current master branch. For Formal Conjectures reproduction read that revision's manifest independently.

## Access rules

Read public text and source code at verified revisions; preserve citations and file hashes. Do not relicense or import third-party code wholesale. For sources whose proof is only a PDF, GitHub's text connector cannot read the binary directly; use an authorized local copy for manuscript-level audit. Do not execute untrusted third-party scripts without reviewing and isolating them. No external code was executed or vendored in this checkpoint.
