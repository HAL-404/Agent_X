# AX-0002 local parity — Codespace verification record

Date: December 22, 2026. Evidence: researcher supplied terminal transcript, not a CI log. Repository revision observed in pull: 389603b (full recorded upstream Agent_X commit: 389603b43b077a4eb81148ff9c392b25eb8f7917340f7d6a6c44b4567c4e6b31).

Toolchain: Lean 4.34.1, x86_64-unknown-linux-gnu, Lean compiler commit 5045d0056413266e57c625dcd7c365b10e377c52. The researcher executed the source integrity check, local parity script, global solver, nine regression tests and both Lean files.

## Reproduction commands

    cd lean
    lean --version
    lean Smoke.lean
    time lean LocalParity.lean

Both runs returned:

    'agentX_add_zero' does not depend on any axioms
    'AgentX.CycleDoubleCover.localParity' does not depend on any axioms

Observed elapsed wall times: 7.097 seconds and 5.354 seconds. The transcript contains no Lean errors. Source integrity 5/5 PDF files; nine regression tests passed; 336 admissible local pairs; 69,048 cycle certificates checked across four fixtures.

## Scope and qualification

The theorem checks the explicit bounded implication from the finite parity identity, with all four inputs drawn from List.range 8. It is a machine-checked result for that encoded proposition, not a proof that every bridgeless graph admits a cycle double cover. Correspondence of the finite encoding to the vector-space formulation has been analyzed in the replication notes; global duality, graph reduction, and the classical eight-flow prerequisite remain to be formalized or connected to established formal results. CI has not yet reproduced this successful local run.

GitHub Actions run 51121814817 failed before mathematics tests in both jobs with a remote-ref checkout error. The separate manual workflow dispatch request returned HTTP 403. These are infrastructure issues rather than mathematical failures.
