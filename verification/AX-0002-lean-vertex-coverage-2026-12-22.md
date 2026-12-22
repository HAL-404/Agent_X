# AX-0002 vertex coverage verification — 2026-12-22

Evidence: researcher-supplied Codespaces terminal transcript, not a separately rerun assistant execution. Lean 4.34.1 (compiler commit 5045d0056413266e57c625dcd7c365b10e377c52); preceding fast-forward reports 1d541b3 (full repository ref 1d541b35338212ff5855ef6ecab3bfec252323fd54baee4a8eeb47f3b2572cb1).

| Declaration in AgentX.CycleDoubleCover | Reported axioms |
| --- | --- |
| coveredGroups | propext, Classical.choice, Quot.sound |
| flattenTaggedTrailingEmpty | propext |
| coveredVertexPermutation | propext, Classical.choice, Quot.sound |
| vertexGroupsSingleKey | propext, Quot.sound |
| actualVertexParity | propext, Classical.choice, Quot.sound |
| endpointKeysCover | propext, Quot.sound |
| allEndpointParity | propext, Classical.choice, Quot.sound |

Elapsed 0.772 s; user 0.428 s; sys 0.335 s. No sorryAx reported. All seven are accepted. Together with the previous local, global, incidence results this is 19 mathematical theorem declarations, excluding the infrastructure smoke test.

Reproduction from lean/:

```bash
builddir="$(mktemp -d)"
export LEAN_PATH="$builddir"
lean -o "$builddir/GlobalParity.olean" GlobalParity.lean
lean -o "$builddir/GraphIncidence.olean" GraphIncidence.lean
time lean VertexCoverage.lean
```

Scope: exhaustive endpoint enumeration removes the residual row; repeated keys can yield empty rows. Does not establish actual cubic local dual assignments, identify annihilators of the graph compatibility matrix, or prove cycle extraction.
