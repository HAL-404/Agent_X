# AX-0002 graph incidence verification — 2026-12-22

Evidence: researcher-supplied GitHub Codespaces transcript, not independently rerun by the assistant. Lean 4.34.1; compiler commit 5045d0056413266e57c625dcd7c365b10e377c52. Repository revision reported by the preceding fast-forward: 907df7e (full ref 907df7e22d735cc68d96be736df348eddae14006e49c266c0892902691bfe6fe).

The transcript reports accepted GlobalParity.lean and GraphIncidence.lean declarations. A previous shell invocation failed because of command syntax, not a Lean diagnostic. The corrected execution reported:

| Declaration (AgentX.CycleDoubleCover namespace) | Axioms |
| --- | --- |
| groupingPreservesIncidences | propext |
| dropEndpointTags | propext |
| flattenMappedRows | propext |
| incidencePermutation | propext, Quot.sound |
| edgeIndicatorParity | propext, Quot.sound |

GraphIncidence execution elapsed: 0.747 s; user 0.495 s; sys 0.264 s. No sorryAx reported.

Reproduction from the lean directory (explicit import path):

```bash
builddir="$(mktemp -d)"
lean -o "$builddir/GlobalParity.olean" GlobalParity.lean
export LEAN_PATH="$builddir"
time lean GraphIncidence.lean
```

Scope: arbitrary finite edge lists with natural-number endpoint tags and indicators; the grouping preserves every incidence, and each edge contributes twice. The original grouping retains a residual group. Exhaustive vertex coverage, local dual assignment, general compatibility solvability, and construction of the full cycle double cover are distinct remaining proof obligations.
