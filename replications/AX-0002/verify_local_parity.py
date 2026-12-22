#!/usr/bin/env python3
"""Exhaustive check of the local identity in AX-0002, Lemma 2.2, Eq. (9)."""
from collections import Counter
from itertools import product
import json

VECTORS = range(8)
NONZERO = range(1, 8)


def dot(a: int, b: int) -> int:
    """Pairing of 3-bit vector and dual coordinates over F_2."""
    return (a & b).bit_count() % 2


def check_identity() -> dict[str, int]:
    counts = Counter()
    for x, y in product(NONZERO, repeat=2):
        if x == y:
            continue
        z = x ^ y
        counts["ordered_flow_pairs"] += 1
        # The local sets of Eq. (3), for all translations.
        for t in VECTORS:
            local_sets = ({t, t ^ x}, {t ^ x, t ^ z}, {t, t ^ z})
            occurrences = Counter(s for pair in local_sets for s in pair)
            if set(occurrences.values()) != {2} or any(len(p) != 2 for p in local_sets):
                raise ArithmeticError(f"Local triangle failure: x={x}, y={y}, t={t}")
            counts["translated_triangles"] += 1
        # Eta_c is forced by the vertex equation over F_2.
        for a, b in product(VECTORS, repeat=2):
            c = a ^ b
            counts["candidate_dual_pairs"] += 1
            if dot(a, x) or dot(b, y) or dot(c, z):
                continue
            counts["admissible_dual_pairs"] += 1
            lam = dot(b, x)
            counts[f"lambda_{lam}"] += 1
            nonzero_parity = sum(eta != 0 for eta in (a, b, c)) % 2
            if lam != nonzero_parity:
                raise ArithmeticError(
                    f"Counterexample: x={x}, y={y}, eta_a={a}, eta_b={b}, eta_c={c}"
                )
    return dict(sorted(counts.items()))


if __name__ == "__main__":
    print(json.dumps(check_identity(), indent=2))
