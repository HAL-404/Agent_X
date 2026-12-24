# Lean formalization workspace

Pinned toolchain: Lean 4.34.1.

- `Smoke.lean`: a basic infrastructure check.
- `LocalParity.lean`: a direct formal statement of the finite AX-0002 parity identity, using only Lean's bundled libraries. It encodes each vector by a natural number 0 through 7 and checks the implication over all 4,096 quadruples; the hypotheses choose the admissible cases. It uses ordinary `decide`, not `native_decide`.

Run from repository root:

    cd lean
    lean --version
    lean Smoke.lean
    lean LocalParity.lean

Record the exact output of `#print axioms`. The researcher's Codespace accepted the local theorem twice on December 22, 2026 under the pinned Lean compiler, reporting no axiom dependencies. See the [verification record](../verification/AX-0002-lean-local-parity-2026-12-22.md). The finite theorem does not establish the complete Cycle Double Cover Conjecture.

The Python check already passed independently; this is a separate proof-checking experiment.

## Global parity cancellation (verified)

`GlobalParity.lean` formulates the unbounded list-level cancellation theorem: if vertex incidence rows flatten to a permutation of the edge-indicator list with each entry duplicated, the sum of the per-vertex residues vanishes modulo two. A second theorem transfers this to a supplied list of local contributions, assuming they equal the vertex residues. It deliberately makes the two premises explicit; connecting these premises to graph incidence and the verified local claim is still work in progress.

    cd lean
    time lean GlobalParity.lean

The researcher successfully compiled all six theorems under Lean 4.34.1 on December 22, 2026. See the [global parity verification record](../verification/AX-0002-lean-global-parity-2026-12-22.md).

## Graph incidence bookkeeping (verified)

`GraphIncidence.lean` constructs the two endpoint occurrences for an arbitrary finite edge list, groups incidences by natural-number vertex keys, and retains any remaining entries as a separate group. It proves a permutation statement showing that the regrouping preserves multiplicities and that dropping vertex tags yields every edge indicator twice. It imports the proven abstract global parity lemma. The remainder group is intentional; a separate proof must show that an exhaustive vertex enumeration leaves it empty and that the local theorem applies to every actual vertex group. This is not a proof of global linear-system solvability.

From the Lean directory:

    builddir="$(mktemp -d)"
    lean -o "$builddir/GlobalParity.olean" GlobalParity.lean
    LEAN_PATH="$builddir" lean GraphIncidence.lean

The researcher compiled all five declarations in 0.747 seconds on December 22, 2026; see the [incidence verification record](../verification/AX-0002-lean-graph-incidence-2026-12-22.md).

## Vertex coverage (verified)

`VertexCoverage.lean` removes the residual row when the supplied vertex keys cover every incidence. It proves that each actual group contains only one vertex key and that endpoint-derived keys give a complete enumeration (possibly with repeated keys and empty rows). The parity cancellation is then stated without the residual row. All seven theorems passed in the researcher's Codespace in 0.772 seconds; see the [verification record](../verification/AX-0002-lean-vertex-coverage-2026-12-22.md). It does not establish cubic local dual assignments.

    builddir="$(mktemp -d)"
    export LEAN_PATH="$builddir"
    lean -o "$builddir/GlobalParity.olean" GlobalParity.lean
    lean -o "$builddir/GraphIncidence.olean" GraphIncidence.lean
    lean VertexCoverage.lean

## Binary span separation (verified)

`BinarySpan.lean` defines Boolean-valued vectors, pointwise XOR, additive functionals and finite generated span. It establishes a general separation theorem by induction on the generating family: given a target outside the old span and outside the enlarged span, separators for d and d+g can kill the new generator g, either individually or by addition. This establishes the annihilator criterion for the encoded span. It has no bound on the number of generators or coordinate type. The graph compatibility matrix and its annihilators still must be connected to this abstract result.

    lean BinarySpan.lean

First compiler attempt: four of five declarations accepted (including the general separation theorem); the criterion failed at an unavailable tactic and reported sorryAx. The corrected criterion uses an explicit case split and all five declarations subsequently passed in 0.817 seconds; see the [successful record](../verification/AX-0002-lean-binary-span-2026-12-22.md). See the [attempt record](../verification/AX-0002-lean-binary-span-attempt-2026-12-22.md).

## Explicit binary-system witnesses (verified)

`BinarySystem.lean` defines a pointwise XOR sum of selected columns with one Boolean coefficient per column. It proves an equivalence between recursive span membership and the existence of an exact-length coefficient list, followed by the corresponding annihilator criterion for all coordinate equations. All five declarations passed twice, with no sorryAx reported. See the [verification record](../verification/AX-0002-lean-binary-system-2026-12-23.md). Graph-specific annihilator identification remains separate.

    builddir="$(mktemp -d)"
    export LEAN_PATH="$builddir"
    lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
    lean BinarySystem.lean

## Graph compatibility matrix (verified)

`CompatibilityMatrix.lean` defines each row as an edge ID and one of three coordinates, constructs three translation columns for each supplied vertex and one scalar column for each edge, and sets the right-hand side to the XOR of the endpoint offsets. Its four theorems specialize the verified binary-system criterion to those columns, distinguishing vertex and edge annihilation. The list of vertices is supplied (eventually prove coverage and distinctness); offsets and flows are supplied (eventually prove cubic local constraints). This is not yet an existence theorem for compatible edge labels. All four passed in the researcher's Codespace; see the [record](../verification/AX-0002-lean-compatibility-matrix-2026-12-23.md).

    builddir="$(mktemp -d)"
    export LEAN_PATH="$builddir"
    lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
    lean -o "$builddir/BinarySystem.olean" BinarySystem.lean
    lean CompatibilityMatrix.lean

## Dual functional coordinate expansion (verified)

`DualCoordinates.lean` proves an additive functional expansion as an XOR of selected unit-coordinate evaluations, using a supplied exhaustive duplicate-free coordinate enumeration. It constructs and proves coverage of the concrete edge-coordinate list; absence of duplicates remains an explicit premise for the specialization. All six declarations passed; see the [record](../verification/AX-0002-lean-dual-coordinates-2026-12-23.md). Next obligations include identifying vertex and edge annihilator conditions as local three-bit dual equations and proving right-hand-side cancellation.

    builddir="$(mktemp -d)"
    export LEAN_PATH="$builddir"
    lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
    lean -o "$builddir/BinarySystem.olean" BinarySystem.lean
    lean -o "$builddir/CompatibilityMatrix.olean" CompatibilityMatrix.lean
    lean DualCoordinates.lean

## Edge-coordinate blocks (verified)

`EdgeBlocks.lean` establishes uniqueness of the concrete row enumeration and unconditional coordinate expansion. Five of seven declarations passed; edge-block regrouping failed because simplification unfolded the tail flatMap before the induction hypothesis could apply. The corrected proof preserves the statement and all seven declarations subsequently passed; see [attempt record](../verification/AX-0002-lean-edge-blocks-attempt-2026-12-23.md). The graph-specific identification of annihilator conditions and the right-hand-side cancellation are still pending.

    builddir="$(mktemp -d)"
    export LEAN_PATH="$builddir"
    lean -o "$builddir/BinarySpan.olean" BinarySpan.lean
    lean -o "$builddir/BinarySystem.olean" BinarySystem.lean
    lean -o "$builddir/CompatibilityMatrix.olean" CompatibilityMatrix.lean
    lean -o "$builddir/DualCoordinates.olean" DualCoordinates.lean
    lean EdgeBlocks.lean

## Explicit graph dual equations (candidate)

`GraphDualEquations.lean` proposes the three-coordinate dot product representation for edge blocks, isolation of a scalar edge column, and XOR sums for vertex translation and right-hand-side evaluations. Five declarations were individually accepted and four remain unverified after two lemma failures; [first attempt and proposed fix](../verification/AX-0002-lean-graph-dual-attempt-2026-12-23.md). The corrected candidate awaits verification. Cubic incidences and the local parity theorem must still be connected to these equations to discharge global annihilator cancellation.

## Strong BSD integer models (verified)

`StrongBSDLinear.lean` checks elementary integer analogues of a one-row kernel and a degenerate symmetric two-by-two height matrix, not an arithmetic theorem about BSD. First attempt: `nonzeroDiagonalDegenerate` passed with no axioms; `oneRowKernel` failed at simplification. [Attempt record](../verification/AX-0004-lean-linear-attempt-2026-12-23.md). The correction passed; see [verification record](../verification/AX-0004-lean-linear-2026-12-23.md). Run `lean StrongBSDLinear.lean` independently; no Mathlib installation required.

## Strong BSD determinant models (verified)

`StrongBSDDeterminant.lean` proposes rank-two determinant multiplication, lattice change, unimodular invariance and trivial kernel for nonzero determinant. The first attempt accepted five of six declarations; after the subtraction rewrite correction all six passed twice. See [verification record](../verification/AX-0004-lean-determinant-2026-12-23.md) and [first attempt](../verification/AX-0004-lean-determinant-attempt-2026-12-23.md). These are integer-model claims, not BSD itself. Build `StrongBSDLinear.lean` to a temporary `.olean` first, then check `StrongBSDDeterminant.lean` with that directory as `LEAN_PATH`.
