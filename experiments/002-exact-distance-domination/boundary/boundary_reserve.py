"""Exact boundary supplements to split_stability.py. Run with Python 3.
No numerical optimization or third-party modules needed.
"""
from collections import Counter
from itertools import combinations, product
from split_stability import (O,E,T,Z,add,mul,dist,norm,require,bent,cover,h,
                             bar_credits,low,triple,donor)


def partial(p,D,d):
    """h* with centers D and one side at normal coordinate -d."""
    return sum(y < -d or (x,y) in cover(D-{p}) for x,y in cover({p}))


def close_low():
    for d in (1,2):
        Z0 = {z for z in Z if z[1]>=-d}
        tally = []
        claimants = 0
        for k in range(4):
            cases = 0
            for W in combinations(sorted(Z0),k):
                A = set(W)|{O}
                if partial(O,A,d)>4:
                    continue
                cases += 1
                require(k<3,W)
                forced = E - cover(W)
                if bent(forced) or any(mul(2,p) in W for p in forced):
                    continue
                require(k==2 and d==2 and partial(O,A,d)==4,W)
                z,t = W
                I = T & cover({z}) & cover({t})
                U = T & cover(W)
                require(len(I)==1 and len(U)==3 and all(x*y!=0 for x,y in U))
                for other in W:
                    # Each other center already has at least four genuine
                    # overlaps. If only four, check for a forced axial overlap
                    # on a shortest path between the two centers, inside R.
                    require(h(other,A)>=4)
                    opposite = t if z==other else z
                    if h(other,A)==4:
                        require(dist(other,opposite)==6)
                        require(any(dist(add(other,mul(3,e)),opposite)==3 for e in E))
                claimants += 1
            tally.append(cases)
        print('near-side low:', d, 'cases through size 3',tally,
              'eligible extra J claims',claimants)


def donor_plus():
    P = {(4,j) for j in (-1,0,1)}
    A = P|{O,(8,0)}
    allowed = [z for z in Z-{(4,0)}
               if bar_credits(P,A|{z})<=9 and min(h(q,A|{z}) for q in P-{(4,0)})==2]
    choices = [[z for z in allowed if dist(z,q)==3] for q in E-{(1,0)}]
    # At depth one or two the exterior contains at least one axial site.
    minimum = min(len((T & cover((A-{O})|set(W)))|{mul(3,e)})
                  for W in product(*choices) for e in E)
    require(minimum>=6,minimum)
    print('near-side single-request donor with one axial loss: min credit',minimum)


def bent_plus():
    # Opposite requests imply two distinct selected diagonals.
    diagonals = list(product((-1,1), repeat=2))
    minimum = min(h(O,{O,p,q}) for p,q in combinations(diagonals,2))
    require(minimum>=7,minimum)
    print('two different selected diagonals: min credit',minimum)


def close_three():
    for axis, targets in [((1,0),[19,16,13]),((0,1),[17,12])]:
        P = {mul(i,axis) for i in (-1,0,1)}
        for d,goal in enumerate(targets):
            v = d+axis[1]   # depth of the middle
            # Only the side at normal coordinate -v is used. If the bar
            # is normal to it, both lateral neighbours are assumed present.
            L = [q for q in E-P if q[1]>=-v]
            choices = [[z for z in Z if z[1]>=-v and dist(z,q)==3
                        and min(dist(z,p) for p in P)>1] for q in L]
            credits = [sum(partial(p,P|set(W),v) for p in P)
                       for W in product(*choices)]
            require(min(credits)>=goal,axis,d,min(credits))
            print('near-side three-bar:',axis,'depth',d,
                  'witness choices',len(credits),'min credit',min(credits))


CORNER = [
    [7147,3234,2537,2269,3792,5232,4592,4240,4256,4928,4864,4800],
    [3234,838,91,0,0,0,496,464,0,0,64,0],
    [2537,91,0,0,0,0,0,0,0,0,0,0],
    [2269,0,0,0,0,0,0,144,0,0,0,0],
    [3792,0,0,0,0,0,464,0,0,0,0,0],
    [5232,0,0,0,0,272,256,416,0,0,0,0],
    [4592,496,0,0,464,256,1392,1072,0,496,880,1024],
    [4240,464,0,144,0,416,1072,2156,956,752,756,912],
    [4256,0,0,0,0,0,0,956,473,746,298,169],
    [4928,0,0,0,0,0,496,752,746,0,0,197],
    [4864,64,0,0,0,0,880,756,298,0,192,641],
    [4800,0,0,0,0,0,1024,912,169,197,641,624],
]
F = (4864,0,0,0,0,0,1024,800,320,288,512,512)


def rectangle():
    w = len(CORNER)
    require(w == len(F) == 12)
    require(all(len(row)==w and min(row)>=0 for row in CORNER))
    require(all(CORNER[i][j]==CORNER[j][i] for i,j in product(range(w),repeat=2)))
    require(sum(F)-512*w==2176 and min(F)>=0)
    offset = 4*(sum(map(sum,CORNER))-512*w*w-2*w*2176)
    require(offset == -3128, offset)
    print('corner sum',sum(map(sum,CORNER)),'offset',offset)

    def weight(i,j):
        if i<0 or j<0:
            return 0
        if max(i,j)<w:
            return CORNER[i][j]
        return F[min(i,j)] if min(i,j)<w else 512

    def depths(length):
        return [(a,b) for a,b in product(range(16),repeat=2)
                if a<=b and (b==15 or a+length+b>=24)]

    for s in (1,3,4):
        group = {(i,0) for i in range(s)}
        C = cover(group)
        multiplicity = Counter(add(t,p) for t in T for p in group)
        slacks = []
        for (a,b),(c,d) in product(depths(s),depths(1)):
            def coords(x,y):
                return (min(a+x,s-1+b-x),min(c+y,d-y))
            B = sum(min(coords(x+i,y+j))<0 for x,y in T for i,j in group)
            if s==1:
                g = 1+int(min(a,c)<=2)
            elif s==3:
                g = max({0:10,1:7,2:4}.get(c,1),{0:8,1:3}.get(a,1))
            else:
                g = sum(r==1 and min(coords(x,y))<0
                        for (x,y),r in multiplicity.items())
            lhs = sum(weight(*coords(x,y)) for x,y in C)
            rhs = 5888*s+1280*(B+g)
            require(lhs<=rhs, s,a,b,c,d,lhs,rhs)
            slacks.append(rhs-lhs)
        print('rectangle: length',s,'placements',len(slacks),'min slack',min(slacks))


if __name__ == '__main__':
    low()
    triple()
    donor()
    close_low()
    donor_plus()
    bent_plus()
    close_three()
    rectangle()
    print('PASS')

