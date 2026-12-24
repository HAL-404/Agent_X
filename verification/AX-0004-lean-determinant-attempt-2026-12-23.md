# AX-0004 — rank-two determinant first Codespace attempt

December 23, 2026. Researcher-provided transcript from commit `1e180f801b215e35be952e8d761a563da7be11fac4a8b5d1975e41a75eecc1a4`, pinned Lean 4.34.1. Both prior integer lemmas passed again.

| Declaration | Axiom report | Status |
| --- | --- | --- |
| detTranspose | propext | accepted |
| detMultiplicative | propext, Quot.sound | accepted |
| determinantLatticeChange | propext, Quot.sound | accepted |
| unimodularPreservesDet | propext, Quot.sound | accepted |
| twoRowKernelTrivial | propext, sorryAx | failed |
| indexTwoExample | none | accepted |

Two omega failures (lines 50 and 56) leave x*(a*d-b*c) or y*(a*d-b*c) opaque, whereas the other side is expanded. The failed declaration is not verified; the module as a whole failed. Five other declarations were individually accepted. The transcript includes unused-simp-argument warnings. Repair: explicitly unfold detTwo and distribute subtraction before commutative normalization, also supply Int.mul_sub. Statements unchanged. Corrected module requires a fresh Lean check.
