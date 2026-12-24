# AX-0002 compatibility matrix verification — 2026-12-23

Evidence: researcher-supplied Codespaces terminal transcript, not independently rerun by the assistant. Revision 99e67bcfcbb965f0e2348ef695f76d8bbe3bf75351bb5e5c9681a30970abd931 (99e67bc in the fast-forward); pinned Lean 4.34.1.

| Declaration | Reported axioms |
| --- | --- |
| translationColumnMem | propext, Quot.sound |
| scalarColumnMem | propext, Quot.sound |
| compatibilityAnnihilator | propext, Quot.sound |
| compatibilityMatrixSolvability | propext, Classical.choice, Quot.sound |

All four accepted with no errors or sorryAx reported. No elapsed timing was supplied for this file. Cumulative accepted mathematical declarations: 33, excluding smoke.

Reproduce from lean/:

```bash
export PATH="$HOME/.elan/bin:$PATH"
builddir="$(mktemp -d)"
export LEAN_PATH="$builddir"
lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
lean -o "$builddir/BinarySystem.olean" BinarySystem.lean
lean CompatibilityMatrix.lean
```

Scope: explicit finite graph compatibility columns and equivalent annihilator solvability conditions. The vertex list and offsets are supplied inputs. The condition itself, its connection to cubic flows and local parity, and cycle construction remain unfinished.
