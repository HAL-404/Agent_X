# AX-0002 dual-coordinate expansion verification — 2026-12-23

Evidence: researcher-supplied Codespaces terminal transcript, not independently rerun by the assistant. Revision bc506553953db684e9af26d015dc2e14fa80efb947fa9b158302ac2d68cf5be1 (bc50655 in the fast-forward); pinned Lean 4.34.1.

All six declarations accepted, each reporting propext and Quot.sound, without sorryAx:

- restrictedCons
- weightedUnitEval
- restrictedFunctionalExpansion
- functionalCoordinateExpansion
- compatibilityRowsCover
- compatibilityFunctionalExpansion

Two unused simp argument warnings in weightedUnitEval (lines 46 and 51, argument h); no errors. No elapsed timing supplied. Cumulative accepted mathematical declarations: 39 (excluding smoke). The warnings are retained in the evidence; removal of the two redundant arguments is a new unverified source cleanup.

Scope: coordinate expansion under a duplicate-free exhaustive enumeration; coverage of the concrete row list is proved, uniqueness still a premise. The graph annihilator and right-hand-side cancellation remain unfinished.
