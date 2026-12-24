# SBSD-03 — Existing higher-rank bridge and precise obligations

December 23, 2026. Source: David Burns, Masato Kurihara, Takamichi Sano, *On derivatives of Kato's Euler system for elliptic curves*, J. Math. Soc. Japan 76(3), 855–919 (2024), [DOI](https://doi.org/10.2969/jmsj/90699069), [published text](https://kurihara.math.keio.ac.jp/bks4.pdf). We inspected Hypothesis 2.2, equations (2.2.1–2.2.2), Theorem 7.6 and the proof of Theorem 7.6. This note is a scope comparison, not a verification of all dependencies.

## The free cohomology obstruction is known

Under their Hypothesis 2.2 (free integral H¹, positive arithmetic rank, finite p-primary Sha), equations (2.2.1–2.2.2) exhibit H¹ of dimension r and H² of dimension r−1: the latter is the cokernel of the inclusion of a one-dimensional dual local point space into the dual global point space. Thus our SBSD-02 elementary conditional obstruction agrees with this established higher-rank framework; it is not an original arithmetic discovery. The paper's period-regulator isomorphism and determinant lines explicitly incorporate exterior powers of both free cohomology spaces.

## Exact conditional route

Theorem 7.6 in the published edition proves a p-primary BSD lattice identity in C_p under Hypothesis 2.2 and three further requirements:

| Input | Status for Agent_X |
| --- | --- |
| H¹ integral lattice free; r positive; p-primary Sha finite | Scope to check for each curve and prime. OpenAI's December finiteness claim is not our own verification. |
| Iwasawa main conjecture (Conj. 7.1) | Need exact hypotheses and proof coverage for each prime and curve; do not assume universally. |
| Generalized Perrin–Riou at infinite level (Conj. 4.8) | Conjectural comparison to establish or find independently verified proof. |
| Nonzero Bockstein regulator (Def. 4.10) | Independent nonvanishing obstacle; not implied by positive Néron–Tate regulator. |

The published proof identifies the Bockstein images of the Kato and BSD elements, then uses the nonzero Bockstein regulator to deduce equality of the elements themselves. This is the exact higher-rank analogue worth auditing against the low-rank central calibration. It replaces an unattainable one-place injectivity of the entire global space with an injectivity requirement on a constructed exterior-power comparison.

## Next

Compare the construction of the infinite-level Bockstein map and its regulator with OpenAI's tame height, spectral identity and central unit comparison. In rank two, the free H² contribution is one-dimensional, which is an unusually tractable first case. Establish which of the hypotheses can be obtained for a specified curve and prime, and which require new mathematics. Confirm period, Euler factors, leading term and torsion normalizations before comparing formulas. A prime-by-prime lattice identity alone does not justify a general exact real equality without an additional global argument (e.g., rationality and positivity of the normalized quotient).
