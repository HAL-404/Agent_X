# AX-0002 binary span first verification attempt — 2026-12-22

Evidence: researcher-supplied Codespaces transcript. Source revision 86e458d2704fc1e4433b7b049132fbf86cecc9ea646f22df40f2379f01cc1bc3 (86e458d in the fast-forward), pinned Lean 4.34.1.

| Declaration | Reported axioms | Status |
| --- | --- | --- |
| binaryXorRightFalse | none | accepted |
| binaryXorInterchange | none | accepted |
| binarySpanSound | propext | accepted |
| binarySpanSeparation | propext, Classical.choice, Quot.sound | accepted |
| binarySpanAnnihilatorCriterion | propext, sorryAx | **failed; not verified** |

Elapsed 0.701 s. The overall file failed: line 156 unknown tactic (by_contra), and line 155 unsolved reverse implication of the criterion. The reported sorryAx is associated with elaboration recovery for the failed declaration, not an accepted proof.

The correction leaves the first four declarations and all theorem statements unchanged. It replaces the unavailable tactic with an explicit classical case split on span membership and derives a contradiction from the already accepted separator. The corrected file awaits recompilation. Count: 23 declarations accepted across research checkpoints, excluding the smoke theorem, with the criterion still pending.
