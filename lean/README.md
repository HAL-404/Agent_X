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
