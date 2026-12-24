# AX-0002 binary system verification — 2026-12-23

Evidence: researcher-supplied Codespaces transcript, not independently rerun by the assistant. Source revision c210c5263618681ffc63fda50ecdc38baf1bb0ef8462ca61619a7bea2ed88733 (c210c52 in the fast-forward). Compiler: Lean 4.34.1, commit 5045d0056413266e57c625dcd7c365b10e377c52.

| Declaration | Reported axioms |
| --- | --- |
| binaryXorCancel | none |
| binaryAddCancel | Quot.sound |
| binarySpanIffCombination | propext, Classical.choice, Quot.sound |
| binarySystemSolvability | propext, Classical.choice, Quot.sound |
| binarySystemPointwise | propext, Classical.choice, Quot.sound |

Both runs report the same axiom dependencies and no errors or sorryAx. The first elapsed 1.458 s (user 0.503 s, sys 0.345 s); second elapsed 0.576 s (user 0.359 s, sys 0.264 s). The previous PATH error was infrastructural.

Reproduce in lean/:

```bash
export PATH="$HOME/.elan/bin:$PATH"
builddir="$(mktemp -d)"
export LEAN_PATH="$builddir"
lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
time lean BinarySystem.lean
```

The cumulative count is 29 accepted mathematical declarations, excluding the smoke theorem. The exact-length coefficient list witnesses general binary linear-system solvability under the annihilator premise. Graph-specific annihilator cancellation and cycle construction remain to be proved.
