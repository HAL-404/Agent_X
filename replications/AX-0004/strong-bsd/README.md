# Strong BSD research track — higher-rank central comparison

**Research note SBSD-01, December 23, 2026.** Status: elementary obstruction proved on paper under explicitly stated hypotheses; proposed arithmetic generalization is open. No theorem novelty, Lean check, or solution to BSD is claimed. See [source register](SOURCES.md).

## Target

For an elliptic curve E/Q of rank r, with a global minimal Néron differential and complete finite Euler factors, we seek the ordinary strong BSD equality

\[
L^{(r)}(E,1)/r! = \frac{\Omega_E\,\operatorname{Reg}_E\,|\Sha(E/\mathbb Q)|\,\prod_\ell c_\ell(E)}{|E(\mathbb Q)_{\mathrm{tors}}|^2}.
\]

Use the full real period (both components when applicable), saturated Mordell–Weil lattice and consistent Néron–Tate height normalization; regulator in rank zero is 1. Weak BSD and finiteness of Sha are separate inputs, not established by this note. Higher-rank work is conditional on whichever external hypotheses have actually been verified.

## Finding: why the low-corank strategy cannot be copied unchanged

OpenAI's October 7 manuscript [introduction](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/build/sections/01-introduction.tex) separates a one-sided valuation inequality from an auxiliary quadratic-twist comparison. Its latter argument chooses an imaginary quadratic field K with split p and a simple zero of L(E/K,s). Its [central comparison](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/build/sections/10-center.tex), Proposition with label center:exact-factor, uses a single non-torsion Heegner trace and a one-dimensional compact Selmer space. Injectivity of its one-place localization is an ingredient in rational acyclicity of the strict/full complex.

**Obstruction A (analytic).** Under the usual quadratic base-change factorization L(E/K,s)=L(E,s)L(E^D,s), holomorphy of both factors at 1 gives ord L(E/K,s)=ord L(E,s)+ord L(E^D,s). For analytic rank at least 2, this sum is at least 2. A quadratic twist cannot give a simple zero of the base change. Proof: orders of nonzero holomorphic germs add under multiplication; neither has a pole. Thus the rank-one calibration cannot simply be reused.

**Obstruction B (linear algebra).** Let V be a finite-dimensional Q_p-vector space of dimension d and let lambda: V -> Q_p be a linear map. Rank-nullity implies dim ker(lambda)=d-rank(lambda) >= d-1. When d>=2, lambda is not injective. At a split p-adic place of a quadratic field, the rationalized local logarithm has one-dimensional target. If a global compact Selmer space is identified with the rationalized Mordell–Weil group and has dimension >=2, a single such logarithm cannot make its strict localization kernel vanish. This does not identify the entire strict/full complex without additional comparison theorems, nor does it refute the low-rank manuscript. It identifies an exact point where a different higher-rank argument is needed.

**Candidate replacement (not a theorem about elliptic curves).** For a d-dimensional global space, at least d independent scalar linear tests are necessary to give an injective joint map. If a full-rank d-by-d matrix of such tests exists, its determinant is nonzero. But constructing arithmetic tests with the necessary reciprocity, independence and integral normalization is the hard part. A determinant of arbitrary functionals is not the Néron–Tate regulator. Derived heights or higher-rank exterior powers of Euler systems are candidates, not established replacements. Compare [Burns–Kurihara–Sano](https://arxiv.org/abs/1910.07404) before claiming originality.

## Conditional reduction: exact rational discrepancy

Write C_E=L^(r)(E,1)/r!, T=|E(Q)_tors|, and A=Omega_E Reg_E product(c_l). Assuming finite Sha, define D_E=C_E T^2/(A |Sha|), with nonzero denominator. Strong leading-term BSD is D_E=1. If D_E is a positive rational, equality of all prime valuations v_p(D_E)=0 implies D_E=1 by unique factorization of coprime positive numerator and denominator. The positivity/rationality assertion must be independently justified; it cannot be inferred from weak BSD or from numerical recognition. Even a p-adic main conjecture up to a unit is not by itself a classical real leading coefficient identity.

## SBSD-02 checkpoint

[Initial dependency and scope audit](SBSD-02-DEPENDENCIES.md): conditional free-cohomology obstruction in the one-sided central comparison; identifies rank-specific prerequisites. [Integer-model Lean candidate](../../../lean/StrongBSDLinear.lean) has one accepted declaration and one failed declaration; [attempt record](../../../verification/AX-0004-lean-linear-attempt-2026-12-23.md). Both declarations subsequently passed; see [verification record](../../../verification/AX-0004-lean-linear-2026-12-23.md).

## SBSD-03 checkpoint

[Higher-rank Bockstein and Kato bridge](SBSD-03-BOCKSTEIN.md): published Theorem 7.6 identifies explicit conditional p-primary BSD inputs. The earlier free-cohomology obstruction is consistent with established literature, not a novelty claim.

## SBSD-04 checkpoint

[Rank-two determinant and lattice calibration](SBSD-04-DETERMINANTS.md): all six determinant declarations passed twice after correction. [Verification record](../../../verification/AX-0004-lean-determinant-2026-12-23.md). Eight total Strong BSD integer-model lemmas are now accepted. Algebraic identities alone do not establish an arithmetic regulator comparison.

## Work sequence

1. SBSD-02: build theorem-level ledger for the October low-corank result, particularly its rationality, odd-primary inequality, quadratic pair and exact center steps. Record every dependency and which hypothesis fails in rank two.
2. SBSD-03: study higher-rank Perrin–Riou / Kato derivative framework and compare with the October manuscript's determinant construction. Identify precise hypotheses for any p-primary comparison; distinguish cyclotomic/p-adic from complex leading coefficient.
3. SBSD-04: formalize the conditional linear algebra obstruction and rank-two model in Lean using a pinned Mathlib version. Test rank-deficient and nonsaturated matrices; distinguish rational from integral surjectivity.
4. SBSD-05: select rank-two benchmarks 389a1 and 570l1 and rank-three control 5077a1; verify labels, rank, curve models, saturated generators, period and regulator conventions before computation. Compare independently computed quantities against Cremona/LMFDB and report rigorous versus numerical evidence separately. Never use analytic Sha calculated from BSD as an independent test of BSD.
5. SBSD-06: attempt a precise higher-rank comparison lemma linking a legitimate derived Selmer determinant to the classical leading term. Stop and record the gap if a necessary reciprocity law or rationality theorem is missing. Any success must be formally or independently mathematically reviewed.
