"""A column-event proof with no periodicity assumption on the new centers.

Run with Python 3.10+ without -O. No third-party modules or input files.
Use width zero to mean append-only (not a zero-width replacement).
"""
from itertools import product

if not __debug__:
    raise SystemExit('Verification requires assertions; do not use -O.')

PER = 46
BULK = {0, 7, 14, 21}
OFF = [(i, j) for i, j in product(range(-3, 4), repeat=2)
       if abs(i) + abs(j) in (0, 3)]
assert len(OFF) == 13

# Explicit independent upper-bound witnesses, lists indexed by depth;
# their entries are tangential COORDINATES, not ad+bj residues.
WITNESS = {
    (0, 1): [[20, 21, 34, 35], [20, 21, 34, 35], [8, 9], [], [], []],
    (0, 7): [[22, 23, 32, 39], [25, 30, 32], [14], [7, 14], [], []],
    (1, 1): [[0, 1, 2, 3, 10, 11, 12, 22, 23, 24, 25, 32, 33, 34, 35]],
    (1, 7): [[0, 7, 8, 10, 14, 15, 17, 21, 22, 23, 24, 25, 27, 30, 32, 37, 39]],
    (2, 1): [[0, 1, 2, 3, 5, 6, 7, 19, 20, 24], [13, 14, 15, 16, 20, 33, 34, 35, 36]],
    (2, 7): [[0, 7, 21, 22, 23, 32, 39], [0, 5, 7, 9, 14, 15, 16, 17, 25, 30, 32, 39]],
    (3, 1): [[0, 1, 2, 3, 14, 24, 34, 35, 36], [14, 16, 18, 20, 21, 35], [8, 9, 14, 26, 27, 28, 29]],
    (3, 7): [[0, 13, 14, 15, 21, 22, 23, 32, 39], [0, 6, 7, 14, 25, 30, 32, 39], [0, 6, 7, 32, 39]],
}

# Starting columns for the period map; these do not restrict the center choices.
CUT = [(0, 0), (14, 39), (28, 32), (41, 25), (8, 18), (21, 11), (34, 4),
       (1, 43), (14, 36), (27, 29)]

def prove(w, a, b, descending=True):
    assert (a, b) in ((1,7), (7,1)) and 0 <= w < len(CUT)
    height = w or 6
    def bulk(d,j):
        return (a*d+b*j) % PER in BULK
    assert all(any((r+a*u+b*v) % PER in BULK for u,v in OFF) for r in range(PER))
    # Check upper bound independently, keeping layers 3 and deeper if w > 3.
    m = min(3,w)
    rows = WITNESS[m,a]
    chosen = {(e,k) for e,row in enumerate(rows) for k in row}
    assert len(chosen) == sum(map(len,rows))
    assert all(0 <= k < PER and (e < m if m else e <= 5 and not bulk(e,k))
               for e,k in chosen)
    def full(d,j):
        return (d >= m and bulk(d,j)) or (d,j % PER) in chosen
    assert all(any(full(d+u,j+v) for u,v in OFF)
               for d,j in product(range(m+3),range(PER)))
    surplus = len(chosen) - 4*m
    block_cost = 4*w + surplus
    # For one representative of each hole orbit, form its exact set of
    # witness events on the infinite line BEFORE reduction modulo the period.
    L = height * PER
    def event(e,k):
        return height*k + (height-1-e if descending else e)
    start, finish, hit = [0]*L, [0]*L, [0]*L
    num = 0
    for d,j in product(range(w+3),range(PER)):
        if any(d+u >= w and bulk(d+u,j+v) for u,v in OFF):
            continue
        cand = [event(d+u,j+v) for u,v in OFF if 0 <= d+u < height]
        assert cand and max(cand)-min(cand) < L
        assert w or all(not bulk(d+u,j+v) for u,v in OFF if d+u >= 0)
        bit = 1 << num
        num += 1
        start[min(cand) % L] |= bit
        finish[max(cand) % L] |= bit
        for t in cand:
            hit[t % L] |= bit
    inf = 4*L + 1  # more than the maximum number of events explored
    cost = {0:0}
    cut = height*CUT[w][int(a==7)]
    profile = None
    peak = 1
    for n in range(1,5):
        for i in range(L):
            t = (cut+i) % L
            st, en, yes = start[t], finish[t], hit[t]
            assert en & ~yes == 0
            if not yes: continue
            new = {}
            for mask, z in cost.items():
                pending = mask | st
                if (pending & en) == 0 and z < new.get(pending,inf):
                    new[pending] = z
                nextmask = pending & ~yes
                if z+1 < new.get(nextmask,inf):
                    new[nextmask] = z+1
            cost = new
            peak = max(peak,len(cost))
        v = min(cost.values())
        if profile is not None and len(cost) == len(profile) and all(
                profile.get(s) == z-block_cost for s,z in cost.items()):
            print(f'w={w}, a={a}: holes={num}, peak={peak}, end={len(cost)}, '
                  f'blocks={n-1}->{n}, minima={v-block_cost}->{v}, surplus={surplus}',
                  flush=True)
            return
        profile = cost.copy()
    raise AssertionError('No verified vector shift; make no claim for this case.')

if __name__ == '__main__':
    for w in range(7):
        for a,b in [(1,7),(7,1)]:
            prove(w,a,b)

