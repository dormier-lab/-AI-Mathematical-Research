#!/usr/bin/env python3
"""Exact finite witness check for sparse boundary repairs. Python 3.8+, no packages.
Run: python3 boundary.py (do not use -O). No optimization claim or solver needed.
"""
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O")

R = [(a, b) for a, b in product(range(-3, 4), repeat=2)
     if abs(a) + abs(b) in (0, 3)]
S = {0, 7, 14, 21}
L = [set(), {2, 9, 10, 16, 23}, {11, 12, 19}, {12, 33}]
B = [{13, 15, 22, 23, 32, 39}, {32, 37, 39}, set(), {28}]
masks = {
    1: """000208208 00000c201 180184100 044144000 000186000 000006180
802008201 02000c201 002882900 0c01a0001 082082800 0000c3020
000051050 c00104003 030000603 000c08201 04003001c 001009808
041040030 001001c01 e8200005c 1301a0001 000f80001 000514008
000014510 000040330 000000f00 fc000030c 03f008208 000fc0000
000701208 00020a218 000004338 00000001e 7c0000701 20ba02002
0007c0000 000115100 000100388 00000c218 00000030c 3c0000701
00f04c000 0003c0000 004104100 0000003c0""",
    -1: """000c08201 0020b2000 0c0082c00 0030c0030 001049808 800041041
02020220a 00080e800 00000c021 1c0082880 007040022 0003c0800
004104100 000104101 00000c201 000000603 3c0000601 00f002002
0003c0000 000105300 0000003c0 000208208 00000c201 7c0008201
01f006000 0007c0000 004104300 000100388 00000c218 00000030c
dc0980900 0b20a0021 080fc0000 048248208 00028a218 000006338
00000c218 c80a0000e 130008201 0608a0401 04103200a 0030c0e00
001041130 040006e00 c00006318 030008209""",
}


def edge(table, depth, residue):
    return 0 <= depth < len(table) and residue in table[depth]


def half(table, depth, r, a, b):
    # The inward normal and tangent steps change the phase by a and b.
    for u, v in R:
        s = (r + u*a + v*b) % 46
        if depth + u >= 0 and (s in S or edge(table, depth+u, s)):
            return True
    return False


def base(x, y, p, sign):
    # Multiplicity in the unpatched quadrant, not just its selected indicator.
    r = (x + 7*sign*y + p) % 46
    t = r if sign == 1 else (21-r) % 46
    return int(r in S) + int(edge(L, x, r)) + int(edge(B, y, t))


def quadrant(sign, p, mask):
    def covered(x, y, patched):
        for u, v in R:
            i, j = x+u, y+v
            if min(i, j) < 0:
                continue
            if patched and max(i, j) < 6:
                if mask >> (6*i+j) & 1:
                    return True
            elif base(i, j, p, sign):
                return True
        return False

    assert 0 <= mask < 2**36
    misses = sum(not covered(x, y, False)
                 for x, y in product(range(3), repeat=2))
    assert all(covered(x, y, True) for x, y in product(range(9), repeat=2))
    old = sum(base(x, y, p, sign) for x, y in product(range(6), repeat=2))
    return misses, old, bin(mask).count("1")


assert len(R) == 13 and {(21-r) % 46 for r in S} == S
assert all(any((r+u+7*v) % 46 in S for u, v in R) for r in range(46))
for table, a, b in ((L, 1, 7), (B, 7, 1)):
    assert sum(map(len, table)) == 10
    assert all(half(table, d, r, a, b) for d, r in product(range(3), range(46)))
print("Bulk: 46 phases. Two half-planes: 276 depth-phase checks passed.")
for sign, expected in ((1, (21, -6)), (-1, (28, 3))):
    codes = [int(s, 16) for s in masks[sign].split()]
    assert len(codes) == 46
    rows = [quadrant(sign, p, code) for p, code in enumerate(codes)]
    misses, old, new = map(sum, zip(*rows))
    assert (misses, new-old) == expected
    print("sign", sign, "misses", misses, "old", old, "new", new,
          "increment", new-old)
print("All 92 corner masks passed (7452 target checks).")

