"""One-sided checkerboard potential: exact integer checks. Python 3, no imports."""
T = {(0, 0)} | {(u, v) for u in range(-3, 4) for v in range(-3, 4)
                 if abs(u) + abs(v) == 3}
assert len(T) == 13

def footprint(o, n):
    return {(x + h * (o == 'H'), y + h * (o == 'V'))
            for x, y in T for h in range(n)}

def weight(x, y):
    even = (x+y)%2 == 0
    if x < 0: return 0
    if x == 0: return 26 if even else 1
    if x == 1: return 0 if even else 3
    if x == 2: return 0
    return 7 if even else 0

def charge(o, n):
    F = footprint(o, n)
    return [[sum(weight(x+d, y+e) for x, y in F)
             for e in range(2)] for d in range(7)]

for o, a, b in [('V', 1, 7), ('H', 7, 1)]:
    F = footprint(o, 4)
    assert len(F) == 46
    assert {(a*x+b*y)%46 for x,y in F} == set(range(46))
    E = {(x,y) for x,y in F if (x+y)%2 == 0}
    assert len(E) == 23
    flux = sum(x for x,y in E)
    assert flux == (0 if o == 'V' else 46)
    center_flux = sum(h * (o == 'H') for h in range(4))
    assert center_flux == (0 if o == 'V' else 6)
    table = charge(o, 4)
    assert max(map(max,table)) == 161
    print(o,'even flux',flux,'center flux',center_flux,'weights',table)

for n in (1, 2, 3):
    for o in ('V', 'H'):
        table = charge(o, n)
        print(o, n, 'maximum', max(map(max,table)), 'weights',table)
