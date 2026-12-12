"""Exact representation check, not a domination lower bound.
After charging singleton witnesses, count live demands immediately
before each event and coalesce identical lists of remaining offsets.
"""
from itertools import product

if not __debug__:
    raise SystemExit('Run without -O.')

S = {0, 7, 14, 21}
F = [(u,v) for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v) in (0,3)]

def peaks(a,w):
    b = 8-a
    L = w*46
    demands = []
    for d,j in product(range(w+3),range(46)):
        if any(d+u>=w and (a*(d+u)+b*(j+v))%46 in S for u,v in F):
            continue
        x = sorted(w*(j+v)+d+u for u,v in F if 0<=d+u<w)
        assert x and x[-1]-x[0] < L
        demands.append(x)
    forced = {x[0]%L for x in demands if len(x)==1}
    raw = [0]*L
    suffix = [set() for _ in range(L)]
    for x in demands:
        if any(t%L in forced for t in x):
            continue
        for t in range(x[0],x[-1]+1):
            raw[t%L] += 1
            suffix[t%L].add(tuple(u-t for u in x if u>=t))
    return max(raw), max(map(len,suffix))

for w in range(3,12):
    for a in (1,7):
        raw, compact = peaks(a,w)
        print(f'w={w}, a={a}: raw={raw}, distinct suffixes={compact}')

