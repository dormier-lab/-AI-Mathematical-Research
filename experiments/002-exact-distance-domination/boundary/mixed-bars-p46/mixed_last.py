"""Last missing V, packing, and attaining V clamp, p = 46. Exact Python 3."""
P = 46
T = {(0, 0)} | {(u, v) for u in range(-3, 4) for v in range(-3, 4)
                 if abs(u) + abs(v) == 3}
assert len(T) == 13

def anchor(x):
    return (-x * pow(7, -1, P)) % P

def centers(x, j, o):
    return {(x + h * (o == 'H'), (j + h * (o == 'V')) % P) for h in range(4)}

def bar(x, j, o):
    F = {(i + a, (y + b) % P) for i, y in centers(x, j, o) for a, b in T}
    assert len(F) == 46
    return F

def standard(x):
    return bar(x, anchor(x), 'V')

assert {(x + 7*y) % P for x,y in standard(0)} == set(range(P))
# Recenter the deepest missing standard V at (0,0). Keep only x >= -1.
targets = {q for q in standard(0) if q[0] >= -1}
deeper = set().union(*(standard(i) for i in range(1,16)))
assert len(deeper) == 15*P and not (targets & deeper)
# A bar hitting a target in [-1,3] has minimum depth in [-7,6].
# Its maximum depth is <=12; deeper anchors through 15 suffice.
pool = {}
for o in ('V', 'H'):
    for x in range(-7, 7):
        for j in range(P):
            if o == 'V' and x >= 0 and j == anchor(x):
                continue  # missing V if x=0, already counted otherwise
            B = bar(x, j, o)
            if targets & B:
                pool[x,j,o] = {q for q in B if q[0] >= -1}
witnesses = {q: [B for B in pool.values() if q in B] for q in targets}

def search(U, seen, cost, cap, counts):
    counts[0] += 1
    if not U: return True
    for B in witnesses[max(U)]:
        counts[1] += 1
        new_cost = cost + len(seen & B)
        if new_cost <= cap and search(U-B, seen|B, new_cost, cap, counts):
            return True
    return False

counts = [0,0]
assert not search(targets, deeper, 0, 9, counts)
print('Deepest missing V: targets', len(targets), 'possible bars', len(pool),
      'nodes', counts[0], 'branches', counts[1], 'no cover at cost <= 9')
# A sharp example ONLY for the local relaxation, not the global problem.
local = [(-1,1,'H'), (-5,5,'H'), (-6,43,'H')]
seen, cost = deeper.copy(), 0
for key in local:
    B = pool[key]
    cost += len(B & seen)
    seen |= B
assert targets <= seen and cost == 10
print('Local relaxation cost',cost,'attained by',local)

Q = {(0,9), (0,23), (0,35), (1,0), (3,16), (4,29), (5,40),
     (6,5), (8,21), (9,34), (10,13), (10,45), (12,27)}
assert len(Q) == 13 and max(x for x,y in Q) == 12
assert all(not Q & standard(i) for i in range(10,16))
tested = 0
for o in ('V','H'):
    for i in range(16):
        for j in range(P):
            assert len(Q & bar(i,j,o)) <= 1
            tested += 1
print('Packing size',len(Q),'bar placements checked',tested,'deep standard hits 0')

# The clamp for a V tail: in addition to the pure nonnegative half-plane,
# retain three extra V bars by moving anchors from -3,-2,-1 to depth zero.
clamp = [centers(max(i,0), anchor(i), 'V') for i in range(-3,7)]
assert len(set().union(*clamp)) == 4*len(clamp)
hits = {(x+a, (y+b)%P) for C in clamp for x,y in C for a,b in T}
assert all((x,y) in hits for x in range(3) for y in range(P))
print('V clamp: all first 3 layers covered, excess',3*4)
print('PASS')
