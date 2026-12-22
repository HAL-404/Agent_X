# AX-0002 binary span verification — 2026-12-22

Evidence: researcher-supplied Codespaces transcript, not independently rerun by the assistant. Source revision 1ca3c1efd82e6e0d64e02fc2a361a2ebf004a21d8351e63c4f8e321070526a6c (1ca3c1e in preceding fast-forward); pinned Lean 4.34.1.

| Declaration | Reported axioms |
| --- | --- |
| binaryXorRightFalse | none |
| binaryXorInterchange | none |
| binarySpanSound | propext |
| binarySpanSeparation | propext, Classical.choice, Quot.sound |
| binarySpanAnnihilatorCriterion | propext, Classical.choice, Quot.sound |

Elapsed 0.817 s; user 0.491 s; sys 0.302 s. No sorryAx reported. All five declarations accepted. The [first failed attempt](AX-0002-lean-binary-span-attempt-2026-12-22.md) remains preserved.

Run from lean/:

```bash
time lean BinarySpan.lean
```

Scope: general finite binary generator list with arbitrary Boolean-valued coordinate type; separation and annihilator criterion hold for the recursive span encoding. There are now 24 accepted mathematical declarations across research checkpoints (excluding smoke). The next work must connect the recursive span to explicit coefficient witnesses, instantiate the graph matrix, and establish its specific annihilator condition. This result alone does not establish the manuscript's full theorem.
