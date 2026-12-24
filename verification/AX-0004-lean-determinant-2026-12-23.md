# AX-0004 — rank-two determinant verification

December 23, 2026. Researcher-provided Codespace transcript at commit `b45359430757cf29372f962db7d485ab773836420b92c59421591943343d651f`, pinned Lean 4.34.1. Two successive runs of StrongBSDLinear and StrongBSDDeterminant reported the same axiom results and no errors or sorryAx. The second pull reported Already up to date.

| Declaration | Reported axioms |
| --- | --- |
| detTranspose | propext |
| detMultiplicative | propext, Quot.sound |
| determinantLatticeChange | propext, Quot.sound |
| unimodularPreservesDet | propext, Quot.sound |
| twoRowKernelTrivial | propext, Quot.sound |
| indexTwoExample | none |

Both previously verified integer lemmas also passed. Eight elementary Strong BSD integer-model theorem declarations are now accepted based on the researcher's reported Lean runs. Unused simp argument warnings remain; no proof code was changed after the successful checks. These are algebraic building blocks, not a proof of strong BSD. CI success has not been confirmed.

## End-of-day checkpoint

- Strong BSD is the primary original research track.
- SBSD-02 dependency audit, SBSD-03 conditional Bockstein comparison, and SBSD-04 rank-two determinant models are recorded.
- Next: integral solvability and lattice-index calibration, then explicit arithmetic benchmark and comparison-law investigation. No new proof candidates added after the researcher requested a pause.
- CDC graph dual corrections remain pending a separate check; earlier results are preserved.
