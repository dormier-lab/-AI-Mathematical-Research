"""Exact local certificate for the split-three/four stability and side bound.
Run 'python3 split_stability.py'. No non-standard packages or input files.
Every finite reduction, including why the local relaxations suffice, is
justified in the accompanying note. All arithmetic here is integral.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def norm(q):
    return abs(q[0]) + abs(q[1])


def dist(p, q):
    return abs(p[0]-q[0]) + abs(p[1]-q[1])


def add(p, q):
    return (p[0]+q[0], p[1]+q[1])


def mul(k, p):
    return (k*p[0], k*p[1])


def require(test, *info):
    if not test:
        raise ValueError(info)


O = (0, 0)
E = {(-1,0), (1,0), (0,-1), (0,1)}
T = {q for q in product(range(-3,4), repeat=2) if norm(q) in (0,3)}
Z = {q for q in product(range(-4,4+1), repeat=2) if norm(q) in (2,4)}
require(len(T) == 13 and len(Z) == 24)


def cover(P):
    return {add(p,t) for p in P for t in T}


def h(p, D):
    # Lower bound on h*(p) when D is any subset of the true centers.
    return len(cover({p}) & cover(D-{p}))


def bent(P):
    return any(x == 0 for x,y in P) and any(y == 0 for x,y in P)


# Low non-bent centers with no selected collinear two-step chain.
def low():
    I = {z:T & cover({z}) for z in Z}
    orbit = Counter()
    passes = Counter()
    for k in range(4):
        for W in combinations(sorted(Z), k):
            U = set().union(*(I[z] for z in W))
            if len(U) > 3:
                continue
            passes[k] += 1
            require(k < 3, 'three displacements', W)
            forced = E - cover(W)
            if bent(forced) or any(mul(2,p) in W for p in forced):
                continue
            require(k == 2 and len(U) == 3, W)
            require(all(x*y != 0 and max(abs(x),abs(y)) <= 2 for x,y in U), W)
            require(len(I[W[0]] & I[W[1]]) == 1, W)
            D = set(W) | {O}
            types = tuple(sorted(h(z,D) for z in W))
            require(min(types) >= 4, W, types)
            orbit[types] += 1
    print('low: cases by size after overlap filter',
          [passes[k] for k in range(4)], 'survivors by donor credits', sorted(orbit.items()))


P = {O, (0,1), (0,-1)}
Y = {(-1,0), (1,0)}


def bar_credits(P, D):
    return sum(h(p,D) for p in P)


# For a low triple with a light endpoint, both normal witnesses are forced.
def triple():
    candidates = [z for z in sorted(Z) if min(dist(z,p) for p in P) >= 2]
    choices = [[z for z in candidates if dist(z,y)==3] for y in sorted(Y)]
    survivors = []
    for z,t in product(*choices):
        D = P | {z,t}
        if min(h(p,D) for p in P-{O}) > 2 or bar_credits(P,D) > 9:
            continue
        require(z == (-4,0) and t == (4,0), z,t)
        require(h(O,D)==4 and bar_credits(P,D)==8)
        survivors.append((z,t))
    print('triple: witness pairs', len(choices[0])*len(choices[1]), 'survivors', survivors)


# A donor for this vertical triple, recentered at (0,0).
def donor():
    v = (4,0)
    A = {add(v,p) for p in P}
    D = A | {O,(8,0)}
    for c in A-{v}:
        for t in E:
            require(h(c,D|{t}) > 2, 'donor not isolated', c,t)
    # A second perpendicular requesting triple cannot coexist.
    for sign in (-1,1):
        R = {(x,4*sign) for x in range(-1,2)}
        require(bar_credits(A,D|R) > 9, 'perpendicular donor', sign)
    # Every additional witness for an ordinary neighbour of the donor
    # must pass this individual necessary condition.
    allowed = set()
    for z in Z-{v}:
        W = D|{z}
        if bar_credits(A,W) <= 9 and min(h(p,W) for p in A-{v}) == 2:
            allowed.add(z)
            require(z[0] <= 0 and (z[0] != 0 or abs(z[1]) == 4), z)
    print('donor: extra displacements', sorted(allowed))
    # Enumerate one witness for each of the other three ordinary neighbours.
    # A single point may witness more than one, so repetitions are allowed.
    choices = [[z for z in sorted(allowed) if dist(z,q)==3] for q in sorted(E-{(1,0)})]
    credits = Counter(h(O,D|set(zz)) for zz in product(*choices))
    require(min(credits) >= 5, credits)
    print('one request: donor credits', sorted(credits.items()))
    # Opposite requests leave only the two vertical normal witnesses.
    both = allowed & {(-x,y) for x,y in allowed}
    require(both == {(0,-4), (0,4)}, both)
    for sign in (-1,1):
        q = (0,sign)
        require({z for z in both|{v,(-4,0)} if dist(z,q)==3} == {(0,4*sign)})
    require(h(O,{O,v,(-4,0)}|both) == 8)
    print('opposite requests: donor credit >= 8')


def side():
    f = (4323,0,0,0,0,0,1622,364,310,352)
    base = 524
    excess = sum(f)-len(f)*base
    for s in (1,3,4):
        for t in [(1,0),(0,1)][:1 if s==1 else 2]:
            group = {mul(i,t) for i in range(s)}
            C = cover(group)
            require(len(C) == {1:13,3:37,4:46}[s])
            require(max(dist(x,y) for x,y in product(C,repeat=2)) <= 9)
            slacks = []
            for d in range(len(f)+4):
                B = sum(d+y+j<0 for x,y in T for i,j in group)
                lhs = sum(f[d+y] if d+y<len(f) else base for x,y in C if d+y >= 0)
                rhs = 6026*s+1310*(B+int(s!=4))
                require(lhs <= rhs, s,t,d,lhs,rhs)
                slacks.append(rhs-lhs)
            print('size',s,'step',t,'slacks',slacks)
    print('excess',excess, 'per side',Fraction(excess,1572), 'square',Fraction(4*excess,1572))


CORNER = [
    [6893,3017,1525,1886,2975,4048,3433,3845,3713,4323,3573,4323],
    [3017,1672,1182,0,0,0,0,1358,0,587,0,0],
    [1525,1182,0,0,0,0,0,0,0,0,0,0],
    [1886,0,0,0,0,0,345,0,0,0,0,0],
    [2975,0,0,0,0,0,878,0,0,0,0,0],
    [4048,0,0,0,0,0,751,32,131,0,0,162],
    [3433,0,0,345,878,751,2164,1177,375,984,1530,1622],
    [3845,1358,0,0,0,32,1177,1243,892,715,372,293],
    [3713,0,0,0,0,131,375,892,199,33,372,305],
    [4323,587,0,0,0,0,984,715,33,0,281,334],
    [3573,0,0,0,0,0,1530,372,372,281,640,616],
    [4323,0,0,0,0,162,1622,293,305,334,616,610],
]
F = (4323,0,0,0,0,0,1622,364,310,352,524,524)


def rectangle():
    w = len(CORNER)
    require(w == len(F) == 12)
    require(all(len(row)==w and min(row)>=0 for row in CORNER))
    require(all(CORNER[i][j]==CORNER[j][i] for i,j in product(range(w),repeat=2)))
    require(sum(F)-524*w==1731 and min(F)>=0)
    offset = 4*(sum(map(sum,CORNER))-524*w*w-2*w*1731)
    require(offset == 1588, offset)
    print('corner sum',sum(map(sum,CORNER)),'offset',offset)

    def weight(i,j):
        if i<0 or j<0:
            return 0
        if max(i,j)<w:
            return CORNER[i][j]
        return F[min(i,j)] if min(i,j)<w else 524

    def depths(length):
        # Reflect about each axis; cap inactive depths independently at 15.
        return [(a,b) for a,b in product(range(16),repeat=2)
                if a<=b and (b==15 or a+length+b>=24)]

    for s in (1,3,4):
        group = {(i,0) for i in range(s)}
        C = cover(group)
        slacks = []
        for (a,b),(c,d) in product(depths(s),depths(1)):
            def coords(x,y):
                return (min(a+x,s-1+b-x),min(c+y,d-y))
            B = sum(min(coords(x+i,y+j))<0 for x,y in T for i,j in group)
            lhs = sum(weight(*coords(x,y)) for x,y in C)
            rhs = 6026*s+1310*(B+int(s!=4))
            require(lhs<=rhs, s,a,b,c,d,lhs,rhs)
            slacks.append(rhs-lhs)
        print('rectangle: length',s,'placements',len(slacks),'min slack',min(slacks))


if __name__ == '__main__':
    low()
    triple()
    donor()
    side()
    rectangle()
    print('PASS')

