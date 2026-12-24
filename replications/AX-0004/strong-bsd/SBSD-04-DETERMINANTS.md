# SBSD-04 — Rank-two determinant/lattice calibration

December 23, 2026. Two elementary integer-model lemmas in StrongBSDLinear have passed the researcher's Lean check. The new [StrongBSDDeterminant.lean](../../../lean/StrongBSDDeterminant.lean) initially had five individually accepted declarations and one failed kernel proof; all six passed twice after the correction. [Verification record](../../../verification/AX-0004-lean-determinant-2026-12-23.md). See the [first attempt](../../../verification/AX-0004-lean-determinant-attempt-2026-12-23.md).

## Mathematical target

Let G be the matrix of a bilinear pairing in a rank-two basis, and let A be a change-of-generators matrix with integral columns. Then the matrix in the new generators is A^T G A. The determinant transforms by det(A)^2 det(G), because determinants multiply and transpose preserves determinant. Unimodular changes preserve the determinant. An index-d full-rank sublattice has |det(A)|=d, hence the corresponding regulator is d² times the saturated regulator. The file models this algebra over the integers; applying it to real or p-adic heights requires a compatible coefficient-ring generalization and the actual arithmetic pairing. It also proves in the integer model that nonzero determinant forces trivial kernel, complementing the one-row obstruction.

## Why this matters

A rank-two determinant comparison that uses height data on unsaturated generators without compensating for their index can give a false numerical BSD discrepancy. The determinant-change law does not establish that a derived height pairing is nondegenerate or equals the Néron–Tate regulator; those are separate arithmetic questions. The explicit index-two example is a regression check against accidentally losing the square factor.

## Next mathematical dependency

Compare Burns–Kurihara–Sano's higher-rank Kato-derivative framework and the low-corank manuscript's central determinant calculation. Seek a precise pairing/trivialization on the residual free cohomology and establish its relation to the leading coefficient with full local factors and torsion. Do not equate a p-adic height determinant to a complex regulator without a comparison law. No claim of novelty or full proof is made here.
