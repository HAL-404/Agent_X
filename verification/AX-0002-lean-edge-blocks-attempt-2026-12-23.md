# AX-0002 edge-block first attempt — 2026-12-23

Evidence: researcher-supplied Codespaces transcript. Source revision 4d51633d75e324d517a4c6e3575e88ae85942f5bda8f8c6b225e59c331359dfc (4d51633 in the fast-forward), pinned Lean 4.34.1.

| Declaration | Reported axioms | Status |
| --- | --- | --- |
| axFinRangeNodup | propext, Quot.sound | accepted |
| compatibilityRowsNodup | propext, Quot.sound | accepted |
| fullCompatibilityExpansion | propext, Quot.sound | accepted |
| binaryXorAssoc | none | accepted |
| dualSumAppend | propext | accepted |
| dualSumBlocks | sorryAx | failed |
| compatibilityEdgeExpansion | propext, sorryAx, Quot.sound | not verified (depends on failed proof) |

The unused-simp warnings from DualCoordinates were absent in the rerun. In EdgeBlocks the cons case of dualSumBlocks failed: simp unfolded flatMap into map/flatten and the induction hypothesis stopped matching, leaving an unsolved goal. The compiler reported the unused induction hypothesis as a warning. No elapsed time provided. The five valid new declarations establish unconditional coordinate expansion, bringing the accepted count to 44. The file as a whole failed and the remaining two are not counted.

Correction: explicitly change the cons goal to an append of the current edge block and an unchanged flatMap over the tail, then rewrite using dualSumAppend and the induction hypothesis. No theorem statement changes. Reverification pending.
