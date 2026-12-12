#!/usr/bin/env python3
"""Check a five-layer integrality gap at strip width 11, using integers only."""
from collections import Counter
from itertools import product

T = {(0, 0)} | {(u, v) for u, v in product(range(-3, 4), repeat=2)
                if abs(u) + abs(v) == 3}
S = {0, 7, 14, 21}
F = [[0, 7, 14, 21, 22, 23, 32, 39], [0, 7, 14, 25, 30, 32, 39],
     [0, 7, 14, 32, 39], [0, 7, 14, 25, 32, 39],
     [18, 25, 32, 39], [18, 25, 32]]
# Unit weights in both witnesses. The patch replacements are disjoint from these.
common = {(x, y) for x, y in product(range(6, 11), range(46))
          if (7*x + y) % 46 in S and y != 11}
integer = {(7, 10), (7, 11), (8, 10), (8, 11)}
sevenths = {(6, 10): 1, (6, 11): 3, (7, 10): 4, (7, 11): 6, (7, 12): 1,
            (8, 10): 1, (8, 11): 5, (9, 11): 3, (9, 12): 1, (9, 13): 1, (10, 9): 1}

# Coordinates here and in the two certificates below are unrolled, not residues.
# Format: (target depth, tangent, numerator) at denominator 14.
dual = [(3, 18, 14), (4, 10, 10), (4, 11, 3), (4, 24, 14), (4, 43, 14),
        (4, 49, 14), (4, 50, 14), (5, 10, 2), (5, 12, 3), (5, 19, 1),
        (5, 36, 14), (6, 11, 2), (7, 10, 4), (7, 11, 1), (7, 12, 8),
        (7, 14, 5), (8, 10, 2), (8, 14, 1), (8, 20, 13), (8, 27, 14),
        (8, 46, 14), (9, 13, 1), (9, 20, 14), (9, 39, 14), (10, 12, 2),
        (11, 11, 10), (11, 42, 14), (11, 50, 14), (12, 50, 14), (13, 29, 14),
        (13, 36, 14), (13, 43, 14)]
pack = [(3, 18), (4, 3), (4, 4), (4, 26), (5, 9), (5, 44), (6, 44),
        (8, 39), (9, 33), (10, 18), (11, 4), (11, 5), (11, 11), (11, 30),
        (12, 21), (12, 43), (13, 29), (13, 36), (13, 43)]
triple = [(4, 11), (6, 9), (7, 12)]


def neighborhood(target):
    x, y = target
    return {(x + u, y + v) for u, v in T}


def fixed(x, y):
    if x >= 11:
        return (7*x + y) % 46 in S
    return 0 <= x < 6 and y % 46 in F[x]


def candidates(target):
    assert target[0] >= 0
    neighbors = neighborhood(target)
    assert not any(fixed(*c) for c in neighbors)
    pool = {(x, y) for x, y in neighbors if 6 <= x < 11}
    assert pool
    return pool


def primal():
    assert len(T) == 13
    assert {(s + 7*u + v) % 46 for s in S for u, v in T} == set(range(46))
    assert len(F) == 6 and sum(len(set(row)) for row in F) == 33
    assert all(0 <= y < 46 for row in F for y in row)
    assert not common.intersection(set(sevenths) | integer)
    assert all(6 <= x < 11 and 0 <= y < 46 for x, y in set(sevenths) | integer)
    assert all(0 < v <= 7 for v in sevenths.values())
    assert len(common) == 17 and sum(sevenths.values()) == 27 and len(integer) == 4
    holes = 0
    for target in product(range(14), range(46)):
        if any(fixed(*c) for c in neighborhood(target)):
            continue
        pool = {(x, y % 46) for x, y in candidates(target)}
        if pool & common:
            continue
        holes += 1
        assert pool & integer
        assert sum(sevenths.get(c, 0) for c in pool) >= 7
    assert holes == 35
    print("primal: front=33, common=17, holes=35, patches=27/7 or 4")


def fractional_lower():
    load = Counter()
    assert len(dual) == len({(x, y) for x, y, _ in dual}) == 32
    for x, y, value in dual:
        assert value > 0
        for c in candidates((x, y)):
            assert 7 <= c[1] < 53
            load[c] += value
    assert max(load.values()) == 14 and sum(value for _, _, value in dual) == 292
    print("LP: targets=32, mass=292/14, capacity=14/14, block=[7,52]")


def integer_lower():
    assert len(pack) == 19 and len(triple) == 3
    assert not set.intersection(*(neighborhood(t) for t in triple))
    three = set.union(*(candidates(t) for t in triple))
    assert not {(x, y % 46) for x, y in three} & common
    assert sum(sevenths.get((x, y % 46), 0) for x, y in three) == 13
    used = set(three)
    for target in pack:
        pool = candidates(target)
        assert not used.intersection(pool)
        used.update(pool)
    assert all(2 <= y < 48 for x, y in used)
    print("IP: disjoint targets=19, triple mass=13/7 < 2, block=[2,47]")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    primal()
    fractional_lower()
    integer_lower()
    print("PASS: fixed-front prices per 46 columns: LP=377/7, IP=54")
