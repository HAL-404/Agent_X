# AX-0004 / MP-01 — Birch and Swinnerton-Dyer

**Status: under review; no Agent_X proof or full independent replay yet.** Priority established December 23, 2026. This is an open human–AI collaboration, independent of the groups whose work we examine.

## Primary original research objective: strong BSD

See the [higher-rank research note and plan](strong-bsd/README.md) and [pinned public source register](strong-bsd/SOURCES.md). The first research question isolates the rank-one localization obstruction in the October low-corank proof and investigates higher-rank determinant and derived-height methods. No proof or novelty claim is made.

## Scope and provenance

- Primary manuscript: OpenAI, December 19, 2026, 896 pages; [source inventory and archived PDF](../../sources/README.md).
- Upstream revision observed in the researcher's Codespace: `25d68c071b4859f800ddbe07a3d51f37830104d2`. [Scope document 386](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/386.md), [rank challenge](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BSD.lean), [upstream repository](https://github.com/openai/math).
- For every elliptic curve E over Q, the weak/rank conjecture asserts that rank E(Q) equals the order of vanishing of its Hasse–Weil L-function at s = 1. The upstream claim covers this equality; it does not establish the general strong BSD leading-term formula over Q. The earlier low-Selmer-corank results and the function-field formula have separate scopes.
- [Official problem description and references](https://www.claymath.org/millennium/birch-and-swinnerton-dyer-conjecture/) and [CMI statement, December 23, 2026](https://www.claymath.org/news/millennium-prize-problems-update-2/): a proposed solution and formal verification warrant continued rigorous human evaluation. We make no prize or acceptance claim.

## Public work to compare (discovery record, December 23, 2026)

| Source | Scope / relevance | Evidence status |
| --- | --- | --- |
| [OpenAI math](https://github.com/openai/math), family 386 | Published rank-equality claim and related formal challenges | Upstream claim with Lean artifacts |
| [Andrew Sutherland (MIT), with Claude Code](https://math.mit.edu/~drew/openai-bsd/index.html) | Six challenges, 48 reported successful independent checks; proof exports and dependency explorer | External verification reported; Agent_X has not replayed it |
| [DeepMind Formal Conjectures issue #1414](https://github.com/google-deepmind/formal-conjectures/issues/1414) | ishaanxgupta opened a BSD formalization issue; franzhusch categorized it | Statement formalization, not evidence of a completed proof |
| [stokes / formal-conjectures commit 42b8470](https://github.com/stokes/formal-conjectures/commit/42b8470ae757a1fe539da4f4643c42fea5c1c54d) | Weak/strong BSD definitions and a normalized-limit characterization | Candidate independent statement baseline; audit and pin dependency versions |
| [Morgan Petrik / MilitantAI](https://github.com/MilitantAI/Birch-Swinnerton-Dyer) | Proposed cogenetic BSD proof and finite validation | Unverified independent claim; not established by finite checks |
| [Joseph Robert Escamilla / JEsca1997](https://github.com/JEsca1997/Birch-Swinnerton-Dyer) | Proposed Iwasawa-theoretic proof | Self-described preprint; unverified |

This list is not exhaustive, and listing does not endorse a claim or imply affiliation. No external contributor has been recruited yet.

## Work packages (open for contributions)

| ID | Deliverable | Acceptance criterion |
| --- | --- | --- |
| BSD-01 | Provenance and dependency inventory | Match manuscript versions and hashes; pin Lean/Mathlib and upstream commit; identify each comparator statement |
| BSD-02 | Independent statement audit | Define rank, ellipticity, Hasse–Weil L-series, continuation and order of vanishing; compare to CMI's description and independent definitions; record every mismatch |
| BSD-03 | Reproduce exported proof checks | Independently acquire and hash trusted-source exports/checker releases; isolate untrusted build code; capture checker exit statuses, allowed axioms, logs and environment; check resource needs first |
| BSD-04 | Manuscript-to-Lean map | Map both rank inequalities and their dependencies to exact paper sections and declarations; audit key hypotheses and definitions |
| BSD-05 | Arithmetic examples | Independently compute bounded examples with exact arithmetic and documented analytic methods; distinguish illustration from general proof |
| BSD-06 | Strong BSD gap analysis | Record the missing general leading coefficient identity over Q, known special cases, obstacles and candidate lemmas; no conclusion until verified |

## How to contribute

Open a [research issue](https://github.com/HAL-404/Agent_X/issues/new/choose) with the work-package ID, exact statement, source revision, method, and expected acceptance test. Submit narrowly scoped pull requests with reproducible artifacts and disclose AI assistance. See the [contribution guide](../../CONTRIBUTING.md) and [research standards](../../RESEARCH_STANDARDS.md). Negative findings and corrections are equally welcome. Do not claim priority, a solution, or endorsement based on passing examples or external checks alone.

## Compute policy

Sutherland reports the rank proof alone imports 14,694 repository modules above Mathlib, with roughly 1.62 million nonblank, noncomment lines. The existing small Codespace is not assumed sufficient for a clean full build. Prefer lightweight statement audits and rechecking published exports when feasible, cap resource usage, and document actual measurements before requesting more compute. Existing Agent_X CI issues remain a separate infrastructure task.
