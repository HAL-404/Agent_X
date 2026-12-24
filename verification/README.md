# Repeatable verification

Agent_X runs bounded GitHub Actions checks on the main branch, pull requests, and manual requests. The workflow uses read-only repository permissions and no credentials beyond checkout.

- Source integrity: compare all archived PDF files with the SHA-256 manifest.
- AX-0002: execute the exhaustive local parity check for the Cycle Double Cover source.
- Python regressions: validate the checker and demonstrate detection of corrupted and unlisted source files.
- Lean smoke test: install the pinned Lean 4.34.1 toolchain, check a small original theorem, and print its axioms. This checks infrastructure; the separate LocalParity.lean checks the specific finite mathematical subclaim.

The Python steps also run locally from the repository root:

    python3 scripts/check_sources.py
    python3 replications/AX-0002/verify_local_parity.py
    python3 -m unittest discover -s tests -v

The Lean step does not build the upstream OpenAI library. It deliberately avoids its large dependency and storage footprint until a targeted proof plan is established. Workflow logs report results for the exact repository commit. A passing job is not a certification of an entire mathematical manuscript.

Recorded upstream research clone (researcher Codespace, December 22, 2026): https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2 . The OpenAI clone is separate from the tracked Agent_X files.

The second AX-0002 check runs the full finite flow spaces of four fixed graphs and independently validates output certificates:

    python3 replications/AX-0002/global_solver.py

The check is also included in the bounded research-checks CI job.

### Codespace verification and CI incident

On December 22, 2026, the researcher successfully executed the local parity theorem twice. See [AX-0002 verification record](AX-0002-lean-local-parity-2026-12-22.md). Both jobs of [workflow run 51121814817](https://github.com/HAL-404/Agent_X/actions/runs/51121814817) failed before tests at checkout: Git could not find the event commit as a remote ref. The checkout is adjusted to fetch the named event ref with history and then require exact equality between HEAD and GITHUB_SHA before any tests. If the ref has moved or the commit does not match, the job must fail rather than misattribute evidence. This is a proposed infrastructure fix pending a fresh CI run. Manual dispatch from the Codespace returned HTTP 403; no credential permissions were expanded.

Additional Codespace checkpoint: [graph incidence verification](AX-0002-lean-graph-incidence-2026-12-22.md) (five declarations accepted; no sorryAx reported).

Additional Codespace checkpoint: [vertex coverage verification](AX-0002-lean-vertex-coverage-2026-12-22.md) (seven declarations accepted; no sorryAx reported).

Additional Codespace checkpoint: [binary span first attempt](AX-0002-lean-binary-span-attempt-2026-12-22.md) — four declarations accepted, one failed; corrected criterion subsequently passed.

Additional Codespace checkpoint: [binary span verification](AX-0002-lean-binary-span-2026-12-22.md) — five declarations accepted; no sorryAx reported.

Additional Codespace checkpoint: [binary-system verification](AX-0002-lean-binary-system-2026-12-23.md) — five declarations accepted twice; no sorryAx reported.

Additional Codespace checkpoint: [compatibility matrix verification](AX-0002-lean-compatibility-matrix-2026-12-23.md) — four declarations accepted; no sorryAx reported.

Additional Codespace checkpoint: [dual coordinate expansion](AX-0002-lean-dual-coordinates-2026-12-23.md) — six declarations accepted; two linter warnings; no sorryAx reported.

Additional Codespace checkpoint: [edge-block first attempt](AX-0002-lean-edge-blocks-attempt-2026-12-23.md) — five declarations accepted and two not verified; corrected proof subsequently passed.

Additional Codespace checkpoint: [edge-block verification](AX-0002-lean-edge-blocks-2026-12-23.md) — seven declarations accepted; no sorryAx reported.

Additional Codespace checkpoint: [graph dual first attempt](AX-0002-lean-graph-dual-attempt-2026-12-23.md) — module failed; five declarations individually accepted, four not verified; correction pending recheck.

Strong BSD integer models: [first Codespace attempt](AX-0004-lean-linear-attempt-2026-12-23.md) — one declaration accepted without axioms, one failed at simplification; correction pending recheck.

Strong BSD integer models: [successful Codespace check](AX-0004-lean-linear-2026-12-23.md) — both declarations accepted with no sorryAx reported. Rank-two determinant candidates await verification.

Strong BSD rank-two determinant models: [first attempt](AX-0004-lean-determinant-attempt-2026-12-23.md) — five declarations accepted individually, one failed; correction pending recheck.

Strong BSD rank-two determinant models: [successful Codespace verification and end-of-day checkpoint](AX-0004-lean-determinant-2026-12-23.md) — all six declarations accepted twice, plus the two prior integer lemmas. No sorryAx reported.
