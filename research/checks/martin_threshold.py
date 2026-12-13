"""Finite diagnostics for the two cuts and the threshold in martin.tex.

Use only the Python standard library. The left graph is fixed before a
continuation is attached. We test every zero/three valuation on its edges.
In particular the graph can contain zero-weight cycles. The checks concern
deterministic assertions only, not the tail bounds or any limit theorem.
"""

from heapq import heappop, heappush
from itertools import product
from random import Random

H = range(3)
I, J, S, M = 0, 2, 2, 3


def edges():
    for x in range(4):
        for y in H:
            yield (x, y), (x + 1, y)
    for x in range(5):
        for y in range(len(H) - 1):
            yield (x, y), (x, y + 1)


def adjacency(weights):
    g = {}
    for (a, b), w in weights.items():
        g.setdefault(a, []).append((b, w))
        g.setdefault(b, []).append((a, w))
    return g


def dist(g, a):
    pq = [(0, a)]
    costs = {}
    while pq:
        d, v = heappop(pq)
        if v not in costs:
            costs[v] = d
            for z, w in g[v]:
                if z not in costs:
                    heappush(pq, (d + w, z))
    return costs


def arrivals(left):
    # All choices before the last zero, then a crossing with both
    # vertical faces omitted. The cut is the first visit to S.
    prefix = adjacency({e: w for e, w in left.items() if e[1][0] < S})
    crossing = adjacency({e: w for e, w in left.items()
                          if e[0][0] != e[1][0] or 0 < e[0][0] < S})
    price = {i: dist(prefix, (0, i)) for i in (I, J)}
    d = {h: dist(crossing, (0, h)) for h in H}
    for l, h in product(H, repeat=2):
        if l >= h:
            continue
        row = [d[l][S, k] - d[h][S, k] for k in H]
        assert row == sorted(row)
    combined = []
    tied = False
    for i, starts in [(I, (0, 1)), (J, (2,))]:
        a = []
        for y in H:
            vals = [price[i][0, h] + d[h][S, y] for h in starts]
            a.append(min(vals))
            tied |= vals.count(a[-1]) > 1
        combined.append(a)
    A, B = combined
    f = [a - b for a, b in zip(A, B)]
    assert f == sorted(f)
    return A, B, f, tied


def test(left, right, info, counts):
    A, B, f, tied = info
    g = adjacency({**left, **right})
    costs = {i: dist(g, (0, i)) for i in (I, J)}
    suffix = [dist(g, (S, y)) for y in H]
    gaps = [costs[I][M, k] - costs[J][M, k] for k in H]
    # A prefix with this equality can be part of a minimizing walk.
    # Treat every minimizer, without a tie-breaking convention.
    good = {i: [[y for y in H
                 if a[y] + suffix[y][M, k] == costs[i][M, k]]
                for k in H] for i, a in [(I, A), (J, B)]}
    counts["environments"] += 1
    counts["prefix ties"] += int(tied)
    for lower, upper in product(H, repeat=2):
        if upper > lower + 1 or gaps[lower] >= gaps[upper]:
            continue
        for threshold in range(gaps[lower] + 1, gaps[upper]):
            eligible = [y for y in H if f[y] < threshold]
            cutoff = max(eligible, default=-1)
            for a, b in product(good[I][lower], good[J][upper]):
                counts["strict comparisons"] += 1
                counts["downward excursions"] += int(upper < lower)
                counts["ties at cutoff level"] += int(threshold in f)
                assert a <= cutoff < b
                distance = max(abs(lower - a), abs(upper - b))
                assert max(abs(lower - cutoff), abs(upper - cutoff)) <= distance + 1
                assert gaps[upper] - gaps[lower] <= 2 * dist(g, (M, lower))[M, upper]


def main():
    left_edges = [e for e in edges() if e[0][0] < S]
    right_edges = [e for e in edges() if e[0][0] >= S]
    assert len(left_edges) == 10 and len(right_edges) == 12
    rng = Random(26052026)
    continuations = [dict.fromkeys(right_edges, w) for w in (0, 3)]
    for _ in range(14):
        continuations.append({e: rng.choice((0, 3)) for e in right_edges})
    # This continuation can make the lower path go behind the destination
    # column and return above the other path, reversing the ordering.
    free = {((2, 0), (3, 0)), ((3, 0), (4, 0)),
            ((4, 0), (4, 1)), ((4, 1), (4, 2)), ((3, 2), (4, 2)),
            ((2, 1), (2, 2)), ((2, 1), (3, 1))}
    continuations.append({e: 0 if e in free else 3 for e in right_edges})
    counts = dict.fromkeys(["environments", "prefix ties", "strict comparisons",
                            "downward excursions", "ties at cutoff level"], 0)
    for row in product((0, 3), repeat=len(left_edges)):
        left = dict(zip(left_edges, row))
        info = arrivals(left)
        for right in continuations:
            test(left, right, info, counts)
    assert counts["environments"] == 2 ** 10 * len(continuations)
    assert min(counts.values()) > 0
    for name, count in counts.items():
        print(f"{name}: {count}")


if __name__ == "__main__":
    main()
