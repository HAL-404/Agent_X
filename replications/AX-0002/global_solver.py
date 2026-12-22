#!/usr/bin/env python3
"""Bounded, exact GF(2) reconstruction of cycle-cover certificates."""
from collections import Counter
from itertools import product
import json


def incidence(n, edges):
    result = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        if not (0 <= u < n and 0 <= v < n) or u == v:
            raise ValueError("Expected loopless edges with valid vertex IDs")
        result[u].append(i)
        result[v].append(i)
    if any(len(row) != 3 for row in result):
        raise ValueError("Expected a cubic multigraph")
    return result


def solve_binary(rows, variables):
    """Gaussian elimination on integer bitmasks; RHS at bit variables."""
    rows = list(rows)
    pivots = []
    for col in range(variables):
        p = next((i for i in range(len(pivots), len(rows)) if rows[i] >> col & 1), None)
        if p is None:
            continue
        k = len(pivots)
        rows[k], rows[p] = rows[p], rows[k]
        for i in range(len(rows)):
            if i != k and rows[i] >> col & 1:
                rows[i] ^= rows[k]
        pivots.append(col)
    if any(row == 1 << variables for row in rows):
        return None
    return sum(((rows[i] >> variables) & 1) << col for i, col in enumerate(pivots))


def validate_flow(n, edges, flow):
    inc = incidence(n, edges)
    if len(flow) != len(edges) or any(not 1 <= f <= 7 for f in flow):
        raise ValueError("Expected one nonzero three-bit flow value per edge")
    if any(flow[a] ^ flow[b] ^ flow[c] for a, b, c in inc):
        raise ValueError("Flow conservation fails")
    return inc


def find_flows(n, edges):
    """Enumerate the binary cycle space for small fixtures, then 3-coordinate flows."""
    inc = incidence(n, edges)
    m = len(edges)
    if m > 20:
        raise ValueError("Bounded fixture enumerator supports at most 20 edges")
    masks = [sum(1 << e for e in row) for row in inc]
    even = [s for s in range(1 << m)
            if all((s & mask).bit_count() % 2 == 0 for mask in masks)]
    full = (1 << m) - 1
    for a, b, c in product(even, repeat=3):
        if a | b | c == full:
            yield tuple(((a >> e) & 1) | (((b >> e) & 1) << 1)
                        | (((c >> e) & 1) << 2) for e in range(m))


def make_cover(n, edges, flow, reverse=False):
    inc = validate_flow(n, edges, flow)
    if reverse:
        inc = [list(reversed(row)) for row in inc]
    m = len(edges)
    # Local offsets: first and last zero; middle gets first flow value.
    g = {(v, e): 0 for v, row in enumerate(inc) for e in row}
    for v, (a, b, c) in enumerate(inc):
        g[v, b] = flow[a]
    variables = 3 * n + m
    rows = []
    for e, (u, v) in enumerate(edges):
        rhs = g[u, e] ^ g[v, e]
        for k in range(3):
            row = (1 << (3*u+k)) ^ (1 << (3*v+k))
            if flow[e] >> k & 1:
                row ^= 1 << (3*n+e)
            if rhs >> k & 1:
                row ^= 1 << variables
            rows.append(row)
    solution = solve_binary(rows, variables)
    if solution is None:
        raise ArithmeticError("Global compatibility system is inconsistent")
    if any(((row & ((1 << variables)-1) & solution).bit_count() % 2)
           != (row >> variables) for row in rows):
        raise ArithmeticError("Solver produced an invalid assignment")
    t = [(solution >> (3*v)) & 7 for v in range(n)]
    pairs = []
    for e, (u, v) in enumerate(edges):
        a, b = t[u] ^ g[u, e], t[v] ^ g[v, e]
        p, q = {a, a ^ flow[e]}, {b, b ^ flow[e]}
        if len(p) != 2 or p != q:
            raise ArithmeticError("Endpoint labels disagree")
        pairs.append(p)
    cycles = []
    for s in range(8):
        selected = {e for e, p in enumerate(pairs) if s in p}
        at = [[e for e in row if e in selected] for row in inc]
        if any(len(row) not in (0, 2) for row in at):
            raise ArithmeticError("Label subgraph is not 2-regular")
        while selected:
            start_edge = min(selected)
            start, current = edges[start_edge]
            walk = [start_edge]
            selected.remove(start_edge)
            prev = start_edge
            while current != start:
                nxt = next(e for e in at[current] if e != prev)
                if nxt not in selected:
                    raise ArithmeticError("Cycle traversal reused edge")
                selected.remove(nxt)
                walk.append(nxt)
                u, v = edges[nxt]
                current = v if u == current else u
                prev = nxt
            cycles.append(tuple(walk))
    verify_cover(n, edges, cycles)
    return cycles


def verify_cover(n, edges, cycles):
    """Independent certificate checker: ordered, closed simple cycles and 2x coverage."""
    incidence(n, edges)
    used = Counter()
    for cycle in cycles:
        if len(cycle) < 2 or len(set(cycle)) != len(cycle):
            raise ValueError("Invalid cycle length or repeated edge")
        if any(not 0 <= e < len(edges) for e in cycle):
            raise ValueError("Invalid edge ID")
        starts = edges[cycle[0]]
        valid = False
        for start in starts:
            cur, visited = start, {start}
            for i, e in enumerate(cycle):
                u, v = edges[e]
                if cur not in (u, v):
                    break
                cur = v if cur == u else u
                if i == len(cycle)-1:
                    valid = cur == start
                    break
                if cur in visited:
                    break
                visited.add(cur)
            if valid:
                break
        if not valid:
            raise ValueError("Certificate does not describe a simple cycle")
        used.update(cycle)
    if used != Counter({e: 2 for e in range(len(edges))}):
        raise ValueError("Each edge must be covered exactly twice")


FIXTURES = {
    "triple_parallel": (2, [(0, 1)] * 3),
    "K4": (4, [(u, v) for u in range(4) for v in range(u+1, 4)]),
    "cube": (8, [(u, u ^ (1 << k)) for u in range(8) for k in range(3)
                 if u < (u ^ (1 << k))]),
    "Petersen": (10, [(i, (i+1) % 5) for i in range(5)]
                 + [(i, i+5) for i in range(5)]
                 + [(i+5, ((i+2) % 5)+5) for i in range(5)]),
}


def run_fixtures():
    result = {}
    for name, (n, edges) in FIXTURES.items():
        # These fixed small graphs permit full enumeration of their flow spaces.
        tested = 0
        first = None
        for flow in find_flows(n, edges):
            for reverse in (False, True):
                cycles = make_cover(n, edges, flow, reverse=reverse)
                if first is None:
                    first = {"flow": flow, "cycles": cycles}
            tested += 1
        if not tested:
            raise ArithmeticError(f"No verified flow for {name}")
        result[name] = {
            "vertices": n, "edges": len(edges), "flow_assignments": tested,
            "orderings_per_flow": 2, "certificates_checked": 2 * tested,
            "exhaustive_flow_space": True, "example": first,
        }
    return result


if __name__ == "__main__":
    print(json.dumps(run_fixtures(), indent=2))
