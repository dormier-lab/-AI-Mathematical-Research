"""An integer 12-column edge certificate. Run with Python 3, no arguments.
Uses the three earlier checkers in this directory (see joint_window.md).
No LP solver or external input. The first unfilled position is always
covered next. Search is exhaustive below the fixed target, not heuristic.
"""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction
from itertools import product
from math import lcm
from edge_charge import O, E, T, Z, add, mul, dist, require, cover, partial, F

L = 12
UNIT = lcm(*range(1,11))
CAP = 152*UNIT
f = tuple(v//32 for v in F)
require(all(v%32==0 for v in F) and f[0]==152 and f[-1]==16)
TOP = frozenset((j,0) for j in range(L))
VISIBLE = frozenset(p for p in cover(TOP) if p[1]>=0)


def preliminaries():
    # Normal triple at minimum depth 1: a low bar must use both axial
    # witnesses four tangent steps from the middle.
    P = {(0,1),(0,2),(0,3)}
    options = [[p for p in cover({(x,2)}) if p[1]>=0 and
                min(dist(z,p) for z in P)>1] for x in (-1,1)]
    tally = Counter()
    for a,b in product(*options):
        B = P|{a,b}
        H = sum(partial(p,B,0) for p in P)
        if (a,b)!=((-4,2),(4,2)):
            require(H>=14,(a,b,H))
        tally[H]+=1
    print('normal triple: lateral witness totals',sorted(tally.items()))

    # Three consecutive singleton groups on the physical boundary.
    A = {(i,0) for i in range(3)}
    extra = {add(p,e) for p in A for e in E if add(p,e)[1]>=0}-A
    for z in extra:
        require(max(partial(p,A|{z},0) for p in A)>=7,z)
    print('three consecutive singletons: extension choices',len(extra))

    # A target of depth one inside the window misses no possible witnesses
    # outside VISIBLE, except its own column in layer 4.
    for j in range(1,L-1):
        cand = {p for p in cover({(j,1)}) if p[1]>=0}
        require(cand-VISIBLE=={(j,4)},j)


@dataclass(frozen=True)
class Group:
    P: frozenset
    C: frozenset
    x: int
    d: int
    horizontal: bool
    g: int
    mask: int
    price: int
    portion: int


def groups():
    # Anchor = minimum tangential and normal coordinates of the centers.
    for s in (1,3,4):
        for step in [(1,0),(0,1)][:1 if s==1 else 2]:
            P0 = {mul(i,step) for i in range(s)}
            mu = Counter(add(u,p) for u in T for p in P0)
            for d in range(5):
                B = sum(q for (x,y),q in mu.items() if y+d<0)
                if s==1:
                    g = 1+int(d<=2)+int(d==0)
                elif s==3:
                    g = ({0:10,1:7,2:4} if step[0] else {0:8,1:3}).get(d,1)
                else:
                    g = sum(q==1 and y+d<0 for (x,y),q in mu.items())
                lhs = sum(f[d+y] for x,y in mu if d+y>=0)
                slack = 184*s+40*(B+g)-lhs
                require(slack>=0)
                if d==4:
                    layer4 = sum(y==0 for x,y in P0)
                    require(slack>=111*layer4,s,step)
                    print('layer 4:',s,step,'slack',slack,'centers',layer4)
                    continue
                raw = {x for x,y in mu if y+d==0}
                require(1<=len(raw)<=10)
                for x in range(-max(raw),L-min(raw)):
                    mask = sum(1<<(x+j) for j in raw if 0<=x+j<L)
                    if not mask:
                        continue
                    portion = UNIT*mask.bit_count()//len(raw)
                    P = frozenset((x+i,d+j) for i,j in P0)
                    yield Group(P,frozenset(cover(P)),x,d,bool(step[0]),g,
                                mask,slack*portion,portion)


def check():
    G = list(groups())
    # Bit sets of sites, allocated by dictionary, not by torus reduction.
    index = {}
    def bit(p):
        return 1 << index.setdefault(p,len(index))
    def bits(A):
        out = 0
        for p in A:
            out |= bit(p)
        return out

    # Static group information. For bars each pair (t,u) is the individual
    # footprint and its forced overlap from exterior and other bar members.
    masks = [bits(r.C) for r in G]
    members = [bits(r.P) for r in G]
    inside = []
    missing = []
    for r in G:
        bar = []
        if len(r.P)>1:
            for p in r.P:
                T0 = cover({p})
                fixed = {q for q in T0 if q[1]<0} | (T0 & cover(r.P-{p}))
                bar.append((bits(T0),bits(fixed)))
        inside.append(bar)
        if len(r.P)==3 and not r.horizontal and r.d==1:
            missing.append(bits({(r.x-4,2),(r.x+4,2)} & VISIBLE))
        else:
            missing.append(0)
    left = [bits({(j,1)}) for j in range(1,L-1)]
    triple = [bits({(x+j,0) for j in range(3)}) for x in range(-3,L+1)]
    incompatible = []
    for r in G:
        near = {add(p,e) for p in r.P for e in E}
        incompatible.append(sum(1<<k for k,q in enumerate(G)
            if (r.mask & q.mask) or not r.P.isdisjoint(q.P)
            or (len(r.P)+len(q.P)>2 and not near.isdisjoint(q.P))))
    branches = [sorted((i for i,r in enumerate(G) if (r.mask>>j)&1),
                       key=lambda i:G[i].price) for j in range(L)]
    counts = Counter()

    def finish(chosen,base):
        known = covered = singles = 0
        for i in chosen:
            known |= members[i]
            covered |= masks[i]
            if len(G[i].P)==1 and G[i].d==0:
                singles |= members[i]
        # The depth-one holes cost separately: each requires a layer-4
        # center in a group not represented at the top.
        price = base + 111*UNIT*sum(not (b&covered) for b in left)
        if price>=CAP:
            counts['layer4']+=1
            return
        for t in triple:
            if (singles&t)==t:
                price += 40*UNIT//3
                singles ^= t
        if price>=CAP:
            counts['runs']+=1
            return
        for i in chosen:
            if not inside[i]:
                continue
            other = 0
            for k in chosen:
                if i!=k:
                    other |= masks[k]
            H = sum(((other|u)&t).bit_count() for t,u in inside[i])
            if missing[i] & ~known:
                H = max(H,14)
            r = G[i]
            price += 40*r.portion*max(0,H-3*len(r.P)-r.g)
        if price<CAP:
            raise ValueError('unproved',Fraction(price,UNIT),
                             [sorted(G[i].P) for i in chosen])
        counts['bar']+=1

    def visit(open_mask,blocked,chosen,base):
        counts['nodes']+=1
        if not open_mask:
            finish(chosen,base)
            return
        j = (open_mask & -open_mask).bit_length()-1
        for i in branches[j]:
            if (blocked>>i)&1:
                continue
            r = G[i]
            if base+r.price>=CAP:
                break  # lists sorted by contribution, and later terms nonnegative
            visit(open_mask^r.mask,blocked|incompatible[i],chosen+[i],base+r.price)

    visit((1<<L)-1,0,[],0)
    print('group placements',len(G),'window',L,'scale',UNIT,'threshold',CAP)
    print('search',sorted(counts.items()))
    print('per column',Fraction(152,L),
          'square coefficient',4*(68+Fraction(152,L))/48)


if __name__ == '__main__':
    preliminaries()
    check()
    print('PASS')

