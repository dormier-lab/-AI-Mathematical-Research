"""Exact local checks for the five-column edge charge. Python 3, no arguments."""
from itertools import product
from collections import Counter
from fractions import Fraction
from boundary_reserve import O,E,T,Z,add,mul,dist,require,cover,partial,F


def depth_zero():
    side = {p for p in T if p[1]<0}
    # A missing ordinary neighbor forces a sixth hit.
    for z in Z:
        if z[1]>=0:
            require(len((T & cover({z}))-side)>=1,z)
    # Any bent request forces a diagonal inside the half-plane.
    for z in [(-1,1),(1,1)]:
        require(len((T & cover({z}))|side)>=9,z)
    print('depth 0: all norm-2/4 witnesses and inward diagonals pass')


def endpoint():
    A = {O,(-1,0),(3,0)}
    Z0 = {z for z in Z if z[1]>=-2 and z!=(-2,0)}
    choices = [[z for z in Z0 if dist(z,q)==3] for q in E-{(-1,0)}]
    C = Counter(partial(O,A|set(W),2) for W in product(*choices))
    require(min(C)>=6)
    print('A pair: triples',sum(C.values()),'credit counts',sorted(C.items()))
    P = {(i,0) for i in range(4)}
    require(sum(partial(p,P|{(-2,-1)},3) for p in P)>=13)
    print('B bar: extra hit with A at (-2,-1) passes')


def tariffs():
    require(all(v%32==0 for v in F))
    f = [v//32 for v in F]
    require(sum(f)-16*len(f)==68)
    ratio = Fraction(48,11)
    require(f[0]>=5*ratio)
    for s in (1,3,4):
        for t in [(1,0),(0,1)][:1 if s==1 else 2]:
            group = {mul(i,t) for i in range(s)}
            multiplicity = Counter(add(u,p) for u in T for p in group)
            C = set(multiplicity)
            cuts = []
            for d in range(4):
                B = sum(q for (x,y),q in multiplicity.items() if y+d<0)
                if s==1:
                    g = 1+int(d<=2)+int(d==0)
                if s==3:
                    g = ({0:10,1:7,2:4} if t[0] else {0:8,1:3}).get(d,1)
                if s==4:
                    g = sum(q==1 and y+d<0 for (x,y),q in multiplicity.items())
                lhs = sum(f[d+y] for x,y in C if d+y>=0)
                slack = 184*s+40*(B+g)-lhs
                paid = {x+r for x,y in C if d+y==0 for r in range(-2,3)}
                cheap = (s==1 and d==2) or (s==4 and t==(1,0) and d==3)
                require(slack>=0 and (slack==0)==cheap,s,t,d,slack)
                require(slack+40*int(cheap)>=len(paid)*ratio,s,t,d)
                cuts.append((slack,len(paid)))
            print('size',s,'step',t,'pairs (slack,paid length)',cuts)
    print('rate per side',Fraction(68,48)+ratio/48,
          'square',4*(Fraction(68,48)+ratio/48))


if __name__ == '__main__':
    depth_zero()
    endpoint()
    tariffs()
    print('PASS')

