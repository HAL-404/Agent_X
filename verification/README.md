# Repeatable verification

Agent_X runs bounded GitHub Actions checks on the main branch, pull requests, and manual requests. The workflow uses read-only repository permissions and no credentials beyond checkout.

- Source integrity: compare all archived PDF files with the SHA-256 manifest.
- AX-0002: execute the exhaustive local parity check for the Cycle Double Cover source.
- Python regressions: validate the checker and demonstrate detection of corrupted and unlisted source files.
- Lean smoke test: install the pinned Lean 4.34.1 toolchain, check a small original theorem, and print its axioms. This checks infrastructure only.

The Python steps also run locally from the repository root:

    python3 scripts/check_sources.py
    python3 replications/AX-0002/verify_local_parity.py
    python3 -m unittest discover -s tests -v

The Lean step does not build the upstream OpenAI library. It deliberately avoids its large dependency and storage footprint until a targeted proof plan is established. Workflow logs report results for the exact repository commit. A passing job is not a certification of an entire mathematical manuscript.

Recorded upstream research clone (researcher Codespace, December 22, 2026): https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2 . The OpenAI clone is separate from the tracked Agent_X files.

The second AX-0002 check runs the full finite flow spaces of four fixed graphs and independently validates output certificates:

    python3 replications/AX-0002/global_solver.py

The check is also included in the bounded research-checks CI job.
