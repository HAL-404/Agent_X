# AX-0002 global parity — Codespace verification record

Date: December 22, 2026. Evidence: researcher-provided Codespace terminal transcript. The pull showed revision 50104da; full recorded Agent_X revision 50104dace2f22de3dcd88d4146ed5ecf37977b0134e78b9abe3d610b765ccc5d. Toolchain Lean 4.34.1 pinned by repository.

Command: `time lean GlobalParity.lean` from lean/.

Elapsed: real 0.750 s; user 0.565 s; sys 0.266 s.

| Declaration (namespace AgentX.CycleDoubleCover) | Reported dependencies |
|---|---|
| totalAppend | propext |
| totalDouble | propext, Quot.sound |
| totalPermutation | propext, Quot.sound |
| vertexParity | propext, Quot.sound |
| globalParityCancellation | propext, Quot.sound |
| globalContributionCancellation | propext, Quot.sound |

All six statements were accepted by the compiler, with no sorryAx or custom axioms reported. propext and Quot.sound are standard Lean axioms; see https://lean-lang.org/doc/reference/latest/Axioms/ and https://lean-lang.org/doc/reference/latest/ValidatingProofs/.

Scope: unbounded finite-list accounting, conditional on the explicit local and incidence-permutation premises in the relevant theorems. This does not yet establish the graph-specific premises, existence of a global solution, or the full CDC theorem. The evidence is a researcher-run Codespace transcript; a CI result was not yet available when this record was created.
