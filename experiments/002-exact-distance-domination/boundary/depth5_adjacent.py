"""Exact 24-column certificate with a separate depth-five tariff.
This is a derivative of adjacent_windows.py. Run with Python 3, no solver.
See depth5_adjacent.md for reserve accounting and the cutoff proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from joint_window import L, UNIT, TOP, VISIBLE, E, add, require, cover, groups, f

CAP = 256*UNIT
require(L==12 and CAP+152*UNIT==408*UNIT and CAP<304*UNIT)


def check_reserve():
    for d in (4,5):
        for s in (1,3,4):
            for dx,dy in ([(1,0)] if s==1 else [(1,0),(0,1)]):
                P = {(i*dx,d+i*dy) for i in range(s)}
                C = cover(P)
                require(all(y>=0 for x,y in C))
                # In these layers g0 is one for a singleton/three-bar,
                # zero for a four-bar; there are no exterior incidences.
                r = 184*s+40*int(s<4)-sum(f[y] if y<len(f) else 16 for x,y in C)
                a = sum(y==4 for x,y in P)
                b = sum(y==5 for x,y in P)
                require(r>=111*a+72*b,d,s,(dx,dy),r,a,b)
                print('reserve:',d,s,(dx,dy),r,a,b)


def bits(A):
    z = 0
    for x,y in A:
        require(-16<=x<32 and -4<=y<12,(x,y))
        z |= 1<<((x+16)*16+y+4)
    return z


def low_blocks():
    G = list(groups())
    # Same base costs and extra charges as joint_window.py.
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
    interior = [bits({(j,1)}) for j in range(1,L-1)]
    triple = [bits({(j+dx,0) for dx in range(3)}) for j in range(-3,L+1)]
    incompatible = []
    geometric = []
    for r in G:
        near = {add(p,e) for p in r.P for e in E}
        h = sum(1<<k for k,q in enumerate(G) if not r.P.isdisjoint(q.P)
                or (len(r.P)+len(q.P)>2 and not near.isdisjoint(q.P)))
        incompatible.append(h|sum(1<<k for k,q in enumerate(G) if r.mask&q.mask))
        geometric.append(h)
    branches = [sorted((i for i,r in enumerate(G) if (r.mask>>j)&1),
                       key=lambda i:G[i].price) for j in range(L)]
    counts = Counter()
    low = []

    def finish(chosen,base):
        known = covered = singles = 0
        for i in chosen:
            known |= members[i]
            covered |= masks[i]
            if len(G[i].P)==1 and G[i].d==0:
                singles |= members[i]
        price = base+111*UNIT*sum(not (b&covered) for b in interior)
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
            counts['low']+=1
            low.append((price,tuple(chosen)))
        else:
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
                break
            visit(open_mask^r.mask,blocked|incompatible[i],chosen+[i],base+r.price)

    full = (1<<L)-1
    visit(full,0,[],0)
    print('no duplicate',sorted(counts.items()))
    counts.clear()
    # With one excess incidence, choose BOTH groups at its unique column
    # before ordinary recursion, even if a group has no other hit.
    for col,br in enumerate(branches):
        for a,i in enumerate(br):
            for j in br[a+1:]:
                base = 152*UNIT+G[i].price+G[j].price
                if base>=CAP:
                    break
                if (geometric[i]>>j)&1 or (G[i].mask&G[j].mask)!=(1<<col):
                    continue
                visit(full ^ (G[i].mask|G[j].mask),incompatible[i]|incompatible[j],
                      [i,j],base)
    print('one excess incidence',sorted(counts.items()))
    low.sort()
    print('low lists',len(low),'threshold',CAP//UNIT,
          'minimum',Fraction(low[0][0],UNIT))
    return G,low


def shift(A,h):
    return frozenset((x+h,y) for x,y in A)


def check_pairs(G,low,goal):
    target = goal*UNIT
    cutoff = target-min(CAP,low[0][0])
    require(0<cutoff<=CAP)
    counts = Counter()

    def summary(indices,h):
        other = shift(TOP,0 if h else L)
        C = {shift(G[i].P,h):shift(G[i].C,h) for i in indices}
        key = frozenset(P for P,t in C.items() if not other.isdisjoint(t))
        return C,key

    short = [(v,ids) for v,ids in low if v<cutoff]
    buckets = defaultdict(list)
    for v,ids in short:
        C,k = summary(ids,L)
        buckets[k].append((v,C))
    V = VISIBLE|shift(VISIBLE,L)
    for a,ids in short:
        C,k = summary(ids,0)
        for b,C2 in buckets[k]:
            if a+b>=target:
                break
            counts['crossing groups agree']+=1
            A = C|C2
            D = set().union(*A)
            if len(D)!=sum(len(p) for p in A):
                counts['center clash']+=1
                continue
            if any(not (D-P).isdisjoint({add(t,e) for t in P for e in E})
                   for P in A if len(P)>1):
                counts['bar contact']+=1
                continue
            # The addresses (11,1) and (12,1) have NOT been charged
            # in either internal depth-one hole count.
            Cov = set().union(*A.values())
            charge = a+b+111*UNIT*sum((x,1) not in Cov for x in (11,12))
            if charge < target:
                banned = (V-D) | {add(t,e) for P in A if len(P)>1
                    for t in P for e in E if add(t,e) not in D}
                n5 = 0
                for x in range(24):
                    if (x,2) not in Cov:
                        options = {u for u in cover({(x,2)}) if u[1]>=0}-banned
                        if options=={(x,5)}:
                            n5 += 1
                if charge + 72*UNIT*n5 >= target:
                    counts['forced depth-five']+=1
                    continue
            if charge>=target:
                counts['seam holes']+=1
                continue
            # Last necessary extension check: three consecutive individual
            # singleton groups cannot be an entire component.
            singles = {next(iter(p)) for p in A if len(p)==1}
            impossible = False
            for x,y in singles:
                if y!=0 or not {(x+1,0),(x+2,0)}<=singles:
                    continue
                ext = {(x-1,0),(x+3,0)}|{(x+i,1) for i in range(3)}
                if ext <= V-D:
                    impossible = True
                    break
            if impossible:
                counts['forced whole triple']+=1
                continue
            raise ValueError('unresolved pair',Fraction(charge,UNIT),list(A))
    print('goal',goal,'cutoff',cutoff//UNIT,'retained',len(short),
          'pairs',sorted(counts.items()))
    print('square coefficient',4*(68+Fraction(goal,2*L))/48)


if __name__ == '__main__':
    check_reserve()
    G,low = low_blocks()
    require(low[0][0]==464*UNIT//3)
    check_pairs(G,low,Fraction(1232,3))
    print('PASS')

