# AX-0002 — cycle double cover: initial local identity check

**Status: partial evidence.** December 22, 2026.

Source: OpenAI, [A Proof of the Cycle Double Cover Conjecture](../../sources/openai/cdc_proof.pdf), pp. 2–3, Lemma 2.2, equations (3), (7)–(9). Original PDF SHA-256: b4797f5053d9067329b3dcfcbf913f8bb40d13467453b1300f6d78d08460fc13. This is an independent finite computational check of a stated subclaim, not a verification of Theorem 1.1.

## Statement tested

Work in the three-dimensional vector space over F2. Pick nonzero distinct flow values x and y and set z = x + y. For dual vectors a, b, c with c = a + b, assume a(x) = b(y) = c(z) = 0. Then b(x) is the parity of the number of nonzero vectors among a, b, c.

The script encodes vectors and dual coordinates as integers 0 through 7. Addition is XOR; the pairing is the parity of the bitwise intersection. It enumerates all ordered distinct nonzero flow values and all pairs of dual vectors; the third dual vector is uniquely determined. It also checks the local translated triple of two-element sets in equation (3).

## Independent result

| Check | Count |
|---|---:|
| Ordered flow pairs | 42 |
| Translated local triangles | 336 |
| Candidate dual pairs across flow pairs | 2,688 |
| Admissible dual configurations | 336 |
| Admissible with b(x) = 0 | 168 |
| Admissible with b(x) = 1 | 168 |
| Mismatches | 0 |

The exhaustive finite-domain check is complete for this encoding. The local Python regression tests also pass.

## Reproduce

From repository root with Python 3.11+:

    python3 replications/AX-0002/verify_local_parity.py
    python3 -m unittest discover -s tests -v

No third-party Python packages are required.

## Remaining mathematical work

Independently justify the graph reduction and cited nowhere-zero 8-flow theorem in the required conventions, prove the local-to-global compatibility and duality arguments, verify the multigraph cycle decompositions, and formalize these steps in Lean. The finite enumeration does not alone prove that arbitrary graphs possess a cycle double cover. Source proof acceptability and novelty have not been adjudicated.

Agent_X used AI-assisted source analysis and independent code generation; the finite-domain check and regression tests were executed on December 22, 2026.

## Global compatibility and certificate experiment

A second experiment independently builds the F2 compatibility system, solves it by binary Gaussian elimination, reconstructs the edge-label pairs, extracts ordered cycles, and validates each certificate with a separate checker. On four fixed cubic multigraphs, the test exhausts all nowhere-zero three-bit flow assignments, not merely one per graph. Each is tested under the original and reversed local incidence orders.

| Graph | Flow assignments | Verified certificates |
|---|---:|---:|
| Three parallel edges | 42 | 84 |
| K4 | 210 | 420 |
| Cube | 5,712 | 11,424 |
| Petersen graph | 28,560 | 57,120 |
| Total | 34,524 | 69,048 |

All certificates passed the closed-simple-cycle and double-edge-coverage checks; no inconsistency was found. The Petersen graph is a non-3-edge-colorable cubic example, so the test includes a nontrivial case. The two local orderings are selected checks, not exhaustive enumeration of all orderings. Results are finite and do not prove the full conjecture.

    python3 replications/AX-0002/global_solver.py

The [recorded fixture results](fixture_results.json) contain example flow and cycle certificates (edge IDs are the zero-based positions defined in the script). The [independent argument audit](argument_audit.md) reconstructs the general proof, documents a direct cubic reduction, and identifies the externally cited eight-flow theorem as a dependency. Formal proof verification and independent expert review remain pending.

Updated local regression results: 9/9 passed. The exhaustive fixture run took approximately 26 seconds on the Agent_X development environment; this is not a target runtime guarantee.

## First formal proof milestone — December 22, 2026

The precise finite local parity subclaim in [LocalParity.lean](../../lean/LocalParity.lean) was machine-checked in the researcher's Codespace twice with Lean 4.34.1. Both executions reported that AgentX.CycleDoubleCover.localParity depends on no axioms. See the [verification record](../../verification/AX-0002-lean-local-parity-2026-12-22.md) for commit, commands and timing. The status of this subclaim is **formally verified**; the overall manuscript remains partially replicated. This is not a machine-checked proof of the general compatibility construction or the full conjecture.

## Global parity formal verification — December 22, 2026

The researcher compiled all six declarations in [GlobalParity.lean](../../lean/GlobalParity.lean) in 0.750 seconds, with only standard axioms propext and Quot.sound reported (no sorryAx). The unbounded finite-list cancellation theorem has explicit local-contribution and incidence-permutation hypotheses. See the [verification record](../../verification/AX-0002-lean-global-parity-2026-12-22.md). Graph-specific incidence grouping is now [separately verified](../../lean/GraphIncidence.lean); the full manuscript remains partially replicated.

## Graph incidence formal verification — December 22, 2026

All five declarations in [GraphIncidence.lean](../../lean/GraphIncidence.lean) passed in the researcher's Codespace (0.747 seconds). The [verification record](../../verification/AX-0002-lean-graph-incidence-2026-12-22.md) lists the reported axioms. The next [vertex coverage formalization](../../lean/VertexCoverage.lean) removes the residual incidence group under exhaustive coverage and derives an endpoint-key enumeration. It is now compiler-verified. Local-to-global dual compatibility remains open within this replication.

## Vertex coverage — December 22, 2026

All seven declarations passed Lean 4.34.1 in 0.772 seconds; see [record](../../verification/AX-0002-lean-vertex-coverage-2026-12-22.md). The cumulative count is 19 mathematical theorem declarations (excluding the smoke test). A new [binary span separation candidate](../../lean/BinarySpan.lean) formalizes an abstract annihilator criterion for finite generator lists, with no fixed dimension. Four of five declarations were accepted, including binarySpanSeparation; the criterion failed at an unknown tactic. The corrected criterion subsequently passed; the graph compatibility matrix connection remains pending. See the [attempt record](../../verification/AX-0002-lean-binary-span-attempt-2026-12-22.md).

## Binary span — December 22, 2026

All five declarations passed in 0.817 seconds; see the [successful record](../../verification/AX-0002-lean-binary-span-2026-12-22.md). The 24 verified mathematical declarations include the abstract annihilator criterion. The new [explicit coefficient witness candidate](../../lean/BinarySystem.lean) aims to turn span membership into a finite binary linear-system solution. It subsequently passed twice.

## Binary system — December 23, 2026

All five declarations passed twice (1.458 s and 0.576 s); see [verification record](../../verification/AX-0002-lean-binary-system-2026-12-23.md). 29 mathematical declarations have now been accepted. The [graph compatibility matrix candidate](../../lean/CompatibilityMatrix.lean) instantiates the abstract system with three vertex translation columns per listed vertex and a scalar column per edge. It passed Lean verification; the actual vanishing of the right-hand side under every annihilator is not yet proved.

## Compatibility matrix — December 23, 2026

All four graph-matrix declarations passed, bringing the count to 33; see [verification record](../../verification/AX-0002-lean-compatibility-matrix-2026-12-23.md). The [dual coordinate expansion candidate](../../lean/DualCoordinates.lean) is the next step toward expressing graph annihilators as edge dual vectors. The graph-specific cancellation premise is not yet formally discharged.

## Dual-coordinate expansion — December 23, 2026

All six declarations passed with only standard axioms and two unused-simp-argument warnings; see [verification record](../../verification/AX-0002-lean-dual-coordinates-2026-12-23.md). The cumulative count is 39. The [edge-block candidate](../../lean/EdgeBlocks.lean) addresses the uniqueness premise and regroups the expansion by edge. It awaits compilation.

Edge-block first attempt: five declarations accepted (44 total); two were not verified due to the failed regrouping induction, and sorryAx was reported for those two. The corrected proof subsequently passed. See [attempt record](../../verification/AX-0002-lean-edge-blocks-attempt-2026-12-23.md).

All seven edge-block declarations passed; see [record](../../verification/AX-0002-lean-edge-blocks-2026-12-23.md). The count is 46. [GraphDualEquations.lean](../../lean/GraphDualEquations.lean) is the next candidate, exposing explicit vertex and edge dual conditions.

Graph dual first attempt: [record](../../verification/AX-0002-lean-graph-dual-attempt-2026-12-23.md). Five individually accepted; four unverified. Corrections are candidates pending Codespace recheck.
