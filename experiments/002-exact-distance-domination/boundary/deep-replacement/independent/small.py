"""Short exact certificates for the add-only, one- and two-layer lower bounds.

All j values are unwrapped tangential coordinates. The two-layer (1,7)
weights are the earlier layer-replacement/dual.json multiplied by six,
with representatives in [28,73]. The unit weights for width one likewise
come from dual.json. No LP solver, search, or input files are needed.
"""
from itertools import product
from collections import Counter

if not __debug__:
    raise SystemExit("Run without -O.")
F = [(d,j) for d,j in product(range(-3,4),repeat=2) if abs(d)+abs(j) in (0,3)]
S = {0,7,14,21}

def possible(a,w,c,x):
    """Check that x needs a charged witness, and that all such lie in the block."""
    b = 8-a
    d,j = x
    assert a in (1,7) and d >= 0
    assert all(d+r < w or (a*(d+r)+b*(j+s)) % 46 not in S for r,s in F)
    hits = {(d+r,j+s) for r,s in F if 0 <= d+r < (w or 6)}
    assert hits and all(c <= k < c+46 for e,k in hits)
    return hits

def disjoint(a,w,c,rows):
    hits = [possible(a,w,c,(d,j)) for d,js in enumerate(rows) for j in js]
    assert len(set.union(*hits)) == sum(map(len,hits))
    print(f'w={w}, a={a}: disjoint witnesses required: {len(hits)}')
    return len(hits)

def blocks():
    for m in [1,2,3]:
        # Three separated trapezoids: 4, 10 and 18 demands.
        l = 12*m-5
        holes = {(d,j) for d in range(m) for j in range(l+d,l+2*m+2-d)}
        cover = Counter(p for x in holes for p in possible(1,0,0,x))
        if m > 1:
            assert max(previous) < min(k for e,k in cover)
        previous = [k for e,k in cover]
        assert len(holes) == (4,10,18)[m-1]
        if m < 3:
            assert max(cover.values()) == m+1
        else:
            top = {p for p,v in cover.items() if v>5}
            assert top == {(0,34),(0,35)} and max(cover.values()) == 7
            left = [possible(1,0,0,(1,k)) for k in (34,35)]
            assert not (top & set.union(*left)) and not (left[0] & left[1])
    print("w=0, a=1: separated demands require 2 + 4 + 4 = 10")

def weighted(a,c,D,rows,triples):
    used = Counter()
    score = 0
    for d,loads in enumerate(rows):
        for j,q in loads.items():
            assert q > 0
            for p in possible(a,2,c,(d,j)):
                used[p] += q
            score += q
    for q,group in triples:
        assert q > 0 and len(group)==3
        cand = [possible(a,2,c,x) for x in group]
        assert not set.intersection(*cand)
        for p in set.union(*cand):
            used[p] += q
        score += 2*q
    assert max(used.values()) <= D and 18*D < score <= 19*D
    print(f'w=2, a={a}: at least ceil({score}/{D}) = 19')

blocks()
assert disjoint(7,0,0, [[13,28,35,42],[6,13,21,28,35],[21]]) == 10
assert disjoint(1,1,5, [[8,9,10,31,38],[20,21,22,23,34,35],[],[46,47,48,49]]) == 15
assert disjoint(7,1,1, [[28,35,42,43],[6,8,13,15,20,21,22,28,35],[6,28],[14,21]]) == 17
weighted(1,28,6,[
    {31:6,38:6,43:4,45:2,47:2,54:6,55:6,56:6,65:2,66:2,67:2,68:2,69:2,70:2},
    {34:6,35:6,44:2,46:4,47:2,66:2,67:2,68:2,69:2},
    {46:2,48:1}, {47:1,49:3}, {59:6,60:6,61:6,62:6}],[])
weighted(7,32,4,[
    {35:4,42:4,61:2,63:1,72:4,73:4,74:4},
    {35:4,52:2,53:1,54:2,59:1,61:1,66:1},
    {45:4,52:2,60:1,61:1,66:1,67:3},
    {40:4,47:4,67:3}, {53:3,60:4}],
    [(2,[(0,53),(1,52),(2,54)]),(2,[(0,60),(1,61),(2,59)])])

