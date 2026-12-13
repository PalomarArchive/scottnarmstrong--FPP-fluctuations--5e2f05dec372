"""Finite tests of the strip comparisons in Section 4 of boundary.tex.

Enumerate every zero-one configuration on a strip of width three with
three heights. Also test a longer strip in which an optimal path must
return to the left of the cut. Only the Python standard library is needed.
These tests do not address probability tails or limiting laws.
"""

from heapq import heapify, heappop, heappush
from itertools import product


def edges(m, heights):
    for x in range(m):
        for y in heights:
            yield (x, y), (x + 1, y)
    for x in range(1, m):
        for y in heights[:-1]:
            yield (x, y), (x, y + 1)


def graph(weights, left, right, omit_left=True):
    """The right face always omits vertical edges."""
    adjacency = {}
    for (a, b), cost in weights.items():
        if a[0] < left or b[0] > right:
            continue
        if a[0] == b[0] and (a[0] == right or (omit_left and a[0] == left)):
            continue
        adjacency.setdefault(a, []).append((b, cost))
        adjacency.setdefault(b, []).append((a, cost))
    return adjacency


def distances(adjacency, prices):
    """Multi-source Dijkstra with arbitrary initial prices."""
    queue = [(price, point) for point, price in prices.items()]
    heapify(queue)
    values = {}
    while queue:
        price, a = heappop(queue)
        if a not in values:
            values[a] = price
            for b, cost in adjacency[a]:
                if b not in values:
                    heappush(queue, (price + cost, b))
    return values


def tv_diff(g, h):
    diff = [u - v for u, v in zip(g, h)]
    return sum(abs(u - v) for u, v in zip(diff, diff[1:]))


def check(weights, heights, n, m, p=0):
    prefix = graph(weights, 0, n)
    full = graph(weights, 0, m)
    d = []
    for i in heights:
        dist = distances(prefix, {(0, i): 0})
        d.append([dist[n, y] for y in heights])
    for low, high in zip(d, d[1:]):
        gaps = [b - a for a, b in zip(low, high)]
        assert all(x >= y for x, y in zip(gaps, gaps[1:]))

    def solve(price):
        costs, exits = [], []
        for row in d:
            options = [a + b for a, b in zip(row, price)]
            best = min(options)
            costs.append(best)
            exits.append([y for y, v in zip(heights, options) if v == best])
        return costs, exits

    short, short_hits = solve([-p * y for y in heights])
    terminal = {(m, y): -p * y for y in heights}
    whole = distances(full, terminal)
    long, long_hits = solve([whole[n, y] for y in heights])
    assert long == [whole[0, i] for i in heights]
    pinned = [row[heights.index(0)] for row in d]
    # The correction p*i and the three centering constants cancel in TV.
    variation = tv_diff(long, short) + tv_diff(pinned, short)
    accepted = 0
    for delta in (1, 2, 8):
        plus, upper = solve([-(p + delta) * y for y in heights])
        minus, lower = solve([-(p - delta) * y for y in heights])
        width = [a - b for a, b in zip(minus, plus)]
        assert all(x <= y for x, y in zip(width, width[1:]))
        lo, hi = min(lower[-1]), max(upper[0])
        if lo > 0 or hi < 0:
            continue
        if not all(any(lo <= y <= hi for y in hits[i])
                   for hits in (short_hits, long_hits) for i in (0, -1)):
            continue
        # The extreme starts suffice, even when some minimizers tie.
        for hits in (short_hits, long_hits):
            assert all(any(lo <= y <= hi for y in row) for row in hits)
        for g in (short, long, pinned):
            for i in range(len(heights) - 1):
                assert (plus[i + 1] - plus[i] <= g[i + 1] - g[i]
                        <= minus[i + 1] - minus[i])
        assert variation <= 2 * (width[-1] - width[0])
        accepted += 1
    return accepted, long, solve


def test_binary():
    heights = (-1, 0, 1)
    pairs = list(edges(3, heights))
    total = ties = brackets = 0
    for bits in product((0, 1), repeat=len(pairs)):
        count, _, solve = check(dict(zip(pairs, bits)), heights, 2, 3)
        total += 1
        ties += any(len(row) > 1 for row in solve([0, 0, 0])[1])
        brackets += count
    assert total == 8192 and ties > 0 and brackets > 0
    print(f"Passed {total} configurations including {ties} with tied exits")
    print(f"Passed {brackets} simultaneous comparisons of all three profiles")


def test_return():
    heights = tuple(range(-3, 4))
    weights = {edge: 3 for edge in edges(6, heights)}
    corners = [(0, -2), (4, -2), (4, 0), (2, 0), (2, 2), (6, 2)]
    for a, b in zip(corners, corners[1:]):
        u, v = sorted((a, b))
        while u != v:
            w = (u[0] + int(u[0] < v[0]), u[1] + int(u[1] < v[1]))
            weights[u, w] = 0
            u = w
    count, unrestricted, solve = check(weights, heights, 3, 6)
    # Even if the continuation uses vertical edges on the cut, forbidding
    # a return to column two destroys the zero-cost path.
    right = graph(weights, 3, 6, omit_left=False)
    suffix = distances(right, {(6, y): 0 for y in heights})
    constrained, _ = solve([suffix[3, y] for y in heights])
    i = heights.index(-2)
    assert count > 0 and unrestricted[i] == 0 < constrained[i]
    for p in (-1, 1):
        check(weights, heights, 3, 6, p)
    print(f"Returning path costs 0 and imposing a single cut costs {constrained[i]}")


if __name__ == "__main__":
    test_binary()
    test_return()
